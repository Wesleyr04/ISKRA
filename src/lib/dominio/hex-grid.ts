/**
 * Grade espacial hexagonal determinística (equivalente à resolução H3 7/8,
 * raio ~750 m) para quantização imediata Privacy-by-Design (LGPD).
 *
 * - Converte `(lat, lng)` em índice opaco `hx8:<q>:<r>` em memória no backend
 *   e descarta imediatamente as coordenadas precisas do visitante;
 * - Zero armazenamento de latitude/longitude exatas de usuários;
 * - Reconstrói no frontend apenas o polígono agregado de 6 vértices da célula (~750 m).
 */

export const HEX_CELL_RADIUS_METERS = 750;
const EARTH_RADIUS_M = 6_378_137;
const SQRT3 = Math.sqrt(3);

/**
 * Bounds oficiais do território brasileiro (rejeita `0,0`, `NaN` e coordenadas fora do suporte).
 */
export const BRAZIL_BOUNDS = {
  minLat: -34.0,
  maxLat: 5.5,
  minLng: -74.5,
  maxLng: -34.0,
} as const;

export const HEX_CELL_ID_REGEX = /^hx8:-?\d{1,7}:-?\d{1,7}$/;

export function isValidHexCellId(raw: string | null | undefined): raw is string {
  return typeof raw === "string" && HEX_CELL_ID_REGEX.test(raw.trim());
}

/**
 * Validação estrita server-side de bounds geográficos:
 * rejeita `NaN`, `Infinity`, `(0, 0)` e coordenadas fora do território brasileiro.
 */
export function isWithinSupportedTerritoryBounds(
  lat: number,
  lng: number
): boolean {
  if (!Number.isFinite(lat) || !Number.isFinite(lng)) return false;
  if (Math.abs(lat) < 0.0001 && Math.abs(lng) < 0.0001) return false;
  return (
    lat >= BRAZIL_BOUNDS.minLat &&
    lat <= BRAZIL_BOUNDS.maxLat &&
    lng >= BRAZIL_BOUNDS.minLng &&
    lng <= BRAZIL_BOUNDS.maxLng
  );
}

function latLngToMercatorMeters(lat: number, lng: number): [number, number] {
  const clampedLat = Math.max(-85.05112878, Math.min(85.05112878, lat));
  const x = (lng * Math.PI * EARTH_RADIUS_M) / 180;
  const latRad = (clampedLat * Math.PI) / 180;
  const y = EARTH_RADIUS_M * Math.log(Math.tan(Math.PI / 4 + latRad / 2));
  return [x, y];
}

function mercatorMetersToLatLng(x: number, y: number): [number, number] {
  const lng = (x / EARTH_RADIUS_M) * (180 / Math.PI);
  const lat =
    (2 * Math.atan(Math.exp(y / EARTH_RADIUS_M)) - Math.PI / 2) *
    (180 / Math.PI);
  return [lat, lng];
}

function cubeRound(fracQ: number, fracR: number): [number, number] {
  const fracS = -fracQ - fracR;
  let q = Math.round(fracQ);
  let r = Math.round(fracR);
  const s = Math.round(fracS);

  const qDiff = Math.abs(q - fracQ);
  const rDiff = Math.abs(r - fracR);
  const sDiff = Math.abs(s - fracS);

  if (qDiff > rDiff && qDiff > sDiff) {
    q = -r - s;
  } else if (rDiff > sDiff) {
    r = -q - s;
  }
  return [q, r];
}

/**
 * Quantiza `(lat, lng)` imediatamente em um índice hexagonal agregado `hx8:<q>:<r>`
 * (~750 m de raio) e retorna `null` se o ponto estiver fora dos limites válidos.
 */
export function quantizePointToHexCell(
  lat: number,
  lng: number
): string | null {
  if (!isWithinSupportedTerritoryBounds(lat, lng)) return null;
  const [mx, my] = latLngToMercatorMeters(lat, lng);
  const size = HEX_CELL_RADIUS_METERS;
  // Flat-top axial coordinates
  const fracQ = ((2 / 3) * mx) / size;
  const fracR = ((-1 / 3) * mx + (SQRT3 / 3) * my) / size;
  const [q, r] = cubeRound(fracQ, fracR);
  return `hx8:${q}:${r}`;
}

function parseHexCellAxial(cellId: string): [number, number] | null {
  if (!isValidHexCellId(cellId)) return null;
  const parts = cellId.trim().split(":");
  const q = Number(parts[1]);
  const r = Number(parts[2]);
  if (!Number.isInteger(q) || !Number.isInteger(r)) return null;
  return [q, r];
}

/**
 * Retorna o centro aproximado `[lat, lng]` da célula hexagonal agregada (~750 m)
 * apenas para enquadramento visual do polígono no mapa.
 */
