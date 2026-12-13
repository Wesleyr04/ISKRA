"use client";

import * as React from "react";
import Image from "next/image";
import { AnimatePresence, motion, useReducedMotion } from "motion/react";
import { ArrowUpRight, Frame, Sparkles, X } from "lucide-react";
import {
  ARTWORKS,
  buildArtworkCheckoutUrl,
  formatPriceBRL,
  type ArtPiece,
} from "@/lib/artworks";
import { CardHandGallery } from "@/components/ui/card-hand-gallery";
import { StudioFeed } from "@/components/studio-feed";
import { Button, buttonVariants } from "@/components/ui/button";
import { cn } from "@/lib/utils";

export default function IskraGalleryPage() {
  const shouldReduceMotion = useReducedMotion();
  const [activeId, setActiveId] = React.useState<string>(ARTWORKS[0]?.id ?? "");
  const [modalArtwork, setModalArtwork] = React.useState<ArtPiece | null>(null);
  const closeButtonRef = React.useRef<HTMLButtonElement | null>(null);

  const activeArtwork = React.useMemo(() => {
    return (
      ARTWORKS.find((piece) => piece.id === activeId) ?? ARTWORKS[0]
    );
  }, [activeId]);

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

  return (
    <div className="min-h-screen flex flex-col bg-background text-foreground">
      {/* 1. Header minimalista */}
      <header className="sticky top-0 z-30 border-b border-border/80 bg-background/85 backdrop-blur-md">
        <div className="mx-auto flex h-16 w-full max-w-7xl items-center justify-between px-5 sm:px-8">
          <a
            href="#colecao"
            className="font-mono text-sm font-medium tracking-[0.38em] text-foreground uppercase transition-opacity hover:opacity-75 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-4 focus-visible:ring-offset-background rounded-xs"
          >
            ISKRA
          </a>

          <nav
            aria-label="Navegação da galeria"
            className="flex items-center gap-6 sm:gap-8"
          >
            <a
              href="#colecao"
              className="text-sm text-muted-foreground transition-colors hover:text-foreground focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-4 focus-visible:ring-offset-background rounded-xs"
            >
              Coleção
            </a>
            <a
              href="#catalogo"
              className="text-sm text-muted-foreground transition-colors hover:text-foreground focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-4 focus-visible:ring-offset-background rounded-xs"
            >
              Catálogo
            </a>
          </nav>
        </div>
      </header>

      <main className="flex-1">
        {/* 2. Seção Hero (#colecao) */}
        <section
          id="colecao"
          aria-label="Coleção em destaque e diário do ateliê"
          className="scroll-mt-16 mx-auto w-full max-w-7xl px-5 pt-8 pb-16 sm:px-8 sm:pt-10 sm:pb-24"
        >
          <div className="grid grid-cols-1 items-center gap-8 lg:grid-cols-12 lg:gap-10">
            {/* Coluna Esquerda (Desktop): Diário / Feed do Ateliê */}
            <div className="order-2 w-full lg:order-1 lg:col-span-4">
              <StudioFeed />
            </div>

            {/* Coluna Direita (Desktop) / Topo (Mobile): Leque + Barra de compra */}
            <div className="order-1 flex min-w-0 flex-col items-center lg:order-2 lg:col-span-8">
              {/* Chamada sutil no topo */}
              <div className="mb-4 inline-flex items-center gap-2 rounded-full border border-border/90 bg-card/70 px-3.5 py-1.5 text-xs text-muted-foreground shadow-2xs sm:mb-6">
                <Sparkles
                  className="size-3.5 text-foreground/75"
                  aria-hidden="true"
                />
                <span>Arraste ou clique em uma obra</span>
              </div>

              {/* Leque interativo com metadados agrupados à direita */}
              <div className="w-full min-w-0 lg:pl-3">
                <CardHandGallery
                  cards={ARTWORKS}
                  activeId={activeId}
                  onSelect={(card) => setActiveId(card.id)}
                  infoPosition="right"
                />
              </div>

              {/* Barra de compra sincronizada */}
              {activeArtwork && (
                <div className="mt-6 w-full max-w-2xl sm:mt-8">
                  <div className="flex flex-col gap-4 rounded-2xl border border-border/90 bg-card/60 p-4 backdrop-blur-md shadow-[0_14px_34px_-18px_rgba(26,25,23,0.14)] sm:flex-row sm:items-center sm:justify-between sm:px-6 sm:py-4">
                    <AnimatePresence mode="wait" initial={false}>
                      <motion.div
                        key={activeArtwork.id}
                        initial={
                          shouldReduceMotion
                            ? { opacity: 0 }
                            : { opacity: 0, y: 4 }
                        }
                        animate={{ opacity: 1, y: 0 }}
                        exit={
                          shouldReduceMotion
                            ? { opacity: 0 }
                            : { opacity: 0, y: -4 }
                        }
                        transition={
                          shouldReduceMotion
                            ? { duration: 0.08 }
                            : { duration: 0.2, ease: "easeOut" }
                        }
                        className="flex flex-wrap items-center justify-between gap-x-6 gap-y-2 sm:justify-start"
                      >
                        <div className="flex flex-col">
                          <span className="text-xs text-muted-foreground">
                            {activeArtwork.edition}
                          </span>
                          <span className="font-mono text-xs text-foreground/85">
                            {activeArtwork.dimensions}
                          </span>
                        </div>

                        <div
                          aria-hidden="true"
                          className="hidden h-7 w-px bg-border sm:block"
                        />

                        <div className="flex flex-col text-right sm:text-left">
                          <span className="font-mono text-[10px] tracking-[0.18em] text-muted-foreground uppercase">
                            Valor
                          </span>
                          <span className="font-mono text-lg font-medium tracking-tight text-foreground">
                            {formatPriceBRL(activeArtwork.price)}
                          </span>
                        </div>
                      </motion.div>
                    </AnimatePresence>

                    <div className="flex items-center gap-2.5 sm:shrink-0">
                      <Button
                        type="button"
                        variant="outline"
                        onClick={() => setModalArtwork(activeArtwork)}
                        className="flex-1 sm:flex-initial"
                      >
                        Ver detalhes
                      </Button>

                      <a
                        href={buildArtworkCheckoutUrl(activeArtwork)}
                        target="_blank"
                        rel="noopener noreferrer"
                        className={cn(
                          buttonVariants({ variant: "default" }),
                          "flex-1 sm:flex-initial"
                        )}
                      >
                        <span>Comprar obra</span>
                        <ArrowUpRight className="size-3.5" aria-hidden="true" />
                      </a>
                    </div>
                  </div>
                </div>
              )}
            </div>
          </div>
        </section>

        {/* 3. Seção Catálogo Completo (#catalogo) */}
        <section
          id="catalogo"
          aria-labelledby="catalogo-heading"
          className="scroll-mt-16 border-t border-border/90"
        >
          <div className="mx-auto w-full max-w-7xl px-5 py-16 sm:px-8 sm:py-24">
            <div className="mb-10 flex flex-wrap items-baseline justify-between gap-4 sm:mb-14">
              <div>
                <p className="mb-1.5 font-mono text-[11px] tracking-[0.22em] text-muted-foreground uppercase">
                  Acervo Fine Art
                </p>
                <h2
                  id="catalogo-heading"
                  className="text-2xl font-medium tracking-tight text-foreground sm:text-3xl"
                >
                  Todas as obras
                </h2>
              </div>

              <span className="font-mono text-xs tracking-[0.18em] text-muted-foreground uppercase">
                {totalArtworksLabel} peças
              </span>
            </div>

            <div className="grid grid-cols-1 gap-x-7 gap-y-12 sm:grid-cols-2 lg:grid-cols-3">
              {ARTWORKS.map((piece) => (
                <article key={piece.id} className="group flex flex-col">
                  <button
                    type="button"
                    onClick={() => setModalArtwork(piece)}
                    aria-label={`Abrir ficha técnica de ${piece.title}`}
                    className="flex flex-col text-left cursor-pointer focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-4 focus-visible:ring-offset-background rounded-xl"
                  >
                    <div className="relative mb-4 w-full aspect-[5/7] overflow-hidden rounded-xl border border-black/10 bg-card shadow-[0_18px_40px_-15px_rgba(26,25,23,0.16)]">
                      <Image
                        src={piece.src}
                        alt={piece.title}
                        fill
                        sizes="(max-width: 640px) 92vw, (max-width: 1024px) 46vw, 31vw"
                        className="aspect-[5/7] object-cover transition-transform duration-500 ease-out group-hover:scale-105 motion-reduce:transition-none motion-reduce:group-hover:scale-100"
                      />
                    </div>

                    <div className="flex items-baseline justify-between gap-3">
                      <h3 className="text-base font-medium tracking-tight text-foreground transition-colors group-hover:text-foreground/80">
                        {piece.title}
                      </h3>
                      <span className="shrink-0 font-mono text-sm font-medium text-foreground">
                        {formatPriceBRL(piece.price)}
                      </span>
                    </div>

                    <div className="mt-1.5 flex flex-wrap items-center gap-x-2 gap-y-1 text-xs text-muted-foreground">
                      <span className="font-mono">{piece.dimensions}</span>
                      <span aria-hidden="true" className="text-border">
                        ·
                      </span>
                      <span>{piece.edition}</span>
                    </div>
                  </button>
                </article>
              ))}
            </div>
          </div>
        </section>
      </main>

      {/* 5. Rodapé minimalista */}
      <footer className="border-t border-border/90 bg-background">
        <div className="mx-auto flex w-full max-w-7xl flex-col items-center justify-between gap-3 px-5 py-8 text-xs text-muted-foreground sm:flex-row sm:px-8">
          <span className="font-mono tracking-[0.22em] text-foreground/90 uppercase">
            ISKRA © 2026
          </span>
          <span>Tiragens autorais · Envio para todo o Brasil</span>
        </div>
      </footer>

      {/* 4. Modal de Ficha Técnica */}
      <AnimatePresence>
        {modalArtwork && (
          <motion.div
            key="artwork-modal-backdrop"
            role="dialog"
            aria-modal="true"
            aria-labelledby="modal-artwork-title"
            initial={shouldReduceMotion ? { opacity: 0 } : { opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            transition={{ duration: shouldReduceMotion ? 0.08 : 0.2 }}
            onClick={() => setModalArtwork(null)}
            className="fixed inset-0 z-50 flex items-center justify-center bg-foreground/30 p-4 backdrop-blur-sm sm:p-6"
          >
            <motion.div
              key="artwork-modal-panel"
              initial={
                shouldReduceMotion
                  ? { opacity: 0 }
                  : { opacity: 0, y: 14, scale: 0.98 }
              }
              animate={{ opacity: 1, y: 0, scale: 1 }}
              exit={
                shouldReduceMotion
                  ? { opacity: 0 }
                  : { opacity: 0, y: 10, scale: 0.98 }
              }
              transition={
                shouldReduceMotion
                  ? { duration: 0.08 }
                  : { type: "spring", stiffness: 340, damping: 30, mass: 0.9 }
              }
              onClick={(event) => event.stopPropagation()}
              className="relative max-h-[90dvh] w-full max-w-3xl overflow-y-auto rounded-2xl border border-border bg-card text-card-foreground shadow-[0_28px_70px_-20px_rgba(26,25,23,0.35)]"
            >
              <button
                ref={closeButtonRef}
                type="button"
                onClick={() => setModalArtwork(null)}
                aria-label="Fechar ficha técnica"
                className="absolute top-4 right-4 z-10 inline-flex size-9 items-center justify-center rounded-full border border-border bg-card/90 text-foreground backdrop-blur-xs transition-colors hover:bg-secondary cursor-pointer focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring"
              >
                <X className="size-4" aria-hidden="true" />
              </button>

              <div className="grid grid-cols-1 gap-6 p-5 sm:p-8 md:grid-cols-2 md:items-center md:gap-8">
                {/* Coluna Esquerda: Imagem da obra */}
                <div className="flex items-center justify-center rounded-xl bg-secondary/55 p-4 sm:p-6">
                  <div className="relative w-full max-w-[260px] aspect-[5/7] overflow-hidden rounded-xl border border-black/10 bg-card shadow-[0_18px_40px_-15px_rgba(26,25,23,0.22)] sm:max-w-[290px]">
                    <Image
                      src={modalArtwork.src}
                      alt={modalArtwork.title}
                      fill
                      sizes="(max-width: 768px) 260px, 300px"
                      className="aspect-[5/7] object-cover"
                    />
                  </div>
                </div>

                {/* Coluna Direita: Ficha técnica e compra */}
                <div className="flex flex-col">
                  <span className="font-mono text-[11px] tracking-[0.2em] text-muted-foreground uppercase">
                    {modalArtwork.edition}
                  </span>

                  <h2
                    id="modal-artwork-title"
                    className="mt-1.5 pr-8 text-2xl font-medium tracking-tight text-foreground"
                  >
                    {modalArtwork.title}
                  </h2>

                  <p className="mt-3 text-sm leading-relaxed text-muted-foreground">
                    {modalArtwork.description}
                  </p>

                  {/* Tabela de ficha técnica */}
                  <div className="mt-6 overflow-hidden rounded-xl border border-border/90 bg-background/60">
                    <table className="w-full border-collapse text-left text-xs">
                      <tbody className="divide-y divide-border/80">
                        <tr>
                          <th
                            scope="row"
                            className="py-2.5 px-3.5 font-normal text-muted-foreground"
                          >
                            Dimensões
                          </th>
                          <td className="py-2.5 px-3.5 text-right font-mono text-foreground">
                            {modalArtwork.dimensions}
                          </td>
                        </tr>
                        <tr>
                          <th
                            scope="row"
                            className="py-2.5 px-3.5 font-normal text-muted-foreground"
                          >
                            Papel
                          </th>
                          <td className="py-2.5 px-3.5 text-right font-mono text-foreground">
                            {modalArtwork.paper}
                          </td>
                        </tr>
                        <tr>
                          <th
                            scope="row"
                            className="py-2.5 px-3.5 font-normal text-muted-foreground"
                          >
                            Disponíveis
                          </th>
                          <td className="py-2.5 px-3.5 text-right font-mono text-foreground">
                            {String(modalArtwork.available).padStart(2, "0")}{" "}
                            {modalArtwork.available === 1
                              ? "exemplar"
                              : "exemplares"}
                          </td>
                        </tr>
                      </tbody>
                    </table>
                  </div>

                  {/* Selo Sem moldura + Preço */}
                  <div className="mt-6 flex flex-wrap items-center justify-between gap-3">
                    <span className="inline-flex items-center gap-1.5 rounded-full border border-border bg-secondary/70 px-3 py-1 text-xs text-muted-foreground">
                      <Frame className="size-3.5 text-foreground/80" aria-hidden="true" />
                      <span>Sem moldura</span>
                    </span>

                    <div className="text-right">
                      <span className="block font-mono text-[10px] tracking-[0.18em] text-muted-foreground uppercase">
                        Tiragem assinada
                      </span>
                      <span className="font-mono text-xl font-medium tracking-tight text-foreground">
                        {formatPriceBRL(modalArtwork.price)}
                      </span>
                    </div>
                  </div>

                  {/* Botão de compra */}
                  <a
                    href={buildArtworkCheckoutUrl(modalArtwork)}
                    target="_blank"
                    rel="noopener noreferrer"
                    className={cn(
                      buttonVariants({ variant: "default", size: "lg" }),
                      "mt-6 w-full"
                    )}
                  >
                    <span>Comprar obra</span>
                    <ArrowUpRight className="size-4" aria-hidden="true" />
                  </a>
                </div>
              </div>
            </motion.div>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
}
