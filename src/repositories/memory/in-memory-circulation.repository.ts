import crypto from "node:crypto";
import type {
  ArtworkMediaBucket,
  DeclaredUploadFileSpec,
  Neighborhood,
  Participant,
  ParticipantCredentialsRecord,
  PublicArtworkDTO,
  PublicParticipantProfileDTO,
  UploadSessionRecord,
  V4AdminAuditLog,
  V4Artwork,
  V4ArtworkContact,
  V4ArtworkImage,
  V4MediaBucket,
} from "@/domain/types/circulation";
import {
  buildDailyArtworkLimitMessage,
  DUPLICATE_IMAGE_HASH_MESSAGE,
} from "@/domain/schemas/circulation.schema";
import { buildQrPublicUrl, deriveParticipantAccentColor } from "@/lib/circulation/vulgo";
import type {
  AtomicArtworkCreationParams,
  AtomicArtworkCreationResult,
  CirculationRepository,
  CirculationStorageAdapter,
  ListPublishedArtworksFilter,
  RateLimitCheckResult,
  SignedUploadTarget,
} from "@/repositories/contracts/circulation.repository";
import { RepositoryConflictError } from "@/repositories/supabase/supabase-circulation.repository";

function computeSaoPauloDayStartIso(now: Date): string {
  const formatter = new Intl.DateTimeFormat("en-CA", {
    timeZone: "America/Sao_Paulo",
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
  });
  const brtDate = formatter.format(now);
  return new Date(`${brtDate}T00:00:00-03:00`).toISOString();
}

export const SEED_NEIGHBORHOODS: readonly Neighborhood[] = [
  {
    id: "nb-sp-sao-paulo-centro",
    state_code: "SP",
    city_name: "São Paulo",
    city_slug: "sao-paulo",
    name: "Centro",
    slug: "centro",
    svg_region_id: "sp-sao-paulo-centro",
    active: true,
    display_order: 1,
    created_at: "2026-12-20T00:00:00.000Z",
  },
  {
    id: "nb-sp-sao-paulo-vila-madalena",
    state_code: "SP",
    city_name: "São Paulo",
    city_slug: "sao-paulo",
    name: "Vila Madalena",
    slug: "vila-madalena",
    svg_region_id: "sp-sao-paulo-vila-madalena",
    active: true,
    display_order: 2,
    created_at: "2026-12-20T00:00:00.000Z",
  },
  {
    id: "nb-sp-sao-paulo-pinheiros",
    state_code: "SP",
    city_name: "São Paulo",
    city_slug: "sao-paulo",
    name: "Pinheiros",
    slug: "pinheiros",
    svg_region_id: "sp-sao-paulo-pinheiros",
    active: true,
    display_order: 3,
    created_at: "2026-12-20T00:00:00.000Z",
  },
  {
    id: "nb-sp-sao-paulo-barra-funda",
    state_code: "SP",
    city_name: "São Paulo",
    city_slug: "sao-paulo",
    name: "Barra Funda",
    slug: "barra-funda",
    svg_region_id: "sp-sao-paulo-barra-funda",
    active: true,
    display_order: 4,
    created_at: "2026-12-20T00:00:00.000Z",
  },
  {
    id: "nb-sp-campinas-centro",
    state_code: "SP",
    city_name: "Campinas",
    city_slug: "campinas",
    name: "Centro",
    slug: "centro",
    svg_region_id: null,
    active: true,
    display_order: 1,
    created_at: "2026-12-20T00:00:00.000Z",
  },
  {
    id: "nb-rj-rio-de-janeiro-centro",
    state_code: "RJ",
    city_name: "Rio de Janeiro",
    city_slug: "rio-de-janeiro",
    name: "Centro",
    slug: "centro",
    svg_region_id: null,
    active: true,
    display_order: 1,
    created_at: "2026-12-20T00:00:00.000Z",
  },
  {
    id: "nb-rj-rio-de-janeiro-lapa",
    state_code: "RJ",
    city_name: "Rio de Janeiro",
    city_slug: "rio-de-janeiro",
    name: "Lapa",
    slug: "lapa",
    svg_region_id: null,
    active: true,
    display_order: 2,
    created_at: "2026-12-20T00:00:00.000Z",
  },
  {
    id: "nb-mg-belo-horizonte-centro",
    state_code: "MG",
    city_name: "Belo Horizonte",
    city_slug: "belo-horizonte",
    name: "Centro",
    slug: "centro",
    svg_region_id: null,
    active: true,
    display_order: 1,
    created_at: "2026-12-20T00:00:00.000Z",
  },
  {
    id: "nb-ba-salvador-rio-vermelho",
    state_code: "BA",
    city_name: "Salvador",
    city_slug: "salvador",
    name: "Rio Vermelho",
    slug: "rio-vermelho",
    svg_region_id: null,
    active: true,
    display_order: 1,
    created_at: "2026-12-20T00:00:00.000Z",
  },
  {
    id: "nb-pe-recife-recife-antigo",
    state_code: "PE",
    city_name: "Recife",
    city_slug: "recife",
    name: "Recife Antigo",
    slug: "recife-antigo",
    svg_region_id: null,
    active: true,
    display_order: 1,
    created_at: "2026-12-20T00:00:00.000Z",
  },
];

