import crypto from "node:crypto";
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
import { listRecentSeasonMonths } from "@/lib/dominio/season";
import type {
  AdminV4Repository,
  CreateNeighborhoodParams,
  UpdateArtworkPrintParams,
  UpsertCityMapParams,
} from "../contracts/admin-v4.repository";

export interface InMemoryAdminV4Seed {
  artworks?: AdminArtworkRow[];
  participants?: AdminParticipantRow[];
  pinHashes?: Record<string, string>;
  neighborhoods?: AdminTerritoryRow[];
  cityMaps?: CityMap[];
  auditLogs?: V4AdminAuditLog[];
  scansByMonth?: Record<
    string,
    {
      total: number;
      countedGeneral: number;
      countedTerritorial: number;
      nonLocalized: number;
      rejectedOrDuplicate: number;
    }
  >;
}

/**
 * Repositório administrativo v4.4 em memória para testes determinísticos
 * de moderação, prints, recuperação de PIN, territórios, city_maps e auditoria.
 */
export class InMemoryAdminV4Repository implements AdminV4Repository {
  readonly source = "memory" as const;

  readonly artworks = new Map<string, AdminArtworkRow>();
  readonly participants = new Map<string, AdminParticipantRow>();
  readonly pinHashes = new Map<string, string>();
  readonly neighborhoods = new Map<string, AdminTerritoryRow>();
  readonly cityMaps = new Map<string, CityMap>();
  readonly auditLogs: V4AdminAuditLog[] = [];
  readonly scansByMonth = new Map<
    string,
    {
      total: number;
      countedGeneral: number;
      countedTerritorial: number;
      nonLocalized: number;
      rejectedOrDuplicate: number;
    }
  >();

  constructor(seed?: InMemoryAdminV4Seed) {
    for (const a of seed?.artworks ?? []) this.artworks.set(a.id, a);
    for (const p of seed?.participants ?? []) this.participants.set(p.id, p);
    for (const [k, v] of Object.entries(seed?.pinHashes ?? {})) {
      this.pinHashes.set(k, v);
    }
    for (const n of seed?.neighborhoods ?? []) this.neighborhoods.set(n.id, n);
    for (const m of seed?.cityMaps ?? []) {
      this.cityMaps.set(`${m.state_code}:${m.city_slug}`, m);
    }
    for (const log of seed?.auditLogs ?? []) this.auditLogs.push(log);
    for (const [m, stats] of Object.entries(seed?.scansByMonth ?? {})) {
      this.scansByMonth.set(m, stats);
    }
  }

  async getOverview(month: string): Promise<AdminV4OverviewDTO> {
    const metrics = await this.getSeasonMetrics(month);
    return {
      data_source: "memory",
      month,
      available_months: listRecentSeasonMonths(12),
      metrics,
      artworks: Array.from(this.artworks.values()),
      participants: Array.from(this.participants.values()),
      neighborhoods: Array.from(this.neighborhoods.values()),
      city_maps: Array.from(this.cityMaps.values()),
      audit_logs: [...this.auditLogs].reverse(),
    };
  }

  async getSeasonMetrics(month: string): Promise<AdminSeasonMetrics> {
    const artworksByStatus = { pending: 0, published: 0, hidden: 0, deleted: 0 };
    let printsAvailableCount = 0;

    for (const a of this.artworks.values()) {
      artworksByStatus[a.status]++;
      if (a.status === "published" && a.print_available) printsAvailableCount++;
    }

    let pActive = 0;
    let pRestricted = 0;
    for (const p of this.participants.values()) {
      if (p.status === "active") pActive++;
      else pRestricted++;
    }

    let nbActive = 0;
    let nbInactive = 0;
    let activeBoundaries = 0;
    for (const n of this.neighborhoods.values()) {
      if (n.active) nbActive++;
      else nbInactive++;
      activeBoundaries += n.boundary_count;
    }

    const activeCityMaps = Array.from(this.cityMaps.values()).filter(
      (m) => m.map_active
    ).length;

    const scans = this.scansByMonth.get(month) ?? {
      total: 0,
      countedGeneral: 0,
      countedTerritorial: 0,
      nonLocalized: 0,
      rejectedOrDuplicate: 0,
    };

    return {
      month,
      artworks_by_status: artworksByStatus,
      prints_available_count: printsAvailableCount,
      participants_active: pActive,
      participants_restricted: pRestricted,
      active_neighborhoods: nbActive,
      inactive_neighborhoods: nbInactive,
      active_city_maps: activeCityMaps,
      active_boundaries: activeBoundaries,
      scans_total_events: scans.total,
      scans_counted_general: scans.countedGeneral,
      scans_counted_territorial: scans.countedTerritorial,
      scans_non_localized_general: scans.nonLocalized,
      scans_rejected_or_duplicate: scans.rejectedOrDuplicate,
      localization_rate_pct:
        scans.countedGeneral > 0
          ? Number(
              ((scans.countedTerritorial / scans.countedGeneral) * 100).toFixed(
                1
              )
            )
          : 0,
    };
  }

