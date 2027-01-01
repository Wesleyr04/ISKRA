import crypto from "node:crypto";
import type {
  CityMap,
  Neighborhood,
  Participant,
  PublicArtworkDTO,
} from "@/domain/types/circulation";
import type {
  LocationScope,
  QrScanRecord,
  RegisterQrScanResult,
  ResolvedTerritory,
} from "@/domain/types/dominio";
import { getSaoPauloSeasonMonth } from "@/lib/dominio/season";
import type { RateLimitCheckResult } from "@/repositories/contracts/circulation.repository";
import type {
  DominioRepository,
  RegisterQrScanInput,
} from "@/repositories/contracts/dominio.repository";
import type { InMemoryCirculationRepository } from "@/repositories/memory/in-memory-circulation.repository";

export interface GeoPolygonBoundary {
  readonly id: string;
  readonly territory_type: "state" | "city" | "neighborhood";
  readonly state_code: string;
  readonly city_slug: string | null;
  readonly neighborhood_id: string | null;
  /** Envelope simples [minLng, minLat, maxLng, maxLat] espelhando ST_Contains sem aproximação */
  readonly bbox: readonly [number, number, number, number];
  readonly active: boolean;
}

export const DEFAULT_TEST_BOUNDARIES: readonly GeoPolygonBoundary[] = [
  // Bairros iniciais de São Paulo
  {
    id: "tb-nb-sp-centro",
    territory_type: "neighborhood",
    state_code: "SP",
    city_slug: "sao-paulo",
    neighborhood_id: "nb-sp-sao-paulo-centro",
    bbox: [-46.652, -23.562, -46.625, -23.535],
    active: true,
  },
  {
    id: "tb-nb-sp-vila-madalena",
    territory_type: "neighborhood",
    state_code: "SP",
    city_slug: "sao-paulo",
    neighborhood_id: "nb-sp-sao-paulo-vila-madalena",
    bbox: [-46.705, -23.564, -46.68, -23.542],
    active: true,
  },
  {
    id: "tb-nb-sp-barra-funda",
    territory_type: "neighborhood",
    state_code: "SP",
    city_slug: "sao-paulo",
    neighborhood_id: "nb-sp-sao-paulo-barra-funda",
    bbox: [-46.68, -23.536, -46.652, -23.515],
    active: true,
  },
  // Cidade sem bairro específico cadastrado (Campinas)
  {
    id: "tb-city-sp-campinas",
    territory_type: "city",
    state_code: "SP",
    city_slug: "campinas",
    neighborhood_id: null,
    bbox: [-47.15, -22.98, -46.98, -22.82],
    active: true,
  },
  // Estados
  {
    id: "tb-state-sp",
    territory_type: "state",
    state_code: "SP",
    city_slug: null,
    neighborhood_id: null,
    bbox: [-53.11, -25.31, -44.16, -19.78],
    active: true,
  },
  {
    id: "tb-state-rj",
    territory_type: "state",
    state_code: "RJ",
    city_slug: null,
    neighborhood_id: null,
    bbox: [-44.89, -23.37, -40.96, -20.76],
    active: true,
  },
  {
    id: "tb-state-ba",
    territory_type: "state",
    state_code: "BA",
    city_slug: null,
    neighborhood_id: null,
    bbox: [-46.62, -18.35, -37.34, -8.53],
    active: true,
  },
];

export const DEFAULT_CITY_MAPS: readonly CityMap[] = [
  {
    id: "cm-sp-sao-paulo",
    state_code: "SP",
    city_slug: "sao-paulo",
    city_name: "São Paulo",
    svg_asset_path: "/maps/sp-sao-paulo.svg",
    map_active: true,
    created_at: "2026-12-20T00:00:00.000Z",
    updated_at: "2026-12-20T00:00:00.000Z",
  },
];

/**
 * Repositório em memória transacional para a suíte dos 31 testes obrigatórios da Fase 2.
 * Reproduz fielmente o lock pessimista `SELECT ... FOR UPDATE`, `ST_Contains` por especificidade,
 * deduplicação 24h móvel, teto mensal atômico e imutabilidade histórica.
 */
