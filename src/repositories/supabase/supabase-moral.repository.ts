import "server-only";
import type { SupabaseClient } from "@supabase/supabase-js";
import type {
  ArtworkMediaBucket,
  ArtworkStatus,
  ArtworkTechnicalSheet,
  Participant,
  ParticipantCredentialsRecord,
} from "@/domain/types/circulation";
import type { LocationScope, ResolvedTerritory } from "@/domain/types/dominio";
import type {
  ArtworkPinPlacement,
  ArtworkPinRecord,
  CollectionArtworkItemDTO,
  CreateArtworkPinResult,
  ParticipantActivityEventRecord,
  PublicArtworkPinItem,
  RemoveArtworkPinResult,
} from "@/domain/types/moral";
import { deriveParticipantAccentColor } from "@/lib/circulation/vulgo";
import type { RateLimitCheckResult } from "@/repositories/contracts/circulation.repository";
import type {
  MoralRepository,
  PinTargetArtworkCore,
} from "@/repositories/contracts/moral.repository";
import { MoralRepositoryRuleError } from "@/repositories/memory/in-memory-moral.repository";
import { SupabaseCirculationStorage } from "./supabase-circulation.repository";

const UUID_REGEX =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

function isPhase3TableMissingError(error: {
  code?: string;
  message?: string;
} | null): boolean {
  if (!error) return false;
  if (error.code === "PGRST205" || error.code === "42P01") return true;
  const msg = (error.message ?? "").toLowerCase();
  return (
    msg.includes("schema cache") &&
    (msg.includes("artwork_pins") ||
      msg.includes("artwork_collection_entries") ||
      msg.includes("collection_items") ||
      msg.includes("participant_activity_events"))
  );
}

function mapRpcRuleError(message: string): MoralRepositoryRuleError | null {
  const knownCodes: ReadonlyArray<MoralRepositoryRuleError["code"]> = [
    "ARTWORK_NOT_FOUND",
    "ARTWORK_NOT_PUBLISHED",
    "SELF_PIN_FORBIDDEN",
    "PARTICIPANT_NOT_FOUND",
    "PARTICIPANT_RESTRICTED",
    "ALREADY_PINNED",
    "DAILY_PIN_LIMIT_REACHED",
    "ACTIVE_PIN_NOT_FOUND",
  ];
  for (const code of knownCodes) {
    if (message.includes(code)) {
      return new MoralRepositoryRuleError(code);
    }
  }
  if (message.includes("uq_artwork_pins_one_active_per_participant")) {
    return new MoralRepositoryRuleError("ALREADY_PINNED");
  }
  return null;
}

interface JoinedActivePinRow {
  id: string;
  participant_id: string;
  placement_data: ArtworkPinPlacement;
  salve?: string | null;
  created_at: string;
  participants: {
    vulgo: string;
    vulgo_slug: string;
    accent_color: string | null;
  };
}

interface JoinedCollectionRow {
  id: string;
  created_at: string;
  artwork_id: string;
  artworks: {
    id: string;
    slug: string;
    title: string;
    description: string;
    materials: string | null;
    technical_sheet: ArtworkTechnicalSheet | null;
    status: ArtworkStatus;
    participants: {
      vulgo: string;
      vulgo_slug: string;
      accent_color: string | null;
    };
    neighborhoods: {
      name: string;
      city_name: string;
      state_code: string;
    };
    artwork_images: Array<{
      bucket: ArtworkMediaBucket;
      path: string;
      position: number;
    }>;
  } | null;
}

export class SupabaseMoralRepository implements MoralRepository {
  private readonly storage: SupabaseCirculationStorage;

  constructor(private readonly client: SupabaseClient) {
    this.storage = new SupabaseCirculationStorage(client);
  }

  async findArtworkCoreByIdOrSlug(
    identifier: string
  ): Promise<PinTargetArtworkCore | null> {
    const trimmed = identifier.trim();
    if (!trimmed) return null;

    const query = this.client
      .from("artworks")
      .select("id, slug, participant_id, status");

    const filtered = UUID_REGEX.test(trimmed)
      ? query.eq("id", trimmed)
      : query.eq("slug", trimmed);

    const { data, error } = await filtered.maybeSingle();
    if (error) throw new Error(error.message);
    if (!data) return null;
    return data as PinTargetArtworkCore;
  }

