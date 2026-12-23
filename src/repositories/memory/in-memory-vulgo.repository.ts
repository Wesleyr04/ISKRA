import type {
  DominatedNeighborhoodDTO,
  PublicVulgoProfileDTO,
  VulgoSearchResultDTO,
} from "@/domain/types/vulgo";
import type { PublicArtworkDTO } from "@/domain/types/circulation";
import type { VulgoRepository } from "@/repositories/contracts/vulgo.repository";
import { normalizeVulgoSlugClient } from "@/lib/circulation/vulgo-slug";

export interface InMemoryVulgoParticipantSeed {
  readonly id: string;
  readonly vulgo: string;
  readonly vulgo_slug: string;
  readonly accent_color: string;
  readonly status?: "active" | "restricted";
  readonly created_at?: string;
  /** Campo proposital apenas para testes verificarem que NUNCA vaza no DTO público. */
  readonly pin_hash?: string;
}

export class InMemoryVulgoRepository implements VulgoRepository {
  constructor(
    private readonly participants: readonly InMemoryVulgoParticipantSeed[],
    private readonly artworks: readonly PublicArtworkDTO[],
    private readonly dominatedByParticipantId: ReadonlyMap<
      string,
      readonly DominatedNeighborhoodDTO[]
    > = new Map()
  ) {}

  async searchPublicVulgos(params: {
    readonly sanitizedQuery: string;
    readonly normalizedSlugQuery: string;
    readonly limit: number;
  }): Promise<VulgoSearchResultDTO[]> {
    const qLower = params.sanitizedQuery.toLowerCase();
    const slugLower = params.normalizedSlugQuery.toLowerCase();

    const matches = this.participants
      .filter((p) => (p.status ?? "active") === "active")
      .filter((p) => {
        const nameLower = p.vulgo.toLowerCase();
        const pSlugLower = p.vulgo_slug.toLowerCase();
        return (
          (qLower.length > 0 && nameLower.includes(qLower)) ||
          (slugLower.length > 0 && pSlugLower.includes(slugLower))
        );
      })
      .map((p): VulgoSearchResultDTO => {
        const published = this.artworks.filter(
          (a) =>
            a.status === "published" &&
            normalizeVulgoSlugClient(
              a.participant.vulgo_slug || a.participant.vulgo
            ) === p.vulgo_slug
        );
        const totalMoral = published.reduce(
          (acc, art) =>
            acc + Math.max(art.moral ?? 0, art.sparks?.total_sparks ?? 0),
          0
        );
        return {
          id: p.id,
          vulgo: p.vulgo,
          vulgoSlug: p.vulgo_slug,
          accentColor: p.accent_color,
          artworksCount: published.length,
          totalMoral,
        };
      })
      .sort((a, b) => {
        if (b.totalMoral !== a.totalMoral) return b.totalMoral - a.totalMoral;
        if (b.artworksCount !== a.artworksCount) {
          return b.artworksCount - a.artworksCount;
        }
        return a.vulgo.localeCompare(b.vulgo, "pt-BR");
      });

    return matches.slice(0, params.limit);
  }

  async findPublicProfileBySlug(
    normalizedSlug: string
  ): Promise<PublicVulgoProfileDTO | null> {
    const participant = this.participants.find(
      (p) =>
        (p.status ?? "active") === "active" &&
        normalizeVulgoSlugClient(p.vulgo_slug || p.vulgo) === normalizedSlug
    );

    if (!participant) return null;

    const published = this.artworks
      .filter(
        (a) =>
          a.status === "published" &&
          normalizeVulgoSlugClient(
            a.participant.vulgo_slug || a.participant.vulgo
          ) === participant.vulgo_slug
      )
      .sort((a, b) => {
        const moralA = Math.max(a.moral ?? 0, a.sparks?.total_sparks ?? 0);
        const moralB = Math.max(b.moral ?? 0, b.sparks?.total_sparks ?? 0);
        if (moralB !== moralA) return moralB - moralA;
        return Date.parse(b.created_at) - Date.parse(a.created_at);
      });

    const totalMoral = published.reduce(
      (acc, art) =>
        acc + Math.max(art.moral ?? 0, art.sparks?.total_sparks ?? 0),
      0
    );

    const dominated =
      this.dominatedByParticipantId.get(participant.id) ?? [];

    return {
      id: participant.id,
      vulgo: participant.vulgo,
      vulgoSlug: participant.vulgo_slug,
      accentColor: participant.accent_color,
      createdAt: participant.created_at ?? new Date(0).toISOString(),
      artworksCount: published.length,
      totalMoral,
      dominatedNeighborhoodsCount: dominated.length,
      dominatedNeighborhoods: dominated,
      artworks: published,
    };
  }
}
