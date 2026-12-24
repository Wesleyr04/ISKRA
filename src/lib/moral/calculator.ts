import type {
  InternalMoralBreakdown,
  ParticipantActivityEventRecord,
} from "@/domain/types/moral";

/**
 * Calcula o marco triangular inteiro n >= 0 para uma contagem bruta x >= 0 (v4.6 Seção 8.5):
 *
 *   T_n = n(n + 1) / 2  ->  0, 1, 3, 6, 10, 15, 21, 28, 36, 45, 55, 66, 78, 91, 105...
 *   n   = floor((-1 + sqrt(1 + 8x)) / 2)
 *
 * Usa ajuste inteiro exato contra T_n e T_{n+1} para garantir determinismo absoluto
 * nos limites exatos sem imprecisão de ponto flutuante.
 */
export function computeTriangularMilestone(rawCount: number): number {
  if (!Number.isFinite(rawCount) || rawCount <= 0) {
    return 0;
  }

  const x = Math.floor(rawCount);
  let n = Math.floor((-1 + Math.sqrt(1 + 8 * x)) / 2);

  while (((n + 1) * (n + 2)) / 2 <= x) {
    n += 1;
  }
  while (n > 0 && (n * (n + 1)) / 2 > x) {
    n -= 1;
  }

  return n;
}

/**
 * Fórmula oficial consolidada da Moral (v4.6 Seção 8.5):
 *
 *   Moral = 3 * n_P + 2 * n_C + 1 * n_R
 *
 * Onde:
 * - n_P = marco triangular do pilar Produção (`production_published`)
 * - n_C = marco triangular do pilar Circulação (`circulation_pin_created`)
 * - n_R = marco triangular do pilar Reconhecimento (`recognition_pin_received`)
 */
export function computeMoralBreakdown(counts: {
  readonly productionRaw: number;
  readonly circulationRaw: number;
  readonly recognitionRaw: number;
}): InternalMoralBreakdown {
  const production_raw = Math.max(0, Math.floor(counts.productionRaw));
  const circulation_raw = Math.max(0, Math.floor(counts.circulationRaw));
  const recognition_raw = Math.max(0, Math.floor(counts.recognitionRaw));

  const production_milestone = computeTriangularMilestone(production_raw);
  const circulation_milestone = computeTriangularMilestone(circulation_raw);
  const recognition_milestone = computeTriangularMilestone(recognition_raw);

  const moral =
    3 * production_milestone +
    2 * circulation_milestone +
    1 * recognition_milestone;

  return {
    production_raw,
    circulation_raw,
    recognition_raw,
    production_milestone,
    circulation_milestone,
    recognition_milestone,
    moral,
  };
}

/**
 * Reconcilia os três pilares e a Moral consolidada diretamente a partir do
 * livro-razão `participant_activity_events` (considerando apenas `valid === true`).
 */
export function reconcileMoralFromLedger(
  participantId: string,
  events: readonly ParticipantActivityEventRecord[]
): InternalMoralBreakdown {
  let productionRaw = 0;
  let circulationRaw = 0;
  let recognitionRaw = 0;

  for (const ev of events) {
    if (ev.participant_id !== participantId || !ev.valid) continue;
    if (ev.pillar === "production" && ev.event_type === "production_published") {
      productionRaw += 1;
    } else if (
      ev.pillar === "circulation" &&
      ev.event_type === "circulation_pin_created"
    ) {
      circulationRaw += 1;
    } else if (
      ev.pillar === "recognition" &&
      ev.event_type === "recognition_pin_received"
    ) {
      recognitionRaw += 1;
    }
  }

  return computeMoralBreakdown({
    productionRaw,
    circulationRaw,
    recognitionRaw,
  });
}
