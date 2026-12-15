import * as React from "react";
import type { Metadata } from "next";
import Link from "next/link";
import { connection } from "next/server";
import { SiteShell } from "@/components/layout";
import { Container } from "@/components/ui";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";
import { sha256Hex } from "@/lib/security/crypto";
import { formatPriceBRLFromCents } from "@/lib/formatters";

export const metadata: Metadata = {
  title: "Confirmação de Pedido",
  robots: { index: false, follow: false },
};

interface OrderConfirmationProps {
  params: Promise<{ orderNumber: string }>;
  searchParams: Promise<{ token?: string }>;
}

async function OrderConfirmationContent({
  params,
  searchParams,
}: OrderConfirmationProps) {
  await connection();
  const { orderNumber } = await params;
  const { token } = await searchParams;

  // Proteção PII: exige token de acesso válido para exibir resumo do pedido
  if (!token) {
    return (
      <div className="border border-stone bg-surface-elevated p-8 space-y-3">
        <h1 className="font-serif text-3xl text-charcoal">
          Acesso restrito ao comprovante
        </h1>
        <p className="font-sans text-sm text-muted-foreground">
          Utilize o link de confirmação gerado ao finalizar seu pedido para
          consultar o status com segurança.
        </p>
      </div>
    );
  }

  const supabaseAdmin = createSupabaseAdminClient();
  if (!supabaseAdmin) {
    return (
      <div className="border border-stone bg-surface-elevated p-8 space-y-3">
        <h1 className="font-serif text-3xl text-charcoal">
          Pedido {orderNumber}
        </h1>
        <p className="font-sans text-sm text-muted-foreground">
          Ambiente Supabase ainda não conectado para consulta de pedidos.
        </p>
      </div>
    );
  }

  const tokenHash = sha256Hex(token);
  const { data: order } = await supabaseAdmin
    .from("orders")
    .select(
      "order_number, status, fulfillment_status, subtotal_cents, shipping_cents, total_cents, created_at"
    )
    .eq("order_number", orderNumber)
    .eq("access_token_hash", tokenHash)
    .maybeSingle();

  if (!order) {
    return (
      <div className="border border-stone bg-surface-elevated p-8 space-y-3">
        <h1 className="font-serif text-3xl text-charcoal">
          Pedido não encontrado
        </h1>
        <p className="font-sans text-sm text-muted-foreground">
          Verifique o link de confirmação enviado no momento do checkout.
        </p>
      </div>
    );
  }

  return (
    <div className="border border-charcoal bg-surface-elevated p-8 space-y-6">
      <div>
        <p className="type-meta text-oxide">Confirmação de pedido</p>
        <h1 className="mt-1 font-serif text-4xl text-charcoal">
          Pedido {order.order_number}
        </h1>
      </div>

      <dl className="divide-y divide-stone text-sm">
        <div className="flex justify-between py-3">
          <dt className="text-muted-foreground">Status do pagamento</dt>
          <dd className="font-tech uppercase">{order.status}</dd>
        </div>
        <div className="flex justify-between py-3">
          <dt className="text-muted-foreground">Status de expedição</dt>
          <dd className="font-tech uppercase">{order.fulfillment_status}</dd>
        </div>
        <div className="flex justify-between py-3">
          <dt className="text-muted-foreground">Total</dt>
          <dd className="font-tech tabular-nums">
            {formatPriceBRLFromCents(order.total_cents)}
          </dd>
        </div>
      </dl>

      <Link
        href="/galeria"
        className="inline-flex border border-charcoal px-4 py-2 font-tech text-[11px] tracking-[0.14em] uppercase hover:bg-charcoal hover:text-paper"
      >
        Voltar à galeria
      </Link>
    </div>
  );
}

export default function OrderConfirmationPage(props: OrderConfirmationProps) {
  return (
    <SiteShell>
      <Container width="reading" className="py-14 sm:py-20">
        <React.Suspense
          fallback={
            <p className="type-meta text-muted-foreground">
              Consultando status do pedido...
            </p>
          }
        >
          <OrderConfirmationContent {...props} />
        </React.Suspense>
      </Container>
    </SiteShell>
  );
}
