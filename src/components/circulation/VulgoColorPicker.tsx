"use client";

import * as React from "react";
import { Check } from "lucide-react";
import {
  DEFAULT_VULGO_COLOR,
  normalizeVulgoColor,
  VULGO_COLOR_PALETTE,
} from "@/lib/circulation/vulgo-palette";
import { cn } from "@/lib/utils";

export interface VulgoColorPickerProps {
  readonly value: string;
  readonly onChange: (hex: string) => void;
  readonly label?: string;
  readonly disabled?: boolean;
  readonly className?: string;
}

/**
 * Seletor compacto de bolinhas clicáveis para escolha da cor de identidade do vulgo
 * a partir da paleta curada de alto contraste (`VULGO_COLOR_PALETTE`).
 */
export function VulgoColorPicker({
  value,
  onChange,
  label = "Cor de identidade do vulgo",
  disabled = false,
  className,
}: VulgoColorPickerProps) {
  const activeHex = normalizeVulgoColor(value) ?? DEFAULT_VULGO_COLOR;
  const activeOption =
    VULGO_COLOR_PALETTE.find((c) => c.hex === activeHex) ??
    VULGO_COLOR_PALETTE[0];

  return (
    <div className={cn("space-y-2", className)}>
      <div className="flex flex-wrap items-center justify-between gap-2">
        <span className="text-xs font-medium text-[#F5F5F7]">{label}</span>
        <span className="inline-flex items-center gap-1.5 font-mono text-[11px] text-[#8E8E93]">
          <span
            aria-hidden="true"
            className="size-2.5 rounded-full"
            style={{ backgroundColor: activeOption.hex }}
          />
          <strong style={{ color: activeOption.hex }}>
            {activeOption.label}
          </strong>
        </span>
      </div>

      <div
        role="group"
        aria-label={label}
        className="flex flex-wrap items-center gap-2"
      >
        {VULGO_COLOR_PALETTE.map((opt) => {
          const selected = opt.hex === activeHex;
          return (
            <button
              key={opt.hex}
              type="button"
              disabled={disabled}
              aria-label={`Cor ${opt.label} (${opt.hex})`}
              aria-pressed={selected}
              title={opt.label}
              onClick={() => onChange(opt.hex)}
              style={{ backgroundColor: opt.hex }}
              className={cn(
                "relative flex size-7 items-center justify-center rounded-full transition-transform cursor-pointer focus:outline-none focus-visible:ring-2 focus-visible:ring-white disabled:opacity-45",
                selected
                  ? "scale-110 ring-2 ring-white ring-offset-2 ring-offset-[#111113]"
                  : "opacity-80 hover:scale-105 hover:opacity-100"
              )}
            >
              {selected ? (
                <Check
                  className="size-3.5 stroke-[3] text-[#09090B]"
                  aria-hidden="true"
                />
              ) : null}
            </button>
          );
        })}
      </div>
    </div>
  );
}
