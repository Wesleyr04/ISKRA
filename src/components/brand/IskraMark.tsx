import * as React from "react";
import { cn } from "@/lib/utils";

export type BrandTone = "light" | "dark" | "monochrome";

export interface IskraMarkProps {
  tone?: BrandTone;
  size?: number;
  className?: string;
  decorative?: boolean;
  label?: string;
}

/**
 * Símbolo geométrico autoral da ISKRA — "A Fenda e o Ponto".
 *
 * Dois planos deslocados abrem uma fenda diagonal de encontro onde um ponto
 * preciso surge como faísca de ideia, evitando clichês literais (estrelas ou chamas).
 */
export function IskraMark({
  tone = "light",
  size = 32,
  className,
  decorative = false,
  label = "Símbolo ISKRA",
}: IskraMarkProps) {
  const primaryColor =
    tone === "dark"
      ? "#F1EEE7"
      : tone === "monochrome"
        ? "currentColor"
        : "#171717";

  const accentColor =
    tone === "dark"
      ? "#D0BD65"
      : tone === "monochrome"
        ? "currentColor"
        : "#A64D36";

  const frameColor =
    tone === "dark"
      ? "rgba(241, 238, 231, 0.35)"
      : tone === "monochrome"
        ? "currentColor"
        : "rgba(23, 23, 23, 0.28)";

  return (
    <svg
      width={size}
      height={size}
      viewBox="0 0 32 32"
      fill="none"
      xmlns="http://www.w3.org/2000/svg"
      role={decorative ? undefined : "img"}
      aria-hidden={decorative ? true : undefined}
      aria-label={decorative ? undefined : label}
      data-brand-tone={tone}
      data-brand-part="mark"
      className={cn("shrink-0", className)}
    >
      {/* Enquadramento editorial sutil que ancora a composição em tamanhos reduzidos */}
      <rect
        x="1.5"
        y="1.5"
        width="29"
        height="29"
        stroke={frameColor}
        strokeWidth="1"
      />
      {/* Plano superior esquerdo — folha/referência 01 */}
      <path d="M5 5H21.5L13.5 13H5V5Z" fill={primaryColor} />
      {/* Plano inferior direito — folha/referência 02 */}
      <path d="M27 27H10.5L18.5 19H27V27Z" fill={primaryColor} />
      {/* Ponto de tensão na fenda diagonal — a faísca */}
      <circle cx="16" cy="16" r="2.6" fill={accentColor} />
    </svg>
  );
}
