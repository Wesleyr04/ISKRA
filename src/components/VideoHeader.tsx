"use client";

import * as React from "react";
import { STUDIO_META } from "@/data/iskra";
import { cn } from "@/lib/utils";

export interface VideoHeaderProps {
  videoSrc?: string;
  caption?: string;
  className?: string;
}

export function VideoHeader({
  videoSrc = STUDIO_META.videoSrc,
  caption = STUDIO_META.videoLabel,
  className,
}: VideoHeaderProps) {
  const [hasError, setHasError] = React.useState<boolean>(!videoSrc);
  const [isLoaded, setIsLoaded] = React.useState<boolean>(false);

  const showFallback = !videoSrc || hasError || !isLoaded;

  return (
    <header
      className={cn(
        "shrink-0 border-b border-border bg-background",
        className
      )}
    >
      {/* Barra de cabeçalho da coluna editorial (visível no desktop; no mobile o topo global já exibe a marca) */}
      <div className="hidden h-11 items-center justify-between border-b border-border px-5 lg:flex">
        <div className="flex items-center gap-2.5">
          <span className="font-mono text-xs font-medium tracking-[0.28em] text-foreground uppercase">
            {STUDIO_META.name}
          </span>
          <span aria-hidden="true" className="font-mono text-xs text-border">
            /
          </span>
          <span className="font-mono text-[10px] tracking-[0.18em] text-muted-foreground uppercase">
            CADERNO &amp; ATELIÊ
          </span>
        </div>

        <span className="font-mono text-[10px] tracking-[0.16em] text-muted-foreground uppercase">
          {STUDIO_META.location}
        </span>
      </div>

      {/* Bloco de vídeo compacto com fallback visual elegante */}
      <div className="px-5 py-3.5">
        <div className="relative aspect-[21/9] w-full overflow-hidden border border-border bg-surface">
          {videoSrc && !hasError ? (
            <video
              src={videoSrc}
              autoPlay
              loop
              muted
              playsInline
              preload="metadata"
              onLoadedData={() => setIsLoaded(true)}
              onCanPlay={() => setIsLoaded(true)}
              onError={() => setHasError(true)}
              aria-label={caption}
              className={cn(
                "h-full w-full object-cover transition-opacity duration-500",
                isLoaded ? "opacity-100" : "opacity-0"
              )}
            />
          ) : null}

          {/* Fallback visual editorial (exibido enquanto carrega ou se a mídia não estiver disponível) */}
          {showFallback ? (
            <div
              aria-hidden={Boolean(videoSrc && !hasError)}
              className="absolute inset-0 flex flex-col justify-between p-3.5 bg-surface"
              style={{
                backgroundImage:
                  "linear-gradient(to right, rgba(20,20,20,0.05) 1px, transparent 1px), linear-gradient(to bottom, rgba(20,20,20,0.05) 1px, transparent 1px)",
                backgroundSize: "24px 24px",
              }}
            >
              <div className="flex items-center justify-between font-mono text-[9px] tracking-[0.2em] text-muted-foreground uppercase">
                <span>FILME DE BANCADA · 16MM / DIGITAL</span>
                <span>SEM ÁUDIO</span>
              </div>

              <p className="font-serif text-sm italic text-foreground/80">
                Luz natural sobre papel de algodão e pigmento em secagem.
              </p>

              <div className="flex items-center justify-between font-mono text-[9px] tracking-[0.18em] text-muted-foreground uppercase">
                <span>ISKRA ARCHIVE</span>
                <span>00:14 LOOP</span>
              </div>
            </div>
          ) : null}
        </div>

        <div className="mt-2 flex items-center justify-between gap-2 font-mono text-[10px] tracking-[0.16em] text-muted-foreground uppercase">
          <span className="truncate">{caption}</span>
          <span className="shrink-0">LOOP · MUDO</span>
        </div>
      </div>
    </header>
  );
}
