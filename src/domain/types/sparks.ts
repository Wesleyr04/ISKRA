import type { LocationScope } from "./dominio";

export type SparkLevel = 0 | 1 | 2 | 3;
export type ActiveSparkLevel = 1 | 2 | 3;

export interface ArtworkSparkSummary {
  readonly total_sparks: number;
  readonly unique_visitors: number;
  readonly recent_sparks: number;
  readonly by_level: {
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
  readonly qr_scan_id: string | null;
  readonly spark_level: ActiveSparkLevel;
  readonly visitor_hash: string;
  readonly has_gps_verified: boolean;
  readonly location_scope: LocationScope | null;
  readonly season_month: string;
  readonly created_at: string;
  readonly updated_at: string;
}

export interface SparkPassPayload {
  readonly artwork_id: string;
  readonly qr_scan_id: string | null;
  readonly visitor_hash: string;
  readonly has_gps_verified: boolean;
  readonly location_scope: LocationScope;
  readonly iat: number;
  readonly exp: number;
}

export interface ArtworkSparkStateDTO {
  readonly artwork_id: string;
  readonly slug: string;
  readonly summary: ArtworkSparkSummary;
  readonly can_spark: boolean;
  readonly viewer_spark_level: SparkLevel;
}
