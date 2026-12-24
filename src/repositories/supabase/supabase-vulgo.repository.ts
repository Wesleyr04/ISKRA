import "server-only";
import type { SupabaseClient } from "@supabase/supabase-js";
import type {
  DominatedNeighborhoodDTO,
  PublicVulgoProfileDTO,
  VulgoSearchResultDTO,
} from "@/domain/types/vulgo";
import {
  deriveParticipantAccentColor,
  normalizeVulgo,
} from "@/lib/circulation/vulgo";
import { resolveSafeVulgoSlug } from "@/lib/circulation/vulgo-slug";
import type { VulgoRepository } from "@/repositories/contracts/vulgo.repository";
import { SupabaseCirculationRepository } from "@/repositories/supabase/supabase-circulation.repository";

interface PublicParticipantRow {
  readonly id: string;
  readonly vulgo: string;
  readonly vulgo_slug: string | null;
  readonly accent_color: string | null;
  readonly status: string;
  readonly created_at: string;
}

interface PublishedArtworkStatsRow {
  readonly id: string;
  readonly participant_id: string;
}

interface DominioNeighborhoodScanRow {
  readonly participant_id: string;
  readonly artwork_id: string;
  readonly detected_neighborhood_id: string | null;
  readonly created_at: string;
}

interface NeighborhoodBasicRow {
  readonly id: string;
  readonly name: string;
  readonly city_name: string;
  readonly city_slug: string;
  readonly state_code: string;
  readonly active: boolean;
}

function resolveNeighborhoodLeaderParticipantId(
  scans: readonly DominioNeighborhoodScanRow[]
): string | null {
  if (scans.length === 0) return null;

  const byParticipant = new Map<
    string,
    {
      participantId: string;
      force: number;
      artworks: Set<string>;
      earliestAt: string;
    }
  >();

  for (const scan of scans) {
    const cur = byParticipant.get(scan.participant_id) ?? {
      participantId: scan.participant_id,
      force: 0,
      artworks: new Set<string>(),
      earliestAt: scan.created_at,
    };
    cur.force += 1;
    cur.artworks.add(scan.artwork_id);
    if (scan.created_at < cur.earliestAt) {
      cur.earliestAt = scan.created_at;
    }
    byParticipant.set(scan.participant_id, cur);
  }

  const ranked = Array.from(byParticipant.values()).sort((a, b) => {
    if (b.force !== a.force) return b.force - a.force;
    if (b.artworks.size !== a.artworks.size) {
      return b.artworks.size - a.artworks.size;
    }
    if (a.earliestAt !== b.earliestAt) {
      return a.earliestAt.localeCompare(b.earliestAt);
    }
    return a.participantId.localeCompare(b.participantId);
  });

  return ranked[0]?.participantId ?? null;
}

/**
 * Repositório público de vulgos (Zero-Trust):
 * Seleciona EXPLICITAMENTE apenas colunas públicas de `participants`, `artworks`,
 * `neighborhoods` e contagens agregadas de `qr_scans`.
 * Jamais acessa `participant_credentials` nem `pin_hash`.
 */
export class SupabaseVulgoRepository implements VulgoRepository {
  constructor(
    private readonly client: SupabaseClient,
    private readonly siteUrl?: string
  ) {}

  async searchPublicVulgos(params: {
    readonly sanitizedQuery: string;
    readonly normalizedSlugQuery: string;
    readonly limit: number;
  }): Promise<VulgoSearchResultDTO[]> {
    const filters: string[] = [];
    if (params.sanitizedQuery.length > 0) {
      filters.push(`vulgo.ilike.%${params.sanitizedQuery}%`);
    }
    if (params.normalizedSlugQuery.length > 0) {
      filters.push(`vulgo_slug.ilike.%${params.normalizedSlugQuery}%`);
    }
    if (filters.length === 0) return [];

    const { data: participantData, error: partError } = await this.client
      .from("participants")
      .select("id, vulgo, vulgo_slug, accent_color, status, created_at")
      .eq("status", "active")
      .or(filters.join(","))
      .limit(Math.min(24, Math.max(params.limit * 2, 12)));

    if (partError) {
      throw new Error(`Falha ao pesquisar vulgos: ${partError.message}`);
    }

    const participants = (participantData ?? []) as PublicParticipantRow[];
    if (participants.length === 0) return [];

    const participantIds = participants.map((p) => p.id);

    // Consulta contagem de obras publicadas desses participantes (sem depender de tabelas pré-v4.6)
    const { data: artData, error: artError } = await this.client
      .from("artworks")
      .select("id, participant_id")
      .eq("status", "published")
      .in("participant_id", participantIds);

    if (artError) {
      throw new Error(`Falha ao carregar contagem de obras: ${artError.message}`);
    }
    const artworkRows = (artData ?? []) as PublishedArtworkStatsRow[];

    const countByParticipant = new Map<string, number>();
    for (const art of artworkRows) {
      countByParticipant.set(
        art.participant_id,
        (countByParticipant.get(art.participant_id) ?? 0) + 1
      );
    }

    const qLower = params.sanitizedQuery.toLowerCase();
    const slugLower = params.normalizedSlugQuery.toLowerCase();

    return participants
      .map((p): VulgoSearchResultDTO | null => {
        const safeSlug = resolveSafeVulgoSlug(p.vulgo_slug, p.vulgo);
        if (!safeSlug) return null;
        return {
          id: p.id,
          vulgo: p.vulgo,
          vulgoSlug: safeSlug,
          accentColor:
            p.accent_color ?? deriveParticipantAccentColor(safeSlug),
          artworksCount: countByParticipant.get(p.id) ?? 0,
        };
      })
      .filter((item): item is VulgoSearchResultDTO => item !== null)
      .sort((a, b) => {
        const aExact =
          a.vulgoSlug === slugLower || a.vulgo.toLowerCase() === qLower ? 1 : 0;
        const bExact =
          b.vulgoSlug === slugLower || b.vulgo.toLowerCase() === qLower ? 1 : 0;
        if (bExact !== aExact) return bExact - aExact;

        const aPrefix =
          a.vulgoSlug.startsWith(slugLower) ||
          a.vulgo.toLowerCase().startsWith(qLower)
            ? 1
            : 0;
        const bPrefix =
          b.vulgoSlug.startsWith(slugLower) ||
          b.vulgo.toLowerCase().startsWith(qLower)
            ? 1
            : 0;
        if (bPrefix !== aPrefix) return bPrefix - aPrefix;

        if (b.artworksCount !== a.artworksCount) {
          return b.artworksCount - a.artworksCount;
        }
        return a.vulgo.localeCompare(b.vulgo, "pt-BR");
      })
      .slice(0, params.limit);
  }

