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
          "relative w-full overflow-hidden rounded-2xl border border-white/[0.08] bg-[#111113]",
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
            <span className="font-mono text-[10px] tracking-[0.12em] text-[#8E8E93] uppercase shrink-0">
              {credit}
            </span>
          ) : null}
        </figcaption>
      ) : null}
    </figure>
  );
}
