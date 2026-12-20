import "server-only";
import type { SupabaseClient } from "@supabase/supabase-js";
import type {
  AdminArtworkImageInfo,
  AdminArtworkRow,
  AdminParticipantRow,
  AdminSeasonMetrics,
  AdminTerritoryRow,
  AdminV4OverviewDTO,
} from "@/domain/types/admin-v4";
import type {
  ArtworkMediaBucket,
  ArtworkStatus,
  CityMap,
  Neighborhood,
  ParticipantStatus,
  V4AdminAuditLog,
} from "@/domain/types/circulation";
import { deriveParticipantAccentColor } from "@/lib/circulation/vulgo";
import { listRecentSeasonMonths } from "@/lib/dominio/season";
import type {
  AdminV4Repository,
  CreateNeighborhoodParams,
  UpdateArtworkPrintParams,
  UpsertCityMapParams,
} from "../contracts/admin-v4.repository";

interface DbParticipant {
  id: string;
  vulgo: string;
  vulgo_slug: string;
  accent_color: string | null;
  status: ParticipantStatus;
  created_at: string;
}

interface DbCredential {
  participant_id: string;
  failed_attempts: number;
  locked_until: string | null;
}

interface DbNeighborhood {
  id: string;
  state_code: string;
  city_name: string;
  city_slug: string;
  name: string;
  slug: string;
  svg_region_id: string | null;
  active: boolean;
  display_order: number;
  created_at: string;
}

interface DbArtwork {
  id: string;
  participant_id: string;
  neighborhood_id: string;
  qr_code: string;
  slug: string;
  title: string;
  description: string;
  status: ArtworkStatus;
  audio_bucket: ArtworkMediaBucket | null;
  audio_path: string | null;
  audio_title: string | null;
  print_available: boolean;
  print_price_cents: number | null;
  print_info: string | null;
  created_at: string;
  updated_at: string;
}

interface DbImage {
  id: string;
  artwork_id: string;
  bucket: ArtworkMediaBucket;
  path: string;
  position: number;
  width: number;
  height: number;
}

interface DbContact {
  artwork_id: string;
  contact_value: string;
  created_at: string;
}

interface DbCityMap {
  id: string;
  state_code: string;
  city_slug: string;
  city_name: string;
  svg_asset_path: string;
  map_active: boolean;
  created_at: string;
  updated_at: string;
}

interface DbScanRow {
  counted_for_general_influence: boolean;
  counted_for_dominio: boolean;
}

interface DbBoundaryRow {
  neighborhood_id: string | null;
  active: boolean;
}

export class SupabaseAdminV4Repository implements AdminV4Repository {
  readonly source = "supabase" as const;

  constructor(private readonly client: SupabaseClient) {}

  private toNeighborhood(row: DbNeighborhood): Neighborhood {
    return {
      id: row.id,
      state_code: row.state_code.trim(),
      city_name: row.city_name,
      city_slug: row.city_slug,
      name: row.name,
      slug: row.slug,
      svg_region_id: row.svg_region_id,
      active: row.active,
      display_order: row.display_order,
      created_at: row.created_at,
    };
  }

  private toCityMap(row: DbCityMap): CityMap {
    return {
      id: row.id,
      state_code: row.state_code.trim(),
      city_slug: row.city_slug,
      city_name: row.city_name,
      svg_asset_path: row.svg_asset_path,
      map_active: row.map_active,
      created_at: row.created_at,
      updated_at: row.updated_at,
    };
  }

  private getImagePreviewUrl(bucket: ArtworkMediaBucket, path: string): string | null {
    if (bucket !== "iskra-media-public") {
      return null;
    }
    const { data } = this.client.storage.from(bucket).getPublicUrl(path);
    return data.publicUrl;
  }

