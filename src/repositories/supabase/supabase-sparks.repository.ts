import "server-only";
import type { SupabaseClient } from "@supabase/supabase-js";
import { isUuidIdentifier } from "@/domain/schemas/sparks.schema";
import {
  EMPTY_ARTWORK_SPARK_SUMMARY,
  MAX_SPARKS_PER_VISITOR,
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
import { aggregateSparkRows } from "@/repositories/memory/in-memory-sparks.repository";

function isMissingSchemaError(
  error: { code?: string; message?: string } | null
): boolean {
  if (!error) return false;
  const code = error.code ?? "";
  const msg = (error.message ?? "").toLowerCase();
  return (
    code === "42P01" ||
    code === "42703" ||
    code === "PGRST205" ||
    (msg.includes("does not exist") &&
      (msg.includes("artwork_sparks") ||
        msg.includes("spark_count") ||
        msg.includes("sparks_count") ||
        msg.includes("moral")))
  );
}

export class SupabaseSparksRepository implements SparksRepository {
  constructor(private readonly client: SupabaseClient) {}

  async findPublishedArtworkByIdOrSlug(
    identifier: string
  ): Promise<SparkArtworkLookup | null> {
    const column = isUuidIdentifier(identifier) ? "id" : "slug";

    const { data, error } = await this.client
      .from("artworks")
      .select("id, slug, status, sparks_count, moral, participants(vulgo_slug)")
      .eq(column, identifier)
      .eq("status", "published")
      .maybeSingle();

    const extractVulgoSlug = (
      participants:
        | { vulgo_slug?: string | null }
        | Array<{ vulgo_slug?: string | null }>
        | null
        | undefined
    ): string | undefined => {
      if (!participants) return undefined;
      if (Array.isArray(participants)) {
        return participants[0]?.vulgo_slug ?? undefined;
      }
      return participants.vulgo_slug ?? undefined;
    };

    if (error && isMissingSchemaError(error)) {
      const legacy = await this.client
        .from("artworks")
        .select("id, slug, status, participants(vulgo_slug)")
        .eq(column, identifier)
        .eq("status", "published")
        .maybeSingle();

      if (legacy.error) throw new Error(legacy.error.message);
      if (!legacy.data) return null;
      const row = legacy.data as {
        id: string;
        slug: string;
        status: string;
        participants?:
          | { vulgo_slug?: string | null }
          | Array<{ vulgo_slug?: string | null }>
          | null;
      };
      return {
        id: row.id,
        slug: row.slug,
        status: row.status,
        sparks_count: 0,
        moral: 0,
        vulgo_slug: extractVulgoSlug(row.participants),
      };
    }

    if (error) throw new Error(error.message);
    if (!data) return null;

    const row = data as {
      id: string;
      slug: string;
      status: string;
      sparks_count?: number | null;
      moral?: number | null;
      participants?:
        | { vulgo_slug?: string | null }
        | Array<{ vulgo_slug?: string | null }>
        | null;
    };

    return {
      id: row.id,
      slug: row.slug,
      status: row.status,
      sparks_count: Number(row.sparks_count ?? 0),
      moral: Number(row.moral ?? 0),
      vulgo_slug: extractVulgoSlug(row.participants),
    };
  }

  async setArtworkVisitorSparksAtomic(params: {
    readonly artworkId: string;
    readonly visitorHash: string;
    readonly targetCount: number;
  }): Promise<AtomicSparkMutationResult> {
    const { data, error } = await this.client.rpc("set_artwork_visitor_sparks", {
      p_artwork_id: params.artworkId,
      p_visitor_hash: params.visitorHash,
      p_target_count: params.targetCount,
    });

    if (error) {
      if ((error.message ?? "").includes("ARTWORK_NOT_FOUND")) {
        throw new SparksRepositoryNotFoundError("Obra não encontrada.");
      }
      throw new Error(`Falha ao persistir ignição no Supabase: ${error.message}`);
    }

    const row = (Array.isArray(data) ? data[0] : data) as
      | {
          visitor_count?: number;
          applied_delta?: number;
          max_per_visitor?: number;
          sparks_count?: number;
          moral?: number;
        }
      | null
      | undefined;

    if (!row || typeof row.visitor_count !== "number") {
      throw new Error(
        "RPC set_artwork_visitor_sparks retornou resposta vazia ou inválida."
      );
    }

    return {
      visitorCount: Number(row.visitor_count),
      appliedDelta: Number(row.applied_delta ?? 0),
      maxPerVisitor: Number(row.max_per_visitor ?? MAX_SPARKS_PER_VISITOR),
      sparksCount: Number(row.sparks_count ?? 0),
      moral: Number(row.moral ?? 0),
    };
  }

  async getArtworkIgnitionSnapshot(params: {
    readonly artworkId: string;
    readonly visitorHash?: string | null;
  }): Promise<ArtworkIgnitionSnapshot> {
    let sparksCount = 0;
    let moral = 0;

    const { data: artData, error: artError } = await this.client
      .from("artworks")
      .select("sparks_count, moral")
      .eq("id", params.artworkId)
      .maybeSingle();

    if (artError && !isMissingSchemaError(artError)) {
      throw new Error(artError.message);
    }
    if (artData) {
      const artRow = artData as {
        sparks_count?: number | null;
        moral?: number | null;
      };
      sparksCount = Number(artRow.sparks_count ?? 0);
      moral = Number(artRow.moral ?? 0);
    }

    let visitorCount = 0;
    if (params.visitorHash) {
      const { data: visData, error: visError } = await this.client
        .from("artwork_sparks")
        .select("spark_count")
        .eq("artwork_id", params.artworkId)
        .eq("visitor_hash", params.visitorHash)
        .maybeSingle();

      if (visError && !isMissingSchemaError(visError)) {
        throw new Error(visError.message);
      }
      if (visData) {
        const rawCount = Number(
          (visData as { spark_count?: number | null }).spark_count ?? 0
        );
        visitorCount = Math.max(0, Math.min(MAX_SPARKS_PER_VISITOR, rawCount));
      }
    }

    let uniqueVisitors = 0;
    const { count, error: countError } = await this.client
      .from("artwork_sparks")
      .select("id", { count: "exact", head: true })
      .eq("artwork_id", params.artworkId)
      .gt("spark_count", 0);

    if (countError && !isMissingSchemaError(countError)) {
      throw new Error(countError.message);
    }
    if (typeof count === "number") {
      uniqueVisitors = count;
    }

    return {
      visitorCount,
      sparksCount,
      moral,
      uniqueVisitors,
    };
  }

  async getArtworkSparkSummary(
    artworkId: string,
    now = new Date()
  ): Promise<ArtworkSparkSummary> {
    const { data, error } = await this.client
      .from("artwork_sparks")
      .select("spark_count, updated_at")
      .eq("artwork_id", artworkId)
      .gt("spark_count", 0);

    if (error && isMissingSchemaError(error)) {
      return EMPTY_ARTWORK_SPARK_SUMMARY;
    }
    if (error) throw new Error(error.message);

    return aggregateSparkRows(
      (data ?? []) as Array<{ spark_count: number; updated_at: string }>,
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
      .select("artwork_id, spark_count, updated_at")
      .in("artwork_id", [...artworkIds])
      .gt("spark_count", 0);

    if (error && isMissingSchemaError(error)) {
      for (const id of artworkIds) map.set(id, EMPTY_ARTWORK_SPARK_SUMMARY);
      return map;
    }
    if (error) throw new Error(error.message);

    const grouped = new Map<
      string,
      Array<{ spark_count: number; updated_at: string }>
    >();
    for (const row of (data ?? []) as Array<{
      artwork_id: string;
      spark_count: number;
      updated_at: string;
    }>) {
      const list = grouped.get(row.artwork_id) ?? [];
      list.push({
        spark_count: Number(row.spark_count ?? 0),
        updated_at: row.updated_at,
      });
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
