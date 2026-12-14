import * as React from "react";
import Image from "next/image";
import { type ArtworkAspect } from "@/components/ui";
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

const ASPECT_MAP: Record<ArtworkAspect, string> = {
  portrait: "aspect-[3/4]",
  landscape: "aspect-[16/11]",
  square: "aspect-square",
  wide: "aspect-[21/10]",
  editorial: "aspect-[4/5]",
};

/**
 * Moldura editorial panorâmica para a área complementar de Exibição Macro.
 * Superfície Carvão (#171717) com texto Papel (#F1EEE7) e acento Faísca (#D0BD65),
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
      className={cn(
        "border border-charcoal bg-charcoal p-6 text-paper sm:p-8",
        className
      )}
    >
      <div className="mb-5 flex items-center justify-between gap-3 border-b border-paper/15 pb-3">
        <span className="type-meta text-spark">{kicker}</span>
        {meta ? (
          <span className="type-meta text-paper/65">{meta}</span>
        ) : null}
      </div>

      <div className="bg-[#1F1E1C] p-4 sm:p-6">
        <div
          data-artwork-preserved="true"
          className={cn("relative w-full overflow-hidden", ASPECT_MAP[aspect])}
        >
          <Image
            src={imageSrc}
            alt={imageAlt}
            fill
            sizes="(max-width: 1024px) 100vw, 50vw"
            className="artwork-surface object-contain"
          />
        </div>
      </div>

      <div className="mt-5 space-y-2">
        <h3 className="font-serif text-3xl leading-snug text-paper">{title}</h3>
        <p className="font-sans text-sm leading-relaxed text-paper/75">
          {summary}
        </p>
      </div>
    </section>
  );
}
