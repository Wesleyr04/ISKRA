import type {
  ArtworkSparkSummary,
  AtomicSparkMutationResult,
} from "@/domain/types/sparks";
import type { RateLimitCheckResult } from "./circulation.repository";

export interface SparkArtworkLookup {
  readonly id: string;
  readonly slug: string;
  readonly status: string;
  readonly sparks_count: number;
  readonly moral: number;
  readonly vulgo_slug?: string;
}

export interface ArtworkIgnitionSnapshot {
  readonly visitorCount: number;
  readonly sparksCount: number;
  readonly moral: number;
  readonly uniqueVisitors: number;
}

export class SparksRepositoryNotFoundError extends Error {
  constructor(message = "Obra não encontrada.") {
    super(message);
    this.name = "SparksRepositoryNotFoundError";
  }
}

export interface SparksRepository {
  findPublishedArtworkByIdOrSlug(
    identifier: string
  ): Promise<SparkArtworkLookup | null>;

  setArtworkVisitorSparksAtomic(params: {
    readonly artworkId: string;
    readonly visitorHash: string;
    readonly targetCount: number;
    readonly now?: Date;
  }): Promise<AtomicSparkMutationResult>;

  getArtworkIgnitionSnapshot(params: {
    readonly artworkId: string;
    readonly visitorHash?: string | null;
  }): Promise<ArtworkIgnitionSnapshot>;

  getArtworkSparkSummary(
    artworkId: string,
    now?: Date
  ): Promise<ArtworkSparkSummary>;

  getSparkSummariesByArtworkIds(
    artworkIds: readonly string[],
    now?: Date
  ): Promise<Map<string, ArtworkSparkSummary>>;

  consumeRateLimit(
    scope: string,
    bucketKey: string,
    windowSeconds: number,
    maxRequests: number
  ): Promise<RateLimitCheckResult>;
}
