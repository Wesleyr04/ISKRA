"use client";

import * as React from "react";
import Image from "next/image";
import { AnimatePresence, motion, useReducedMotion } from "motion/react";
import type { ArtPiece } from "@/lib/artworks";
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

const PRINT_TILTS = [-2.1, -0.9, 0, 1.1, 2.2];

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

  const totalCountFormatted = String(artworks.length).padStart(2, "0");

  return (
    <div
      className={cn(
        "relative flex w-full flex-col items-center justify-center select-none",
        className
      )}
    >
      <AnimatePresence mode="wait" initial={false}>
        {!isOpen ? (
          /* ESTADO 1 — PASTA FECHADA */
          <motion.div
            key="collection-folder-closed"
            initial={
              shouldReduceMotion
                ? { opacity: 0 }
                : { opacity: 0, scale: 0.96, y: 10 }
            }
            animate={{ opacity: 1, scale: 1, y: 0 }}
            exit={
              shouldReduceMotion
                ? { opacity: 0 }
                : { opacity: 0, scale: 0.97, y: -8 }
            }
            transition={transition}
            className="flex flex-col items-center"
          >
            <div
              onMouseEnter={() => setIsCoverHovered(true)}
              onMouseLeave={() => setIsCoverHovered(false)}
              className="relative"
            >
              {/* Contracapa traseira em papel cartão arquivístico */}
              <div
                aria-hidden="true"
                className="absolute inset-0 translate-x-1.5 translate-y-1.5 rounded-[14px] border border-[#CFC7B8] bg-[#DFD8CA] shadow-[0_22px_48px_-20px_rgba(26,25,23,0.22)]"
              />

              {/* Folhas internas em branco algodão (#FDFCFA) levemente desalinhadas */}
              <motion.div
                aria-hidden="true"
                animate={
                  shouldReduceMotion
                    ? { x: 5, y: -3, rotate: 1.1 }
                    : isCoverHovered
                      ? { x: 11, y: -7, rotate: 2.4 }
                      : { x: 5, y: -3, rotate: 1.1 }
                }
                transition={transition}
                className="absolute inset-x-3 inset-y-2.5 rounded-[10px] border border-[#E5E0D5] bg-[#FDFCFA] shadow-2xs"
              />
              <motion.div
                aria-hidden="true"
                animate={
                  shouldReduceMotion
                    ? { x: 3, y: 2, rotate: -0.7 }
                    : isCoverHovered
                      ? { x: 8, y: -3, rotate: -1.4 }
                      : { x: 3, y: 2, rotate: -0.7 }
                }
                transition={transition}
                className="absolute inset-x-2.5 inset-y-3 rounded-[10px] border border-[#E2DDD2] bg-[#FAF8F3] shadow-2xs"
              />
              <motion.div
                aria-hidden="true"
                animate={
                  shouldReduceMotion
                    ? { x: 2, y: 5, rotate: 0.5 }
                    : isCoverHovered
                      ? { x: 6, y: 4, rotate: 1.2 }
                      : { x: 2, y: 5, rotate: 0.5 }
                }
                transition={transition}
                className="absolute inset-x-3 inset-y-3.5 rounded-[10px] border border-[#E5E0D5] bg-[#FDFCFA]"
              />

              {/* Capa principal em linho / papel cartão arquivístico (#EAE4D8) */}
              <motion.button
                type="button"
                onClick={() => setOpen(true)}
                onFocus={() => setIsCoverHovered(true)}
                onBlur={() => setIsCoverHovered(false)}
                aria-expanded={false}
                aria-label="Abrir pasta de coleção Arquivo de Ateliê Iskra"
                animate={
                  shouldReduceMotion
                    ? { y: 0, rotate: 0 }
                    : isCoverHovered
                      ? { y: -5, rotate: -0.55 }
                      : { y: 0, rotate: 0 }
                }
                transition={transition}
                className={cn(
                  "group relative flex w-[300px] sm:w-[340px] aspect-[3/4] flex-col justify-between overflow-visible rounded-[14px]",
                  "border border-[#D5CEC0] bg-[#EAE4D8] p-6 sm:p-7 text-left text-[#1A1917] cursor-pointer",
                  "shadow-[0_24px_50px_-18px_rgba(26,25,23,0.2)] transition-shadow duration-300",
                  "hover:shadow-[0_32px_64px_-20px_rgba(26,25,23,0.26)]",
                  "focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-4 focus-visible:ring-offset-background"
                )}
                style={{
                  backgroundImage:
                    "radial-gradient(rgba(26,25,23,0.035) 0.75px, transparent 0.75px), linear-gradient(155deg, #EDE8DD 0%, #EAE4D8 52%, #E2DBD0 100%)",
                  backgroundSize: "12px 12px, 100% 100%",
                }}
              >
                {/* Lombada arquivística vincada à esquerda */}
                <div
                  aria-hidden="true"
                  className="pointer-events-none absolute inset-y-0 left-0 w-3.5 rounded-l-[13px] border-r border-[#D5CEC0]/90 bg-[#DFD8CA]/55"
                />

                {/* Clipe metálico fino minimalista no canto superior */}
                <div
                  aria-hidden="true"
                  className="pointer-events-none absolute -top-2 right-9 flex flex-col items-center"
                >
                  <div className="h-6 w-3.5 rounded-full border-[1.5px] border-[#8A8479] bg-transparent shadow-[0_1px_2px_rgba(26,25,23,0.12)]" />
                  <div className="-mt-3.5 h-3 w-1.5 rounded-full border border-[#8A8479]/80" />
                </div>

                {/* Prendedor grafite fosco na lateral direita */}
                <motion.div
                  layoutId="iskra-folder-clasp"
                  aria-hidden="true"
                  transition={transition}
                  className="pointer-events-none absolute top-1/2 -right-2.5 flex h-11 w-5 -translate-y-1/2 items-center justify-center rounded-[5px] border border-[#1A1917] bg-[#2B2926] shadow-[0_4px_10px_rgba(26,25,23,0.25)]"
                >
                  <span className="size-1.5 rounded-full border border-[#EAE4D8]/45 bg-[#1A1917]" />
                </motion.div>

                {/* Topo da Capa */}
                <div className="relative pl-2 flex items-center justify-between border-b border-[#D5CEC0] pb-3.5">
                  <span className="font-mono text-[11px] font-medium tracking-[0.26em] text-[#1A1917] uppercase">
                    COLEÇÃO 01
                  </span>
                  <span className="font-mono text-[10px] tracking-[0.18em] text-[#6E6A63] uppercase">
                    {totalCountFormatted} OBRAS
                  </span>
                </div>

                {/* Centro da Capa — Etiqueta Arquivística Embutida */}
                <div className="relative my-auto ml-2 rounded-[8px] border border-[#D3CBBc] bg-[#FDFCFA]/85 px-4 py-6 shadow-[inset_0_1px_0_rgba(255,255,255,0.8),0_4px_14px_-8px_rgba(26,25,23,0.14)]">
                  <span className="block font-mono text-[9px] tracking-[0.24em] text-[#6E6A63] uppercase">
                    PORTFÓLIO FINE ART
                  </span>
                  <h2 className="mt-2 font-mono text-sm sm:text-[15px] font-semibold leading-snug tracking-[0.14em] text-[#1A1917] uppercase">
                    ARQUIVO DE ATELIÊ — ISKRA
                  </h2>
                  <div
                    aria-hidden="true"
                    className="my-3.5 h-px w-10 bg-[#D5CEC0]"
                  />
                  <p className="font-mono text-[10px] tracking-[0.2em] text-[#6E6A63] uppercase">
                    TIRAGENS LIMITADAS · 2026
                  </p>
                </div>

                {/* Rodapé da Capa */}
                <div className="relative pl-2 flex items-center justify-between border-t border-[#D5CEC0] pt-3.5">
                  <span className="font-mono text-[10px] tracking-[0.22em] text-[#6E6A63] uppercase">
                    MANUSEAR COM CUIDADO
                  </span>
                  <span className="font-mono text-[10px] tracking-[0.14em] text-[#1A1917]/65">
                    100% ALGODÃO
                  </span>
                </div>
              </motion.button>
            </div>

            {/* Indicador clicável abaixo da pasta */}
            <button
              type="button"
              onClick={() => setOpen(true)}
              onMouseEnter={() => setIsCoverHovered(true)}
              onMouseLeave={() => setIsCoverHovered(false)}
              className="mt-6 inline-flex items-center gap-2 rounded-full px-4 py-1.5 font-mono text-[11px] font-medium tracking-[0.24em] text-foreground/85 uppercase transition-colors hover:bg-secondary/70 hover:text-foreground cursor-pointer focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring"
            >
              <span
                aria-hidden="true"
                className="size-1.5 rounded-full bg-foreground"
              />
              <span>ABRIR COLEÇÃO</span>
            </button>
          </motion.div>
        ) : (
          /* ESTADO 2 — PASTA ABERTA */
          <motion.div
            key="collection-folder-open"
            initial={
              shouldReduceMotion
                ? { opacity: 0 }
                : { opacity: 0, scale: 0.94, y: 12 }
            }
            animate={{ opacity: 1, scale: 1, y: 0 }}
            exit={
              shouldReduceMotion
                ? { opacity: 0 }
                : { opacity: 0, scale: 0.96, y: 8 }
            }
            transition={transition}
            className="flex w-full flex-col items-center"
          >
            {/* Mesa da Pasta Aberta (Díptico Horizontal) */}
            <div
              className="relative w-full rounded-[18px] border border-[#D5CEC0] bg-[#EAE4D8] p-4 sm:p-6 lg:p-7 shadow-[0_26px_60px_-22px_rgba(26,25,23,0.22)]"
              style={{
                backgroundImage:
                  "radial-gradient(rgba(26,25,23,0.03) 0.75px, transparent 0.75px), linear-gradient(90deg, #E5DFD3 0%, #EAE4D8 49.4%, #D2CABB 50%, #EAE4D8 50.6%, #ECE6DC 100%)",
                backgroundSize: "12px 12px, 100% 100%",
              }}
            >
              {/* Folhas internas em branco algodão empilhadas à direita (fundo arquivístico) */}
              <div
                aria-hidden="true"
                className="pointer-events-none absolute top-3.5 right-4 bottom-3.5 left-1/2 hidden rounded-[10px] border border-[#E4DFD4] bg-[#FAF8F3] rotate-[0.45deg] lg:block"
              />
              <div
                aria-hidden="true"
                className="pointer-events-none absolute top-4 right-5 bottom-4 left-[50.5%] hidden rounded-[10px] border border-[#E5E0D5] bg-[#FDFCFA] -rotate-[0.25deg] shadow-2xs lg:block"
              />

              {/* Clipe metálico fino no topo esquerdo da contracapa aberta */}
              <div
                aria-hidden="true"
                className="pointer-events-none absolute -top-2 left-10 flex flex-col items-center"
              >
                <div className="h-5 w-3.5 rounded-full border-[1.5px] border-[#8A8479]" />
              </div>

              {/* Prendedor grafite fosco deslizado para o canto inferior direito */}
              <motion.div
                layoutId="iskra-folder-clasp"
                aria-hidden="true"
                transition={transition}
                className="pointer-events-none absolute right-5 -bottom-2.5 flex h-5 w-11 items-center justify-center rounded-[5px] border border-[#1A1917] bg-[#2B2926] shadow-[0_4px_10px_rgba(26,25,23,0.24)]"
              >
                <span className="size-1.5 rounded-full border border-[#EAE4D8]/45 bg-[#1A1917]" />
              </motion.div>

              {/* Cabeçalho interno da pasta aberta (Contracapa esquerda + Folhas direita) */}
              <div className="relative z-10 mb-5 flex flex-wrap items-center justify-between gap-3 border-b border-[#D5CEC0]/90 pb-3.5">
                <div className="flex flex-wrap items-center gap-x-3 gap-y-1">
                  <span className="font-mono text-[11px] font-semibold tracking-[0.22em] text-[#1A1917] uppercase">
                    COLEÇÃO 01 · ARQUIVO DE ATELIÊ
                  </span>
                  <span
                    aria-hidden="true"
                    className="hidden text-[#B9B1A2] sm:inline"
                  >
                    /
                  </span>
                  <span className="font-mono text-[10px] tracking-[0.18em] text-[#6E6A63] uppercase">
                    TIRAGENS GICLÉE EM ALGODÃO
                  </span>
                </div>

                <span className="font-mono text-[10px] tracking-[0.18em] text-[#6E6A63] uppercase">
                  CLIQUE PARA SELECIONAR · 2× PARA FICHA
                </span>
              </div>

              {/* Fileira / Leque Horizontal de Prints & Polaroids Fine Art */}
              <div
                onMouseLeave={() => setHoveredPieceId(null)}
                className={cn(
                  "relative z-10 flex gap-3.5 overflow-x-auto snap-x snap-mandatory pt-2 pb-2 px-1",
                  "[&::-webkit-scrollbar]:hidden [-ms-overflow-style:none] [scrollbar-width:none]",
                  "md:grid md:grid-cols-5 md:gap-3.5 md:overflow-visible md:px-0 lg:gap-4"
                )}
              >
                {artworks.map((piece, index) => {
                  const isSelected = piece.id === activeId;
                  const isHovered = hoveredPieceId === piece.id;
                  const baseTilt = PRINT_TILTS[index % PRINT_TILTS.length] ?? 0;
                  const pieceNumber = String(index + 1).padStart(2, "0");
                  const shortPaper = piece.paper.split(" ").slice(0, 2).join(" ");

                  return (
                    <motion.button
                      key={piece.id}
                      type="button"
                      aria-pressed={isSelected}
                      aria-label={`Selecionar ${piece.title}, ${piece.dimensions}`}
                      initial={
                        shouldReduceMotion
                          ? { opacity: 0 }
                          : { opacity: 0, y: 18, scale: 0.94 }
                      }
                      animate={{
                        opacity: 1,
                        y: shouldReduceMotion
                          ? 0
                          : isHovered
                            ? -10
                            : isSelected
                              ? -6
                              : 0,
                        scale: shouldReduceMotion
                          ? 1
                          : isHovered
                            ? 1.03
                            : isSelected
                              ? 1.015
                              : 1,
                        rotate: shouldReduceMotion
                          ? 0
                          : isHovered || isSelected
                            ? 0
                            : baseTilt,
                      }}
                      transition={
                        shouldReduceMotion
                          ? { duration: 0.14 }
                          : {
                              ...FOLDER_SPRING,
                              delay: isHovered ? 0 : index * 0.03,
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
                      className={cn(
                        "group relative flex w-[188px] shrink-0 snap-center flex-col rounded-[10px] bg-[#FDFCFA] p-2.5 pb-3 text-left cursor-pointer md:w-auto",
                        "border transition-colors duration-200",
                        isSelected
                          ? "border-[#1A1917]/65 ring-1 ring-[#1A1917]/25 shadow-[0_20px_38px_-14px_rgba(26,25,23,0.26)] z-20"
                          : isHovered
                            ? "border-[#1A1917]/40 shadow-[0_18px_34px_-14px_rgba(26,25,23,0.22)] z-30"
                            : "border-[#DED8CC] shadow-[0_12px_26px_-14px_rgba(26,25,23,0.18)] z-10",
                        "focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring"
                      )}
                    >
                      {/* Imagem da obra em proporção 5:7 */}
                      <div className="relative w-full aspect-[5/7] overflow-hidden rounded-[5px] border border-black/8 bg-muted">
                        <Image
                          src={piece.src}
                          alt={piece.title}
                          fill
                          sizes="(max-width: 768px) 188px, 18vw"
                          draggable={false}
                          className="aspect-[5/7] object-cover select-none"
                        />
                      </div>

                      {/* Legenda estilo print / polaroid catalogada */}
                      <div className="mt-2.5 flex flex-col">
                        <div className="flex items-center justify-between gap-1.5">
                          <span className="font-mono text-[9px] tracking-[0.2em] text-[#6E6A63] uppercase">
                            OBRA {pieceNumber}
                          </span>
                          {isSelected ? (
                            <span className="inline-flex items-center gap-1 font-mono text-[9px] font-medium tracking-[0.14em] text-[#1A1917] uppercase">
                              <span
                                aria-hidden="true"
                                className="size-1 rounded-full bg-[#1A1917]"
                              />
                              ATIVA
                            </span>
                          ) : null}
                        </div>

                        <span className="mt-1 truncate text-xs font-medium tracking-tight text-[#1A1917] xl:text-[13px]">
                          {piece.title}
                        </span>

                        <span className="mt-0.5 truncate font-mono text-[10px] text-[#6E6A63]">
                          {piece.dimensions} · {shortPaper}
                        </span>
                      </div>
                    </motion.button>
                  );
                })}
              </div>

              {/* Rodapé arquivístico interno da pasta aberta */}
              <div className="relative z-10 mt-4 flex items-center justify-between border-t border-[#D5CEC0]/80 pt-3 font-mono text-[10px] tracking-[0.2em] text-[#6E6A63] uppercase">
                <span>BOLSO DE ARQUIVO · SÉRIE 2026</span>
                <span>MANUSEAR COM LUVAS DE ALGODÃO</span>
              </div>
            </div>

            {/* Botão discreto abaixo da pasta aberta para fechar */}
            <button
              type="button"
              onClick={() => setOpen(false)}
              className="mt-4 inline-flex items-center gap-1.5 rounded-full px-4 py-1.5 font-mono text-[11px] tracking-[0.22em] text-muted-foreground uppercase transition-colors hover:bg-secondary/70 hover:text-foreground cursor-pointer focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring"
            >
              <span aria-hidden="true" className="text-sm leading-none">
                ×
              </span>
              <span>FECHAR COLEÇÃO</span>
            </button>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
}