export const PREVIEW_PUBLIC_ARTWORKS: readonly PublicArtworkDTO[] = [
  {
    id: "preview-art-01",
    slug: "vigilia-na-barra-funda-a9k2m1",
    qr_code: "A9k2M1pQ7xZ4",
    qr_url: "http://localhost:3000/q/A9k2M1pQ7xZ4",
    title: "Vigília na Barra Funda",
    description:
      "Serigrafia e pigmento mineral aplicados em caderno de rua e distribuídos por QR físico nas travessas industriais.",
    status: "published",
    created_at: "2026-12-18T14:20:00.000Z",
    participant: {
      vulgo: "Sombra",
      vulgo_slug: "sombra",
      accent_color: "#D0BD65",
    },
    neighborhood: {
      id: "nb-sp-sao-paulo-barra-funda",
      state_code: "SP",
      city_name: "São Paulo",
      city_slug: "sao-paulo",
      name: "Barra Funda",
      slug: "barra-funda",
    },
    images: [
      {
        id: "preview-img-01",
        position: 0,
        url: "/artworks/obra-01.jpg",
        width: 1200,
        height: 1500,
      },
      {
        id: "preview-img-02",
        position: 1,
        url: "/artworks/obra-02.jpg",
        width: 1200,
        height: 1500,
      },
    ],
    audio: {
      url: "/audio/estudo-acustico-01.wav",
      title: "Nota de campo — Galpão Barra Funda",
    },
    print: {
      available: true,
      price_cents: 32000,
      info: "Tiragem assinada em papel algodão 310g · 30 × 40 cm.",
    },
  },
  {
    id: "preview-art-02",
    slug: "ecos-da-lapa-b4r8t2",
    qr_code: "B4r8T2wN6yC9",
    qr_url: "http://localhost:3000/q/B4r8T2wN6yC9",
    title: "Ecos da Lapa",
    description:
      "Impressão risográfica de duas passagens circulando entre arcos, postes e ateliês abertos.",
    status: "published",
    created_at: "2026-12-19T10:05:00.000Z",
    participant: {
      vulgo: "Kroma",
      vulgo_slug: "kroma",
      accent_color: "#38BDF8",
    },
    neighborhood: {
      id: "nb-rj-rio-de-janeiro-lapa",
      state_code: "RJ",
      city_name: "Rio de Janeiro",
      city_slug: "rio-de-janeiro",
      name: "Lapa",
      slug: "lapa",
    },
    images: [
      {
        id: "preview-img-03",
        position: 0,
        url: "/artworks/obra-03.jpg",
        width: 1200,
        height: 1500,
      },
    ],
    audio: null,
    print: null,
  },
  {
    id: "preview-art-03",
    slug: "caderno-do-rio-vermelho-c7v3n5",
    qr_code: "C7v3N5hK2jL8",
    qr_url: "http://localhost:3000/q/C7v3N5hK2jL8",
    title: "Caderno do Rio Vermelho",
    description:
      "Fotografia analógica 35mm em baixa luz e registros sonoros da orla noturna.",
    status: "published",
    created_at: "2026-12-19T19:40:00.000Z",
    participant: {
      vulgo: "Sombra",
      vulgo_slug: "sombra",
      accent_color: "#D0BD65",
    },
    neighborhood: {
      id: "nb-ba-salvador-rio-vermelho",
      state_code: "BA",
      city_name: "Salvador",
      city_slug: "salvador",
      name: "Rio Vermelho",
      slug: "rio-vermelho",
    },
    images: [
      {
        id: "preview-img-04",
        position: 0,
        url: "/artworks/obra-04.jpg",
        width: 1200,
        height: 1500,
      },
      {
        id: "preview-img-05",
        position: 1,
        url: "/artworks/obra-05.jpg",
        width: 1200,
        height: 1500,
      },
    ],
    audio: {
      url: "/audio/caderno-noturno-03.wav",
      title: "Gravação noturna — Rio Vermelho",
    },
    print: null,
  },
];

