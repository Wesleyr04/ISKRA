import * as React from "react";
import { cn } from "@/lib/utils";
import { IskraMark, type BrandTone } from "./IskraMark";
import { IskraWordmark } from "./IskraWordmark";

export type IskraLogoVariant =
  | "horizontal"
  | "compact"
  | "wordmark"
  | "symbol"
  | "stacked";

export interface IskraLogoProps {
  variant?: IskraLogoVariant;
  tone?: BrandTone;
  size?: "sm" | "md" | "lg";
  className?: string;
}

const MARK_SIZE_BY_SCALE = {
  sm: 22,
  md: 28,
  lg: 38,
} as const;

const WORDMARK_HEIGHT_BY_SCALE = {
  sm: "h-[22px]",
  md: "h-[27px]",
  lg: "h-[36px]",
} as const;

export function IskraLogo({
  variant = "horizontal",
  tone = "light",
  size = "md",
  className,
}: IskraLogoProps) {
  const markSize = MARK_SIZE_BY_SCALE[size];
  const wordmarkHeight = WORDMARK_HEIGHT_BY_SCALE[size];

  if (variant === "symbol") {
    return (
      <span
        data-brand-variant="symbol"
        data-brand-tone={tone}
        className={cn("inline-flex items-center", className)}
      >
        <IskraMark tone={tone} size={markSize} label="ISKRA" />
      </span>
    );
  }

  if (variant === "wordmark") {
    return (
      <span
        data-brand-variant="wordmark"
        data-brand-tone={tone}
        className={cn("inline-flex items-center", className)}
      >
        <IskraWordmark tone={tone} className={wordmarkHeight} label="ISKRA" />
      </span>
    );
  }

  if (variant === "compact") {
    return (
      <span
        data-brand-variant="compact"
        data-brand-tone={tone}
        className={cn("inline-flex items-center gap-2", className)}
        aria-label="ISKRA"
      >
        <IskraMark tone={tone} size={20} decorative />
        <span
          className={cn(
            "font-tech text-[12px] font-medium tracking-[0.22em] uppercase leading-none",
            tone === "dark"
              ? "text-[#F5F5F7]"
              : tone === "monochrome"
                ? "text-current"
                : "text-[#171717]"
          )}
        >
          ISKRA
        </span>
      </span>
    );
  }

  if (variant === "stacked") {
    return (
      <span
        data-brand-variant="stacked"
        data-brand-tone={tone}
        className={cn("inline-flex flex-col items-start gap-3", className)}
        aria-label="ISKRA"
      >
        <IskraMark tone={tone} size={markSize + 10} decorative />
        <IskraWordmark tone={tone} className={wordmarkHeight} decorative />
      </span>
    );
  }

  return (
    <span
      data-brand-variant="horizontal"
      data-brand-tone={tone}
      className={cn("inline-flex items-center gap-2.5", className)}
      aria-label="ISKRA"
    >
      <IskraMark tone={tone} size={markSize} decorative />
      <IskraWordmark tone={tone} className={wordmarkHeight} decorative />
    </span>
  );
}
