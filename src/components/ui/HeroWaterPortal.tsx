"use client";

import * as React from "react";
import { cn } from "@/lib/utils";

export const HERO_WATER_STILL_SRC = "/images/ruido-hero-water-still.jpg";
export const HERO_WATER_FIRST_IMPACT_MS = 1200;
export const HERO_WATER_CYCLE_INTERVAL_MS = 21000;
export const HERO_WATER_SECOND_STONE_OFFSET_MS = 1600;
export const HERO_WATER_MAX_CONCURRENT_STONES = 4;

export interface ImpactPoint {
  readonly xPct: number;
  readonly yPct: number;
}

export const HERO_WATER_IMPACT_PAIRS: readonly (readonly [
  ImpactPoint,
  ImpactPoint,
])[] = [
  [
    { xPct: 34, yPct: 38 },
    { xPct: 66, yPct: 62 },
  ],
  [
    { xPct: 62, yPct: 34 },
    { xPct: 36, yPct: 65 },
  ],
  [
    { xPct: 48, yPct: 45 },
    { xPct: 30, yPct: 60 },
  ],
] as const;

interface WaveSpec {
  readonly delayMs: number;
  readonly durationMs: number;
  readonly peakOpacity: number;
  readonly sizePct: number;
  readonly blurPx: number;
}

const PRIMARY_STONE_WAVES: readonly WaveSpec[] = [
  { delayMs: 0, durationMs: 6200, peakOpacity: 0.55, sizePct: 245, blurPx: 1.5 },
  { delayMs: 380, durationMs: 6650, peakOpacity: 0.38, sizePct: 258, blurPx: 1.9 },
  { delayMs: 820, durationMs: 7100, peakOpacity: 0.24, sizePct: 270, blurPx: 2.3 },
  { delayMs: 1320, durationMs: 7500, peakOpacity: 0.15, sizePct: 280, blurPx: 2.7 },
] as const;

const SECONDARY_STONE_WAVES: readonly WaveSpec[] = [
  { delayMs: 0, durationMs: 6300, peakOpacity: 0.48, sizePct: 248, blurPx: 1.6 },
  { delayMs: 420, durationMs: 6850, peakOpacity: 0.32, sizePct: 264, blurPx: 2.1 },
  { delayMs: 900, durationMs: 7400, peakOpacity: 0.19, sizePct: 278, blurPx: 2.6 },
] as const;

interface ActiveStone {
  readonly id: number;
  readonly xPct: number;
  readonly yPct: number;
  readonly kind: "primary" | "secondary";
  readonly waves: readonly WaveSpec[];
}

export interface HeroWaterPortalProps {
  readonly alt?: string;
  readonly imageSrc?: string;
  readonly className?: string;
  /** Permite ao OrbitHero ignorar cliques no arco após um gesto de arraste. */
  readonly shouldIgnoreClick?: () => boolean;
}

function clampPercent(value: number): number {
  return Math.max(12, Math.min(88, Math.round(value)));
}

