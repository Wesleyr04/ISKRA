"use client";

import * as React from "react";
import { Pin } from "lucide-react";
import type {
  ArtworkPinPlacement,
  PublicArtworkPinItem,
} from "@/domain/types/moral";

export interface ArtworkPinOverlayProps {
  /** Lista de alfinetes ativos recebida do servidor (sempre vazia quando não autorizado). */
  readonly pins: readonly PublicArtworkPinItem[];
  /** Prévia temporária enquanto o participante posiciona seu próprio alfinete. */
  readonly draftPlacement?: ArtworkPinPlacement | null;
  readonly draftVulgo?: string;
  /** Quando true, clicar sobre a obra reposiciona o alfinete em rascunho. */
  readonly pickingPosition?: boolean;
  readonly onPickPosition?: (coords: { x: number; y: number }) => void;
}

function PinVisualBadge({
  vulgo,
  accentColor,
  placement,
  isMine,
  isDraft,
}: {
  readonly vulgo: string;
  readonly accentColor: string;
  readonly placement: ArtworkPinPlacement;
  readonly isMine?: boolean;
  readonly isDraft?: boolean;
}) {
  const styleTransform = `translate(-50%, -50%) rotate(${placement.rotation}deg) scale(${placement.scale})`;

  const baseStyle: React.CSSProperties = {
    left: `${placement.x * 100}%`,
    top: `${placement.y * 100}%`,
    transform: styleTransform,
  };

  if (placement.style === "cover") {
    return (
      <div
        style={{
          ...baseStyle,
          borderColor: accentColor,
        }}
        className={`absolute flex min-w-[140px] max-w-[220px] flex-col items-center justify-center gap-1 rounded-lg border-2 bg-[#0c0c0c]/92 px-4 py-5 text-center shadow-2xl backdrop-blur-sm ${
          isDraft ? "border-dashed opacity-90" : ""
        }`}
      >
        <Pin className="size-4" style={{ color: accentColor }} aria-hidden="true" />
        <span className="font-mono text-[11px] font-semibold tracking-[0.14em] text-[#F5F5F7] uppercase">
          {vulgo}
        </span>
        {placement.note ? (
          <span className="text-[11px] leading-snug text-[#F5F5F7]/85">
            {placement.note}
          </span>
        ) : null}
      </div>
    );
  }

  if (placement.style === "tape") {
    return (
      <div
        style={{
          ...baseStyle,
          backgroundColor: `${accentColor}E6`,
        }}
        className={`absolute flex items-center gap-1.5 px-3.5 py-1.5 text-[#09090B] shadow-lg ${
          isDraft ? "ring-2 ring-white ring-dashed" : ""
        }`}
      >
        <Pin className="size-3 shrink-0" aria-hidden="true" />
        <span className="font-mono text-[10px] font-bold tracking-[0.14em] uppercase whitespace-nowrap">
          {vulgo}
        </span>
        {placement.note ? (
          <span className="font-mono text-[10px] opacity-90 whitespace-nowrap">
            · {placement.note}
          </span>
        ) : null}
      </div>
    );
  }

  if (placement.style === "tag") {
    return (
      <div
        style={{
          ...baseStyle,
          borderColor: accentColor,
        }}
        className={`absolute flex flex-col gap-0.5 rounded border bg-black/90 px-3 py-1.5 shadow-xl ${
          isDraft ? "border-dashed" : ""
        }`}
      >
        <span
          className="font-mono text-[10px] font-semibold tracking-[0.14em] uppercase"
          style={{ color: accentColor }}
        >
          {vulgo}
          {isMine ? " · seu" : ""}
        </span>
        {placement.note ? (
          <span className="max-w-[160px] truncate text-[11px] text-[#F5F5F7]">
            {placement.note}
          </span>
        ) : null}
      </div>
    );
  }

  // Padrão: "stamp" (selo circular/pílula editorial)
  return (
    <div
      style={{
        ...baseStyle,
        borderColor: accentColor,
      }}
      className={`absolute inline-flex items-center gap-1.5 rounded-full border-2 bg-[#0c0c0c]/90 px-3 py-1.5 shadow-xl backdrop-blur-sm ${
        isDraft ? "border-dashed" : ""
      }`}
    >
      <Pin className="size-3 shrink-0" style={{ color: accentColor }} aria-hidden="true" />
      <span className="font-mono text-[10px] font-medium tracking-[0.12em] text-[#F5F5F7] uppercase whitespace-nowrap">
        {vulgo}
      </span>
      {placement.note ? (
        <span className="max-w-[120px] truncate text-[10px] text-[#F5F5F7]/75">
          · {placement.note}
        </span>
      ) : null}
    </div>
  );
}

/**
 * Camada visual independente de alfinetes sobre a imagem original (Seção 6.6):
 * jamais altera, filtra ou reencoda o arquivo original da obra.
 */
export function ArtworkPinOverlay({
  pins,
  draftPlacement = null,
  draftVulgo = "Seu alfinete",
  pickingPosition = false,
  onPickPosition,
}: ArtworkPinOverlayProps) {
  const handleContainerClick = (e: React.MouseEvent<HTMLDivElement>) => {
    if (!pickingPosition || !onPickPosition) return;
    const rect = e.currentTarget.getBoundingClientRect();
    if (rect.width <= 0 || rect.height <= 0) return;
    const rawX = (e.clientX - rect.left) / rect.width;
    const rawY = (e.clientY - rect.top) / rect.height;
    const x = Math.min(0.98, Math.max(0.02, Math.round(rawX * 10000) / 10000));
    const y = Math.min(0.98, Math.max(0.02, Math.round(rawY * 10000) / 10000));
    onPickPosition({ x, y });
  };

  const hasVisibleItems = pins.length > 0 || Boolean(draftPlacement);
  if (!hasVisibleItems && !pickingPosition) {
    return null;
  }

  return (
    <div
      aria-label="Camada de alfinetes ativos"
      onClick={handleContainerClick}
      className={`absolute inset-0 overflow-hidden ${
        pickingPosition ? "cursor-crosshair" : "pointer-events-none"
      }`}
    >
      {pins.map((pin) => (
        <PinVisualBadge
          key={pin.id}
          vulgo={pin.participant_vulgo}
          accentColor={pin.participant_accent_color}
          placement={pin.placement}
          isMine={pin.is_mine}
        />
      ))}

      {draftPlacement ? (
        <PinVisualBadge
          vulgo={draftVulgo}
          accentColor="#ff4d2e"
          placement={draftPlacement}
          isDraft
        />
      ) : null}
    </div>
  );
}