  async getOverview(month: string): Promise<AdminV4OverviewDTO> {
    const [
      artworksRes,
      imagesRes,
      contactsRes,
      participantsRes,
      credsRes,
      neighborhoodsRes,
      cityMapsRes,
      boundariesRes,
      scansRes,
      auditRes,
    ] = await Promise.all([
      this.client
        .from("artworks")
        .select("*")
        .order("created_at", { ascending: false })
        .limit(300),
      this.client
        .from("artwork_images")
        .select("id, artwork_id, bucket, path, position, width, height")
        .order("position", { ascending: true }),
      this.client
        .from("artwork_contacts")
        .select("artwork_id, contact_value, created_at"),
      this.client
        .from("participants")
        .select("*")
        .order("created_at", { ascending: false })
        .limit(300),
      this.client
        .from("participant_credentials")
        .select("participant_id, failed_attempts, locked_until"),
      this.client
        .from("neighborhoods")
        .select("*")
        .order("state_code", { ascending: true })
        .order("city_name", { ascending: true })
        .order("display_order", { ascending: true })
        .order("name", { ascending: true }),
      this.client
        .from("city_maps")
        .select("*")
        .order("state_code", { ascending: true })
        .order("city_name", { ascending: true }),
      this.client
        .from("territory_boundaries")
        .select("neighborhood_id, active")
        .eq("active", true),
      this.client
        .from("qr_scans")
        .select("counted_for_general_influence, counted_for_dominio")
        .eq("season_month", month),
      this.client
        .from("admin_audit_logs")
        .select("*")
        .order("created_at", { ascending: false })
        .limit(100),
    ]);

    const artworksRaw = (artworksRes.data ?? []) as DbArtwork[];
    const imagesRaw = (imagesRes.data ?? []) as DbImage[];
    const contactsRaw = (contactsRes.data ?? []) as DbContact[];
    const participantsRaw = (participantsRes.data ?? []) as DbParticipant[];
    const credsRaw = (credsRes.data ?? []) as DbCredential[];
    const neighborhoodsRaw = (neighborhoodsRes.data ?? []) as DbNeighborhood[];
    const cityMapsRaw = (cityMapsRes.data ?? []) as DbCityMap[];
    const boundariesRaw = (boundariesRes.data ?? []) as DbBoundaryRow[];
    const scansRaw = (scansRes.data ?? []) as DbScanRow[];
    const auditLogs = (auditRes.data ?? []) as V4AdminAuditLog[];

    const participantById = new Map<string, DbParticipant>(
      participantsRaw.map((p) => [p.id, p])
    );
    const credByParticipant = new Map<string, DbCredential>(
      credsRaw.map((c) => [c.participant_id, c])
    );
    const nbById = new Map<string, DbNeighborhood>(
      neighborhoodsRaw.map((n) => [n.id, n])
    );
    const contactByArtwork = new Map<string, DbContact>(
      contactsRaw.map((c) => [c.artwork_id, c])
    );

    const imagesByArtwork = new Map<string, AdminArtworkImageInfo[]>();
    for (const img of imagesRaw) {
      const list = imagesByArtwork.get(img.artwork_id) ?? [];
      list.push({
        id: img.id,
        bucket: img.bucket,
        path: img.path,
        position: img.position as 0 | 1 | 2,
        width: img.width,
        height: img.height,
        preview_url: this.getImagePreviewUrl(img.bucket, img.path),
      });
      imagesByArtwork.set(img.artwork_id, list);
    }

    const artworksByParticipant = new Map<string, DbArtwork[]>();
    const artworksCountByNb = new Map<string, number>();
    const artworksByStatus = { pending: 0, published: 0, hidden: 0, deleted: 0 };
    let printsAvailableCount = 0;

    const artworks: AdminArtworkRow[] = [];
    for (const art of artworksRaw) {
      artworksByStatus[art.status]++;
      if (art.status === "published" && art.print_available) {
        printsAvailableCount++;
      }

      const pList = artworksByParticipant.get(art.participant_id) ?? [];
      pList.push(art);
      artworksByParticipant.set(art.participant_id, pList);
      artworksCountByNb.set(
        art.neighborhood_id,
        (artworksCountByNb.get(art.neighborhood_id) ?? 0) + 1
      );

      const p = participantById.get(art.participant_id);
      const nb = nbById.get(art.neighborhood_id);
      if (!p || !nb) continue;

      const imgs = imagesByArtwork.get(art.id) ?? [];
      const hasPrivateMedia =
        imgs.some((i) => i.bucket === "iskra-media-private") ||
        art.audio_bucket === "iskra-media-private";

      artworks.push({
        id: art.id,
        slug: art.slug,
        qr_code: art.qr_code,
        title: art.title,
        description: art.description,
        status: art.status,
        participant: {
          id: p.id,
          vulgo: p.vulgo,
          vulgo_slug: p.vulgo_slug,
          status: p.status,
          accent_color:
            p.accent_color ?? deriveParticipantAccentColor(p.vulgo_slug),
        },
        neighborhood: {
          id: nb.id,
          state_code: nb.state_code.trim(),
          city_name: nb.city_name,
          city_slug: nb.city_slug,
          name: nb.name,
          active: nb.active,
        },
        images: imgs,
        has_private_media: hasPrivateMedia,
        audio_bucket: art.audio_bucket,
        audio_path: art.audio_path,
        audio_title: art.audio_title,
        print_available: art.print_available,
        print_price_cents: art.print_price_cents,
        print_info: art.print_info,
        contact_value: contactByArtwork.get(art.id)?.contact_value ?? null,
        created_at: art.created_at,
        updated_at: art.updated_at,
      });
    }

    let participantsActive = 0;
    let participantsRestricted = 0;
    const participants: AdminParticipantRow[] = participantsRaw.map((p) => {
      if (p.status === "active") participantsActive++;
      else participantsRestricted++;

      const pArtworks = artworksByParticipant.get(p.id) ?? [];
      const cred = credByParticipant.get(p.id);
      const recoveryContacts = pArtworks
        .map((a) => {
          const c = contactByArtwork.get(a.id);
          if (!c) return null;
          return {
            artwork_id: a.id,
            artwork_title: a.title,
            contact_value: c.contact_value,
            created_at: c.created_at,
          };
        })
        .filter((x): x is NonNullable<typeof x> => x !== null);

      return {
        id: p.id,
        vulgo: p.vulgo,
        vulgo_slug: p.vulgo_slug,
        accent_color:
          p.accent_color ?? deriveParticipantAccentColor(p.vulgo_slug),
        status: p.status,
        created_at: p.created_at,
        artworks_count: pArtworks.length,
        published_artworks_count: pArtworks.filter(
          (a) => a.status === "published"
        ).length,
        failed_attempts: cred?.failed_attempts ?? 0,
        locked_until: cred?.locked_until ?? null,
        recovery_contacts: recoveryContacts,
      };
    });

    const boundaryCountByNb = new Map<string, number>();
    for (const b of boundariesRaw) {
      if (b.neighborhood_id) {
        boundaryCountByNb.set(
          b.neighborhood_id,
          (boundaryCountByNb.get(b.neighborhood_id) ?? 0) + 1
        );
      }
    }

    let activeNeighborhoods = 0;
    let inactiveNeighborhoods = 0;
    const neighborhoods: AdminTerritoryRow[] = neighborhoodsRaw.map((n) => {
      if (n.active) activeNeighborhoods++;
      else inactiveNeighborhoods++;
      return {
        ...this.toNeighborhood(n),
        boundary_count: boundaryCountByNb.get(n.id) ?? 0,
        artworks_count: artworksCountByNb.get(n.id) ?? 0,
      };
    });

    const cityMaps = cityMapsRaw.map((m) => this.toCityMap(m));

    let scansCountedGeneral = 0;
    let scansCountedTerritorial = 0;
    let scansNonLocalized = 0;
    let scansRejectedOrDup = 0;
    for (const s of scansRaw) {
      if (s.counted_for_general_influence) {
        scansCountedGeneral++;
        if (s.counted_for_dominio) scansCountedTerritorial++;
        else scansNonLocalized++;
      } else {
        scansRejectedOrDup++;
      }
    }

    const localizationRatePct =
      scansCountedGeneral > 0
        ? Number(
            ((scansCountedTerritorial / scansCountedGeneral) * 100).toFixed(1)
          )
        : 0;

    return {
      data_source: "supabase",
      month,
      available_months: listRecentSeasonMonths(12),
      metrics: {
        month,
        artworks_by_status: artworksByStatus,
        prints_available_count: printsAvailableCount,
        participants_active: participantsActive,
        participants_restricted: participantsRestricted,
        active_neighborhoods: activeNeighborhoods,
        inactive_neighborhoods: inactiveNeighborhoods,
        active_city_maps: cityMaps.filter((m) => m.map_active).length,
        active_boundaries: boundariesRaw.length,
        scans_total_events: scansRaw.length,
        scans_counted_general: scansCountedGeneral,
        scans_counted_territorial: scansCountedTerritorial,
        scans_non_localized_general: scansNonLocalized,
        scans_rejected_or_duplicate: scansRejectedOrDup,
        localization_rate_pct: localizationRatePct,
      },
      artworks,
      participants,
      neighborhoods,
      city_maps: cityMaps,
      audit_logs: auditLogs,
    };
  }

