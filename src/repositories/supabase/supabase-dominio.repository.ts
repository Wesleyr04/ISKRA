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
import type {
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

  async listScansBySeasonMonth(month: string): Promise<QrScanRecord[]> {
    const fullColumns =
      "id, artwork_id, participant_id, origin_neighborhood_id, detected_neighborhood_id, detected_city_slug, detected_state_code, hex_cell_id, location_scope, location_status, accuracy_meters, season_month, session_hash, counted_for_general_influence, counted_for_dominio, rejection_reason, created_at";
    const legacyColumns =
      "id, artwork_id, participant_id, origin_neighborhood_id, detected_neighborhood_id, detected_city_slug, detected_state_code, location_scope, location_status, accuracy_meters, season_month, session_hash, counted_for_general_influence, counted_for_dominio, rejection_reason, created_at";

    let { data, error } = await this.client
      .from("qr_scans")
      .select(fullColumns)
      .eq("season_month", month)
      .eq("counted_for_general_influence", true)
      .order("created_at", { ascending: true });

    if (
      error &&
      (error.code === "42703" || /hex_cell_id/i.test(error.message ?? ""))
    ) {
      const fallback = await this.client
        .from("qr_scans")
        .select(legacyColumns)
        .eq("season_month", month)
        .eq("counted_for_general_influence", true)
        .order("created_at", { ascending: true });
      data = fallback.data as typeof data;
      error = fallback.error;
    }

    if (error) throw new Error(error.message);
    const scans = ((data ?? []) as unknown as QrScanRecord[]).map((r) => ({
      ...r,
      hex_cell_id: r.hex_cell_id ?? null,
      detected_state_code: r.detected_state_code?.trim() ?? null,
    }));

    // Mescla alfinetes ativos com GPS quantizado (hex_cell_id) criados no mês selecionado,
    // somando no DOMÍNIO / mapa hexagonal para o vulgo sem jamais expor lat/lng exatas.
    try {
      const { data: pinRows, error: pinErr } = await this.client
        .from("artwork_pins")
        .select(
          "id, artwork_id, participant_id, hex_cell_id, detected_state_code, detected_city_slug, detected_neighborhood_id, created_at"
        )
        .eq("status", "active")
        .not("hex_cell_id", "is", null)
        .order("created_at", { ascending: true });

      if (!pinErr && Array.isArray(pinRows)) {
        for (const pin of pinRows as Array<{
          id: string;
          artwork_id: string;
          participant_id: string;
          hex_cell_id: string | null;
          detected_state_code: string | null;
          detected_city_slug: string | null;
          detected_neighborhood_id: string | null;
          created_at: string;
        }>) {
          const pinMonth = new Intl.DateTimeFormat("en-CA", {
            timeZone: "America/Sao_Paulo",
            year: "numeric",
            month: "2-digit",
          })
            .format(new Date(pin.created_at))
            .slice(0, 7);

          if (pinMonth !== month) continue;

          const uf = pin.detected_state_code?.trim() ?? null;
          const city = pin.detected_city_slug ?? null;
          const nb = pin.detected_neighborhood_id ?? null;
          const scope: LocationScope = nb
            ? "neighborhood"
            : city
              ? "city"
              : uf
                ? "state"
                : "general";

          if (scope === "general" && !pin.hex_cell_id) continue;

          scans.push({
            id: `pin:${pin.id}`,
            artwork_id: pin.artwork_id,
            participant_id: pin.participant_id,
            origin_neighborhood_id: nb ?? "",
            detected_neighborhood_id: nb,
            detected_city_slug: city,
            detected_state_code: uf,
            hex_cell_id: pin.hex_cell_id,
            location_scope: scope === "general" ? "city" : scope,
            location_status: "verified",
            accuracy_meters: null,
            season_month: month,
            session_hash: "",
            counted_for_general_influence: true,
            counted_for_dominio: true,
            rejection_reason: null,
            created_at: pin.created_at,
          });
        }
      }
    } catch {
      // Compatibilidade transitória caso a migration 202612280004 ainda não tenha sido aplicada
    }

    return scans;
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
