"use client";

import * as React from "react";
import { cn } from "@/lib/utils";

export const HERO_WATER_STILL_SRC = "/images/ruido-hero-water-still.jpg";
export const HERO_WATER_VIDEO_MP4_SRC = "/videos/ruido-hero-water.mp4";
export const HERO_WATER_VIDEO_WEBM_SRC = "/videos/ruido-hero-water.webm";
export const HERO_WATER_FIRST_IMPACT_MS = 1200;
export const HERO_WATER_CYCLE_INTERVAL_MS = 21000;

export interface HeroWaterPortalProps {
  readonly alt?: string;
  readonly imageSrc?: string;
  /** Vídeo (.mp4) em `public/videos/ruido-hero-water.mp4`. */
  readonly videoMp4Src?: string;
  /** Vídeo (.webm) em `public/videos/ruido-hero-water.webm`. */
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
  // Bloqueia apenas quando `prefers-reduced-motion` for explicitamente `reduce`
  return window.matchMedia("(prefers-reduced-motion: reduce)").matches === true;
}

function getReducedMotionServerSnapshot(): boolean {
  return false;
}

/**
 * Portal central em arco vertical do Hero RUÍDO (v4.7.3):
 * - Fotografia calma de superfície de água noturna (`ruido-hero-water-still.jpg`) como `poster` e fallback;
 * - Vídeo silencioso de física real de interferência (`ruido-hero-water.{mp4,webm}`) com
 *   `muted`, `playsInline`, `preload="auto"` e sem `loop` nativo;
 * - Dispara `currentTime = 0` + `await video.play()` `1,2s` após `loadeddata` (ou se já carregado em cache)
 *   e repete exatamente a cada `21s` (`21000ms`), pausando em `currentTime = 0` no `onEnded`
 *   e quando `document.visibilityState !== "visible"` ou `prefers-reduced-motion: reduce`.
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
  const [loadedDataReady, setLoadedDataReady] = React.useState(false);
  const reducedMotion = React.useSyncExternalStore(
    subscribeReducedMotion,
    getReducedMotionSnapshot,
    getReducedMotionServerSnapshot
  );

  const hasVideoSource = Boolean((videoWebmSrc || videoMp4Src) && !videoFailed);
  const shouldUseVideo = hasVideoSource && !reducedMotion;

  const playCycleOnce = React.useCallback(async () => {
    const video = videoRef.current;
    if (!video) return;
    if (
      typeof document !== "undefined" &&
      document.visibilityState !== "visible"
    ) {
      return;
    }

    try {
      // Garante mudo na propriedade DOM (fix conhecido do React para autoplay em Safari/iOS)
      video.muted = true;
      video.defaultMuted = true;
      video.currentTime = 0;
      await video.play();
    } catch (err) {
      if (process.env.NODE_ENV !== "production") {
        console.warn("[RUÍDO:HeroWaterPortal] Falha ao reproduzir vídeo:", err);
      }
    }
  }, []);

  // Garante captura mesmo quando o vídeo já estava em cache (readyState >= 2) antes da hidratação
  React.useEffect(() => {
    if (!shouldUseVideo) return undefined;
    const video = videoRef.current;
    if (!video) return undefined;

    video.muted = true;
    video.defaultMuted = true;

    const handleLoadedData = () => {
      setLoadedDataReady(true);
    };

    if (video.readyState >= 2) {
      const immediate = setTimeout(handleLoadedData, 0);
      return () => clearTimeout(immediate);
    }

    video.addEventListener("loadeddata", handleLoadedData, { once: true });
    return () => {
      video.removeEventListener("loadeddata", handleLoadedData);
    };
  }, [shouldUseVideo, videoMp4Src, videoWebmSrc]);

  // Agenda 1º impacto 1,2s após `loadeddata` inicial e repete exatamente a cada 21s (21000ms)
  React.useEffect(() => {
    if (!shouldUseVideo || !loadedDataReady) return undefined;

    let intervalId: ReturnType<typeof setInterval> | null = null;
    const firstTimer = setTimeout(() => {
      void playCycleOnce();
      intervalId = setInterval(() => {
        void playCycleOnce();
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
  }, [shouldUseVideo, loadedDataReady, playCycleOnce]);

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
          preload="auto"
          onLoadedData={() => setLoadedDataReady(true)}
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
            setLoadedDataReady(false);
          }}
          className="block h-full w-full object-cover object-center"
        >
          {videoMp4Src ? <source src={videoMp4Src} type="video/mp4" /> : null}
          {videoWebmSrc ? <source src={videoWebmSrc} type="video/webm" /> : null}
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
