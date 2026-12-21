import crypto from "node:crypto";
import type { LocationScope } from "@/domain/types/dominio";
import {
  EMPTY_ARTWORK_SPARK_SUMMARY,
  type ActiveSparkLevel,
  type ArtworkSparkRecord,
  type ArtworkSparkSummary,
  type SparkLevel,
} from "@/domain/types/sparks";
import type { RateLimitCheckResult } from "@/repositories/contracts/circulation.repository";
import type {
  SparkArtworkLookup,
  SparksRepository,
} from "@/repositories/contracts/sparks.repository";

const RECENT_WINDOW_MS = 7 * 24 * 60 * 60 * 1000;

export function aggregateSparkRows(
  rows: readonly Pick<ArtworkSparkRecord, "spark_level" | "updated_at">[],
  now = new Date()
): ArtworkSparkSummary {
  if (rows.length === 0) return EMPTY_ARTWORK_SPARK_SUMMARY;

  let totalSparks = 0;
  let recentSparks = 0;
  let level1 = 0;
  let level2 = 0;
  let level3 = 0;
  const recentCutoffMs = now.getTime() - RECENT_WINDOW_MS;

  for (const row of rows) {
    totalSparks += row.spark_level;
    if (row.spark_level === 1) level1 += 1;
    else if (row.spark_level === 2) level2 += 1;
    else if (row.spark_level === 3) level3 += 1;

    const updatedMs = Date.parse(row.updated_at);
    if (Number.isFinite(updatedMs) && updatedMs >= recentCutoffMs) {
      recentSparks += row.spark_level;
    }
  }

  return {
    total_sparks: totalSparks,
    unique_visitors: rows.length,
    recent_sparks: recentSparks,
    by_level: { 1: level1, 2: level2, 3: level3 },
  };
}

export class InMemorySparksRepository implements SparksRepository {
  /** Key: `${artworkId}:${visitorHash}` (reflete UNIQUE(artwork_id, visitor_hash)) */
  readonly sparks = new Map<string, ArtworkSparkRecord>();
  readonly artworks = new Map<string, SparkArtworkLookup>();
  private readonly rateLimits = new Map<
    string,
    { count: number; resetAtMs: number }
  >();

  constructor(initialArtworks: readonly SparkArtworkLookup[] = []) {
    for (const art of initialArtworks) {
      this.artworks.set(art.slug, art);
    }
  }

  async findPublishedArtworkBySlug(
    slug: string
  ): Promise<SparkArtworkLookup | null> {
    const found = this.artworks.get(slug);
    if (!found || found.status !== "published") return null;
    return found;
  }

  async upsertArtworkSpark(params: {
    readonly artworkId: string;
    readonly qrScanId: string | null;
    readonly visitorHash: string;
    readonly sparkLevel: ActiveSparkLevel;
    readonly hasGpsVerified: boolean;
    readonly locationScope: LocationScope | null;
    readonly seasonMonth: string;
    readonly now?: Date;
  }): Promise<void> {
    const key = `${params.artworkId}:${params.visitorHash}`;
    const existing = this.sparks.get(key);
    const nowIso = (params.now ?? new Date()).toISOString();

    this.sparks.set(key, {
      id: existing?.id ?? crypto.randomUUID(),
      artwork_id: params.artworkId,
      qr_scan_id: params.qrScanId ?? existing?.qr_scan_id ?? null,
      spark_level: params.sparkLevel,
      visitor_hash: params.visitorHash,
      has_gps_verified: params.hasGpsVerified,
      location_scope: params.locationScope,
      season_month: params.seasonMonth,
      created_at: existing?.created_at ?? nowIso,
      updated_at: nowIso,
    });
  }

  async deleteArtworkSpark(params: {
    readonly artworkId: string;
    readonly visitorHash: string;
  }): Promise<void> {
    this.sparks.delete(`${params.artworkId}:${params.visitorHash}`);
  }

  async getVisitorSparkLevel(params: {
    readonly artworkId: string;
    readonly visitorHash: string;
  }): Promise<SparkLevel> {
    const row = this.sparks.get(`${params.artworkId}:${params.visitorHash}`);
    return row ? row.spark_level : 0;
  }

  async getArtworkSparkSummary(
    artworkId: string,
    now = new Date()
  ): Promise<ArtworkSparkSummary> {
    const matching = Array.from(this.sparks.values()).filter(
      (r) => r.artwork_id === artworkId
    );
    return aggregateSparkRows(matching, now);
  }

  async getSparkSummariesByArtworkIds(
    artworkIds: readonly string[],
    now = new Date()
  ): Promise<Map<string, ArtworkSparkSummary>> {
    const map = new Map<string, ArtworkSparkSummary>();
    for (const id of artworkIds) {
      map.set(id, await this.getArtworkSparkSummary(id, now));
    }
    return map;
  }

  async consumeRateLimit(
    scope: string,
    bucketKey: string,
    windowSeconds: number,
    maxRequests: number
  ): Promise<RateLimitCheckResult> {
    const key = `${scope}:${bucketKey}`;
    const nowMs = Date.now();
    const cur = this.rateLimits.get(key);
    if (!cur || cur.resetAtMs <= nowMs) {
      this.rateLimits.set(key, {
        count: 1,
        resetAtMs: nowMs + windowSeconds * 1000,
      });
      return { allowed: true, currentCount: 1, retryAfterSeconds: 0 };
    }
    cur.count += 1;
    if (cur.count > maxRequests) {
      return {
        allowed: false,
        currentCount: cur.count,
        retryAfterSeconds: Math.max(1, Math.ceil((cur.resetAtMs - nowMs) / 1000)),
      };
    }
    return { allowed: true, currentCount: cur.count, retryAfterSeconds: 0 };
  }
}