export function hexCellToCenterLatLng(
  cellId: string
): [number, number] | null {
  const parsed = parseHexCellAxial(cellId);
  if (!parsed) return null;
  const [q, r] = parsed;
  const size = HEX_CELL_RADIUS_METERS;
  const cx = size * (1.5 * q);
  const cy = size * ((SQRT3 / 2) * q + SQRT3 * r);
  return mercatorMetersToLatLng(cx, cy);
}

/**
 * Reconstrói os 6 vértices `[lat, lng]` do hexágono para renderização vetorial
 * no mapa escuro minimalista (Leaflet).
 */
export function hexCellToPolygonLatLngs(
  cellId: string
): Array<[number, number]> | null {
  const parsed = parseHexCellAxial(cellId);
  if (!parsed) return null;
  const [q, r] = parsed;
  const size = HEX_CELL_RADIUS_METERS;
  const cx = size * (1.5 * q);
  const cy = size * ((SQRT3 / 2) * q + SQRT3 * r);

  const vertices: Array<[number, number]> = [];
  for (let i = 0; i < 6; i++) {
    const angleRad = (Math.PI / 180) * (60 * i);
    const vx = cx + size * Math.cos(angleRad);
    const vy = cy + size * Math.sin(angleRad);
    vertices.push(mercatorMetersToLatLng(vx, vy));
  }
  return vertices;
}

export interface CityGeoReference {
  readonly state_code: string;
  readonly city_slug: string;
  readonly city_name: string;
  readonly lat: number;
  readonly lng: number;
}

/**
 * Catálogo público de centróides municipais (27 capitais + cidades de referência SP).
 * Metadados geográficos públicos de municípios — nunca coordenadas de usuários.
 */
