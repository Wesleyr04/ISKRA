"use client";

import * as React from "react";
import { cn } from "@/lib/utils";

/** Taxa de quadros otimizada para mobile (máximo ~20fps para baixo consumo de bateria). */
export const CRT_TARGET_FPS = 20;
export const CRT_FRAME_INTERVAL_MS = 1000 / CRT_TARGET_FPS;

/** Temporização das 4 fases da sintonização analógica de TV CRT. */
export const CRT_PHASE_SEARCH_END_MS = 700; // 0.0s — 0.7s: Busca de sinal (estática crua)
export const CRT_PHASE_LOCK_END_MS = 1200; // 0.7s — 1.2s: Varredura / Lock-on
export const CRT_PHASE_BRAND_START_MS = 1000; // 1.0s — 1.5s: Surgimento da marca RUÍDO
export const CRT_PHASE_BRAND_END_MS = 1500;

/** Micro-interferência periódica no estado estável (a cada 6s–8s, duração de 0.2s). */
export const CRT_INTERFERENCE_MIN_MS = 6000;
export const CRT_INTERFERENCE_MAX_MS = 8000;
export const CRT_INTERFERENCE_DURATION_MS = 200;

/** Resolução interna reduzida (proporção 2:3 exata) para < 0.3ms por frame no mobile. */
const CANVAS_WIDTH = 122;
const CANVAS_HEIGHT = 183;

export type CrtSignalPhase = "search" | "lock" | "reveal" | "stable";

export interface ArcoRuidoCRTProps {
  /** Texto editorial sintonizado no interior do arco. Padrão: "RUÍDO". */
  readonly label?: string;
  /** Descrição acessível do portal. */
  readonly ariaLabel?: string;
  /** Contador externo opcional: incrementá-lo dispara uma re-sintonização. */
  readonly retuneSignal?: number;
  /** Callback disparado quando o usuário aciona a re-sintonização por toque/clique. */
  readonly onRetune?: () => void;
  /** Variante compacta (ex.: página de boas-vindas `/sinal` em viewport mobile). */
  readonly compact?: boolean;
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
  return window.matchMedia("(prefers-reduced-motion: reduce)").matches === true;
}

function getReducedMotionServerSnapshot(): boolean {
  return false;
}

/** Determina a fase atual da sintonização com base no tempo decorrido (ms). */
export function resolveCrtPhase(elapsedMs: number): CrtSignalPhase {
  if (elapsedMs < CRT_PHASE_SEARCH_END_MS) return "search";
  if (elapsedMs < CRT_PHASE_BRAND_START_MS) return "lock";
  if (elapsedMs < CRT_PHASE_BRAND_END_MS) return "reveal";
  return "stable";
}

function clamp01(value: number): number {
  return Math.max(0, Math.min(1, value));
}

function nextXorshift32(seed: number): number {
  let x = seed | 0;
  x ^= x << 13;
  x ^= x >>> 17;
  x ^= x << 5;
  return x >>> 0;
}

