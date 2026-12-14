"use client";

import * as React from "react";
import Link from "next/link";
import Image from "next/image";
import { ArrowLeft, ArrowRight, ArrowUpRight } from "lucide-react";
import type { MacroHighlight } from "@/domain/types/iskra";
import { cn } from "@/lib/utils";

export interface MacroShowcaseWidgetProps {
  items: readonly MacroHighlight[];
  className?: string;
}

/**
 * Área Complementar B — Exibição Macro em escala panorâmica real.
 * Superfície Carvão (#171717) com texto Papel (#F1EEE7) e acentos em Faísca (#D0BD65),
 * preservando 100% da fidelidade cromática da obra sem filtros ou overlays.
 */
export function MacroShowcaseWidget({
  items,
  className,
}: MacroShowcaseWidgetProps) {
  const [index, setIndex] = React.useState(0);
  const current = items[index] ?? items[0];

  if (!current) return null;

  const goPrev = () =>
    setIndex((prev) => (prev - 1 + items.length) % items.length);
  const goNext = () => setIndex((prev) => (prev + 1) % items.length);

  return (
    <section
      aria-label="Exibição macro"
      data-home-zone="macro-showcase"
      className={cn(
        "border-y border-charcoal bg-charcoal text-paper",
        className
      )}
    >
      <div className="mx-auto w-full max-w-[1280px] px-5 py-12 sm:px-8 sm:py-16 lg:px-12 lg:py-20">
        <div className="grid gap-10 lg:grid-cols-12 lg:items-center lg:gap-12">
          {/* Imagem em escala macro real — zero filtros ou overlays */}
          <div className="lg:col-span-7">
            <Link
              href={current.href}
              className="block bg-[#1F1E1C] p-4 sm:p-6 lg:p-8"
            >
              <div
                data-artwork-preserved="true"
                className="relative aspect-[16/11] w-full overflow-hidden"
              >
                <Image
                  src={current.media.src}
                  alt={current.media.alt}
                  fill
                  sizes="(max-width: 1024px) 100vw, 58vw"
                  className="artwork-surface object-contain"
                />
              </div>
            </Link>
          </div>

          {/* Curadoria e controle panorâmico */}
          <div className="flex flex-col justify-between space-y-6 lg:col-span-5">
            <div className="space-y-4">
              <div className="flex items-center justify-between gap-4 border-b border-paper/15 pb-4">
                <span className="font-tech text-[11px] font-medium tracking-[0.16em] text-spark uppercase">
                  Exibição Macro
                </span>
                <span className="font-tech text-[11px] tracking-[0.14em] text-paper/65 uppercase">
                  {current.meta}
                </span>
              </div>

              <h2 className="font-serif text-4xl leading-[1.08] text-paper sm:text-5xl">
                <Link
                  href={current.href}
                  className="decoration-spark underline-offset-4 hover:text-spark hover:underline"
                >
                  {current.title}
                </Link>
              </h2>

              <p className="font-sans text-base leading-relaxed text-paper/80">
                {current.summary}
              </p>
            </div>

            <div className="flex flex-wrap items-center justify-between gap-4 border-t border-paper/15 pt-5">
              <Link
                href={current.href}
                className="inline-flex items-center gap-2 border border-spark bg-spark px-4 py-2.5 font-tech text-[11px] font-medium tracking-[0.15em] text-charcoal uppercase transition-colors hover:bg-paper hover:border-paper"
              >
                <span>Ver em detalhes</span>
                <ArrowUpRight className="size-3.5" aria-hidden="true" />
              </Link>

              {items.length > 1 ? (
                <div className="flex items-center gap-3 font-tech text-xs tracking-[0.16em] text-paper/80">
                  <button
                    type="button"
                    onClick={goPrev}
                    aria-label="Destaque macro anterior"
                    className="inline-flex size-9 items-center justify-center border border-paper/25 text-paper transition-colors hover:border-spark hover:text-spark cursor-pointer"
                  >
                    <ArrowLeft className="size-4" aria-hidden="true" />
                  </button>
                  <span className="tabular-nums text-spark">
                    {String(index + 1).padStart(2, "0")} /{" "}
                    {String(items.length).padStart(2, "0")}
                  </span>
                  <button
                    type="button"
                    onClick={goNext}
                    aria-label="Próximo destaque macro"
                    className="inline-flex size-9 items-center justify-center border border-paper/25 text-paper transition-colors hover:border-spark hover:text-spark cursor-pointer"
                  >
                    <ArrowRight className="size-4" aria-hidden="true" />
                  </button>
                </div>
              ) : null}
            </div>
          </div>
        </div>
      </div>
    </section>
  );
}
