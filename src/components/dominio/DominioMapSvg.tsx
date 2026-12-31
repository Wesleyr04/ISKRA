"use client";

import * as React from "react";
import { Download } from "lucide-react";
import type { DominioRegionSummary } from "@/domain/types/dominio";
import { computeDominioFillOpacity } from "@/lib/circulation/vulgo-palette";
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

interface HoveredRegionInfo {
  readonly label: string;
  readonly summary: DominioRegionSummary | null;
  readonly hasDetailedCoverage: boolean;
}

/**
 * Componente puramente SVG para visualização de dados territoriais em 2 camadas (Seção 6.11).
 * - Território sem pontuação: escuro neutro com borda sutil;
 * - Território com líder definido: `fill = accent_color`, `fillOpacity` proporcional
 *   entre `0.20` e `0.85`, e `stroke = accent_color` com `strokeOpacity = 0.9`;
 * - Empate exato no 1.º lugar: preenchimento neutro escuro com borda `#a3a3a3` (sem listras/mistura).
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
  const [hovered, setHovered] = React.useState<HoveredRegionInfo | null>(null);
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
    link.download = `ruido-dominio-${safeKey}-${month || "card"}.svg`;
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

      {/* Tooltip / Faixa de inspeção instantânea no hover */}
      {hovered ? (
        <div
          role="status"
          data-testid="dominio-map-hover-tooltip"
          className="mb-3 border border-[#222222] bg-[#111111] px-3.5 py-2.5 text-xs"
        >
          <div className="flex flex-wrap items-center justify-between gap-2">
            <span className="font-serif text-base text-[#f4f1ea]">
              {hovered.label}
            </span>
            {hovered.summary && hovered.summary.total_force > 0 ? (
              <span className="font-mono text-[10px] uppercase tracking-[0.14em] text-[#8E8E93]">
                {hovered.summary.is_tied ? (
                  <span className="text-[#a3a3a3]">Empate no 1.º lugar · </span>
                ) : null}
                Força total: <strong className="text-[#f4f1ea]">{hovered.summary.total_force}</strong>
              </span>
            ) : hovered.hasDetailedCoverage ? (
              <span className="font-mono text-[10px] uppercase tracking-[0.14em] text-[#D0BD65]">
                Cobertura detalhada ativa
              </span>
            ) : (
              <span className="font-mono text-[10px] uppercase tracking-[0.14em] text-[#8E8E93]">
                Sem força territorial no mês
              </span>
            )}
          </div>

          {hovered.summary?.participants &&
          hovered.summary.participants.length > 0 ? (
            <ul className="mt-2 flex flex-wrap gap-x-4 gap-y-1 border-t border-white/[0.06] pt-2 font-mono text-[11px]">
              {hovered.summary.participants.slice(0, 5).map((part) => (
                <li
                  key={part.participant_id}
                  className="inline-flex items-center gap-1.5"
                >
                  <span
                    aria-hidden="true"
                    className="size-2 rounded-full"
                    style={{ backgroundColor: part.accent_color }}
                  />
                  <span style={{ color: part.accent_color }}>{part.vulgo}</span>
                  <span className="text-[#8E8E93] tabular-nums">
                    {part.force} ({part.pct}%)
                  </span>
                </li>
              ))}
            </ul>
          ) : hovered.summary?.leader ? (
            <p className="mt-1.5 font-mono text-[11px] text-[#8E8E93]">
              Líder:{" "}
              <strong style={{ color: hovered.summary.leader.accent_color }}>
                {hovered.summary.leader.vulgo}
              </strong>{" "}
              · {hovered.summary.leader.force} ({hovered.summary.dominance_pct}%)
            </p>
          ) : null}
        </div>
      ) : null}

      <svg
        viewBox={mapDef.viewBox}
        preserveAspectRatio="xMidYMid meet"
        role="img"
        aria-label={mapDef.title}
        className="mx-auto h-auto max-h-[500px] w-full select-none"
      >
        {mapDef.regions.map((pathDef) => {
          const summary = regionBySvgId.get(pathDef.id) ?? null;
          const isSelected =
            selectedRegionId === pathDef.id ||
            (summary !== null && selectedRegionId === summary.region_key);

          const isUnlocked =
            unlockedIds.has(pathDef.id) ||
            (summary !== null && unlockedIds.has(summary.region_key));

          const hasDetailedCoverage = Boolean(
            detailedStateCodes?.has(pathDef.id)
          );

          let fill = "#1A1A22";
          let fillOpacity = 1;
          let stroke = "rgba(255,255,255,0.28)";
          let strokeOpacity = 1;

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
          } else if (summary?.is_tied) {
            // Empate exato no 1.º lugar: preenchimento neutro escuro + borda #a3a3a3 (sem listras/mistura)
            fill = "#1A1A22";
            fillOpacity = 1;
            stroke = "#a3a3a3";
            strokeOpacity = 0.9;
          } else if (summary?.leader) {
            fill = summary.leader.accent_color;
            fillOpacity = computeDominioFillOpacity(summary.dominance_pct);
            stroke = summary.leader.accent_color;
            strokeOpacity = 0.9;
          } else if (hasDetailedCoverage) {
            fill = "#22201A";
            stroke = "rgba(208,189,101,0.65)";
          }

          if (isSelected) {
            stroke = "#FFFFFF";
            strokeOpacity = 1;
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
                summary?.is_tied
                  ? ` — empate no 1º lugar (${summary.total_force} pts)`
                  : summary?.leader
                    ? ` — líder ${summary.leader.vulgo} (${summary.dominance_pct}%)`
                    : hasDetailedCoverage
                      ? " — cobertura detalhada ativa"
                      : " — sem atividade no mês"
              }`}
              onMouseEnter={() =>
                setHovered({
                  label: pathDef.label,
                  summary,
                  hasDetailedCoverage,
                })
              }
              onMouseLeave={() => setHovered(null)}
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
                data-region-id={pathDef.id}
                data-tied={summary?.is_tied ? "true" : "false"}
                d={pathDef.d}
                fill={fill}
                fillOpacity={fillOpacity}
                stroke={stroke}
                strokeOpacity={strokeOpacity}
                strokeWidth={
                  isSelected
                    ? 2.2
                    : summary?.is_tied
                      ? 1.7
                      : summary?.leader
                        ? 1.5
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
