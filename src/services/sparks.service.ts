import "server-only";
import {
  artworkSlugParamSchema,
  sparkLevelInputSchema,
} from "@/domain/schemas/sparks.schema";
import {
  EMPTY_ARTWORK_SPARK_SUMMARY,
  type ArtworkSparkStateDTO,
  type ArtworkSparkSummary,
  type SparkLevel,
} from "@/domain/types/sparks";
import { computeDailyNetworkHash } from "@/lib/circulation/network-hash";
import { getSaoPauloSeasonMonth } from "@/lib/dominio/season";
import { getServerSupabaseEnv } from "@/lib/env";
import { verifySparkPassToken } from "@/lib/sparks/token";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";
import type { SparksRepository } from "@/repositories/contracts/sparks.repository";
import { SupabaseSparksRepository } from "@/repositories/supabase/supabase-sparks.repository";

export class SparksServiceError extends Error {
  readonly status: number;
  readonly code: string;
  readonly retryAfterSeconds?: number;

  constructor(
    status: number,
    code: string,
    message: string,
    retryAfterSeconds?: number
  ) {
    super(message);
    this.status = status;
    this.code = code;
    this.retryAfterSeconds = retryAfterSeconds;
    this.name = "SparksServiceError";
  }
}

export interface SparksServiceDeps {
  readonly repository: SparksRepository;
  readonly sessionHmacSecret: string;
  readonly networkSaltSecret: string;
}

export function createProductionSparksService(): SparksService | null {
  const adminClient = createSupabaseAdminClient();
  if (!adminClient) return null;

  const env = getServerSupabaseEnv();
  if (!env.sessionHmacSecret || !env.networkSaltSecret) {
    throw new SparksServiceError(
      503,
      "MISSING_SECURITY_SECRETS",
      "ISKRA_SESSION_HMAC_SECRET e ISKRA_NETWORK_SALT_SECRET são obrigatórios no servidor."
    );
  }

  return new SparksService({
    repository: new SupabaseSparksRepository(adminClient),
    sessionHmacSecret: env.sessionHmacSecret,
    networkSaltSecret: env.networkSaltSecret,
  });
}

export class SparksService {
  constructor(private readonly deps: SparksServiceDeps) {}

  async getPublicSparkState(params: {
    readonly slug: string;
    readonly sparkPassToken: string | null | undefined;
    readonly now?: Date;
  }): Promise<ArtworkSparkStateDTO> {
    const slugCheck = artworkSlugParamSchema.safeParse(params.slug);
    if (!slugCheck.success) {
      throw new SparksServiceError(400, "INVALID_SLUG", "Slug de obra inválido.");
    }

    const artwork = await this.deps.repository.findPublishedArtworkBySlug(
      slugCheck.data
    );
    if (!artwork) {
      throw new SparksServiceError(404, "ARTWORK_NOT_FOUND", "Obra não encontrada.");
    }

    const now = params.now ?? new Date();
    const summary = await this.deps.repository.getArtworkSparkSummary(
      artwork.id,
      now
    );

    const token = verifySparkPassToken(
      params.sparkPassToken,
      this.deps.sessionHmacSecret,
      now.getTime()
    );
    const canSpark = token !== null && token.artwork_id === artwork.id;

    let viewerLevel: SparkLevel = 0;
    if (canSpark && token) {
      viewerLevel = await this.deps.repository.getVisitorSparkLevel({
        artworkId: artwork.id,
        visitorHash: token.visitor_hash,
      });
    }

    return {
      artwork_id: artwork.id,
      slug: artwork.slug,
      summary,
      can_spark: canSpark,
      viewer_spark_level: viewerLevel,
    };
  }

