export interface VulgoColorOption {
  readonly hex: string;
  readonly label: string;
}

/**
 * Paleta curada oficial de 12 cores vibrantes com alto contraste sobre `#0b0b0b`.
 * Validada no backend e no banco de dados (impede cores escuras ou ilegíveis).
 */
export const VULGO_COLOR_PALETTE: readonly VulgoColorOption[] = [
  { hex: "#d9483b", label: "Vermelho Iskra" },
  { hex: "#22c55e", label: "Verde" },
  { hex: "#a855f7", label: "Roxo" },
  { hex: "#eab308", label: "Amarelo" },
  { hex: "#06b6d4", label: "Ciano" },
  { hex: "#f97316", label: "Laranja" },
  { hex: "#ec4899", label: "Rosa" },
  { hex: "#3b82f6", label: "Azul Elétrico" },
  { hex: "#84cc16", label: "Lima" },
  { hex: "#14b8a6", label: "Turquesa" },
  { hex: "#6366f1", label: "Índigo" },
  { hex: "#fb7185", label: "Coral" },
] as const;

export const DEFAULT_VULGO_COLOR = "#d9483b" as const;

export const ALLOWED_VULGO_COLOR_HEXES: readonly string[] =
  VULGO_COLOR_PALETTE.map((c) => c.hex);

const ALLOWED_SET = new Set<string>(ALLOWED_VULGO_COLOR_HEXES);

export function normalizeVulgoColor(
  raw: string | null | undefined
): string | null {
  if (!raw) return null;
  const normalized = raw.trim().toLowerCase();
  return ALLOWED_SET.has(normalized) ? normalized : null;
}

export function isAllowedVulgoColor(raw: string | null | undefined): boolean {
  return normalizeVulgoColor(raw) !== null;
}

export function deriveCuratedVulgoColor(vulgoSlug: string): string {
  const clean = vulgoSlug.trim().toLowerCase();
  if (!clean) return DEFAULT_VULGO_COLOR;
  let hash = 2166136261;
  for (let i = 0; i < clean.length; i++) {
    hash ^= clean.charCodeAt(i);
    hash = Math.imul(hash, 16777619);
  }
  const idx = (hash >>> 0) % VULGO_COLOR_PALETTE.length;
  return VULGO_COLOR_PALETTE[idx]?.hex ?? DEFAULT_VULGO_COLOR;
}

export function resolveSafeVulgoColor(
  raw: string | null | undefined,
  vulgoSlug?: string
): string {
  const valid = normalizeVulgoColor(raw);
  if (valid) return valid;
  if (vulgoSlug) return deriveCuratedVulgoColor(vulgoSlug);
  return DEFAULT_VULGO_COLOR;
}

/**
 * Calcula a opacidade de preenchimento territorial no mapa SVG proporcionalmente
 * à % do líder naquela região, escalada entre `0.20` (domínio inicial) e `0.85`
 * (domínio consolidado).
 */
export function computeDominioFillOpacity(dominancePct: number): number {
  if (!Number.isFinite(dominancePct) || dominancePct <= 0) return 0.2;
  const clamped = Math.min(100, Math.max(0, dominancePct));
  return Number((0.2 + (clamped / 100) * 0.65).toFixed(3));
}
