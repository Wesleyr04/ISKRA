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
 * Camada 1 — Mapa Nacional do Brasil em SVG vetorial leve contendo todas as 27 UFs
 * (26 estados + DF), sem dependências externas nem APIs pagas (Seção 6.11).
 * Geometria poligonal limpa em cartograma topológico brasileiro (viewBox 0 0 600 620).
 */
export const BRAZIL_NATIONAL_SVG_MAP: VectorMapDefinition = {
  key: "br",
  title: "Brasil — 27 Unidades Federativas",
  viewBox: "0 0 600 620",
  regions: [
    // Norte
    { id: "RR", code: "RR", label: "Roraima", d: "M172,22 L238,22 L252,78 L212,110 L166,86 Z", cx: 208, cy: 66 },
    { id: "AP", code: "AP", label: "Amapá", d: "M314,38 L368,38 L384,96 L336,118 L308,82 Z", cx: 344, cy: 78 },
    { id: "AM", code: "AM", label: "Amazonas", d: "M58,86 L166,86 L212,110 L254,112 L254,220 L132,228 L52,188 Z", cx: 152, cy: 162 },
    { id: "PA", code: "PA", label: "Pará", d: "M254,96 L308,82 L336,118 L392,118 L396,232 L254,228 Z", cx: 326, cy: 168 },
    { id: "AC", code: "AC", label: "Acre", d: "M34,202 L126,226 L124,264 L38,248 Z", cx: 82, cy: 236 },
    { id: "RO", code: "RO", label: "Rondônia", d: "M128,228 L206,228 L212,292 L134,288 Z", cx: 170, cy: 260 },
    { id: "TO", code: "TO", label: "Tocantins", d: "M348,232 L404,232 L412,324 L350,324 Z", cx: 380, cy: 278 },
    // Nordeste
    { id: "MA", code: "MA", label: "Maranhão", d: "M394,132 L456,132 L462,232 L396,232 Z", cx: 428, cy: 184 },
    { id: "PI", code: "PI", label: "Piauí", d: "M458,158 L502,166 L486,258 L410,256 L414,232 L462,232 Z", cx: 462, cy: 214 },
    { id: "CE", code: "CE", label: "Ceará", d: "M502,150 L554,160 L548,214 L496,214 Z", cx: 525, cy: 184 },
    { id: "RN", code: "RN", label: "Rio Grande do Norte", d: "M554,174 L594,180 L592,208 L548,208 Z", cx: 572, cy: 193 },
    { id: "PB", code: "PB", label: "Paraíba", d: "M548,208 L594,208 L592,232 L544,232 Z", cx: 570, cy: 221 },
    { id: "PE", code: "PE", label: "Pernambuco", d: "M500,224 L592,232 L586,256 L496,252 Z", cx: 546, cy: 242 },
    { id: "AL", code: "AL", label: "Alagoas", d: "M544,254 L586,256 L576,276 L540,274 Z", cx: 562, cy: 266 },
    { id: "SE", code: "SE", label: "Sergipe", d: "M534,274 L574,276 L562,298 L530,296 Z", cx: 551, cy: 286 },
    { id: "BA", code: "BA", label: "Bahia", d: "M412,256 L538,256 L530,296 L556,304 L518,376 L416,368 Z", cx: 472, cy: 316 },
    // Centro-Oeste
    { id: "MT", code: "MT", label: "Mato Grosso", d: "M212,228 L348,232 L348,354 L224,354 L212,292 Z", cx: 282, cy: 294 },
    { id: "GO", code: "GO", label: "Goiás", d: "M348,324 L416,324 L416,408 L342,408 Z", cx: 378, cy: 372 },
    { id: "DF", code: "DF", label: "Distrito Federal", d: "M388,348 L412,348 L412,368 L388,368 Z", cx: 400, cy: 358 },
    { id: "MS", code: "MS", label: "Mato Grosso do Sul", d: "M236,356 L342,356 L342,444 L244,444 Z", cx: 292, cy: 402 },
    // Sudeste
    { id: "MG", code: "MG", label: "Minas Gerais", d: "M416,368 L518,376 L512,444 L408,452 L408,408 Z", cx: 460, cy: 412 },
    { id: "ES", code: "ES", label: "Espírito Santo", d: "M518,392 L552,398 L544,444 L512,444 Z", cx: 532, cy: 420 },
    { id: "RJ", code: "RJ", label: "Rio de Janeiro", d: "M466,448 L538,444 L530,476 L462,476 Z", cx: 498, cy: 462 },
    { id: "SP", code: "SP", label: "São Paulo", d: "M342,418 L416,416 L466,448 L462,482 L352,484 Z", cx: 404, cy: 454 },
    // Sul
    { id: "PR", code: "PR", label: "Paraná", d: "M298,448 L392,484 L388,524 L296,518 Z", cx: 344, cy: 494 },
    { id: "SC", code: "SC", label: "Santa Catarina", d: "M304,518 L390,524 L384,556 L306,552 Z", cx: 348, cy: 538 },
    { id: "RS", code: "RS", label: "Rio Grande do Sul", d: "M256,552 L382,556 L352,612 L274,606 Z", cx: 318, cy: 582 },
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
      : `DOMÍNIO TERRITORIAL · TEMPORADA ${month}`;

  const footerMeta = topLeaderLabel
    ? `LÍDER: ${topLeaderLabel} · FORÇA TERRITORIAL: ${territorialTotal}`
    : `FORÇA TERRITORIAL VERIFICADA: ${territorialTotal}`;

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
