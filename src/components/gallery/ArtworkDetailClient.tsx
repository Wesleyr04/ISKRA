"use client";

import * as React from "react";
import Image from "next/image";
import Link from "next/link";
import { Maximize2, ShoppingBag, X } from "lucide-react";
import { ArtworkFrame, Badge, Button } from "@/components/ui";
import type { Artwork, Collection } from "@/domain/types/iskra";
import { addToCartAction } from "@/actions/commerce.actions";
import { formatPriceBRLFromCents } from "@/lib/formatters";
import { cn } from "@/lib/utils";

export interface ArtworkDetailClientProps {
  artwork: Artwork;
  collection: Collection | null;
}

/**
 * Dimensão A da Página Individual da Obra — A OBRA.
 * Contém apresentação técnica/comercial, seletor de variantes e ampliação fiel sem filtros.
 * Pagamentos (Paguezy) e carrinho serão conectados na Etapa 5.
 */
export function ArtworkDetailClient({
  artwork,
  collection,
}: ArtworkDetailClientProps) {
  const [selectedVariantId, setSelectedVariantId] = React.useState<string>(
    artwork.variants[0]?.id ?? ""
  );
  const [selectedMediaIndex, setSelectedMediaIndex] = React.useState(0);
  const [isZoomOpen, setIsZoomOpen] = React.useState(false);
  const [adding, setAdding] = React.useState(false);
  const [cartFeedback, setCartFeedback] = React.useState<{
    ok: boolean;
    message: string;
  } | null>(null);

  const mediaList =
    artwork.gallery_media.length > 0
      ? artwork.gallery_media
      : [artwork.primary_media];
  const currentMedia = mediaList[selectedMediaIndex] ?? artwork.primary_media;

  const selectedVariant =
    artwork.variants.find((v) => v.id === selectedVariantId) ??
    artwork.variants[0];

  React.useEffect(() => {
    if (!isZoomOpen) return;

    const previousOverflow = document.body.style.overflow;
    document.body.style.overflow = "hidden";

    const handleKeyDown = (event: KeyboardEvent) => {
      if (event.key === "Escape") {
        setIsZoomOpen(false);
      }
    };

    window.addEventListener("keydown", handleKeyDown);
    return () => {
      document.body.style.overflow = previousOverflow;
      window.removeEventListener("keydown", handleKeyDown);
    };
  }, [isZoomOpen]);

  return (
    <section
      aria-labelledby="artwork-title"
      data-artwork-dimension="the-work"
      className="grid gap-10 lg:grid-cols-12 lg:items-start lg:gap-12"
    >
      {/* Imagem principal, galeria e ampliação sem filtros */}
      <div className="space-y-4 lg:col-span-7">
        <div className="relative">
          <ArtworkFrame
            src={currentMedia.src}
            alt={currentMedia.alt}
            aspect="editorial"
            fit="contain"
            priority
            caption={currentMedia.caption}
            credit={currentMedia.credit}
          />

          <button
            type="button"
            onClick={() => setIsZoomOpen(true)}
            aria-label={`Ampliar imagem da obra ${artwork.title}`}
            className="absolute top-4 right-4 inline-flex items-center gap-1.5 border border-stone/80 bg-paper/95 px-3 py-1.5 font-tech text-[10px] font-medium tracking-[0.14em] text-charcoal uppercase transition-colors hover:border-charcoal cursor-pointer"
          >
            <Maximize2 className="size-3.5" aria-hidden="true" />
            <span>Ampliar obra</span>
          </button>
        </div>

        {mediaList.length > 1 ? (
          <div className="flex gap-3">
            {mediaList.map((media, idx) => (
              <button
                key={media.id}
                type="button"
                onClick={() => setSelectedMediaIndex(idx)}
                aria-label={`Ver imagem ${idx + 1} de ${artwork.title}`}
                className={cn(
                  "relative h-20 w-16 overflow-hidden border bg-surface cursor-pointer",
                  idx === selectedMediaIndex
                    ? "border-charcoal"
                    : "border-stone/50 opacity-75 hover:opacity-100"
                )}
              >
                <Image
                  src={media.src}
                  alt={media.alt}
                  fill
                  sizes="64px"
                  className="artwork-surface object-cover"
                />
              </button>
            ))}
          </div>
        ) : null}
      </div>

      {/* Ficha técnica, variantes e disponibilidade */}
      <div className="space-y-6 lg:col-span-5">
        <div className="flex flex-wrap items-center gap-2.5">
          <Badge variant="oxide">A Obra</Badge>
          {collection ? (
            <span className="type-meta text-muted-foreground">
              Coleção {collection.title}
            </span>
          ) : null}
        </div>

        <div className="space-y-2">
          <h1 id="artwork-title" className="type-post-title text-charcoal">
            {artwork.title}
          </h1>
          <p className="type-subtitle text-muted-foreground">
            {artwork.subtitle}
          </p>
        </div>

        {/* Ficha técnica estruturada */}
        <dl className="divide-y divide-stone/45 border-y border-stone/55 text-sm">
          <div className="grid grid-cols-3 gap-3 py-3">
            <dt className="font-tech text-[10px] tracking-[0.14em] text-muted-foreground uppercase">
              Ano
            </dt>
            <dd className="col-span-2 font-sans text-charcoal">
              {artwork.year}
            </dd>
          </div>

          <div className="grid grid-cols-3 gap-3 py-3">
            <dt className="font-tech text-[10px] tracking-[0.14em] text-muted-foreground uppercase">
              Técnica
            </dt>
            <dd className="col-span-2 font-sans text-charcoal">
              {artwork.technique}
            </dd>
          </div>

          <div className="grid grid-cols-3 gap-3 py-3">
            <dt className="font-tech text-[10px] tracking-[0.14em] text-muted-foreground uppercase">
              Edição
            </dt>
            <dd className="col-span-2 font-sans text-charcoal">
              {artwork.edition_type === "limited" && artwork.edition_total
                ? `Edição limitada de ${artwork.edition_total} exemplares numerados`
                : artwork.edition_type === "unique"
                  ? "Prova única de arquivo"
                  : "Edição aberta"}
            </dd>
          </div>

          {selectedVariant ? (
            <>
              <div className="grid grid-cols-3 gap-3 py-3">
                <dt className="font-tech text-[10px] tracking-[0.14em] text-muted-foreground uppercase">
                  Dimensões
                </dt>
                <dd className="col-span-2 font-sans text-charcoal">
                  {selectedVariant.dimensions_cm}
                </dd>
              </div>
              <div className="grid grid-cols-3 gap-3 py-3">
                <dt className="font-tech text-[10px] tracking-[0.14em] text-muted-foreground uppercase">
                  Material
                </dt>
                <dd className="col-span-2 font-sans text-charcoal">
                  {selectedVariant.paper_material}
                </dd>
              </div>
              <div className="grid grid-cols-3 gap-3 py-3">
                <dt className="font-tech text-[10px] tracking-[0.14em] text-muted-foreground uppercase">
                  Acabamento
                </dt>
                <dd className="col-span-2 font-sans text-charcoal">
                  {selectedVariant.finish}
                </dd>
              </div>
            </>
          ) : null}
        </dl>

        {/* Seletor de variantes */}
        {artwork.variants.length > 0 ? (
          <div className="space-y-3">
            <p className="font-tech text-[11px] font-medium tracking-[0.14em] text-muted-foreground uppercase">
              Variantes de impressão
            </p>
            <div className="space-y-2.5">
              {artwork.variants.map((variant) => {
                const selected = variant.id === selectedVariant?.id;
                return (
                  <button
                    key={variant.id}
                    type="button"
                    aria-pressed={selected}
                    onClick={() => setSelectedVariantId(variant.id)}
                    className={cn(
                      "flex w-full items-center justify-between gap-4 border p-3.5 text-left transition-colors cursor-pointer",
                      selected
                        ? "border-charcoal bg-surface"
                        : "border-stone/65 bg-paper hover:border-charcoal"
                    )}
                  >
                    <div>
                      <p className="font-sans text-sm font-medium text-charcoal">
                        {variant.label}
                      </p>
                      <p className="mt-0.5 font-tech text-[10px] tracking-[0.12em] text-muted-foreground uppercase">
                        {variant.stock_quantity > 0
                          ? `${variant.stock_quantity} ${
                              variant.stock_quantity === 1
                                ? "exemplar disponível"
                                : "exemplares disponíveis"
                            }`
                          : "Indisponível"}
                      </p>
                    </div>
                    <span className="font-tech text-sm font-medium text-charcoal tabular-nums">
                      {formatPriceBRLFromCents(variant.price_cents)}
                    </span>
                  </button>
                );
              })}
            </div>
          </div>
        ) : null}

        {/* Ação comercial integrada ao carrinho persistente server-side (sem exigir conta) */}
        <div className="space-y-3 pt-2">
          {artwork.is_available &&
          selectedVariant &&
          selectedVariant.stock_quantity > 0 ? (
            <>
              <Button
                variant="primary"
                size="lg"
                className="w-full"
                disabled={adding}
                onClick={async () => {
                  setAdding(true);
                  setCartFeedback(null);
                  try {
                    const res = await addToCartAction({
                      artworkSlug: artwork.slug,
                      variantId: selectedVariant.id,
                      quantity: 1,
                    });
                    setCartFeedback({ ok: res.ok, message: res.message });
                  } finally {
                    setAdding(false);
                  }
                }}
              >
                <ShoppingBag className="size-4" aria-hidden="true" />
                <span>
                  {adding
                    ? "Adicionando..."
                    : `Adicionar à sacola · ${formatPriceBRLFromCents(
                        selectedVariant.price_cents
                      )}`}
                </span>
              </Button>

              {cartFeedback ? (
                <div
                  role="status"
                  aria-live="polite"
                  className="border border-charcoal bg-surface-elevated p-4 text-xs leading-relaxed text-charcoal space-y-2"
                >
                  <p className="font-sans">{cartFeedback.message}</p>
                  {cartFeedback.ok ? (
                    <div className="flex flex-wrap gap-4 pt-1 font-tech text-[11px] font-medium tracking-[0.14em] uppercase">
                      <Link
                        href="/carrinho"
                        className="text-oxide underline underline-offset-4 hover:text-charcoal"
                      >
                        Abrir sacola →
                      </Link>
                      <Link
                        href="/checkout"
                        className="text-charcoal underline underline-offset-4 hover:text-oxide"
                      >
                        Ir para checkout
                      </Link>
                    </div>
                  ) : null}
                </div>
              ) : null}
            </>
          ) : (
            <div className="border border-stone/60 bg-surface-elevated p-4 font-sans text-sm text-muted-foreground">
              Esta obra pertence a acervo particular e permanece documentada na
              galeria como parte do percurso de pesquisa.
            </div>
          )}
        </div>
      </div>

      {/* Modal de ampliação fiel da obra */}
      {isZoomOpen ? (
        <div
          role="dialog"
          aria-modal="true"
          aria-label={`Ampliação de ${artwork.title}`}
          className="fixed inset-0 z-50 flex flex-col bg-charcoal/95 p-4 sm:p-8"
        >
          <div className="flex items-center justify-between text-paper">
            <span className="font-tech text-xs tracking-[0.16em] uppercase">
              {artwork.title} · {artwork.year}
            </span>
            <button
              type="button"
              onClick={() => setIsZoomOpen(false)}
              aria-label="Fechar ampliação"
              className="inline-flex items-center gap-1.5 border border-paper/35 px-3 py-1.5 font-tech text-[11px] tracking-[0.14em] text-paper uppercase hover:border-spark hover:text-spark cursor-pointer"
            >
              <span>Fechar</span>
              <X className="size-4" aria-hidden="true" />
            </button>
          </div>

          <div className="relative mt-4 flex-1">
            <Image
              src={currentMedia.src}
              alt={currentMedia.alt}
              fill
              sizes="95vw"
              className="artwork-surface object-contain"
            />
          </div>
        </div>
      ) : null}
    </section>
  );
}
