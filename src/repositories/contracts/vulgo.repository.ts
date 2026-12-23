import type {
  PublicVulgoProfileDTO,
  VulgoSearchResultDTO,
} from "@/domain/types/vulgo";

export interface VulgoRepository {
  searchPublicVulgos(params: {
    readonly sanitizedQuery: string;
    readonly normalizedSlugQuery: string;
    readonly limit: number;
  }): Promise<VulgoSearchResultDTO[]>;

  findPublicProfileBySlug(
    normalizedSlug: string,
    seasonMonth: string
  ): Promise<PublicVulgoProfileDTO | null>;
}