export const BRAZIL_REFERENCE_CITIES: readonly CityGeoReference[] = [
  // 27 Capitais do Brasil
  { state_code: "AC", city_slug: "rio-branco", city_name: "Rio Branco", lat: -9.9754, lng: -67.8249 },
  { state_code: "AL", city_slug: "maceio", city_name: "Maceió", lat: -9.6498, lng: -35.7089 },
  { state_code: "AP", city_slug: "macapa", city_name: "Macapá", lat: 0.0349, lng: -51.0694 },
  { state_code: "AM", city_slug: "manaus", city_name: "Manaus", lat: -3.119, lng: -60.0217 },
  { state_code: "BA", city_slug: "salvador", city_name: "Salvador", lat: -12.9714, lng: -38.5014 },
  { state_code: "CE", city_slug: "fortaleza", city_name: "Fortaleza", lat: -3.7319, lng: -38.5267 },
  { state_code: "DF", city_slug: "brasilia", city_name: "Brasília", lat: -15.7975, lng: -47.8919 },
  { state_code: "ES", city_slug: "vitoria", city_name: "Vitória", lat: -20.3155, lng: -40.3128 },
  { state_code: "GO", city_slug: "goiania", city_name: "Goiânia", lat: -16.6869, lng: -49.2648 },
  { state_code: "MA", city_slug: "sao-luis", city_name: "São Luís", lat: -2.5307, lng: -44.3068 },
  { state_code: "MT", city_slug: "cuiaba", city_name: "Cuiabá", lat: -15.6014, lng: -56.0979 },
  { state_code: "MS", city_slug: "campo-grande", city_name: "Campo Grande", lat: -20.4697, lng: -54.6201 },
  { state_code: "MG", city_slug: "belo-horizonte", city_name: "Belo Horizonte", lat: -19.9167, lng: -43.9345 },
  { state_code: "PA", city_slug: "belem", city_name: "Belém", lat: -1.4558, lng: -48.4902 },
  { state_code: "PB", city_slug: "joao-pessoa", city_name: "João Pessoa", lat: -7.1195, lng: -34.845 },
  { state_code: "PR", city_slug: "curitiba", city_name: "Curitiba", lat: -25.4284, lng: -49.2733 },
  { state_code: "PE", city_slug: "recife", city_name: "Recife", lat: -8.0476, lng: -34.877 },
  { state_code: "PI", city_slug: "teresina", city_name: "Teresina", lat: -5.0892, lng: -42.8019 },
  { state_code: "RJ", city_slug: "rio-de-janeiro", city_name: "Rio de Janeiro", lat: -22.9068, lng: -43.1729 },
  { state_code: "RN", city_slug: "natal", city_name: "Natal", lat: -5.7945, lng: -35.211 },
  { state_code: "RS", city_slug: "porto-alegre", city_name: "Porto Alegre", lat: -30.0346, lng: -51.2177 },
  { state_code: "RO", city_slug: "porto-velho", city_name: "Porto Velho", lat: -8.7612, lng: -63.9004 },
  { state_code: "RR", city_slug: "boa-vista", city_name: "Boa Vista", lat: 2.8235, lng: -60.6758 },
  { state_code: "SC", city_slug: "florianopolis", city_name: "Florianópolis", lat: -27.5954, lng: -48.548 },
  { state_code: "SP", city_slug: "sao-paulo", city_name: "São Paulo", lat: -23.5505, lng: -46.6333 },
  { state_code: "SE", city_slug: "aracaju", city_name: "Aracaju", lat: -10.9472, lng: -37.0731 },
  { state_code: "TO", city_slug: "palmas", city_name: "Palmas", lat: -10.2491, lng: -48.3243 },
  // Cidades prioritárias de SP
  { state_code: "SP", city_slug: "ribeirao-preto", city_name: "Ribeirão Preto", lat: -21.1775, lng: -47.8103 },
  { state_code: "SP", city_slug: "guaira", city_name: "Guaíra", lat: -20.3186, lng: -48.3114 },
  { state_code: "SP", city_slug: "barretos", city_name: "Barretos", lat: -20.5572, lng: -48.5678 },
  { state_code: "SP", city_slug: "colina", city_name: "Colina", lat: -20.7136, lng: -48.5411 },
  { state_code: "SP", city_slug: "franca", city_name: "Franca", lat: -20.5386, lng: -47.4008 },
  { state_code: "SP", city_slug: "santos", city_name: "Santos", lat: -23.9608, lng: -46.3336 },
  { state_code: "SP", city_slug: "santo-andre", city_name: "Santo André", lat: -23.6737, lng: -46.5432 },
  { state_code: "SP", city_slug: "campinas", city_name: "Campinas", lat: -22.9056, lng: -47.0608 },
  { state_code: "SP", city_slug: "sorocaba", city_name: "Sorocaba", lat: -23.5015, lng: -47.4526 },
  { state_code: "SP", city_slug: "sao-jose-dos-campos", city_name: "São José dos Campos", lat: -23.1896, lng: -45.8841 },
  { state_code: "SP", city_slug: "sao-jose-do-rio-preto", city_name: "São José do Rio Preto", lat: -20.8197, lng: -49.3794 },
  { state_code: "SP", city_slug: "bauru", city_name: "Bauru", lat: -22.3145, lng: -49.0587 },
  { state_code: "SP", city_slug: "piracicaba", city_name: "Piracicaba", lat: -22.7253, lng: -47.6492 },
  { state_code: "SP", city_slug: "jundiai", city_name: "Jundiaí", lat: -23.1857, lng: -46.8978 },
  { state_code: "SP", city_slug: "guarulhos", city_name: "Guarulhos", lat: -23.4543, lng: -46.5337 },
  { state_code: "SP", city_slug: "osasco", city_name: "Osasco", lat: -23.5325, lng: -46.7917 },
  { state_code: "SP", city_slug: "sao-bernardo-do-campo", city_name: "São Bernardo do Campo", lat: -23.6914, lng: -46.5646 },
  { state_code: "SP", city_slug: "sao-caetano-do-sul", city_name: "São Caetano do Sul", lat: -23.6229, lng: -46.5548 },
  { state_code: "SP", city_slug: "diadema", city_name: "Diadema", lat: -23.6813, lng: -46.6205 },
  { state_code: "SP", city_slug: "maua", city_name: "Mauá", lat: -23.6678, lng: -46.4614 },
  { state_code: "SP", city_slug: "taubate", city_name: "Taubaté", lat: -23.0204, lng: -45.5563 },
  { state_code: "SP", city_slug: "sao-sebastiao", city_name: "São Sebastião", lat: -23.8062, lng: -45.4017 },
  { state_code: "SP", city_slug: "ubatuba", city_name: "Ubatuba", lat: -23.4339, lng: -45.0838 },
] as const;

const CITY_CENTER_BY_KEY = new Map<string, { lat: number; lng: number }>(
  BRAZIL_REFERENCE_CITIES.map((c) => [
    `${c.state_code}:${c.city_slug}`,
    { lat: c.lat, lng: c.lng },
  ])
);

const STATE_FALLBACK_CENTER = new Map<string, { lat: number; lng: number }>(
  BRAZIL_REFERENCE_CITIES.slice(0, 27).map((c) => [
    c.state_code,
    { lat: c.lat, lng: c.lng },
  ])
);

/**
 * Resolve o centróide geográfico público de qualquer cidade conhecida ou,
 * como fallback limpo, o centro da UF correspondente.
 */
export function resolveFallbackCityCenter(
  stateCode: string | null | undefined,
  citySlug: string | null | undefined
): { lat: number; lng: number } {
  const uf = (stateCode ?? "").trim().toUpperCase();
  const slug = (citySlug ?? "").trim().toLowerCase();
  const exact = CITY_CENTER_BY_KEY.get(`${uf}:${slug}`);
  if (exact) return exact;
  const byState = STATE_FALLBACK_CENTER.get(uf);
  if (byState) return byState;
  return { lat: -15.7975, lng: -47.8919 }; // Centro geográfico aproximado (Brasília)
}