export class InMemoryDominioRepository implements DominioRepository {
  readonly scans: QrScanRecord[] = [];
  readonly boundaries: GeoPolygonBoundary[] = [...DEFAULT_TEST_BOUNDARIES];
  readonly cityMaps: CityMap[] = [...DEFAULT_CITY_MAPS];
  private readonly artworkLocks = new Map<string, Promise<void>>();

  constructor(private readonly coreRepo: InMemoryCirculationRepository) {}

  /** Executa uma operação sob lock serializado por obra (simula SELECT ... FOR UPDATE) */
  async withArtworkLock<T>(artworkKey: string, fn: () => Promise<T>): Promise<T> {
    const prev = this.artworkLocks.get(artworkKey) ?? Promise.resolve();
    let release!: () => void;
    const next = new Promise<void>((resolve) => {
      release = resolve;
    });
    this.artworkLocks.set(artworkKey, prev.then(() => next));
    await prev;
    try {
      return await fn();
    } finally {
      release();
    }
  }

  /** Operação administrativa respeitando o mesmo lock de linha da obra (Seção 7.3 / Teste 28) */
  async adminUpdateArtworkWithLock(
    artworkId: string,
    patch: { neighborhood_id?: string; participant_id?: string }
  ): Promise<void> {
    const art = this.coreRepo.artworks.get(artworkId);
    if (!art) throw new Error("Artwork not found");

    await this.withArtworkLock(art.qr_code, async () => {
      const current = this.coreRepo.artworks.get(artworkId);
      if (!current) return;
      this.coreRepo.artworks.set(artworkId, {
        ...current,
        neighborhood_id: patch.neighborhood_id ?? current.neighborhood_id,
        participant_id: patch.participant_id ?? current.participant_id,
        updated_at: new Date().toISOString(),
      });
    });
  }

  /** Aplica a mesma regra do trigger SQL: state_code e city_slug imutáveis após scans */
  updateNeighborhoodGeography(
    neighborhoodId: string,
    patch: { state_code?: string; city_slug?: string; active?: boolean }
  ): void {
    const nb = this.coreRepo.neighborhoods.get(neighborhoodId);
    if (!nb) throw new Error("Neighborhood not found");

    const geoChanged =
      (patch.state_code && patch.state_code !== nb.state_code) ||
      (patch.city_slug && patch.city_slug !== nb.city_slug);

    if (geoChanged) {
      const hasScans = this.scans.some(
        (s) =>
          s.origin_neighborhood_id === neighborhoodId ||
          s.detected_neighborhood_id === neighborhoodId
      );
      if (hasScans) {
        throw new Error(
          "state_code and city_slug are immutable for neighborhoods referenced by qr_scans"
        );
      }
    }

    this.coreRepo.neighborhoods.set(neighborhoodId, {
      ...nb,
      state_code: patch.state_code ?? nb.state_code,
      city_slug: patch.city_slug ?? nb.city_slug,
      active: patch.active ?? nb.active,
    });
  }

  async findArtworkPreviewByQrCode(
    qrCode: string
  ): Promise<{ artwork: PublicArtworkDTO } | null> {
    for (const art of this.coreRepo.artworks.values()) {
      if (art.qr_code === qrCode) {
        const dto = await this.coreRepo.findPublicArtworkBySlug(art.slug);
        if (dto) return { artwork: dto };
        const p = this.coreRepo.participants.get(art.participant_id);
        const nb = this.coreRepo.neighborhoods.get(art.neighborhood_id);
        if (!p || !nb) return null;
        return {
          artwork: {
            id: art.id,
            slug: art.slug,
            qr_code: art.qr_code,
            qr_url: `https://iskra.art.br/q/${art.qr_code}`,
            title: art.title,
            description: art.description,
            status: art.status,
            created_at: art.created_at,
            participant: {
              vulgo: p.vulgo,
              vulgo_slug: p.vulgo_slug,
              accent_color: p.accent_color ?? "#D0BD65",
            },
            neighborhood: {
              id: nb.id,
              state_code: nb.state_code,
              city_name: nb.city_name,
              city_slug: nb.city_slug,
              name: nb.name,
              slug: nb.slug,
            },
            images: [],
            audio: null,
            print: null,
          },
        };
      }
    }
    return null;
  }

