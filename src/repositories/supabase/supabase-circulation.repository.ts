import "server-only";
import type { SupabaseClient } from "@supabase/supabase-js";
import type {
  ArtworkMediaBucket,
  ArtworkStatus,
  ArtworkTechnicalSheet,
  DeclaredUploadFileSpec,
  Neighborhood,
  Participant,
  ParticipantCredentialsRecord,
  PublicArtworkDTO,
  PublicParticipantProfileDTO,
  UploadSessionRecord,
  V4AdminAuditLog,
  V4Artwork,
  V4ArtworkImage,
  V4MediaBucket,
} from "@/domain/types/circulation";
import {
  buildDailyArtworkLimitMessage,
  DUPLICATE_IMAGE_HASH_MESSAGE,
} from "@/domain/schemas/circulation.schema";
import { buildQrPublicUrl, deriveParticipantAccentColor } from "@/lib/circulation/vulgo";
import { getPublicSupabaseEnv } from "@/lib/env";
import { formatCityDisplayNameFromSlug } from "@/lib/dominio/ranking";
import type {
  AtomicArtworkCreationParams,
  AtomicArtworkCreationResult,
  CirculationRepository,
  CirculationStorageAdapter,
  ListPublishedArtworksFilter,
  RateLimitCheckResult,
  SignedUploadTarget,
} from "@/repositories/contracts/circulation.repository";

export class RepositoryConflictError extends Error {
  readonly code:
    | "VULGO_ALREADY_EXISTS"
    | "QR_COLLISION"
    | "SLUG_COLLISION"
    | "NEIGHBORHOOD_INACTIVE"
    | "DAILY_ARTWORK_LIMIT_REACHED"
    | "DUPLICATE_IMAGE_HASH";

  constructor(code: RepositoryConflictError["code"], message: string) {
    super(message);
    this.code = code;
    this.name = "RepositoryConflictError";
  }
}

interface JoinedArtworkRow {
  id: string;
  slug: string;
  qr_code: string;
  title: string;
  description: string;
  materials?: string | null;
  technical_sheet?: ArtworkTechnicalSheet | null;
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

export class SupabaseCirculationStorage implements CirculationStorageAdapter {
  constructor(private readonly client: SupabaseClient) {}

  async createQuarantineSignedUpload(path: string): Promise<SignedUploadTarget> {
    const { data, error } = await this.client.storage
      .from("iskra-media-quarantine")
      .createSignedUploadUrl(path);

    if (error || !data) {
      throw new Error(
        `Falha ao gerar autorização de quarentena: ${error?.message ?? "erro desconhecido"}`
      );
    }

    return {
      path: data.path,
      signedUrl: data.signedUrl,
      token: data.token,
    };
  }

  async downloadBuffer(bucket: V4MediaBucket, path: string): Promise<Buffer> {
    const { data, error } = await this.client.storage.from(bucket).download(path);
    if (error || !data) {
      throw new Error(
        `Arquivo não encontrado no bucket ${bucket} (${path}): ${error?.message ?? "ausente"}`
      );
    }
    const arrayBuf = await data.arrayBuffer();
    return Buffer.from(arrayBuf);
  }

  async uploadBuffer(
    bucket: V4MediaBucket,
    path: string,
    buffer: Buffer,
    contentType: string
  ): Promise<void> {
    const { error } = await this.client.storage.from(bucket).upload(path, buffer, {
      contentType,
      upsert: true,
      cacheControl: bucket === "iskra-media-public" ? "31536000" : "0",
    });

    if (error) {
      throw new Error(`Falha ao gravar arquivo em ${bucket}/${path}: ${error.message}`);
    }
  }

  async exists(bucket: V4MediaBucket, path: string): Promise<boolean> {
    const slashIdx = path.lastIndexOf("/");
    const folder = slashIdx >= 0 ? path.slice(0, slashIdx) : "";
    const fileName = slashIdx >= 0 ? path.slice(slashIdx + 1) : path;

    const { data, error } = await this.client.storage
      .from(bucket)
      .list(folder, { search: fileName, limit: 10 });

    if (error || !data) return false;
    return data.some((item) => item.name === fileName);
  }

  async removeFiles(
    bucket: V4MediaBucket,
    paths: readonly string[]
  ): Promise<void> {
    if (paths.length === 0) return;
    await this.client.storage.from(bucket).remove([...paths]);
  }