  async findParticipantById(id: string): Promise<Participant | null> {
    if (!UUID_REGEX.test(id)) return null;
    const { data, error } = await this.client
      .from("participants")
      .select("id, vulgo, vulgo_slug, accent_color, status, created_at")
      .eq("id", id)
      .maybeSingle();

    if (error) throw new Error(error.message);
    if (!data) return null;
    return {
      ...(data as Participant),
      accent_color:
        data.accent_color ?? deriveParticipantAccentColor(data.vulgo_slug),
    };
  }

  async findParticipantByVulgoSlug(
    vulgoSlug: string
  ): Promise<Participant | null> {
    const { data, error } = await this.client
      .from("participants")
      .select("id, vulgo, vulgo_slug, accent_color, status, created_at")
      .eq("vulgo_slug", vulgoSlug)
      .maybeSingle();

    if (error) throw new Error(error.message);
    if (!data) return null;
    return {
      ...(data as Participant),
      accent_color:
        data.accent_color ?? deriveParticipantAccentColor(data.vulgo_slug),
    };
  }

  async createParticipantWithCredentials(params: {
    readonly vulgo: string;
    readonly vulgoSlug: string;
    readonly pinHash: string;
    readonly accentColor: string;
  }): Promise<Participant> {
    const { data: created, error: partErr } = await this.client
      .from("participants")
      .insert({
        vulgo: params.vulgo,
        vulgo_slug: params.vulgoSlug,
        accent_color: params.accentColor,
        status: "active",
      })
      .select("id, vulgo, vulgo_slug, accent_color, status, created_at")
      .single();

    if (partErr || !created) {
      throw new Error(partErr?.message ?? "Não foi possível criar participante.");
    }

    const { error: credErr } = await this.client
      .from("participant_credentials")
      .insert({
        participant_id: created.id,
        pin_hash: params.pinHash,
        failed_attempts: 0,
        locked_until: null,
      });

    if (credErr) {
      // Limpeza imediata para evitar participante órfão sem PIN
      await this.client.from("participants").delete().eq("id", created.id);
      throw new Error(credErr.message);
    }

    return created as Participant;
  }

  async resolveTerritoryFromCoordinates(
    latitude: number,
    longitude: number,
    toleranceMeters = 75
  ): Promise<ResolvedTerritory | null> {
    try {
      const safeTolerance = Math.min(
        150,
        Math.max(0, Math.round(toleranceMeters))
      );
      let { data, error } = await this.client.rpc(
        "resolve_territory_from_point",
        {
          p_lat: latitude,
          p_lng: longitude,
          p_tolerance_meters: safeTolerance,
        }
      );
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
      if (error || !Array.isArray(data) || data.length === 0) return null;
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
    } catch {
      return null;
    }
  }

  async findParticipantCredentialsByParticipantId(
    participantId: string
  ): Promise<ParticipantCredentialsRecord | null> {
    const { data, error } = await this.client
      .from("participant_credentials")
      .select(
        "participant_id, pin_hash, failed_attempts, locked_until, updated_at"
      )
      .eq("participant_id", participantId)
      .maybeSingle();

    if (error) throw new Error(error.message);
    return (data as ParticipantCredentialsRecord | null) ?? null;
  }

  async recordFailedPinAttempt(
    participantId: string,
    nextFailedAttempts: number,
    lockedUntilIso: string | null
  ): Promise<void> {
    const { error } = await this.client
      .from("participant_credentials")
      .update({
        failed_attempts: nextFailedAttempts,
        locked_until: lockedUntilIso,
        updated_at: new Date().toISOString(),
      })
      .eq("participant_id", participantId);

    if (error) throw new Error(error.message);
  }

