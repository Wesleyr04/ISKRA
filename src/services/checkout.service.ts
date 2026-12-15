import "server-only";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";
import { getPublicSupabaseEnv, isSupabaseConfigured } from "@/lib/env";
import {
  generateOpaqueToken,
  sha256Hex,
} from "@/lib/security/crypto";
import {
  type CheckoutSubmitInput,
  type PaguezyWebhookEvent,
} from "@/domain/schemas/commerce.schema";
import {
  recalculateCartServerSide,
  type RawCartCookieItem,
} from "@/services/cart.service";
import { archivalShippingProvider } from "@/services/shipping/shipping.provider";
import {
  createPaguezyCheckoutSession,
  isPaguezyConfigured,
} from "@/services/payment/paguezy.provider";

export interface CheckoutExecutionResult {
  readonly ok: boolean;
  readonly code:
    | "CREATED"
    | "EMPTY_CART"
    | "SUPABASE_NOT_CONFIGURED"
    | "PAGUEZY_NOT_CONFIGURED"
    | "STOCK_ERROR"
    | "GATEWAY_ERROR";
  readonly message: string;
  readonly orderNumber?: string;
  readonly checkoutUrl?: string;
}

export function generateOrderNumber(): string {
  const randomSuffix = generateOpaqueToken(3).toUpperCase();
  return `ISK-${new Date().getUTCFullYear()}-${randomSuffix}`;
}

/**
 * Executa criação de pedido com recálculo server-side, reserva atômica de estoque
 * e criação de sessão sandbox/produção no gateway Paguezy.
 * Nunca simula pagamentos reais quando credenciais estiverem ausentes.
 */
export async function executeCheckoutServerSide(
  rawCartItems: readonly RawCartCookieItem[],
  input: CheckoutSubmitInput
): Promise<CheckoutExecutionResult> {
  const cart = recalculateCartServerSide(rawCartItems);

  if (cart.items.length === 0) {
    return {
      ok: false,
      code: "EMPTY_CART",
      message: "Sua sacola está vazia ou os itens selecionados não estão disponíveis.",
    };
  }

  if (!isSupabaseConfigured()) {
    return {
      ok: false,
      code: "SUPABASE_NOT_CONFIGURED",
      message:
        "Pedido não criado: configure primeiro o projeto Supabase exclusivo da ISKRA em .env.local para persistência transacional e baixa atômica de estoque.",
    };
  }

  if (!isPaguezyConfigured()) {
    return {
      ok: false,
      code: "PAGUEZY_NOT_CONFIGURED",
      message:
        "Gateway Paguezy ainda não configurado no servidor (.env.local). Nenhum pedido ou pagamento foi simulado.",
    };
  }

  const supabaseAdmin = createSupabaseAdminClient();
  if (!supabaseAdmin) {
    return {
      ok: false,
      code: "SUPABASE_NOT_CONFIGURED",
      message: "SUPABASE_SERVICE_ROLE_KEY ausente no ambiente de servidor.",
    };
  }

  const quote = archivalShippingProvider.calculateQuote({
    postalCode: input.shipping_address.postal_code,
    service: input.shipping_service,
    itemCount: cart.totalItems,
  });

  const subtotalCents = cart.subtotalCents;
  const shippingCents = quote.priceCents;
  const totalCents = subtotalCents + shippingCents;
  const orderNumber = generateOrderNumber();
  const accessToken = generateOpaqueToken(24);
  const accessTokenHash = sha256Hex(accessToken);

  // 1. Cria pedido pendente de pagamento
  const { data: order, error: orderError } = await supabaseAdmin
    .from("orders")
    .insert({
      order_number: orderNumber,
      access_token_hash: accessTokenHash,
      customer_name: input.customer_name,
      customer_email: input.customer_email,
      customer_phone: input.customer_phone,
      status: "pending_payment",
      fulfillment_status: "unfulfilled",
      subtotal_cents: subtotalCents,
      shipping_cents: shippingCents,
      total_cents: totalCents,
      currency: "BRL",
      shipping_provider: quote.provider,
      shipping_service: quote.serviceLabel,
      notes: input.notes || null,
    })
    .select("id, order_number")
    .single();

  if (orderError || !order) {
    return {
      ok: false,
      code: "GATEWAY_ERROR",
      message: orderError?.message ?? "Falha ao registrar pedido no banco.",
    };
  }

  // 2. Endereço de entrega (isolado por RLS admin-only)
  await supabaseAdmin.from("shipping_addresses").insert({
    order_id: order.id,
    recipient_name: input.shipping_address.recipient_name,
    postal_code: input.shipping_address.postal_code,
    street: input.shipping_address.street,
    number: input.shipping_address.number,
    complement: input.shipping_address.complement || null,
    neighborhood: input.shipping_address.neighborhood,
    city: input.shipping_address.city,
    state: input.shipping_address.state,
    country: "BR",
  });

  // 3. Reserva atômica de estoque via RPC `adjust_print_variant_stock` (`FOR UPDATE`)
  const reservedVariants: Array<{ variantId: string; quantity: number }> = [];
  for (const item of cart.items) {
    const { error: stockError } = await supabaseAdmin.rpc(
      "adjust_print_variant_stock",
      {
        p_variant_id: item.variantId,
        p_delta: -item.quantity,
        p_movement_type: "reserve",
        p_reason: `Reserva do pedido ${orderNumber}`,
        p_order_id: order.id,
      }
    );

    if (stockError) {
      // Rollback compensatório de reservas já efetuadas neste pedido
      for (const prev of reservedVariants) {
        await supabaseAdmin.rpc("adjust_print_variant_stock", {
          p_variant_id: prev.variantId,
          p_delta: prev.quantity,
          p_movement_type: "release",
          p_reason: `Estorno de reserva por falha de estoque no pedido ${orderNumber}`,
          p_order_id: order.id,
        });
      }
      await supabaseAdmin
        .from("orders")
        .update({ status: "cancelled", fulfillment_status: "cancelled" })
        .eq("id", order.id);

      return {
        ok: false,
        code: "STOCK_ERROR",
        message: `Estoque insuficiente para "${item.artworkTitle}" (${item.variantLabel}).`,
      };
    }

    reservedVariants.push({ variantId: item.variantId, quantity: item.quantity });
  }

  // 4. Sessão oficial de pagamento no gateway Paguezy
  const { siteUrl } = getPublicSupabaseEnv();
  try {
    const session = await createPaguezyCheckoutSession({
      orderNumber,
      amountCents: totalCents,
      currency: "BRL",
      customerName: input.customer_name,
      customerEmail: input.customer_email,
      returnUrl: `${siteUrl}/checkout/confirmacao/${orderNumber}?token=${accessToken}`,
      webhookUrl: `${siteUrl}/api/webhooks/paguezy`,
    });

    await supabaseAdmin.from("payments").insert({
      order_id: order.id,
      provider: "paguezy",
      external_session_id: session.externalSessionId,
      status: "pending",
      amount_cents: totalCents,
      currency: "BRL",
      status_detail: `session_${session.mode}`,
    });

    return {
      ok: true,
      code: "CREATED",
      message: "Sessão Paguezy criada com sucesso.",
      orderNumber,
      checkoutUrl: session.checkoutUrl,
    };
  } catch (error) {
    for (const prev of reservedVariants) {
      await supabaseAdmin.rpc("adjust_print_variant_stock", {
        p_variant_id: prev.variantId,
        p_delta: prev.quantity,
        p_movement_type: "release",
        p_reason: `Falha ao iniciar sessão Paguezy no pedido ${orderNumber}`,
        p_order_id: order.id,
      });
    }
    await supabaseAdmin
      .from("orders")
      .update({ status: "cancelled", fulfillment_status: "cancelled" })
      .eq("id", order.id);

    return {
      ok: false,
      code: "GATEWAY_ERROR",
      message:
        error instanceof Error
          ? error.message
          : "Erro ao comunicar com o gateway Paguezy.",
    };
  }
}

