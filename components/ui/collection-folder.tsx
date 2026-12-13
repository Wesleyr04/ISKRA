"use client";

import * as React from "react";
import Image from "next/image";
import { AnimatePresence, motion, useReducedMotion } from "motion/react";
import { formatPriceBRL, type ArtPiece } from "@/lib/artworks";
import { cn } from "@/lib/utils";

export interface CollectionFolderProps {
  artworks: readonly ArtPiece[];
  activeId?: string;
  isOpen?: boolean;
  defaultOpen?: boolean;
  onOpenChange?: (open: boolean) => void;
  onSelect?: (artwork: ArtPiece) => void;
  onOpenDetails?: (artwork: ArtPiece) => void;
  className?: string;
}

const FOLDER_SPRING = {
  type: "spring" as const,
  stiffness: 260,
  damping: 28,
};

export function CollectionFolder({
  artworks,
  activeId,
  isOpen: controlledOpen,
  defaultOpen = false,
  onOpenChange,
  onSelect,
  onOpenDetails,
  className,
}: CollectionFolderProps) {
  const shouldReduceMotion = useReducedMotion();
  const [internalOpen, setInternalOpen] = React.useState(defaultOpen);
  const [isCoverHovered, setIsCoverHovered] = React.useState(false);
  const [hoveredPieceId, setHoveredPieceId] = React.useState<string | null>(
    null
  );

  const isOpen = controlledOpen !== undefined ? controlledOpen : internalOpen;

  const setOpen = React.useCallback(
    (next: boolean) => {
      if (controlledOpen === undefined) {
        setInternalOpen(next);
      }
      if (!next) {
        setIsCoverHovered(false);
        setHoveredPieceId(null);
      }
      onOpenChange?.(next);
    },
    [controlledOpen, onOpenChange]
  );

  const transition = shouldReduceMotion
    ? { duration: 0.16, ease: "easeOut" as const }
    : FOLDER_SPRING;

  const previewPieces = artworks.slice(0, 3);
  const totalFormatted = String(artworks.length).padStart(2, "0");

  return (
    <div
      className={cn(
        "relative flex w-full flex-col items-center justify-center select-none",
        className
      )}
    >
      <AnimatePresence mode="wait" initial={false}>
        {!isOpen ? (
          /* ESTADO 1 — PASTA FECHADA (ESCALA IMPONENTE + PRÉVIA REAL DE OBRAS) */
          <motion.div
            key="architectural-folder-closed"
            initial={
              shouldReduceMotion
                ? { opacity: 0 }
                : { opacity: 0, y: 12, scale: 0.98 }
            }
            animate={{ opacity: 1, y: 0, scale: 1 }}
            exit={
              shouldReduceMotion
                ? { opacity: 0 }
                : { opacity: 0, y: -10, scale: 0.98 }
            }
            transition={transition}
            className="flex flex-col items-center"
          >
            {/* Conjunto físico da pasta com margem direita para acomodar as obras saindo */}
            <div
              onMouseEnter={() => setIsCoverHovered(true)}
              onMouseLeave={() => setIsCoverHovered(false)}
              className="relative pr-9 sm:pr-14"
            >
              {/* Aba traseira da pasta física */}
              <div
                aria-hidden="true"
                className="absolute top-2 bottom-2 left-2 right-7 sm:right-11 rounded-none border border-[#141413]/20 bg-[#DDD6C7]"
              />

              {/* Prévia visual real: 3 obras coloridas saindo discretamente pela lateral direita */}
              {previewPieces.map((piece, idx) => {
                const restX = (idx + 1) * 14 + 4;
                const hoverX = (idx + 1) * 21 + 10;
                const restY = (idx - 1) * 14;
                const hoverY = (idx - 1) * 18 - 4;
                const restRotate = (idx - 1) * 1.4;
                const hoverRotate = (idx - 1) * 2.4;

                return (
                  <motion.div
                    key={piece.id}
                    aria-hidden="true"
                    animate={
                      shouldReduceMotion
                        ? { x: restX, y: restY, rotate: restRotate }
                        : isCoverHovered
                          ? { x: hoverX, y: hoverY, rotate: hoverRotate }
                          : { x: restX, y: restY, rotate: restRotate }
                    }
                    transition={transition}
                    style={{ zIndex: 3 - idx }}
                    className="pointer-events-none absolute top-5 bottom-5 left-6 right-9 sm:right-14 rounded-none border border-[#141413]/25 bg-[#FAF8F3] p-1.5"
                  >
                    <div className="relative h-full w-full overflow-hidden rounded-none">
                      <Image
                        src={piece.src}
                        alt=""
                        fill
                        sizes="360px"
                        className="object-cover object-right"
                      />
                    </div>
                  </motion.div>
                );
              })}

              {/* Capa frontal em papel cartão encorpado (#E7E1D5), cantos retos, sem sombra borrada */}
              <motion.button
                type="button"
                onClick={() => setOpen(true)}
                onFocus={() => setIsCoverHovered(true)}
                onBlur={() => setIsCoverHovered(false)}
                aria-expanded={false}
                aria-label="Abrir pasta ISKRA — COLEÇÃO 01"
                animate={
                  shouldReduceMotion
                    ? { x: 0, y: 0 }
                    : isCoverHovered
                      ? { x: -4, y: -3 }
                      : { x: 0, y: 0 }
                }
                transition={transition}
                style={{
                  zIndex: 10,
                  backgroundImage:
                    "radial-gradient(rgba(20,20,19,0.04) 0.75px, transparent 0.75px)",
                  backgroundSize: "10px 10px",
                }}
                className={cn(
                  "group relative flex w-[300px] sm:w-[380px] xl:w-[400px] max-w-[min(400px,46vh)] sm:max-w-[min(400px,48vh)] aspect-[4/5] flex-col justify-between",
                  "rounded-none border border-[#141413]/25 bg-[#E7E1D5] p-6 sm:p-8 text-left text-[#141413] cursor-pointer",
                  "focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-[#141413]"
                )}
              >
                {/* Linha vertical de vinco de encadernação de 1px */}
                <div
                  aria-hidden="true"
                  className="pointer-events-none absolute inset-y-0 left-4 border-l border-[#141413]/15"
                />

                {/* Topo diagramado da capa */}
                <div className="pl-3 flex items-center justify-between border-b border-[#141413]/15 pb-3.5 font-mono text-[11px] tracking-[0.2em] text-[#141413]/70 uppercase">
                  <span>COLEÇÃO Nº 01</span>
                  <span className="tabular-nums">{totalFormatted} OBRAS</span>
                </div>

                {/* Bloco tipográfico central direto na capa (sem etiqueta branca colada) */}
                <div className="pl-3 my-auto py-6">
                  <p className="font-mono text-[10px] tracking-[0.24em] text-[#141413]/55 uppercase">
                    ARQUIVO DE TIRAGENS FINE ART
                  </p>
                  <h1 className="mt-3 text-2xl sm:text-[28px] font-semibold leading-[1.08] tracking-tight text-[#141413] uppercase">
                    ISKRA —
                    <br />
                    COLEÇÃO 01
                  </h1>
                  <div
                    aria-hidden="true"
                    className="my-5 h-px w-12 bg-[#141413]/30"
                  />
                  <dl className="space-y-1 font-mono text-[11px] tracking-[0.14em] text-[#141413]/70 uppercase">
                    <div className="flex justify-between">
                      <dt className="text-[#141413]/50">SUPORTE</dt>
                      <dd>ALGODÃO 308–350G</dd>
                    </div>
                    <div className="flex justify-between">
                      <dt className="text-[#141413]/50">ANO</dt>
                      <dd>2026</dd>
                    </div>
                  </dl>
                </div>

                {/* Rodapé da capa com ação clara ABRIR COLEÇÃO */}
                <div className="pl-3 flex items-center justify-between border-t border-[#141413]/20 pt-4">
                  <span className="font-mono text-xs font-semibold tracking-[0.22em] text-[#141413] uppercase">
                    ABRIR COLEÇÃO
                  </span>
                  <span
                    aria-hidden="true"
                    className="font-mono text-sm text-[#141413] transition-transform duration-200 group-hover:translate-x-1.5"
                  >
                    →
                  </span>
                </div>
              </motion.button>
            </div>
          </motion.div>
        ) : (
          /* ESTADO 2 — PASTA ABERTA (PRANCHAS LADO A LADO COM CANTOS RETOS) */
          <motion.div
            key="architectural-folder-open"
            initial={
              shouldReduceMotion ? { opacity: 0 } : { opacity: 0, y: 10 }
            }
            animate={{ opacity: 1, y: 0 }}
            exit={shouldReduceMotion ? { opacity: 0 } : { opacity: 0, y: 6 }}
            transition={transition}
            className="mx-auto flex w-full max-w-[1320px] flex-col"
          >
            {/* Cabeçalho seco da pasta aberta + comando FECHAR PASTA */}
            <div className="mb-4 flex items-center justify-between border-b border-[#141413]/15 pb-3">
              <div className="flex items-center gap-3 font-mono text-[11px] tracking-[0.2em] text-[#141413]/70 uppercase">
                <span className="font-semibold text-[#141413]">
                  ISKRA — COLEÇÃO 01
                </span>
                <span aria-hidden="true">/</span>
                <span className="hidden sm:inline">
                  {totalFormatted} PRANCHAS DISPONÍVEIS
                </span>
              </div>

              <button
                type="button"
                onClick={() => setOpen(false)}
                className="inline-flex items-center gap-2 rounded-none border border-[#141413]/25 bg-transparent px-3.5 py-1.5 font-mono text-[11px] font-medium tracking-[0.2em] text-[#141413] uppercase transition-colors hover:bg-[#141413] hover:text-[#F4F1EA] cursor-pointer focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-[#141413]"
              >
                <span aria-hidden="true">×</span>
                <span>FECHAR PASTA</span>
              </button>
            </div>

            {/* Interior da pasta aberta em papel cartão (#E7E1D5) com pranchas retas */}
            <div
              onMouseLeave={() => setHoveredPieceId(null)}
              className="w-full rounded-none border border-[#141413]/20 bg-[#E7E1D5] p-4 sm:p-6"
            >
              <div
                className={cn(
                  "flex gap-4 overflow-x-auto snap-x snap-mandatory",
                  "[&::-webkit-scrollbar]:hidden [-ms-overflow-style:none] [scrollbar-width:none]",
                  "md:grid md:grid-cols-5 md:gap-4 lg:gap-5 md:overflow-visible"
                )}
              >
                {artworks.map((piece, index) => {
                  const isSelected = piece.id === activeId;
                  const isHovered = hoveredPieceId === piece.id;
                  const indexLabel = String(index + 1).padStart(2, "0");

                  return (
                    <motion.button
                      key={piece.id}
                      type="button"
                      aria-pressed={isSelected}
                      aria-label={`Obra ${indexLabel}: ${piece.title}, ${formatPriceBRL(piece.price)}`}
                      initial={
                        shouldReduceMotion
                          ? { opacity: 0 }
                          : { opacity: 0, y: 14 }
                      }
                      animate={{
                        opacity: 1,
                        y: shouldReduceMotion
                          ? 0
                          : isHovered
                            ? -6
                            : isSelected
                              ? -3
                              : 0,
                      }}
                      transition={
                        shouldReduceMotion
                          ? { duration: 0.12 }
                          : {
                              ...FOLDER_SPRING,
                              delay: isHovered ? 0 : index * 0.035,
                            }
                      }
                      onMouseEnter={() => setHoveredPieceId(piece.id)}
                      onFocus={() => setHoveredPieceId(piece.id)}
                      onBlur={() =>
                        setHoveredPieceId((curr) =>
                          curr === piece.id ? null : curr
                        )
                      }
                      onClick={() => {
                        if (isSelected) {
                          onOpenDetails?.(piece);
                        } else {
                          onSelect?.(piece);
                        }
                      }}
                      className="group flex w-[180px] shrink-0 snap-start flex-col text-left cursor-pointer md:w-auto focus-visible:outline-none"
                    >
                      {/* Moldura fina reta da prancha */}
                      <div
                        className={cn(
                          "w-full rounded-none border p-2 transition-colors duration-150",
                          isSelected
                            ? "border-[#141413] bg-[#FDFCFA]"
                            : "border-[#141413]/20 bg-[#F8F5EE] group-hover:border-[#141413]/60"
                        )}
                      >
                        <div className="relative w-full aspect-[5/7] overflow-hidden rounded-none bg-[#DDD6C7]">
                          <Image
                            src={piece.src}
                            alt={piece.title}
                            fill
                            sizes="(max-width: 768px) 180px, 16vw"
                            draggable={false}
                            className="aspect-[5/7] rounded-none object-cover select-none"
                          />
                        </div>
                      </div>

                      {/* Metadados secos abaixo da prancha: índice (01), título e preço */}
                      <div className="mt-2.5 flex items-baseline justify-between gap-2 font-mono text-[11px] tabular-nums">
                        <span
                          className={cn(
                            "tracking-[0.16em]",
                            isSelected
                              ? "font-semibold text-[#141413]"
                              : "text-[#141413]/55"
                          )}
                        >
                          {indexLabel}
                        </span>
                        <span className="text-[#141413]/85">
                          {formatPriceBRL(piece.price)}
                        </span>
                      </div>

                      <p
                        className={cn(
                          "mt-1 truncate text-xs tracking-tight text-[#141413] lg:text-[13px]",
                          isSelected
                            ? "font-semibold underline underline-offset-4 decoration-[#141413]/40"
                            : "font-medium"
                        )}
                      >
                        {piece.title}
                      </p>
                    </motion.button>
                  );
                })}
              </div>
            </div>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
}
