import crypto from "node:crypto";
import {
  EMPTY_ARTWORK_SPARK_SUMMARY,
  MAX_SPARKS_PER_VISITOR,
  type ArtworkSparkRecord,
  type ArtworkSparkSummary,
  type AtomicSparkMutationResult,
} from "@/domain/types/sparks";
import type { RateLimitCheckResult } from "@/repositories/contracts/circulation.repository";
import {
  SparksRepositoryNotFoundError,
  type ArtworkIgnitionSnapshot,
  type SparkArtworkLookup,
  type SparksRepository,
} from "@/repositories/contracts/sparks.repository";

const RECENT_WINDOW_MS = 7 * 24 * 60 * 60 * 1000;

export function aggregateSparkRows(
  rows: readonly Pick<ArtworkSparkRecord, "spark_count" | "updated_at">[],
  now = new Date()
): ArtworkSparkSummary {
  const positiveRows = rows.filter((r) => r.spark_count > 0);
  if (positiveRows.length === 0) return EMPTY_ARTWORK_SPARK_SUMMARY;

  let totalSparks = 0;
  let recentSparks = 0;
  const recentCutoffMs = now.getTime() - RECENT_WINDOW_MS;

  for (const row of positiveRows) {
    totalSparks += row.spark_count;
    const updatedMs = Date.parse(row.updated_at);
    if (Number.isFinite(updatedMs) && updatedMs >= recentCutoffMs) {
      recentSparks += row.spark_count;
    }
  }

  return {
    total_sparks: totalSparks,
    unique_visitors: positiveRows.length,
    recent_sparks: recentSparks,
  };
}

export class InMemorySparksRepository implements SparksRepository {
  /** Key: `${artworkId}:${visitorHash}` (reflete UNIQUE(artwork_id, visitor_hash)) */
  readonly sparks = new Map<string, ArtworkSparkRecord>();
  readonly artworksById = new Map<
    string,
    {
      id: string;
      slug: string;
      status: string;
      sparks_count: number;
      moral: number;
      vulgo_slug?: string;
    }
  >();
  private readonly rateLimits = new Map<
    string,
    { count: number; resetAtMs: number }
  >();

  constructor(
    initialArtworks: readonly (Pick<SparkArtworkLookup, "id" | "slug" | "status"> & {
      sparks_count?: number;
      moral?: number;
      vulgo_slug?: string;
    })[] = []
  ) {
    for (const art of initialArtworks) {
      this.artworksById.set(art.id, {
        id: art.id,
        slug: art.slug,
        status: art.status,
        sparks_count: art.sparks_count ?? 0,
        moral: art.moral ?? 0,
        vulgo_slug: art.vulgo_slug,
      });
    }
  }

  async findPublishedArtworkByIdOrSlug(
    identifier: string
  ): Promise<SparkArtworkLookup | null> {
    const byId = this.artworksById.get(identifier);
    if (byId && byId.status === "published") return { ...byId };

    for (const art of this.artworksById.values()) {
      if (art.slug === identifier && art.status === "published") {
        return { ...art };
      }
    }
    return null;
  }

  /**
   * Espelha exatamente a semântica transacional e monotônica da RPC PostgreSQL
   * `set_artwork_visitor_sparks(p_artwork_id, p_visitor_hash, p_target_count)`.
   */
  async setArtworkVisitorSparksAtomic(params: {
    readonly artworkId: string;
    readonly visitorHash: string;
    readonly targetCount: number;
    readonly now?: Date;
  }): Promise<AtomicSparkMutationResult> {
    const art = this.artworksById.get(params.artworkId);
    if (!art || art.status !== "published") {
      throw new SparksRepositoryNotFoundError("Obra não encontrada.");
    }

    const key = `${params.artworkId}:${params.visitorHash}`;
    const existing = this.sparks.get(key);
    const currentCount = existing?.spark_count ?? 0;

    const clampedTarget = Math.min(
      Math.max(Math.trunc(params.targetCount), 0),
      MAX_SPARKS_PER_VISITOR
    );
    const newCount = Math.max(currentCount, clampedTarget);
    const appliedDelta = newCount - currentCount;

    const nowIso = (params.now ?? new Date()).toISOString();
    if (!existing) {
      this.sparks.set(key, {
        id: crypto.randomUUID(),
        artwork_id: params.artworkId,
        visitor_hash: params.visitorHash,
        spark_count: newCount,
        created_at: nowIso,
        updated_at: nowIso,
      });
    } else if (appliedDelta > 0) {
      this.sparks.set(key, {
        ...existing,
        spark_count: newCount,
        updated_at: nowIso,
      });
    }

    if (appliedDelta > 0) {
      art.sparks_count += appliedDelta;
      art.moral += appliedDelta;
    }

    return {
      visitorCount: newCount,
      appliedDelta,
      maxPerVisitor: MAX_SPARKS_PER_VISITOR,
      sparksCount: art.sparks_count,
      moral: art.moral,
    };
  }

  async getArtworkIgnitionSnapshot(params: {
    readonly artworkId: string;
    readonly visitorHash?: string | null;
  }): Promise<ArtworkIgnitionSnapshot> {
    const art = this.artworksById.get(params.artworkId);
    const visitorRow = params.visitorHash
      ? this.sparks.get(`${params.artworkId}:${params.visitorHash}`)
      : undefined;

    let uniqueVisitors = 0;
    for (const row of this.sparks.values()) {
      if (row.artwork_id === params.artworkId && row.spark_count > 0) {
        uniqueVisitors += 1;
      }
    }

    return {
      visitorCount: visitorRow?.spark_count ?? 0,
      sparksCount: art?.sparks_count ?? 0,
      moral: art?.moral ?? 0,
      uniqueVisitors,
    };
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
        retryAfterSeconds: Math.max(
          1,
          Math.ceil((cur.resetAtMs - nowMs) / 1000)
        ),
      };
    }
    return { allowed: true, currentCount: cur.count, retryAfterSeconds: 0 };
  }
}
