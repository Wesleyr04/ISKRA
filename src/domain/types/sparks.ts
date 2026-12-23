import type { LocationScope } from "./dominio";

export const MAX_SPARKS_PER_VISITOR = 10 as const;

export interface ArtworkSparkSummary {
  readonly total_sparks: number;
  readonly unique_visitors: number;
  readonly recent_sparks: number;
  readonly by_level?: {
    readonly 1: number;
    readonly 2: number;
    readonly 3: number;
  };
}

export const EMPTY_ARTWORK_SPARK_SUMMARY: ArtworkSparkSummary = {
  total_sparks: 0,
  unique_visitors: 0,
  recent_sparks: 0,
  by_level: { 1: 0, 2: 0, 3: 0 },
};

export interface ArtworkSparkRecord {
  readonly id: string;
  readonly artwork_id: string;
  readonly visitor_hash: string;
  readonly spark_count: number;
  readonly created_at: string;
  readonly updated_at: string;
}

export interface AtomicSparkMutationResult {
  readonly visitorCount: number;
  readonly appliedDelta: number;
  readonly maxPerVisitor: number;
  readonly sparksCount: number;
  readonly moral: number;
}

export interface ArtworkIgnitionStateDTO {
  readonly ok: true;
  readonly artworkId: string;
  readonly slug: string;
  readonly vulgoSlug?: string;
  readonly visitorCount: number;
  readonly maxPerVisitor: number;
  readonly appliedDelta: number;
  readonly sparksCount: number;
  readonly moral: number;
  readonly uniqueVisitors: number;
}

/** Mantido para compatibilidade com o fluxo de passe QR em `/api/qr/[code]/interaction`. */
export interface SparkPassPayload {
  readonly artwork_id: string;
  readonly qr_scan_id: string | null;
  readonly visitor_hash: string;
  readonly has_gps_verified: boolean;
  readonly location_scope: LocationScope;
  readonly iat: number;
  readonly exp: number;
}
