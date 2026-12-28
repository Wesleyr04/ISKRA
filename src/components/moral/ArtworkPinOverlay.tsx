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

/** Cor fixa vermelha oficial dos alfinetes nas obras (nunca verde). */
export const ARTWORK_PIN_RED = "#ef4444" as const;
export const ARTWORK_PIN_RED_DARK = "#b91c1c" as const;

/**
 * Ícone SVG de alfinete/tachinha física em vermelho fixo com contorno escuro
 * e `drop-shadow` sutil para alto contraste mesmo sobre fundos quentes/laranja.
 *
 * A ponta exata da agulha termina em `(16, 32)` no `viewBox="0 0 32 32"`,
 * correspondendo exatamente a `transform: translate(-50%, -100%)`.
 */
function PhysicalPinSvg({
  isOwn = false,
  isDraft = false,
}: {
  readonly isOwn?: boolean;
  readonly isDraft?: boolean;
}) {
  return (
    <svg
      viewBox="0 0 32 32"
      fill="none"
      aria-hidden="true"
      data-pin-color={ARTWORK_PIN_RED}
      style={{
        width: "clamp(48px, 9cqw, 64px)",
        height: "clamp(48px, 9cqw, 64px)",
      }}
      className={
        isDraft
          ? "block drop-shadow-[0_4px_8px_rgba(0,0,0,0.92)]"
          : "block drop-shadow-[0_3px_6px_rgba(0,0,0,0.88)]"
      }
    >
      {/* Halo discreto branco/claro apenas quando for o alfinete do próprio visitante (nunca verde) */}
      {isOwn ? (
        <circle
          cx="16"
          cy="10"
          r="9.2"
          stroke="#f4f1ea"
          strokeOpacity="0.65"
          strokeWidth="1.15"
        />
      ) : null}
      {/* Ponto de contato no exato (16, 32) — ponta da agulha */}
      <ellipse cx="16" cy="31.1" rx="3.2" ry="0.9" fill="rgba(0,0,0,0.6)" />
      {/* Haste metálica com contorno escuro para contraste sobre fundos quentes */}
      <path
        d="M16 17.5L16 31.8"
        stroke="#09090B"
        strokeWidth="3.4"
        strokeLinecap="round"
      />
      <path
        d="M16 17.5L16 31.6"
        stroke="#E4E4E7"
        strokeWidth="1.8"
        strokeLinecap="round"
      />
      {/* Pescoço / base da cabeça da tachinha */}
      <ellipse
        cx="16"
        cy="15.8"
        rx="5.4"
        ry="2.3"
        fill={ARTWORK_PIN_RED_DARK}
        stroke="#09090B"
        strokeWidth="1.2"
      />
      {/* Corpo da cabeça do alfinete (sempre vermelho com contorno fino escuro) */}
      <circle
        cx="16"
        cy="10"
        r="7.4"
        fill={ARTWORK_PIN_RED}
        stroke="#09090B"
        strokeWidth="1.5"
      />
      {/* Reflexo especular discreto */}
      <circle cx="13.5" cy="7.6" r="2.1" fill="#FFFFFF" fillOpacity="0.42" />
    </svg>
  );
}

/**
 * Camada visual independente de alfinetes sobre a imagem original (Seção 6.6):
 * - Todos os alfinetes são sempre vermelhos (#ef4444) com contorno escuro e sombra;
 * - Tamanho proporcional ao frame da obra (`clamp(48px, 9cqw, 64px)` — ~2x a 2.5x maior);
 * - Ancorados exatamente na ponta da agulha (`transform: translate(-50%, -100%)`);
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
              className="block p-0 transition-transform hover:scale-105 focus:outline-none cursor-pointer"
            >
              <PhysicalPinSvg isOwn={pin.is_mine} />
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
          className="pointer-events-none absolute animate-pulse"
        >
          <PhysicalPinSvg isDraft />
        </div>
      ) : null}
    </div>
  );
}
