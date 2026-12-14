import * as React from "react";
import Image from "next/image";
import { cn } from "@/lib/utils";

export type ArtworkAspect =
  | "portrait"
  | "landscape"
  | "square"
  | "wide"
  | "editorial";

const ASPECT_CLASSES: Record<ArtworkAspect, string> = {
  portrait: "aspect-[3/4]",
  landscape: "aspect-[16/11]",
  square: "aspect-square",
  wide: "aspect-[21/10]",
  editorial: "aspect-[4/5]",
};

export interface ArtworkFrameProps {
  src: string;
  alt: string;
  aspect?: ArtworkAspect;
  caption?: string;
  credit?: string;
  priority?: boolean;
  sizes?: string;
  fit?: "cover" | "contain";
  className?: string;
}

/**
 * Moldura editorial fiel para obras e fotografias.
 * Cumpre estritamente a regra de preservação artística: nenhum filtro,
 * overlay ou tonalização da marca é aplicado sobre a imagem.
 */
export function ArtworkFrame({
  src,
  alt,
  aspect = "editorial",
  caption,
  credit,
  priority = false,
  sizes = "(max-width: 768px) 100vw, (max-width: 1280px) 66vw, 840px",
  fit = "contain",
  className,
}: ArtworkFrameProps) {
  return (
    <figure className={cn("w-full", className)}>
      <div
        data-artwork-preserved="true"
        className={cn(
          "relative w-full overflow-hidden bg-surface",
          ASPECT_CLASSES[aspect]
        )}
      >
        <Image
          src={src}
          alt={alt}
          fill
          priority={priority}
          sizes={sizes}
          className={cn(
            "artwork-surface",
            fit === "contain" ? "object-contain p-3 sm:p-5" : "object-cover"
          )}
        />
      </div>

      {caption || credit ? (
        <figcaption className="mt-3 flex flex-col gap-1 sm:flex-row sm:items-baseline sm:justify-between sm:gap-6">
          {caption ? (
            <span className="type-caption">{caption}</span>
          ) : (
            <span />
          )}
          {credit ? (
            <span className="font-tech text-[11px] tracking-[0.12em] text-muted-foreground uppercase shrink-0">
              {credit}
            </span>
          ) : null}
        </figcaption>
      ) : null}
    </figure>
  );
}
