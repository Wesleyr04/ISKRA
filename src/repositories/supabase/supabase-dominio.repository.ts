import "server-only";
import type { SupabaseClient } from "@supabase/supabase-js";
import type {
  ArtworkMediaBucket,
  ArtworkStatus,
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
import { buildQrPublicUrl, deriveParticipantAccentColor } from "@/lib/circulation/vulgo";
import { getPublicSupabaseEnv } from "@/lib/env";
import type { RateLimitCheckResult } from "@/repositories/contracts/circulation.repository";
import {
  MORAL_WEIGHT_ACTIVE_ARTWORK,
  MORAL_WEIGHT_INTERACTION,
  MORAL_WEIGHT_QR_ACCESS,
} from "@/lib/dominio/moral-formula";
import type {
  DominioCityNeighborhoodZoneRpcRow,
  DominioMoralRankingRpcRow,
  DominioMoralRegionRpcRow,
  DominioRepository,
  RegisterQrScanInput,
} from "@/repositories/contracts/dominio.repository";
import { SupabaseCirculationStorage } from "@/repositories/supabase/supabase-circulation.repository";

interface JoinedQrArtworkRow {
  id: string;
  slug: string;
  qr_code: string;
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
  participants: {
    vulgo: string;
    vulgo_slug: string;
    accent_color: string | null;
  };
  neighborhoods: {
    id: string;
    state_code: string;
    city_name: string;
    city_slug: string;
    name: string;
    slug: string;
  };
  artwork_images: Array<{
    id: string;
    bucket: ArtworkMediaBucket;
    path: string;
    position: 0 | 1 | 2;
    width: number;
    height: number;
  }>;
}

export class SupabaseDominioRepository implements DominioRepository {
  private readonly storage: SupabaseCirculationStorage;
  private readonly siteUrl: string;

  constructor(private readonly client: SupabaseClient, siteUrl?: string) {
    this.storage = new SupabaseCirculationStorage(client);
    this.siteUrl = siteUrl || getPublicSupabaseEnv().siteUrl;
  }

  async findArtworkPreviewByQrCode(
    qrCode: string
  ): Promise<{ artwork: PublicArtworkDTO } | null> {
    const { data, error } = await this.client
      .from("artworks")
      .select(
        `
        id, slug, qr_code, title, description, status,
        audio_bucket, audio_path, audio_title,
        print_available, print_price_cents, print_info, created_at,
        participants!inner(vulgo, vulgo_slug, accent_color),
        neighborhoods!inner(id, state_code, city_name, city_slug, name, slug),
        artwork_images(id, bucket, path, position, width, height)
      `
      )
      .eq("qr_code", qrCode)
      .maybeSingle();

    if (error) throw new Error(error.message);
    if (!data) return null;

    const row = data as unknown as JoinedQrArtworkRow;
    const sortedImages = [...(row.artwork_images ?? [])].sort(
      (a, b) => a.position - b.position
    );

    return {
      artwork: {
        id: row.id,
        slug: row.slug,
        qr_code: row.qr_code,
        qr_url: buildQrPublicUrl(row.qr_code, this.siteUrl),
        title: row.title,
        description: row.description,
        status: row.status,
        created_at: row.created_at,
        participant: {
          vulgo: row.participants.vulgo,
          vulgo_slug: row.participants.vulgo_slug,
          accent_color:
            row.participants.accent_color ??
            deriveParticipantAccentColor(row.participants.vulgo_slug),
        },
        neighborhood: {
          id: row.neighborhoods.id,
          state_code: row.neighborhoods.state_code.trim(),
          city_name: row.neighborhoods.city_name,
          city_slug: row.neighborhoods.city_slug,
          name: row.neighborhoods.name,
          slug: row.neighborhoods.slug,
        },
        images: sortedImages.map((img) => ({
          id: img.id,
          position: img.position,
          url: this.storage.getPublicUrl(img.bucket, img.path),
          width: img.width,
          height: img.height,
        })),
        audio:
          row.audio_bucket && row.audio_path
            ? {
                url: this.storage.getPublicUrl(row.audio_bucket, row.audio_path),
                title: row.audio_title,
              }
            : null,
        print: row.print_available
          ? {
              available: true,
              price_cents: row.print_price_cents,
              info: row.print_info,
            }
          : null,
      },
    };
  }

  async resolveTerritoryFromCoordinates(
    latitude: number,
    longitude: number,
    toleranceMeters = 75
  ): Promise<ResolvedTerritory | null> {
    const safeTolerance = Math.min(150, Math.max(0, Math.round(toleranceMeters)));
    let { data, error } = await this.client.rpc("resolve_territory_from_point", {
      p_lat: latitude,
      p_lng: longitude,
      p_tolerance_meters: safeTolerance,
    });

    // Compatibilidade segura caso a migration 202701010001 ainda não tenha sido aplicada no remoto
    if (
      error &&
      (error.code === "PGRST202" ||
        error.code === "42883" ||
        /p_tolerance_meters/i.test(error.message ?? ""))
    ) {
      const fallback = await this.client.rpc("resolve_territory_from_point", {
        p_lat: latitude,
        p_lng: longitude,
      });
      data = fallback.data;
      error = fallback.error;
    }

    if (error) {
      throw new Error(`Erro ao resolver território PostGIS: ${error.message}`);
    }
    if (!Array.isArray(data) || data.length === 0) {
      return null;
    }

    const row = data[0] as {
      location_scope: LocationScope;
      detected_neighborhood_id: string | null;
      detected_city_slug: string | null;
      detected_state_code: string | null;
    };

    return {
      location_scope: row.location_scope,
      detected_neighborhood_id: row.detected_neighborhood_id,
      detected_city_slug: row.detected_city_slug,
      detected_state_code: row.detected_state_code?.trim() ?? null,
    };
  }

  async registerQrScanAtomic(
    input: RegisterQrScanInput
  ): Promise<RegisterQrScanResult> {
    const baseArgs = {
      p_qr_code: input.qrCode,
      p_session_hash: input.sessionHash,
      p_max_force_per_artwork: input.maxForcePerArtwork,
      p_location_scope: input.locationScope,
      p_location_status: input.locationStatus,
      p_detected_neighborhood_id: input.detectedNeighborhoodId,
      p_detected_city_slug: input.detectedCitySlug,
      p_detected_state_code: input.detectedStateCode,
      p_accuracy_meters: input.accuracyMeters,
      p_pre_rejection_reason: input.preRejectionReason,
    };

    let { data, error } = await this.client.rpc("register_qr_scan", {
      ...baseArgs,
      p_hex_cell_id: input.hexCellId ?? null,
    });

    // Compatibilidade segura caso a migration 202612280003 ainda não tenha sido aplicada no remoto
    if (
      error &&
      (error.code === "PGRST202" ||
        error.code === "42883" ||
        /p_hex_cell_id/i.test(error.message ?? ""))
    ) {
      const fallback = await this.client.rpc("register_qr_scan", baseArgs);
      data = fallback.data;
      error = fallback.error;
    }

    if (error || !Array.isArray(data) || data.length === 0) {
      throw new Error(
        `Falha ao executar register_qr_scan: ${error?.message ?? "resposta vazia"}`
      );
    }

    return data[0] as RegisterQrScanResult;
  }

  async consumeRateLimit(
    scope: string,
    bucketKey: string,
    windowSeconds: number,
    maxRequests: number
  ): Promise<RateLimitCheckResult> {
    const { data, error } = await this.client.rpc("consume_security_rate_limit", {
      p_scope: scope,
      p_bucket_key: bucketKey,
      p_window_seconds: windowSeconds,
      p_max_requests: maxRequests,
    });

    if (error || !Array.isArray(data) || data.length === 0) {
      throw new Error(error?.message ?? "Falha de rate limit");
    }

    const row = data[0] as {
      allowed: boolean;
      current_count: number;
      retry_after_seconds: number;
    };

    return {
      allowed: row.allowed,
      currentCount: row.current_count,
      retryAfterSeconds: row.retry_after_seconds,
    };
  }

  /**
   * Executa a RPC SQL com CTEs separadas (`get_dominio_moral_rankings`):
   * `pontos_moral = (acessos_qr * 10) + (obras_ativas * 3) + (interacoes * 0.5)`
   * Retorna `null` se a migration `202701020003` ainda não estiver ativa no remoto.
   */
  async fetchDominioMoralRankingsRpc(params: {
    month: string;
    scope: "br" | "state" | "city";
    state?: string | null;
    city?: string | null;
  }): Promise<DominioMoralRankingRpcRow[] | null> {
    try {
      const { data, error } = await this.client.rpc(
        "get_dominio_moral_rankings",
        {
          p_month: params.month,
          p_scope: params.scope,
          p_state: params.state ?? null,
          p_city: params.city ?? null,
        }
      );
      if (error || !Array.isArray(data)) return null;
      return (data as Array<Record<string, unknown>>).map((row) => ({
        participant_id: String(row.participant_id ?? ""),
        pontos_moral: Number(row.pontos_moral ?? 0),
        moral_pct: Number(row.moral_pct ?? 0),
        distinct_artworks: Number(row.distinct_artworks ?? 0),
        last_event_at: String(row.last_event_at ?? ""),
      }));
    } catch {
      return null;
    }
  }

  /**
   * Executa a RPC SQL com CTEs separadas por região (`get_dominio_moral_by_region`):
   * retorna a participação de Moral (%) de cada nome por estado (escopo `br`) ou bairro (`city`).
   */
  async fetchDominioMoralByRegionRpc(params: {
    month: string;
    scope: "br" | "state" | "city";
    state?: string | null;
    city?: string | null;
  }): Promise<DominioMoralRegionRpcRow[] | null> {
    try {
      const { data, error } = await this.client.rpc(
        "get_dominio_moral_by_region",
        {
          p_month: params.month,
          p_scope: params.scope,
          p_state: params.state ?? null,
          p_city: params.city ?? null,
        }
      );
      if (error || !Array.isArray(data)) return null;
      return (data as Array<Record<string, unknown>>).map((row) => ({
        region_key: String(row.region_key ?? "").trim(),
        participant_id: String(row.participant_id ?? ""),
        pontos_moral: Number(row.pontos_moral ?? 0),
        moral_pct: Number(row.moral_pct ?? 0),
        last_event_at: String(row.last_event_at ?? ""),
      }));
    } catch {
      return null;
    }
  }

  /**
   * Busca polígonos simplificados de bairros via PostGIS (`get_dominio_city_neighborhood_zones`)
   * para o mapa ampliado `BAIRROS & RUAS`.
   */
  async fetchCityNeighborhoodZonesRpc(
    stateCode: string,
    citySlug: string
  ): Promise<DominioCityNeighborhoodZoneRpcRow[]> {
    try {
      const { data, error } = await this.client.rpc(
        "get_dominio_city_neighborhood_zones",
        {
          p_state_code: stateCode.trim().toUpperCase(),
          p_city_slug: citySlug.trim().toLowerCase(),
        }
      );
      if (error || !Array.isArray(data)) return [];
      return (data as Array<Record<string, unknown>>)
        .map((row) => ({
          neighborhood_id: String(row.neighborhood_id ?? ""),
          neighborhood_name: String(row.neighborhood_name ?? "Bairro").trim(),
          center_lat: Number(row.center_lat),
          center_lng: Number(row.center_lng),
          geojson_text:
            typeof row.geojson_text === "string" && row.geojson_text.trim()
              ? row.geojson_text
              : null,
        }))
        .filter(
          (row) =>
            Boolean(row.neighborhood_id) &&
            Number.isFinite(row.center_lat) &&
            Number.isFinite(row.center_lng)
        );
    } catch {
      return [];
    }
  }

  /**
   * Carrega separadamente (em consultas isoladas, zero JOIN multiplicador) as 3 fontes
   * da fórmula definitiva de Moral:
   * - Acessos válidos via QR Code (`qr_scans`): peso `+10`
   * - Obras ativas publicadas (`artworks.status = 'published'`): peso `+3`
   * - Interações válidas (`artwork_pins.status = 'active'` e `collection_items` em obras publicadas): peso `+0.5`
   * Alimenta o mapa hexagonal (`DominioHexMap`) e atua como fallback idêntico às RPCs SQL.
   */
  async listScansBySeasonMonth(month: string): Promise<QrScanRecord[]> {
    const spMonthFormatter = new Intl.DateTimeFormat("en-CA", {
      timeZone: "America/Sao_Paulo",
      year: "numeric",
      month: "2-digit",
    });

    const [qrRes, artworksRes, pinsRes, collectionsRes, neighborhoods] =
      await Promise.all([
        this.client
          .from("qr_scans")
          .select(
            "id, artwork_id, participant_id, origin_neighborhood_id, detected_neighborhood_id, detected_city_slug, detected_state_code, hex_cell_id, location_scope, location_status, accuracy_meters, season_month, session_hash, counted_for_general_influence, counted_for_dominio, rejection_reason, created_at"
          )
          .eq("season_month", month)
          .eq("counted_for_general_influence", true)
          .eq("counted_for_dominio", true)
          .order("created_at", { ascending: true }),
        this.client
          .from("artworks")
          .select("id, participant_id, neighborhood_id, created_at")
          .eq("status", "published")
          .order("created_at", { ascending: true }),
        this.client
          .from("artwork_pins")
          .select(
            "id, artwork_id, participant_id, hex_cell_id, detected_state_code, detected_city_slug, detected_neighborhood_id, created_at"
          )
          .eq("status", "active")
          .order("created_at", { ascending: true }),
        this.client
          .from("collection_items")
          .select("id, artwork_id, participant_id, created_at")
          .order("created_at", { ascending: true }),
        this.listAllNeighborhoods().catch(() => [] as Neighborhood[]),
      ]);

    const neighborhoodById = new Map<string, Neighborhood>();
    for (const nb of neighborhoods) {
      neighborhoodById.set(nb.id, nb);
    }

    const publishedArtworksById = new Map<
      string,
      {
        id: string;
        participant_id: string;
        neighborhood_id: string;
        created_at: string;
      }
    >();
    if (!artworksRes.error && Array.isArray(artworksRes.data)) {
      for (const art of artworksRes.data as Array<{
        id: string;
        participant_id: string;
        neighborhood_id: string;
        created_at: string;
      }>) {
        if (art.id) publishedArtworksById.set(art.id, art);
      }
    }

    const moralEvents: QrScanRecord[] = [];
    const seenEventIds = new Set<string>();

    // 1. Acessos válidos via QR Code (+10)
    if (!qrRes.error && Array.isArray(qrRes.data)) {
      for (const row of qrRes.data as unknown as QrScanRecord[]) {
        const key = `qr:${row.id}`;
        if (!row.id || seenEventIds.has(key)) continue;
        seenEventIds.add(key);
        moralEvents.push({
          ...row,
          id: key,
          hex_cell_id: row.hex_cell_id ?? null,
          detected_state_code: row.detected_state_code?.trim() ?? null,
          moral_weight: MORAL_WEIGHT_QR_ACCESS,
        });
      }
    }

    // 2. Publicações de obras ativas (+3)
    for (const art of publishedArtworksById.values()) {
      const artMonth = spMonthFormatter
        .format(new Date(art.created_at))
        .slice(0, 7);
      if (artMonth > month) continue;

      const nb = neighborhoodById.get(art.neighborhood_id);
      if (!nb) continue;

      const key = `artwork:${art.id}`;
      if (seenEventIds.has(key)) continue;
      seenEventIds.add(key);

      moralEvents.push({
        id: key,
        artwork_id: art.id,
        participant_id: art.participant_id,
        origin_neighborhood_id: nb.id,
        detected_neighborhood_id: nb.id,
        detected_city_slug: nb.city_slug,
        detected_state_code: nb.state_code.trim(),
        hex_cell_id: null,
        location_scope: "neighborhood",
        location_status: "verified",
        accuracy_meters: null,
        season_month: month,
        session_hash: "",
        counted_for_general_influence: true,
        counted_for_dominio: true,
        moral_weight: MORAL_WEIGHT_ACTIVE_ARTWORK,
        rejection_reason: null,
        created_at: art.created_at,
      });
    }

    // 3a. Interações: alfinetes ativos (+0.5)
    if (!pinsRes.error && Array.isArray(pinsRes.data)) {
      for (const pin of pinsRes.data as Array<{
        id: string;
        artwork_id: string;
        participant_id: string;
        hex_cell_id: string | null;
        detected_state_code: string | null;
        detected_city_slug: string | null;
        detected_neighborhood_id: string | null;
        created_at: string;
      }>) {
        if (!publishedArtworksById.has(pin.artwork_id)) continue;
        const pinMonth = spMonthFormatter
          .format(new Date(pin.created_at))
          .slice(0, 7);
        if (pinMonth > month) continue;

        const key = `pin:${pin.id}`;
        if (!pin.id || seenEventIds.has(key)) continue;
        seenEventIds.add(key);

        const art = publishedArtworksById.get(pin.artwork_id)!;
        const fallbackNb = neighborhoodById.get(art.neighborhood_id);
        const uf =
          pin.detected_state_code?.trim() || fallbackNb?.state_code.trim() || null;
        const city =
          pin.detected_city_slug?.trim() || fallbackNb?.city_slug || null;
        const nbId =
          pin.detected_neighborhood_id?.trim() || fallbackNb?.id || null;
        const hexCell = pin.hex_cell_id?.trim() || null;

        const scope: LocationScope = nbId
          ? "neighborhood"
          : city
            ? "city"
            : uf
              ? "state"
              : hexCell
                ? "city"
                : "general";
        if (scope === "general") continue;

        moralEvents.push({
          id: key,
          artwork_id: pin.artwork_id,
          participant_id: pin.participant_id,
          origin_neighborhood_id: nbId ?? "",
          detected_neighborhood_id: nbId,
          detected_city_slug: city,
          detected_state_code: uf,
          hex_cell_id: hexCell,
          location_scope: scope,
          location_status: "verified",
          accuracy_meters: null,
          season_month: month,
          session_hash: "",
          counted_for_general_influence: true,
          counted_for_dominio: true,
          moral_weight: MORAL_WEIGHT_INTERACTION,
          rejection_reason: null,
          created_at: pin.created_at,
        });
      }
    }

    // 3b. Interações: salves na coleção (+0.5)
    if (!collectionsRes.error && Array.isArray(collectionsRes.data)) {
      for (const col of collectionsRes.data as Array<{
        id: string;
        artwork_id: string;
        participant_id: string;
        created_at: string;
      }>) {
        const art = publishedArtworksById.get(col.artwork_id);
        if (!art) continue;
        const colMonth = spMonthFormatter
          .format(new Date(col.created_at))
          .slice(0, 7);
        if (colMonth > month) continue;

        const nb = neighborhoodById.get(art.neighborhood_id);
        if (!nb) continue;

        const key = `col:${col.id}`;
        if (!col.id || seenEventIds.has(key)) continue;
        seenEventIds.add(key);

        moralEvents.push({
          id: key,
          artwork_id: col.artwork_id,
          participant_id: col.participant_id,
          origin_neighborhood_id: nb.id,
          detected_neighborhood_id: nb.id,
          detected_city_slug: nb.city_slug,
          detected_state_code: nb.state_code.trim(),
          hex_cell_id: null,
          location_scope: "neighborhood",
          location_status: "verified",
          accuracy_meters: null,
          season_month: month,
          session_hash: "",
          counted_for_general_influence: true,
          counted_for_dominio: true,
          moral_weight: MORAL_WEIGHT_INTERACTION,
          rejection_reason: null,
          created_at: col.created_at,
        });
      }
    }

    return moralEvents;
  }

  async getCityBoundaryCenter(
    stateCode: string,
    citySlug: string
  ): Promise<{ lat: number; lng: number } | null> {
    try {
      const { data, error } = await this.client.rpc(
        "get_city_boundary_center",
        {
          p_state_code: stateCode.trim().toUpperCase(),
          p_city_slug: citySlug.trim().toLowerCase(),
        }
      );
      if (error || !Array.isArray(data) || data.length === 0) return null;
      const row = data[0] as { center_lat?: unknown; center_lng?: unknown };
      const lat = Number(row.center_lat);
      const lng = Number(row.center_lng);
      if (!Number.isFinite(lat) || !Number.isFinite(lng)) return null;
      return { lat, lng };
    } catch {
      return null;
    }
  }

  async listAllParticipantsPublic(): Promise<Participant[]> {
    const { data, error } = await this.client
      .from("participants")
      .select("id, vulgo, vulgo_slug, accent_color, status, created_at");

    if (error) throw new Error(error.message);
    return (data ?? []) as Participant[];
  }

  async listAllNeighborhoods(): Promise<Neighborhood[]> {
    const { data, error } = await this.client
      .from("neighborhoods")
      .select(
        "id, state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order, created_at"
      )
      .order("state_code", { ascending: true })
      .order("city_name", { ascending: true })
      .order("display_order", { ascending: true });

    if (error) throw new Error(error.message);
    return ((data ?? []) as Neighborhood[]).map((n) => ({
      ...n,
      state_code: n.state_code.trim(),
    }));
  }

  async listAllCityMaps(): Promise<CityMap[]> {
    const { data, error } = await this.client
      .from("city_maps")
      .select(
        "id, state_code, city_slug, city_name, svg_asset_path, map_active, created_at, updated_at"
      );

    if (error) throw new Error(error.message);
    return ((data ?? []) as CityMap[]).map((m) => ({
      ...m,
      state_code: m.state_code.trim(),
    }));
  }

  async listActiveCityBoundaries(): Promise<
    Array<{ state_code: string; city_slug: string }>
  > {
    const { data, error } = await this.client
      .from("territory_boundaries")
      .select("state_code, city_slug")
      .eq("territory_type", "city")
      .eq("active", true)
      .not("city_slug", "is", null)
      .order("state_code", { ascending: true })
      .order("city_slug", { ascending: true });

    if (error) throw new Error(error.message);
    return ((data ?? []) as Array<{ state_code: string; city_slug: string | null }>)
      .filter((r): r is { state_code: string; city_slug: string } => Boolean(r.city_slug))
      .map((r) => ({
        state_code: r.state_code.trim(),
        city_slug: r.city_slug,
      }));
  }

  async listUnlockedTerritoriesForSession(params: {
    sessionHash: string;
    month: string;
  }): Promise<{
    unlockedStateCodes: string[];
    unlockedNeighborhoodIds: string[];
  }> {
    const { data, error } = await this.client
      .from("qr_scans")
      .select("detected_state_code, detected_neighborhood_id")
      .eq("session_hash", params.sessionHash)
      .eq("season_month", params.month)
      .eq("counted_for_dominio", true);

    if (error) throw new Error(error.message);

    const states = new Set<string>();
    const neighborhoods = new Set<string>();

    for (const row of (data ?? []) as Array<{
      detected_state_code: string | null;
      detected_neighborhood_id: string | null;
    }>) {
      if (row.detected_state_code) states.add(row.detected_state_code.trim());
      if (row.detected_neighborhood_id) {
        neighborhoods.add(row.detected_neighborhood_id);
      }
    }

    return {
      unlockedStateCodes: Array.from(states).sort(),
      unlockedNeighborhoodIds: Array.from(neighborhoods).sort(),
    };
  }
}
