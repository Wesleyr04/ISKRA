"use client";

import * as React from "react";
import Link from "next/link";
import type { PublicArtworkPinItem } from "@/domain/types/moral";

export interface PinPointCoords {
  readonly x: number;
  readonly y: number;
}

export interface ArtworkPinOverlayProps {
  /** Lista de alfinetes ativos recebida do servidor. */
  readonly pins: readonly PublicArtworkPinItem[];
  /** Ponto da prévia antes de confirmar. */
  readonly draftCoords?: PinPointCoords | null;
  /** Cor usada no rascunho de posicionamento. */
  readonly draftColor?: string;
  /** Quando true, tocar/clicar em qualquer ponto da imagem reposiciona o alfinete. */
  readonly pickingPosition?: boolean;
  readonly onPickPosition?: (coords: PinPointCoords) => void;
}

const DEFAULT_PIN_ACCENT = "#ff4d2e";

/**
 * SVG vetorial minimalista próprio do ISKRA:
 * mira editorial fina + ponto central com halo pulsante na cor do vulgo e
 * anel escuro de alto contraste (`#0b0b0b`) para leitura nítida sobre qualquer foto.
 *
 * A ponta exata da marca termina em `(20, 40)` no `viewBox="0 0 40 40"`,
 * ancorada com `transform: translate(-50%, -100%)`.
 */
function EditorialReticlePinSvg({
  accentColor = DEFAULT_PIN_ACCENT,
  isOwn = false,
  isDraft = false,
}: {
  readonly accentColor?: string;
  readonly isOwn?: boolean;
  readonly isDraft?: boolean;
}) {
  const safeColor = accentColor || DEFAULT_PIN_ACCENT;

  return (
    <span
      className="relative block"
      style={{
        width: "clamp(36px, 7.5cqw, 48px)",
        height: "clamp(36px, 7.5cqw, 48px)",
      }}
    >
      {/* Halo discreto pulsante na cor do vulgo */}
      <span
        aria-hidden="true"
        className="pointer-events-none absolute left-1/2 top-[38%] -translate-x-1/2 -translate-y-1/2 rounded-full opacity-45 animate-ping"
        style={{
          width: "44%",
          height: "44%",
          backgroundColor: safeColor,
          animationDuration: isDraft ? "1.4s" : "2.6s",
        }}
      />

      <svg
        viewBox="0 0 40 40"
        fill="none"
        aria-hidden="true"
        data-pin-accent={safeColor}
        className="relative block h-full w-full drop-shadow-[0_2px_6px_rgba(0,0,0,0.92)]"
      >
        {/* Haste vertical fina terminando exatamente em (20, 40) */}
        <path
          d="M20 22.5L20 39.2"
          stroke="#0b0b0b"
          strokeWidth="3.2"
          strokeLinecap="round"
        />
        <path
          d="M20 22.5L20 39"
          stroke="#f4f1ea"
          strokeWidth="1.2"
          strokeLinecap="round"
        />
        {/* Ponto exato de ancoragem na superfície da imagem */}
        <circle cx="20" cy="39.2" r="1.4" fill={safeColor} stroke="#0b0b0b" strokeWidth="0.9" />

        {/* Anel externo de contraste escuro */}
        <circle
          cx="20"
          cy="15"
          r="9.8"
          stroke="#0b0b0b"
          strokeWidth="3"
          fill="#0b0b0b"
          fillOpacity="0.48"
        />

        {/* Mira editorial fina */}
        <circle
          cx="20"
          cy="15"
          r="9.2"
          stroke={isOwn ? "#f4f1ea" : safeColor}
          strokeOpacity={isOwn ? "0.95" : "0.9"}
          strokeWidth="1.35"
        />
        <path
          d="M20 3.2V6.6M20 23.4V26.8M8.2 15H11.6M28.4 15H31.8"
          stroke="#0b0b0b"
          strokeWidth="2.8"
          strokeLinecap="round"
        />
        <path
          d="M20 3.5V6.5M20 23.5V26.5M8.5 15H11.5M28.5 15H31.5"
          stroke="#f4f1ea"
          strokeWidth="1.15"
          strokeLinecap="round"
        />

        {/* Ponto central na cor do vulgo com borda escura de alto contraste */}
        <circle
          cx="20"
          cy="15"
          r="4.2"
          fill={safeColor}
          stroke="#0b0b0b"
          strokeWidth="1.4"
        />
        <circle cx="20" cy="15" r="1.25" fill="#f4f1ea" fillOpacity="0.9" />
      </svg>
    </span>
  );
}

/**
 * Camada visual independente de alfinetes sobre a imagem original:
 * - Ícone SVG vetorial minimalista (mira fina + ponto central na cor do vulgo);
 * - Ancorados exatamente na ponta inferior (`transform: translate(-50%, -100%)`);
 * - Ao tocar/clicar (ou hover no desktop) em um alfinete cravado, abre popover
 *   com o vulgo na sua cor e a mensagem "Um salve".
 */
export function ArtworkPinOverlay({
  pins,
  draftCoords = null,
  draftColor = DEFAULT_PIN_ACCENT,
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
      style={{ containerType: "inline-size" }}
      className={`absolute inset-0 overflow-hidden ${
        pickingPosition ? "cursor-crosshair" : "pointer-events-none"
      }`}
    >
      {pins.map((pin) => {
        const isTooltipOpen = openPinId === pin.id;
        return (
          <div
            key={pin.id}
            data-testid={`pin-marker-${pin.id}`}
            style={{
              left: `${pin.placement.x * 100}%`,
              top: `${pin.placement.y * 100}%`,
              transform: "translate(-50%, -100%)",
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
              className="block p-0 transition-transform hover:scale-110 focus:outline-none cursor-pointer"
            >
              <EditorialReticlePinSvg
                accentColor={pin.participant_accent_color}
                isOwn={pin.is_mine}
              />
            </button>

            {isTooltipOpen && !pickingPosition ? (
              <div
                role="tooltip"
                data-testid={`pin-popover-${pin.id}`}
                onClick={(e) => e.stopPropagation()}
                className="absolute bottom-full left-1/2 z-20 mb-1.5 min-w-[140px] max-w-[240px] -translate-x-1/2 rounded-none border border-[#222222] bg-[#0b0b0b]/95 px-3 py-2 shadow-xl backdrop-blur-sm space-y-1"
              >
                <Link
                  href={`/vulgo/${pin.participant_vulgo_slug}`}
                  style={{ color: pin.participant_accent_color }}
                  className="inline-flex items-center gap-1.5 font-mono text-[11px] font-semibold underline-offset-4 hover:underline"
                >
                  <span
                    aria-hidden="true"
                    className="size-2 shrink-0 rounded-full"
                    style={{ backgroundColor: pin.participant_accent_color }}
                  />
                  <span>{pin.participant_vulgo}</span>
                </Link>
                {pin.salve || pin.placement.note ? (
                  <p className="whitespace-normal break-words text-xs leading-snug text-[#f4f1ea]/90">
                    {pin.salve ?? pin.placement.note}
                  </p>
                ) : null}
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
            transform: "translate(-50%, -100%)",
          }}
          className="pointer-events-none absolute"
        >
          <EditorialReticlePinSvg accentColor={draftColor} isDraft />
        </div>
      ) : null}
    </div>
  );
}