  getPublicUrl(bucket: ArtworkMediaBucket, path: string): string {
    const { data } = this.client.storage.from(bucket).getPublicUrl(path);
    return data.publicUrl;
  }
}

export class SupabaseCirculationRepository implements CirculationRepository {
  private readonly storage: SupabaseCirculationStorage;
  private readonly siteUrl: string;

  constructor(private readonly client: SupabaseClient, siteUrl?: string) {
    this.storage = new SupabaseCirculationStorage(client);
    this.siteUrl = siteUrl || getPublicSupabaseEnv().siteUrl;
  }

  private mapArtworkRowToPublicDTO(row: JoinedArtworkRow): PublicArtworkDTO {
    const sortedImages = [...(row.artwork_images ?? [])].sort(
      (a, b) => a.position - b.position
    );

    return {
      id: row.id,
      slug: row.slug,
      qr_code: row.qr_code,
      qr_url: buildQrPublicUrl(row.qr_code, this.siteUrl),
      title: row.title,
      description: row.description,
      materials: row.materials ?? null,
      technical_sheet: row.technical_sheet ?? null,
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
    };
  }

  async findParticipantByVulgoSlug(vulgoSlug: string): Promise<Participant | null> {
    const { data, error } = await this.client
      .from("participants")
      .select("id, vulgo, vulgo_slug, accent_color, status, created_at")
      .eq("vulgo_slug", vulgoSlug)
      .maybeSingle();

    if (error) throw new Error(error.message);
    return (data as Participant | null) ?? null;
  }

  async findParticipantWithCredentials(vulgoSlug: string): Promise<{
    participant: Participant;
    credentials: ParticipantCredentialsRecord;
  } | null> {
    const participant = await this.findParticipantByVulgoSlug(vulgoSlug);
    if (!participant) return null;

    const { data, error } = await this.client
      .from("participant_credentials")
      .select("participant_id, pin_hash, failed_attempts, locked_until, updated_at")
      .eq("participant_id", participant.id)
      .maybeSingle();

    if (error) throw new Error(error.message);
    if (!data) return null;

    return {
      participant,
      credentials: data as ParticipantCredentialsRecord,
    };
  }

  async updateParticipantPinLock(
    participantId: string,
    failedAttempts: number,
    lockedUntilIso: string | null
  ): Promise<void> {
    const { error } = await this.client
      .from("participant_credentials")
      .update({
        failed_attempts: failedAttempts,
        locked_until: lockedUntilIso,
        updated_at: new Date().toISOString(),
      })
      .eq("participant_id", participantId);

    if (error) throw new Error(error.message);
  }

  async listActiveNeighborhoods(): Promise<Neighborhood[]> {
    const { data, error } = await this.client
      .from("neighborhoods")
      .select(
        "id, state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order, created_at"
      )
      .eq("active", true)
      .order("state_code", { ascending: true })
      .order("city_name", { ascending: true })
      .order("display_order", { ascending: true })
      .order("name", { ascending: true });

    if (error) throw new Error(error.message);
    return ((data ?? []) as Neighborhood[]).map((n) => ({
      ...n,
      state_code: n.state_code.trim(),
    }));
  }

  async findNeighborhoodById(id: string): Promise<Neighborhood | null> {
    const { data, error } = await this.client
      .from("neighborhoods")
      .select(
        "id, state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order, created_at"
      )
      .eq("id", id)
      .maybeSingle();

    if (error) throw new Error(error.message);
    if (!data) return null;
    const row = data as Neighborhood;
    return { ...row, state_code: row.state_code.trim() };
  }

  async findOrCreateMunicipalFallbackNeighborhood(input: {
    readonly stateCode: string;
    readonly citySlug: string;
    readonly cityName: string;
  }): Promise<Neighborhood | null> {
    // Valida no servidor que o município possui polígono ativo em territory_boundaries
    const { data: boundary, error: bErr } = await this.client
      .from("territory_boundaries")
      .select("id")
      .eq("territory_type", "city")
      .eq("state_code", input.stateCode)
      .eq("city_slug", input.citySlug)
      .eq("active", true)
      .maybeSingle();

    if (bErr) throw new Error(bErr.message);
    if (!boundary) return null;

    const displayCityName =
      input.cityName.trim() || formatCityDisplayNameFromSlug(input.citySlug);

    const { data, error } = await this.client
      .from("neighborhoods")
      .upsert(
        {
          state_code: input.stateCode,
          city_name: displayCityName,
          city_slug: input.citySlug,
          name: "Área Municipal",
          slug: "area-municipal",
          svg_region_id: null,
          active: true,
          display_order: 999,
        },
        { onConflict: "state_code,city_slug,slug" }
      )
      .select(
        "id, state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order, created_at"
      )
      .single();

    if (error || !data) {
      throw new Error(
        error?.message ?? "Não foi possível resolver o território municipal."
      );
    }
    const row = data as Neighborhood;
    return { ...row, state_code: row.state_code.trim() };
  }