function getStoneLifespanMs(waves: readonly WaveSpec[]): number {
  let maxEnd = 550;
  for (const w of waves) {
    const end = w.delayMs + w.durationMs;
    if (end > maxEnd) maxEnd = end;
  }
  return maxEnd + 120;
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
 * Portal central em arco vertical do Hero RUÍDO (v4.7.2):
 * - Base fotográfica de superfície de água noturna parada com respiração ambiental quase imperceptível.
 * - Coreografia em CSS puro + React (zero Canvas 2D) disparando 2 pedras em sequência
 *   (1,2s após carregar e a cada 21s), gerando ondas largas (240%–280% da largura do arco)
 *   com relevo óptico (vale escuro + crista ardósia em `mix-blend-mode: screen`).
 * - Pausa automaticamente com aba oculta (`document.visibilityState !== "visible"`),
 *   respeita `prefers-reduced-motion: reduce` e suporta clique opcional direto no arco.
 */
export function HeroWaterPortal({
  alt = "Superfície de água noturna em repouso com propagação e interferência de ondas do RUÍDO",
  imageSrc = HERO_WATER_STILL_SRC,
  className,
  shouldIgnoreClick,
}: HeroWaterPortalProps) {
  const portalRef = React.useRef<HTMLDivElement | null>(null);
  const [stones, setStones] = React.useState<readonly ActiveStone[]>([]);
  const reducedMotion = React.useSyncExternalStore(
    subscribeReducedMotion,
    getReducedMotionSnapshot,
    getReducedMotionServerSnapshot
  );

  const nextIdRef = React.useRef(1);
  const pairIndexRef = React.useRef(0);
  const timersRef = React.useRef<Set<ReturnType<typeof setTimeout>>>(new Set());
  const stoneCleanupTimersRef = React.useRef<
    Map<number, ReturnType<typeof setTimeout>>
  >(new Map());

  const clearStoneCleanupTimer = React.useCallback((stoneId: number) => {
    const existing = stoneCleanupTimersRef.current.get(stoneId);
    if (existing !== undefined) {
      clearTimeout(existing);
      stoneCleanupTimersRef.current.delete(stoneId);
    }
  }, []);

  const removeStone = React.useCallback(
    (stoneId: number) => {
      clearStoneCleanupTimer(stoneId);
      setStones((prev) => {
        if (!prev.some((s) => s.id === stoneId)) return prev;
        return prev.filter((s) => s.id !== stoneId);
      });
    },
    [clearStoneCleanupTimer]
  );

  const spawnStone = React.useCallback(
    (point: ImpactPoint, kind: "primary" | "secondary") => {
      const id = nextIdRef.current++;
      const waves =
        kind === "primary" ? PRIMARY_STONE_WAVES : SECONDARY_STONE_WAVES;
      const stone: ActiveStone = {
        id,
        xPct: point.xPct,
        yPct: point.yPct,
        kind,
        waves,
      };

      setStones((prev) => {
        const next = [...prev, stone];
        if (next.length > HERO_WATER_MAX_CONCURRENT_STONES) {
          const evicted = next.slice(
            0,
            next.length - HERO_WATER_MAX_CONCURRENT_STONES
          );
          for (const old of evicted) {
            clearStoneCleanupTimer(old.id);
          }
          return next.slice(-HERO_WATER_MAX_CONCURRENT_STONES);
        }
        return next;
      });

      const cleanupTimer = setTimeout(() => {
        stoneCleanupTimersRef.current.delete(id);
        setStones((prev) => prev.filter((s) => s.id !== id));
      }, getStoneLifespanMs(waves));

      stoneCleanupTimersRef.current.set(id, cleanupTimer);
    },
    [clearStoneCleanupTimer]
  );

  const triggerTwoStoneCycle = React.useCallback(() => {
    if (
      typeof document !== "undefined" &&
      document.visibilityState !== "visible"
    ) {
      return;
    }

    const pair =
      HERO_WATER_IMPACT_PAIRS[
        pairIndexRef.current % HERO_WATER_IMPACT_PAIRS.length
      ];
    pairIndexRef.current += 1;

    spawnStone(pair[0], "primary");

    const secondTimer = setTimeout(() => {
      timersRef.current.delete(secondTimer);
      if (
        typeof document !== "undefined" &&
        document.visibilityState !== "visible"
      ) {
        return;
      }
      spawnStone(pair[1], "secondary");
    }, HERO_WATER_SECOND_STONE_OFFSET_MS);

    timersRef.current.add(secondTimer);
  }, [spawnStone]);

  // Agenda primeiro impacto em 1,2s e ciclo recorrente exato a cada 21s
  React.useEffect(() => {
    const activeTimers = timersRef.current;
    const activeCleanupTimers = stoneCleanupTimersRef.current;

    if (reducedMotion) {
      return undefined;
    }

    let intervalId: ReturnType<typeof setInterval> | null = null;

    const firstTimer = setTimeout(() => {
      activeTimers.delete(firstTimer);
      triggerTwoStoneCycle();
      intervalId = setInterval(() => {
        triggerTwoStoneCycle();
      }, HERO_WATER_CYCLE_INTERVAL_MS);
    }, HERO_WATER_FIRST_IMPACT_MS);
    activeTimers.add(firstTimer);

    return () => {
      if (intervalId !== null) {
        clearInterval(intervalId);
      }
      for (const timer of activeTimers) {
        clearTimeout(timer);
      }
      activeTimers.clear();
      for (const timer of activeCleanupTimers.values()) {
        clearTimeout(timer);
      }
      activeCleanupTimers.clear();
    };
  }, [reducedMotion, triggerTwoStoneCycle]);

  const handlePortalClick = React.useCallback(
    (e: React.MouseEvent<HTMLDivElement>) => {
      if (reducedMotion) return;
      if (shouldIgnoreClick?.()) return;
      const el = portalRef.current;
      if (!el) return;

      const rect = el.getBoundingClientRect();
      if (rect.width <= 0 || rect.height <= 0) {
        spawnStone({ xPct: 50, yPct: 48 }, "primary");
        return;
      }

      const xPct = clampPercent(((e.clientX - rect.left) / rect.width) * 100);
      const yPct = clampPercent(((e.clientY - rect.top) / rect.height) * 100);
      spawnStone({ xPct, yPct }, "primary");
    },
    [reducedMotion, shouldIgnoreClick, spawnStone]
  );

  return (
    <div
      ref={portalRef}
      data-testid="hero-water-portal"
      onClick={handlePortalClick}
      className={cn(
        "iskra-center-art relative overflow-hidden rounded-t-full border border-[rgba(148,197,216,0.14)] bg-[#0b0b0b]",
        className
      )}
    >
      <style>{`
        @keyframes ruidoWaterAmbient {
          0% {
            transform: scale(1.02) translate3d(0px, 0px, 0px);
          }
          100% {
            transform: scale(1.05) translate3d(-3px, 2px, 0px);
          }
        }
        @keyframes ruidoWaterPlunge {
          0% {
            transform: translate3d(-50%, -50%, 0) scale(0.15);
            opacity: 0;
          }
          28% {
            transform: translate3d(-50%, -50%, 0) scale(1.25);
            opacity: 0.92;
          }
          100% {
            transform: translate3d(-50%, -50%, 0) scale(0);
            opacity: 0;
          }
        }
        @keyframes ruidoWaterWaveExpand {
          0% {
            transform: translate3d(-50%, -50%, 0) scale(0.038);
            opacity: 0;
          }
          7% {
            opacity: var(--wave-peak, 0.55);
          }
          34% {
            opacity: calc(var(--wave-peak, 0.55) * 0.72);
          }
          70% {
            opacity: calc(var(--wave-peak, 0.55) * 0.24);
          }
          100% {
            transform: translate3d(-50%, -50%, 0) scale(1);
            opacity: 0;
          }
        }
        .ruido-water-base-photo {
          transform-origin: 50% 50%;
          animation: ruidoWaterAmbient 26s ease-in-out infinite alternate;
          will-change: transform;
        }
        .ruido-water-plunge {
          position: absolute;
          width: 34px;
          height: 34px;
          border-radius: 9999px;
          pointer-events: none;
          mix-blend-mode: screen;
          background: radial-gradient(
            circle,
            rgba(218, 239, 247, 0.88) 0%,
            rgba(148, 197, 216, 0.58) 30%,
            rgba(111, 163, 184, 0.2) 58%,
            rgba(111, 163, 184, 0) 76%
          );
          animation: ruidoWaterPlunge 550ms cubic-bezier(0.22, 1, 0.36, 1) forwards;
          will-change: transform, opacity;
        }
        .ruido-water-wave {
          position: absolute;
          aspect-ratio: 1 / 1;
          border-radius: 9999px;
          pointer-events: none;
          animation-name: ruidoWaterWaveExpand;
          animation-timing-function: cubic-bezier(0.12, 0.58, 0.24, 1);
          animation-fill-mode: both;
          will-change: transform, opacity;
        }
        .ruido-water-wave-trough {
          background: radial-gradient(
            circle,
            rgba(4, 7, 10, 0) 54%,
            rgba(4, 7, 10, 0.46) 62%,
            rgba(6, 10, 14, 0.16) 69%,
            rgba(4, 7, 10, 0) 74%,
            rgba(4, 7, 10, 0.45) 81%,
            rgba(4, 7, 10, 0) 90%
          );
        }
        .ruido-water-wave-crest {
          background: radial-gradient(
            circle,
            rgba(111, 163, 184, 0) 58%,
            rgba(111, 163, 184, 0.22) 66%,
            rgba(148, 197, 216, 0.34) 72%,
            rgba(111, 163, 184, 0.22) 77%,
            rgba(148, 197, 216, 0) 86%
          );
        }
        @media (prefers-reduced-motion: reduce) {
          .ruido-water-base-photo,
          .ruido-water-plunge,
          .ruido-water-wave {
            animation: none !important;
          }
        }
      `}</style>

      {/* 1. Superfície fotográfica de água noturna parada */}
      {/* eslint-disable-next-line @next/next/no-img-element */}
      <img
        src={imageSrc}
        alt={alt}
        data-testid="ruido-hero-water-still"
        loading="eager"
        decoding="async"
        draggable={false}
        className="ruido-water-base-photo block h-full w-full object-cover object-center"
      />

      {/* 2. Camada de vales e sombras (profundidade líquida) */}
      {!reducedMotion && stones.length > 0 ? (
        <div
          aria-hidden="true"
          data-testid="hero-water-troughs-layer"
          className="pointer-events-none absolute inset-0 overflow-hidden"
        >
          {stones.map((stone) =>
            stone.waves.map((wave, idx) => (
              <span
                key={`trough-${stone.id}-${idx}`}
                className="ruido-water-wave ruido-water-wave-trough"
                style={
                  {
                    left: `${stone.xPct}%`,
                    top: `${stone.yPct}%`,
                    width: `${wave.sizePct}%`,
                    filter: `blur(${wave.blurPx}px)`,
                    animationDuration: `${wave.durationMs}ms`,
                    animationDelay: `${wave.delayMs}ms`,
                    "--wave-peak": String(wave.peakOpacity),
                  } as React.CSSProperties
                }
              />
            ))
          )}
        </div>
      ) : null}

      {/* 3. Camada de cristas iluminadas com mix-blend-mode: screen (interferência construtiva real) */}
      {!reducedMotion && stones.length > 0 ? (
        <div
          aria-hidden="true"
          data-testid="hero-water-crests-layer"
          className="pointer-events-none absolute inset-0 overflow-hidden mix-blend-screen"
        >
          {stones.map((stone) => (
            <React.Fragment key={`crest-stone-${stone.id}`}>
              {/* Núcleo especular do impacto inicial (0ms -> 550ms) */}
              <span
                data-testid="hero-water-plunge"
                data-stone-kind={stone.kind}
                className="ruido-water-plunge"
                style={{
                  left: `${stone.xPct}%`,
                  top: `${stone.yPct}%`,
                }}
              />

              {/* Trem de ondas largas escalonadas (245%–280% da largura do arco) */}
              {stone.waves.map((wave, idx) => {
                const isLastWave = idx === stone.waves.length - 1;
                return (
                  <span
                    key={`crest-${stone.id}-${idx}`}
                    data-testid="hero-water-wave"
                    data-stone-id={stone.id}
                    data-wave-index={idx}
                    onAnimationEnd={
                      isLastWave ? () => removeStone(stone.id) : undefined
                    }
                    className="ruido-water-wave ruido-water-wave-crest"
                    style={
                      {
                        left: `${stone.xPct}%`,
                        top: `${stone.yPct}%`,
                        width: `${wave.sizePct}%`,
                        filter: `blur(${wave.blurPx}px)`,
                        animationDuration: `${wave.durationMs}ms`,
                        animationDelay: `${wave.delayMs}ms`,
                        "--wave-peak": String(wave.peakOpacity),
                      } as React.CSSProperties
                    }
                  />
                );
              })}
            </React.Fragment>
          ))}
        </div>
      ) : null}

      {/* 4. Fallback acessível estático para prefers-reduced-motion: reduce */}
      {reducedMotion ? (
        <div
          aria-hidden="true"
          data-testid="hero-water-reduced-ring"
          className="pointer-events-none absolute inset-0 mix-blend-screen"
          style={{
            background:
              "radial-gradient(circle at 48% 46%, rgba(148,197,216,0) 26%, rgba(111,163,184,0.12) 34%, rgba(148,197,216,0.2) 37%, rgba(111,163,184,0.08) 41%, rgba(148,197,216,0) 48%)",
          }}
        />
      ) : null}

      {/* 5. Vinheta suave para o preto fosco do hero nas bordas e base */}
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
