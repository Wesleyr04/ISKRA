/**
 * Pesos oficiais e definitivos do cálculo interno de Moral (RUÍDO):
 *   pontos_moral = (acessos_qr * 10) + (obras_ativas * 3) + (interacoes * 0.5)
 *   moral_pct    = (pontos_moral_usuario / soma_total_pontos_moral) * 100
 *
 * A interface exibe exclusivamente `moral_pct` (%), nunca pontos brutos nem sub-métricas.
 */
export const MORAL_WEIGHT_QR_ACCESS = 10;
export const MORAL_WEIGHT_ACTIVE_ARTWORK = 3;
export const MORAL_WEIGHT_INTERACTION = 0.5;

export interface MoralFormulaInputs {
  readonly qrAccesses: number;
  readonly activeArtworks: number;
  readonly interactions: number;
}

export function roundMoralPoints(value: number): number {
  if (!Number.isFinite(value) || value <= 0) return 0;
  return Math.round(value * 100) / 100;
}

export function computeMoralPoints(input: MoralFormulaInputs): number {
  const qr = Math.max(0, Math.floor(input.qrAccesses));
  const artworks = Math.max(0, Math.floor(input.activeArtworks));
  const interactions = Math.max(0, Math.floor(input.interactions));
  return roundMoralPoints(
    qr * MORAL_WEIGHT_QR_ACCESS +
      artworks * MORAL_WEIGHT_ACTIVE_ARTWORK +
      interactions * MORAL_WEIGHT_INTERACTION
  );
}

export function computeMoralPercentage(
  userPoints: number,
  totalPoints: number
): number {
  if (!Number.isFinite(totalPoints) || totalPoints <= 0) return 0;
  if (!Number.isFinite(userPoints) || userPoints <= 0) return 0;
  return Math.round((userPoints / totalPoints) * 1000) / 10;
}
