"use client";

import * as React from "react";
import { Pause, Play } from "lucide-react";
import type { AudioFeedItem } from "@/data/dark-feed";
import { cn } from "@/lib/utils";

export interface AudioFeedCardProps {
  item: AudioFeedItem;
  isActive: boolean;
  onActivate: (id: string) => void;
  onDeactivate: (id: string) => void;
}

function formatSeconds(sec: number): string {
  const safe = Math.max(0, Math.floor(sec));
  const m = Math.floor(safe / 60);
  const s = safe % 60;
  return `${String(m).padStart(2, "0")}:${String(s).padStart(2, "0")}`;
}

/**
 * Player de áudio minimalista dark em #111113.
 * Controlado por `isActive` para garantir que apenas um áudio toque por vez no feed.
 */
export function AudioFeedCard({
  item,
  isActive,
  onActivate,
  onDeactivate,
}: AudioFeedCardProps) {
  const audioRef = React.useRef<HTMLAudioElement | null>(null);
  const [currentTime, setCurrentTime] = React.useState(0);
  const [duration, setDuration] = React.useState(item.durationSeconds);

  React.useEffect(() => {
    const audio = audioRef.current;
    if (!audio) return;

    if (isActive) {
      const playPromise = audio.play();
      if (playPromise && typeof playPromise.catch === "function") {
        playPromise.catch(() => {
          onDeactivate(item.id);
        });
      }
    } else {
      audio.pause();
    }
  }, [isActive, item.id, onDeactivate]);

  const progress = duration > 0 ? Math.min(1, currentTime / duration) : 0;

  const togglePlay = () => {
    if (isActive) {
      onDeactivate(item.id);
    } else {
      onActivate(item.id);
    }
  };

  const handleSeek = (ratio: number) => {
    const audio = audioRef.current;
    if (!audio || !duration) return;
    const nextTime = Math.max(0, Math.min(duration, ratio * duration));
    audio.currentTime = nextTime;
    setCurrentTime(nextTime);
  };

  return (
    <article
      data-feed-type="audio"
      className={cn(
        "rounded-2xl border bg-[#111113] p-5 transition-colors sm:p-6",
        isActive ? "border-white/30" : "border-white/[0.08]"
      )}
    >
      <audio
        ref={audioRef}
        src={item.src}
        preload="metadata"
        onLoadedMetadata={(e) => {
          const d = e.currentTarget.duration;
          if (Number.isFinite(d) && d > 0) setDuration(d);
        }}
        onTimeUpdate={(e) => setCurrentTime(e.currentTarget.currentTime)}
        onEnded={() => {
          setCurrentTime(0);
          onDeactivate(item.id);
        }}
      />

      <div className="flex items-center gap-4 sm:gap-5">
        <button
          type="button"
          onClick={togglePlay}
          aria-label={isActive ? `Pausar ${item.title}` : `Reproduzir ${item.title}`}
          aria-pressed={isActive}
          className={cn(
            "flex size-12 shrink-0 items-center justify-center rounded-full border transition-all cursor-pointer",
            isActive
              ? "border-white bg-white text-[#09090B] shadow-[0_0_20px_rgba(255,255,255,0.22)]"
              : "border-white/20 bg-[#18181C] text-[#F5F5F7] hover:border-white hover:text-white"
          )}
        >
          {isActive ? (
            <Pause className="size-4 fill-current" aria-hidden="true" />
          ) : (
            <Play className="size-4 translate-x-[1px] fill-current" aria-hidden="true" />
          )}
        </button>

        <div className="min-w-0 flex-1 space-y-2.5">
          <div className="flex flex-wrap items-baseline justify-between gap-2">
            <div className="min-w-0">
              <h3 className="truncate font-sans text-base font-medium text-[#F5F5F7]">
                {item.title}
              </h3>
              <p className="truncate font-sans text-xs text-[#8E8E93]">
                {item.subtitle}
              </p>
            </div>

            <div className="flex items-center gap-3 font-mono text-[11px] tracking-[0.08em] text-[#8E8E93] tabular-nums">
              <span>{item.dateLabel}</span>
              <span className={isActive ? "text-white" : undefined}>
                {isActive
                  ? `${formatSeconds(currentTime)} / ${formatSeconds(duration)}`
                  : item.durationLabel}
              </span>
            </div>
          </div>

          {/* Onda sonora / barra de progresso clicável */}
          <div
            role="slider"
            tabIndex={0}
            aria-label={`Progresso de ${item.title}`}
            aria-valuemin={0}
            aria-valuemax={Math.round(duration)}
            aria-valuenow={Math.round(currentTime)}
            onClick={(event) => {
              const rect = event.currentTarget.getBoundingClientRect();
              const ratio = (event.clientX - rect.left) / rect.width;
              handleSeek(ratio);
            }}
            onKeyDown={(event) => {
              if (event.key === "ArrowRight") handleSeek(progress + 0.1);
              if (event.key === "ArrowLeft") handleSeek(progress - 0.1);
            }}
            className="flex h-7 items-end gap-1 cursor-pointer"
          >
            {item.bars.map((heightPct, idx) => {
              const barRatio = (idx + 1) / item.bars.length;
              const filled = barRatio <= progress;
              return (
                <span
                  key={idx}
                  aria-hidden="true"
                  style={{ height: `${heightPct}%` }}
                  className={cn(
                    "flex-1 rounded-full transition-colors",
                    filled
                      ? "bg-white"
                      : isActive
                        ? "bg-white/25"
                        : "bg-white/15"
                  )}
                />
              );
            })}
          </div>
        </div>
      </div>
    </article>
  );
}
