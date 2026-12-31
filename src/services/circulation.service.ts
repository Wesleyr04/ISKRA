import "server-only";
import crypto from "node:crypto";
import {
  buildDailyArtworkLimitMessage,
  createArtworkRequestSchema,
  DAILY_ARTWORK_LIMIT_REACHED_CODE,
  DEFAULT_MAX_ARTWORKS_PER_PARTICIPANT_PER_DAY,
  DUPLICATE_IMAGE_HASH_CODE,
  DUPLICATE_IMAGE_HASH_MESSAGE,
  removeArtistArtworkSchema,
  uploadAuthorizeRequestSchema,
  V4_MEDIA_LIMITS,
} from "@/domain/schemas/circulation.schema";
import type {
  ArtworkMediaBucket,
  ArtworkStatus,
  DeclaredUploadFileSpec,
  Neighborhood,
  PublicArtworkDTO,
  PublicParticipantProfileDTO,
} from "@/domain/types/circulation";
import {
  inspectAndReprocessImage,
  inspectAudioHeader,
  MediaInspectionError,
} from "@/lib/circulation/media-inspector";
import { computeDailyNetworkHash } from "@/lib/circulation/network-hash";
import {
  computePinLockPolicy,
  hashPinScrypt,
  verifyPinScrypt,
} from "@/lib/circulation/pin";
import {
  buildArtworkSlug,
  buildQrPublicUrl,
  deriveParticipantAccentColor,
  generateOpaqueQrCode,
  normalizeVulgo,
} from "@/lib/circulation/vulgo";
import { getServerSupabaseEnv } from "@/lib/env";
import { getSaoPauloSeasonMonth } from "@/lib/dominio/season";
import {
  resolvePublicSiteUrl,
  tryResolvePublicSiteUrl,
} from "@/lib/site-url";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";
import type {
  CirculationRepository,
  CirculationStorageAdapter,
  ListPublishedArtworksFilter,
} from "@/repositories/contracts/circulation.repository";
import {
  PREVIEW_PUBLIC_ARTWORKS,
  SEED_NEIGHBORHOODS,
} from "@/repositories/memory/in-memory-circulation.repository";
import {
  RepositoryConflictError,
  SupabaseCirculationRepository,
  SupabaseCirculationStorage,
} from "@/repositories/supabase/supabase-circulation.repository";

/**
 * Calcula o instante UTC equivalente à meia-noite (00:00:00) do dia civil atual
 * no fuso oficial `America/Sao_Paulo` (BRT, UTC-03:00).
 */
export function getSaoPauloDayStartUtcIso(now: Date = new Date()): string {
  const formatter = new Intl.DateTimeFormat("en-CA", {
    timeZone: "America/Sao_Paulo",
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
  });
  const brtDate = formatter.format(now); // YYYY-MM-DD
  return new Date(`${brtDate}T00:00:00-03:00`).toISOString();
}

export class CirculationServiceError extends Error {
  readonly status: number;
  readonly code: string;
  readonly retryAfterSeconds?: number;

  constructor(
    status: number,
    code: string,
    message: string,
    retryAfterSeconds?: number
  ) {
    super(message);
    this.status = status;
    this.code = code;
    this.retryAfterSeconds = retryAfterSeconds;
    this.name = "CirculationServiceError";
  }
}

export interface CirculationServiceDeps {
  readonly repository: CirculationRepository;
  readonly storage: CirculationStorageAdapter;
  readonly siteUrl: string;
  readonly networkSaltSecret: string;
  readonly autoPublish: boolean;
  readonly maxArtworksPerDay?: number;
  readonly maxAudioSizeBytes?: number;
  readonly nowFn?: () => Date;
}

const GENERIC_PUBLICATION_ERROR_MESSAGE =
  "Não foi possível concluir a publicação agora. Tente novamente em instantes." as const;

const GENERIC_SERVICE_ERROR_MESSAGE =
  "Não foi possível processar a solicitação agora. Tente novamente em instantes." as const;