function drawCrtFrame(params: {
  ctx: CanvasRenderingContext2D;
  imageData: ImageData;
  pixels32: Uint32Array;
  seedRef: { current: number };
  elapsedMs: number;
  isMicroGlitch: boolean;
  microGlitchProgress: number;
  reducedMotion: boolean;
}) {
  const {
    ctx,
    imageData,
    pixels32,
    seedRef,
    elapsedMs,
    isMicroGlitch,
    microGlitchProgress,
    reducedMotion,
  } = params;

  // Intensidade da estática ao longo das 4 fases
  let staticIntensity: number;
  let trackingBarY = -1;
  let trackingBarHalfHeight = 0;

  if (reducedMotion) {
    staticIntensity = 0.12;
  } else if (elapsedMs < CRT_PHASE_SEARCH_END_MS) {
    // Fase 1 (0.0s — 0.7s): estática intensa e crua de TV fora do ar
    staticIntensity = 0.96;
    trackingBarY = Math.floor(
      ((elapsedMs * 0.28) % (CANVAS_HEIGHT + 24)) - 12
    );
    trackingBarHalfHeight = 6;
  } else if (elapsedMs < CRT_PHASE_LOCK_END_MS) {
    // Fase 2 (0.7s — 1.2s): varredura rápida de cima a baixo + estabilização do granulado
    const t = clamp01(
      (elapsedMs - CRT_PHASE_SEARCH_END_MS) /
        (CRT_PHASE_LOCK_END_MS - CRT_PHASE_SEARCH_END_MS)
    );
    const easeOut = 1 - Math.pow(1 - t, 3);
    staticIntensity = 0.96 * (1 - easeOut) + 0.14 * easeOut;
    trackingBarY = Math.floor(t * (CANVAS_HEIGHT + 18)) - 9;
    trackingBarHalfHeight = 7;
  } else if (elapsedMs < CRT_PHASE_BRAND_END_MS) {
    // Fase 3 (1.2s — 1.5s): granulado suave se assentando
    const t = clamp01(
      (elapsedMs - CRT_PHASE_LOCK_END_MS) /
        (CRT_PHASE_BRAND_END_MS - CRT_PHASE_LOCK_END_MS)
    );
    staticIntensity = 0.14 - 0.02 * t;
  } else {
    // Fase 4 (loop contínuo): hum analógico leve + micro-interferência eventual de 0.2s
    staticIntensity = isMicroGlitch ? 0.34 : 0.12;
    if (isMicroGlitch) {
      trackingBarY = Math.floor(microGlitchProgress * CANVAS_HEIGHT);
      trackingBarHalfHeight = 4;
    }
  }

  let seed = seedRef.current || 0x9e3779b9;
  const width = CANVAS_WIDTH;
  const height = CANVAS_HEIGHT;

  // Base cinza-chumbo profundo (#0d1013) com leve tonalidade fria CRT
  const baseLuma = Math.round(13 + staticIntensity * 22);
  const spread = Math.round(18 + staticIntensity * 195);

  for (let y = 0; y < height; y++) {
    // Linhas de tracking e micro-saltos horizontais na Fase 1/2 ou micro-interferência
    const distFromBar =
      trackingBarY >= 0 ? Math.abs(y - trackingBarY) : 9999;
    const inTrackingBar = distFromBar <= trackingBarHalfHeight;
    const barBoost = inTrackingBar
      ? Math.round(
          (1 - distFromBar / (trackingBarHalfHeight + 1)) *
            (isMicroGlitch ? 56 : 92)
        )
      : 0;

    // Micro-saltos horizontais aleatórios durante busca de sinal ou micro-glitch
    let lineLumaBias = barBoost;
    if (staticIntensity > 0.5 || isMicroGlitch) {
      seed = nextXorshift32(seed);
      const roll = seed & 0xff;
      if (roll > 236) {
        lineLumaBias += staticIntensity > 0.5 ? 42 : 22;
      } else if (roll < 14) {
        lineLumaBias -= 18;
      }
    }

    // Scanline sutil alternada diretamente no buffer para textura CRT orgânica
    const scanDim = (y & 1) === 1 ? 0.84 : 1;
    const rowOffset = y * width;

    for (let x = 0; x < width; x++) {
      seed = nextXorshift32(seed);
      const noise = (seed >>> 24) / 255; // 0..1
      let luma = (baseLuma + (noise - 0.5) * spread + lineLumaBias) * scanDim;
      if (luma < 6) luma = 6;
      if (luma > 246) luma = 246;

      // Leve frio de fósforo CRT (canal azul/ardósia ligeiramente mais presente nas altas)
      const r = Math.min(255, Math.max(0, Math.round(luma * 0.96)));
      const g = Math.min(255, Math.max(0, Math.round(luma * 0.99)));
      const b = Math.min(255, Math.max(0, Math.round(luma * 1.04)));

      // Little-endian ABGR para Uint32Array no Canvas ImageData
      pixels32[rowOffset + x] = (255 << 24) | (b << 16) | (g << 8) | r;
    }
  }

  seedRef.current = seed;
  ctx.putImageData(imageData, 0, 0);
}

