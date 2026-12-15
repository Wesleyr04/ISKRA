"use client";

import * as React from "react";
import {
  AlignLeft,
  AudioLines,
  Camera,
  Film,
  Layers,
  LayoutGrid,
} from "lucide-react";
import type { MediaHighlightKey } from "@/data/dark-feed";
import { cn } from "@/lib/utils";

interface HighlightItem {
  readonly key: MediaHighlightKey;
  readonly label: string;
  readonly icon: React.ComponentType<{ className?: string }>;
}

const HIGHLIGHTS: readonly HighlightItem[] = [
  { key: "all", label: "Tudo", icon: LayoutGrid },
  { key: "audio", label: "Áudio", icon: AudioLines },
  { key: "video", label: "Vídeo", icon: Film },
  { key: "photo", label: "Foto", icon: Camera },
  { key: "text", label: "Texto", icon: AlignLeft },
  { key: "works", label: "Obras", icon: Layers },
];

export interface MediaHighlightsBarProps {
  active: MediaHighlightKey;
  onSelect: (next: MediaHighlightKey) => void;
  counts: Readonly<Record<MediaHighlightKey, number>>;
}

/**
 * Navegação por Destaques estilo Instagram:
 * ícones circulares com anel fino e rótulo curto embaixo.
 * Clicar novamente no destaque ativo limpa o filtro e retorna a "Tudo".
 */
export function MediaHighlightsBar({
  active,
  onSelect,
  counts,
}: MediaHighlightsBarProps) {
  const handleToggle = (key: MediaHighlightKey) => {
    if (key === active && key !== "all") {
      onSelect("all");
      return;
    }
    onSelect(key);
  };

  return (
    <div
      role="tablist"
      aria-label="Filtrar feed por formato de mídia"
      className="no-scrollbar flex items-center gap-5 overflow-x-auto py-2 sm:justify-start sm:gap-7"
    >
      {HIGHLIGHTS.map((item) => {
        const Icon = item.icon;
        const isActive = active === item.key;

        return (
          <button
            key={item.key}
            type="button"
            role="tab"
            aria-selected={isActive}
            aria-label={`${item.label} (${counts[item.key]})`}
            onClick={() => handleToggle(item.key)}
            className="group flex shrink-0 flex-col items-center gap-2.5 focus-visible:outline-none cursor-pointer"
          >
            <span
              className={cn(
                "relative flex h-16 w-16 items-center justify-center rounded-full transition-all duration-200 sm:h-[72px] sm:w-[72px]",
                isActive
                  ? "ring-2 ring-white bg-gradient-to-b from-white/20 to-[#16161A] text-white -translate-y-0.5 shadow-[0_0_24px_rgba(255,255,255,0.2)]"
                  : "ring-1 ring-white/20 bg-[#111113] text-[#F5F5F7]/75 group-hover:ring-white/45 group-hover:text-white group-focus-visible:ring-2 group-focus-visible:ring-white"
              )}
            >
              <Icon className="size-5 stroke-[1.6] sm:size-6" aria-hidden="true" />
            </span>

            <span
              className={cn(
                "font-mono text-[11px] tracking-[0.08em] transition-colors",
                isActive
                  ? "text-white font-medium"
                  : "text-[#8E8E93] group-hover:text-[#F5F5F7]"
              )}
            >
              {item.label}
            </span>
          </button>
        );
      })}
    </div>
  );
}
