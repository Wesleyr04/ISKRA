import type {
  AdminArtworkRow,
  AdminParticipantRow,
  AdminSeasonMetrics,
  AdminTerritoryRow,
  AdminV4OverviewDTO,
} from "@/domain/types/admin-v4";
import type {
  ArtworkStatus,
  CityMap,
  Neighborhood,
  ParticipantStatus,
  V4AdminAuditLog,
} from "@/domain/types/circulation";

export interface CreateNeighborhoodParams {
  readonly stateCode: string;
  readonly cityName: string;
  readonly citySlug: string;
  readonly name: string;
  readonly slug: string;
  readonly svgRegionId: string | null;
  readonly displayOrder: number;
}

export interface UpsertCityMapParams {
  readonly stateCode: string;
  readonly cityName: string;
  readonly citySlug: string;
  readonly svgAssetPath: string;
  readonly mapActive: boolean;
}

export interface UpdateArtworkPrintParams {
  readonly artworkId: string;
  readonly printAvailable: boolean;
  readonly printPriceCents: number | null;
  readonly printInfo: string | null;
}

export interface AdminV4Repository {
  readonly source: "supabase" | "memory";

  getOverview(month: string): Promise<AdminV4OverviewDTO>;
  getSeasonMetrics(month: string): Promise<AdminSeasonMetrics>;

  findAdminArtworkById(id: string): Promise<AdminArtworkRow | null>;
  updateArtworkStatus(
    artworkId: string,
    status: ArtworkStatus
  ): Promise<AdminArtworkRow | null>;
  updateArtworkPrint(
    params: UpdateArtworkPrintParams
  ): Promise<AdminArtworkRow | null>;

  findAdminParticipantById(id: string): Promise<AdminParticipantRow | null>;
  updateParticipantStatus(
    participantId: string,
    status: ParticipantStatus
  ): Promise<AdminParticipantRow | null>;
  resetParticipantPinHash(
    participantId: string,
    newPinHash: string
  ): Promise<boolean>;

  findNeighborhoodById(id: string): Promise<AdminTerritoryRow | null>;
  createNeighborhood(params: CreateNeighborhoodParams): Promise<Neighborhood>;
  toggleNeighborhoodActive(
    id: string,
    active: boolean
  ): Promise<Neighborhood | null>;

  upsertCityMap(params: UpsertCityMapParams): Promise<CityMap>;

  recordAuditLog(entry: {
    readonly adminId: string;
    readonly action: string;
    readonly entityType: string;
    readonly entityId: string;
    readonly changes: Record<string, unknown>;
    readonly reason?: string | null;
  }): Promise<V4AdminAuditLog>;
}