  async findAdminArtworkById(id: string): Promise<AdminArtworkRow | null> {
    return this.artworks.get(id) ?? null;
  }

  async updateArtworkStatus(
    artworkId: string,
    status: ArtworkStatus
  ): Promise<AdminArtworkRow | null> {
    const existing = this.artworks.get(artworkId);
    if (!existing) return null;
    const updated: AdminArtworkRow = {
      ...existing,
      status,
      updated_at: new Date().toISOString(),
    };
    this.artworks.set(artworkId, updated);
    return updated;
  }

  async updateArtworkPrint(
    params: UpdateArtworkPrintParams
  ): Promise<AdminArtworkRow | null> {
    const existing = this.artworks.get(params.artworkId);
    if (!existing) return null;
    const updated: AdminArtworkRow = {
      ...existing,
      print_available: params.printAvailable,
      print_price_cents: params.printPriceCents,
      print_info: params.printInfo,
      updated_at: new Date().toISOString(),
    };
    this.artworks.set(params.artworkId, updated);
    return updated;
  }

  async findAdminParticipantById(
    id: string
  ): Promise<AdminParticipantRow | null> {
    return this.participants.get(id) ?? null;
  }

  async updateParticipantStatus(
    participantId: string,
    status: ParticipantStatus
  ): Promise<AdminParticipantRow | null> {
    const existing = this.participants.get(participantId);
    if (!existing) return null;
    const updated: AdminParticipantRow = { ...existing, status };
    this.participants.set(participantId, updated);
    return updated;
  }

  async resetParticipantPinHash(
    participantId: string,
    newPinHash: string
  ): Promise<boolean> {
    const existing = this.participants.get(participantId);
    if (!existing) return false;
    this.pinHashes.set(participantId, newPinHash);
    this.participants.set(participantId, {
      ...existing,
      failed_attempts: 0,
      locked_until: null,
    });
    return true;
  }

  async findNeighborhoodById(id: string): Promise<AdminTerritoryRow | null> {
    return this.neighborhoods.get(id) ?? null;
  }

  async createNeighborhood(
    params: CreateNeighborhoodParams
  ): Promise<Neighborhood> {
    for (const existing of this.neighborhoods.values()) {
      if (
        existing.state_code === params.stateCode &&
        existing.city_slug === params.citySlug &&
        existing.slug === params.slug
      ) {
        throw new Error("NEIGHBORHOOD_CONFLICT");
      }
    }

    const row: AdminTerritoryRow = {
      id: crypto.randomUUID(),
      state_code: params.stateCode,
      city_name: params.cityName,
      city_slug: params.citySlug,
      name: params.name,
      slug: params.slug,
      svg_region_id: params.svgRegionId,
      active: true,
      display_order: params.displayOrder,
      created_at: new Date().toISOString(),
      boundary_count: 0,
      artworks_count: 0,
    };
    this.neighborhoods.set(row.id, row);
    return row;
  }

  async toggleNeighborhoodActive(
    id: string,
    active: boolean
  ): Promise<Neighborhood | null> {
    const existing = this.neighborhoods.get(id);
    if (!existing) return null;
    const updated: AdminTerritoryRow = { ...existing, active };
    this.neighborhoods.set(id, updated);
    return updated;
  }

  async upsertCityMap(params: UpsertCityMapParams): Promise<CityMap> {
    const key = `${params.stateCode}:${params.citySlug}`;
    const prev = this.cityMaps.get(key);
    const now = new Date().toISOString();
    const record: CityMap = {
      id: prev?.id ?? crypto.randomUUID(),
      state_code: params.stateCode,
      city_slug: params.citySlug,
      city_name: params.cityName,
      svg_asset_path: params.svgAssetPath,
      map_active: params.mapActive,
      created_at: prev?.created_at ?? now,
      updated_at: now,
    };
    this.cityMaps.set(key, record);
    return record;
  }

  async recordAuditLog(entry: {
    readonly adminId: string;
    readonly action: string;
    readonly entityType: string;
    readonly entityId: string;
    readonly changes: Record<string, unknown>;
    readonly reason?: string | null;
  }): Promise<V4AdminAuditLog> {
    const log: V4AdminAuditLog = {
      id: crypto.randomUUID(),
      admin_id: entry.adminId,
      action: entry.action,
      entity_type: entry.entityType,
      entity_id: entry.entityId,
      changes: entry.changes,
      reason: entry.reason ?? null,
      created_at: new Date().toISOString(),
    };
    this.auditLogs.push(log);
    return log;
  }
}
