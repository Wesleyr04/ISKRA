import * as React from "react";
import { ArtworkFrame, type ArtworkAspect } from "@/components/ui";
import { cn } from "@/lib/utils";

export interface MacroShowcaseFrameProps {
  kicker: string;
  title: string;
  summary: string;
  imageSrc: string;
  imageAlt: string;
  aspect?: ArtworkAspect;
  meta?: string;
  className?: string;
}

/**
 * Moldura editorial para a área complementar de Exibição Macro.
 * Funciona como janela visual panorâmica subordinada ao feed principal,
 * preservando integralmente a fidelidade cromática da imagem.
 */
export function MacroShowcaseFrame({
  kicker,
  title,
  summary,
  imageSrc,
  imageAlt,
  aspect = "landscape",
  meta,
  className,
}: MacroShowcaseFrameProps) {
  return (
    <section
      aria-label={`Exibição macro: ${title}`}
      className={cn("border border-stone/55 bg-surface-elevated p-5 sm:p-6", className)}
    >
      <div className="mb-4 flex items-center justify-between gap-3">
        <span className="type-meta text-oxide">{kicker}</span>
        {meta ? (
          <span className="type-meta text-muted-foreground">{meta}</span>
        ) : null}
      </div>

      <ArtworkFrame
        src={imageSrc}
        alt={imageAlt}
        aspect={aspect}
        fit="contain"
      />

      <div className="mt-5 space-y-2">
        <h3 className="font-serif text-2xl leading-snug text-charcoal">
          {title}
        </h3>
        <p className="font-sans text-sm leading-relaxed text-muted-foreground">
          {summary}
        </p>
      </div>
    </section>
  );
}
