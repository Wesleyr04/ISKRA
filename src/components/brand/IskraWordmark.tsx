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
 * Limpo, sem pontuação solta, com baseline e proporção calibradas
 * para conviver em equilíbrio óptico com o símbolo IskraMark.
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

  return (
    <svg
      viewBox="0 0 108 30"
      fill="none"
      xmlns="http://www.w3.org/2000/svg"
      role={decorative ? undefined : "img"}
      aria-hidden={decorative ? true : undefined}
      aria-label={decorative ? undefined : label}
      data-brand-tone={tone}
      data-brand-part="wordmark"
      className={cn("h-6 w-auto shrink-0", className)}
    >
      <text
        x="0"
        y="23"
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
    </svg>
  );
}
