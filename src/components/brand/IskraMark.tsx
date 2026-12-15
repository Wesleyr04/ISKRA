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

export function IskraMark({
  tone = "dark",
  size = 26,
  className,
  decorative = false,
  label = "Símbolo ISKRA",
}: IskraMarkProps) {
  const primaryColor =
    tone === "dark"
      ? "#F5F5F7"
      : tone === "monochrome"
        ? "currentColor"
        : "#171717";

  const accentColor =
    tone === "dark"
      ? "#FFFFFF"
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
      <path d="M2 2H22.5L13 11.5H2V2Z" fill={primaryColor} />
      <path d="M30 30H9.5L19 20.5H30V30Z" fill={primaryColor} />
      <circle cx="16" cy="16" r="3.4" fill={accentColor} />
    </svg>
  );
}
