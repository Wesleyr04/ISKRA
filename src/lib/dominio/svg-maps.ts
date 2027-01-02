import { BRAZIL_IBGE_UF_REGIONS } from "./brazil-ibge-uf-paths";
import { computeDominioFillOpacity } from "@/lib/circulation/vulgo-palette";

export interface SvgRegionPath {
  readonly id: string;
  readonly code: string;
  readonly label: string;
  readonly d: string;
  readonly cx: number;
  readonly cy: number;
}

export interface VectorMapDefinition {
  readonly key: string;
  readonly title: string;
  readonly viewBox: string;
  readonly regions: readonly SvgRegionPath[];
}

/**
 * Camada 1 — Mapa Nacional do Brasil em SVG vetorial fiel baseado na malha oficial do IBGE
 * das 27 Unidades Federativas (26 estados + DF, projeção proporcional em viewBox 0 0 600 600).
 * Zero APIs pagas, zero dependências pesadas, bundle mínimo para mobile.
 */
export const BRAZIL_NATIONAL_SVG_MAP: VectorMapDefinition = {
  key: "br",
  title: "Brasil — 27 Unidades Federativas",
  viewBox: "0 0 600 600",
  regions: BRAZIL_IBGE_UF_REGIONS,
};

/**
 * Camada 2 — Mapas Municipais SVG ativados progressivamente (por `state_code:city_slug`).
 * Cada `<path>` corresponde ao `svg_region_id` cadastrado em `neighborhoods`.
 */
export const MUNICIPAL_SVG_MAPS: Record<string, VectorMapDefinition> = {
  "SP:sao-paulo": {
    key: "SP:sao-paulo",
    title: "São Paulo (SP) — Bairros Ativos",
    viewBox: "0 0 520 380",
    regions: [
      {
        id: "sp-sao-paulo-barra-funda",
        code: "barra-funda",
        label: "Barra Funda",
        d: "M130,52 L286,52 L296,154 L142,154 Z",
        cx: 214,
        cy: 104,
      },
      {
        id: "sp-sao-paulo-centro",
        code: "centro",
        label: "Centro",
        d: "M296,82 L448,82 L448,224 L288,224 Z",
        cx: 372,
        cy: 154,
      },
      {
        id: "sp-sao-paulo-vila-madalena",
        code: "vila-madalena",
        label: "Vila Madalena",
        d: "M64,158 L206,158 L206,258 L64,258 Z",
        cx: 135,
        cy: 208,
      },
      {
        id: "sp-sao-paulo-pinheiros",
        code: "pinheiros",
        label: "Pinheiros",
        d: "M74,262 L254,262 L254,344 L74,344 Z",
        cx: 164,
        cy: 304,
      },
      {
        id: "sp-sao-paulo-bixiga",
        code: "bixiga",
        label: "Bixiga",
        d: "M262,228 L428,228 L428,334 L262,334 Z",
        cx: 345,
        cy: 282,
      },
    ],
  },
};

export function getMunicipalSvgMap(
  stateCode: string | null,
  citySlug: string | null
): VectorMapDefinition | null {
  if (!stateCode || !citySlug) return null;
  return MUNICIPAL_SVG_MAPS[`${stateCode.toUpperCase()}:${citySlug}`] ?? null;
}

const SAFE_MAP_ASSET_REGEX = /^\/maps\/[a-z0-9-]+\.json$/;
const dynamicSvgMapCache = new Map<string, VectorMapDefinition>();

export function isSafeMunicipalSvgAssetPath(assetPath: string | null | undefined): boolean {
  if (!assetPath) return false;
  return SAFE_MAP_ASSET_REGEX.test(assetPath.trim());
}

/**
 * Carrega sob demanda um mapa SVG/JSON otimizado gerado a partir do IBGE CD2022
 * (ex: `/maps/sp-santos.json`, `/maps/sp-santo-andre.json`), mantendo o bundle inicial leve.
 */
export async function loadMunicipalSvgMapByAssetPath(
  assetPath: string
): Promise<VectorMapDefinition | null> {
  const normalized = assetPath.trim();
  if (!isSafeMunicipalSvgAssetPath(normalized)) return null;

  const cached = dynamicSvgMapCache.get(normalized);
  if (cached) return cached;

  try {
    const res = await fetch(normalized, { cache: "force-cache" });
    if (!res.ok) return null;
    const data = (await res.json()) as Partial<VectorMapDefinition>;
    if (
      typeof data.key !== "string" ||
      typeof data.title !== "string" ||
      typeof data.viewBox !== "string" ||
      !Array.isArray(data.regions) ||
      data.regions.length === 0
    ) {
      return null;
    }

    const parsed: VectorMapDefinition = {
      key: data.key,
      title: data.title,
      viewBox: data.viewBox,
      regions: data.regions.filter(
        (r): r is SvgRegionPath =>
          typeof r?.id === "string" &&
          typeof r?.code === "string" &&
          typeof r?.label === "string" &&
          typeof r?.d === "string" &&
          typeof r?.cx === "number" &&
          typeof r?.cy === "number"
      ),
    };

    if (parsed.regions.length === 0) return null;
    dynamicSvgMapCache.set(normalized, parsed);
    return parsed;
  } catch {
    return null;
  }
}

