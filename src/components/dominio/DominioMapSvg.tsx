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
  /** Códigos de UF que já possuem cobertura municipal detalhada ativa (ex.: SP) */
  detailedStateCodes?: ReadonlySet<string>;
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
  detailedStateCodes,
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
        preserveAspectRatio="xMidYMid meet"
        role="img"
        aria-label={mapDef.title}
        className="mx-auto h-auto max-h-[500px] w-full select-none"
      >
        {mapDef.regions.map((pathDef) => {
          const summary = regionBySvgId.get(pathDef.id);
          const isSelected =
            selectedRegionId === pathDef.id ||
            (summary !== undefined && selectedRegionId === summary.region_key);

          const isUnlocked =
            unlockedIds.has(pathDef.id) ||
            (summary !== undefined && unlockedIds.has(summary.region_key));

          const hasDetailedCoverage = Boolean(
            detailedStateCodes?.has(pathDef.id)
          );

          let fill = "#1A1A22";
          let fillOpacity = 1;
          let stroke = "rgba(255,255,255,0.28)";

          if (mode === "fog_of_war") {
            if (isUnlocked) {
              fill = "#D0BD65";
              fillOpacity = 0.85;
              stroke = "#FFFFFF";
            } else {
              fill = "#14141A";
              fillOpacity = 1;
              stroke = hasDetailedCoverage
                ? "rgba(208,189,101,0.45)"
                : "rgba(255,255,255,0.18)";
            }
          } else if (summary?.leader) {
            fill = summary.leader.accent_color;
            fillOpacity = getDominioFillOpacity(summary.intensity_level);
            stroke = "rgba(255,255,255,0.42)";
          } else if (hasDetailedCoverage) {
            fill = "#22201A";
            stroke = "rgba(208,189,101,0.65)";
          }

          if (isSelected) {
            stroke = "#FFFFFF";
          }

          const isNationalBrMap = mapDef.key === "br";
          const showInlineLabel =
            isNationalBrMap || !isDenseMap || isSelected;
          const isCompactUf =
            isNationalBrMap &&
            ["DF", "SE", "AL", "RN", "PB", "ES", "RJ"].includes(pathDef.code);

          return (
            <g
              key={pathDef.id}
              role="button"
              tabIndex={0}
              aria-label={`${pathDef.label}${
                summary?.leader
                  ? ` — líder ${summary.leader.vulgo} (${summary.dominance_pct}%)`
                  : hasDetailedCoverage
                    ? " — cobertura detalhada ativa"
                    : " — sem atividade no mês"
              }`}
              onMouseEnter={() =>
                setHoveredLabel(
                  summary?.leader
                    ? `${pathDef.label} · ${summary.leader.vulgo} (${summary.dominance_pct}%)`
                    : hasDetailedCoverage
                      ? `${pathDef.label} · cobertura detalhada ativa (clique para explorar)`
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
                strokeWidth={
                  isSelected
                    ? 2.2
                    : hasDetailedCoverage
                      ? 1.5
                      : isDenseMap
                        ? 0.85
                        : 1.2
                }
                className="transition-all duration-200 hover:brightness-125"
              />
              {showInlineLabel ? (
                <text
                  x={pathDef.cx}
                  y={pathDef.cy}
                  textAnchor="middle"
                  dominantBaseline="central"
                  className={
                    isCompactUf
                      ? "pointer-events-none fill-[#F5F5F7] font-mono text-[7.5px] font-medium"
                      : "pointer-events-none fill-[#F5F5F7] font-mono text-[9.5px] font-medium"
                  }
                  style={{
                    opacity:
                      mode === "fog_of_war"
                        ? isUnlocked
                          ? 1
                          : 0.45
                        : summary?.leader || hasDetailedCoverage
                          ? 1
                          : 0.72,
                  }}
                >
                  {pathDef.code.length <= 2 ? pathDef.code : pathDef.label}
                </text>
              ) : null}
              {hasDetailedCoverage && isNationalBrMap ? (
                <circle
                  cx={pathDef.cx + 13}
                  cy={pathDef.cy - 7}
                  r={2.8}
                  fill="#D0BD65"
                  aria-hidden="true"
                  className="pointer-events-none"
                />
              ) : null}
            </g>
          );
        })}
      </svg>
    </div>
  );
}