  async getSeasonMetrics(month: string): Promise<AdminSeasonMetrics> {
    const overview = await this.getOverview(month);
    return overview.metrics;
  }

  async findAdminArtworkById(id: string): Promise<AdminArtworkRow | null> {
    const { data: art, error } = await this.client
      .from("artworks")
      .select("*")
      .eq("id", id)
      .maybeSingle();

    if (error || !art) return null;
    const dbArt = art as DbArtwork;

    const [pRes, nbRes, imgsRes, contactRes] = await Promise.all([
      this.client
        .from("participants")
        .select("*")
        .eq("id", dbArt.participant_id)
        .maybeSingle(),
      this.client
        .from("neighborhoods")
        .select("*")
        .eq("id", dbArt.neighborhood_id)
        .maybeSingle(),
      this.client
        .from("artwork_images")
        .select("id, artwork_id, bucket, path, position, width, height")
        .eq("artwork_id", dbArt.id)
        .order("position", { ascending: true }),
      this.client
        .from("artwork_contacts")
        .select("artwork_id, contact_value, created_at")
        .eq("artwork_id", dbArt.id)
        .maybeSingle(),
    ]);

    const p = pRes.data as DbParticipant | null;
    const nb = nbRes.data as DbNeighborhood | null;
    if (!p || !nb) return null;

    const imgs: AdminArtworkImageInfo[] = ((imgsRes.data ?? []) as DbImage[]).map(
      (img) => ({
        id: img.id,
        bucket: img.bucket,
        path: img.path,
        position: img.position as 0 | 1 | 2,
        width: img.width,
        height: img.height,
        preview_url: this.getImagePreviewUrl(img.bucket, img.path),
      })
    );

    return {
      id: dbArt.id,
      slug: dbArt.slug,
      qr_code: dbArt.qr_code,
      title: dbArt.title,
      description: dbArt.description,
      status: dbArt.status,
      participant: {
        id: p.id,
        vulgo: p.vulgo,
        vulgo_slug: p.vulgo_slug,
        status: p.status,
        accent_color:
          p.accent_color ?? deriveParticipantAccentColor(p.vulgo_slug),
      },
      neighborhood: {
        id: nb.id,
        state_code: nb.state_code.trim(),
        city_name: nb.city_name,
        city_slug: nb.city_slug,
        name: nb.name,
        active: nb.active,
      },
      images: imgs,
      has_private_media:
        imgs.some((i) => i.bucket === "iskra-media-private") ||
        dbArt.audio_bucket === "iskra-media-private",
      audio_bucket: dbArt.audio_bucket,
      audio_path: dbArt.audio_path,
      audio_title: dbArt.audio_title,
      print_available: dbArt.print_available,
      print_price_cents: dbArt.print_price_cents,
      print_info: dbArt.print_info,
      contact_value:
        (contactRes.data as DbContact | null)?.contact_value ?? null,
      created_at: dbArt.created_at,
      updated_at: dbArt.updated_at,
    };
  }