export class InMemoryCirculationStorage implements CirculationStorageAdapter {
  readonly buckets: Record<V4MediaBucket, Map<string, { buffer: Buffer; contentType: string }>> = {
    "iskra-media-public": new Map(),
    "iskra-media-private": new Map(),
    "iskra-media-quarantine": new Map(),
  };

  /** Hook opcional para testes simularem falha intermediária de Storage */
  failUploadOnPathPrefix?: string;

  /**
   * Hook opcional para testes simularem arquivos grandes (ex.: 25 MB ou 55 MB)
   * nos metadados do Storage sem alocar buffers gigantes em RAM.
   */
  readonly virtualSizeOverrides = new Map<string, number>();

  /** Contadores de telemetria para testes comprovarem leitura parcial (Range) e cópia server-side. */
  headerRangeReads = 0;
  serverSideCopies = 0;

  async createQuarantineSignedUpload(path: string): Promise<SignedUploadTarget> {
    const token = crypto.randomBytes(16).toString("hex");
    return {
      path,
      signedUrl: `https://storage.local/iskra-media-quarantine/${path}?token=${token}`,
      token,
    };
  }

  async downloadBuffer(bucket: V4MediaBucket, path: string): Promise<Buffer> {
    const entry = this.buckets[bucket].get(path);
    if (!entry) {
      throw new Error(`Arquivo ausente em ${bucket}/${path}`);
    }
    return entry.buffer;
  }

  async getObjectMetadata(
    bucket: V4MediaBucket,
    path: string
  ): Promise<{ sizeBytes: number; contentType?: string }> {
    const entry = this.buckets[bucket].get(path);
    if (!entry) {
      throw new Error(`Arquivo ausente em ${bucket}/${path}`);
    }
    const override = this.virtualSizeOverrides.get(`${bucket}:${path}`);
    return {
      sizeBytes: override ?? entry.buffer.byteLength,
      contentType: entry.contentType,
    };
  }

  async downloadHeaderRange(
    bucket: V4MediaBucket,
    path: string,
    maxBytes: number
  ): Promise<Buffer> {
    const entry = this.buckets[bucket].get(path);
    if (!entry) {
      throw new Error(`Arquivo ausente em ${bucket}/${path}`);
    }
    this.headerRangeReads += 1;
    return entry.buffer.subarray(0, Math.min(entry.buffer.byteLength, maxBytes));
  }