/**
 * Processa eventos de webhook Paguezy com idempotência garantida pelo índice
 * UNIQUE (provider, external_event_id) em `webhook_events`.
 */
export async function processPaguezyWebhookEvent(
  event: PaguezyWebhookEvent,
  rawPayload: string
): Promise<{ ok: boolean; idempotent: boolean; message: string }> {
  const supabaseAdmin = createSupabaseAdminClient();
  if (!supabaseAdmin) {
    return {
      ok: false,
      idempotent: false,
      message: "Supabase service_role não configurado.",
    };
  }

  const payloadHash = sha256Hex(rawPayload);

  const { error: insertEventError } = await supabaseAdmin
    .from("webhook_events")
    .insert({
      provider: "paguezy",
      external_event_id: event.event_id,
      event_type: event.event_type,
      signature_valid: true,
      processing_status: "received",
      payload_hash: payloadHash,
    });

  // Código Postgres 23505 = unique_violation -> evento já processado (idempotência)
  if (insertEventError) {
    if (insertEventError.code === "23505") {
      return {
        ok: true,
        idempotent: true,
        message: "Evento já processado anteriormente (idempotente).",
      };
    }
    throw new Error(insertEventError.message);
  }

  const { data: order } = await supabaseAdmin
    .from("orders")
    .select("id, status")
    .eq("order_number", event.order_number)
    .maybeSingle();

  if (!order) {
    await supabaseAdmin
      .from("webhook_events")
      .update({
        processing_status: "ignored",
        error_message: `Pedido ${event.order_number} não encontrado.`,
        processed_at: new Date().toISOString(),
      })
      .eq("provider", "paguezy")
      .eq("external_event_id", event.event_id);

    return { ok: true, idempotent: false, message: "Pedido não encontrado." };
  }

  const nextOrderStatus =
    event.status === "approved"
      ? "paid"
      : event.status === "refunded"
        ? "refunded"
        : event.status === "cancelled" || event.status === "rejected"
          ? "cancelled"
          : "pending_payment";

  await supabaseAdmin
    .from("payments")
    .update({
      external_payment_id: event.payment_id,
      status: event.status,
      payment_method: event.payment_method ?? null,
      paid_at: event.status === "approved" ? new Date().toISOString() : null,
    })
    .eq("order_id", order.id);

  await supabaseAdmin
    .from("orders")
    .update({
      status: nextOrderStatus,
      fulfillment_status:
        nextOrderStatus === "cancelled" || nextOrderStatus === "refunded"
          ? "cancelled"
          : undefined,
    })
    .eq("id", order.id);

  await supabaseAdmin
    .from("webhook_events")
    .update({
      processing_status: "processed",
      processed_at: new Date().toISOString(),
    })
    .eq("provider", "paguezy")
    .eq("external_event_id", event.event_id);

  return { ok: true, idempotent: false, message: "Webhook processado." };
}