  async listActiveMunicipalCities(): Promise<
    Array<{ state_code: string; city_slug: string; city_name: string }>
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
    return (
      (data ?? []) as Array<{ state_code: string; city_slug: string | null }>
    )
      .filter((r): r is { state_code: string; city_slug: string } =>
        Boolean(r.city_slug)
      )
      .map((r) => ({
        state_code: r.state_code.trim(),
        city_slug: r.city_slug,
        city_name: formatCityDisplayNameFromSlug(r.city_slug),
      }));
  }

  async createUploadSession(input: {
    id: string;
    vulgoSlug: string;
    networkHash: string;
    declaredFiles: readonly DeclaredUploadFileSpec[];
    expiresAtIso: string;
  }): Promise<UploadSessionRecord> {
    const { data, error } = await this.client
      .from("upload_sessions")
      .insert({
        id: input.id,
        vulgo_slug: input.vulgoSlug,
        network_hash: input.networkHash,
        declared_files: input.declaredFiles,
        status: "authorized",
        expires_at: input.expiresAtIso,
      })
      .select(
        "id, vulgo_slug, network_hash, declared_files, status, expires_at, created_at, completed_at"
      )
      .single();

    if (error || !data) {
      throw new Error(`Falha ao criar sessão de upload: ${error?.message}`);
    }
    return data as UploadSessionRecord;
  }

  async findUploadSessionById(id: string): Promise<UploadSessionRecord | null> {
    const { data, error } = await this.client
      .from("upload_sessions")
      .select(
        "id, vulgo_slug, network_hash, declared_files, status, expires_at, created_at, completed_at"
      )
      .eq("id", id)
      .maybeSingle();

    if (error) throw new Error(error.message);
    return (data as UploadSessionRecord | null) ?? null;
  }