  async copyObject(params: {
    readonly sourceBucket: V4MediaBucket;
    readonly sourcePath: string;
    readonly destinationBucket: ArtworkMediaBucket;
    readonly destinationPath: string;
    readonly contentType: string;
  }): Promise<void> {
    const entry = this.buckets[params.sourceBucket].get(params.sourcePath);
    if (!entry) {
      throw new Error(
        `Arquivo ausente em ${params.sourceBucket}/${params.sourcePath}`
      );
    }
    if (
      this.failUploadOnPathPrefix &&
      params.destinationPath.startsWith(this.failUploadOnPathPrefix)
    ) {
      throw new Error(
        `Falha simulada de cópia em ${params.destinationBucket}/${params.destinationPath}`
      );
    }
    this.serverSideCopies += 1;
    this.buckets[params.destinationBucket].set(params.destinationPath, {
      buffer: Buffer.from(entry.buffer),
      contentType: params.contentType,
    });
    const virtualSize = this.virtualSizeOverrides.get(
      `${params.sourceBucket}:${params.sourcePath}`
    );
    if (virtualSize !== undefined) {
      this.virtualSizeOverrides.set(
        `${params.destinationBucket}:${params.destinationPath}`,
        virtualSize
      );
    }
  }

  async uploadBuffer(
    bucket: V4MediaBucket,
    path: string,
    buffer: Buffer,
    contentType: string
  ): Promise<void> {
    if (this.failUploadOnPathPrefix && path.startsWith(this.failUploadOnPathPrefix)) {
      throw new Error(`Falha simulada de upload em ${bucket}/${path}`);
    }
    this.buckets[bucket].set(path, { buffer: Buffer.from(buffer), contentType });
  }

  async exists(bucket: V4MediaBucket, path: string): Promise<boolean> {
    return this.buckets[bucket].has(path);
  }

  async removeFiles(bucket: V4MediaBucket, paths: readonly string[]): Promise<void> {
    for (const p of paths) {
      this.buckets[bucket].delete(p);
    }
  }

  getPublicUrl(bucket: ArtworkMediaBucket, path: string): string {
    return `https://storage.local/${bucket}/${path}`;
  }
}

/**
 * Repositório em memória com invariantes relacionais estritas (UNIQUE, transações atômicas
 * com rollback integral em falha) destinado à suíte de testes obrigatórios da Fase 1.
 */
export class InMemoryCirculationRepository implements CirculationRepository {
  readonly participants = new Map<string, Participant>();
  readonly credentials = new Map<string, ParticipantCredentialsRecord>();
  readonly neighborhoods = new Map<string, Neighborhood>();
  readonly artworks = new Map<string, V4Artwork>();
  readonly artworkImages = new Map<string, V4ArtworkImage[]>();
  readonly artworkContacts = new Map<string, V4ArtworkContact>();
  readonly uploadSessions = new Map<string, UploadSessionRecord>();
  readonly adminAuditLogs: V4AdminAuditLog[] = [];
  private readonly rateLimits = new Map<string, { count: number; expiresAtMs: number }>();

  /** Hook opcional para testes simularem falha de banco após criação do participante (prova rollback!) */
  failArtworkInsertOnce = false;

  /** Relógio injetável para testes determinísticos de janela diária (America/Sao_Paulo). */
  nowFn: () => Date = () => new Date();

  constructor(
    private readonly storage: CirculationStorageAdapter,
    private readonly siteUrl = "http://localhost:3000"
  ) {
    for (const nb of SEED_NEIGHBORHOODS) {
      this.neighborhoods.set(nb.id, nb);
    }
  }

  addNeighborhood(nb: Neighborhood): void {
    for (const existing of this.neighborhoods.values()) {
      if (
        existing.state_code === nb.state_code &&
        existing.city_slug === nb.city_slug &&
        existing.slug === nb.slug
      ) {
        throw new Error("UNIQUE (state_code, city_slug, slug) violated");
      }
    }
    this.neighborhoods.set(nb.id, nb);
  }

  async findParticipantByVulgoSlug(vulgoSlug: string): Promise<Participant | null> {
    for (const p of this.participants.values()) {
      if (p.vulgo_slug === vulgoSlug) return p;
    }
    return null;
  }

  async findParticipantWithCredentials(vulgoSlug: string): Promise<{
    participant: Participant;
    credentials: ParticipantCredentialsRecord;
  } | null> {
    const participant = await this.findParticipantByVulgoSlug(vulgoSlug);
    if (!participant) return null;
    const cred = this.credentials.get(participant.id);
    if (!cred) return null;
    return { participant, credentials: cred };
  }