  async updateArtworkStatus(
    artworkId: string,
    status: ArtworkStatus
  ): Promise<AdminArtworkRow | null> {
    const { error } = await this.client
      .from("artworks")
      .update({ status })
      .eq("id", artworkId);

    if (error) {
      throw new Error(`Failed to update artwork status: ${error.message}`);
    }
    return this.findAdminArtworkById(artworkId);
  }

  async updateArtworkPrint(
    params: UpdateArtworkPrintParams
  ): Promise<AdminArtworkRow | null> {
    const { error } = await this.client
      .from("artworks")
      .update({
        print_available: params.printAvailable,
        print_price_cents: params.printAvailable
          ? params.printPriceCents
          : params.printPriceCents,
        print_info: params.printInfo,
      })
      .eq("id", params.artworkId);

    if (error) {
      throw new Error(`Failed to update artwork print: ${error.message}`);
    }
    return this.findAdminArtworkById(params.artworkId);
  }

  async findAdminParticipantById(
    id: string
  ): Promise<AdminParticipantRow | null> {
    const { data: p, error } = await this.client
      .from("participants")
      .select("*")
      .eq("id", id)
      .maybeSingle();

    if (error || !p) return null;
    const dbP = p as DbParticipant;

    const [credRes, artsRes] = await Promise.all([
      this.client
        .from("participant_credentials")
        .select("participant_id, failed_attempts, locked_until")
        .eq("participant_id", id)
        .maybeSingle(),
      this.client
        .from("artworks")
        .select("id, title, status")
        .eq("participant_id", id),
    ]);

    const arts = (artsRes.data ?? []) as {
      id: string;
      title: string;
      status: ArtworkStatus;
    }[];
    const artIds = arts.map((a) => a.id);

    const contactsMap = new Map<string, DbContact>();
    if (artIds.length > 0) {
      const { data: contacts } = await this.client
        .from("artwork_contacts")
        .select("artwork_id, contact_value, created_at")
        .in("artwork_id", artIds);
      for (const c of (contacts ?? []) as DbContact[]) {
        contactsMap.set(c.artwork_id, c);
      }
    }

    const cred = credRes.data as DbCredential | null;

    return {
      id: dbP.id,
      vulgo: dbP.vulgo,
      vulgo_slug: dbP.vulgo_slug,
      accent_color:
        dbP.accent_color ?? deriveParticipantAccentColor(dbP.vulgo_slug),
      status: dbP.status,
      created_at: dbP.created_at,
      artworks_count: arts.length,
      published_artworks_count: arts.filter((a) => a.status === "published")
        .length,
      failed_attempts: cred?.failed_attempts ?? 0,
      locked_until: cred?.locked_until ?? null,
      recovery_contacts: arts
        .map((a) => {
          const c = contactsMap.get(a.id);
          if (!c) return null;
          return {
            artwork_id: a.id,
            artwork_title: a.title,
            contact_value: c.contact_value,
            created_at: c.created_at,
          };
        })
        .filter((x): x is NonNullable<typeof x> => x !== null),
    };
  }

