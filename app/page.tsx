"use client";

import * as React from "react";
import Image from "next/image";
import { AnimatePresence, motion, useReducedMotion } from "motion/react";
import { ArrowUpRight, X } from "lucide-react";
import {
  ARTWORKS,
  buildArtworkCheckoutUrl,
  formatPriceBRL,
  type ArtPiece,
} from "@/lib/artworks";
import { CollectionFolder } from "@/components/ui/collection-folder";
import { StudioFeed } from "@/components/studio-feed";

export default function IskraGalleryPage() {
  const shouldReduceMotion = useReducedMotion();
  const [isFolderOpen, setIsFolderOpen] = React.useState<boolean>(false);
  const [activeId, setActiveId] = React.useState<string>(ARTWORKS[0]?.id ?? "");
  const [modalArtwork, setModalArtwork] = React.useState<ArtPiece | null>(null);
  const closeButtonRef = React.useRef<HTMLButtonElement | null>(null);

  const activeIndex = React.useMemo(() => {
    const idx = ARTWORKS.findIndex((piece) => piece.id === activeId);
    return idx >= 0 ? idx : 0;
  }, [activeId]);

  const activeArtwork = ARTWORKS[activeIndex] ?? ARTWORKS[0];

  React.useEffect(() => {
    if (!modalArtwork) return;

    const previousOverflow = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    closeButtonRef.current?.focus();

    const handleKeyDown = (event: KeyboardEvent) => {
      if (event.key === "Escape") {
        setModalArtwork(null);
      }
    };

    window.addEventListener("keydown", handleKeyDown);
    return () => {
      document.body.style.overflow = previousOverflow;
      window.removeEventListener("keydown", handleKeyDown);
    };
  }, [modalArtwork]);

  const totalArtworksLabel = String(ARTWORKS.length).padStart(2, "0");
  const activeNumberLabel = String(activeIndex + 1).padStart(2, "0");

  return (
    <div className="min-h-screen flex flex-col bg-[#F4F1EA] text-[#141413]">
      {/* 1. Header Full-Bleed dividido pela grade arquitetônica de 1px */}
      <header className="sticky top-0 z-30 grid h-14 w-full grid-cols-2 border-b border-[#141413]/15 bg-[#F4F1EA] lg:grid-cols-12">
        {/* Bloco Esquerdo (alinhado exatamente à linha vertical do Feed) */}
        <div className="flex items-center px-6 lg:col-span-4 lg:border-r lg:border-[#141413]/15 xl:col-span-3">
          <a
            href="#colecao"
            className="font-mono text-sm font-semibold tracking-[0.32em] text-[#141413] uppercase transition-opacity hover:opacity-70 focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-[#141413]"
          >
            ISKRA
          </a>
        </div>

        {/* Bloco Direito (alinhado ao Palco da Coleção) */}
        <div className="flex items-center justify-end px-6 lg:col-span-8 lg:justify-between lg:px-8 xl:col-span-9">
          <span className="hidden font-mono text-[11px] tracking-[0.22em] text-[#141413]/60 uppercase lg:inline">
            COLEÇÃO 01 — 2026
          </span>

          <nav
            aria-label="Navegação principal"
            className="flex items-center gap-6 sm:gap-8"
          >
            <a
              href="#colecao"
              className="font-mono text-xs tracking-[0.18em] text-[#141413]/75 uppercase transition-colors hover:text-[#141413] focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-[#141413]"
            >
              Coleção
            </a>
            <a
              href="#catalogo"
              className="font-mono text-xs tracking-[0.18em] text-[#141413]/75 uppercase transition-colors hover:text-[#141413] focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-[#141413]"
            >
              Catálogo
            </a>
          </nav>
        </div>
      </header>

      <main className="flex-1">
        {/* 2. Primeira Dobra / Hero Full-Bleed (100% da largura, altura exata da viewport no desktop) */}
        <section
          id="colecao"
          aria-label="Coleção 01 e Feed do Ateliê"
          className="scroll-mt-14 grid min-h-[calc(100vh-3.5rem)] w-full grid-cols-1 border-b border-[#141413]/15 lg:h-[calc(100vh-3.5rem)] lg:min-h-[600px] lg:grid-cols-12"
        >
          {/* Coluna Esquerda — Feed / Ateliê integrado ao fundo off-white */}
          <div className="order-2 flex flex-col border-t border-[#141413]/15 lg:order-1 lg:col-span-4 lg:h-full lg:overflow-hidden lg:border-t-0 lg:border-r lg:border-[#141413]/15 xl:col-span-3">
            <StudioFeed />
          </div>

          {/* Coluna Direita — Palco da Coleção + Barra Inferior Fixa de 1px */}
          <div className="order-1 relative flex min-h-[560px] flex-col justify-between lg:order-2 lg:col-span-8 lg:h-full lg:min-h-0 lg:overflow-hidden xl:col-span-9">
            {/* Palco central da Pasta Física */}
            <div className="flex flex-1 flex-col items-center justify-center p-6 sm:p-8 lg:px-12 lg:py-6 min-h-0">
              <CollectionFolder
                artworks={ARTWORKS}
                activeId={activeId}
                isOpen={isFolderOpen}
                onOpenChange={setIsFolderOpen}
                onSelect={(piece) => setActiveId(piece.id)}
                onOpenDetails={(piece) => {
                  setActiveId(piece.id);
                  setModalArtwork(piece);
                }}
                className="w-full"
              />
            </div>

            {/* Barra inferior fixa dentro da coluna direita (dividida apenas por linha seca de 1px) */}
            {activeArtwork ? (
              <div className="shrink-0 border-t border-[#141413]/15 bg-[#F4F1EA] px-6 py-3.5 lg:px-8">
                <div className="flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
                  <div className="flex flex-wrap items-baseline gap-x-6 gap-y-1">
                    <div className="flex items-baseline gap-2.5">
                      <span className="font-mono text-[11px] tracking-[0.18em] text-[#141413]/50 tabular-nums">
                        {activeNumberLabel}
                      </span>
                      <span className="text-sm font-semibold tracking-tight text-[#141413]">
                        {activeArtwork.title}
                      </span>
                    </div>

                    <span className="font-mono text-xs text-[#141413]/65">
                      {activeArtwork.dimensions}
                    </span>

                    <span className="font-mono text-sm font-semibold tracking-tight text-[#141413] tabular-nums">
                      {formatPriceBRL(activeArtwork.price)}
                    </span>
                  </div>

                  <div className="flex items-center gap-2.5 sm:shrink-0">
                    <button
                      type="button"
                      onClick={() => setModalArtwork(activeArtwork)}
                      className="flex-1 sm:flex-initial h-10 rounded-none border border-[#141413]/25 bg-transparent px-5 font-mono text-xs tracking-[0.16em] text-[#141413] uppercase transition-colors hover:border-[#141413] hover:bg-[#141413]/5 cursor-pointer focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-[#141413]"
                    >
                      Detalhes
                    </button>

                    <a
                      href={buildArtworkCheckoutUrl(activeArtwork)}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="flex-1 sm:flex-initial inline-flex h-10 items-center justify-center gap-2 rounded-none bg-[#141413] px-6 font-mono text-xs font-medium tracking-[0.16em] text-[#F4F1EA] uppercase transition-opacity hover:opacity-85 focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-[#141413]"
                    >
                      <span>Comprar</span>
                      <ArrowUpRight className="size-3.5" aria-hidden="true" />
                    </a>
                  </div>
                </div>
              </div>
            ) : null}
          </div>
        </section>

        {/* 3. Catálogo Completo Full-Bleed (#catalogo) — Grid arquitetônico de linhas 1px */}
        <section
          id="catalogo"
          aria-labelledby="catalogo-heading"
          className="scroll-mt-14 w-full border-b border-[#141413]/15"
        >
          {/* Cabeçalho seco do Catálogo */}
          <div className="flex flex-wrap items-baseline justify-between gap-4 border-b border-[#141413]/15 px-6 py-6 lg:px-8">
            <div className="flex items-baseline gap-4">
              <h2
                id="catalogo-heading"
                className="text-xl font-semibold tracking-tight text-[#141413] uppercase sm:text-2xl"
              >
                CATÁLOGO COMPLETO
              </h2>
              <span className="hidden font-mono text-[11px] tracking-[0.2em] text-[#141413]/55 uppercase sm:inline">
                TIRAGENS LIMITADAS · PAPEL ALGODÃO
              </span>
            </div>

            <span className="font-mono text-xs tracking-[0.2em] text-[#141413]/65 uppercase tabular-nums">
              {totalArtworksLabel} OBRAS
            </span>
          </div>

          {/* Grid Full-Bleed separado por linhas secas de 1px */}
          <div className="grid w-full grid-cols-1 divide-y divide-[#141413]/15 sm:grid-cols-2 sm:divide-y-0 lg:grid-cols-3 xl:grid-cols-5">
            {ARTWORKS.map((piece, index) => {
              const indexFormatted = String(index + 1).padStart(2, "0");

              return (
                <article
                  key={piece.id}
                  className="group border-[#141413]/15 sm:border-r sm:border-b xl:border-b-0 last:border-r-0"
                >
                  <button
                    type="button"
                    onClick={() => setModalArtwork(piece)}
                    aria-label={`Abrir ficha técnica de ${piece.title}`}
                    className="flex h-full w-full flex-col justify-between p-6 text-left transition-colors hover:bg-[#EAE5DA]/60 cursor-pointer focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-inset focus-visible:ring-[#141413] lg:p-7"
                  >
                    <div>
                      <div className="mb-3 flex items-center justify-between font-mono text-[11px] tracking-[0.18em] text-[#141413]/55 uppercase">
                        <span>OBRA {indexFormatted}</span>
                        <span>{piece.dimensions}</span>
                      </div>

                      <div className="relative w-full aspect-[5/7] overflow-hidden rounded-none border border-[#141413]/15 bg-[#E7E1D5]">
                        <Image
                          src={piece.src}
                          alt={piece.title}
                          fill
                          sizes="(max-width: 640px) 92vw, (max-width: 1024px) 48vw, (max-width: 1280px) 32vw, 20vw"
                          className="aspect-[5/7] rounded-none object-cover transition-transform duration-500 ease-out group-hover:scale-[1.03] motion-reduce:transition-none motion-reduce:group-hover:scale-100"
                        />
                      </div>
                    </div>

                    <div className="mt-4 pt-3 border-t border-[#141413]/15">
                      <div className="flex items-baseline justify-between gap-3">
                        <h3 className="text-sm font-semibold tracking-tight text-[#141413]">
                          {piece.title}
                        </h3>
                        <span className="shrink-0 font-mono text-sm font-medium text-[#141413] tabular-nums">
                          {formatPriceBRL(piece.price)}
                        </span>
                      </div>
                      <p className="mt-1 font-mono text-[11px] text-[#141413]/60">
                        {piece.edition}
                      </p>
                    </div>
                  </button>
                </article>
              );
            })}
          </div>
        </section>
      </main>

      {/* 5. Rodapé minimalista Full-Bleed */}
      <footer className="w-full bg-[#F4F1EA]">
        <div className="flex min-h-14 w-full flex-col items-center justify-between gap-2 px-6 py-4 font-mono text-[11px] tracking-[0.18em] text-[#141413]/65 uppercase sm:flex-row lg:px-8">
          <span className="font-semibold text-[#141413]">ISKRA © 2026</span>
          <span>TIRAGENS AUTORAIS · ENVIO PARA TODO O BRASIL</span>
        </div>
      </footer>

      {/* 4. Modal de Ficha Técnica — Arquitetônico de cantos retos (rounded-none) */}
      <AnimatePresence>
        {modalArtwork && (
          <motion.div
            key="artwork-modal-backdrop"
            role="dialog"
            aria-modal="true"
            aria-labelledby="modal-artwork-title"
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            transition={{ duration: shouldReduceMotion ? 0.08 : 0.18 }}
            onClick={() => setModalArtwork(null)}
            className="fixed inset-0 z-50 flex items-center justify-center bg-[#141413]/45 p-4 backdrop-blur-[2px] sm:p-6"
          >
            <motion.div
              key="artwork-modal-panel"
              initial={
                shouldReduceMotion ? { opacity: 0 } : { opacity: 0, y: 12 }
              }
              animate={{ opacity: 1, y: 0 }}
              exit={shouldReduceMotion ? { opacity: 0 } : { opacity: 0, y: 8 }}
              transition={
                shouldReduceMotion
                  ? { duration: 0.08 }
                  : { type: "spring", stiffness: 300, damping: 30 }
              }
              onClick={(event) => event.stopPropagation()}
              className="relative max-h-[90dvh] w-full max-w-3xl overflow-y-auto rounded-none border border-[#141413]/30 bg-[#F4F1EA] text-[#141413]"
            >
              {/* Barra superior seca do Modal */}
              <div className="flex h-12 items-center justify-between border-b border-[#141413]/15 px-6">
                <span className="font-mono text-[11px] tracking-[0.2em] text-[#141413]/65 uppercase">
                  FICHA TÉCNICA · {modalArtwork.edition}
                </span>

                <button
                  ref={closeButtonRef}
                  type="button"
                  onClick={() => setModalArtwork(null)}
                  aria-label="Fechar ficha técnica"
                  className="inline-flex size-8 items-center justify-center rounded-none border border-transparent text-[#141413] transition-colors hover:border-[#141413]/25 cursor-pointer focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-[#141413]"
                >
                  <X className="size-4" aria-hidden="true" />
                </button>
              </div>

              <div className="grid grid-cols-1 md:grid-cols-2">
                {/* Coluna Esquerda: Imagem da obra em prancha reta */}
                <div className="flex items-center justify-center border-b border-[#141413]/15 bg-[#E7E1D5] p-6 sm:p-8 md:border-r md:border-b-0">
                  <div className="w-full max-w-[270px] rounded-none border border-[#141413]/20 bg-[#FAF8F3] p-2.5">
                    <div className="relative w-full aspect-[5/7] overflow-hidden rounded-none">
                      <Image
                        src={modalArtwork.src}
                        alt={modalArtwork.title}
                        fill
                        sizes="(max-width: 768px) 260px, 280px"
                        className="aspect-[5/7] rounded-none object-cover"
                      />
                    </div>
                  </div>
                </div>

                {/* Coluna Direita: Especificações e Aquisição */}
                <div className="flex flex-col justify-between p-6 sm:p-8">
                  <div>
                    <h2
                      id="modal-artwork-title"
                      className="text-2xl font-semibold tracking-tight text-[#141413]"
                    >
                      {modalArtwork.title}
                    </h2>

                    <p className="mt-3 text-sm leading-relaxed text-[#141413]/75">
                      {modalArtwork.description}
                    </p>

                    {/* Tabela técnica com linhas secas de 1px */}
                    <div className="mt-6 border-t border-b border-[#141413]/15">
                      <table className="w-full border-collapse text-left text-xs">
                        <tbody className="divide-y divide-[#141413]/15">
                          <tr>
                            <th
                              scope="row"
                              className="py-2.5 font-mono text-[11px] font-normal tracking-[0.14em] text-[#141413]/55 uppercase"
                            >
                              DIMENSÕES
                            </th>
                            <td className="py-2.5 text-right font-mono text-[#141413]">
                              {modalArtwork.dimensions}
                            </td>
                          </tr>
                          <tr>
                            <th
                              scope="row"
                              className="py-2.5 font-mono text-[11px] font-normal tracking-[0.14em] text-[#141413]/55 uppercase"
                            >
                              PAPEL
                            </th>
                            <td className="py-2.5 text-right font-mono text-[#141413]">
                              {modalArtwork.paper}
                            </td>
                          </tr>
                          <tr>
                            <th
                              scope="row"
                              className="py-2.5 font-mono text-[11px] font-normal tracking-[0.14em] text-[#141413]/55 uppercase"
                            >
                              DISPONÍVEIS
                            </th>
                            <td className="py-2.5 text-right font-mono text-[#141413] tabular-nums">
                              {String(modalArtwork.available).padStart(2, "0")}{" "}
                              {modalArtwork.available === 1
                                ? "EXEMPLAR"
                                : "EXEMPLARES"}
                            </td>
                          </tr>
                          <tr>
                            <th
                              scope="row"
                              className="py-2.5 font-mono text-[11px] font-normal tracking-[0.14em] text-[#141413]/55 uppercase"
                            >
                              ACABAMENTO
                            </th>
                            <td className="py-2.5 text-right font-mono text-[#141413]">
                              SEM MOLDURA
                            </td>
                          </tr>
                        </tbody>
                      </table>
                    </div>
                  </div>

                  <div className="mt-6">
                    <div className="mb-4 flex items-baseline justify-between">
                      <span className="font-mono text-[11px] tracking-[0.18em] text-[#141413]/55 uppercase">
                        TIRAGEM ASSINADA
                      </span>
                      <span className="font-mono text-2xl font-semibold tracking-tight text-[#141413] tabular-nums">
                        {formatPriceBRL(modalArtwork.price)}
                      </span>
                    </div>

                    <a
                      href={buildArtworkCheckoutUrl(modalArtwork)}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="inline-flex h-11 w-full items-center justify-center gap-2 rounded-none bg-[#141413] px-6 font-mono text-xs font-medium tracking-[0.2em] text-[#F4F1EA] uppercase transition-opacity hover:opacity-85 focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-[#141413]"
                    >
                      <span>COMPRAR OBRA</span>
                      <ArrowUpRight className="size-4" aria-hidden="true" />
                    </a>
                  </div>
                </div>
              </div>
            </motion.div>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
}
