"use server";

import { cookies } from "next/headers";
import { revalidatePath } from "next/cache";
import {
  adminArtworkUpsertSchema,
  adminFulfillmentUpdateSchema,
  adminVariantUpsertSchema,
  cartMutationSchema,
  cartQuantityUpdateSchema,
  checkoutSubmitSchema,
  type AdminArtworkUpsertInput,
  type AdminFulfillmentUpdateInput,
  type AdminVariantUpsertInput,
  type CheckoutSubmitInput,
} from "@/domain/schemas/commerce.schema";
import {
  parseCartCookie,
  recalculateCartServerSide,
  serializeCartCookie,
} from "@/services/cart.service";
import {
  executeCheckoutServerSide,
  type CheckoutExecutionResult,
} from "@/services/checkout.service";
import { AuthGuardError, requireStaffRole } from "@/services/auth.service";
import { createSupabaseServerClient } from "@/lib/supabase/server";

const CART_COOKIE_NAME = "iskra_cart";

async function setCartCookie(rawValue: string) {
  const cookieStore = await cookies();
  cookieStore.set(CART_COOKIE_NAME, rawValue, {
    httpOnly: true,
    sameSite: "lax",
    secure: process.env.NODE_ENV === "production",
    path: "/",
    maxAge: 60 * 60 * 24 * 14, // 14 dias
  });
}

export async function getCartFromServerCookie() {
  const cookieStore = await cookies();
  const rawItems = parseCartCookie(cookieStore.get(CART_COOKIE_NAME)?.value);
  return recalculateCartServerSide(rawItems);
}

export async function addToCartAction(rawInput: {
  artworkSlug: string;
  variantId: string;
  quantity?: number;
}) {
  const parsed = cartMutationSchema.safeParse({
    ...rawInput,
    quantity: rawInput.quantity ?? 1,
  });

  if (!parsed.success) {
    return { ok: false, message: "Item inválido para adicionar à sacola." };
  }

  const cookieStore = await cookies();
  const current = parseCartCookie(cookieStore.get(CART_COOKIE_NAME)?.value);

  const existing = current.find(
    (item) =>
      item.artworkSlug === parsed.data.artworkSlug &&
      item.variantId === parsed.data.variantId
  );

  const updated = existing
    ? current.map((item) =>
        item.variantId === parsed.data.variantId
          ? { ...item, quantity: item.quantity + parsed.data.quantity }
          : item
      )
    : [...current, parsed.data];

  const recalculated = recalculateCartServerSide(updated);
  const syncedRaw = recalculated.items.map((i) => ({
    artworkSlug: i.artworkSlug,
    variantId: i.variantId,
    quantity: i.quantity,
  }));

  await setCartCookie(serializeCartCookie(syncedRaw));
  revalidatePath("/carrinho");
  revalidatePath("/checkout");

  return {
    ok: true,
    message:
      recalculated.warnings[0] ?? "Print adicionado à sua sacola editorial.",
    totalItems: recalculated.totalItems,
  };
}

export async function updateCartItemQuantityAction(rawInput: {
  variantId: string;
  quantity: number;
}) {
  const parsed = cartQuantityUpdateSchema.safeParse(rawInput);
  if (!parsed.success) {
    return { ok: false, message: "Quantidade inválida." };
  }

  const cookieStore = await cookies();
  const current = parseCartCookie(cookieStore.get(CART_COOKIE_NAME)?.value);

  const updated =
    parsed.data.quantity === 0
      ? current.filter((item) => item.variantId !== parsed.data.variantId)
      : current.map((item) =>
          item.variantId === parsed.data.variantId
            ? { ...item, quantity: parsed.data.quantity }
            : item
        );

  const recalculated = recalculateCartServerSide(updated);
  const syncedRaw = recalculated.items.map((i) => ({
    artworkSlug: i.artworkSlug,
    variantId: i.variantId,
    quantity: i.quantity,
  }));

  await setCartCookie(serializeCartCookie(syncedRaw));
  revalidatePath("/carrinho");
  revalidatePath("/checkout");

  return {
    ok: true,
    cart: recalculated,
  };
}

export async function submitCheckoutAction(
  rawInput: CheckoutSubmitInput
): Promise<CheckoutExecutionResult> {
  const parsed = checkoutSubmitSchema.safeParse(rawInput);
  if (!parsed.success) {
    return {
      ok: false,
      code: "GATEWAY_ERROR",
      message:
        parsed.error.issues[0]?.message ??
        "Verifique os dados informados no checkout.",
    };
  }

  const cookieStore = await cookies();
  const rawItems = parseCartCookie(cookieStore.get(CART_COOKIE_NAME)?.value);

  return executeCheckoutServerSide(rawItems, parsed.data);
}