  async resolveTerritoryFromCoordinates(
    latitude: number,
    longitude: number,
    toleranceMeters = 75
  ): Promise<ResolvedTerritory | null> {
    const rank = { neighborhood: 1, city: 2, state: 3 };
    const safeTolerance = Math.min(150, Math.max(0, toleranceMeters));
    const latMargin = safeTolerance / 111_320;
    const lngMargin =
      safeTolerance /
      Math.max(10_000, 111_320 * Math.cos((latitude * Math.PI) / 180));

    const activeBoundaries = this.boundaries.filter((b) => {
      if (!b.active) return false;
      if (b.territory_type === "neighborhood") {
        const nb = b.neighborhood_id
          ? this.coreRepo.neighborhoods.get(b.neighborhood_id)
          : undefined;
        if (!nb || !nb.active) return false;
      }
      return true;
    });

    const candidates: Array<{
      boundary: GeoPolygonBoundary;
      exact: boolean;
      distanceSq: number;
    }> = [];

    for (const b of activeBoundaries) {
      const [minLng, minLat, maxLng, maxLat] = b.bbox;
      const isExact =
        longitude >= minLng &&
        longitude <= maxLng &&
        latitude >= minLat &&
        latitude <= maxLat;

      if (isExact) {
        candidates.push({ boundary: b, exact: true, distanceSq: 0 });
        continue;
      }

      if (
        safeTolerance > 0 &&
        longitude >= minLng - lngMargin &&
        longitude <= maxLng + lngMargin &&
        latitude >= minLat - latMargin &&
        latitude <= maxLat + latMargin
      ) {
        const dLat =
          latitude < minLat
            ? minLat - latitude
            : latitude > maxLat
              ? latitude - maxLat
              : 0;
        const dLng =
          longitude < minLng
            ? minLng - longitude
            : longitude > maxLng
              ? longitude - maxLng
              : 0;
        candidates.push({
          boundary: b,
          exact: false,
          distanceSq: dLat * dLat + dLng * dLng,
        });
      }
    }

    if (candidates.length === 0) return null;

    // Mesma ordenação do PostGIS: especificidade (bairro > cidade > estado), exato antes de margem, menor distância
    candidates.sort((a, b) => {
      const rankDiff =
        rank[a.boundary.territory_type] - rank[b.boundary.territory_type];
      if (rankDiff !== 0) return rankDiff;
      if (a.exact !== b.exact) return a.exact ? -1 : 1;
      return a.distanceSq - b.distanceSq;
    });

    const top = candidates[0].boundary;
    return {
      location_scope: top.territory_type,
      detected_neighborhood_id: top.neighborhood_id,
      detected_city_slug: top.city_slug,
      detected_state_code: top.state_code,
    };
  }