function escapeXml(value: string): string {
  return value
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;")
    .replace(/'/g, "&apos;");
}

/**
 * Gera um Card de Domínio vetorial SVG autossuficiente (Fase 3 — exportação opcional).
 * Zero Canvas 2D, zero bibliotecas externas.
 */
export function buildShareableDominioCardSvg(params: {
  mapDef: VectorMapDefinition;
  regions: readonly {
    region_key: string;
    svg_region_id: string | null;
    leader: { vulgo: string; accent_color: string } | null;
    dominance_pct?: number;
    is_tied?: boolean;
    intensity_level: "inactive" | "contested" | "leading" | "consolidated";
  }[];
  month: string;
  mode: "dominio" | "fog_of_war";
  unlockedIds: ReadonlySet<string>;
  topLeaderLabel?: string | null;
  territorialTotal: number;
}): string {
  const { mapDef, regions, month, mode, unlockedIds, topLeaderLabel, territorialTotal } = params;
  const byId = new Map<string, (typeof regions)[number]>();
  for (const r of regions) {
    if (r.svg_region_id) byId.set(r.svg_region_id, r);
    byId.set(r.region_key, r);
  }

  const resolveOpacity = (region: (typeof regions)[number]): number => {
    if (typeof region.dominance_pct === "number" && region.dominance_pct > 0) {
      return computeDominioFillOpacity(region.dominance_pct);
    }
    if (region.intensity_level === "consolidated") return 0.85;
    if (region.intensity_level === "leading") return 0.55;
    if (region.intensity_level === "contested") return 0.3;
    return 1;
  };

  const pathsXml = mapDef.regions
    .map((p) => {
      const summary = byId.get(p.id);
      const isUnlocked =
        unlockedIds.has(p.id) || (summary !== undefined && unlockedIds.has(summary.region_key));
      let fill = "#16161B";
      let fillOpacity = 1;
      let stroke = "rgba(255,255,255,0.16)";
      let strokeOpacity = 1;

      if (mode === "fog_of_war") {
        if (isUnlocked) {
          fill = "#D0BD65";
          fillOpacity = 0.85;
          stroke = "#FFFFFF";
        } else {
          fill = "#121216";
          stroke = "rgba(255,255,255,0.08)";
        }
      } else if (summary?.is_tied) {
        fill = "#16161B";
        fillOpacity = 1;
        stroke = "#a3a3a3";
        strokeOpacity = 0.9;
      } else if (summary?.leader) {
        fill = summary.leader.accent_color;
        fillOpacity = resolveOpacity(summary);
        stroke = summary.leader.accent_color;
        strokeOpacity = 0.9;
      }

      return `<path d="${escapeXml(p.d)}" fill="${escapeXml(fill)}" fill-opacity="${fillOpacity}" stroke="${escapeXml(stroke)}" stroke-opacity="${strokeOpacity}" stroke-width="1.15" />`;
    })
    .join("\n      ");

  const subtitle =
    mode === "fog_of_war"
      ? `MEU MAPA · NÉVOA DE GUERRA · TEMPORADA ${month}`
      : `MORAL NO TERRITÓRIO · TEMPORADA ${month}`;

  const activeRegionsCount = regions.filter(
    (r) => r.leader !== null || r.is_tied
  ).length;

  const footerMeta = topLeaderLabel
    ? `LÍDER: ${topLeaderLabel} · MORAL EM CIRCULAÇÃO (%)`
    : activeRegionsCount > 0 || territorialTotal > 0
      ? `MORAL EM CIRCULAÇÃO (%) · ${activeRegionsCount} REGIÕES ATIVAS`
      : `MORAL EM CIRCULAÇÃO (%)`;

  return [
    `<svg xmlns="http://www.w3.org/2000/svg" width="960" height="1200" viewBox="0 0 960 1200">`,
    `  <rect width="960" height="1200" fill="#09090B" />`,
    `  <rect x="36" y="36" width="888" height="1128" rx="24" fill="#111113" stroke="rgba(255,255,255,0.10)" />`,
    `  <text x="72" y="102" fill="#D0BD65" font-family="ui-monospace, monospace" font-size="16" letter-spacing="3">${escapeXml(subtitle)}</text>`,
    `  <text x="72" y="156" fill="#F5F5F7" font-family="Georgia, serif" font-size="40">${escapeXml(mapDef.title)}</text>`,
    `  <svg x="72" y="200" width="816" height="780" viewBox="${escapeXml(mapDef.viewBox)}" preserveAspectRatio="xMidYMid meet">`,
    `      ${pathsXml}`,
    `  </svg>`,
    `  <line x1="72" y1="1030" x2="888" y2="1030" stroke="rgba(255,255,255,0.10)" />`,
    `  <text x="72" y="1078" fill="#F5F5F7" font-family="ui-monospace, monospace" font-size="18">${escapeXml(footerMeta)}</text>`,
    `  <text x="72" y="1120" fill="#8E8E93" font-family="ui-monospace, monospace" font-size="14" letter-spacing="2">RUÍDO · PROPAGAÇÃO ARTÍSTICA TERRITORIAL</text>`,
    `</svg>`,
  ].join("\n");
}
