"use client";

import * as React from "react";
import {
  MAX_SPARKS_PER_VISITOR,
  type ArtworkIgnitionStateDTO,
} from "@/domain/types/sparks";
import { cn } from "@/lib/utils";

const HOLD_DELAY_MS = 220;
const HOLD_STEP_INTERVAL_MS = 175;
const TAP_DEBOUNCE_MS = 260;
const RING_RADIUS = 14;
const RING_CIRCUMFERENCE = 2 * Math.PI * RING_RADIUS;

export interface IskraSparkControlProps {
  /** ID (UUID) da obra usado na rota `/api/obras/[id]/spark` (fallback para `artworkSlug`). */
  artworkId?: string;
  artworkSlug: string;
  initialVisitorCount?: number;
  initialSparksCount?: number;
  initialMoral?: number;
  initialUniqueVisitors?: number;
  maxPerVisitor?: number;
  onStateChange?: (state: ArtworkIgnitionStateDTO) => void;
}

/**
 * Mini marcador editorial Brasa Contida (usado nos cards de listagem de `/obras`).
 */
export function IskraSparkGlyph({
  active = false,
  level,
  size = 14,
  className,
}: {
  active?: boolean;
  /** Compatibilidade opcional com chamadas anteriores baseadas em nível numérico. */
  level?: number;
  size?: number;
  className?: string;
}) {
  const isLit = active || (typeof level === "number" && level > 0);

  return (
    <svg
      width={size}
      height={size}
      viewBox="0 0 16 16"
      fill="none"
      xmlns="http://www.w3.org/2000/svg"
      aria-hidden="true"
      className={cn("shrink-0", className)}
    >
      <circle
        cx="8"
        cy="8"
        r="6.25"
        stroke={isLit ? "rgba(255,77,46,0.55)" : "rgba(244,241,234,0.22)"}
        strokeWidth="1.25"
      />
      <circle
        cx="8"
        cy="8"
        r="2.5"
        fill={isLit ? "#ff4d2e" : "rgba(244,241,234,0.45)"}
      />
    </svg>
  );
}

function safeVibrate(durationMs: number) {
  if (
    typeof navigator !== "undefined" &&
    typeof navigator.vibrate === "function"
  ) {
    try {
      navigator.vibrate(durationMs);
    } catch {
      // Silencioso em navegadores sem suporte a vibração
    }
  }
}

function buildIgnitionAriaLabel(
  visitorCount: number,
  maxPerVisitor: number,
  moral: number
): string {
  if (visitorCount >= maxPerVisitor) {
    return `Ignição concluída (${visitorCount} de ${maxPerVisitor}). Moral total da obra: ${moral}.`;
  }
  if (visitorCount === 0) {
    return `Ignição da obra (0 de ${maxPerVisitor}). Toque para somar 1 ou segure para carregar. Moral total: ${moral}.`;
  }
  return `Ignição da obra (${visitorCount} de ${maxPerVisitor}). Toque para somar 1 ou segure para carregar até ${maxPerVisitor}. Moral total: ${moral}.`;
}

/**
 * Ignição / Brasa Contida — Reação editorial proprietária do ISKRA:
 * - Anel SVG circular fino com progresso suave de `0` a `10` + núcleo de brasa central;
 * - Toque rápido (< 220ms): `+1` imediato com debounce curto (~260ms) agrupado;
 * - Segurar (>= 220ms): carga contínua `+1` a cada 175ms até `10`, com envio em lote ao soltar/atingir o teto;
 * - Badge flutuante acima do polegar (`-top-11`) durante a carga;
 * - Sem falso sucesso: rollback completo para o último estado confirmado pelo servidor em caso de erro.
 */