  async updateParticipantStatus(
    participantId: string,
    status: ParticipantStatus
  ): Promise<AdminParticipantRow | null> {
    const { error } = await this.client
      .from("participants")
      .update({ status })
      .eq("id", participantId);

    if (error) {
      throw new Error(`Failed to update participant status: ${error.message}`);
    }
    return this.findAdminParticipantById(participantId);
  }

  async resetParticipantPinHash(
    participantId: string,
    newPinHash: string
  ): Promise<boolean> {
    const { data, error } = await this.client
      .from("participant_credentials")
      .update({
        pin_hash: newPinHash,
        failed_attempts: 0,
        locked_until: null,
        updated_at: new Date().toISOString(),
      })
      .eq("participant_id", participantId)
      .select("participant_id")
      .maybeSingle();

    if (error) {
      throw new Error(`Failed to reset participant PIN: ${error.message}`);
    }
    return Boolean(data);
  }

  async findNeighborhoodById(id: string): Promise<AdminTerritoryRow | null> {
    const { data, error } = await this.client
      .from("neighborhoods")
      .select("*")
      .eq("id", id)
      .maybeSingle();

    if (error || !data) return null;
    const nb = this.toNeighborhood(data as DbNeighborhood);

    const [bRes, aRes] = await Promise.all([
      this.client
        .from("territory_boundaries")
        .select("id", { count: "exact", head: true })
        .eq("neighborhood_id", id)
        .eq("active", true),
      this.client
        .from("artworks")
        .select("id", { count: "exact", head: true })
        .eq("neighborhood_id", id),
    ]);

    return {
      ...nb,
      boundary_count: bRes.count ?? 0,
      artworks_count: aRes.count ?? 0,
    };
  }

