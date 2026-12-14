import * as React from "react";
import { cn } from "@/lib/utils";
import type { BrandTone } from "./IskraMark";

export interface IskraWordmarkProps {
  tone?: BrandTone;
  className?: string;
  decorative?: boolean;
  label?: string;
}

/**
 * Logotipo tipográfico principal ISKRA em SVG.
 * Preserva proporção e filete de assinatura em qualquer escala.
 */
export function IskraWordmark({
  tone = "light",
  className,
  decorative = false,
  label = "ISKRA",
}: IskraWordmarkProps) {
  const textColor =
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
      viewBox="0 0 132 32"
      fill="none"
      xmlns="http://www.w3.org/2000/svg"
      role={decorative ? undefined : "img"}
      aria-hidden={decorative ? true : undefined}
      aria-label={decorative ? undefined : label}
      data-brand-tone={tone}
      data-brand-part="wordmark"
      className={cn("h-7 w-auto shrink-0", className)}
    >
      <text
        x="0"
        y="24"
        fill={textColor}
        style={{
          fontFamily: "var(--font-instrument-serif), Georgia, serif",
          fontSize: "29px",
          letterSpacing: "0.14em",
          fontWeight: 400,
        }}
      >
        ISKRA
      </text>
      {/* Ponto de assinatura editorial ao final do wordmark */}
      <circle cx="126" cy="21" r="2.2" fill={accentColor} />
    </svg>
  );
}
