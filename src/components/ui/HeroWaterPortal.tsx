"use client";

import * as React from "react";
import { cn } from "@/lib/utils";

export const HERO_WATER_STILL_SRC = "/images/ruido-hero-water-still.jpg";
export const HERO_WATER_FIRST_IMPACT_MS = 1200;
export const HERO_WATER_CYCLE_INTERVAL_MS = 21000;

export interface HeroWaterPortalProps {
  readonly alt?: string;
  readonly imageSrc?: string;
  /** Vídeo opcional (.mp4) localizado em `public/videos/ruido-hero-water.mp4` (passado apenas quando existente). */
  readonly videoMp4Src?: string;
  /** Vídeo opcional (.webm) localizado em `public/videos/ruido-hero-water.webm` (passado apenas quando existente). */
  readonly videoWebmSrc?: string;
  readonly className?: string;
}

function subscribeReducedMotion(onStoreChange: () => void): () => void {
  if (typeof window === "undefined" || typeof window.matchMedia !== "function") {
    return () => {};
  }
  const mq = window.matchMedia("(prefers-reduced-motion: reduce)");
  if (typeof mq.addEventListener === "function") {
    mq.addEventListener("change", onStoreChange);
    return () => mq.removeEventListener("change", onStoreChange);
  }
  return () => {};
}

function getReducedMotionSnapshot(): boolean {
  if (typeof window === "undefined" || typeof window.matchMedia !== "function") {
    return false;
  }
  return window.matchMedia("(prefers-reduced-motion: reduce)").matches;
}

function getReducedMotionServerSnapshot(): boolean {
  return false;
}

/**
 * Portal central em arco vertical do Hero RUÍDO (v4.7.3):
 * - Fotografia limpa de superfície de água noturna parada (`ruido-hero-water-still.jpg`)
 *   com `object-cover object-center` e vinheta suave para o preto fosco `#0c0c0c`.
 * - Zero ondas fake em CSS, zero `radial-gradient` de anéis artificiais e zero efeito de clique.
 * - Suporte real opcional para vídeo silencioso (`public/videos/ruido-hero-water.{mp4,webm}`):
 *   - Quando o arquivo existe e carrega sem erro: reproduz uma vez após `1,2s` e repete
 *     exatamente a cada `21s` (`21000ms`), permanecendo pausado no quadro calmo nos intervalos
 *     e pausando com aba oculta (`document.visibilityState !== "visible"`) ou `prefers-reduced-motion`.
 *   - Quando o arquivo não existe ou falha: renderiza apenas a fotografia limpa sem erro 404.
 */
export function HeroWaterPortal({
  alt = "Superfície de água noturna em repouso no portal central do RUÍDO",
  imageSrc = HERO_WATER_STILL_SRC,
  videoMp4Src,
  videoWebmSrc,
  className,
}: HeroWaterPortalProps) {
  const videoRef = React.useRef<HTMLVideoElement | null>(null);
  const [videoFailed, setVideoFailed] = React.useState(false);
  const [videoReady, setVideoReady] = React.useState(false);
  const reducedMotion = React.useSyncExternalStore(
    subscribeReducedMotion,
    getReducedMotionSnapshot,
    getReducedMotionServerSnapshot
  );

  const hasVideoSource = Boolean((videoWebmSrc || videoMp4Src) && !videoFailed);
  const shouldUseVideo = hasVideoSource && !reducedMotion;

  const triggerVideoPlayback = React.useCallback(() => {
    const video = videoRef.current;
    if (!video) return;
    if (
      typeof document !== "undefined" &&
      document.visibilityState !== "visible"
    ) {
      return;
    }
    try {
      video.currentTime = 0;
      const playPromise = video.play();
      if (playPromise && typeof playPromise.catch === "function") {
        playPromise.catch(() => {
          // Navegadores com autoplay restrito permanecem no poster estático sem erro
        });
      }
    } catch {
      // Ignora erro síncrono de mídia em ambientes sem suporte completo
    }
  }, []);

  // Reproduz o vídeo real após 1,2s e repete exatamente a cada 21s (quando pronto)
  React.useEffect(() => {
    if (!shouldUseVideo || !videoReady) return undefined;

    let intervalId: ReturnType<typeof setInterval> | null = null;
    const firstTimer = setTimeout(() => {
      triggerVideoPlayback();
      intervalId = setInterval(() => {
        triggerVideoPlayback();
      }, HERO_WATER_CYCLE_INTERVAL_MS);
    }, HERO_WATER_FIRST_IMPACT_MS);

    const handleVisibilityChange = () => {
      if (document.visibilityState !== "visible") {
        videoRef.current?.pause();
      }
    };

    document.addEventListener("visibilitychange", handleVisibilityChange);

    return () => {
      clearTimeout(firstTimer);
      if (intervalId !== null) {
        clearInterval(intervalId);
      }
      document.removeEventListener("visibilitychange", handleVisibilityChange);
    };
  }, [shouldUseVideo, videoReady, triggerVideoPlayback]);

  return (
    <div
      data-testid="hero-water-portal"
      className={cn(
        "iskra-center-art relative overflow-hidden rounded-t-full border border-[rgba(148,197,216,0.14)] bg-[#0b0b0b]",
        className
      )}
    >
      {shouldUseVideo ? (
        <video
          ref={videoRef}
          data-testid="ruido-hero-water-video"
          aria-label={alt}
          poster={imageSrc}
          muted
          playsInline
          preload="metadata"
          onCanPlay={() => setVideoReady(true)}
          onEnded={() => {
            const video = videoRef.current;
            if (video) {
              video.pause();
              try {
                video.currentTime = 0;
              } catch {
                // Ignora se currentTime não puder ser redefinido
              }
            }
          }}
          onError={() => {
            setVideoFailed(true);
            setVideoReady(false);
          }}
          className="block h-full w-full object-cover object-center"
        >
          {videoWebmSrc ? <source src={videoWebmSrc} type="video/webm" /> : null}
          {videoMp4Src ? <source src={videoMp4Src} type="video/mp4" /> : null}
        </video>
      ) : (
        /* eslint-disable-next-line @next/next/no-img-element */
        <img
          src={imageSrc}
          alt={alt}
          data-testid="ruido-hero-water-still"
          loading="eager"
          decoding="async"
          draggable={false}
          className="block h-full w-full object-cover object-center"
        />
      )}

      {/* Vinheta suave fundindo bordas e base ao preto fosco do hero */}
      <div
        aria-hidden="true"
        className="pointer-events-none absolute inset-0"
        style={{
          background:
            "radial-gradient(ellipse at 50% 42%, rgba(12,12,12,0) 38%, rgba(12,12,12,0.52) 82%, rgba(12,12,12,0.88) 100%), linear-gradient(to top, #0c0c0c 0%, rgba(12,12,12,0.44) 24%, rgba(12,12,12,0) 56%)",
        }}
      />
    </div>
  );
}
