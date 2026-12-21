import "server-only";
import type { SupabaseClient } from "@supabase/supabase-js";
import type { LocationScope } from "@/domain/types/dominio";
import {
  EMPTY_ARTWORK_SPARK_SUMMARY,
  type ActiveSparkLevel,
  type ArtworkSparkSummary,
  type SparkLevel,
} from "@/domain/types/sparks";
import type { RateLimitCheckResult } from "@/repositories/contracts/circulation.repository";
import type {
  SparkArtworkLookup,
  SparksRepository,
} from "@/repositories/contracts/sparks.repository";
import { aggregateSparkRows } from "@/repositories/memory/in-memory-sparks.repository";

function isMissingSparksTableError(error: { code?: string; message?: string } | null): boolean {
  if (!error) return false;
  const code = error.code ?? "";
  const msg = (error.message ?? "").toLowerCase();
  return (
    code === "42P01" ||
    code === "PGRST205" ||
    msg.includes("artwork_sparks") && msg.includes("does not exist")
  );
}

export class SupabaseSparksRepository implements SparksRepository {
  constructor(private readonly client: SupabaseClient) {}

  async findPublishedArtworkBySlug(
    slug: string
  ): Promise<SparkArtworkLookup | null> {
    const { data, error } = await this.client
      .from("artworks")
      .select("id, slug, status")
      .eq("slug", slug)
      .eq("status", "published")
      .maybeSingle();

    if (error) throw new Error(error.message);
    if (!data) return null;
    return data as SparkArtworkLookup;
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
    const nowIso = (params.now ?? new Date()).toISOString();
    const { error } = await this.client.from("artwork_sparks").upsert(
      {
        artwork_id: params.artworkId,
        qr_scan_id: params.qrScanId,
        visitor_hash: params.visitorHash,
        spark_level: params.sparkLevel,
        has_gps_verified: params.hasGpsVerified,
        location_scope: params.locationScope,
        season_month: params.seasonMonth,
        updated_at: nowIso,
      },
      { onConflict: "artwork_id,visitor_hash" }
    );

    if (error) {
      throw new Error(`Falha ao salvar Faísca ISKRA: ${error.message}`);
    }
  }

  async deleteArtworkSpark(params: {
    readonly artworkId: string;
    readonly visitorHash: string;
  }): Promise<void> {
    const { error } = await this.client
      .from("artwork_sparks")
      .delete()
      .eq("artwork_id", params.artworkId)
      .eq("visitor_hash", params.visitorHash);

    if (error) {
      throw new Error(`Falha ao remover Faísca ISKRA: ${error.message}`);
    }
  }

  async getVisitorSparkLevel(params: {
    readonly artworkId: string;
    readonly visitorHash: string;
  }): Promise<SparkLevel> {
    const { data, error } = await this.client
      .from("artwork_sparks")
      .select("spark_level")
      .eq("artwork_id", params.artworkId)
      .eq("visitor_hash", params.visitorHash)
      .maybeSingle();

    if (isMissingSparksTableError(error)) return 0;
    if (error) throw new Error(error.message);
    const lvl = (data as { spark_level?: number } | null)?.spark_level;
    return lvl === 1 || lvl === 2 || lvl === 3 ? lvl : 0;
  }

  async getArtworkSparkSummary(
    artworkId: string,
    now = new Date()
  ): Promise<ArtworkSparkSummary> {
    const { data, error } = await this.client
      .from("artwork_sparks")
      .select("spark_level, updated_at")
      .eq("artwork_id", artworkId);

    if (isMissingSparksTableError(error)) return EMPTY_ARTWORK_SPARK_SUMMARY;
    if (error) throw new Error(error.message);

    return aggregateSparkRows(
      (data ?? []) as Array<{
        spark_level: ActiveSparkLevel;
        updated_at: string;
      }>,
      now
    );
  }

  async getSparkSummariesByArtworkIds(
    artworkIds: readonly string[],
    now = new Date()
  ): Promise<Map<string, ArtworkSparkSummary>> {
    const map = new Map<string, ArtworkSparkSummary>();
    if (artworkIds.length === 0) return map;

    const { data, error } = await this.client
      .from("artwork_sparks")
      .select("artwork_id, spark_level, updated_at")
      .in("artwork_id", [...artworkIds]);

    if (isMissingSparksTableError(error)) {
      for (const id of artworkIds) map.set(id, EMPTY_ARTWORK_SPARK_SUMMARY);
      return map;
    }
    if (error) throw new Error(error.message);

    const grouped = new Map<
      string,
      Array<{ spark_level: ActiveSparkLevel; updated_at: string }>
    >();
    for (const row of (data ?? []) as Array<{
      artwork_id: string;
      spark_level: ActiveSparkLevel;
      updated_at: string;
    }>) {
      const list = grouped.get(row.artwork_id) ?? [];
      list.push({ spark_level: row.spark_level, updated_at: row.updated_at });
      grouped.set(row.artwork_id, list);
    }

    for (const id of artworkIds) {
      map.set(id, aggregateSparkRows(grouped.get(id) ?? [], now));
    }
    return map;
  }

  async consumeRateLimit(
    scope: string,
    bucketKey: string,
    windowSeconds: number,
    maxRequests: number
  ): Promise<RateLimitCheckResult> {
    const { data, error } = await this.client.rpc(
      "consume_security_rate_limit",
      {
        p_scope: scope,
        p_bucket_key: bucketKey,
        p_window_seconds: windowSeconds,
        p_max_requests: maxRequests,
      }
    );

    if (error || !Array.isArray(data) || data.length === 0) {
      throw new Error(error?.message ?? "Falha de rate limit");
    }

    const row = data[0] as {
      allowed: boolean;
      current_count: number;
      retry_after_seconds: number;
    };

    return {
      allowed: row.allowed,
      currentCount: row.current_count,
      retryAfterSeconds: row.retry_after_seconds,
    };
  }
}
