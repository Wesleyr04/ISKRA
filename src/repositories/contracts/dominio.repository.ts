import type {
  CityMap,
  Neighborhood,
  Participant,
  PublicArtworkDTO,
} from "@/domain/types/circulation";
import type {
  LocationScope,
  LocationStatus,
  QrScanRecord,
  RegisterQrScanResult,
  ResolvedTerritory,
} from "@/domain/types/dominio";
import type { RateLimitCheckResult } from "@/repositories/contracts/circulation.repository";

export interface RegisterQrScanInput {
  readonly qrCode: string;
  readonly sessionHash: string;
  readonly maxForcePerArtwork: number;
  readonly locationScope: LocationScope;
  readonly locationStatus: LocationStatus;
  readonly detectedNeighborhoodId: string | null;
  readonly detectedCitySlug: string | null;
  readonly detectedStateCode: string | null;
  /** Índice hexagonal agregado (~750m); jamais coordenadas brutas de usuário. */
  readonly hexCellId?: string | null;
  readonly accuracyMeters: number | null;
  readonly preRejectionReason: string | null;
  readonly now?: Date;
}

export interface DominioMoralRankingRpcRow {
  readonly participant_id: string;
  readonly pontos_moral: number;
  readonly moral_pct: number;
  readonly distinct_artworks: number;
  readonly last_event_at: string;
}

export interface DominioMoralRegionRpcRow {
  readonly region_key: string;
  readonly participant_id: string;
  readonly pontos_moral: number;
  readonly moral_pct: number;
  readonly last_event_at: string;
}

export interface DominioCityNeighborhoodZoneRpcRow {
  readonly neighborhood_id: string;
  readonly neighborhood_name: string;
  readonly center_lat: number;
  readonly center_lng: number;
  readonly geojson_text: string | null;
}

export interface DominioRepository {
  findArtworkPreviewByQrCode(qrCode: string): Promise<{
    artwork: PublicArtworkDTO;
  } | null>;

  resolveTerritoryFromCoordinates(
    latitude: number,
    longitude: number,
    toleranceMeters?: number
  ): Promise<ResolvedTerritory | null>;

  registerQrScanAtomic(input: RegisterQrScanInput): Promise<RegisterQrScanResult>;

  consumeRateLimit(
    scope: string,
    bucketKey: string,
    windowSeconds: number,
    maxRequests: number
  ): Promise<RateLimitCheckResult>;

  listScansBySeasonMonth(month: string): Promise<QrScanRecord[]>;
  fetchDominioMoralRankingsRpc?(params: {
    month: string;
    scope: "br" | "state" | "city";
    state?: string | null;
    city?: string | null;
  }): Promise<DominioMoralRankingRpcRow[] | null>;
  fetchDominioMoralByRegionRpc?(params: {
    month: string;
    scope: "br" | "state" | "city";
    state?: string | null;
    city?: string | null;
  }): Promise<DominioMoralRegionRpcRow[] | null>;
  fetchCityNeighborhoodZonesRpc?(
    stateCode: string,
    citySlug: string
  ): Promise<DominioCityNeighborhoodZoneRpcRow[]>;
  listAllParticipantsPublic(): Promise<Participant[]>;
  listAllNeighborhoods(): Promise<Neighborhood[]>;
  listAllCityMaps(): Promise<CityMap[]>;
  listActiveCityBoundaries?(): Promise<
    Array<{ state_code: string; city_slug: string }>
  >;
  getCityBoundaryCenter?(
    stateCode: string,
    citySlug: string
  ): Promise<{ lat: number; lng: number } | null>;

  listUnlockedTerritoriesForSession(params: {
    sessionHash: string;
    month: string;
  }): Promise<{
    unlockedStateCodes: string[];
    unlockedNeighborhoodIds: string[];
  }>;
}
