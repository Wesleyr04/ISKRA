"use client";

import * as React from "react";
import { Download } from "lucide-react";
import type { DominioRegionSummary } from "@/domain/types/dominio";
import {
  buildShareableDominioCardSvg,
  type VectorMapDefinition,
} from "@/lib/dominio/svg-maps";

export interface DominioMapSvgProps {
  mapDef: VectorMapDefinition;
  regions: readonly DominioRegionSummary[];
  mode: "dominio" | "fog_of_war";
  unlockedIds: ReadonlySet<string>;
  selectedRegionId: string | null;
  onSelectRegion: (regionId: string) => void;
  month?: string;
  topLeaderLabel?: string | null;
  territorialTotal?: number;
}

function getDominioFillOpacity(
  intensity: DominioRegionSummary["intensity_level"]
): number {
  switch (intensity) {
    case "consolidated":
      return 0.88;
    case "leading":
      return 0.62;
    case "contested":
      return 0.36;
    default:
      return 1;
  }
}

/**
 * Componente puramente SVG para visualização de dados territoriais em 2 camadas (Seção 6.11).
 * Zero APIs pagas, zero bibliotecas pesadas de mapa, zero Canvas 2D.
 */
export function DominioMapSvg({
  mapDef,
  regions,
  mode,
  unlockedIds,
  selectedRegionId,
  onSelectRegion,
  month = "",
  topLeaderLabel = null,
  territorialTotal = 0,
}: DominioMapSvgProps) {
  const [hoveredLabel, setHoveredLabel] = React.useState<string | null>(null);
  const isDenseMap = mapDef.regions.length > 18;

  const regionBySvgId = React.useMemo(() => {
    const map = new Map<string, DominioRegionSummary>();
    for (const r of regions) {
      if (r.svg_region_id) {
        map.set(r.svg_region_id, r);
      }
      map.set(r.region_key, r);
    }
    return map;
  }, [regions]);

  const handleExportCardSvg = () => {
    const svgContent = buildShareableDominioCardSvg({
      mapDef,
      regions,
      mode,
      unlockedIds,
      month: month || "atual",
      topLeaderLabel,
      territorialTotal,
    });
    const blob = new Blob([svgContent], { type: "image/svg+xml;charset=utf-8" });
    const url = URL.createObjectURL(blob);
    const link = document.createElement("a");
    const safeKey = mapDef.key.replace(/[^a-zA-Z0-9_-]+/g, "-").toLowerCase();
    link.href = url;
    link.download = `iskra-dominio-${safeKey}-${month || "card"}.svg`;
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
    URL.revokeObjectURL(url);
  };

  return (
    <div className="relative overflow-hidden rounded-2xl border border-white/[0.08] bg-[#0B0B0E] p-4 sm:p-6">
      <div className="mb-3 flex flex-wrap items-center justify-between gap-2">
        <div className="min-w-0">
          <span className="block truncate font-mono text-[11px] tracking-[0.14em] text-[#8E8E93] uppercase">
            {mapDef.title}
          </span>
          {hoveredLabel ? (
            <span className="font-mono text-[11px] text-[#F5F5F7]">
              {hoveredLabel}
            </span>
          ) : null}
        </div>
        <div className="flex flex-wrap items-center gap-2">
          <span className="font-mono text-[10px] tracking-[0.12em] text-[#8E8E93] uppercase">
            {mode === "fog_of_war"
              ? "Modo Meu Mapa (Névoa de Guerra)"
              : "Cor = Vulgo Líder · Opacidade = % Domínio"}
          </span>
          <button
            type="button"
            onClick={handleExportCardSvg}
            className="inline-flex items-center gap-1.5 rounded-lg border border-white/15 bg-[#111113] px-2.5 py-1 font-mono text-[10px] tracking-[0.12em] text-[#F5F5F7] uppercase transition-colors hover:border-white/40 cursor-pointer"
          >
            <Download className="size-3" aria-hidden="true" />
            <span>Exportar Card SVG</span>
          </button>
        </div>
      </div>

      <svg
        viewBox={mapDef.viewBox}
        role="img"
        aria-label={mapDef.title}
        className="mx-auto h-auto max-h-[520px] w-full select-none"
      >
        {mapDef.regions.map((pathDef) => {
          const summary = regionBySvgId.get(pathDef.id);
          const isSelected =
            selectedRegionId === pathDef.id ||
            (summary !== undefined && selectedRegionId === summary.region_key);

          const isUnlocked =
            unlockedIds.has(pathDef.id) ||
            (summary !== undefined && unlockedIds.has(summary.region_key));

          let fill = "#16161B";
          let fillOpacity = 1;
          let stroke = "rgba(255,255,255,0.14)";

          if (mode === "fog_of_war") {
            if (isUnlocked) {
              fill = "#D0BD65";
              fillOpacity = 0.85;
              stroke = "#FFFFFF";
            } else {
              fill = "#121216";
              fillOpacity = 1;
              stroke = "rgba(255,255,255,0.08)";
            }
          } else if (summary?.leader) {
            fill = summary.leader.accent_color;
            fillOpacity = getDominioFillOpacity(summary.intensity_level);
            stroke = "rgba(255,255,255,0.28)";
          }

          if (isSelected) {
            stroke = "#FFFFFF";
          }

          const showInlineLabel = !isDenseMap || isSelected;

          return (
            <g
              key={pathDef.id}
              role="button"
              tabIndex={0}
              aria-label={`${pathDef.label}${
                summary?.leader
                  ? ` — líder ${summary.leader.vulgo} (${summary.dominance_pct}%)`
                  : " — sem atividade no mês"
              }`}
              onMouseEnter={() =>
                setHoveredLabel(
                  summary?.leader
                    ? `${pathDef.label} · ${summary.leader.vulgo} (${summary.dominance_pct}%)`
                    : pathDef.label
                )
              }
              onMouseLeave={() => setHoveredLabel(null)}
              onClick={() => onSelectRegion(summary?.region_key ?? pathDef.id)}
              onKeyDown={(e) => {
                if (e.key === "Enter" || e.key === " ") {
                  e.preventDefault();
                  onSelectRegion(summary?.region_key ?? pathDef.id);
                }
              }}
              className="cursor-pointer outline-none"
            >
              <path
                d={pathDef.d}
                fill={fill}
                fillOpacity={fillOpacity}
                stroke={stroke}
                strokeWidth={isSelected ? 2.2 : isDenseMap ? 0.75 : 1.1}
                className="transition-all duration-200 hover:brightness-125"
              />
              {showInlineLabel ? (
                <text
                  x={pathDef.cx}
                  y={pathDef.cy}
                  textAnchor="middle"
                  dominantBaseline="central"
                  className="pointer-events-none fill-[#F5F5F7] font-mono text-[11px] font-medium"
                  style={{
                    opacity:
                      mode === "fog_of_war"
                        ? isUnlocked
                          ? 1
                          : 0.35
                        : summary?.leader
                          ? 1
                          : 0.55,
                  }}
                >
                  {pathDef.code.length <= 2 ? pathDef.code : pathDef.label}
                </text>
              ) : null}
            </g>
          );
        })}
      </svg>
    </div>
  );
}