/* -----------------------------------------------------------------------------
 * AÇÕES ADMINISTRATIVAS COMERCIAIS — RESTRITAS À ROLE `admin`
 * -------------------------------------------------------------------------- */

export async function adminCreateArtworkAction(
  rawInput: AdminArtworkUpsertInput
) {
  try {
    await requireStaffRole(["admin"]);
    const parsed = adminArtworkUpsertSchema.safeParse(rawInput);
    if (!parsed.success) {
      return {
        ok: false,
        message: parsed.error.issues[0]?.message ?? "Dados de obra inválidos.",
      };
    }

    const supabase = await createSupabaseServerClient();
    if (!supabase) {
      return { ok: false, message: "Supabase não configurado." };
    }

    const { error } = await supabase.from("artworks").insert({
      slug: parsed.data.slug,
      collection_id: parsed.data.collection_id || null,
      title: parsed.data.title,
      subtitle: parsed.data.subtitle || null,
      year: parsed.data.year,
      technique: parsed.data.technique,
      edition_type: parsed.data.edition_type,
      edition_total: parsed.data.edition_total ?? null,
      is_available: parsed.data.is_available,
      is_published: parsed.data.is_published,
      story: parsed.data.story || null,
      inspiration: parsed.data.inspiration || null,
      creative_process: parsed.data.creative_process || null,
      artistic_intention: parsed.data.artistic_intention || null,
    });

    if (error) return { ok: false, message: error.message };

    revalidatePath("/galeria");
    revalidatePath("/admin/galeria");
    return { ok: true, message: "Obra cadastrada na galeria." };
  } catch (error) {
    if (error instanceof AuthGuardError) {
      return { ok: false, message: error.message };
    }
    return { ok: false, message: "Erro ao cadastrar obra." };
  }
}

export async function adminCreateVariantAction(
  rawInput: AdminVariantUpsertInput
) {
  try {
    await requireStaffRole(["admin"]);
    const parsed = adminVariantUpsertSchema.safeParse(rawInput);
    if (!parsed.success) {
      return {
        ok: false,
        message:
          parsed.error.issues[0]?.message ?? "Dados de variante inválidos.",
      };
    }

    const supabase = await createSupabaseServerClient();
    if (!supabase) {
      return { ok: false, message: "Supabase não configurado." };
    }

    const { error } = await supabase.from("print_variants").insert({
      artwork_id: parsed.data.artwork_id,
      sku: parsed.data.sku,
      label: parsed.data.label,
      dimensions_cm: parsed.data.dimensions_cm,
      paper_material: parsed.data.paper_material,
      finish: parsed.data.finish || null,
      price_cents: parsed.data.price_cents,
      stock_quantity: parsed.data.stock_quantity,
      edition_limit: parsed.data.edition_limit ?? null,
    });

    if (error) return { ok: false, message: error.message };

    revalidatePath("/galeria");
    revalidatePath("/admin/galeria");
    return { ok: true, message: "Variante de impressão cadastrada." };
  } catch (error) {
    if (error instanceof AuthGuardError) {
      return { ok: false, message: error.message };
    }
    return { ok: false, message: "Erro ao cadastrar variante." };
  }
}

export async function adminUpdateOrderFulfillmentAction(
  rawInput: AdminFulfillmentUpdateInput
) {
  try {
    await requireStaffRole(["admin"]);
    const parsed = adminFulfillmentUpdateSchema.safeParse(rawInput);
    if (!parsed.success) {
      return { ok: false, message: "Dados de expedição inválidos." };
    }

    const supabase = await createSupabaseServerClient();
    if (!supabase) {
      return { ok: false, message: "Supabase não configurado." };
    }

    const { error } = await supabase
      .from("orders")
      .update({
        fulfillment_status: parsed.data.fulfillmentStatus,
        tracking_code: parsed.data.trackingCode || null,
      })
      .eq("id", parsed.data.orderId);

    if (error) return { ok: false, message: error.message };

    revalidatePath("/admin/pedidos");
    return { ok: true, message: "Status de expedição atualizado." };
  } catch (error) {
    if (error instanceof AuthGuardError) {
      return { ok: false, message: error.message };
    }
    return { ok: false, message: "Erro ao atualizar expedição." };
  }
}