function logServerTechnicalError(context: string, err: unknown): void {
  const name = err instanceof Error ? err.name : "UnknownError";
  const rawMessage = err instanceof Error ? err.message : String(err);
  // Evita registrar eventuais valores sensíveis nos logs do servidor
  const redactedMessage = rawMessage
    .replace(/scrypt\$[^\s"'`]+/gi, "[REDACTED_HASH]")
    .replace(/Bearer\s+[^\s"'`]+/gi, "Bearer [REDACTED]");
  console.error(`[ISKRA:${context}]`, {
    error_name: name,
    error_message: redactedMessage,
  });
}

export function createProductionCirculationService(options?: {
  readonly siteUrl?: string;
}): CirculationService | null {
  const adminClient = createSupabaseAdminClient();
  if (!adminClient) return null;

  const env = getServerSupabaseEnv();
  const networkSaltSecret = env.networkSaltSecret;
  if (!networkSaltSecret) {
    throw new CirculationServiceError(
      503,
      "MISSING_SECURITY_SECRET",
      "Configuração de segurança indisponível no servidor."
    );
  }

  const resolvedSiteUrl = options?.siteUrl || env.siteUrl || resolvePublicSiteUrl();

  return new CirculationService({
    repository: new SupabaseCirculationRepository(adminClient, resolvedSiteUrl),
    storage: new SupabaseCirculationStorage(adminClient),
    siteUrl: resolvedSiteUrl,
    networkSaltSecret,
    autoPublish: env.artworkAutoPublish,
    maxArtworksPerDay: env.maxArtworksPerParticipantPerDay,
    maxAudioSizeBytes: env.maxAudioFileSizeBytes,
  });
}

export class CirculationService {
  constructor(private readonly deps: CirculationServiceDeps) {}

  private getMaxArtworksPerDay(): number {
    return (
      this.deps.maxArtworksPerDay ??
      DEFAULT_MAX_ARTWORKS_PER_PARTICIPANT_PER_DAY
    );
  }

  private getMaxAudioSizeBytes(): number {
    return this.deps.maxAudioSizeBytes ?? V4_MEDIA_LIMITS.maxAudioSizeBytes;
  }

  private getCurrentDayStartIso(): string {
    const now = this.deps.nowFn ? this.deps.nowFn() : new Date();
    return getSaoPauloDayStartUtcIso(now);
  }

  async checkVulgoAvailability(rawVulgo: string) {
    const { displayVulgo, vulgoSlug } = normalizeVulgo(rawVulgo);
    if (vulgoSlug.length < 2) {
      throw new CirculationServiceError(
        400,
        "INVALID_VULGO",
        "O vulgo precisa conter ao menos 2 caracteres alfanuméricos válidos."
      );
    }

    const existing =
      await this.deps.repository.findParticipantByVulgoSlug(vulgoSlug);

    const maxPerDay = this.getMaxArtworksPerDay();
    const todayCount = existing
      ? await this.deps.repository.countArtworksCreatedSinceByParticipant(
          existing.id,
          this.getCurrentDayStartIso()
        )
      : 0;

    return {
      display_vulgo: displayVulgo,
      vulgo_slug: vulgoSlug,
      available: existing === null,
      restricted: existing?.status === "restricted",
      artworks_today_count: todayCount,
      max_artworks_per_day: maxPerDay,
      suggested_accent_color:
        existing?.accent_color ?? deriveParticipantAccentColor(vulgoSlug),
    };
  }

  private async verifyExistingParticipantPin(
    vulgoSlug: string,
    pin: string
  ): Promise<{ participantId: string; vulgo: string; accentColor: string }> {
    const record =
      await this.deps.repository.findParticipantWithCredentials(vulgoSlug);
    if (!record) {
      throw new CirculationServiceError(
        404,
        "PARTICIPANT_NOT_FOUND",
        "Vulgo não encontrado. Ative a criação de novo vulgo para cadastrar seu PIN."
      );
    }

    if (record.participant.status === "restricted") {
      throw new CirculationServiceError(
        403,
        "PARTICIPANT_RESTRICTED",
        "Este vulgo está temporariamente restrito pela moderação."
      );
    }

    const now = new Date();
    if (record.credentials.locked_until) {
      const lockMs = Date.parse(record.credentials.locked_until);
      if (Number.isFinite(lockMs) && lockMs > now.getTime()) {
        const retryAfter = Math.max(
          1,
          Math.ceil((lockMs - now.getTime()) / 1000)
        );
        throw new CirculationServiceError(
          429,
          "PIN_LOCKED",
          `Muitas tentativas incorretas de PIN. Aguarde ${retryAfter}s antes de tentar novamente.`,
          retryAfter
        );
      }
    }

    const pinValid = await verifyPinScrypt(pin, record.credentials.pin_hash);
    if (!pinValid) {
      const policy = computePinLockPolicy(
        record.credentials.failed_attempts + 1,
        now
      );
      await this.deps.repository.updateParticipantPinLock(
        record.participant.id,
        policy.failedAttempts,
        policy.lockedUntilIso
      );

      if (policy.retryAfterSeconds > 0) {
        throw new CirculationServiceError(
          429,
          "PIN_INVALID_AND_LOCKED",
          `PIN incorreto. Proteção ativada por ${policy.retryAfterSeconds}s.`,
          policy.retryAfterSeconds
        );
      }

      throw new CirculationServiceError(
        401,
        "PIN_INVALID",
        "PIN incorreto para este vulgo."
      );
    }

    if (
      record.credentials.failed_attempts > 0 ||
      record.credentials.locked_until !== null
    ) {
      await this.deps.repository.updateParticipantPinLock(
        record.participant.id,
        0,
        null
      );
    }

    return {
      participantId: record.participant.id,
      vulgo: record.participant.vulgo,
      accentColor:
        record.participant.accent_color ??
        deriveParticipantAccentColor(record.participant.vulgo_slug),
    };
  }

  /**
   * Etapa 1 do upload em duas etapas (Seção 3.1):
   * Valida vulgo/PIN, aplica rate limit por rede (CGNAT-aware) e gera URLs assinadas
   * exclusivamente para a área privada de quarentena.
   */
  async authorizeUpload(rawBody: unknown, clientIp: string) {
    const parsed = uploadAuthorizeRequestSchema.safeParse(rawBody);
    if (!parsed.success) {
      throw new CirculationServiceError(
        400,
        "VALIDATION_ERROR",
        parsed.error.issues[0]?.message ?? "Dados de autorização inválidos."
      );
    }

    const networkHash = computeDailyNetworkHash(
      clientIp,
      this.deps.networkSaltSecret
    );
    const rateCheck = await this.deps.repository.consumeRateLimit(
      "upload_authorize:network",
      networkHash,
      60,
      30
    );
    if (!rateCheck.allowed) {
      throw new CirculationServiceError(
        429,
        "RATE_LIMITED",
        "Muitas solicitações de envio a partir desta rede. Tente novamente em instantes.",
        rateCheck.retryAfterSeconds
      );
    }

    const { vulgoSlug } = normalizeVulgo(parsed.data.vulgo);
    if (vulgoSlug.length < 2) {
      throw new CirculationServiceError(
        400,
        "INVALID_VULGO",
        "Vulgo inválido após normalização."
      );
    }

    if (parsed.data.is_new_participant) {
      const existing =
        await this.deps.repository.findParticipantByVulgoSlug(vulgoSlug);
      if (existing) {
        throw new CirculationServiceError(
          409,
          "VULGO_ALREADY_EXISTS",
          "Este vulgo já está em uso. Escolha outro vulgo ou informe o PIN correspondente."
        );
      }
    } else {
      const verified = await this.verifyExistingParticipantPin(
        vulgoSlug,
        parsed.data.pin
      );
      const maxPerDay = this.getMaxArtworksPerDay();
      const todayCount =
        await this.deps.repository.countArtworksCreatedSinceByParticipant(
          verified.participantId,
          this.getCurrentDayStartIso()
        );
      if (todayCount >= maxPerDay) {
        throw new CirculationServiceError(
          429,
          DAILY_ARTWORK_LIMIT_REACHED_CODE,
          buildDailyArtworkLimitMessage(maxPerDay)
        );
      }
    }

    const maxAudioBytes = this.getMaxAudioSizeBytes();
    for (const file of parsed.data.files) {
      if (file.slot === "audio" && file.size_bytes > maxAudioBytes) {
        const maxMb = Math.round(maxAudioBytes / (1024 * 1024));
        throw new CirculationServiceError(
          400,
          "FILE_TOO_LARGE",
          `O áudio excede o limite máximo permitido de ${maxMb} MB.`
        );
      }
    }

    const sessionId = crypto.randomUUID();
    const declaredFiles: DeclaredUploadFileSpec[] = [];
    const signedTargets: Array<{
      slot: "image" | "audio";
      position?: 0 | 1 | 2;
      quarantine_path: string;
      signed_url: string;
      token: string;
      mime_type: string;
    }> = [];

    for (const file of parsed.data.files) {
      const fileId = crypto.randomBytes(8).toString("hex");
      const slotLabel =
        file.slot === "image" ? `img-${file.position}` : "audio";
      const quarantinePath = `quarantine/${sessionId}/${slotLabel}-${fileId}`;

      const target =
        await this.deps.storage.createQuarantineSignedUpload(quarantinePath);

      declaredFiles.push({
        slot: file.slot,
        position: file.slot === "image" ? file.position : undefined,
        quarantine_path: target.path,
        mime_type: file.mime_type,
        size_bytes: file.size_bytes,
        filename: file.filename,
      });

      signedTargets.push({
        slot: file.slot,
        position: file.slot === "image" ? file.position : undefined,
        quarantine_path: target.path,
        signed_url: target.signedUrl,
        token: target.token,
        mime_type: file.mime_type,
      });
    }

    const expiresAtIso = new Date(
      Date.now() + V4_MEDIA_LIMITS.uploadSessionTtlSeconds * 1000
    ).toISOString();

    await this.deps.repository.createUploadSession({
      id: sessionId,
      vulgoSlug,
      networkHash,
      declaredFiles,
      expiresAtIso,
    });

    return {
      upload_session_id: sessionId,
      expires_at: expiresAtIso,
      uploads: signedTargets,
    };
  }

  /**
   * Etapa 2 do upload em duas etapas + criação transacional (Seções 2.1, 2.4, 2.5, 3.1, 4.1):
   * Baixa os arquivos da quarentena, realiza vistoria binária + reprocessamento `sharp`
   * (strip EXIF/GPS -> WebP), grava no bucket final conforme `ARTWORK_AUTO_PUBLISH`,
   * executa a criação transacional atômica e limpa temporários/órfãos em qualquer cenário.
   */
  async finalizeArtworkSubmission(
    rawBody: unknown,
    clientIp: string,
    autoPublishOverride?: boolean
  ) {
    const parsed = createArtworkRequestSchema.safeParse(rawBody);
    if (!parsed.success) {
      throw new CirculationServiceError(
        400,
        "VALIDATION_ERROR",
        parsed.error.issues[0]?.message ?? "Dados da obra inválidos."
      );
    }

    const networkHash = computeDailyNetworkHash(
      clientIp,
      this.deps.networkSaltSecret
    );
    const rateCheck = await this.deps.repository.consumeRateLimit(
      "artwork_create:network",
      networkHash,
      60,
      20
    );
    if (!rateCheck.allowed) {
      throw new CirculationServiceError(
        429,
        "RATE_LIMITED",
        "Limite temporário de publicações desta rede atingido.",
        rateCheck.retryAfterSeconds
      );
    }

    const session = await this.deps.repository.findUploadSessionById(
      parsed.data.upload_session_id
    );
    if (!session) {
      throw new CirculationServiceError(
        404,
        "UPLOAD_SESSION_NOT_FOUND",
        "Sessão de upload não encontrada. Reinicie o envio."
      );
    }

    const quarantinePaths = session.declared_files.map((f) => f.quarantine_path);

    if (session.status !== "authorized") {
      throw new CirculationServiceError(
        409,
        "UPLOAD_SESSION_USED",
        "Esta sessão de upload já foi finalizada ou cancelada."
      );
    }

    if (Date.parse(session.expires_at) < Date.now()) {
      await this.deps.repository.markUploadSessionStatus(session.id, "expired");
      await this.deps.storage
        .removeFiles("iskra-media-quarantine", quarantinePaths)
        .catch(() => {});
      throw new CirculationServiceError(
        410,
        "UPLOAD_SESSION_EXPIRED",
        "A autorização de upload expirou. Envie os arquivos novamente."
      );
    }

    const { displayVulgo, vulgoSlug } = normalizeVulgo(parsed.data.vulgo);
    if (
      session.vulgo_slug !== vulgoSlug ||
      session.network_hash !== networkHash
    ) {
      throw new CirculationServiceError(
        403,
        "UPLOAD_SESSION_MISMATCH",
        "Sessão de upload não corresponde ao participante ou origem autorizada."
      );
    }

    let neighborhood: Neighborhood | null = null;
    const rawNbId = parsed.data.neighborhood_id?.trim() ?? "";

    if (rawNbId.length >= 2) {
      neighborhood = await this.deps.repository.findNeighborhoodById(rawNbId);
      if (!neighborhood || !neighborhood.active) {
        throw new CirculationServiceError(
          422,
          "NEIGHBORHOOD_INACTIVE",
          "O bairro selecionado está inativo ou não existe."
        );
      }
    } else if (parsed.data.municipality_fallback) {
      const resolver =
        this.deps.repository.findOrCreateMunicipalFallbackNeighborhood;
      if (resolver) {
        neighborhood = await resolver.call(this.deps.repository, {
          stateCode: parsed.data.municipality_fallback.state_code,
          citySlug: parsed.data.municipality_fallback.city_slug,
          cityName: parsed.data.municipality_fallback.city_name,
        });
      }
      if (!neighborhood || !neighborhood.active) {
        throw new CirculationServiceError(
          422,
          "MUNICIPALITY_NOT_SUPPORTED",
          "A cidade selecionada ainda não possui cobertura territorial ativa."
        );
      }
    } else {
      throw new CirculationServiceError(
        422,
        "TERRITORY_REQUIRED",
        "Selecione o bairro ou a cidade de origem da obra."
      );
    }

    let existingParticipantId: string | undefined;
    let pinHash: string | undefined;
    let accentColor =
      parsed.data.accent_color && parsed.data.accent_color.length === 7
        ? parsed.data.accent_color
        : deriveParticipantAccentColor(vulgoSlug);

    if (parsed.data.is_new_participant) {
      pinHash = await hashPinScrypt(parsed.data.pin);
    } else {
      const verified = await this.verifyExistingParticipantPin(
        vulgoSlug,
        parsed.data.pin
      );
      existingParticipantId = verified.participantId;
      accentColor = verified.accentColor;

      // Fail-fast ANTES de processar imagens com sharp ou gravar no bucket final
      const maxPerDay = this.getMaxArtworksPerDay();
      const todayCount =
        await this.deps.repository.countArtworksCreatedSinceByParticipant(
          verified.participantId,
          this.getCurrentDayStartIso()
        );
      if (todayCount >= maxPerDay) {
        await this.deps.storage
          .removeFiles("iskra-media-quarantine", quarantinePaths)
          .catch(() => {});
        await this.deps.repository
          .markUploadSessionStatus(session.id, "aborted")
          .catch(() => {});
        throw new CirculationServiceError(
          429,
          DAILY_ARTWORK_LIMIT_REACHED_CODE,
          buildDailyArtworkLimitMessage(maxPerDay)
        );
      }
    }

    const shouldAutoPublish = autoPublishOverride ?? this.deps.autoPublish;
    const targetBucket: ArtworkMediaBucket = shouldAutoPublish
      ? "iskra-media-public"
      : "iskra-media-private";
    const targetStatus: "published" | "pending" = shouldAutoPublish
      ? "published"
      : "pending";

    const uploadedFinalPaths: string[] = [];

    try {
      const imageSpecs = session.declared_files
        .filter((f) => f.slot === "image")
        .sort((a, b) => (a.position ?? 0) - (b.position ?? 0));
      const audioSpec = session.declared_files.find((f) => f.slot === "audio");

      if (imageSpecs.length < 1 || imageSpecs.length > 3) {
        throw new CirculationServiceError(
          422,
          "INVALID_IMAGE_COUNT",
          "A obra exige entre 1 e 3 imagens válidas."
        );
      }

      const mediaBatchId = crypto.randomUUID();
      const processedImages: Array<{
        bucket: ArtworkMediaBucket;
        path: string;
        position: 0 | 1 | 2;
        width: number;
        height: number;
        file_hash: string;
      }> = [];
      const seenBatchHashes = new Set<string>();

      // Vistoria + reprocessamento sharp (remove EXIF/GPS -> WebP) + verificação SHA-256 (Seção 2.4 / 8.2)
      for (const spec of imageSpecs) {
        const rawBuf = await this.deps.storage.downloadBuffer(
          "iskra-media-quarantine",
          spec.quarantine_path
        );
        const reprocessed = await inspectAndReprocessImage({
          buffer: rawBuf,
          declaredMime: spec.mime_type,
        });

        if (seenBatchHashes.has(reprocessed.fileHash)) {
          throw new CirculationServiceError(
            409,
            DUPLICATE_IMAGE_HASH_CODE,
            DUPLICATE_IMAGE_HASH_MESSAGE
          );
        }
        seenBatchHashes.add(reprocessed.fileHash);

        if (existingParticipantId) {
          const alreadyExistsForParticipant =
            await this.deps.repository.hasParticipantImageWithHash(
              existingParticipantId,
              reprocessed.fileHash
            );
          if (alreadyExistsForParticipant) {
            throw new CirculationServiceError(
              409,
              DUPLICATE_IMAGE_HASH_CODE,
              DUPLICATE_IMAGE_HASH_MESSAGE
            );
          }
        }

        const pos = (spec.position ?? 0) as 0 | 1 | 2;
        const finalPath = `artworks/${mediaBatchId}/img-${pos}.${reprocessed.extension}`;
        await this.deps.storage.uploadBuffer(
          targetBucket,
          finalPath,
          reprocessed.buffer,
          reprocessed.mimeType
        );
        uploadedFinalPaths.push(finalPath);

        processedImages.push({
          bucket: targetBucket,
          path: finalPath,
          position: pos,
          width: reprocessed.width,
          height: reprocessed.height,
          file_hash: reprocessed.fileHash,
        });
      }

      // Vistoria opcional de áudio (MP3 / WAV / OGG / M4A até MAX_AUDIO_FILE_SIZE_MB, padrão 50 MB):
      // Valida tamanho via metadados do Storage, lê apenas os primeiros 64 KB (Range) para magic bytes
      // e promove server-side com Content-Type canônico (nunca application/octet-stream).
      let audioBucket: ArtworkMediaBucket | null = null;
      let audioPath: string | null = null;
      if (audioSpec) {
        const audioMeta = await this.deps.storage.getObjectMetadata(
          "iskra-media-quarantine",
          audioSpec.quarantine_path
        );
        const audioHeader = await this.deps.storage.downloadHeaderRange(
          "iskra-media-quarantine",
          audioSpec.quarantine_path,
          65536
        );
        const inspectedAudio = inspectAudioHeader({
          headerBuffer: audioHeader,
          totalSizeBytes: audioMeta.sizeBytes,
          maxSizeBytes: this.getMaxAudioSizeBytes(),
          declaredMime: audioSpec.mime_type,
          declaredFilename: audioSpec.filename,
        });
        const finalAudioPath = `artworks/${mediaBatchId}/audio.${inspectedAudio.extension}`;
        await this.deps.storage.copyObject({
          sourceBucket: "iskra-media-quarantine",
          sourcePath: audioSpec.quarantine_path,
          destinationBucket: targetBucket,
          destinationPath: finalAudioPath,
          contentType: inspectedAudio.mimeType,
        });
        uploadedFinalPaths.push(finalAudioPath);
        audioBucket = targetBucket;
        audioPath = finalAudioPath;
      }

      // Persistência transacional com retry automático em caso raríssimo de colisão de QR Base62
      let created: {
        artwork_id: string;
        participant_id: string;
        qr_code: string;
        slug: string;
        status: ArtworkStatus;
      } | null = null;

      for (let attempt = 0; attempt < 5; attempt++) {
        const qrCode = generateOpaqueQrCode(12);
        const slug = buildArtworkSlug(parsed.data.title, qrCode);

        try {
          created = await this.deps.repository.createArtworkWithParticipantAtomic({
            isNewParticipant: parsed.data.is_new_participant,
            existingParticipantId,
            vulgo: displayVulgo,
            vulgoSlug,
            accentColor,
            pinHash,
            neighborhoodId: neighborhood.id,
            qrCode,
            slug,
            title: parsed.data.title,
            description: parsed.data.description,
            materials: parsed.data.materials ?? null,
            technicalSheet: parsed.data.technical_sheet ?? null,
            status: targetStatus,
            audioBucket,
            audioPath,
            audioTitle:
              audioPath && parsed.data.audio_title
                ? parsed.data.audio_title
                : null,
            images: processedImages,
            contactValue:
              parsed.data.contact_value && parsed.data.contact_value.length >= 3
                ? parsed.data.contact_value
                : null,
            maxArtworksPerDay: this.getMaxArtworksPerDay(),
          });
          break;
        } catch (err) {
          if (
            err instanceof RepositoryConflictError &&
            (err.code === "QR_COLLISION" || err.code === "SLUG_COLLISION") &&
            attempt < 4
          ) {
            continue;
          }
          throw err;
        }
      }

      if (!created) {
        throw new CirculationServiceError(
          500,
          "QR_GENERATION_EXHAUSTED",
          "Não foi possível gerar um QR Code único. Tente novamente."
        );
      }

      await this.deps.repository.markUploadSessionStatus(session.id, "completed");
      await this.deps.storage
        .removeFiles("iskra-media-quarantine", quarantinePaths)
        .catch(() => {});

      const qrUrl = buildQrPublicUrl(created.qr_code, this.deps.siteUrl);

      return {
        artwork_id: created.artwork_id,
        slug: created.slug,
        qr_code: created.qr_code,
        qr_url: qrUrl,
        status: created.status,
        participant: {
          vulgo: displayVulgo,
          vulgo_slug: vulgoSlug,
          accent_color: accentColor,
        },
        neighborhood: {
          id: neighborhood.id,
          state_code: neighborhood.state_code,
          city_name: neighborhood.city_name,
          name: neighborhood.name,
        },
        qr_downloads: {
          png: `/api/artworks/${created.artwork_id}/qr?format=png`,
          svg: `/api/artworks/${created.artwork_id}/qr?format=svg`,
        },
        review_notice:
          created.status === "pending"
            ? "Sua obra foi recebida e está em revisão. Você já pode baixar e guardar o QR Code permanente, mas ele só pontuará após a aprovação."
            : null,
      };
    } catch (err) {
      // Limpeza rigorosa de arquivos órfãos no destino e temporários na quarentena (Seções 2.4 e 3.1)
      if (uploadedFinalPaths.length > 0) {
        await this.deps.storage
          .removeFiles(targetBucket, uploadedFinalPaths)
          .catch(() => {});
      }
      await this.deps.storage
        .removeFiles("iskra-media-quarantine", quarantinePaths)
        .catch(() => {});
      await this.deps.repository
        .markUploadSessionStatus(session.id, "aborted")
        .catch(() => {});

      if (err instanceof CirculationServiceError) throw err;
      if (err instanceof MediaInspectionError) {
        throw new CirculationServiceError(422, err.code, err.message);
      }
      if (err instanceof RepositoryConflictError) {
        const status =
          err.code === "NEIGHBORHOOD_INACTIVE"
            ? 422
            : err.code === "DAILY_ARTWORK_LIMIT_REACHED"
              ? 429
              : 409;
        throw new CirculationServiceError(status, err.code, err.message);
      }

      logServerTechnicalError("finalizeArtworkSubmission", err);
      throw new CirculationServiceError(
        500,
        "SUBMISSION_FAILED",
        GENERIC_PUBLICATION_ERROR_MESSAGE
      );
    }
  }

  /**
   * Remoção de obra pelo próprio artista (autenticado por Vulgo + PIN):
   * - Libera imediatamente a vaga na cota de 10 obras visíveis;
   * - Apaga fisicamente os arquivos de mídia associados no Storage
   *   (`iskra-media-public` / `iskra-media-private`) para evitar acúmulo de órfãos.
   */
  async removeArtworkByArtist(params: {
    readonly artworkId: string;
    readonly rawBody: unknown;
    readonly clientIp: string;
  }) {
    const parsed = removeArtistArtworkSchema.safeParse(params.rawBody);
    if (!parsed.success) {
      throw new CirculationServiceError(
        400,
        "VALIDATION_ERROR",
        parsed.error.issues[0]?.message ?? "Informe vulgo e PIN válidos."
      );
    }

    const { vulgoSlug } = normalizeVulgo(parsed.data.vulgo);
    if (vulgoSlug.length < 2) {
      throw new CirculationServiceError(400, "INVALID_VULGO", "Vulgo inválido.");
    }

    const networkHash = computeDailyNetworkHash(
      params.clientIp,
      this.deps.networkSaltSecret
    );
    const rateCheck = await this.deps.repository.consumeRateLimit(
      "artwork_delete:network",
      networkHash,
      60,
      30
    );
    if (!rateCheck.allowed) {
      throw new CirculationServiceError(
        429,
        "RATE_LIMITED",
        "Muitas solicitações de remoção. Tente novamente em instantes.",
        rateCheck.retryAfterSeconds
      );
    }

    const verified = await this.verifyExistingParticipantPin(
      vulgoSlug,
      parsed.data.pin
    );

    const deleted = await this.deps.repository.deleteArtworkByArtistAtomic({
      artworkId: params.artworkId,
      participantId: verified.participantId,
    });

    if (!deleted) {
      throw new CirculationServiceError(
        404,
        "ARTWORK_NOT_FOUND",
        "Obra não encontrada ou não pertence a este vulgo."
      );
    }

    // Limpeza física no Storage agrupada por bucket
    const publicPaths = deleted.mediaFiles
      .filter((f) => f.bucket === "iskra-media-public")
      .map((f) => f.path);
    const privatePaths = deleted.mediaFiles
      .filter((f) => f.bucket === "iskra-media-private")
      .map((f) => f.path);

    if (publicPaths.length > 0) {
      await this.deps.storage.removeFiles("iskra-media-public", publicPaths);
    }
    if (privatePaths.length > 0) {
      await this.deps.storage.removeFiles("iskra-media-private", privatePaths);
    }

    const todayCount =
      await this.deps.repository.countArtworksCreatedSinceByParticipant(
        verified.participantId,
        this.getCurrentDayStartIso()
      );

    return {
      ok: true as const,
      artwork_id: params.artworkId,
      slug: deleted.slug,
      vulgo_slug: deleted.vulgoSlug || vulgoSlug,
      removed_files_count: deleted.mediaFiles.length,
      artworks_today_count: todayCount,
      max_artworks_per_day: this.getMaxArtworksPerDay(),
    };
  }

  /**
   * Promoção idempotente de mídia privada -> pública ao aprovar obra pendente (Seção 3.2):
   * 1. Verifica arquivos privados;
   * 2. Copia para `iskra-media-public`;
   * 3. Verifica integridade das cópias no destino;
   * 4. Atualiza banco (`artwork_images`, `artworks.audio_bucket`, `artworks.status = 'published'`);
   * 5. Registra em `admin_audit_logs`;
   * 6. Remove os arquivos privados antigos somente após confirmação completa.
   */
  async promoteArtworkMedia(params: {
    artworkId: string;
    adminId: string;
    reason?: string | null;
  }) {
    const found = await this.deps.repository.findArtworkById(params.artworkId);
    if (!found) {
      throw new CirculationServiceError(
        404,
        "ARTWORK_NOT_FOUND",
        "Obra não encontrada."
      );
    }

    const { artwork, images } = found;
    const allImagesPublic = images.every((i) => i.bucket === "iskra-media-public");
    const audioAlreadyPublic =
      !artwork.audio_path || artwork.audio_bucket === "iskra-media-public";

    if (artwork.status === "published" && allImagesPublic && audioAlreadyPublic) {
      return {
        artwork_id: artwork.id,
        status: "published" as const,
        already_published: true,
        promoted_files: 0,
      };
    }

    const copiedPublicPaths: string[] = [];
    const oldPrivatePaths: string[] = [];

    try {
      // 1..3. Verificar origem privada, copiar para público e confirmar existência no destino
      for (const img of images) {
        if (img.bucket === "iskra-media-private") {
          const srcExists = await this.deps.storage.exists(
            "iskra-media-private",
            img.path
          );
          if (!srcExists) {
            throw new CirculationServiceError(
              409,
              "PRIVATE_MEDIA_MISSING",
              `Arquivo privado ausente: ${img.path}`
            );
          }

          const buf = await this.deps.storage.downloadBuffer(
            "iskra-media-private",
            img.path
          );
          await this.deps.storage.uploadBuffer(
            "iskra-media-public",
            img.path,
            buf,
            "image/webp"
          );
          copiedPublicPaths.push(img.path);

          const dstExists = await this.deps.storage.exists(
            "iskra-media-public",
            img.path
          );
          if (!dstExists) {
            throw new CirculationServiceError(
              500,
              "PUBLIC_COPY_VERIFICATION_FAILED",
              `Falha ao verificar cópia pública de ${img.path}.`
            );
          }
          oldPrivatePaths.push(img.path);
        }
      }

      if (artwork.audio_path && artwork.audio_bucket === "iskra-media-private") {
        const audioSrcExists = await this.deps.storage.exists(
          "iskra-media-private",
          artwork.audio_path
        );
        if (!audioSrcExists) {
          throw new CirculationServiceError(
            409,
            "PRIVATE_AUDIO_MISSING",
            "Arquivo de áudio privado ausente para promoção."
          );
        }
        const audioMime = artwork.audio_path.endsWith(".wav")
          ? "audio/wav"
          : artwork.audio_path.endsWith(".ogg")
            ? "audio/ogg"
            : artwork.audio_path.endsWith(".m4a")
              ? "audio/mp4"
              : "audio/mpeg";
        await this.deps.storage.copyObject({
          sourceBucket: "iskra-media-private",
          sourcePath: artwork.audio_path,
          destinationBucket: "iskra-media-public",
          destinationPath: artwork.audio_path,
          contentType: audioMime,
        });
        copiedPublicPaths.push(artwork.audio_path);

        const audioDstExists = await this.deps.storage.exists(
          "iskra-media-public",
          artwork.audio_path
        );
        if (!audioDstExists) {
          throw new CirculationServiceError(
            500,
            "PUBLIC_AUDIO_VERIFICATION_FAILED",
            "Falha ao verificar cópia pública do áudio."
          );
        }
        oldPrivatePaths.push(artwork.audio_path);
      }

      // 4. Atualizar banco
      await this.deps.repository.promoteArtworkRecord({
        artworkId: artwork.id,
        imagePaths: images.map((img) => ({
          id: img.id,
          bucket: "iskra-media-public",
          path: img.path,
        })),
        audioBucket: artwork.audio_path ? "iskra-media-public" : null,
        audioPath: artwork.audio_path,
      });

      // 5. Registrar auditoria administrativa (sem segredos)
      await this.deps.repository.recordAdminAuditLog({
        adminId: params.adminId,
        action: "artwork.promote_to_published",
        entityType: "artwork",
        entityId: artwork.id,
        changes: {
          previous_status: artwork.status,
          next_status: "published",
          promoted_files: oldPrivatePaths.length,
        },
        reason: params.reason ?? null,
      });

      // 6. Remover arquivos privados antigos somente após confirmação
      if (oldPrivatePaths.length > 0) {
        await this.deps.storage.removeFiles(
          "iskra-media-private",
          oldPrivatePaths
        );
      }

      return {
        artwork_id: artwork.id,
        status: "published" as const,
        already_published: false,
        promoted_files: oldPrivatePaths.length,
      };
    } catch (err) {
      // Se falhou antes do commit no banco, remove cópias parciais no bucket público mantendo o privado íntegro
      if (copiedPublicPaths.length > 0) {
        await this.deps.storage
          .removeFiles("iskra-media-public", copiedPublicPaths)
          .catch(() => {});
      }
      if (err instanceof CirculationServiceError) throw err;
      logServerTechnicalError("promoteArtworkMedia", err);
      throw new CirculationServiceError(
        500,
        "PROMOTION_FAILED",
        GENERIC_SERVICE_ERROR_MESSAGE
      );
    }
  }
}

/**
 * Leituras públicas seguras para Server Components e GET endpoints:
 * - Quando o Supabase exclusivo da ISKRA estiver configurado, consulta o PostgreSQL real;
 * - Quando `.env.local` ainda não tiver credenciais Supabase, retorna catálogo de prévia local
 *   marcado com `source: "preview"` para não quebrar o build nem a inspeção visual.
 */
export async function listPublicNeighborhoods(): Promise<{
  source: "supabase" | "preview";
  neighborhoods: Neighborhood[];
}> {
  const adminClient = createSupabaseAdminClient();
  if (!adminClient) {
    return {
      source: "preview",
      neighborhoods: [...SEED_NEIGHBORHOODS],
    };
  }

  const repo = new SupabaseCirculationRepository(adminClient);
  const neighborhoods = await repo.listActiveNeighborhoods();
  return { source: "supabase", neighborhoods };
}

export async function listPublicMunicipalCities(): Promise<
  Array<{ state_code: string; city_slug: string; city_name: string }>
> {
  const adminClient = createSupabaseAdminClient();
  if (!adminClient) {
    return [
      { state_code: "SP", city_slug: "guaira", city_name: "Guaíra" },
      { state_code: "SP", city_slug: "barretos", city_name: "Barretos" },
      { state_code: "SP", city_slug: "colina", city_name: "Colina" },
      { state_code: "SP", city_slug: "franca", city_name: "Franca" },
    ];
  }

  const repo = new SupabaseCirculationRepository(adminClient);
  return repo.listActiveMunicipalCities();
}

export async function listPublicArtworks(
  filter: ListPublishedArtworksFilter = {},
  siteUrl?: string
): Promise<{
  source: "supabase" | "preview";
  artworks: PublicArtworkDTO[];
}> {
  const adminClient = createSupabaseAdminClient();
  if (!adminClient) {
    const filtered = PREVIEW_PUBLIC_ARTWORKS.filter((art) => {
      if (filter.state && art.neighborhood.state_code !== filter.state) {
        return false;
      }
      if (filter.city && art.neighborhood.city_slug !== filter.city) {
        return false;
      }
      if (
        filter.neighborhood &&
        art.neighborhood.slug !== filter.neighborhood
      ) {
        return false;
      }
      if (filter.vulgo && art.participant.vulgo_slug !== filter.vulgo) {
        return false;
      }
      return true;
    }).slice(0, filter.limit ?? 24);

    return { source: "preview", artworks: [...filtered] };
  }

  const repo = new SupabaseCirculationRepository(adminClient, siteUrl);
  const artworks = await repo.listPublishedArtworks(filter);

  return {
    source: "supabase",
    artworks,
  };
}

export interface PostPublishArtworkReceipt {
  readonly artwork_id: string;
  readonly slug: string;
  readonly title: string;
  readonly qr_code: string;
  readonly qr_url: string;
  readonly status: "published" | "pending";
  readonly participant: {
    readonly vulgo: string;
    readonly vulgo_slug: string;
    readonly accent_color: string;
  };
  readonly qr_downloads: {
    readonly png: string;
    readonly svg: string;
  };
  readonly review_notice: string | null;
}

const VALID_RECEIPT_SLUG_RE = /^[a-z0-9-]{2,140}$/;

/**
 * Reconstrói de forma segura os dados públicos do recibo pós-publicação (`/enviar?publicada=[slug]`)
 * para que o artista não perca o QR Code nem as artes de divulgação ao atualizar a página.
 * Nunca retorna PIN, `pin_hash` ou contatos privados.
 */
export async function getArtworkPostPublishReceiptBySlug(
  rawSlug: string | undefined
): Promise<PostPublishArtworkReceipt | null> {
  const slug = rawSlug?.trim().toLowerCase() ?? "";
  if (!VALID_RECEIPT_SLUG_RE.test(slug)) return null;

  const siteUrl = tryResolvePublicSiteUrl() ?? "https://iskra-kappa.vercel.app";
  const adminClient = createSupabaseAdminClient();

  if (!adminClient) {
    const preview = PREVIEW_PUBLIC_ARTWORKS.find((a) => a.slug === slug);
    if (!preview) return null;
    return {
      artwork_id: preview.id,
      slug: preview.slug,
      title: preview.title,
      qr_code: preview.qr_code,
      qr_url: buildQrPublicUrl(preview.qr_code, siteUrl),
      status: "published",
      participant: preview.participant,
      qr_downloads: {
        png: `/api/artworks/${preview.id}/qr?format=png`,
        svg: `/api/artworks/${preview.id}/qr?format=svg`,
      },
      review_notice: null,
    };
  }

  try {
    const repo = new SupabaseCirculationRepository(adminClient, siteUrl);
    const found = await repo.findPostPublishReceiptBySlug(slug);
    if (!found) return null;

    return {
      artwork_id: found.artwork_id,
      slug: found.slug,
      title: found.title,
      qr_code: found.qr_code,
      qr_url: buildQrPublicUrl(found.qr_code, siteUrl),
      status: found.status,
      participant: found.participant,
      qr_downloads: {
        png: `/api/artworks/${found.artwork_id}/qr?format=png`,
        svg: `/api/artworks/${found.artwork_id}/qr?format=svg`,
      },
      review_notice:
        found.status === "pending"
          ? "Sua obra está em fila de moderação prévia, mas o QR Code já é permanente e pode ser baixado agora."
          : null,
    };
  } catch {
    return null;
  }
}

export async function getPublicArtworkBySlug(slug: string): Promise<{
  source: "supabase" | "preview";
  artwork: PublicArtworkDTO | null;
}> {
  const adminClient = createSupabaseAdminClient();
  if (!adminClient) {
    const found = PREVIEW_PUBLIC_ARTWORKS.find((a) => a.slug === slug) ?? null;
    return { source: "preview", artwork: found };
  }

  const repo = new SupabaseCirculationRepository(adminClient);
  const artwork = await repo.findPublicArtworkBySlug(slug);
  return { source: "supabase", artwork };
}

export async function getPublicParticipantBySlug(vulgoSlug: string): Promise<{
  source: "supabase" | "preview";
  profile: PublicParticipantProfileDTO | null;
}> {
  const adminClient = createSupabaseAdminClient();
  if (!adminClient) {
    const artworks = PREVIEW_PUBLIC_ARTWORKS.filter(
      (a) => a.participant.vulgo_slug === vulgoSlug
    );
    if (artworks.length === 0) {
      return { source: "preview", profile: null };
    }
    const first = artworks[0].participant;
    return {
      source: "preview",
      profile: {
        vulgo: first.vulgo,
        vulgo_slug: first.vulgo_slug,
        accent_color: first.accent_color,
        created_at: artworks[artworks.length - 1].created_at,
        artworks: [...artworks],
      },
    };
  }

  const repo = new SupabaseCirculationRepository(adminClient);
  const profile = await repo.findParticipantProfileBySlug(vulgoSlug);
  return { source: "supabase", profile };
}

/**
 * Top 3 obras publicadas com mais moral na temporada atual para destaque na órbita 3D da Home:
 * - Usa exclusivamente dados reais do Supabase (em modo preview ou sem obras publicadas retorna `[]`
 *   para que a órbita exiba os fallbacks locais durante a fase de testes);
 * - Ordena por Moral Geral (`qr_scans` válidos na temporada atual), desempatando por Moral Territorial,
 *   Faíscas ISKRA e data de publicação mais recente;
 * - Nunca consulta nem expõe `session_hash` ou dados sensíveis.
 */
export async function listTopMoralArtworksForOrbit(limit = 3): Promise<
  Array<{
    readonly id: string;
    readonly title: string;
    readonly vulgo: string;
    readonly imageUrl: string;
    readonly href: string;
    readonly moral: number;
    readonly rank: 1 | 2 | 3;
  }>
> {
  const adminClient = createSupabaseAdminClient();
  if (!adminClient) return [];

  const { artworks } = await listPublicArtworks({ limit: 48 });
  const withCover = artworks.filter(
    (art) => typeof art.images[0]?.url === "string" && art.images[0].url.length > 0
  );
  if (withCover.length === 0) return [];

  const seasonMonth = getSaoPauloSeasonMonth();
  const moralByArtwork = new Map<string, { general: number; territorial: number }>();

  try {
    const { data, error } = await adminClient
      .from("qr_scans")
      .select("artwork_id, counted_for_dominio")
      .eq("season_month", seasonMonth)
      .eq("counted_for_general_influence", true);

    if (!error && Array.isArray(data)) {
      for (const row of data as Array<{
        artwork_id: string;
        counted_for_dominio: boolean;
      }>) {
        const current = moralByArtwork.get(row.artwork_id) ?? {
          general: 0,
          territorial: 0,
        };
        current.general += 1;
        if (row.counted_for_dominio) {
          current.territorial += 1;
        }
        moralByArtwork.set(row.artwork_id, current);
      }
    }
  } catch {
    // Mantém desempate seguro por faíscas e recência caso a leitura de scans falhe
  }

  const ranked = [...withCover].sort((a, b) => {
    const scanA = moralByArtwork.get(a.id) ?? { general: 0, territorial: 0 };
    const scanB = moralByArtwork.get(b.id) ?? { general: 0, territorial: 0 };

    if (scanB.general !== scanA.general) return scanB.general - scanA.general;
    if (scanB.territorial !== scanA.territorial) {
      return scanB.territorial - scanA.territorial;
    }

    return b.created_at.localeCompare(a.created_at);
  });

  const cap = Math.min(3, Math.max(0, limit));
  return ranked.slice(0, cap).map((art, index) => {
    const scanGeneral = moralByArtwork.get(art.id)?.general ?? 0;
    const rank = (index + 1) as 1 | 2 | 3;
    return {
      id: art.id,
      title: art.title,
      vulgo: art.participant.vulgo,
      imageUrl: art.images[0].url,
      href: `/obra/${art.slug}`,
      moral: scanGeneral,
      rank,
    };
  });
}

/**
 * Catálogo público de prints (Seção 10):
 * Retorna exclusivamente obras publicadas com `print_available = true`.
 * Sem checkout nem gateway de pagamento nesta etapa.
 */
export async function getPublicPrintsCatalog(): Promise<{
  source: "supabase" | "preview";
  prints: PublicArtworkDTO[];
}> {
  const { source, artworks } = await listPublicArtworks({ limit: 100 });
  const prints = artworks.filter((a) => a.print?.available === true);
  return { source, prints };
}
