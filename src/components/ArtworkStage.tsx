"use client";

import * as React from "react";
import Image from "next/image";
import { AnimatePresence, motion, useReducedMotion } from "motion/react";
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
  const shouldReduceMotion = useReducedMotion();
  const [isNoteExpanded, setIsNoteExpanded] = React.useState<boolean>(false);
  const touchStartXRef = React.useRef<number | null>(null);
  const noteScrollRef = React.useRef<HTMLDivElement | null>(null);

  const artwork = artworks[currentIndex] ?? artworks[0];

  React.useEffect(() => {
    noteScrollRef.current?.scrollTo({ top: 0 });
  }, [artwork?.id]);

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

  const toggleNote = () => {
    setIsNoteExpanded((prev) => {
      const next = !prev;
      if (next) {
        requestAnimationFrame(() => {
          noteScrollRef.current?.scrollTo({ top: 0 });
        });
      }
      return next;
    });
  };

  return (
    <section
      aria-label="Exibição principal de obras"
      className={cn(
        "relative flex h-full w-full flex-col justify-between bg-background",
        className
      )}
    >
      {/* CAMADA 1 (DOMINANTE): OBRA EM GRANDE ESCALA COM AMPLO ESPAÇO NEGATIVO */}
      <div
        onTouchStart={handleTouchStart}
        onTouchEnd={handleTouchEnd}
        className="relative flex min-h-[430px] flex-1 items-center justify-center px-6 pt-7 pb-3 sm:px-14 sm:pt-10 lg:min-h-0 lg:px-20 lg:pt-10 lg:pb-4 xl:px-28"
      >
        {/* Seta esquerda discreta no espaço negativo */}
        <button
          type="button"
          onClick={onPrev}
          aria-label="Obra anterior"
          className="hidden sm:inline-flex absolute left-5 lg:left-8 top-1/2 -translate-y-1/2 p-2.5 text-muted-foreground/55 transition-colors hover:text-foreground cursor-pointer focus-visible:outline-none focus-visible:text-foreground"
        >
          <ArrowLeft className="size-4 stroke-[1.4]" aria-hidden="true" />
        </button>

        {/* Obra livre de cartões comerciais, respeitando proporção e espaço negativo */}
        <AnimatePresence mode="wait" initial={false}>
          <motion.div
            key={artwork.id}
            initial={
              shouldReduceMotion ? { opacity: 0 } : { opacity: 0, y: 4 }
            }
            animate={{ opacity: 1, y: 0 }}
            exit={shouldReduceMotion ? { opacity: 0 } : { opacity: 0, y: -4 }}
            transition={{
              duration: shouldReduceMotion ? 0.1 : 0.32,
              ease: [0.22, 1, 0.36, 1],
            }}
            className="relative flex h-full w-full items-center justify-center"
          >
            <Image
              src={artwork.imageSrc}
              alt={artwork.imageAlt}
              width={1000}
              height={1400}
              preload
              sizes="(max-width: 640px) 88vw, (max-width: 1024px) 62vw, 50vw"
              className={cn(
                "h-auto w-auto max-w-full object-contain select-none shadow-[0_18px_44px_-26px_rgba(25,24,23,0.22)] transition-all duration-300",
                isNoteExpanded
                  ? "max-h-[52vh] lg:max-h-[calc(100vh-21rem)]"
                  : "max-h-[62vh] lg:max-h-[calc(100vh-13rem)]"
              )}
            />
          </motion.div>
        </AnimatePresence>

        {/* Seta direita discreta no espaço negativo */}
        <button
          type="button"
          onClick={onNext}
          aria-label="Próxima obra"
          className="hidden sm:inline-flex absolute right-5 lg:right-8 top-1/2 -translate-y-1/2 p-2.5 text-muted-foreground/55 transition-colors hover:text-foreground cursor-pointer focus-visible:outline-none focus-visible:text-foreground"
        >
          <ArrowRight className="size-4 stroke-[1.4]" aria-hidden="true" />
        </button>
      </div>

      {/* CAMADA 2 (SECUNDÁRIA): IDENTIFICAÇÃO DISCRETA & NOTA EDITORIAL EXPANSÍVEL */}
      <div className="shrink-0 px-6 pb-7 pt-2 sm:px-14 lg:px-20 lg:pb-7 xl:px-28">
        <div className="mx-auto w-full max-w-3xl border-t border-border/75 pt-4">
          {/* Linha de identificação silenciosa + controle contínuo do arquivo */}
          <div className="flex flex-wrap items-baseline justify-between gap-x-6 gap-y-2">
            <div className="flex flex-wrap items-baseline gap-x-3 gap-y-1">
              <h1 className="font-serif text-[20px] sm:text-[22px] leading-snug font-normal tracking-tight text-foreground">
                {artwork.title}
              </h1>
              <span className="font-mono text-[11px] tracking-[0.14em] text-muted-foreground">
                {artwork.year} · {artwork.dimensions}
              </span>
            </div>

            {/* Navegação horizontal discreta e índice */}
            <div className="flex items-center gap-3.5 font-mono text-[11px] tracking-[0.18em] text-muted-foreground">
              <button
                type="button"
                onClick={onPrev}
                aria-label="Ir para obra anterior"
                className="transition-colors hover:text-foreground cursor-pointer focus-visible:outline-none focus-visible:text-foreground"
              >
                ←
              </button>

              <div
                role="tablist"
                aria-label="Obras no arquivo"
                className="hidden items-center gap-1.5 md:flex"
              >
                {artworks.map((item, idx) => {
                  const active = idx === currentIndex;
                  return (
                    <button
                      key={item.id}
                      type="button"
                      role="tab"
                      aria-selected={active}
                      aria-label={`Obra ${idx + 1}: ${item.title}`}
                      onClick={() => onSelectIndex(idx)}
                      className={cn(
                        "h-px transition-all cursor-pointer focus-visible:outline-none",
                        active
                          ? "w-5 bg-foreground"
                          : "w-2 bg-muted-foreground/35 hover:bg-muted-foreground"
                      )}
                    />
                  );
                })}
              </div>

              <span aria-live="polite" className="tabular-nums text-foreground/85">
                {positionLabel}
              </span>

              <button
                type="button"
                onClick={onNext}
                aria-label="Ir para próxima obra"
                className="transition-colors hover:text-foreground cursor-pointer focus-visible:outline-none focus-visible:text-foreground"
              >
                →
              </button>
            </div>
          </div>

          {/* Nota Editorial — Concisa por padrão, com expansão e rolagem independente */}
          {!isNoteExpanded ? (
            <div className="mt-2.5 flex flex-col gap-2 sm:flex-row sm:items-baseline sm:justify-between sm:gap-6">
              <p className="max-w-2xl font-serif text-[14.5px] sm:text-[15px] leading-[1.65] text-muted-foreground">
                {artwork.editorialSummary}
              </p>

              <button
                type="button"
                onClick={toggleNote}
                aria-expanded={false}
                className="shrink-0 self-start font-mono text-[10px] tracking-[0.18em] text-foreground/80 uppercase underline-offset-4 transition-colors hover:text-foreground hover:underline cursor-pointer focus-visible:outline-none focus-visible:underline"
              >
                Nota editorial +
              </button>
            </div>
          ) : (
            <div className="mt-3.5">
              {/* Área de leitura da nota com rolagem independente quando o texto exigir */}
              <div
                ref={noteScrollRef}
                className="max-h-[34vh] lg:max-h-[24vh] overflow-y-auto pr-2 space-y-3 font-serif text-[15.5px] leading-[1.75] text-foreground/88"
              >
                {artwork.curatorialNote.map((paragraph, index) => (
                  <p key={index}>{paragraph}</p>
                ))}

                {/* Nível 4 da hierarquia: informações complementares e comerciais discretas e contextualizadas */}
                <div className="mt-4 border-t border-border/60 pt-3 font-mono text-[10.5px] leading-relaxed tracking-[0.1em] text-muted-foreground">
                  <p>
                    {artwork.technique} · {artwork.edition}.
                  </p>

                  {isAvailable ? (
                    <p className="mt-1">
                      <span>
                        Exemplar disponível no arquivo do ateliê
                        {artwork.price !== undefined
                          ? ` (${formatCurrencyBRL(artwork.price)})`
                          : ""}
                        .{" "}
                      </span>
                      <button
                        type="button"
                        onClick={() => onOpenPurchase(artwork)}
                        className="text-foreground underline underline-offset-4 transition-opacity hover:opacity-70 cursor-pointer focus-visible:outline-none"
                      >
                        Conversar sobre aquisição →
                      </button>
                    </p>
                  ) : (
                    <p className="mt-1">
                      Acervo particular · Mantido neste arquivo como registro de
                      pesquisa.
                    </p>
                  )}
                </div>
              </div>

              <div className="mt-3 flex items-center justify-between">
                <button
                  type="button"
                  onClick={toggleNote}
                  aria-expanded={true}
                  className="font-mono text-[10px] tracking-[0.18em] text-muted-foreground uppercase transition-colors hover:text-foreground cursor-pointer focus-visible:outline-none focus-visible:underline"
                >
                  Recolher nota −
                </button>

                {isAvailable ? (
                  <button
                    type="button"
                    onClick={() => onOpenPurchase(artwork)}
                    className="font-serif text-[13.5px] italic text-muted-foreground transition-colors hover:text-foreground cursor-pointer focus-visible:outline-none focus-visible:underline"
                  >
                    consultar disponibilidade no ateliê →
                  </button>
                ) : null}
              </div>
            </div>
          )}
        </div>
      </div>
    </section>
  );
}
