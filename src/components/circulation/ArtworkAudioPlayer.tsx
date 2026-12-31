"use client";

import * as React from "react";
import { Pause, Play, Volume2 } from "lucide-react";

export interface ArtworkAudioPlayerProps {
  src: string;
  title?: string | null;
}

function formatSeconds(sec: number): string {
  if (!Number.isFinite(sec) || sec < 0) return "0:00";
  const m = Math.floor(sec / 60);
  const s = Math.floor(sec % 60);
  return `${m}:${s < 10 ? "0" : ""}${s}`;
}

/**
 * Player de áudio compacto de uma linha logo abaixo da obra:
 * - Sem autoplay (`autoPlay={false}`);
 * - `preload="none"`;
 * - Controles explícitos play/pause;
 * - Interrompe automaticamente a reprodução ao sair da página ou trocar de obra (`src`).
 */
export function ArtworkAudioPlayer({ src, title }: ArtworkAudioPlayerProps) {
  const audioRef = React.useRef<HTMLAudioElement>(null);
  const [playing, setPlaying] = React.useState(false);
  const [currentTime, setCurrentTime] = React.useState(0);
  const [duration, setDuration] = React.useState(0);
  const [errorMessage, setErrorMessage] = React.useState<string | null>(null);

  React.useEffect(() => {
    const audioEl = audioRef.current;
    return () => {
      if (audioEl) {
        audioEl.pause();
        audioEl.currentTime = 0;
      }
    };
  }, [src]);

  const togglePlay = async () => {
    const audioEl = audioRef.current;
    if (!audioEl) return;

    if (playing) {
      audioEl.pause();
      setPlaying(false);
      return;
    }

    setErrorMessage(null);
    try {
      await audioEl.play();
      setPlaying(true);
    } catch {
      setPlaying(false);
      setErrorMessage("Não foi possível tocar este áudio agora.");
    }
  };

  const handleSeek = (event: React.ChangeEvent<HTMLInputElement>) => {
    const audioEl = audioRef.current;
    const nextTime = Number(event.target.value);
    if (audioEl && Number.isFinite(nextTime)) {
      audioEl.currentTime = nextTime;
      setCurrentTime(nextTime);
    }
  };

  return (
    <div
      data-testid="artwork-audio-player"
      className="border border-white/10 bg-[#111113] px-3 py-2"
    >
      <audio
        ref={audioRef}
        src={src}
        preload="none"
        autoPlay={false}
        onTimeUpdate={(e) => setCurrentTime(e.currentTarget.currentTime)}
        onLoadedMetadata={(e) => setDuration(e.currentTarget.duration)}
        onEnded={() => setPlaying(false)}
        onPause={() => setPlaying(false)}
        onPlay={() => setPlaying(true)}
      />

      <div className="flex items-center gap-2.5">
        <button
          type="button"
          onClick={togglePlay}
          aria-label={
            playing ? "Pausar áudio da obra" : "Reproduzir áudio da obra"
          }
          className="flex size-8 shrink-0 items-center justify-center rounded-full bg-white text-[#09090B] transition-transform hover:scale-105 cursor-pointer"
        >
          {playing ? (
            <Pause className="size-3.5" aria-hidden="true" />
          ) : (
            <Play className="size-3.5 translate-x-0.5" aria-hidden="true" />
          )}
        </button>

        <span className="inline-flex min-w-0 max-w-[38%] shrink-0 items-center gap-1.5 text-xs font-medium text-[#F5F5F7]">
          <Volume2
            className="size-3.5 shrink-0 text-[#6FA3B8]"
            aria-hidden="true"
          />
          <span className="truncate">{title || "Áudio da obra"}</span>
        </span>

        <input
          type="range"
          aria-label="Progresso do áudio"
          min={0}
          max={duration > 0 ? duration : 1}
          step={0.1}
          value={Math.min(currentTime, duration > 0 ? duration : 1)}
          onChange={handleSeek}
          className="h-1 min-w-[60px] flex-1 accent-white cursor-pointer"
        />

        <span className="shrink-0 font-mono text-[10px] text-[#8E8E93] tabular-nums">
          {formatSeconds(currentTime)}/{formatSeconds(duration)}
        </span>
      </div>

      {errorMessage ? (
        <p role="alert" className="mt-1.5 font-mono text-[11px] text-[#E07A5F]">
          {errorMessage}
        </p>
      ) : null}
    </div>
  );
}