  async findPublicProfileBySlug(
    normalizedSlug: string,
    seasonMonth: string
  ): Promise<PublicVulgoProfileDTO | null> {
    const cleanSlug = normalizeVulgo(normalizedSlug).vulgoSlug;
    if (cleanSlug.length < 2) return null;

    // Busca case-insensitive / normalizada apenas nas colunas públicas de `participants`
    const { data: partData, error: partError } = await this.client
      .from("participants")
      .select("id, vulgo, vulgo_slug, accent_color, status, created_at")
      .ilike("vulgo_slug", cleanSlug)
      .eq("status", "active")
      .maybeSingle();

    if (partError) {
      throw new Error(`Falha ao consultar perfil de vulgo: ${partError.message}`);
    }
    if (!partData) return null;

    const participant = partData as PublicParticipantRow;
    const safeSlug =
      resolveSafeVulgoSlug(participant.vulgo_slug, participant.vulgo) ??
      cleanSlug;

    const circulationRepo = new SupabaseCirculationRepository(
      this.client,
      this.siteUrl
    );
    const rawArtworks = await circulationRepo.listPublishedArtworks({
      vulgo: participant.vulgo_slug ?? safeSlug,
      limit: 100,
    });

    const sortedArtworks = [...rawArtworks].sort(
      (a, b) => Date.parse(b.created_at) - Date.parse(a.created_at)
    );

    // Determina os bairros dominados pelo artista na temporada atual (mesmo desempate oficial do DOMÍNIO)
    const dominatedNeighborhoods = await this.findDominatedNeighborhoodsForParticipant(
      participant.id,
      seasonMonth
    );

    return {
      id: participant.id,
      vulgo: participant.vulgo,
      vulgoSlug: safeSlug,
      accentColor:
        participant.accent_color ?? deriveParticipantAccentColor(safeSlug),
      createdAt: participant.created_at,
      artworksCount: sortedArtworks.length,
      dominatedNeighborhoodsCount: dominatedNeighborhoods.length,
      dominatedNeighborhoods,
      artworks: sortedArtworks,
    };
  }

  private async findDominatedNeighborhoodsForParticipant(
    participantId: string,
    seasonMonth: string
  ): Promise<DominatedNeighborhoodDTO[]> {
    const { data: scansData, error: scansError } = await this.client
      .from("qr_scans")
      .select("participant_id, artwork_id, detected_neighborhood_id, created_at")
      .eq("season_month", seasonMonth)
      .eq("counted_for_dominio", true)
      .eq("location_scope", "neighborhood")
      .not("detected_neighborhood_id", "is", null);

    if (scansError || !Array.isArray(scansData) || scansData.length === 0) {
      return [];
    }

    const byNeighborhood = new Map<string, DominioNeighborhoodScanRow[]>();
    for (const row of scansData as DominioNeighborhoodScanRow[]) {
      if (!row.detected_neighborhood_id) continue;
      const list = byNeighborhood.get(row.detected_neighborhood_id) ?? [];
      list.push(row);
      byNeighborhood.set(row.detected_neighborhood_id, list);
    }

    const dominatedIds: string[] = [];
    for (const [neighborhoodId, scans] of byNeighborhood.entries()) {
      const leaderId = resolveNeighborhoodLeaderParticipantId(scans);
      if (leaderId === participantId) {
        dominatedIds.push(neighborhoodId);
      }
    }

    if (dominatedIds.length === 0) return [];

    const { data: nbData, error: nbError } = await this.client
      .from("neighborhoods")
      .select("id, name, city_name, city_slug, state_code, active")
      .in("id", dominatedIds)
      .eq("active", true);

    if (nbError || !Array.isArray(nbData)) return [];

    return (nbData as NeighborhoodBasicRow[])
      .map((nb) => ({
        id: nb.id,
        name: nb.name,
        cityName: nb.city_name,
        citySlug: nb.city_slug,
        stateCode: nb.state_code.trim(),
      }))
      .sort((a, b) => a.name.localeCompare(b.name, "pt-BR"));
  }
}