  async updateParticipantPinLock(
    participantId: string,
    failedAttempts: number,
    lockedUntilIso: string | null
  ): Promise<void> {
    const existing = this.credentials.get(participantId);
    if (!existing) return;
    this.credentials.set(participantId, {
      ...existing,
      failed_attempts: failedAttempts,
      locked_until: lockedUntilIso,
      updated_at: new Date().toISOString(),
    });
  }

  async listActiveNeighborhoods(): Promise<Neighborhood[]> {
    return Array.from(this.neighborhoods.values())
      .filter((n) => n.active)
      .sort(
        (a, b) =>
          a.state_code.localeCompare(b.state_code) ||
          a.city_name.localeCompare(b.city_name) ||
          a.display_order - b.display_order ||
          a.name.localeCompare(b.name)
      );
  }

  async findNeighborhoodById(id: string): Promise<Neighborhood | null> {
    return this.neighborhoods.get(id) ?? null;
  }

  async findOrCreateMunicipalFallbackNeighborhood(input: {
    readonly stateCode: string;
    readonly citySlug: string;
    readonly cityName: string;
  }): Promise<Neighborhood | null> {
    for (const existing of this.neighborhoods.values()) {
      if (
        existing.state_code === input.stateCode &&
        existing.city_slug === input.citySlug &&
        existing.slug === "area-municipal"
      ) {
        return existing;
      }
    }
    const created: Neighborhood = {
      id: `nb-${input.stateCode.toLowerCase()}-${input.citySlug}-area-municipal`,
      state_code: input.stateCode,
      city_name: input.cityName,
      city_slug: input.citySlug,
      name: "Área Municipal",
      slug: "area-municipal",
      svg_region_id: null,
      active: true,
      display_order: 999,
      created_at: new Date().toISOString(),
    };
    this.neighborhoods.set(created.id, created);
    return created;
  }

  async createUploadSession(input: {
    id: string;
    vulgoSlug: string;
    networkHash: string;
    declaredFiles: readonly DeclaredUploadFileSpec[];
    expiresAtIso: string;
  }): Promise<UploadSessionRecord> {
    const rec: UploadSessionRecord = {
      id: input.id,
      vulgo_slug: input.vulgoSlug,
      network_hash: input.networkHash,
      declared_files: [...input.declaredFiles],
      status: "authorized",
      expires_at: input.expiresAtIso,
      created_at: new Date().toISOString(),
      completed_at: null,
    };
    this.uploadSessions.set(rec.id, rec);
    return rec;
  }

  async findUploadSessionById(id: string): Promise<UploadSessionRecord | null> {
    return this.uploadSessions.get(id) ?? null;
  }

  async markUploadSessionStatus(
    id: string,
    status: "completed" | "aborted" | "expired"
  ): Promise<void> {
    const existing = this.uploadSessions.get(id);
    if (!existing) return;
    this.uploadSessions.set(id, {
      ...existing,
      status,
      completed_at: new Date().toISOString(),
    });
  }

  async consumeRateLimit(
    scope: string,
    bucketKey: string,
    windowSeconds: number,
    maxRequests: number
  ): Promise<RateLimitCheckResult> {
    const nowMs = Date.now();
    const windowStart = Math.floor(nowMs / (windowSeconds * 1000));
    const key = `${scope}:${bucketKey}:${windowStart}`;
    const expiresAtMs = (windowStart + 1) * windowSeconds * 1000;

    const current = this.rateLimits.get(key);
    const nextCount = (current?.count ?? 0) + 1;
    this.rateLimits.set(key, { count: nextCount, expiresAtMs });

    return {
      allowed: nextCount <= maxRequests,
      currentCount: nextCount,
      retryAfterSeconds: Math.max(1, Math.ceil((expiresAtMs - nowMs) / 1000)),
    };
  }

