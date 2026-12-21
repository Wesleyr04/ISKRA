"use client";

import * as React from "react";
import {
  EMPTY_ARTWORK_SPARK_SUMMARY,
  type ArtworkSparkStateDTO,
  type ArtworkSparkSummary,
  type SparkLevel,
} from "@/domain/types/sparks";
import { cn } from "@/lib/utils";

export interface IskraSparkControlProps {
  artworkSlug: string;
  initialSummary?: ArtworkSparkSummary;
  canSpark: boolean;
  initialViewerLevel?: SparkLevel;
  onStateChange?: (state: ArtworkSparkStateDTO) => void;
}

const NEXT_LEVEL: Record<SparkLevel, SparkLevel> = {
  0: 1,
  1: 2,
  2: 3,
  3: 0,
};

function computeOptimisticSummary(
  current: ArtworkSparkSummary,
  previousLevel: SparkLevel,
  nextLevel: SparkLevel
): ArtworkSparkSummary {
  const deltaTotal = nextLevel - previousLevel;
  const deltaVisitors =
    (previousLevel === 0 ? 0 : -1) + (nextLevel === 0 ? 0 : 1);

  const byLevel = {
    1: current.by_level[1] - (previousLevel === 1 ? 1 : 0) + (nextLevel === 1 ? 1 : 0),
    2: current.by_level[2] - (previousLevel === 2 ? 1 : 0) + (nextLevel === 2 ? 1 : 0),
    3: current.by_level[3] - (previousLevel === 3 ? 1 : 0) + (nextLevel === 3 ? 1 : 0),
  };

  return {
    total_sparks: Math.max(0, current.total_sparks + deltaTotal),
    unique_visitors: Math.max(0, current.unique_visitors + deltaVisitors),
    recent_sparks: Math.max(0, current.recent_sparks + deltaTotal),
    by_level: {
      1: Math.max(0, byLevel[1]),
      2: Math.max(0, byLevel[2]),
      3: Math.max(0, byLevel[3]),
    },
  };
}

/**
 * Símbolo geométrico proprietário do ISKRA em 4 estados de carga (0, 1, 2, 3).
 * Zero emoji, zero coração, zero estrela, zero texto de julgamento.
 */
export function IskraSparkGlyph({
  level,
  size = 24,
  bursting = false,
  className,
}: {
  level: SparkLevel;
  size?: number;
  bursting?: boolean;
  className?: string;
}) {
  const isLit = level >= 1;
  const bodyFill =
    level === 3
      ? "#F7E280"
      : level === 2
        ? "#E4CE6F"
        : level === 1
          ? "#D0BD65"
          : "none";
  const bodyStroke =
    level === 0 ? "#8E8E93" : level === 3 ? "#FFF8D6" : "#D0BD65";
  const coreFill =
    level === 3
      ? "#FFFFFF"
      : level === 2
        ? "#FFF4C2"
        : level === 1
          ? "#F5E7A1"
          : "none";

  return (
    <span className={cn("relative inline-flex items-center justify-center", className)}>
      <svg
        width={size}
        height={size}
        viewBox="0 0 32 32"
        fill="none"
        xmlns="http://www.w3.org/2000/svg"
        aria-hidden="true"
        data-spark-level={level}
        className="shrink-0 transition-transform duration-200"
      >
        <path
          d="M2 2H22.5L13 11.5H2V2Z"
          fill={bodyFill}
          stroke={bodyStroke}
          strokeWidth={isLit ? 0.9 : 1.5}
          strokeLinejoin="miter"
        />
        <path
          d="M30 30H9.5L19 20.5H30V30Z"
          fill={bodyFill}
          stroke={bodyStroke}
          strokeWidth={isLit ? 0.9 : 1.5}
          strokeLinejoin="miter"
        />
        <circle
          cx="16"
          cy="16"
          r={level === 3 ? 3.8 : 3.3}
          fill={coreFill}
          stroke={isLit ? bodyStroke : "#8E8E93"}
          strokeWidth={isLit ? 0.6 : 1.4}
        />
      </svg>

      {bursting && level === 3 ? (
        <svg
          width={size + 18}
          height={size + 18}
          viewBox="0 0 50 50"
          fill="none"
          aria-hidden="true"
          className="pointer-events-none absolute -inset-[9px] motion-safe:animate-ping"
          style={{ animationIterationCount: 1, animationDuration: "520ms" }}
        >
          <line x1="25" y1="2" x2="25" y2="8" stroke="#F7E280" strokeWidth="1.6" strokeLinecap="round" />
          <line x1="25" y1="42" x2="25" y2="48" stroke="#F7E280" strokeWidth="1.6" strokeLinecap="round" />
          <line x1="2" y1="25" x2="8" y2="25" stroke="#F7E280" strokeWidth="1.6" strokeLinecap="round" />
          <line x1="42" y1="25" x2="48" y2="25" stroke="#F7E280" strokeWidth="1.6" strokeLinecap="round" />
          <circle cx="9" cy="10" r="1.4" fill="#FFF8D6" />
          <circle cx="41" cy="40" r="1.4" fill="#FFF8D6" />
          <circle cx="40" cy="10" r="1.1" fill="#D0BD65" />
          <circle cx="10" cy="40" r="1.1" fill="#D0BD65" />
        </svg>
      ) : null}
    </span>
  );
}

