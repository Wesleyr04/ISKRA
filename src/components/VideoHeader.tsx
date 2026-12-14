"use client";

import * as React from "react";
import { STUDIO_META } from "@/data/iskra";
import { cn } from "@/lib/utils";

export interface VideoHeaderProps {
  videoSrc?: string;
  title?: string;
  caption?: string;
  className?: string;
}

export function VideoHeader({
  videoSrc = STUDIO_META.videoSrc,
  title = STUDIO_META.videoTitle,
  caption = STUDIO_META.videoLabel,
  className,
}: VideoHeaderProps) {
  const [hasError, setHasError] = React.useState<boolean>(!videoSrc);
  const [isLoaded, setIsLoaded] = React.useState<boolean>(false);

  const showFallback = !videoSrc || hasError || !isLoaded;

  return (
    <header className={cn("px-6 pt-7 pb-6 sm:px-7 lg:pt-8", className)}>
      {/* Assinatura pessoal do espaço (visível no desktop; no mobile o cabeçalho leve já apresenta o nome) */}
      <div className="hidden lg:block pb-6 border-b border-border/80">
        <div className="flex items-baseline justify-between gap-3">
          <span className="font-serif text-[28px] leading-none font-normal tracking-tight text-foreground">
            {STUDIO_META.name}
          </span>
          <span className="font-mono text-[10px] tracking-[0.18em] text-muted-foreground uppercase">
            {STUDIO_META.location}
          </span>
        </div>

        <p className="mt-2.5 font-serif text-[14.5px] italic leading-relaxed text-muted-foreground">
          {STUDIO_META.intro}
        </p>
      </div>

      {/* Registro em vídeo em destaque na abertura do feed */}
      <div className="lg:mt-6">
        <div className="mb-2 flex items-center justify-between font-mono text-[10px] tracking-[0.18em] text-muted-foreground uppercase">
          <span>{caption}</span>
          <span>Caderno vivo</span>
        </div>

        <div className="relative aspect-[16/10] w-full overflow-hidden bg-surface">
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
              aria-label={title}
              className={cn(
                "h-full w-full object-cover transition-opacity duration-700",
                isLoaded ? "opacity-100" : "opacity-0"
              )}
            />
          ) : null}

          {showFallback ? (
            <div
              aria-hidden={Boolean(videoSrc && !hasError)}
              className="absolute inset-0 flex flex-col justify-between bg-surface p-4"
            >
              <span className="font-mono text-[9px] tracking-[0.2em] text-muted-foreground uppercase">
                Caderno de ateliê · Filme silencioso
              </span>

              <p className="font-serif text-[15px] italic leading-relaxed text-foreground/80">
                {title}
              </p>

              <span className="font-mono text-[9px] tracking-[0.16em] text-muted-foreground uppercase">
                Iskra · Registro contínuo
              </span>
            </div>
          ) : null}
        </div>

        <p className="mt-2.5 font-serif text-[13.5px] italic leading-relaxed text-muted-foreground">
          {title}
        </p>
      </div>
    </header>
  );
}