  async createArtworkWithParticipantAtomic(
    params: AtomicArtworkCreationParams
  ): Promise<AtomicArtworkCreationResult> {
    // Snapshot para rollback completo se qualquer etapa falhar
    const participantsSnap = new Map(this.participants);
    const credentialsSnap = new Map(this.credentials);
    const artworksSnap = new Map(this.artworks);
    const imagesSnap = new Map(this.artworkImages);
    const contactsSnap = new Map(this.artworkContacts);

    try {
      const nb = this.neighborhoods.get(params.neighborhoodId);
      if (!nb || !nb.active) {
        throw new RepositoryConflictError(
          "NEIGHBORHOOD_INACTIVE",
          "O bairro selecionado está inativo ou não existe."
        );
      }

      if (params.images.length < 1 || params.images.length > 3) {
        throw new Error("Obra exige entre 1 e 3 imagens.");
      }

      const nowDate = this.nowFn();
      const nowIso = nowDate.toISOString();
      const dayStartIso = computeSaoPauloDayStartIso(nowDate);
      let participantId: string;

      if (params.isNewParticipant) {
        for (const existing of this.participants.values()) {
          if (existing.vulgo_slug === params.vulgoSlug) {
            throw new RepositoryConflictError(
              "VULGO_ALREADY_EXISTS",
              "Este vulgo já foi registrado."
            );
          }
        }
        if (!params.pinHash || params.pinHash.length < 32) {
          throw new Error("INVALID_PIN_HASH");
        }
        participantId = crypto.randomUUID();
        this.participants.set(participantId, {
          id: participantId,
          vulgo: params.vulgo.trim(),
          vulgo_slug: params.vulgoSlug,
          accent_color: params.accentColor,
          status: "active",
          created_at: nowIso,
        });
        this.credentials.set(participantId, {
          participant_id: participantId,
          pin_hash: params.pinHash,
          failed_attempts: 0,
          locked_until: null,
          updated_at: nowIso,
        });
      } else {
        const existing = params.existingParticipantId
          ? this.participants.get(params.existingParticipantId)
          : undefined;
        if (!existing) throw new Error("PARTICIPANT_NOT_FOUND");
        if (existing.status !== "active") throw new Error("PARTICIPANT_RESTRICTED");
        participantId = existing.id;

        const todayCount = await this.countArtworksCreatedSinceByParticipant(
          participantId,
          dayStartIso
        );
        if (todayCount >= params.maxArtworksPerDay) {
          throw new RepositoryConflictError(
            "DAILY_ARTWORK_LIMIT_REACHED",
            buildDailyArtworkLimitMessage(params.maxArtworksPerDay)
          );
        }
      }

      // Verifica duplicata exata de `file_hash` (intra-lote e histórico ativo do mesmo participante)
      const seenHashes = new Set<string>();
      for (const img of params.images) {
        if (seenHashes.has(img.file_hash)) {
          throw new RepositoryConflictError(
            "DUPLICATE_IMAGE_HASH",
            DUPLICATE_IMAGE_HASH_MESSAGE
          );
        }
        seenHashes.add(img.file_hash);

        if (!params.isNewParticipant) {
          const dup = await this.hasParticipantImageWithHash(
            participantId,
            img.file_hash
          );
          if (dup) {
            throw new RepositoryConflictError(
              "DUPLICATE_IMAGE_HASH",
              DUPLICATE_IMAGE_HASH_MESSAGE
            );
          }
        }
      }

      if (this.failArtworkInsertOnce) {
        this.failArtworkInsertOnce = false;
        throw new Error("SIMULATED_DB_FAILURE_AFTER_PARTICIPANT");
      }

      for (const existingArt of this.artworks.values()) {
        if (existingArt.qr_code === params.qrCode) {
          throw new RepositoryConflictError("QR_COLLISION", "Colisão de QR Code.");
        }
        if (existingArt.slug === params.slug) {
          throw new RepositoryConflictError("SLUG_COLLISION", "Colisão de slug.");
        }
      }

      const artworkId = crypto.randomUUID();
      this.artworks.set(artworkId, {
        id: artworkId,
        participant_id: participantId,
        neighborhood_id: params.neighborhoodId,
        qr_code: params.qrCode,
        slug: params.slug,
        title: params.title.trim(),
        description: params.description,
        materials: params.materials,
        technical_sheet: params.technicalSheet,
        status: params.status,
        audio_bucket: params.audioBucket,
        audio_path: params.audioPath,
        audio_title: params.audioTitle,
        print_available: false,
        print_price_cents: null,
        print_info: null,
        created_at: nowIso,
        updated_at: nowIso,
      });

      this.artworkImages.set(
        artworkId,
        params.images.map((img) => ({
          id: crypto.randomUUID(),
          artwork_id: artworkId,
          bucket: img.bucket,
          path: img.path,
          position: img.position,
          width: img.width,
          height: img.height,
          file_hash: img.file_hash,
          created_at: nowIso,
        }))
      );

      if (params.contactValue && params.contactValue.trim().length >= 3) {
        this.artworkContacts.set(artworkId, {
          artwork_id: artworkId,
          contact_value: params.contactValue.trim(),
          created_at: nowIso,
        });
      }

      return {
        artwork_id: artworkId,
        participant_id: participantId,
        qr_code: params.qrCode,
        slug: params.slug,
        status: params.status,
      };
    } catch (err) {
      // Rollback atômico integral
      this.participants.clear();
      participantsSnap.forEach((v, k) => this.participants.set(k, v));
      this.credentials.clear();
      credentialsSnap.forEach((v, k) => this.credentials.set(k, v));
      this.artworks.clear();
      artworksSnap.forEach((v, k) => this.artworks.set(k, v));
      this.artworkImages.clear();
      imagesSnap.forEach((v, k) => this.artworkImages.set(k, v));
      this.artworkContacts.clear();
      contactsSnap.forEach((v, k) => this.artworkContacts.set(k, v));
      throw err;
    }
  }