function buildSparkAriaLabel(level: SparkLevel, canSpark: boolean): string {
  if (!canSpark) {
    return "Faísca ISKRA — reação aberta apenas no QR Code da obra";
  }
  if (level === 0) {
    return "Faísca ISKRA apagada (nível 0 de 3) — tocar para acender no nível 1";
  }
  if (level === 3) {
    return "Faísca ISKRA incandescente (nível 3 de 3) — tocar para apagar";
  }
  return `Faísca ISKRA nível ${level} de 3 — tocar para carregar ao nível ${level + 1}`;
}

export function IskraSparkControl({
  artworkSlug,
  initialSummary = EMPTY_ARTWORK_SPARK_SUMMARY,
  canSpark,
  initialViewerLevel = 0,
  onStateChange,
}: IskraSparkControlProps) {
  const [summary, setSummary] = React.useState<ArtworkSparkSummary>(initialSummary);
  const [level, setLevel] = React.useState<SparkLevel>(initialViewerLevel);
  const [hasInteracted, setHasInteracted] = React.useState(
    initialViewerLevel > 0
  );
  const [bursting, setBursting] = React.useState(false);
  const [busy, setBusy] = React.useState(false);
  const [errorText, setErrorText] = React.useState<string | null>(null);

  const levelRef = React.useRef<SparkLevel>(initialViewerLevel);
  const summaryRef = React.useRef<ArtworkSparkSummary>(initialSummary);
  const holdTimerRef = React.useRef<number | null>(null);
  const holdIntervalRef = React.useRef<number | null>(null);
  const consumedByHoldRef = React.useRef(false);

  React.useEffect(() => {
    levelRef.current = level;
  }, [level]);

  React.useEffect(() => {
    summaryRef.current = summary;
  }, [summary]);

  const clearHoldTimers = React.useCallback(() => {
    if (holdTimerRef.current !== null) {
      window.clearTimeout(holdTimerRef.current);
      holdTimerRef.current = null;
    }
    if (holdIntervalRef.current !== null) {
      window.clearInterval(holdIntervalRef.current);
      holdIntervalRef.current = null;
    }
  }, []);

  React.useEffect(() => () => clearHoldTimers(), [clearHoldTimers]);

  const commitLevel = React.useCallback(
    async (nextLevel: SparkLevel) => {
      if (!canSpark) return;

      const prevLevel = levelRef.current;
      const prevSummary = summaryRef.current;

      setHasInteracted(true);
      setErrorText(null);
      setLevel(nextLevel);
      levelRef.current = nextLevel;

      const optimistic = computeOptimisticSummary(
        prevSummary,
        prevLevel,
        nextLevel
      );
      setSummary(optimistic);
      summaryRef.current = optimistic;

      if (nextLevel === 3) {
        setBursting(true);
        window.setTimeout(() => setBursting(false), 620);
        if (
          typeof navigator !== "undefined" &&
          typeof navigator.vibrate === "function"
        ) {
          try {
            navigator.vibrate(25);
          } catch {
            // Silencioso em navegadores sem suporte
          }
        }
      } else {
        setBursting(false);
      }

      setBusy(true);
      try {
        const res = await fetch(
          `/api/obras/${encodeURIComponent(artworkSlug)}/faisca`,
          {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            cache: "no-store",
            body: JSON.stringify({ level: nextLevel }),
          }
        );

        const data = await res.json().catch(() => null);
        if (!res.ok || !data?.summary) {
          // Rollback em caso de rejeição do servidor
          setLevel(prevLevel);
          levelRef.current = prevLevel;
          setSummary(prevSummary);
          summaryRef.current = prevSummary;
          setErrorText(
            data?.message ?? "Não foi possível atualizar a faísca agora."
          );
          return;
        }

        const serverState = data as ArtworkSparkStateDTO;
        setLevel(serverState.viewer_spark_level);
        levelRef.current = serverState.viewer_spark_level;
        setSummary(serverState.summary);
        summaryRef.current = serverState.summary;
        onStateChange?.(serverState);
      } catch {
        setLevel(prevLevel);
        levelRef.current = prevLevel;
        setSummary(prevSummary);
        summaryRef.current = prevSummary;
        setErrorText("Erro de conexão ao registrar a faísca.");
      } finally {
        setBusy(false);
      }
    },
    [artworkSlug, canSpark, onStateChange]
  );

  const handleClick = () => {
    if (!canSpark) return;
    if (consumedByHoldRef.current) {
      consumedByHoldRef.current = false;
      return;
    }
    const next = NEXT_LEVEL[levelRef.current];
    void commitLevel(next);
  };

  const handlePointerDown = () => {
    if (!canSpark) return;
    consumedByHoldRef.current = false;
    clearHoldTimers();

    // Segurar carrega progressivamente 0 -> 1 -> 2 -> 3
    holdTimerRef.current = window.setTimeout(() => {
      consumedByHoldRef.current = true;
      const stepUp = () => {
        const cur = levelRef.current;
        if (cur >= 3) {
          clearHoldTimers();
          return;
        }
        const next = (cur + 1) as SparkLevel;
        void commitLevel(next);
      };
      stepUp();
      holdIntervalRef.current = window.setInterval(stepUp, 420);
    }, 380);
  };

  const handlePointerUpOrLeave = () => {
    clearHoldTimers();
  };

  const sparksLabel =
    summary.total_sparks === 1 ? "faísca" : "faíscas";
  const visitorsLabel =
    summary.unique_visitors === 1 ? "pessoa" : "pessoas";

  const buttonVisualClasses =
    level === 3
      ? "border-[#F7E280]/70 bg-[#231F10] shadow-[0_0_26px_rgba(247,226,128,0.52)]"
      : level === 2
        ? "border-[#D0BD65]/55 bg-[#1B1910] shadow-[0_0_16px_rgba(208,189,101,0.32)]"
        : level === 1
          ? "border-[#D0BD65]/40 bg-[#161510]"
          : "border-white/15 bg-[#09090B] hover:border-white/35";

  return (
    <section
      aria-label="Faísca ISKRA"
      className="rounded-xl border border-white/[0.08] bg-[#111113] p-4 space-y-2.5"
    >
      <div className="flex flex-wrap items-center justify-between gap-4">
        <div className="flex items-center gap-3">
          <button
            type="button"
            disabled={!canSpark}
            aria-label={buildSparkAriaLabel(level, canSpark)}
            aria-pressed={level > 0}
            aria-busy={busy}
            data-spark-level={level}
            onClick={handleClick}
            onPointerDown={handlePointerDown}
            onPointerUp={handlePointerUpOrLeave}
            onPointerCancel={handlePointerUpOrLeave}
            onPointerLeave={handlePointerUpOrLeave}
            className={cn(
              "inline-flex items-center gap-2.5 rounded-full border px-3.5 py-2.5 transition-all select-none focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white",
              buttonVisualClasses,
              canSpark
                ? "cursor-pointer active:scale-[0.97]"
                : "cursor-default opacity-80"
            )}
          >
            <IskraSparkGlyph level={level} size={22} bursting={bursting} />

            {canSpark && !hasInteracted && level === 0 ? (
              <span className="font-mono text-[11px] tracking-[0.14em] text-[#8E8E93] uppercase">
                Acender
              </span>
            ) : (
              <span
                aria-hidden="true"
                className="inline-flex items-center gap-1"
              >
                {[1, 2, 3].map((dot) => (
                  <span
                    key={dot}
                    className={cn(
                      "size-1.5 rounded-full transition-all",
                      level >= dot
                        ? level === 3
                          ? "bg-[#FFF4C2] shadow-[0_0_6px_rgba(247,226,128,0.9)]"
                          : "bg-[#D0BD65]"
                        : "bg-white/15"
                    )}
                  />
                ))}
              </span>
            )}
          </button>

          <div className="space-y-0.5">
            <p className="font-mono text-sm text-[#F5F5F7]">
              <strong className="font-semibold">{summary.total_sparks}</strong>{" "}
              {sparksLabel} ·{" "}
              <strong className="font-semibold">
                {summary.unique_visitors}
              </strong>{" "}
              {visitorsLabel}
            </p>
            {!canSpark ? (
              <p className="font-mono text-[11px] text-[#8E8E93]">
                Reação aberta apenas no QR Code da obra.
              </p>
            ) : null}
          </div>
        </div>
      </div>

      {errorText ? (
        <p role="alert" className="font-mono text-[11px] text-[#FB7185]">
          {errorText}
        </p>
      ) : null}
    </section>
  );
}
