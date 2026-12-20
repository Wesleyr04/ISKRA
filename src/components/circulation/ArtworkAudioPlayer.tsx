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
 * Player de áudio oficial da ISKRA v4.4 (Seção 2.5):
 * - Sem autoplay;
 * - preload="none" (não inicia download nem reprodução automática);
 * - Controles explícitos play/pause;
 * - Interrompe automaticamente a reprodução ao sair da página ou trocar de obra (`src`).
 */
export function ArtworkAudioPlayer({ src, title }: ArtworkAudioPlayerProps) {
  const audioRef = React.useRef<HTMLAudioElement>(null);
  const [playing, setPlaying] = React.useState(false);
  const [currentTime, setCurrentTime] = React.useState(0);
  const [duration, setDuration] = React.useState(0);
  const [errorMessage, setErrorMessage] = React.useState<string | null>(null);

  // Interrompe reprodução ao trocar de obra (`src`) ou desmontar o componente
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
      setErrorMessage("Não foi possível iniciar a reprodução deste áudio.");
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
    <div className="rounded-xl border border-white/[0.08] bg-[#111113] p-4">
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

      <div className="flex items-center gap-3">
        <button
          type="button"
          onClick={togglePlay}
          aria-label={playing ? "Pausar áudio da obra" : "Reproduzir áudio da obra"}
          className="flex size-10 shrink-0 items-center justify-center rounded-full bg-white text-[#09090B] transition-transform hover:scale-105 cursor-pointer"
        >
          {playing ? (
            <Pause className="size-4" aria-hidden="true" />
          ) : (
            <Play className="size-4 translate-x-0.5" aria-hidden="true" />
          )}
        </button>

        <div className="min-w-0 flex-1 space-y-1.5">
          <div className="flex items-center justify-between gap-2">
            <span className="inline-flex items-center gap-1.5 truncate text-xs font-medium text-[#F5F5F7]">
              <Volume2 className="size-3.5 shrink-0 text-[#8E8E93]" aria-hidden="true" />
              <span className="truncate">{title || "Áudio da obra"}</span>
            </span>
            <span className="shrink-0 font-mono text-[11px] text-[#8E8E93]">
              {formatSeconds(currentTime)} / {formatSeconds(duration)}
            </span>
          </div>

          <input
            type="range"
            aria-label="Progresso do áudio"
            min={0}
            max={duration > 0 ? duration : 1}
            step={0.1}
            value={Math.min(currentTime, duration > 0 ? duration : 1)}
            onChange={handleSeek}
            className="h-1 w-full accent-white cursor-pointer"
          />
        </div>
      </div>

      {errorMessage ? (
        <p role="alert" className="mt-2 font-mono text-[11px] text-[#E07A5F]">
          {errorMessage}
        </p>
      ) : null}
    </div>
  );
}
