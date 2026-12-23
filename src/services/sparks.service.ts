import "server-only";
import {
  artworkIdentifierParamSchema,
  ignitionSparkInputSchema,
  MAX_SPARKS_PER_VISITOR,
} from "@/domain/schemas/sparks.schema";
import {
  EMPTY_ARTWORK_SPARK_SUMMARY,
  type ArtworkIgnitionStateDTO,
  type ArtworkSparkSummary,
} from "@/domain/types/sparks";
import { computeDailyNetworkHash } from "@/lib/circulation/network-hash";
import { getServerSupabaseEnv } from "@/lib/env";
import {
  deriveIgnitionVisitorHash,
  isValidIgnitionVisitorCookie,
  resolveOrCreateVisitorIdentity,
  resolveVisitorHashSalt,
} from "@/lib/sparks/visitor";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";
import {
  SparksRepositoryNotFoundError,
  type SparksRepository,
} from "@/repositories/contracts/sparks.repository";
import { SupabaseSparksRepository } from "@/repositories/supabase/supabase-sparks.repository";

export { MAX_SPARKS_PER_VISITOR };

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
  readonly visitorSalt: string;
  readonly networkSaltSecret: string;
}

export function createProductionSparksService(): SparksService | null {
  const adminClient = createSupabaseAdminClient();
  if (!adminClient) return null;

  const env = getServerSupabaseEnv();
  let visitorSalt: string;
  try {
    visitorSalt = resolveVisitorHashSalt(
      env.visitorSalt ?? env.sessionHmacSecret
    );
  } catch (err) {
    throw new SparksServiceError(
      503,
      "MISSING_SECURITY_SECRETS",
      err instanceof Error
        ? err.message
        : "Salt de visitante não configurado no servidor."
    );
  }

  const networkSaltSecret =
    env.networkSaltSecret ??
    (process.env.NODE_ENV !== "production" || process.env.VITEST
      ? "iskra-dev-network-salt-local-only-32chars"
      : undefined);

  if (!networkSaltSecret) {
    throw new SparksServiceError(
      503,
      "MISSING_SECURITY_SECRETS",
      "ISKRA_NETWORK_SALT_SECRET é obrigatório no servidor em produção."
    );
  }

  return new SparksService({
    repository: new SupabaseSparksRepository(adminClient),
    visitorSalt,
    networkSaltSecret,
  });
}

export class SparksService {
  constructor(private readonly deps: SparksServiceDeps) {}

  async getArtworkIgnitionState(params: {
    readonly identifier: string;
    readonly visitorCookieValue: string | null | undefined;
  }): Promise<ArtworkIgnitionStateDTO> {
    const idCheck = artworkIdentifierParamSchema.safeParse(params.identifier);
    if (!idCheck.success) {
      throw new SparksServiceError(
        400,
        "INVALID_ARTWORK_IDENTIFIER",
        "Identificador de obra inválido."
      );
    }

    const artwork = await this.deps.repository.findPublishedArtworkByIdOrSlug(
      idCheck.data
    );
    if (!artwork) {
      throw new SparksServiceError(
        404,
        "ARTWORK_NOT_FOUND",
        "Obra não encontrada."
      );
    }

    const visitorHash = isValidIgnitionVisitorCookie(params.visitorCookieValue)
      ? deriveIgnitionVisitorHash(
          params.visitorCookieValue,
          this.deps.visitorSalt
        )
      : null;

    const snapshot = await this.deps.repository.getArtworkIgnitionSnapshot({
      artworkId: artwork.id,
      visitorHash,
    });

    return {
      ok: true,
      artworkId: artwork.id,
      slug: artwork.slug,
      vulgoSlug: artwork.vulgo_slug,
      visitorCount: snapshot.visitorCount,
      maxPerVisitor: MAX_SPARKS_PER_VISITOR,
      appliedDelta: 0,
      sparksCount: snapshot.sparksCount,
      moral: snapshot.moral,
      uniqueVisitors: snapshot.uniqueVisitors,
    };
  }

  async applyArtworkIgnition(params: {
    readonly identifier: string;
    readonly rawBody: unknown;
    readonly visitorCookieValue: string | null | undefined;
    readonly clientIp: string;
    readonly now?: Date;
  }): Promise<{
    readonly state: ArtworkIgnitionStateDTO;
    readonly newVisitorCookieValue?: string;
  }> {
    const idCheck = artworkIdentifierParamSchema.safeParse(params.identifier);
    if (!idCheck.success) {
      throw new SparksServiceError(
        400,
        "INVALID_ARTWORK_IDENTIFIER",
        "Identificador de obra inválido."
      );
    }

    const bodyCheck = ignitionSparkInputSchema.safeParse(params.rawBody);
    if (!bodyCheck.success) {
      throw new SparksServiceError(
        400,
        "INVALID_SPARK_TARGET",
        bodyCheck.error.issues[0]?.message ??
          `Informe uma carga inteira válida entre 1 e ${MAX_SPARKS_PER_VISITOR}.`
      );
    }

    const artwork = await this.deps.repository.findPublishedArtworkByIdOrSlug(
      idCheck.data
    );
    if (!artwork) {
      throw new SparksServiceError(
        404,
        "ARTWORK_NOT_FOUND",
        "Obra não encontrada."
      );
    }

    const now = params.now ?? new Date();
    const identity = resolveOrCreateVisitorIdentity({
      rawCookieValue: params.visitorCookieValue,
      salt: this.deps.visitorSalt,
    });

    // Rate limit duplo (por visitante + por rede rotativa diária) em `security_rate_limits`
    const visitorRate = await this.deps.repository.consumeRateLimit(
      "artwork_spark:visitor",
      identity.visitorHash,
      60,
      45
    );
    if (!visitorRate.allowed) {
      throw new SparksServiceError(
        429,
        "RATE_LIMITED",
        "Muitas interações em sequência. Aguarde alguns instantes.",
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
      180
    );
    if (!networkRate.allowed) {
      throw new SparksServiceError(
        429,
        "RATE_LIMITED",
        "Muitas interações a partir desta rede. Aguarde alguns instantes.",
        networkRate.retryAfterSeconds
      );
    }

    let mutation;
    try {
      mutation = await this.deps.repository.setArtworkVisitorSparksAtomic({
        artworkId: artwork.id,
        visitorHash: identity.visitorHash,
        targetCount: bodyCheck.data.targetCount,
        now,
      });
    } catch (err) {
      if (err instanceof SparksRepositoryNotFoundError) {
        throw new SparksServiceError(
          404,
          "ARTWORK_NOT_FOUND",
          "Obra não encontrada."
        );
      }
      throw err;
    }

    const snapshot = await this.deps.repository
      .getArtworkIgnitionSnapshot({
        artworkId: artwork.id,
        visitorHash: identity.visitorHash,
      })
      .catch(() => ({
        visitorCount: mutation.visitorCount,
        sparksCount: mutation.sparksCount,
        moral: mutation.moral,
        uniqueVisitors: mutation.visitorCount > 0 ? 1 : 0,
      }));

    return {
      state: {
        ok: true,
        artworkId: artwork.id,
        slug: artwork.slug,
        vulgoSlug: artwork.vulgo_slug,
        visitorCount: mutation.visitorCount,
        maxPerVisitor: mutation.maxPerVisitor,
        appliedDelta: mutation.appliedDelta,
        sparksCount: mutation.sparksCount,
        moral: mutation.moral,
        uniqueVisitors: snapshot.uniqueVisitors,
      },
      newVisitorCookieValue: identity.isNewCookie
        ? identity.visitorId
        : undefined,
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
