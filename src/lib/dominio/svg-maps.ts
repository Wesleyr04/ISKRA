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
 * Camada 1 — Mapa Nacional do Brasil em SVG vetorial leve baseado nos contornos
 * geográficos reais simplificados das 27 UFs (26 estados + DF, projeção limpa em viewBox 0 0 600 620).
 * Zero APIs pagas, zero dependências pesadas, bundle mínimo para mobile.
 */
export const BRAZIL_NATIONAL_SVG_MAP: VectorMapDefinition = {
  key: "br",
  title: "Brasil — 27 Unidades Federativas",
  viewBox: "0 0 600 620",
  regions: [
    // Norte
    {
      id: "RR",
      code: "RR",
      label: "Roraima",
      d: "M162,48 L184,30 L214,22 L236,36 L248,68 L234,98 L212,118 L188,108 L174,88 L158,72 Z",
      cx: 204,
      cy: 68,
    },
    {
      id: "AP",
      code: "AP",
      label: "Amapá",
      d: "M310,64 L334,46 L354,54 L366,80 L358,108 L338,124 L318,112 L306,88 Z",
      cx: 336,
      cy: 86,
    },
    {
      id: "AM",
      code: "AM",
      label: "Amazonas",
      d: "M38,166 L64,122 L106,96 L158,72 L174,88 L188,108 L212,118 L244,124 L256,146 L252,186 L236,216 L202,222 L176,216 L146,218 L118,228 L88,214 L54,202 Z",
      cx: 152,
      cy: 162,
    },
    {
      id: "PA",
      code: "PA",
      label: "Pará",
      d: "M244,124 L274,104 L306,88 L318,112 L338,124 L374,116 L396,132 L386,164 L394,198 L384,236 L352,248 L302,246 L262,238 L236,216 L252,186 L256,146 Z",
      cx: 318,
      cy: 184,
    },
    {
      id: "AC",
      code: "AC",
      label: "Acre",
      d: "M30,204 L54,202 L88,214 L118,228 L126,248 L96,256 L62,244 L36,226 Z",
      cx: 82,
      cy: 231,
    },
    {
      id: "RO",
      code: "RO",
      label: "Rondônia",
      d: "M126,228 L156,218 L194,222 L208,244 L214,274 L194,296 L160,292 L134,274 L124,248 Z",
      cx: 168,
      cy: 258,
    },
    {
      id: "TO",
      code: "TO",
      label: "Tocantins",
      d: "M352,248 L384,236 L398,214 L412,232 L408,274 L416,312 L396,336 L362,334 L350,302 L348,266 Z",
      cx: 382,
      cy: 286,
    },
    // Nordeste
    {
      id: "MA",
      code: "MA",
      label: "Maranhão",
      d: "M396,132 L434,136 L464,154 L454,186 L444,218 L428,246 L412,232 L398,214 L386,164 Z",
      cx: 426,
      cy: 184,
    },
    {
      id: "PI",
      code: "PI",
      label: "Piauí",
      d: "M464,154 L488,162 L496,192 L488,224 L472,256 L442,268 L412,258 L428,246 L444,218 L454,186 Z",
      cx: 462,
      cy: 218,
    },
    {
      id: "CE",
      code: "CE",
      label: "Ceará",
      d: "M488,162 L524,158 L548,176 L544,212 L522,226 L496,218 L496,192 Z",
      cx: 520,
      cy: 192,
    },
    {
      id: "RN",
      code: "RN",
      label: "Rio Grande do Norte",
      d: "M548,176 L582,184 L588,204 L568,212 L544,210 Z",
      cx: 566,
      cy: 195,
    },
    {
      id: "PB",
      code: "PB",
      label: "Paraíba",
      d: "M538,212 L586,208 L590,226 L562,232 L534,226 Z",
      cx: 564,
      cy: 220,
    },
    {
      id: "PE",
      code: "PE",
      label: "Pernambuco",
      d: "M492,228 L534,226 L562,232 L588,228 L584,248 L552,254 L518,248 L488,244 Z",
      cx: 540,
      cy: 240,
    },
    {
      id: "AL",
      code: "AL",
      label: "Alagoas",
      d: "M542,252 L580,250 L574,268 L546,272 L536,262 Z",
      cx: 558,
      cy: 261,
    },
    {
      id: "SE",
      code: "SE",
      label: "Sergipe",
      d: "M532,268 L566,268 L558,290 L534,290 L526,278 Z",
      cx: 546,
      cy: 280,
    },
    {
      id: "BA",
      code: "BA",
      label: "Bahia",
      d: "M412,258 L442,268 L472,256 L488,244 L518,248 L536,262 L526,278 L534,290 L552,294 L538,332 L522,368 L504,386 L478,376 L448,366 L418,354 L416,312 L408,274 Z",
      cx: 472,
      cy: 314,
    },
    // Centro-Oeste
    {
      id: "MT",
      code: "MT",
      label: "Mato Grosso",
      d: "M208,244 L236,216 L262,238 L302,246 L352,248 L348,266 L350,302 L346,342 L318,366 L266,368 L224,352 L206,312 L214,274 Z",
      cx: 280,
      cy: 306,
    },
    {
      id: "GO",
      code: "GO",
      label: "Goiás",
      d: "M350,302 L362,334 L396,336 L418,354 L414,394 L388,418 L354,414 L334,392 L346,342 Z",
      cx: 374,
      cy: 376,
    },
    {
      id: "DF",
      code: "DF",
      label: "Distrito Federal",
      d: "M386,356 L406,356 L406,370 L386,370 Z",
      cx: 396,
      cy: 363,
    },
    {
      id: "MS",
      code: "MS",
      label: "Mato Grosso do Sul",
      d: "M232,356 L266,368 L318,366 L334,392 L354,414 L336,442 L308,464 L276,466 L252,442 L242,404 Z",
      cx: 292,
      cy: 414,
    },
    // Sudeste
    {
      id: "MG",
      code: "MG",
      label: "Minas Gerais",
      d: "M418,354 L448,366 L478,376 L504,386 L506,418 L488,448 L454,458 L416,446 L388,418 L414,394 Z",
      cx: 452,
      cy: 408,
    },
    {
      id: "ES",
      code: "ES",
      label: "Espírito Santo",
      d: "M504,386 L526,396 L528,430 L508,448 L494,442 L506,418 Z",
      cx: 514,
      cy: 418,
    },
    {
      id: "RJ",
      code: "RJ",
      label: "Rio de Janeiro",
      d: "M454,458 L488,448 L508,448 L514,466 L488,478 L452,476 Z",
      cx: 484,
      cy: 464,
    },
    {
      id: "SP",
      code: "SP",
      label: "São Paulo",
      d: "M354,414 L388,418 L416,446 L454,458 L452,476 L418,490 L382,492 L352,474 L336,442 Z",
      cx: 392,
      cy: 458,
    },
    // Sul
    {
      id: "PR",
      code: "PR",
      label: "Paraná",
      d: "M308,464 L336,442 L352,474 L382,492 L392,512 L364,524 L318,518 L296,496 Z",
      cx: 344,
      cy: 494,
    },
    {
      id: "SC",
      code: "SC",
      label: "Santa Catarina",
      d: "M304,516 L318,518 L364,524 L384,522 L378,554 L352,558 L314,544 Z",
      cx: 348,
      cy: 538,
    },
    {
      id: "RS",
      code: "RS",
      label: "Rio Grande do Sul",
      d: "M282,542 L314,544 L352,558 L374,556 L360,584 L326,610 L294,598 L266,574 Z",
      cx: 320,
      cy: 576,
    },
  ],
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

  const opacityOf = (lvl: "inactive" | "contested" | "leading" | "consolidated") => {
    if (lvl === "consolidated") return 0.88;
    if (lvl === "leading") return 0.62;
    if (lvl === "contested") return 0.36;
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

      if (mode === "fog_of_war") {
        if (isUnlocked) {
          fill = "#D0BD65";
          fillOpacity = 0.85;
          stroke = "#FFFFFF";
        } else {
          fill = "#121216";
          stroke = "rgba(255,255,255,0.08)";
        }
      } else if (summary?.leader) {
        fill = summary.leader.accent_color;
        fillOpacity = opacityOf(summary.intensity_level);
        stroke = "rgba(255,255,255,0.28)";
      }

      return `<path d="${escapeXml(p.d)}" fill="${escapeXml(fill)}" fill-opacity="${fillOpacity}" stroke="${stroke}" stroke-width="1.1" />`;
    })
    .join("\n      ");

  const subtitle =
    mode === "fog_of_war"
      ? `MEU MAPA · NÉVOA DE GUERRA · TEMPORADA ${month}`
      : `MORAL NO TERRITÓRIO · TEMPORADA ${month}`;

  const footerMeta = topLeaderLabel
    ? `LÍDER: ${topLeaderLabel} · MORAL NO TERRITÓRIO: ${territorialTotal}`
    : `MORAL NO TERRITÓRIO VERIFICADA: ${territorialTotal}`;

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
    `  <text x="72" y="1120" fill="#8E8E93" font-family="ui-monospace, monospace" font-size="14" letter-spacing="2">ISKRA · CIRCULAÇÃO ARTÍSTICA TERRITORIAL</text>`,
    `</svg>`,
  ].join("\n");
}