  async countArtworksCreatedSinceByParticipant(
    participantId: string,
    sinceIso: string
  ): Promise<number> {
    const sinceMs = Date.parse(sinceIso);
    let count = 0;
    for (const art of this.artworks.values()) {
      if (
        art.participant_id === participantId &&
        (art.status === "published" || art.status === "pending") &&
        Date.parse(art.created_at) >= sinceMs
      ) {
        count += 1;
      }
    }
    return count;
  }

  async hasParticipantImageWithHash(
    participantId: string,
    fileHash: string
  ): Promise<boolean> {
    for (const art of this.artworks.values()) {
      if (
        art.participant_id !== participantId ||
        (art.status !== "published" && art.status !== "pending")
      ) {
        continue;
      }
      const imgs = this.artworkImages.get(art.id) ?? [];
      if (imgs.some((img) => img.file_hash === fileHash)) {
        return true;
      }
    }
    return false;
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
    const art = this.artworks.get(params.artworkId);
    if (
      !art ||
      art.participant_id !== params.participantId ||
      (art.status !== "published" && art.status !== "pending")
    ) {
      return null;
    }

    const participant = this.participants.get(params.participantId);
    const images = this.artworkImages.get(params.artworkId) ?? [];
    const mediaFiles: Array<{ bucket: ArtworkMediaBucket; path: string }> =
      images.map((img) => ({ bucket: img.bucket, path: img.path }));

    if (art.audio_bucket && art.audio_path) {
      mediaFiles.push({ bucket: art.audio_bucket, path: art.audio_path });
    }

    this.artworks.set(params.artworkId, {
      ...art,
      status: "deleted",
      audio_bucket: null,
      audio_path: null,
      updated_at: new Date().toISOString(),
    });

    return {
      slug: art.slug,
      vulgoSlug: participant?.vulgo_slug ?? "",
      mediaFiles,
    };
  }