  async resetPinFailures(participantId: string): Promise<void> {
    const { error } = await this.client
      .from("participant_credentials")
      .update({
        failed_attempts: 0,
        locked_until: null,
        updated_at: new Date().toISOString(),
      })
      .eq("participant_id", participantId);

    if (error) throw new Error(error.message);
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

  async countActivePinsByArtwork(artworkId: string): Promise<number> {
    const { count, error } = await this.client
      .from("artwork_pins")
      .select("id", { count: "exact", head: true })
      .eq("artwork_id", artworkId)
      .eq("status", "active");

    if (error) {
      if (isPhase3TableMissingError(error)) return 0;
      throw new Error(error.message);
    }
    return count ?? 0;
  }

  async hasParticipantEverPinnedArtwork(
    artworkId: string,
    participantId: string
  ): Promise<boolean> {
    const { data, error } = await this.client
      .from("artwork_pins")
      .select("id")
      .eq("artwork_id", artworkId)
      .eq("participant_id", participantId)
      .limit(1);

    if (error) {
      if (isPhase3TableMissingError(error)) return false;
      throw new Error(error.message);
    }
    return Array.isArray(data) && data.length > 0;
  }

  async findActivePinByArtworkAndParticipant(
    artworkId: string,
    participantId: string
  ): Promise<ArtworkPinRecord | null> {
    const { data, error } = await this.client
      .from("artwork_pins")
      .select(
        "id, artwork_id, participant_id, status, placement_data, created_at, removed_at"
      )
      .eq("artwork_id", artworkId)
      .eq("participant_id", participantId)
      .eq("status", "active")
      .maybeSingle();

    if (error) {
      if (isPhase3TableMissingError(error)) return null;
      throw new Error(error.message);
    }
    return (data as ArtworkPinRecord | null) ?? null;
  }

  async listActivePinsWithAuthors(
    artworkId: string,
    viewerParticipantId: string | null
  ): Promise<PublicArtworkPinItem[]> {
    let { data, error } = await this.client
      .from("artwork_pins")
      .select(
        `
        id, participant_id, placement_data, salve, created_at,
        participants!inner(vulgo, vulgo_slug, accent_color)
      `
      )
      .eq("artwork_id", artworkId)
      .eq("status", "active")
      .order("created_at", { ascending: true });

    if (
      error &&
      (error.code === "42703" || /salve/i.test(error.message ?? ""))
    ) {
      const fallback = await this.client
        .from("artwork_pins")
        .select(
          `
          id, participant_id, placement_data, created_at,
          participants!inner(vulgo, vulgo_slug, accent_color)
        `
        )
        .eq("artwork_id", artworkId)
        .eq("status", "active")
        .order("created_at", { ascending: true });
      data = fallback.data as typeof data;
      error = fallback.error;
    }

    if (error) {
      if (isPhase3TableMissingError(error)) return [];
      throw new Error(error.message);
    }

    const rows = (data ?? []) as unknown as JoinedActivePinRow[];
    return rows.map((row) => {
      const resolvedSalve =
        row.salve ?? row.placement_data?.note ?? null;
      return {
        id: row.id,
        participant_vulgo: row.participants.vulgo,
        participant_vulgo_slug: row.participants.vulgo_slug,
        participant_accent_color:
          row.participants.accent_color ??
          deriveParticipantAccentColor(row.participants.vulgo_slug),
        placement: {
          ...row.placement_data,
          note: resolvedSalve,
        },
        salve: resolvedSalve,
        created_at: row.created_at,
        is_mine: Boolean(
          viewerParticipantId && row.participant_id === viewerParticipantId
        ),
      };
    });
  }

  async createPinAtomic(params: {
    readonly artworkId: string;
    readonly participantId: string;
    readonly placementData: ArtworkPinPlacement;
    readonly salve?: string | null;
    readonly hexCellId?: string | null;
    readonly detectedStateCode?: string | null;
    readonly detectedCitySlug?: string | null;
    readonly detectedNeighborhoodId?: string | null;
    readonly maxNewPinsPerDay: number;
  }): Promise<CreateArtworkPinResult> {
    const baseArgs = {
      p_artwork_id: params.artworkId,
      p_participant_id: params.participantId,
      p_placement_data: params.placementData,
      p_max_new_pins_per_day: params.maxNewPinsPerDay,
    };

    let { data, error } = await this.client.rpc("create_artwork_pin", {
      ...baseArgs,
      p_salve: params.salve ?? null,
      p_hex_cell_id: params.hexCellId ?? null,
      p_detected_state_code: params.detectedStateCode ?? null,
      p_detected_city_slug: params.detectedCitySlug ?? null,
      p_detected_neighborhood_id: params.detectedNeighborhoodId ?? null,
    });

    // Compatibilidade transitória caso a migration 202612280004 ainda não tenha sido aplicada
    if (
      error &&
      (error.code === "PGRST202" ||
        error.code === "42883" ||
        /p_salve|p_hex_cell_id/i.test(error.message ?? ""))
    ) {
      const fallback = await this.client.rpc("create_artwork_pin", baseArgs);
      data = fallback.data;
      error = fallback.error;
    }

    if (error) {
      const mapped = mapRpcRuleError(error.message ?? "");
      if (mapped) throw mapped;
      throw new Error(error.message);
    }

    if (!Array.isArray(data) || data.length === 0) {
      throw new Error("Resposta vazia da RPC create_artwork_pin.");
    }

    return data[0] as CreateArtworkPinResult;
  }

  async removePinAtomic(params: {
    readonly artworkId: string;
    readonly participantId: string;
  }): Promise<RemoveArtworkPinResult> {
    const { data, error } = await this.client.rpc("remove_artwork_pin", {
      p_artwork_id: params.artworkId,
      p_participant_id: params.participantId,
    });

    if (error) {
      const mapped = mapRpcRuleError(error.message ?? "");
      if (mapped) throw mapped;
      throw new Error(error.message);
    }

    if (!Array.isArray(data) || data.length === 0) {
      throw new Error("Resposta vazia da RPC remove_artwork_pin.");
    }

    return data[0] as RemoveArtworkPinResult;
  }

  async isArtworkInCollection(
    participantId: string,
    artworkId: string
  ): Promise<boolean> {
    const { data, error } = await this.client
      .from("collection_items")
      .select("id")
      .eq("participant_id", participantId)
      .eq("artwork_id", artworkId)
      .limit(1);

    if (error) {
      if (isPhase3TableMissingError(error)) return false;
      throw new Error(error.message);
    }
    return Array.isArray(data) && data.length > 0;
  }

  async addArtworkToCollection(
    participantId: string,
    artworkId: string
  ): Promise<void> {
    const { error } = await this.client.from("collection_items").upsert(
      {
        participant_id: participantId,
        artwork_id: artworkId,
      },
      {
        onConflict: "participant_id,artwork_id",
        ignoreDuplicates: true,
      }
    );

    if (error) throw new Error(error.message);
  }

  async removeArtworkFromCollection(
    participantId: string,
    artworkId: string
  ): Promise<void> {
    const { error } = await this.client
      .from("collection_items")
      .delete()
      .eq("participant_id", participantId)
      .eq("artwork_id", artworkId);

    if (error) {
      if (isPhase3TableMissingError(error)) return;
      throw new Error(error.message);
    }
  }

  async listParticipantCollection(
    participantId: string
  ): Promise<CollectionArtworkItemDTO[]> {
    const { data, error } = await this.client
      .from("collection_items")
      .select(
        `
        id, created_at, artwork_id,
        artworks!inner(
          id, slug, title, description, materials, technical_sheet, status,
          participants!inner(vulgo, vulgo_slug, accent_color),
          neighborhoods!inner(name, city_name, state_code),
          artwork_images(bucket, path, position)
        )
      `
      )
      .eq("participant_id", participantId)
      .order("created_at", { ascending: false });

    if (error) {
      if (isPhase3TableMissingError(error)) return [];
      throw new Error(error.message);
    }

    const { data: activePinRows } = await this.client
      .from("artwork_pins")
      .select("artwork_id")
      .eq("participant_id", participantId)
      .eq("status", "active");

    const activeArtworkIds = new Set(
      ((activePinRows ?? []) as Array<{ artwork_id: string }>).map(
        (r) => r.artwork_id
      )
    );

    const rows = (data ?? []) as unknown as JoinedCollectionRow[];
    const items: CollectionArtworkItemDTO[] = [];

    for (const row of rows) {
      const art = row.artworks;
      if (!art || art.status !== "published") continue;

      const sortedImages = [...(art.artwork_images ?? [])].sort(
        (a, b) => a.position - b.position
      );
      const cover = sortedImages[0];

      items.push({
        entry_id: row.id,
        acquired_at: row.created_at,
        artwork_id: art.id,
        slug: art.slug,
        title: art.title,
        description: art.description,
        materials: art.materials ?? null,
        technical_sheet: art.technical_sheet ?? null,
        original_image_url: cover
          ? this.storage.getPublicUrl(cover.bucket, cover.path)
          : null,
        artist: {
          vulgo: art.participants.vulgo,
          vulgo_slug: art.participants.vulgo_slug,
          accent_color:
            art.participants.accent_color ??
            deriveParticipantAccentColor(art.participants.vulgo_slug),
        },
        territory: {
          neighborhood_name: art.neighborhoods.name,
          city_name: art.neighborhoods.city_name,
          state_code: art.neighborhoods.state_code.trim(),
        },
        has_active_pin: activeArtworkIds.has(art.id),
      });
    }

    return items;
  }

  async listValidActivityEventsByParticipant(
    participantId: string
  ): Promise<ParticipantActivityEventRecord[]> {
    const { data, error } = await this.client
      .from("participant_activity_events")
      .select(
        "id, participant_id, actor_participant_id, artwork_id, event_type, pillar, source_table, source_id, valid, created_at, reversed_at"
      )
      .eq("participant_id", participantId)
      .eq("valid", true)
      .order("created_at", { ascending: true });

    if (error) {
      if (isPhase3TableMissingError(error)) return [];
      throw new Error(error.message);
    }

    return (data ?? []) as ParticipantActivityEventRecord[];
  }
}
