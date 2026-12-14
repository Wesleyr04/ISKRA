"use client";

import * as React from "react";
import Link from "next/link";
import { ArrowLeft, ArrowRight, ArrowUpRight } from "lucide-react";
import { ArtworkFrame } from "@/components/ui";
import type { MacroHighlight } from "@/domain/types/iskra";
import { cn } from "@/lib/utils";

export interface MacroShowcaseWidgetProps {
  items: readonly MacroHighlight[];
  className?: string;
}

/**
 * Área Complementar B — Exibição Macro.
 * Janela visual panorâmica subordinada ao feed editorial protagonista.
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
        "border border-stone/55 bg-surface-elevated p-5 sm:p-6",
        className
      )}
    >
      <div className="mb-4 flex items-center justify-between gap-2">
        <span className="type-meta text-oxide">{current.kicker}</span>

        {items.length > 1 ? (
          <div className="flex items-center gap-2 font-tech text-[11px] tracking-[0.14em] text-muted-foreground">
            <button
              type="button"
              onClick={goPrev}
              aria-label="Destaque macro anterior"
              className="p-1 text-muted-foreground transition-colors hover:text-charcoal cursor-pointer"
            >
              <ArrowLeft className="size-3.5" aria-hidden="true" />
            </button>
            <span className="tabular-nums">
              {String(index + 1).padStart(2, "0")}/
              {String(items.length).padStart(2, "0")}
            </span>
            <button
              type="button"
              onClick={goNext}
              aria-label="Próximo destaque macro"
              className="p-1 text-muted-foreground transition-colors hover:text-charcoal cursor-pointer"
            >
              <ArrowRight className="size-3.5" aria-hidden="true" />
            </button>
          </div>
        ) : null}
      </div>

      <Link href={current.href} className="block">
        <ArtworkFrame
          src={current.media.src}
          alt={current.media.alt}
          aspect={current.aspect}
          fit="contain"
          sizes="(max-width: 1024px) 100vw, 32vw"
        />
      </Link>

      <div className="mt-4 space-y-2">
        <p className="font-tech text-[10px] tracking-[0.16em] text-muted-foreground uppercase">
          {current.meta}
        </p>

        <h2 className="font-serif text-2xl leading-snug text-charcoal">
          <Link
            href={current.href}
            className="decoration-stone underline-offset-4 hover:underline"
          >
            {current.title}
          </Link>
        </h2>

        <p className="font-sans text-sm leading-relaxed text-muted-foreground">
          {current.summary}
        </p>

        <Link
          href={current.href}
          className="mt-2 inline-flex items-center gap-1.5 font-tech text-[11px] font-medium tracking-[0.15em] text-charcoal uppercase transition-colors hover:text-oxide"
        >
          <span>Explorar destaque</span>
          <ArrowUpRight className="size-3.5" aria-hidden="true" />
        </Link>
      </div>
    </section>
  );
}
