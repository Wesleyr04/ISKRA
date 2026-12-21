"use client";

import * as React from "react";
import Link from "next/link";
import { ArrowRight, ChevronLeft, ChevronRight, Play } from "lucide-react";
import type { DiarioPostDTO } from "@/services/diario.service";
import { cn } from "@/lib/utils";

export interface HomeDiarioCarouselProps {
  posts: readonly DiarioPostDTO[];
}

function formatShortDate(iso: string): string {
  const parsed = Date.parse(iso);
  if (!Number.isFinite(parsed)) return "";
  return new Intl.DateTimeFormat("pt-BR", {
    day: "2-digit",
    month: "short",
    year: "numeric",
  }).format(new Date(parsed));
}

const SLIDE_CARD_CLASS =
  "flex w-full shrink-0 snap-center flex-col justify-between border border-white/10 bg-white/[0.02] p-6 pr-10 transition hover:border-white/25 md:w-auto md:p-7";

export function HomeDiarioCarousel({ posts }: HomeDiarioCarouselProps) {
  const trackRef = React.useRef<HTMLDivElement | null>(null);
  const [activeIndex, setActiveIndex] = React.useState(0);

  // Slide 0 = Prints disponíveis; demais slides = posts reais do Diário (ou 1 card de estado vazio)
  const slideCount = 1 + (posts.length > 0 ? posts.length : 1);

  const handleScroll = React.useCallback(() => {
    const el = trackRef.current;
    if (!el || el.clientWidth <= 0) return;
    const nextIdx = Math.round(el.scrollLeft / el.clientWidth);
    const clamped = Math.max(0, Math.min(slideCount - 1, nextIdx));
    setActiveIndex(clamped);
  }, [slideCount]);

  const goToSlide = React.useCallback(
    (targetIndex: number) => {
      const el = trackRef.current;
      if (!el) return;
      const clamped = Math.max(0, Math.min(slideCount - 1, targetIndex));
      setActiveIndex(clamped);
      if (typeof el.scrollTo === "function") {
        el.scrollTo({
          left: clamped * el.clientWidth,
          behavior: "smooth",
        });
      }
    },
    [slideCount]
  );

  return (
    <div className="relative">
      <div
        ref={trackRef}
        onScroll={handleScroll}
        className="relative flex w-full overflow-x-auto snap-x snap-mandatory scroll-smooth no-scrollbar md:grid md:grid-cols-2 md:gap-6 md:overflow-visible lg:grid-cols-3"
      >
        {/* Slide 1: Prints disponíveis */}
        <article aria-label="Prints disponíveis" className={SLIDE_CARD_CLASS}>
          <div className="space-y-3">
            <p className="font-mono text-[10px] uppercase tracking-[0.2em] text-[#ff4d2e]">
              Acervo impresso
            </p>
            <h3 className="font-serif text-3xl font-normal leading-tight tracking-tight text-white">
              Prints disponíveis
            </h3>
            <p className="text-sm leading-relaxed text-white/65">
              Obras selecionadas do acervo — de origem física ou digital —
              disponíveis em formato impresso.
            </p>
          </div>

          <div className="mt-8 border-t border-white/[0.08] pt-4">
            <Link
              href="/prints"
              className="inline-flex items-center gap-2 text-xs font-medium uppercase tracking-widest text-white transition hover:text-[#ff4d2e]"
            >
              <span>Ver prints à venda →</span>
            </Link>
          </div>
        </article>

        {/* Demais slides: Diário real do Supabase ou estado vazio editorial limpo */}
        {posts.length === 0 ? (
          <article className={cn(SLIDE_CARD_CLASS, "lg:col-span-2")}>
            <div className="space-y-2.5">
              <p className="font-mono text-[10px] uppercase tracking-[0.2em] text-white/45">
                Diário editorial
              </p>
              <h3 className="text-xl font-light leading-snug text-white md:text-2xl">
                Nenhum registro no diário ainda.
              </h3>
              <p className="max-w-lg text-sm leading-relaxed text-white/55">
                Registros de processo, vídeos e notas editoriais publicados no
                arquivo aparecerão lado a lado neste fluxo.
              </p>
            </div>

            <div className="mt-8 flex flex-wrap items-center gap-4 border-t border-white/[0.08] pt-4">
              <Link
                href="/enviar"
                className="inline-flex items-center gap-2 border border-white/20 px-4 py-2 text-[11px] uppercase tracking-widest text-white transition hover:border-[#ff4d2e] hover:text-[#ff4d2e]"
              >
                <span>Publicar obra</span>
                <ArrowRight className="h-3.5 w-3.5" aria-hidden="true" />
              </Link>
              <Link
                href="/obras"
                className="inline-flex items-center gap-1.5 text-[11px] uppercase tracking-widest text-white/60 transition hover:text-white"
              >
                <span>Explorar obras</span>
              </Link>
            </div>
          </article>
        ) : (
          posts.map((post, idx) => (
            <article
              key={post.id}
              className={cn(
                SLIDE_CARD_CLASS,
                posts.length === 1 && idx === 0 && "lg:col-span-2"
              )}
            >
              <div>
                {post.tipo === "VIDEO" ? (
                  <div className="relative mb-5 flex aspect-video w-full items-center justify-center overflow-hidden border border-white/10 bg-black/50">
                    {post.midia_url ? (
                      <video
                        src={post.midia_url}
                        controls
                        preload="metadata"
                        playsInline
                        className="h-full w-full object-cover"
                      />
                    ) : (
                      <span className="flex h-10 w-10 items-center justify-center rounded-full border border-white/30 text-white transition hover:border-[#ff4d2e] hover:text-[#ff4d2e]">
                        <Play
                          className="h-4 w-4 fill-current"
                          aria-hidden="true"
                        />
                      </span>
                    )}
                  </div>
                ) : null}

                <div className="flex flex-wrap items-center gap-2 font-mono text-[10px] uppercase tracking-widest text-white/50">
                  <span
                    className={
                      post.tipo === "VIDEO" ? "text-[#ff4d2e]" : "text-white/80"
                    }
                  >
                    {post.tipo}
                  </span>
                  <span>•</span>
                  <span>{post.autor}</span>
                  {post.created_at ? (
                    <>
                      <span>•</span>
                      <span>{formatShortDate(post.created_at)}</span>
                    </>
                  ) : null}
                </div>

                <h3 className="mt-3 text-xl font-light leading-snug text-white">
                  {post.titulo}
                </h3>

                {post.resumo ? (
                  <p className="mt-3 text-sm leading-relaxed text-white/60">
                    {post.resumo}
                  </p>
                ) : null}
              </div>

              <div className="mt-8 border-t border-white/[0.08] pt-4">
                <Link
                  href="/explorar"
                  className="inline-flex items-center gap-2 text-xs uppercase tracking-widest text-[#ff4d2e] hover:underline"
                >
                  <span>Explorar arquivo</span>
                  <ArrowRight className="h-3.5 w-3.5" aria-hidden="true" />
                </Link>
              </div>
            </article>
          ))
        )}
      </div>

      {/* Setas laterais discretas (somente mobile) */}
      {slideCount > 1 && activeIndex > 0 ? (
        <button
          type="button"
          onClick={() => goToSlide(activeIndex - 1)}
          aria-label="Bloco anterior do diário"
          className="absolute top-1/2 left-1.5 z-10 flex h-8 w-8 -translate-y-1/2 items-center justify-center rounded-full text-white/35 transition hover:text-white/80 focus-visible:text-white md:hidden cursor-pointer"
        >
          <ChevronLeft className="h-5 w-5" aria-hidden="true" />
        </button>
      ) : null}

      {slideCount > 1 && activeIndex < slideCount - 1 ? (
        <button
          type="button"
          onClick={() => goToSlide(activeIndex + 1)}
          aria-label="Próximo bloco do diário"
          className="absolute top-1/2 right-1.5 z-10 flex h-8 w-8 -translate-y-1/2 items-center justify-center rounded-full text-white/35 transition hover:text-white/80 focus-visible:text-white md:hidden cursor-pointer"
        >
          <ChevronRight className="h-5 w-5" aria-hidden="true" />
        </button>
      ) : null}

      {/* Micro-indicadores de posição discretos (somente mobile) */}
      {slideCount > 1 ? (
        <div
          aria-label="Indicadores de posição do diário"
          className="mt-3 flex items-center justify-center gap-1.5 md:hidden"
        >
          {Array.from({ length: slideCount }).map((_, idx) => (
            <button
              key={idx}
              type="button"
              aria-label={`Ir para o bloco ${idx + 1} de ${slideCount}`}
              aria-current={idx === activeIndex ? "true" : undefined}
              onClick={() => goToSlide(idx)}
              className={cn(
                "h-1 rounded-full transition-all cursor-pointer",
                idx === activeIndex
                  ? "w-5 bg-white/70"
                  : "w-1.5 bg-white/20 hover:bg-white/40"
              )}
            />
          ))}
        </div>
      ) : null}
    </div>
  );
}