  async markUploadSessionStatus(
    id: string,
    status: "completed" | "aborted" | "expired"
  ): Promise<void> {
    const { error } = await this.client
      .from("upload_sessions")
      .update({
        status,
        completed_at: new Date().toISOString(),
      })
      .eq("id", id);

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

    if (error || !data || !Array.isArray(data) || data.length === 0) {
      throw new Error(
        `Falha ao verificar rate limit: ${error?.message ?? "resposta vazia"}`
      );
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

  async createArtworkWithParticipantAtomic(
    params: AtomicArtworkCreationParams
  ): Promise<AtomicArtworkCreationResult> {
    const { data, error } = await this.client.rpc(
      "create_artwork_with_participant",
      {
        p_is_new_participant: params.isNewParticipant,
        p_participant_id: params.existingParticipantId ?? null,
        p_vulgo: params.vulgo,
        p_vulgo_slug: params.vulgoSlug,
        p_accent_color: params.accentColor,
        p_pin_hash: params.pinHash ?? null,
        p_neighborhood_id: params.neighborhoodId,
        p_qr_code: params.qrCode,
        p_slug: params.slug,
        p_title: params.title,
        p_description: params.description,
        p_status: params.status,
        p_audio_bucket: params.audioBucket,
        p_audio_path: params.audioPath,
        p_audio_title: params.audioTitle,
        p_images: params.images,
        p_contact_value: params.contactValue,
        p_materials: params.materials,
        p_technical_sheet: params.technicalSheet,
        p_max_artworks_per_day: params.maxArtworksPerDay,
      }
    );

    if (error) {
      const msg = error.message ?? "";
      if (error.code === "23505" && msg.includes("vulgo_slug")) {
        throw new RepositoryConflictError(
          "VULGO_ALREADY_EXISTS",
          "Este vulgo acabou de ser registrado. Informe o PIN correspondente para publicar."
        );
      }
      if (error.code === "23505" && msg.includes("qr_code")) {
        throw new RepositoryConflictError(
          "QR_COLLISION",
          "Colisão no código QR gerado."
        );
      }
      if (error.code === "23505" && msg.includes("slug")) {
        throw new RepositoryConflictError(
          "SLUG_COLLISION",
          "Colisão no slug da obra."
        );
      }
      if (msg.includes("DAILY_ARTWORK_LIMIT_REACHED")) {
        throw new RepositoryConflictError(
          "DAILY_ARTWORK_LIMIT_REACHED",
          buildDailyArtworkLimitMessage(params.maxArtworksPerDay)
        );
      }
      if (msg.includes("DUPLICATE_IMAGE_HASH")) {
        throw new RepositoryConflictError(
          "DUPLICATE_IMAGE_HASH",
          DUPLICATE_IMAGE_HASH_MESSAGE
        );
      }
      if (msg.includes("NEIGHBORHOOD_INACTIVE_OR_MISSING")) {
        throw new RepositoryConflictError(
          "NEIGHBORHOOD_INACTIVE",
          "O bairro selecionado está inativo ou não existe."
        );
      }
      throw new Error(msg);
    }

    if (!Array.isArray(data) || data.length === 0) {
      throw new Error("RPC create_artwork_with_participant não retornou registro.");
    }

    return data[0] as AtomicArtworkCreationResult;
  }

  async countArtworksCreatedSinceByParticipant(
    participantId: string,
    sinceIso: string
  ): Promise<number> {
    const { count, error } = await this.client
      .from("artworks")
      .select("id", { count: "exact", head: true })
      .eq("participant_id", participantId)
      .in("status", ["published", "pending"])
      .gte("created_at", sinceIso);

    if (error) throw new Error(error.message);
    return typeof count === "number" ? count : 0;
  }

  async hasParticipantImageWithHash(
    participantId: string,
    fileHash: string
  ): Promise<boolean> {
    const { data, error } = await this.client
      .from("artwork_images")
      .select("id, artworks!inner(participant_id, status)")
      .eq("file_hash", fileHash)
      .eq("artworks.participant_id", participantId)
      .in("artworks.status", ["published", "pending"])
      .limit(1);

    if (error) {
      // Compatibilidade transitória caso a migration 0005 ainda não tenha sido executada no banco remoto
      if (
        error.code === "42703" ||
        (error.message ?? "").toLowerCase().includes("file_hash")
      ) {
        return false;
      }
      throw new Error(error.message);
    }

    return Array.isArray(data) && data.length > 0;
  }

  async deleteArtworkByArtistAtomic(params: {
    readonly artworkId: string;
    readonly participantId: string;
  }): Promise<{
    readonly slug: string;
    readonly vulgoSlug: string;
    readonly mediaFiles: readonly {
      readonly bucket: ArtworkMediaBucket;
      readonly path: string;
    }[];
  } | null> {
    const { data: artData, error: artError } = await this.client
      .from("artworks")
      .select(
        "id, slug, status, participant_id, audio_bucket, audio_path, participants!inner(vulgo_slug)"
      )
      .eq("id", params.artworkId)
      .eq("participant_id", params.participantId)
      .in("status", ["published", "pending"])
      .maybeSingle();

    if (artError) throw new Error(artError.message);
    if (!artData) return null;

    const artRow = artData as unknown as {
      id: string;
      slug: string;
      audio_bucket: ArtworkMediaBucket | null;
      audio_path: string | null;
      participants:
        | { vulgo_slug: string }
        | Array<{ vulgo_slug: string }>;
    };

    const { data: imgData, error: imgError } = await this.client
      .from("artwork_images")
      .select("bucket, path")
      .eq("artwork_id", params.artworkId);

    if (imgError) throw new Error(imgError.message);

    const mediaFiles: Array<{ bucket: ArtworkMediaBucket; path: string }> = [];
    for (const img of (imgData ?? []) as Array<{
      bucket: ArtworkMediaBucket;
      path: string;
    }>) {
      if (img.bucket && img.path) {
        mediaFiles.push({ bucket: img.bucket, path: img.path });
      }
    }
    if (artRow.audio_bucket && artRow.audio_path) {
      mediaFiles.push({
        bucket: artRow.audio_bucket,
        path: artRow.audio_path,
      });
    }

    const { error: updError } = await this.client
      .from("artworks")
      .update({
        status: "deleted",
        audio_bucket: null,
        audio_path: null,
        updated_at: new Date().toISOString(),
      })
      .eq("id", params.artworkId)
      .eq("participant_id", params.participantId);

    if (updError) throw new Error(updError.message);

    const vulgoSlug = Array.isArray(artRow.participants)
      ? artRow.participants[0]?.vulgo_slug ?? ""
      : artRow.participants.vulgo_slug;

    return {
      slug: artRow.slug,
      vulgoSlug,
      mediaFiles,
    };
  }

  async listPublishedArtworks(
    filter: ListPublishedArtworksFilter = {}
  ): Promise<PublicArtworkDTO[]> {
    const buildQuery = (withTechnicalSheetCols: boolean) => {
      const selectCols: string = withTechnicalSheetCols
        ? `
        id, slug, qr_code, title, description, materials, technical_sheet, status,
        audio_bucket, audio_path, audio_title,
        print_available, print_price_cents, print_info, created_at,
        participants!inner(vulgo, vulgo_slug, accent_color),
        neighborhoods!inner(id, state_code, city_name, city_slug, name, slug),
        artwork_images(id, bucket, path, position, width, height)
      `
        : `
        id, slug, qr_code, title, description, status,
        audio_bucket, audio_path, audio_title,
        print_available, print_price_cents, print_info, created_at,
        participants!inner(vulgo, vulgo_slug, accent_color),
        neighborhoods!inner(id, state_code, city_name, city_slug, name, slug),
        artwork_images(id, bucket, path, position, width, height)
      `;

      const query = this.client
        .from("artworks")
        .select(selectCols)
        .eq("status", "published")
        .order("created_at", { ascending: false })
        .limit(filter.limit ?? 24);

      if (filter.state) {
        query.eq("neighborhoods.state_code", filter.state.toUpperCase());
      }
      if (filter.city) {
        query.eq("neighborhoods.city_slug", filter.city);
      }
      if (filter.neighborhood) {
        query.eq("neighborhoods.slug", filter.neighborhood);
      }
      if (filter.vulgo) {
        query.eq("participants.vulgo_slug", filter.vulgo);
      }
      return query;
    };

    const primary = await buildQuery(true);
    if (
      primary.error &&
      (primary.error.code === "42703" ||
        (primary.error.message ?? "").toLowerCase().includes("does not exist"))
    ) {
      const legacy = await buildQuery(false);
      if (legacy.error) throw new Error(legacy.error.message);
      return ((legacy.data ?? []) as unknown as JoinedArtworkRow[]).map((row) =>
        this.mapArtworkRowToPublicDTO(row)
      );
    }

    if (primary.error) throw new Error(primary.error.message);

    return ((primary.data ?? []) as unknown as JoinedArtworkRow[]).map((row) =>
      this.mapArtworkRowToPublicDTO(row)
    );
  }

  async findPublicArtworkBySlug(slug: string): Promise<PublicArtworkDTO | null> {
    const primary = await this.client
      .from("artworks")
      .select(
        `
        id, slug, qr_code, title, description, materials, technical_sheet, status,
        audio_bucket, audio_path, audio_title,
        print_available, print_price_cents, print_info, created_at,
        participants!inner(vulgo, vulgo_slug, accent_color),
        neighborhoods!inner(id, state_code, city_name, city_slug, name, slug),
        artwork_images(id, bucket, path, position, width, height)
      `
      )
      .eq("slug", slug)
      .eq("status", "published")
      .maybeSingle();

    if (
      primary.error &&
      (primary.error.code === "42703" ||
        (primary.error.message ?? "").toLowerCase().includes("does not exist"))
    ) {
      const legacy = await this.client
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
        .eq("slug", slug)
        .eq("status", "published")
        .maybeSingle();

      if (legacy.error) throw new Error(legacy.error.message);
      if (!legacy.data) return null;
      return this.mapArtworkRowToPublicDTO(
        legacy.data as unknown as JoinedArtworkRow
      );
    }

    if (primary.error) throw new Error(primary.error.message);
    if (!primary.data) return null;

    return this.mapArtworkRowToPublicDTO(
      primary.data as unknown as JoinedArtworkRow
    );
  }

  async findArtworkById(id: string): Promise<{
    artwork: V4Artwork;
    images: V4ArtworkImage[];
  } | null> {
    const primaryArt = await this.client
      .from("artworks")
      .select(
        "id, participant_id, neighborhood_id, qr_code, slug, title, description, materials, technical_sheet, status, audio_bucket, audio_path, audio_title, print_available, print_price_cents, print_info, created_at, updated_at"
      )
      .eq("id", id)
      .maybeSingle();

    let artworkData: V4Artwork | null = null;
    if (
      primaryArt.error &&
      (primaryArt.error.code === "42703" ||
        (primaryArt.error.message ?? "").toLowerCase().includes("does not exist"))
    ) {
      const legacyArt = await this.client
        .from("artworks")
        .select(
          "id, participant_id, neighborhood_id, qr_code, slug, title, description, status, audio_bucket, audio_path, audio_title, print_available, print_price_cents, print_info, created_at, updated_at"
        )
        .eq("id", id)
        .maybeSingle();
      if (legacyArt.error) throw new Error(legacyArt.error.message);
      if (!legacyArt.data) return null;
      artworkData = {
        ...(legacyArt.data as Omit<V4Artwork, "materials" | "technical_sheet">),
        materials: null,
        technical_sheet: null,
      };
    } else if (primaryArt.error) {
      throw new Error(primaryArt.error.message);
    } else if (!primaryArt.data) {
      return null;
    } else {
      artworkData = primaryArt.data as V4Artwork;
    }

    const primaryImg = await this.client
      .from("artwork_images")
      .select(
        "id, artwork_id, bucket, path, position, width, height, file_hash, created_at"
      )
      .eq("artwork_id", id)
      .order("position", { ascending: true });

    let imagesData: V4ArtworkImage[];
    if (
      primaryImg.error &&
      (primaryImg.error.code === "42703" ||
        (primaryImg.error.message ?? "").toLowerCase().includes("file_hash"))
    ) {
      const legacyImg = await this.client
        .from("artwork_images")
        .select("id, artwork_id, bucket, path, position, width, height, created_at")
        .eq("artwork_id", id)
        .order("position", { ascending: true });
      if (legacyImg.error) throw new Error(legacyImg.error.message);
      imagesData = ((legacyImg.data ?? []) as Omit<V4ArtworkImage, "file_hash">[]).map(
        (img) => ({ ...img, file_hash: null })
      );
    } else if (primaryImg.error) {
      throw new Error(primaryImg.error.message);
    } else {
      imagesData = (primaryImg.data ?? []) as V4ArtworkImage[];
    }

    return {
      artwork: artworkData,
      images: imagesData,
    };
  }

  async findParticipantProfileBySlug(
    vulgoSlug: string
  ): Promise<PublicParticipantProfileDTO | null> {
    const participant = await this.findParticipantByVulgoSlug(vulgoSlug);
    if (!participant || participant.status !== "active") return null;

    const artworks = await this.listPublishedArtworks({
      vulgo: vulgoSlug,
      limit: 60,
    });

    return {
      vulgo: participant.vulgo,
      vulgo_slug: participant.vulgo_slug,
      accent_color:
        participant.accent_color ??
        deriveParticipantAccentColor(participant.vulgo_slug),
      created_at: participant.created_at,
      artworks,
    };
  }

  async promoteArtworkRecord(params: {
    artworkId: string;
    imagePaths: readonly { id: string; bucket: ArtworkMediaBucket; path: string }[];
    audioBucket: ArtworkMediaBucket | null;
    audioPath: string | null;
  }): Promise<void> {
    for (const img of params.imagePaths) {
      const { error } = await this.client
        .from("artwork_images")
        .update({ bucket: img.bucket, path: img.path })
        .eq("id", img.id)
        .eq("artwork_id", params.artworkId);
      if (error) throw new Error(error.message);
    }

    const { error: artError } = await this.client
      .from("artworks")
      .update({
        status: "published",
        audio_bucket: params.audioBucket,
        audio_path: params.audioPath,
        updated_at: new Date().toISOString(),
      })
      .eq("id", params.artworkId);

    if (artError) throw new Error(artError.message);
  }

  async recordAdminAuditLog(entry: {
    adminId: string;
    action: string;
    entityType: string;
    entityId: string;
    changes: Record<string, unknown>;
    reason?: string | null;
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
      .select(
        "id, admin_id, action, entity_type, entity_id, changes, reason, created_at"
      )
      .single();

    if (error || !data) {
      throw new Error(`Falha ao gravar auditoria administrativa: ${error?.message}`);
    }
    return data as V4AdminAuditLog;
  }
}
