"use client";

import * as React from "react";
import Image from "next/image";
import { ArrowLeft, ArrowRight } from "lucide-react";
import { type Artwork, formatCurrencyBRL } from "@/data/iskra";
import { cn } from "@/lib/utils";

export interface ArtworkStageProps {
  artworks: readonly Artwork[];
  currentIndex: number;
  onPrev: () => void;
  onNext: () => void;
  onSelectIndex: (index: number) => void;
  onOpenPurchase: (artwork: Artwork) => void;
  className?: string;
}

export function ArtworkStage({
  artworks,
  currentIndex,
  onPrev,
  onNext,
  onSelectIndex,
  onOpenPurchase,
  className,
}: ArtworkStageProps) {
  const touchStartXRef = React.useRef<number | null>(null);

  const artwork = artworks[currentIndex] ?? artworks[0];
  if (!artwork) return null;

  const positionLabel = `${String(currentIndex + 1).padStart(2, "0")} / ${String(
    artworks.length
  ).padStart(2, "0")}`;

  const isAvailable = artwork.status === "available";

  const handleTouchStart = (event: React.TouchEvent<HTMLDivElement>) => {
    touchStartXRef.current = event.touches[0]?.clientX ?? null;
  };

  const handleTouchEnd = (event: React.TouchEvent<HTMLDivElement>) => {
    if (touchStartXRef.current === null) return;
    const endX = event.changedTouches[0]?.clientX ?? touchStartXRef.current;
    const deltaX = endX - touchStartXRef.current;
    touchStartXRef.current = null;

    if (Math.abs(deltaX) > 44) {
      if (deltaX < 0) {
        onNext();
      } else {
        onPrev();
      }
    }
  };

  return (
    <section
      aria-label="Palco de obras e nota curatorial"
      className={cn(
        "flex h-full w-full flex-col bg-background lg:grid lg:grid-cols-[minmax(0,1fr)_310px] xl:grid-cols-[minmax(0,1fr)_350px] lg:overflow-hidden",
        className
      )}
    >
      {/* SUBCOLUNA 1: VITRINE DA OBRA (ÁREA PRINCIPAL COM RESPIRO) */}
      <div className="flex min-h-0 flex-1 flex-col justify-between lg:h-full">
        {/* Barra superior de navegação horizontal ← OBRAS → e indicador 01 / 05 */}
        <div className="flex h-11 shrink-0 items-center justify-between border-b border-border px-5 sm:px-7">
          <div className="flex items-center gap-3">
            <button
              type="button"
              onClick={onPrev}
              aria-label="Obra anterior"
              className="inline-flex items-center gap-1.5 font-mono text-[11px] tracking-[0.2em] text-foreground uppercase transition-opacity hover:opacity-60 cursor-pointer focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-foreground px-1 py-0.5"
            >
              <ArrowLeft className="size-3.5" aria-hidden="true" />
              <span className="sr-only sm:not-sr-only">ANTERIOR</span>
            </button>

            <span
              aria-hidden="true"
              className="font-mono text-[11px] tracking-[0.24em] text-muted-foreground uppercase"
            >
              OBRAS
            </span>

            <button
              type="button"
              onClick={onNext}
              aria-label="Próxima obra"
              className="inline-flex items-center gap-1.5 font-mono text-[11px] tracking-[0.2em] text-foreground uppercase transition-opacity hover:opacity-60 cursor-pointer focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-foreground px-1 py-0.5"
            >
              <span className="sr-only sm:not-sr-only">PRÓXIMA</span>
              <ArrowRight className="size-3.5" aria-hidden="true" />
            </button>
          </div>

          <div className="flex items-center gap-4">
            {/* Seletores discretos de índice */}
            <div
              role="tablist"
              aria-label="Selecionar obra diretamente"
              className="hidden items-center gap-1.5 sm:flex"
            >
              {artworks.map((item, idx) => {
                const active = idx === currentIndex;
                return (
                  <button
                    key={item.id}
                    type="button"
                    role="tab"
                    aria-selected={active}
                    aria-label={`Ir para obra ${idx + 1}: ${item.title}`}
                    onClick={() => onSelectIndex(idx)}
                    className={cn(
                      "h-1.5 transition-all cursor-pointer focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-foreground",
                      active
                        ? "w-5 bg-foreground"
                        : "w-1.5 bg-foreground/25 hover:bg-foreground/55"
                    )}
                  />
                );
              })}
            </div>

            <span
              aria-live="polite"
              className="font-mono text-xs tracking-[0.2em] text-foreground tabular-nums"
            >
              {positionLabel}
            </span>
          </div>
        </div>

        {/* Área central de exposição com passe-partout fino e suporte a swipe */}
        <div
          onTouchStart={handleTouchStart}
          onTouchEnd={handleTouchEnd}
          className="relative flex min-h-[420px] flex-1 items-center justify-center px-6 py-7 sm:px-10 sm:py-10 lg:min-h-0 lg:px-14 lg:py-10"
        >
          {/* Setas laterais sutis em telas amplas */}
          <button
            type="button"
            onClick={onPrev}
            aria-label="Ver obra anterior"
            className="hidden xl:inline-flex absolute left-5 top-1/2 -translate-y-1/2 size-9 items-center justify-center border border-transparent text-muted-foreground transition-colors hover:border-border hover:bg-surface hover:text-foreground cursor-pointer focus-visible:outline-none focus-visible:border-foreground"
          >
            <ArrowLeft className="size-4" aria-hidden="true" />
          </button>

          <figure className="flex h-full w-full flex-col items-center justify-center">
            <div className="relative aspect-[5/7] w-full max-w-[330px] sm:max-w-[370px] lg:h-full lg:max-h-[calc(100vh-10.5rem)] lg:w-auto lg:max-w-full border border-border bg-surface p-3 sm:p-4">
              <div className="relative h-full w-full overflow-hidden border border-border/80 bg-background">
                <Image
                  key={artwork.id}
                  src={artwork.imageSrc}
                  alt={artwork.imageAlt}
                  fill
                  preload
                  sizes="(max-width: 640px) 84vw, (max-width: 1024px) 55vw, 38vw"
                  className="object-cover select-none"
                />
              </div>
            </div>

            <figcaption className="mt-3 flex items-center gap-2 font-mono text-[10px] tracking-[0.18em] text-muted-foreground uppercase">
              <span>{artwork.title}</span>
              <span aria-hidden="true">·</span>
              <span>{artwork.dimensions}</span>
            </figcaption>
          </figure>

          <button
            type="button"
            onClick={onNext}
            aria-label="Ver próxima obra"
            className="hidden xl:inline-flex absolute right-5 top-1/2 -translate-y-1/2 size-9 items-center justify-center border border-transparent text-muted-foreground transition-colors hover:border-border hover:bg-surface hover:text-foreground cursor-pointer focus-visible:outline-none focus-visible:border-foreground"
          >
            <ArrowRight className="size-4" aria-hidden="true" />
          </button>
        </div>

        {/* Rodapé discreto da vitrine no desktop com dica de teclado */}
        <div className="hidden h-9 shrink-0 items-center justify-between border-t border-border px-7 font-mono text-[10px] tracking-[0.18em] text-muted-foreground uppercase lg:flex">
          <span>NAVEGAÇÃO POR TECLADO: ← / →</span>
          <span>PROPORÇÃO 5:7 · SEM MOLDURA</span>
        </div>
      </div>

      {/* SUBCOLUNA 2: NOTA CURATORIAL (FAIXA LATERAL DIREITA SEPARADA POR 1PX) */}
      <aside
        aria-label="Nota curatorial e especificações da obra"
        className="flex flex-col justify-between border-t border-border bg-background lg:h-full lg:overflow-hidden lg:border-t-0 lg:border-l"
      >
        {/* Cabeçalho fixo da faixa curatorial */}
        <div className="flex h-11 shrink-0 items-center justify-between border-b border-border px-6">
          <span className="font-mono text-[10px] tracking-[0.22em] text-muted-foreground uppercase">
            NOTA CURATORIAL
          </span>
          <span className="font-mono text-[10px] tracking-[0.18em] text-foreground uppercase">
            Nº {String(currentIndex + 1).padStart(2, "0")}
          </span>
        </div>

        {/* Conteúdo rolável interno caso a tela seja baixa */}
        <div className="flex-1 overflow-y-auto px-6 py-6">
          {/* Status da Obra */}
          <div className="inline-flex items-center gap-2 font-mono text-[10px] tracking-[0.2em] uppercase">
            <span
              aria-hidden="true"
              className={cn(
                "size-1.5",
                isAvailable
                  ? "bg-foreground"
                  : "border border-muted-foreground bg-transparent"
              )}
            />
            <span
              className={
                isAvailable ? "text-foreground font-medium" : "text-muted-foreground"
              }
            >
              {isAvailable ? "Disponível" : "Acervo particular"}
            </span>
          </div>

          <h1 className="mt-2.5 font-serif text-2xl leading-[1.18] font-normal tracking-tight text-foreground xl:text-[27px]">
            {artwork.title}
          </h1>

          {/* Ficha técnica enxuta dividida por linhas de 1px */}
          <dl className="mt-5 divide-y divide-border border-t border-b border-border font-mono text-[11px]">
            <div className="flex justify-between gap-3 py-2">
              <dt className="text-muted-foreground uppercase tracking-[0.14em]">
                ANO
              </dt>
              <dd className="text-right text-foreground">{artwork.year}</dd>
            </div>
            <div className="flex justify-between gap-3 py-2">
              <dt className="text-muted-foreground uppercase tracking-[0.14em]">
                DIMENSÕES
              </dt>
              <dd className="text-right text-foreground">
                {artwork.dimensions}
              </dd>
            </div>
            <div className="flex justify-between gap-3 py-2">
              <dt className="text-muted-foreground uppercase tracking-[0.14em]">
                TIRAGEM
              </dt>
              <dd className="text-right text-foreground">{artwork.edition}</dd>
            </div>
            <div className="py-2.5">
              <dt className="text-muted-foreground uppercase tracking-[0.14em]">
                TÉCNICA &amp; PAPEL
              </dt>
              <dd className="mt-1 leading-relaxed text-foreground/90">
                {artwork.technique}
              </dd>
            </div>
          </dl>

          {/* Texto curatorial pessoal em serif */}
          <div className="mt-5 space-y-3.5 font-serif text-[15.5px] leading-[1.72] text-foreground/88">
            {artwork.curatorialNote.map((paragraph, index) => (
              <p key={index}>{paragraph}</p>
            ))}
          </div>
        </div>

        {/* Rodapé de aquisição (quando disponível) */}
        <div className="shrink-0 border-t border-border bg-background px-6 py-5">
          {isAvailable ? (
            <div>
              <div className="mb-3.5 flex items-baseline justify-between">
                <span className="font-mono text-[10px] tracking-[0.18em] text-muted-foreground uppercase">
                  TIRAGEM ASSINADA
                </span>
                {artwork.price !== undefined ? (
                  <span className="font-mono text-base font-medium tracking-tight text-foreground tabular-nums">
                    {formatCurrencyBRL(artwork.price)}
                  </span>
                ) : null}
              </div>

              <button
                type="button"
                onClick={() => onOpenPurchase(artwork)}
                className="flex h-11 w-full items-center justify-center border border-foreground bg-foreground px-5 font-mono text-xs tracking-[0.2em] text-background uppercase transition-colors hover:bg-transparent hover:text-foreground cursor-pointer focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-foreground"
              >
                Adquirir obra
              </button>
            </div>
          ) : (
            <div className="py-1">
              <p className="font-mono text-[10px] tracking-[0.18em] text-muted-foreground uppercase">
                ACERVO PARTICULAR
              </p>
              <p className="mt-1 font-serif text-sm italic text-muted-foreground">
                Exemplar fora de circulação comercial; mantido para registro de série.
              </p>
            </div>
          )}
        </div>
      </aside>
    </section>
  );
}