  async registerQrScanAtomic(
    input: RegisterQrScanInput
  ): Promise<RegisterQrScanResult> {
    return this.withArtworkLock(input.qrCode.trim(), async () => {
      const now = input.now ?? new Date();
      const nowIso = now.toISOString();
      const seasonMonth = getSaoPauloSeasonMonth(now);

      const artwork = Array.from(this.coreRepo.artworks.values()).find(
        (a) => a.qr_code === input.qrCode.trim()
      );
      if (!artwork) {
        return {
          operation_status: "not_found",
          artwork_slug: null,
          counted_for_general_influence: false,
          counted_for_dominio: false,
          rejection_reason: "artwork_not_found",
          location_scope: "general",
          season_month: seasonMonth,
        };
      }

      if (artwork.status !== "published") {
        return {
          operation_status: "artwork_unavailable",
          artwork_slug: artwork.slug,
          counted_for_general_influence: false,
          counted_for_dominio: false,
          rejection_reason: `artwork_${artwork.status}`,
          location_scope: "general",
          season_month: seasonMonth,
        };
      }

      if (input.preRejectionReason) {
        this.scans.push({
          id: crypto.randomUUID(),
          artwork_id: artwork.id,
          participant_id: artwork.participant_id,
          origin_neighborhood_id: artwork.neighborhood_id,
          detected_neighborhood_id: null,
          detected_city_slug: null,
          detected_state_code: null,
          location_scope: "general",
          location_status: input.locationStatus,
          accuracy_meters: input.accuracyMeters,
          season_month: seasonMonth,
          session_hash: input.sessionHash,
          counted_for_general_influence: false,
          counted_for_dominio: false,
          rejection_reason: input.preRejectionReason,
          created_at: nowIso,
        });
        return {
          operation_status: "rejected",
          artwork_slug: artwork.slug,
          counted_for_general_influence: false,
          counted_for_dominio: false,
          rejection_reason: input.preRejectionReason,
          location_scope: "general",
          season_month: seasonMonth,
        };
      }

      const participant = this.coreRepo.participants.get(artwork.participant_id);
      if (!participant || participant.status !== "active") {
        return {
          operation_status: "rejected",
          artwork_slug: artwork.slug,
          counted_for_general_influence: false,
          counted_for_dominio: false,
          rejection_reason: "participant_restricted",
          location_scope: "general",
          season_month: seasonMonth,
        };
      }

      const originNb = this.coreRepo.neighborhoods.get(artwork.neighborhood_id);
      if (!originNb || !originNb.active) {
        return {
          operation_status: "rejected",
          artwork_slug: artwork.slug,
          counted_for_general_influence: false,
          counted_for_dominio: false,
          rejection_reason: "origin_neighborhood_inactive",
          location_scope: "general",
          season_month: seasonMonth,
        };
      }

      // Deduplicação móvel 24 horas (independente de GPS ou meia-noite)
      const cutoffMs = now.getTime() - 24 * 60 * 60 * 1000;
      const isDuplicate = this.scans.some(
        (s) =>
          s.artwork_id === artwork.id &&
          s.session_hash === input.sessionHash &&
          s.counted_for_general_influence &&
          Date.parse(s.created_at) > cutoffMs
      );

      if (isDuplicate) {
        this.scans.push({
          id: crypto.randomUUID(),
          artwork_id: artwork.id,
          participant_id: artwork.participant_id,
          origin_neighborhood_id: artwork.neighborhood_id,
          detected_neighborhood_id: null,
          detected_city_slug: null,
          detected_state_code: null,
          location_scope: "general",
          location_status: input.locationStatus,
          accuracy_meters: input.accuracyMeters,
          season_month: seasonMonth,
          session_hash: input.sessionHash,
          counted_for_general_influence: false,
          counted_for_dominio: false,
          rejection_reason: "duplicate_24h",
          created_at: nowIso,
        });
        return {
          operation_status: "duplicate",
          artwork_slug: artwork.slug,
          counted_for_general_influence: false,
          counted_for_dominio: false,
          rejection_reason: "duplicate_24h",
          location_scope: "general",
          season_month: seasonMonth,
        };
      }

      // Teto mensal atômico por obra
      const monthCount = this.scans.filter(
        (s) =>
          s.artwork_id === artwork.id &&
          s.season_month === seasonMonth &&
          s.counted_for_general_influence
      ).length;

      if (monthCount >= input.maxForcePerArtwork) {
        this.scans.push({
          id: crypto.randomUUID(),
          artwork_id: artwork.id,
          participant_id: artwork.participant_id,
          origin_neighborhood_id: artwork.neighborhood_id,
          detected_neighborhood_id: null,
          detected_city_slug: null,
          detected_state_code: null,
          location_scope: "general",
          location_status: input.locationStatus,
          accuracy_meters: input.accuracyMeters,
          season_month: seasonMonth,
          session_hash: input.sessionHash,
          counted_for_general_influence: false,
          counted_for_dominio: false,
          rejection_reason: "artwork_cap_reached",
          created_at: nowIso,
        });
        return {
          operation_status: "cap_reached",
          artwork_slug: artwork.slug,
          counted_for_general_influence: false,
          counted_for_dominio: false,
          rejection_reason: "artwork_cap_reached",
          location_scope: "general",
          season_month: seasonMonth,
        };
      }

      let finalScope: LocationScope = input.locationScope;
      let detNbId = input.detectedNeighborhoodId;
      let detCity = input.detectedCitySlug;
      let detState = input.detectedStateCode;
      let countDominio = false;

      if (finalScope === "neighborhood" && detNbId && detCity && detState) {
        const detNb = this.coreRepo.neighborhoods.get(detNbId);
        if (detNb && detNb.active) {
          countDominio = true;
        } else {
          finalScope = "general";
          detNbId = null;
          detCity = null;
          detState = null;
        }
      } else if (finalScope === "city" && detCity && detState) {
        detNbId = null;
        countDominio = true;
      } else if (finalScope === "state" && detState) {
        detNbId = null;
        detCity = null;
        countDominio = true;
      } else {
        finalScope = "general";
        detNbId = null;
        detCity = null;
        detState = null;
      }

      this.scans.push({
        id: crypto.randomUUID(),
        artwork_id: artwork.id,
        participant_id: artwork.participant_id,
        origin_neighborhood_id: artwork.neighborhood_id,
        detected_neighborhood_id: detNbId,
        detected_city_slug: detCity,
        detected_state_code: detState,
        hex_cell_id: countDominio ? (input.hexCellId ?? null) : null,
        location_scope: finalScope,
        location_status: input.locationStatus,
        accuracy_meters: input.accuracyMeters,
        season_month: seasonMonth,
        session_hash: input.sessionHash,
        counted_for_general_influence: true,
        counted_for_dominio: countDominio,
        rejection_reason: null,
        created_at: nowIso,
      });

      return {
        operation_status: "counted",
        artwork_slug: artwork.slug,
        counted_for_general_influence: true,
        counted_for_dominio: countDominio,
        rejection_reason: null,
        location_scope: finalScope,
        season_month: seasonMonth,
      };
    });
  }