/**
 * ArcoRuidoCRT — Portal central vertical em arco com animação de sintonização de TV CRT:
 * - Fase 1 (0.0s — 0.7s): estática crua de busca de sinal (sem texto);
 * - Fase 2 (0.7s — 1.2s): barra de distorção horizontal (lock-on) + estabilização em granulado cinza-chumbo;
 * - Fase 3 (1.0s — 1.5s): surgimento editorial de `RUÍDO` com micro-glitch e brilho de fósforo CRT;
 * - Fase 4 (loop contínuo ~20fps): hum analógico leve com micro-interferência de 0.2s a cada 6s–8s;
 * - Toque/clique discreto no arco dispara uma re-sintonização analógica imediata.
 */
export function ArcoRuidoCRT({
  label = "RUÍDO",
  ariaLabel = "Portal analógico RUÍDO — toque para re-sintonizar o sinal",
  retuneSignal,
  onRetune,
  compact = false,
  className,
}: ArcoRuidoCRTProps) {
  const canvasRef = React.useRef<HTMLCanvasElement | null>(null);
  const trackingLineRef = React.useRef<HTMLDivElement | null>(null);
  const brandRef = React.useRef<HTMLDivElement | null>(null);
  const seedRef = React.useRef(0x51a7c3d9);

  // Refs mutáveis de temporização para manter 0 re-renders durante o loop rAF
  const cycleStartMsRef = React.useRef<number | null>(null);
  const nextInterferenceAtMsRef = React.useRef<number>(
    CRT_PHASE_BRAND_END_MS + CRT_INTERFERENCE_MIN_MS
  );
  const phaseRef = React.useRef<CrtSignalPhase>("search");
  const prevRetuneSignalRef = React.useRef<number | undefined>(retuneSignal);

  const reducedMotion = React.useSyncExternalStore(
    subscribeReducedMotion,
    getReducedMotionSnapshot,
    getReducedMotionServerSnapshot
  );

  // Estado React mínimo apenas para atributos acessíveis e transição de fase discreta
  const [phase, setPhase] = React.useState<CrtSignalPhase>(
    reducedMotion ? "stable" : "search"
  );
  const [retuneCount, setRetuneCount] = React.useState(0);

  const scheduleNextInterference = React.useCallback((baseElapsedMs: number) => {
    const span = CRT_INTERFERENCE_MAX_MS - CRT_INTERFERENCE_MIN_MS;
    const jitter = ((seedRef.current >>> 16) % 1000) / 1000;
    nextInterferenceAtMsRef.current =
      baseElapsedMs + CRT_INTERFERENCE_MIN_MS + Math.round(jitter * span);
  }, []);

  const triggerRetune = React.useCallback(() => {
    cycleStartMsRef.current = null;
    phaseRef.current = reducedMotion ? "stable" : "search";
    setPhase(reducedMotion ? "stable" : "search");
    setRetuneCount((c) => c + 1);
    onRetune?.();
  }, [onRetune, reducedMotion]);

  // Permite disparo externo via prop `retuneSignal`
  React.useEffect(() => {
    if (
      retuneSignal !== undefined &&
      prevRetuneSignalRef.current !== undefined &&
      retuneSignal !== prevRetuneSignalRef.current
    ) {
      cycleStartMsRef.current = null;
      phaseRef.current = reducedMotion ? "stable" : "search";
    }
    prevRetuneSignalRef.current = retuneSignal;
  }, [retuneSignal, reducedMotion]);

  // Loop de renderização Canvas otimizado (~20fps), com pausa em aba oculta e modo estático para reduced-motion
  React.useEffect(() => {
    const canvas = canvasRef.current;
    if (!canvas) return undefined;

    const ctx = canvas.getContext("2d", { alpha: false });

    let imageData: ImageData | null = null;
    let pixels32: Uint32Array | null = null;
    if (ctx) {
      try {
        imageData = ctx.createImageData(CANVAS_WIDTH, CANVAS_HEIGHT);
        pixels32 = new Uint32Array(imageData.data.buffer);
      } catch {
        imageData = null;
        pixels32 = null;
      }
    }

    const applyOverlayStyles = (
      elapsedMs: number,
      isMicroGlitch: boolean,
      microGlitchProgress: number
    ) => {
      const trackingEl = trackingLineRef.current;
      const brandEl = brandRef.current;

      // Barra de tracking (Fase 2: 0.7s — 1.2s e micro-interferência de 0.2s na Fase 4)
      if (trackingEl) {
        if (
          !reducedMotion &&
          elapsedMs >= CRT_PHASE_SEARCH_END_MS &&
          elapsedMs <= CRT_PHASE_LOCK_END_MS
        ) {
          const p = clamp01(
            (elapsedMs - CRT_PHASE_SEARCH_END_MS) /
              (CRT_PHASE_LOCK_END_MS - CRT_PHASE_SEARCH_END_MS)
          );
          trackingEl.style.opacity = `${(0.75 * (1 - p * 0.45)).toFixed(3)}`;
          trackingEl.style.transform = `translate3d(0, ${(p * 370 - 12).toFixed(1)}px, 0)`;
        } else if (!reducedMotion && isMicroGlitch) {
          trackingEl.style.opacity = "0.35";
          trackingEl.style.transform = `translate3d(0, ${(microGlitchProgress * 370 - 10).toFixed(1)}px, 0)`;
        } else {
          trackingEl.style.opacity = "0";
        }
      }

      // Texto RUÍDO (invisível na Fase 1/início da Fase 2; surge entre 1.0s e 1.5s; estável após 1.5s)
      if (brandEl) {
        if (reducedMotion || elapsedMs >= CRT_PHASE_BRAND_END_MS) {
          brandEl.style.opacity = "1";
          if (!reducedMotion && isMicroGlitch) {
            const jitterX =
              Math.sin(microGlitchProgress * Math.PI * 6) * 2.2;
            brandEl.style.transform = `translate3d(${jitterX.toFixed(2)}px, 0, 0)`;
            brandEl.style.textShadow =
              "-1.5px 0 rgba(148,197,216,0.52), 1.5px 0 rgba(244,241,234,0.38), 0 0 12px rgba(244,241,234,0.28)";
          } else {
            brandEl.style.transform = "translate3d(0, 0, 0)";
            brandEl.style.textShadow =
              "0 0 10px rgba(244,241,234,0.22), 0 0 22px rgba(148,197,216,0.14)";
          }
        } else if (elapsedMs < CRT_PHASE_BRAND_START_MS) {
          brandEl.style.opacity = "0";
          brandEl.style.transform = "translate3d(-3px, 0, 0)";
        } else {
          // Fase 3 (1.0s — 1.5s): fade-in com leve deslocamento horizontal + brilho de fósforo
          const p = clamp01(
            (elapsedMs - CRT_PHASE_BRAND_START_MS) /
              (CRT_PHASE_BRAND_END_MS - CRT_PHASE_BRAND_START_MS)
          );
          const easeOut = 1 - Math.pow(1 - p, 2.5);
          const glitchOffset = (1 - easeOut) * Math.sin(p * Math.PI * 5) * 4.5;
          const flicker = p < 0.35 && Math.floor(p * 20) % 2 === 0 ? 0.55 : 1;
          brandEl.style.opacity = `${(easeOut * flicker).toFixed(3)}`;
          brandEl.style.transform = `translate3d(${glitchOffset.toFixed(2)}px, 0, 0)`;
          brandEl.style.textShadow = `${(-1.8 * (1 - easeOut)).toFixed(2)}px 0 rgba(148,197,216,0.58), ${(1.8 * (1 - easeOut)).toFixed(2)}px 0 rgba(244,241,234,0.45), 0 0 ${(16 - 6 * easeOut).toFixed(1)}px rgba(244,241,234,0.34)`;
        }
      }
    };

    // Modo reduzido: desenha apenas 1 quadro estático suave + texto nítido, sem loop rAF
    if (reducedMotion) {
      if (ctx && imageData && pixels32) {
        drawCrtFrame({
          ctx,
          imageData,
          pixels32,
          seedRef,
          elapsedMs: CRT_PHASE_BRAND_END_MS + 100,
          isMicroGlitch: false,
          microGlitchProgress: 0,
          reducedMotion: true,
        });
      }
      applyOverlayStyles(CRT_PHASE_BRAND_END_MS + 100, false, 0);
      return undefined;
    }

    let rafId = 0;
    let lastDrawMs = -CRT_FRAME_INTERVAL_MS;
    let hiddenAtMs: number | null = null;

    const tick = (nowMs: number) => {
      rafId = window.requestAnimationFrame(tick);

      if (
        typeof document !== "undefined" &&
        document.visibilityState !== "visible"
      ) {
        return;
      }

      if (cycleStartMsRef.current === null) {
        cycleStartMsRef.current = nowMs;
        scheduleNextInterference(CRT_PHASE_BRAND_END_MS);
      }

      if (nowMs - lastDrawMs < CRT_FRAME_INTERVAL_MS) {
        return;
      }
      lastDrawMs = nowMs;

      const elapsedMs = Math.max(0, nowMs - cycleStartMsRef.current);
      const nextPhase = resolveCrtPhase(elapsedMs);
      if (nextPhase !== phaseRef.current) {
        phaseRef.current = nextPhase;
        setPhase(nextPhase);
      }

      // Verifica janela de micro-interferência (0.2s a cada 6s–8s no estado estável)
      let isMicroGlitch = false;
      let microGlitchProgress = 0;
      if (elapsedMs >= CRT_PHASE_BRAND_END_MS) {
        const glitchStart = nextInterferenceAtMsRef.current;
        const glitchEnd = glitchStart + CRT_INTERFERENCE_DURATION_MS;
        if (elapsedMs >= glitchStart && elapsedMs <= glitchEnd) {
          isMicroGlitch = true;
          microGlitchProgress = clamp01(
            (elapsedMs - glitchStart) / CRT_INTERFERENCE_DURATION_MS
          );
        } else if (elapsedMs > glitchEnd) {
          scheduleNextInterference(elapsedMs);
        }
      }

      if (ctx && imageData && pixels32) {
        drawCrtFrame({
          ctx,
          imageData,
          pixels32,
          seedRef,
          elapsedMs,
          isMicroGlitch,
          microGlitchProgress,
          reducedMotion: false,
        });
      }

      applyOverlayStyles(elapsedMs, isMicroGlitch, microGlitchProgress);
    };

    const handleVisibilityChange = () => {
      if (document.visibilityState !== "visible") {
        hiddenAtMs = performance.now();
      } else if (hiddenAtMs !== null && cycleStartMsRef.current !== null) {
        // Compensa o tempo pausado em segundo plano sem acumular saltos
        const pausedDuration = performance.now() - hiddenAtMs;
        cycleStartMsRef.current += pausedDuration;
        hiddenAtMs = null;
      }
    };

    document.addEventListener("visibilitychange", handleVisibilityChange);
    rafId = window.requestAnimationFrame(tick);

    return () => {
      window.cancelAnimationFrame(rafId);
      document.removeEventListener("visibilitychange", handleVisibilityChange);
    };
  }, [reducedMotion, retuneCount, scheduleNextInterference]);

  const handleKeyDown = (e: React.KeyboardEvent<HTMLDivElement>) => {
    if (e.key === "Enter" || e.key === " ") {
      e.preventDefault();
      triggerRetune();
    }
  };

  return (
    <div
      role="button"
      tabIndex={0}
      aria-label={ariaLabel}
      data-testid="arco-ruido-crt"
      data-crt-phase={reducedMotion ? "stable" : phase}
      data-retune-count={retuneCount}
      onClick={triggerRetune}
      onKeyDown={handleKeyDown}
      className={cn(
        "iskra-center-art group relative cursor-pointer overflow-hidden rounded-t-full border border-[rgba(148,197,216,0.22)] bg-[#0b0b0b] select-none focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-[#94C5D8]",
        className
      )}
    >
      {/* Canvas leve (~20fps, 122×183 interno) para estática crua e granulação CRT */}
      <canvas
        ref={canvasRef}
        width={CANVAS_WIDTH}
        height={CANVAS_HEIGHT}
        aria-hidden="true"
        data-testid="arco-ruido-crt-canvas"
        className="block h-full w-full [image-rendering:pixelated]"
      />

      {/* Linha horizontal de distorção / tracking CRT (Fase 2 + micro-interferências) */}
      <div
        ref={trackingLineRef}
        aria-hidden="true"
        data-testid="arco-ruido-crt-tracking"
        className="pointer-events-none absolute inset-x-0 top-0 h-5 opacity-0 will-change-transform"
        style={{
          background:
            "linear-gradient(to bottom, rgba(244,241,234,0) 0%, rgba(148,197,216,0.26) 38%, rgba(244,241,234,0.48) 52%, rgba(148,197,216,0.18) 72%, rgba(244,241,234,0) 100%)",
        }}
      />

      {/* Palavra editorial RUÍDO no centro/terço superior do arco (Fase 3 -> Fase 4) */}
      <div
        ref={brandRef}
        data-testid="arco-ruido-crt-brand"
        className="pointer-events-none absolute inset-x-0 top-[33%] flex -translate-y-1/2 flex-col items-center justify-center px-4 text-center will-change-transform"
        style={{
          opacity: reducedMotion ? 1 : 0,
          textShadow:
            "0 0 10px rgba(244,241,234,0.22), 0 0 22px rgba(148,197,216,0.14)",
        }}
      >
        <span
          className={
            compact
              ? "text-[17px] leading-none font-normal tracking-[0.2em] text-[#f4f1ea] uppercase pl-[0.2em] sm:text-[20px]"
              : "text-[26px] leading-none font-normal tracking-[0.24em] text-[#f4f1ea] uppercase pl-[0.24em]"
          }
          style={{
            fontFamily:
              'var(--font-newsreader), var(--font-instrument-serif), Georgia, "Times New Roman", serif',
          }}
        >
          {label}
        </span>
      </div>

      {/* Overlay de scanlines CRT horizontais finas */}
      <div
        aria-hidden="true"
        data-testid="arco-ruido-crt-scanlines"
        className="pointer-events-none absolute inset-0"
        style={{
          backgroundImage:
            "repeating-linear-gradient(to bottom, rgba(0,0,0,0) 0px, rgba(0,0,0,0) 2px, rgba(0,0,0,0.34) 2px, rgba(0,0,0,0.34) 3px)",
        }}
      />

      {/* Vinheta interna suave escurecendo bordas e base do arco sobre o fundo escuro */}
      <div
        aria-hidden="true"
        className="pointer-events-none absolute inset-0"
        style={{
          background:
            "radial-gradient(ellipse at 50% 42%, rgba(12,12,12,0) 34%, rgba(12,12,12,0.54) 78%, rgba(12,12,12,0.92) 100%), linear-gradient(to top, #0c0c0c 0%, rgba(12,12,12,0.52) 24%, rgba(12,12,12,0) 54%)",
        }}
      />
    </div>
  );
}
