"use client";

import * as React from "react";
import Image from "next/image";
import Link from "next/link";
import { ArrowLeft, ArrowRight, ArrowUpRight, X } from "lucide-react";
import type { WorkFolioItem } from "@/data/dark-feed";
import { cn } from "@/lib/utils";

export interface ArtworkFolioViewerProps {
  seriesTitle: string;
  items: readonly WorkFolioItem[];
  initialIndex: number;
  onClose: () => void;
}

/**
 * Visualizador Interativo Folheável em Tela Cheia (Folio / Lightbox).
 * Conectado ao `onFileSelect` do `GlassFolder`.
 * Suporta teclado (ArrowLeft, ArrowRight, Escape), botões, swipe mobile e barra de miniaturas.
 */
export function ArtworkFolioViewer({
  seriesTitle,
  items,
  initialIndex,
  onClose,
}: ArtworkFolioViewerProps) {
  const safeInitial =
    initialIndex >= 0 && initialIndex < items.length ? initialIndex : 0;
  const [currentIndex, setCurrentIndex] = React.useState(safeInitial);
  const touchStartXRef = React.useRef<number | null>(null);
  const closeRef = React.useRef<HTMLButtonElement | null>(null);

  const current = items[currentIndex] ?? items[0];

  const goPrev = React.useCallback(() => {
    setCurrentIndex((prev) => (prev - 1 + items.length) % items.length);
  }, [items.length]);

  const goNext = React.useCallback(() => {
    setCurrentIndex((prev) => (prev + 1) % items.length);
  }, [items.length]);

  React.useEffect(() => {
    const previousOverflow = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    closeRef.current?.focus();

    const handleKeyDown = (event: KeyboardEvent) => {
      if (event.key === "Escape") {
        event.preventDefault();
        onClose();
      } else if (event.key === "ArrowLeft") {
        event.preventDefault();
        goPrev();
      } else if (event.key === "ArrowRight") {
        event.preventDefault();
        goNext();
      }
    };

    window.addEventListener("keydown", handleKeyDown);
    return () => {
      document.body.style.overflow = previousOverflow;
      window.removeEventListener("keydown", handleKeyDown);
    };
  }, [goNext, goPrev, onClose]);

  if (!current) return null;

  const handleTouchStart = (event: React.TouchEvent<HTMLDivElement>) => {
    touchStartXRef.current = event.touches[0]?.clientX ?? null;
  };

  const handleTouchEnd = (event: React.TouchEvent<HTMLDivElement>) => {
    if (touchStartXRef.current === null) return;
    const endX = event.changedTouches[0]?.clientX ?? touchStartXRef.current;
    const delta = endX - touchStartXRef.current;
    touchStartXRef.current = null;
    if (Math.abs(delta) > 48) {
      if (delta < 0) goNext();
      else goPrev();
    }
  };

  const counterLabel = `${String(currentIndex + 1).padStart(2, "0")} / ${String(
    items.length
  ).padStart(2, "0")}`;

  return (
    <div
      role="dialog"
      aria-modal="true"
      aria-label={`Visualizador da pasta ${seriesTitle}`}
      className="fixed inset-0 z-[60] flex flex-col bg-black/95 text-[#F5F5F7] backdrop-blur-xl"
    >
      {/* Topo discreto */}
      <header className="flex items-center justify-between border-b border-white/[0.08] px-5 py-4 sm:px-8">
        <div className="flex items-center gap-3">
          <span className="font-mono text-xs tracking-[0.16em] text-[#8E8E93] uppercase">
            {seriesTitle}
          </span>
          <span aria-hidden="true" className="text-white/20">
            /
          </span>
          <span
            aria-live="polite"
            className="font-mono text-xs tracking-[0.16em] text-white tabular-nums"
          >
            {counterLabel}
          </span>
        </div>

        <button
          ref={closeRef}
          type="button"
          onClick={onClose}
          aria-label="Fechar visualizador"
          className="inline-flex items-center gap-1.5 rounded-full border border-white/15 bg-[#111113] px-3.5 py-1.5 font-mono text-[11px] tracking-[0.12em] text-[#F5F5F7] uppercase transition-colors hover:border-white hover:text-white cursor-pointer"
        >
          <span>Fechar</span>
          <X className="size-3.5" aria-hidden="true" />
        </button>
      </header>

      {/* Palco central da obra em alta resolução com amplo espaço negativo */}
      <div
        onTouchStart={handleTouchStart}
        onTouchEnd={handleTouchEnd}
        className="relative flex min-h-0 flex-1 items-center justify-center px-4 py-6 sm:px-16 sm:py-10"
      >
        {items.length > 1 ? (
          <button
            type="button"
            onClick={goPrev}
            aria-label="Obra anterior"
            className="hidden sm:inline-flex absolute left-6 top-1/2 -translate-y-1/2 size-11 items-center justify-center rounded-full border border-white/15 bg-[#111113]/90 text-[#F5F5F7] transition-colors hover:border-white hover:bg-white hover:text-[#09090B] cursor-pointer"
          >
            <ArrowLeft className="size-4" aria-hidden="true" />
          </button>
        ) : null}

        <div
          data-artwork-preserved="true"
          className="relative h-full w-full max-w-4xl"
        >
          <Image
            src={current.image}
            alt={current.alt}
            fill
            priority
            sizes="(max-width: 768px) 94vw, 80vw"
            className="artwork-surface object-contain"
          />
        </div>

        {items.length > 1 ? (
          <button
            type="button"
            onClick={goNext}
            aria-label="Próxima obra"
            className="hidden sm:inline-flex absolute right-6 top-1/2 -translate-y-1/2 size-11 items-center justify-center rounded-full border border-white/15 bg-[#111113]/90 text-[#F5F5F7] transition-colors hover:border-white hover:bg-white hover:text-[#09090B] cursor-pointer"
          >
            <ArrowRight className="size-4" aria-hidden="true" />
          </button>
        ) : null}
      </div>

      {/* Ficha técnica + navegação mobile + barra de miniaturas */}
      <footer className="border-t border-white/[0.08] bg-[#09090B]/95 px-5 py-5 sm:px-8">
        <div className="mx-auto flex w-full max-w-5xl flex-col gap-5">
          <div className="flex flex-col gap-4 sm:flex-row sm:items-end sm:justify-between">
            <div className="space-y-1">
              <h2 className="font-serif text-2xl text-[#F5F5F7] sm:text-3xl">
                {current.title}
              </h2>
              <p className="font-mono text-[11px] tracking-[0.06em] text-[#8E8E93]">
                {current.technique} · {current.dimensions} · {current.year} ·{" "}
                {current.edition}
              </p>
            </div>

            <div className="flex flex-wrap items-center gap-3">
              {items.length > 1 ? (
                <div className="flex items-center gap-2 sm:hidden">
                  <button
                    type="button"
                    onClick={goPrev}
                    aria-label="Obra anterior"
                    className="inline-flex size-9 items-center justify-center rounded-full border border-white/15 bg-[#111113] text-[#F5F5F7]"
                  >
                    <ArrowLeft className="size-4" aria-hidden="true" />
                  </button>
                  <button
                    type="button"
                    onClick={goNext}
                    aria-label="Próxima obra"
                    className="inline-flex size-9 items-center justify-center rounded-full border border-white/15 bg-[#111113] text-[#F5F5F7]"
                  >
                    <ArrowRight className="size-4" aria-hidden="true" />
                  </button>
                </div>
              ) : null}

              <Link
                href={`/galeria/${current.slug}`}
                onClick={onClose}
                className="inline-flex items-center gap-1.5 rounded-full border border-white/25 bg-white/10 px-4 py-2 font-mono text-[11px] tracking-[0.12em] text-white uppercase transition-colors hover:bg-white hover:text-[#09090B]"
              >
                <span>Ver detalhes / Disponibilidade</span>
                <ArrowUpRight className="size-3.5" aria-hidden="true" />
              </Link>
            </div>
          </div>

          {/* Barra inferior de miniaturas para saltar entre páginas/obras */}
          {items.length > 1 ? (
            <div
              role="tablist"
              aria-label="Obras nesta pasta"
              className="no-scrollbar flex items-center gap-2.5 overflow-x-auto pb-1"
            >
              {items.map((item, idx) => {
                const active = idx === currentIndex;
                return (
                  <button
                    key={item.id}
                    type="button"
                    role="tab"
                    aria-selected={active}
                    aria-label={`Ir para ${item.title}`}
                    onClick={() => setCurrentIndex(idx)}
                    className={cn(
                      "relative h-12 w-12 shrink-0 overflow-hidden rounded-lg border transition-all cursor-pointer",
                      active
                        ? "border-white ring-1 ring-white scale-105 opacity-100"
                        : "border-white/15 opacity-50 hover:opacity-90"
                    )}
                  >
                    <Image
                      src={item.image}
                      alt={item.title}
                      fill
                      sizes="48px"
                      className="artwork-surface object-cover"
                    />
                  </button>
                );
              })}
            </div>
          ) : null}
        </div>
      </footer>
    </div>
  );
}