  async consumeRateLimit(
    scope: string,
    bucketKey: string,
    windowSeconds: number,
    maxRequests: number
  ): Promise<RateLimitCheckResult> {
    return this.coreRepo.consumeRateLimit(
      scope,
      bucketKey,
      windowSeconds,
      maxRequests
    );
  }

  async listScansBySeasonMonth(month: string): Promise<QrScanRecord[]> {
    return this.scans.filter(
      (s) => s.season_month === month && s.counted_for_general_influence
    );
  }

  async listAllParticipantsPublic(): Promise<Participant[]> {
    return Array.from(this.coreRepo.participants.values());
  }

  async listAllNeighborhoods(): Promise<Neighborhood[]> {
    return Array.from(this.coreRepo.neighborhoods.values());
  }

  async listAllCityMaps(): Promise<CityMap[]> {
    return [...this.cityMaps];
  }

  async listActiveCityBoundaries(): Promise<
    Array<{ state_code: string; city_slug: string }>
  > {
    return this.boundaries
      .filter(
        (b): b is GeoPolygonBoundary & { city_slug: string } =>
          b.territory_type === "city" && b.active && Boolean(b.city_slug)
      )
      .map((b) => ({
        state_code: b.state_code,
        city_slug: b.city_slug,
      }));
  }

  async getCityBoundaryCenter(
    stateCode: string,
    citySlug: string
  ): Promise<{ lat: number; lng: number } | null> {
    const uf = stateCode.trim().toUpperCase();
    const slug = citySlug.trim().toLowerCase();
    const match = this.boundaries.find(
      (b) =>
        b.active &&
        b.territory_type === "city" &&
        b.state_code === uf &&
        b.city_slug === slug
    );
    if (!match) return null;
    const [minLng, minLat, maxLng, maxLat] = match.bbox;
    return {
      lat: (minLat + maxLat) / 2,
      lng: (minLng + maxLng) / 2,
    };
  }

  async listUnlockedTerritoriesForSession(params: {
    sessionHash: string;
    month: string;
  }): Promise<{
    unlockedStateCodes: string[];
    unlockedNeighborhoodIds: string[];
  }> {
    const states = new Set<string>();
    const neighborhoods = new Set<string>();

    for (const s of this.scans) {
      if (
        s.session_hash === params.sessionHash &&
        s.season_month === params.month &&
        s.counted_for_dominio
      ) {
        if (s.detected_state_code) states.add(s.detected_state_code);
        if (s.detected_neighborhood_id) {
          neighborhoods.add(s.detected_neighborhood_id);
        }
      }
    }

    return {
      unlockedStateCodes: Array.from(states).sort(),
      unlockedNeighborhoodIds: Array.from(neighborhoods).sort(),
    };
  }
}