  async createNeighborhood(
    params: CreateNeighborhoodParams
  ): Promise<Neighborhood> {
    const { data, error } = await this.client
      .from("neighborhoods")
      .insert({
        state_code: params.stateCode,
        city_name: params.cityName,
        city_slug: params.citySlug,
        name: params.name,
        slug: params.slug,
        svg_region_id: params.svgRegionId,
        active: true,
        display_order: params.displayOrder,
      })
      .select("*")
      .single();

    if (error || !data) {
      if (error?.code === "23505") {
        throw new Error("NEIGHBORHOOD_CONFLICT");
      }
      throw new Error(
        `Failed to create neighborhood: ${error?.message ?? "unknown"}`
      );
    }

    return this.toNeighborhood(data as DbNeighborhood);
  }

  async toggleNeighborhoodActive(
    id: string,
    active: boolean
  ): Promise<Neighborhood | null> {
    const { data, error } = await this.client
      .from("neighborhoods")
      .update({ active })
      .eq("id", id)
      .select("*")
      .maybeSingle();

    if (error) {
      throw new Error(`Failed to toggle neighborhood: ${error.message}`);
    }
    if (!data) return null;
    return this.toNeighborhood(data as DbNeighborhood);
  }

  async upsertCityMap(params: UpsertCityMapParams): Promise<CityMap> {
    const { data, error } = await this.client
      .from("city_maps")
      .upsert(
        {
          state_code: params.stateCode,
          city_slug: params.citySlug,
          city_name: params.cityName,
          svg_asset_path: params.svgAssetPath,
          map_active: params.mapActive,
        },
        { onConflict: "state_code,city_slug" }
      )
      .select("*")
      .single();

    if (error || !data) {
      throw new Error(
        `Failed to upsert city_map: ${error?.message ?? "unknown"}`
      );
    }
    return this.toCityMap(data as DbCityMap);
  }

  async recordAuditLog(entry: {
    readonly adminId: string;
    readonly action: string;
    readonly entityType: string;
    readonly entityId: string;
    readonly changes: Record<string, unknown>;
    readonly reason?: string | null;
  }): Promise<V4AdminAuditLog> {
    const { data, error } = await this.client
      .from("admin_audit_logs")
      .insert({
        admin_id: entry.adminId,
        action: entry.action,
        entity_type: entry.entityType,
        entity_id: entry.entityId,
        changes: entry.changes,
        reason: entry.reason ?? null,
      })
      .select("*")
      .single();

    if (error || !data) {
      throw new Error(
        `Failed to record admin_audit_log: ${error?.message ?? "unknown"}`
      );
    }

    return data as V4AdminAuditLog;
  }
}
