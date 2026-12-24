"use client";

import * as React from "react";
import Link from "next/link";
import type { PublicArtworkPinItem } from "@/domain/types/moral";

export interface PinPointCoords {
  readonly x: number;
  readonly y: number;
}

export interface ArtworkPinOverlayProps {
  /** Lista de alfinetes ativos recebida do servidor (sempre vazia quando não autorizado). */
  readonly pins: readonly PublicArtworkPinItem[];
  /** Ponto da prévia antes de confirmar (apenas um alfinete físico, sem caixa nem texto). */
  readonly draftCoords?: PinPointCoords | null;
  /** Quando true, tocar/clicar em qualquer ponto da imagem reposiciona o alfinete. */
  readonly pickingPosition?: boolean;
  readonly onPickPosition?: (coords: PinPointCoords) => void;
}

/**
 * Ícone SVG de alfinete/tachinha física (~26px) com ponta fincada no ponto exato (x, y).
 * Zero texto, zero caixa e zero borda tracejada sobre a obra.
 */
function PhysicalPinSvg({
  color,
  isDraft = false,
}: {
  readonly color: string;
  readonly isDraft?: boolean;
}) {
  return (
    <svg
      width="26"
      height="26"
      viewBox="0 0 26 26"
      fill="none"
      aria-hidden="true"
      className={
        isDraft
          ? "drop-shadow-[0_3px_6px_rgba(0,0,0,0.85)]"
          : "drop-shadow-[0_2px_4px_rgba(0,0,0,0.8)]"
      }
    >
      {/* Sombra sutil no ponto onde a ponta perfura a imagem */}
      <ellipse cx="13" cy="24" rx="3.4" ry="1.2" fill="rgba(0,0,0,0.55)" />
      {/* Haste metálica fina */}
      <path
        d="M13 13.5L13 23.6"
        stroke="#D4D4D8"
        strokeWidth="1.7"
        strokeLinecap="round"
      />
      {/* Pescoço / base da cabeça da tachinha */}
      <ellipse cx="13" cy="12.2" rx="4.2" ry="1.9" fill={color} fillOpacity="0.82" />
      {/* Corpo da cabeça do alfinete */}
      <circle cx="13" cy="8.2" r="5.6" fill={color} stroke="#09090B" strokeWidth="1.2" />
      {/* Brilho sutil especular */}
      <circle cx="11.2" cy="6.6" r="1.5" fill="#FFFFFF" fillOpacity="0.45" />
    </svg>
  );
}

/**
 * Camada visual independente de alfinetes sobre a imagem original (Seção 6.6):
 * - Renderiza literalmente apenas alfinetes físicos em SVG (~26px) fincados no ponto (x, y);
 * - Jamais exibe texto, caixa, etiqueta fixa ou borda tracejada sobre a obra;
 * - Ao tocar/clicar (ou hover no desktop) em um alfinete cravado, abre tooltip discreto
 *   exibindo apenas o vulgo de quem alfinetou com link relativo para `/vulgo/[slug]`.
 */
export function ArtworkPinOverlay({
  pins,
  draftCoords = null,
  pickingPosition = false,
  onPickPosition,
}: ArtworkPinOverlayProps) {
  const [openPinId, setOpenPinId] = React.useState<string | null>(null);

  const handleContainerClick = (e: React.MouseEvent<HTMLDivElement>) => {
    if (!pickingPosition || !onPickPosition) {
      setOpenPinId(null);
      return;
    }
    const rect = e.currentTarget.getBoundingClientRect();
    if (rect.width <= 0 || rect.height <= 0) return;
    const rawX = (e.clientX - rect.left) / rect.width;
    const rawY = (e.clientY - rect.top) / rect.height;
    const x = Math.min(0.98, Math.max(0.02, Math.round(rawX * 10000) / 10000));
    const y = Math.min(0.98, Math.max(0.02, Math.round(rawY * 10000) / 10000));
    onPickPosition({ x, y });
  };

  const hasVisibleItems = pins.length > 0 || Boolean(draftCoords);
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
      {pins.map((pin) => {
        const isTooltipOpen = openPinId === pin.id;
        return (
          <div
            key={pin.id}
            style={{
              left: `${pin.placement.x * 100}%`,
              top: `${pin.placement.y * 100}%`,
              transform: "translate(-50%, -92%)",
            }}
            className="group pointer-events-auto absolute"
            onMouseEnter={() => {
              if (!pickingPosition) setOpenPinId(pin.id);
            }}
            onMouseLeave={() => {
              if (!pickingPosition) setOpenPinId(null);
            }}
          >
            <button
              type="button"
              aria-label={`Alfinete de ${pin.participant_vulgo}`}
              aria-expanded={isTooltipOpen}
              onClick={(e) => {
                if (pickingPosition) return;
                e.stopPropagation();
                setOpenPinId((prev) => (prev === pin.id ? null : pin.id));
              }}
              className="block p-0.5 transition-transform hover:scale-110 focus:outline-none cursor-pointer"
            >
              <PhysicalPinSvg color={pin.participant_accent_color} />
            </button>

            {isTooltipOpen && !pickingPosition ? (
              <div
                role="tooltip"
                onClick={(e) => e.stopPropagation()}
                className="absolute bottom-full left-1/2 z-20 mb-1 -translate-x-1/2 whitespace-nowrap rounded-md border border-white/15 bg-[#0c0c0c]/95 px-2.5 py-1 shadow-lg backdrop-blur-sm"
              >
                <Link
                  href={`/vulgo/${pin.participant_vulgo_slug}`}
                  className="font-mono text-[11px] text-[#f4f1ea] hover:text-[#ff4d2e]"
                >
                  {pin.participant_vulgo}
                </Link>
              </div>
            ) : null}
          </div>
        );
      })}

      {draftCoords ? (
        <div
          data-testid="draft-pin-marker"
          style={{
            left: `${draftCoords.x * 100}%`,
            top: `${draftCoords.y * 100}%`,
            transform: "translate(-50%, -92%)",
          }}
          className="pointer-events-none absolute animate-pulse"
        >
          <PhysicalPinSvg color="#ff4d2e" isDraft />
        </div>
      ) : null}
    </div>
  );
}