export function IskraSparkControl({
  artworkId,
  artworkSlug,
  initialVisitorCount = 0,
  initialSparksCount = 0,
  initialMoral,
  initialUniqueVisitors = 0,
  maxPerVisitor = MAX_SPARKS_PER_VISITOR,
  onStateChange,
}: IskraSparkControlProps) {
  const clampedInitialVisitor = Math.max(
    0,
    Math.min(maxPerVisitor, Math.trunc(initialVisitorCount))
  );
  const resolvedInitialMoral = Math.max(
    0,
    Math.trunc(initialMoral ?? initialSparksCount)
  );

  const [visitorCount, setVisitorCount] = React.useState(clampedInitialVisitor);
  const [moral, setMoral] = React.useState(resolvedInitialMoral);
  const [uniqueVisitors, setUniqueVisitors] = React.useState(
    Math.max(0, Math.trunc(initialUniqueVisitors))
  );
  const [isPressing, setIsPressing] = React.useState(false);
  const [isHolding, setIsHolding] = React.useState(false);
  const [showFloatingBadge, setShowFloatingBadge] = React.useState(false);
  const [syncing, setSyncing] = React.useState(false);
  const [errorText, setErrorText] = React.useState<string | null>(null);

  const visitorCountRef = React.useRef(clampedInitialVisitor);
  const confirmedVisitorRef = React.useRef(clampedInitialVisitor);
  const confirmedMoralRef = React.useRef(resolvedInitialMoral);

  const isPressingRef = React.useRef(false);
  const enteredHoldRef = React.useRef(false);
  const holdStartTimerRef = React.useRef<number | null>(null);
  const holdIntervalRef = React.useRef<number | null>(null);
  const debounceTimerRef = React.useRef<number | null>(null);
  const badgeTimerRef = React.useRef<number | null>(null);

  const inFlightRef = React.useRef(false);
  const queuedTargetRef = React.useRef<number | null>(null);
  const endpointKey = artworkId?.trim() || artworkSlug;

  const clearHoldTimers = React.useCallback(() => {
    if (holdStartTimerRef.current !== null) {
      window.clearTimeout(holdStartTimerRef.current);
      holdStartTimerRef.current = null;
    }
    if (holdIntervalRef.current !== null) {
      window.clearInterval(holdIntervalRef.current);
      holdIntervalRef.current = null;
    }
  }, []);

  const clearDebounceTimer = React.useCallback(() => {
    if (debounceTimerRef.current !== null) {
      window.clearTimeout(debounceTimerRef.current);
      debounceTimerRef.current = null;
    }
  }, []);

  const clearBadgeTimer = React.useCallback(() => {
    if (badgeTimerRef.current !== null) {
      window.clearTimeout(badgeTimerRef.current);
      badgeTimerRef.current = null;
    }
  }, []);

  const hideBadgeSoon = React.useCallback(
    (delayMs = 520) => {
      clearBadgeTimer();
      badgeTimerRef.current = window.setTimeout(() => {
        setShowFloatingBadge(false);
        badgeTimerRef.current = null;
      }, delayMs);
    },
    [clearBadgeTimer]
  );

  React.useEffect(() => {
    return () => {
      clearHoldTimers();
      clearDebounceTimer();
      clearBadgeTimer();
    };
  }, [clearHoldTimers, clearDebounceTimer, clearBadgeTimer]);

  const flushTargetCount = async (initialTarget: number) => {
    const firstClamped = Math.min(
      maxPerVisitor,
      Math.max(0, Math.trunc(initialTarget))
    );

    if (firstClamped <= confirmedVisitorRef.current) {
      return;
    }

    if (inFlightRef.current) {
      queuedTargetRef.current = Math.max(
        queuedTargetRef.current ?? 0,
        firstClamped
      );
      return;
    }

    inFlightRef.current = true;
    setSyncing(true);

    let targetToSend: number | null = firstClamped;
    try {
      while (
        targetToSend !== null &&
        targetToSend > confirmedVisitorRef.current
      ) {
        const res = await fetch(
          `/api/obras/${encodeURIComponent(endpointKey)}/spark`,
          {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            cache: "no-store",
            body: JSON.stringify({ targetCount: targetToSend }),
          }
        );

        const data = (await res.json().catch(() => null)) as
          | (ArtworkIgnitionStateDTO & { message?: string })
          | { ok?: false; message?: string }
          | null;

        if (!res.ok || !data || data.ok !== true) {
          // Rollback completo para os últimos valores confirmados pelo servidor
          queuedTargetRef.current = null;
          visitorCountRef.current = confirmedVisitorRef.current;
          setVisitorCount(confirmedVisitorRef.current);
          setMoral(confirmedMoralRef.current);
          setShowFloatingBadge(false);
          setErrorText(
            data && "message" in data && typeof data.message === "string"
              ? data.message
              : "Não foi possível salvar sua ignição agora."
          );
          break;
        }

        confirmedVisitorRef.current = data.visitorCount;
        confirmedMoralRef.current = data.moral;
        setUniqueVisitors(data.uniqueVisitors);
        setErrorText(null);

        const nextLocalVisitor = Math.max(
          visitorCountRef.current,
          data.visitorCount
        );
        const optimisticExtra = Math.max(
          0,
          nextLocalVisitor - data.visitorCount
        );
        visitorCountRef.current = nextLocalVisitor;
        setVisitorCount(nextLocalVisitor);
        setMoral(data.moral + optimisticExtra);

        onStateChange?.(data);

        const nextQueued = queuedTargetRef.current;
        queuedTargetRef.current = null;
        targetToSend =
          nextQueued !== null && nextQueued > confirmedVisitorRef.current
            ? nextQueued
            : null;
      }
    } catch {
      queuedTargetRef.current = null;
      visitorCountRef.current = confirmedVisitorRef.current;
      setVisitorCount(confirmedVisitorRef.current);
      setMoral(confirmedMoralRef.current);
      setShowFloatingBadge(false);
      setErrorText("Erro de conexão ao registrar sua ignição.");
    } finally {
      inFlightRef.current = false;
      setSyncing(false);
    }
  };

  const scheduleDebouncedFlush = (targetCount: number) => {
    clearDebounceTimer();
    if (targetCount >= maxPerVisitor) {
      void flushTargetCount(targetCount);
      return;
    }
    debounceTimerRef.current = window.setTimeout(() => {
      debounceTimerRef.current = null;
      void flushTargetCount(visitorCountRef.current);
    }, TAP_DEBOUNCE_MS);
  };

  const incrementLocalOnce = React.useCallback((): number => {
    const current = visitorCountRef.current;
    if (current >= maxPerVisitor) return current;

    const next = current + 1;
    visitorCountRef.current = next;
    setVisitorCount(next);
    setMoral(
      confirmedMoralRef.current + Math.max(0, next - confirmedVisitorRef.current)
    );
    setErrorText(null);
    setShowFloatingBadge(true);
    clearBadgeTimer();

    safeVibrate(next >= maxPerVisitor ? 18 : 8);
    return next;
  }, [clearBadgeTimer, maxPerVisitor]);

  const handlePointerDown = (e: React.PointerEvent<HTMLButtonElement>) => {
    if (e.pointerType === "mouse" && e.button !== 0) return;
    if (visitorCountRef.current >= maxPerVisitor) return;

    clearHoldTimers();
    clearDebounceTimer();
    isPressingRef.current = true;
    enteredHoldRef.current = false;
    setIsPressing(true);
    setIsHolding(false);
    setErrorText(null);

    holdStartTimerRef.current = window.setTimeout(() => {
      holdStartTimerRef.current = null;
      if (!isPressingRef.current) return;

      enteredHoldRef.current = true;
      setIsHolding(true);

      const firstNext = incrementLocalOnce();
      if (firstNext >= maxPerVisitor) {
        clearHoldTimers();
        isPressingRef.current = false;
        setIsPressing(false);
        setIsHolding(false);
        hideBadgeSoon(680);
        void flushTargetCount(firstNext);
        return;
      }

      holdIntervalRef.current = window.setInterval(() => {
        if (!isPressingRef.current) {
          clearHoldTimers();
          return;
        }
        const stepped = incrementLocalOnce();
        if (stepped >= maxPerVisitor) {
          clearHoldTimers();
          isPressingRef.current = false;
          setIsPressing(false);
          setIsHolding(false);
          hideBadgeSoon(680);
          void flushTargetCount(stepped);
        }
      }, HOLD_STEP_INTERVAL_MS);
    }, HOLD_DELAY_MS);
  };

  const finishPress = (cancelled: boolean) => {
    if (!isPressingRef.current) return;

    const wasHold = enteredHoldRef.current;
    isPressingRef.current = false;
    enteredHoldRef.current = false;
    clearHoldTimers();
    setIsPressing(false);
    setIsHolding(false);

    if (wasHold) {
      hideBadgeSoon(520);
      if (visitorCountRef.current > confirmedVisitorRef.current) {
        void flushTargetCount(visitorCountRef.current);
      }
      return;
    }

    if (!cancelled) {
      const next = incrementLocalOnce();
      hideBadgeSoon(620);
      scheduleDebouncedFlush(next);
    }
  };

  const handleKeyDown = (e: React.KeyboardEvent<HTMLButtonElement>) => {
    if (e.key !== "Enter" && e.key !== " ") return;
    e.preventDefault();
    if (visitorCountRef.current >= maxPerVisitor) return;

    const next = incrementLocalOnce();
    hideBadgeSoon(620);
    scheduleDebouncedFlush(next);
  };

  const isMaxed = visitorCount >= maxPerVisitor;
  const isActive = visitorCount > 0 || isPressing;
  const progressRatio = Math.min(1, Math.max(0, visitorCount / maxPerVisitor));
  const strokeDashoffset = RING_CIRCUMFERENCE * (1 - progressRatio);

  const emberGlow = isActive
    ? `0 0 ${Math.round(6 + progressRatio * 10)}px rgba(255, 77, 46, ${(
        0.38 +
        progressRatio * 0.42
      ).toFixed(2)})`
    : "none";

  return (
    <section
      aria-label="Ignição da obra"
      className="border border-white/10 bg-[#141414]/80 p-4 space-y-2.5"
    >
      <div className="flex flex-wrap items-center justify-between gap-4">
        <div className="relative flex items-center gap-3.5">
          {/* Micro-badge flutuante acima do polegar durante o toque/carregamento */}
          {showFloatingBadge && visitorCount > 0 ? (
            <div
              role="status"
              aria-live="polite"
              data-testid="ignition-floating-badge"
              className={cn(
                "pointer-events-none absolute -top-11 left-3 z-20 whitespace-nowrap rounded-sm border px-2 py-0.5 font-mono text-[11px] font-medium tracking-[0.12em] tabular-nums shadow-lg transition-all",
                isMaxed
                  ? "border-[#ff4d2e]/70 bg-[#141414] text-[#ff4d2e]"
                  : "border-white/20 bg-[#0c0c0c] text-[#f4f1ea]"
              )}
            >
              {isMaxed ? `+${maxPerVisitor} MAX` : `+${visitorCount}`}
            </div>
          ) : null}

          <button
            type="button"
            disabled={isMaxed}
            aria-label={buildIgnitionAriaLabel(
              visitorCount,
              maxPerVisitor,
              moral
            )}
            aria-pressed={visitorCount > 0}
            aria-busy={syncing}
            data-visitor-count={visitorCount}
            data-max-per-visitor={maxPerVisitor}
            data-igniting={isHolding ? "true" : "false"}
            onPointerDown={handlePointerDown}
            onPointerUp={() => finishPress(false)}
            onPointerCancel={() => finishPress(true)}
            onPointerLeave={() => {
              if (isPressingRef.current) finishPress(true);
            }}
            onKeyDown={handleKeyDown}
            onContextMenu={(e) => e.preventDefault()}
            className={cn(
              "group relative inline-flex items-center gap-3 rounded-full border bg-[#141414] py-1.5 pr-4 pl-1.5 select-none [touch-action:manipulation] [-webkit-touch-callout:none] transition-all duration-150 focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-[#ff4d2e]",
              isActive
                ? "border-[#ff4d2e]/50"
                : "border-white/15 hover:border-white/35",
              isPressing && !isMaxed ? "scale-[0.96]" : "scale-100",
              isMaxed ? "cursor-default" : "cursor-pointer"
            )}
          >
            {/* Anel SVG fino de progresso + Núcleo de brasa central */}
            <span className="relative inline-flex h-9 w-9 shrink-0 items-center justify-center">
              <svg
                viewBox="0 0 36 36"
                width={36}
                height={36}
                aria-hidden="true"
                className="h-9 w-9 -rotate-90"
              >
                <circle
                  cx="18"
                  cy="18"
                  r={RING_RADIUS}
                  fill="none"
                  stroke="rgba(244, 241, 234, 0.14)"
                  strokeWidth="1.75"
                />
                <circle
                  cx="18"
                  cy="18"
                  r={RING_RADIUS}
                  fill="none"
                  stroke="#ff4d2e"
                  strokeWidth="2"
                  strokeLinecap="round"
                  strokeDasharray={RING_CIRCUMFERENCE.toFixed(2)}
                  strokeDashoffset={strokeDashoffset.toFixed(2)}
                  className="transition-[stroke-dashoffset] duration-150 ease-out"
                />
              </svg>

              <span
                aria-hidden="true"
                className={cn(
                  "absolute h-[7px] w-[7px] rounded-full transition-all duration-150",
                  isActive ? "bg-[#ff4d2e]" : "bg-[#f4f1ea]/45",
                  isHolding ? "scale-125" : "scale-100"
                )}
                style={{ boxShadow: emberGlow }}
              />
            </span>

            {/* Contador editorial em mono tabular */}
            <span className="flex flex-col items-start text-left leading-tight">
              <span className="font-mono text-sm font-medium text-[#f4f1ea] tabular-nums">
                <span data-testid="ignition-moral-value">{moral}</span>{" "}
                <span className="text-[11px] font-normal tracking-[0.14em] text-[#f4f1ea]/55 uppercase">
                  moral
                </span>
              </span>
              <span className="font-mono text-[10px] tracking-[0.14em] text-[#f4f1ea]/50 uppercase tabular-nums">
                {isMaxed
                  ? `${maxPerVisitor}/${maxPerVisitor} · Máx`
                  : visitorCount > 0
                    ? `+${visitorCount}/${maxPerVisitor}`
                    : "Toque ou segure"}
              </span>
            </span>
          </button>

          {uniqueVisitors > 0 ? (
            <p className="font-mono text-[11px] text-[#f4f1ea]/45 tabular-nums">
              {uniqueVisitors}{" "}
              {uniqueVisitors === 1 ? "visitante" : "visitantes"}
            </p>
          ) : null}
        </div>
      </div>

      {errorText ? (
        <p role="alert" className="font-mono text-[11px] text-[#ff4d2e]">
          {errorText}
        </p>
      ) : null}
    </section>
  );
}
