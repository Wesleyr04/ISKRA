import type { LocationScope } from "@/domain/types/dominio";
import type {
  ActiveSparkLevel,
  ArtworkSparkSummary,
  SparkLevel,
} from "@/domain/types/sparks";
import type { RateLimitCheckResult } from "./circulation.repository";

export interface SparkArtworkLookup {
  readonly id: string;
  readonly slug: string;
  readonly status: string;
}

export interface SparksRepository {
  findPublishedArtworkBySlug(slug: string): Promise<SparkArtworkLookup | null>;

  upsertArtworkSpark(params: {
    readonly artworkId: string;
    readonly qrScanId: string | null;
    readonly visitorHash: string;
    readonly sparkLevel: ActiveSparkLevel;
    readonly hasGpsVerified: boolean;
    readonly locationScope: LocationScope | null;
    readonly seasonMonth: string;
    readonly now?: Date;
  }): Promise<void>;

  deleteArtworkSpark(params: {
    readonly artworkId: string;
    readonly visitorHash: string;
  }): Promise<void>;

  getVisitorSparkLevel(params: {
    readonly artworkId: string;
    readonly visitorHash: string;
  }): Promise<SparkLevel>;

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
