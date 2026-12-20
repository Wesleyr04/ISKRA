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