  private toPublicDTO(artwork: V4Artwork): PublicArtworkDTO | null {
    const participant = this.participants.get(artwork.participant_id);
    const nb = this.neighborhoods.get(artwork.neighborhood_id);
    if (!participant || !nb) return null;

    const imgs = [...(this.artworkImages.get(artwork.id) ?? [])].sort(
      (a, b) => a.position - b.position
    );

    return {
      id: artwork.id,
      slug: artwork.slug,
      qr_code: artwork.qr_code,
      qr_url: buildQrPublicUrl(artwork.qr_code, this.siteUrl),
      title: artwork.title,
      description: artwork.description,
      materials: artwork.materials,
      technical_sheet: artwork.technical_sheet,
      status: artwork.status,
      created_at: artwork.created_at,
      participant: {
        vulgo: participant.vulgo,
        vulgo_slug: participant.vulgo_slug,
        accent_color:
          participant.accent_color ??
          deriveParticipantAccentColor(participant.vulgo_slug),
      },
      neighborhood: {
        id: nb.id,
        state_code: nb.state_code,
        city_name: nb.city_name,
        city_slug: nb.city_slug,
        name: nb.name,
        slug: nb.slug,
      },
      images: imgs.map((img) => ({
        id: img.id,
        position: img.position,
        url: this.storage.getPublicUrl(img.bucket, img.path),
        width: img.width,
        height: img.height,
      })),
      audio:
        artwork.audio_bucket && artwork.audio_path
          ? {
              url: this.storage.getPublicUrl(
                artwork.audio_bucket,
                artwork.audio_path
              ),
              title: artwork.audio_title,
            }
          : null,
      print: artwork.print_available
        ? {
            available: true,
            price_cents: artwork.print_price_cents,
            info: artwork.print_info,
          }
        : null,
    };
  }

  async listPublishedArtworks(
    filter: ListPublishedArtworksFilter = {}
  ): Promise<PublicArtworkDTO[]> {
    const result: PublicArtworkDTO[] = [];
    for (const art of this.artworks.values()) {
      if (art.status !== "published") continue;
      const dto = this.toPublicDTO(art);
      if (!dto) continue;
      if (filter.state && dto.neighborhood.state_code !== filter.state) continue;
      if (filter.city && dto.neighborhood.city_slug !== filter.city) continue;
      if (filter.neighborhood && dto.neighborhood.slug !== filter.neighborhood) {
        continue;
      }
      if (filter.vulgo && dto.participant.vulgo_slug !== filter.vulgo) continue;
      result.push(dto);
    }

    result.sort((a, b) => b.created_at.localeCompare(a.created_at));
    return result.slice(0, filter.limit ?? 24);
  }

  async findPublicArtworkBySlug(slug: string): Promise<PublicArtworkDTO | null> {
    for (const art of this.artworks.values()) {
      if (art.slug === slug && art.status === "published") {
        return this.toPublicDTO(art);
      }
    }
    return null;
  }

  async findArtworkById(id: string): Promise<{
    artwork: V4Artwork;
    images: V4ArtworkImage[];
  } | null> {
    const art = this.artworks.get(id);
    if (!art) return null;
    return {
      artwork: art,
      images: [...(this.artworkImages.get(id) ?? [])].sort(
        (a, b) => a.position - b.position
      ),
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
    const art = this.artworks.get(params.artworkId);
    if (!art) throw new Error("Artwork not found");

    const currentImages = this.artworkImages.get(params.artworkId) ?? [];
    const updatedImages = currentImages.map((img) => {
      const next = params.imagePaths.find((p) => p.id === img.id);
      return next ? { ...img, bucket: next.bucket, path: next.path } : img;
    });
    this.artworkImages.set(params.artworkId, updatedImages);

    this.artworks.set(params.artworkId, {
      ...art,
      status: "published",
      audio_bucket: params.audioBucket,
      audio_path: params.audioPath,
      updated_at: new Date().toISOString(),
    });
  }

  async recordAdminAuditLog(entry: {
    adminId: string;
    action: string;
    entityType: string;
    entityId: string;
    changes: Record<string, unknown>;
    reason?: string | null;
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
    this.adminAuditLogs.push(log);
    return log;
  }
}
