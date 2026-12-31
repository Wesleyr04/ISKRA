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

export const SOLID_PIN_COLOR = "#DC2626";
const PIN_HEAD_SHADE = "#B91C1C";
const PIN_HEAD_HIGHLIGHT = "#EF4444";

/**
 * Alfinete físico em vermelho sólido (desacoplado da paleta Ardósia da UI):
 * cabeça vermelha sólida (`var(--pin-color, #DC2626)`) com volume discreto (`#B91C1C` / `#EF4444`),
 * agulha metálica clara e contorno escuro `#0b0b0b` para legibilidade sobre qualquer obra.
 * Sem halo pulsante nem efeito de onda/ripple.
 *
 * A ponta exata da agulha termina em `(20, 40)` no `viewBox="0 0 40 40"`,
 * ancorada com `transform: translate(-50%, -100%)`.
 */
function SolidRedPinSvg({
  isOwn = false,
}: {
  readonly isOwn?: boolean;
}) {
  return (
    <span
      className="relative block"
      style={{
        width: "clamp(36px, 7.5cqw, 48px)",
        height: "clamp(36px, 7.5cqw, 48px)",
      }}
    >
      <svg
        viewBox="0 0 40 40"
        fill="none"
        aria-hidden="true"
        data-pin-color={SOLID_PIN_COLOR}
        className="relative block h-full w-full drop-shadow-[0_2px_6px_rgba(0,0,0,0.92)]"
      >
        {/* Agulha fina terminando exatamente em (20, 39.5) */}
        <path
          d="M20 22L20 39.4"
          stroke="#0b0b0b"
          strokeWidth="3.4"
          strokeLinecap="round"
        />
        <path
          d="M20 22L20 39.2"
          stroke="#f4f1ea"
          strokeWidth="1.35"
          strokeLinecap="round"
        />
        {/* Ponto exato de ancoragem na superfície da imagem */}
        <circle
          cx="20"
          cy="39.2"
          r="1.4"
          fill="var(--pin-color, #DC2626)"
          stroke="#0b0b0b"
          strokeWidth="0.9"
        />

        {/* Contorno escuro externo para contraste sobre obras claras ou quentes */}
        <circle
          cx="20"
          cy="14.5"
          r="9.6"
          fill={PIN_HEAD_SHADE}
          stroke={isOwn ? "#f4f1ea" : "#0b0b0b"}
          strokeWidth={isOwn ? "2" : "2.2"}
        />

        {/* Cabeça sólida em vermelho puro (token --pin-color) */}
        <circle
          cx="20"
          cy="14.2"
          r="8.2"
          fill="var(--pin-color, #DC2626)"
        />

        {/* Volume superior discreto sólido */}
        <circle
          cx="17.8"
          cy="11.8"
          r="3.1"
          fill={PIN_HEAD_HIGHLIGHT}
        />
        <circle
          cx="17.2"
          cy="11.2"
          r="1.15"
          fill="#FEE2E2"
        />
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
  draftColor,
  pickingPosition = false,
  onPickPosition,
}: ArtworkPinOverlayProps) {
  void draftColor;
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
              <SolidRedPinSvg isOwn={pin.is_mine} />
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
          <SolidRedPinSvg />
        </div>
      ) : null}
    </div>
  );
}
