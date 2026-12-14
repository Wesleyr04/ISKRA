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
 * Dois planos arquitetônicos sólidos em contraponto abrem uma fenda diagonal
 * nítida onde surge o ponto da faísca. Sem bordas frágeis, garantindo leitura
 * cristalina em tamanhos reduzidos (16px, 24px, 32px) e escalas editoriais.
 */
export function IskraMark({
  tone = "light",
  size = 28,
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
      {/* Plano superior esquerdo — folha/referência 01 */}
      <path d="M2 2H22.5L13 11.5H2V2Z" fill={primaryColor} />
      {/* Plano inferior direito — folha/referência 02 */}
      <path d="M30 30H9.5L19 20.5H30V30Z" fill={primaryColor} />
      {/* Ponto de tensão na diagonal — a faísca */}
      <circle cx="16" cy="16" r="3.4" fill={accentColor} />
    </svg>
  );
}
