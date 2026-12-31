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
 * Símbolo geométrico do RUÍDO:
 * dois centros deslocados de anéis concêntricos em traço fino que se cruzam
 * (interferência de ondas), com ponto focal discreto na cor de acento.
 */
export function IskraMark({
  tone = "dark",
  size = 26,
  className,
  decorative = false,
  label = "Símbolo RUÍDO",
}: IskraMarkProps) {
  const primaryColor =
    tone === "dark"
      ? "#F5F5F7"
      : tone === "monochrome"
        ? "currentColor"
        : "#171717";

  const accentColor =
    tone === "dark"
      ? "#6FA3B8"
      : tone === "monochrome"
        ? "currentColor"
        : "#3D6373";

  const focalColor =
    tone === "dark"
      ? "#94C5D8"
      : tone === "monochrome"
        ? "currentColor"
        : "#3D6373";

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
      {/* Centro esquerdo — onda em propagação */}
      <circle
        cx="12.5"
        cy="16"
        r="10.5"
        stroke={primaryColor}
        strokeOpacity="0.34"
        strokeWidth="1.1"
      />
      <circle
        cx="12.5"
        cy="16"
        r="6.8"
        stroke={primaryColor}
        strokeOpacity="0.68"
        strokeWidth="1.15"
      />
      <circle
        cx="12.5"
        cy="16"
        r="3.2"
        stroke={primaryColor}
        strokeOpacity="0.95"
        strokeWidth="1.2"
      />

      {/* Centro direito — interferência construtiva */}
      <circle
        cx="19.5"
        cy="16"
        r="10.5"
        stroke={primaryColor}
        strokeOpacity="0.34"
        strokeWidth="1.1"
      />
      <circle
        cx="19.5"
        cy="16"
        r="6.8"
        stroke={primaryColor}
        strokeOpacity="0.68"
        strokeWidth="1.15"
      />
      <circle
        cx="19.5"
        cy="16"
        r="3.2"
        stroke={accentColor}
        strokeOpacity="0.95"
        strokeWidth="1.2"
      />

      {/* Ponto de impacto / encontro */}
      <circle cx="16" cy="16" r="1.6" fill={focalColor} />
    </svg>
  );
}
