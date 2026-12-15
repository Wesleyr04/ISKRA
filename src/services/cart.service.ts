import { galleryService } from "@/services/gallery.service";
import type { Artwork, PrintVariant } from "@/domain/types/iskra";

export interface RawCartCookieItem {
  readonly artworkSlug: string;
  readonly variantId: string;
  readonly quantity: number;
}

export interface HydratedCartItem {
  readonly artworkSlug: string;
  readonly artworkTitle: string;
  readonly imageSrc: string;
  readonly imageAlt: string;
  readonly variantId: string;
  readonly variantSku: string;
  readonly variantLabel: string;
  readonly dimensionsCm: string;
  readonly paperMaterial: string;
  readonly unitPriceCents: number;
  readonly quantity: number;
  readonly maxStock: number;
  readonly lineTotalCents: number;
}

export interface RecalculatedCart {
  readonly items: readonly HydratedCartItem[];
  readonly totalItems: number;
  readonly subtotalCents: number;
  readonly currency: "BRL";
  readonly warnings: readonly string[];
}

/**
 * Recalcula integralmente preços, disponibilidade e subtotal no servidor.
 * Jamais confia em preços ou subtotais enviados pelo cliente.
 */
export function recalculateCartServerSide(
  rawItems: readonly RawCartCookieItem[],
  resolver: (
    artworkSlug: string,
    variantId: string
  ) => { artwork: Artwork; variant: PrintVariant } | null = defaultVariantResolver
): RecalculatedCart {
  const items: HydratedCartItem[] = [];
  const warnings: string[] = [];

  for (const raw of rawItems) {
    if (!Number.isInteger(raw.quantity) || raw.quantity <= 0) continue;

    const resolved = resolver(raw.artworkSlug, raw.variantId);
    if (!resolved) {
      warnings.push(
        `Uma variante selecionada (${raw.variantId}) não está mais disponível no catálogo.`
      );
      continue;
    }

    const { artwork, variant } = resolved;

    if (!artwork.is_available || !variant.is_active || variant.stock_quantity <= 0) {
      warnings.push(
        `"${artwork.title}" (${variant.label}) está indisponível no momento.`
      );
      continue;
    }

    const safeQty = Math.min(raw.quantity, variant.stock_quantity);
    if (safeQty < raw.quantity) {
      warnings.push(
        `Quantidade de "${artwork.title}" ajustada para ${safeQty} conforme estoque disponível.`
      );
    }

    const lineTotalCents = variant.price_cents * safeQty;

    items.push({
      artworkSlug: artwork.slug,
      artworkTitle: artwork.title,
      imageSrc: artwork.primary_media.src,
      imageAlt: artwork.primary_media.alt,
      variantId: variant.id,
      variantSku: variant.sku,
      variantLabel: variant.label,
      dimensionsCm: variant.dimensions_cm,
      paperMaterial: variant.paper_material,
      unitPriceCents: variant.price_cents,
      quantity: safeQty,
      maxStock: variant.stock_quantity,
      lineTotalCents,
    });
  }

  const subtotalCents = items.reduce((acc, item) => acc + item.lineTotalCents, 0);
  const totalItems = items.reduce((acc, item) => acc + item.quantity, 0);

  return {
    items,
    totalItems,
    subtotalCents,
    currency: "BRL",
    warnings,
  };
}

function defaultVariantResolver(
  artworkSlug: string,
  variantId: string
): { artwork: Artwork; variant: PrintVariant } | null {
  const detail = galleryService.getArtworkDetail(artworkSlug);
  if (!detail) return null;
  const variant = detail.artwork.variants.find((v) => v.id === variantId);
  if (!variant) return null;
  return { artwork: detail.artwork, variant };
}

export function serializeCartCookie(items: readonly RawCartCookieItem[]): string {
  const safe = items
    .filter((i) => i.quantity > 0)
    .slice(0, 20)
    .map((i) => ({
      artworkSlug: i.artworkSlug,
      variantId: i.variantId,
      quantity: Math.min(20, Math.floor(i.quantity)),
    }));
  return JSON.stringify(safe);
}

export function parseCartCookie(rawValue: string | undefined): RawCartCookieItem[] {
  if (!rawValue) return [];
  try {
    const parsed = JSON.parse(rawValue);
    if (!Array.isArray(parsed)) return [];
    return parsed
      .filter(
        (item): item is RawCartCookieItem =>
          typeof item === "object" &&
          item !== null &&
          typeof item.artworkSlug === "string" &&
          typeof item.variantId === "string" &&
          typeof item.quantity === "number" &&
          Number.isInteger(item.quantity) &&
          item.quantity > 0
      )
      .slice(0, 20);
  } catch {
    return [];
  }
}
