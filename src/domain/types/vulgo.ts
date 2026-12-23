import type { PublicArtworkDTO } from "./circulation";

export const MAX_VULGO_SEARCH_LIMIT = 12 as const;

export interface VulgoSearchResultDTO {
  readonly id: string;
  readonly vulgo: string;
  readonly vulgoSlug: string;
  readonly accentColor: string;
  readonly artworksCount: number;
  readonly totalMoral: number;
}

export interface DominatedNeighborhoodDTO {
  readonly id: string;
  readonly name: string;
  readonly cityName: string;
  readonly citySlug: string;
  readonly stateCode: string;
}

export interface PublicVulgoProfileDTO {
  readonly id: string;
  readonly vulgo: string;
  readonly vulgoSlug: string;
  readonly accentColor: string;
  readonly createdAt: string;
  readonly artworksCount: number;
  readonly totalMoral: number;
  readonly dominatedNeighborhoodsCount: number;
  readonly dominatedNeighborhoods: readonly DominatedNeighborhoodDTO[];
  readonly artworks: readonly PublicArtworkDTO[];
}