  async setArtworkSparkLevel(params: {
    readonly slug: string;
    readonly rawBody: unknown;
    readonly sparkPassToken: string | null | undefined;
    readonly clientIp: string;
    readonly now?: Date;
  }): Promise<ArtworkSparkStateDTO> {
    const slugCheck = artworkSlugParamSchema.safeParse(params.slug);
    if (!slugCheck.success) {
      throw new SparksServiceError(400, "INVALID_SLUG", "Slug de obra inválido.");
    }

    const bodyCheck = sparkLevelInputSchema.safeParse(params.rawBody);
    if (!bodyCheck.success) {
      throw new SparksServiceError(
        400,
        "INVALID_SPARK_LEVEL",
        "Informe um nível de faísca válido (0, 1, 2 ou 3)."
      );
    }

    const now = params.now ?? new Date();
    const token = verifySparkPassToken(
      params.sparkPassToken,
      this.deps.sessionHmacSecret,
      now.getTime()
    );
    if (!token) {
      throw new SparksServiceError(
        403,
        "SPARK_TOKEN_REQUIRED",
        "Reação aberta apenas no QR Code da obra."
      );
    }

    const artwork = await this.deps.repository.findPublishedArtworkBySlug(
      slugCheck.data
    );
    if (!artwork) {
      throw new SparksServiceError(404, "ARTWORK_NOT_FOUND", "Obra não encontrada.");
    }

    if (token.artwork_id !== artwork.id) {
      throw new SparksServiceError(
        403,
        "SPARK_TOKEN_MISMATCH",
        "Reação aberta apenas no QR Code da obra."
      );
    }

    // Rate limit duplo (por visitante + por rede rotativa diária) em `security_rate_limits`
    const visitorRate = await this.deps.repository.consumeRateLimit(
      "artwork_spark:visitor",
      token.visitor_hash,
      60,
      40
    );
    if (!visitorRate.allowed) {
      throw new SparksServiceError(
        429,
        "RATE_LIMITED",
        "Muitas alterações de faísca em sequência. Aguarde alguns instantes.",
        visitorRate.retryAfterSeconds
      );
    }

    const networkHash = computeDailyNetworkHash(
      params.clientIp,
      this.deps.networkSaltSecret,
      now
    );
    const networkRate = await this.deps.repository.consumeRateLimit(
      "artwork_spark:network",
      networkHash,
      60,
      120
    );
    if (!networkRate.allowed) {
      throw new SparksServiceError(
        429,
        "RATE_LIMITED",
        "Muitas reações a partir desta rede. Aguarde alguns instantes.",
        networkRate.retryAfterSeconds
      );
    }

    const level = bodyCheck.data.level;
    if (level === 0) {
      await this.deps.repository.deleteArtworkSpark({
        artworkId: artwork.id,
        visitorHash: token.visitor_hash,
      });
    } else {
      await this.deps.repository.upsertArtworkSpark({
        artworkId: artwork.id,
        qrScanId: token.qr_scan_id,
        visitorHash: token.visitor_hash,
        sparkLevel: level,
        hasGpsVerified: token.has_gps_verified,
        locationScope: token.location_scope,
        seasonMonth: getSaoPauloSeasonMonth(now),
        now,
      });
    }

    const summary = await this.deps.repository.getArtworkSparkSummary(
      artwork.id,
      now
    );

    return {
      artwork_id: artwork.id,
      slug: artwork.slug,
      summary,
      can_spark: true,
      viewer_spark_level: level,
    };
  }
}

export async function getPublicSparkSummariesForArtworks(
  artworkIds: readonly string[]
): Promise<Map<string, ArtworkSparkSummary>> {
  const empty = new Map<string, ArtworkSparkSummary>();
  if (artworkIds.length === 0) return empty;

  const adminClient = createSupabaseAdminClient();
  if (!adminClient) {
    for (const id of artworkIds) empty.set(id, EMPTY_ARTWORK_SPARK_SUMMARY);
    return empty;
  }

  const repo = new SupabaseSparksRepository(adminClient);
  return repo.getSparkSummariesByArtworkIds(artworkIds);
}
