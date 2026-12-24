import "server-only";
import {
  artworkIdParamSchema,
  createArtworkPinRequestSchema,
  participantSessionLoginSchema,
} from "@/domain/schemas/moral.schema";
import type { Participant } from "@/domain/types/circulation";
import type {
  ArtworkPinsStateDTO,
  CreateArtworkPinResult,
  InternalMoralBreakdown,
  ParticipantCollectionDTO,
  PublicParticipantMoralDTO,
  RemoveArtworkPinResult,
} from "@/domain/types/moral";
import { computeDailyNetworkHash } from "@/lib/circulation/network-hash";
import { verifyPinScrypt } from "@/lib/circulation/pin";
import { deriveParticipantAccentColor, normalizeVulgo } from "@/lib/circulation/vulgo";
import { detectAutomationOrPrefetch } from "@/lib/dominio/bot-detection";
import { getServerSupabaseEnv } from "@/lib/env";
import { reconcileMoralFromLedger } from "@/lib/moral/calculator";
import {
  createParticipantSessionToken,
  verifyParticipantSessionToken,
} from "@/lib/moral/participant-session";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";
import type { MoralRepository } from "@/repositories/contracts/moral.repository";
import { MoralRepositoryRuleError } from "@/repositories/memory/in-memory-moral.repository";
import { SupabaseMoralRepository } from "@/repositories/supabase/supabase-moral.repository";

const MAX_PIN_ATTEMPTS = 5;
const PIN_LOCK_MINUTES = 15;

export class MoralServiceError extends Error {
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
    this.name = "MoralServiceError";
  }
}

export interface MoralServiceDeps {
  readonly repository: MoralRepository;
  readonly sessionHmacSecret: string;
  readonly networkSaltSecret: string;
  readonly maxNewPinsPerParticipantPerDay: number;
}

export function createProductionMoralService(): MoralService | null {
  const adminClient = createSupabaseAdminClient();
  if (!adminClient) return null;

  const env = getServerSupabaseEnv();
  if (!env.sessionHmacSecret || !env.networkSaltSecret) {
    throw new MoralServiceError(
      503,
      "MISSING_SECURITY_SECRETS",
      "Configuração de segurança indisponível no servidor."
    );
  }

  return new MoralService({
    repository: new SupabaseMoralRepository(adminClient),
    sessionHmacSecret: env.sessionHmacSecret,
    networkSaltSecret: env.networkSaltSecret,
    maxNewPinsPerParticipantPerDay: env.maxNewPinsPerParticipantPerDay,
  });
}

function mapRuleErrorToServiceError(err: MoralRepositoryRuleError): MoralServiceError {
  switch (err.code) {
    case "ARTWORK_NOT_FOUND":
      return new MoralServiceError(404, err.code, "Obra não encontrada.");
    case "ARTWORK_NOT_PUBLISHED":
      return new MoralServiceError(
        403,
        err.code,
        "Apenas obras publicadas podem receber alfinetes."
      );
    case "SELF_PIN_FORBIDDEN":
      return new MoralServiceError(
        403,
        err.code,
        "Você não pode alfinetar a própria obra."
      );
    case "PARTICIPANT_NOT_FOUND":
      return new MoralServiceError(401, err.code, "Participante não encontrado.");
    case "PARTICIPANT_RESTRICTED":
      return new MoralServiceError(
        403,
        err.code,
        "Este vulgo está restrito no momento e não pode criar alfinetes."
      );
    case "ALREADY_PINNED":
      return new MoralServiceError(
        409,
        err.code,
        "Você já possui um alfinete ativo nesta obra. Retire-o antes de alfinetar novamente."
      );
    case "DAILY_PIN_LIMIT_REACHED":
      return new MoralServiceError(
        429,
        err.code,
        "Limite diário de novas alfinetadas atingido. Tente novamente amanhã."
      );
    case "ACTIVE_PIN_NOT_FOUND":
      return new MoralServiceError(
        404,
        err.code,
        "Você não possui alfinete ativo nesta obra para retirar."
      );
  }
}

export class MoralService {
  constructor(private readonly deps: MoralServiceDeps) {}

  resolveSessionParticipantId(
    cookieToken: string | undefined | null,
    nowMs?: number
  ): string | null {
    const payload = verifyParticipantSessionToken(
      cookieToken,
      this.deps.sessionHmacSecret,
      nowMs
    );
    return payload?.pid ?? null;
  }

  issueSessionToken(participant: Participant, nowMs?: number): string {
    return createParticipantSessionToken(
      {
        participantId: participant.id,
        vulgoSlug: participant.vulgo_slug,
        vulgo: participant.vulgo,
        nowMs,
      },
      this.deps.sessionHmacSecret
    );
  }

  /**
   * Emite cookie de sessão assinado para um participante recém-autenticado
   * no próprio servidor (ex.: logo após publicar obra em `POST /api/artworks`).
   */
  async issueSessionTokenByVulgoSlug(vulgoSlug: string): Promise<string | null> {
    const participant =
      await this.deps.repository.findParticipantByVulgoSlug(vulgoSlug);
    if (!participant || participant.status !== "active") return null;
    return this.issueSessionToken(participant);
  }

  /**
   * Autentica participante existente via vulgo + PIN (`scrypt`), aplicando
   * bloqueio progressivo contra brute force em `participant_credentials`.
   */
  async authenticateParticipant(params: {
    readonly rawBody: unknown;
    readonly clientIp: string;
    readonly now?: Date;
  }): Promise<{ readonly participant: Participant; readonly sessionToken: string }> {
    const parsed = participantSessionLoginSchema.safeParse(params.rawBody);
    if (!parsed.success) {
      throw new MoralServiceError(
        400,
        "INVALID_CREDENTIALS_INPUT",
        parsed.error.issues[0]?.message ?? "Vulgo ou PIN inválido."
      );
    }

    const now = params.now ?? new Date();
    const networkHash = computeDailyNetworkHash(
      params.clientIp,
      this.deps.networkSaltSecret,
      now
    );
    const rate = await this.deps.repository.consumeRateLimit(
      "participant_auth:network",
      networkHash,
      60,
      20
    );
    if (!rate.allowed) {
      throw new MoralServiceError(
        429,
        "RATE_LIMITED",
        "Muitas tentativas de autenticação nesta rede. Aguarde alguns instantes.",
        rate.retryAfterSeconds
      );
    }

    const { vulgoSlug } = normalizeVulgo(parsed.data.vulgo);
    if (vulgoSlug.length < 2) {
      throw new MoralServiceError(400, "INVALID_VULGO", "Vulgo inválido.");
    }

    const participant =
      await this.deps.repository.findParticipantByVulgoSlug(vulgoSlug);
    if (!participant) {
      throw new MoralServiceError(
        401,
        "INVALID_CREDENTIALS",
        "Vulgo não encontrado ou PIN incorreto."
      );
    }

    if (participant.status !== "active") {
      throw new MoralServiceError(
        403,
        "PARTICIPANT_RESTRICTED",
        "Este vulgo está restrito no momento."
      );
    }

    const creds =
      await this.deps.repository.findParticipantCredentialsByParticipantId(
        participant.id
      );
    if (!creds) {
      throw new MoralServiceError(
        401,
        "INVALID_CREDENTIALS",
        "Credenciais indisponíveis para este vulgo."
      );
    }

    if (creds.locked_until && new Date(creds.locked_until).getTime() > now.getTime()) {
      const retryAfter = Math.max(
        1,
        Math.ceil((new Date(creds.locked_until).getTime() - now.getTime()) / 1000)
      );
      throw new MoralServiceError(
        429,
        "PIN_LOCKED",
        "Muitas tentativas incorretas de PIN. Aguarde antes de tentar novamente.",
        retryAfter
      );
    }

    const validPin = await verifyPinScrypt(parsed.data.pin, creds.pin_hash);
    if (!validPin) {
      const nextAttempts = creds.failed_attempts + 1;
      const shouldLock = nextAttempts >= MAX_PIN_ATTEMPTS;
      const lockUntil = shouldLock
        ? new Date(now.getTime() + PIN_LOCK_MINUTES * 60 * 1000).toISOString()
        : null;

      await this.deps.repository.recordFailedPinAttempt(
        participant.id,
        nextAttempts,
        lockUntil
      );

      if (shouldLock) {
        throw new MoralServiceError(
          429,
          "PIN_LOCKED",
          "Muitas tentativas incorretas de PIN. Acesso temporariamente bloqueado.",
          PIN_LOCK_MINUTES * 60
        );
      }

      throw new MoralServiceError(
        401,
        "INVALID_CREDENTIALS",
        "Vulgo não encontrado ou PIN incorreto."
      );
    }

    if (creds.failed_attempts > 0 || creds.locked_until) {
      await this.deps.repository.resetPinFailures(participant.id);
    }

    const sessionToken = this.issueSessionToken(participant, now.getTime());
    return { participant, sessionToken };
  }

  async getAuthenticatedParticipant(
    cookieToken: string | undefined | null,
    nowMs?: number
  ): Promise<Participant | null> {
    const pid = this.resolveSessionParticipantId(cookieToken, nowMs);
    if (!pid) return null;
    const participant = await this.deps.repository.findParticipantById(pid);
    if (!participant || participant.status !== "active") return null;
    return participant;
  }

  /**
   * `GET /api/artworks/[id]/pins` (Seções 6.3 e 6.5):
   * - Retorna Hype publicamente para qualquer visitante;
   * - Só consulta e devolve a lista de alfinetes ativos se o participante
   *   autenticado já alfinetou ESTA obra ao menos uma vez (autorização histórica
   *   individual por obra — ter alfinetado outra obra não libera esta!).
   */
  async getArtworkPinsState(params: {
    readonly artworkIdentifier: string;
    readonly sessionCookieToken?: string | null;
    readonly nowMs?: number;
  }): Promise<ArtworkPinsStateDTO> {
    const idCheck = artworkIdParamSchema.safeParse(params.artworkIdentifier);
    if (!idCheck.success) {
      throw new MoralServiceError(400, "INVALID_ARTWORK_ID", "Obra inválida.");
    }

    const artwork = await this.deps.repository.findArtworkCoreByIdOrSlug(
      idCheck.data
    );
    if (!artwork || artwork.status !== "published") {
      throw new MoralServiceError(404, "ARTWORK_NOT_FOUND", "Obra não encontrada.");
    }

    const [hype, viewer] = await Promise.all([
      this.deps.repository.countActivePinsByArtwork(artwork.id),
      this.getAuthenticatedParticipant(params.sessionCookieToken, params.nowMs),
    ]);

    if (!viewer) {
      return {
        artwork_id: artwork.id,
        hype,
        viewer_authenticated: false,
        viewer_vulgo: null,
        viewer_is_author: false,
        viewer_has_unlocked: false,
        viewer_has_active_pin: false,
        viewer_active_pin_id: null,
        pins: [],
      };
    }

    const viewerIsAuthor = artwork.participant_id === viewer.id;
    const [hasUnlocked, activePin] = await Promise.all([
      this.deps.repository.hasParticipantEverPinnedArtwork(
        artwork.id,
        viewer.id
      ),
      this.deps.repository.findActivePinByArtworkAndParticipant(
        artwork.id,
        viewer.id
      ),
    ]);

    // ZERO TRUST (Seção 6.3): sem autorização histórica nesta obra, nunca retorna dados dos alfinetes
    const pins = hasUnlocked
      ? await this.deps.repository.listActivePinsWithAuthors(
          artwork.id,
          viewer.id
        )
      : [];

    return {
      artwork_id: artwork.id,
      hype,
      viewer_authenticated: true,
      viewer_vulgo: viewer.vulgo,
      viewer_is_author: viewerIsAuthor,
      viewer_has_unlocked: hasUnlocked,
      viewer_has_active_pin: Boolean(activePin),
      viewer_active_pin_id: activePin?.id ?? null,
      pins,
    };
  }

  /**
   * `POST /api/artworks/[id]/pins` (Seções 6.2, 6.4, 6.7, 7 e 8):
   * - Exige participante autenticado (cookie `iskra_participant` OU `{ vulgo, pin }`);
   * - Aplica anti-bot, rate limit por `network_hash` e limite diário;
   * - Cria alfinete atomicamente na RPC, garantindo unicidade, Hype, Coleção e Moral.
   */
  async createPin(params: {
    readonly artworkIdentifier: string;
    readonly sessionCookieToken?: string | null;
    readonly rawBody: unknown;
    readonly headers: Headers;
    readonly clientIp: string;
    readonly now?: Date;
  }): Promise<{
    readonly pin: CreateArtworkPinResult;
    readonly state: ArtworkPinsStateDTO;
    readonly issuedSessionToken: string | null;
  }> {
    const idCheck = artworkIdParamSchema.safeParse(params.artworkIdentifier);
    if (!idCheck.success) {
      throw new MoralServiceError(400, "INVALID_ARTWORK_ID", "Obra inválida.");
    }

    const automation = detectAutomationOrPrefetch({
      method: "POST",
      headers: params.headers,
    });
    if (automation.blocked) {
      throw new MoralServiceError(
        403,
        "AUTOMATION_BLOCKED",
        "Ação bloqueada para requisições automatizadas."
      );
    }

    const parsedBody = createArtworkPinRequestSchema.safeParse(params.rawBody);
    if (!parsedBody.success) {
      throw new MoralServiceError(
        400,
        "INVALID_PIN_PAYLOAD",
        parsedBody.error.issues[0]?.message ?? "Dados do alfinete inválidos."
      );
    }

    const now = params.now ?? new Date();
    const networkHash = computeDailyNetworkHash(
      params.clientIp,
      this.deps.networkSaltSecret,
      now
    );
    const rate = await this.deps.repository.consumeRateLimit(
      "artwork_pin_create:network",
      networkHash,
      60,
      40
    );
    if (!rate.allowed) {
      throw new MoralServiceError(
        429,
        "RATE_LIMITED",
        "Muitas ações de alfinetagem em pouco tempo. Aguarde alguns instantes.",
        rate.retryAfterSeconds
      );
    }

    let participant: Participant | null = null;
    let issuedSessionToken: string | null = null;

    if (parsedBody.data.vulgo && parsedBody.data.pin) {
      const auth = await this.authenticateParticipant({
        rawBody: { vulgo: parsedBody.data.vulgo, pin: parsedBody.data.pin },
        clientIp: params.clientIp,
        now,
      });
      participant = auth.participant;
      issuedSessionToken = auth.sessionToken;
    } else {
      participant = await this.getAuthenticatedParticipant(
        params.sessionCookieToken,
        now.getTime()
      );
    }

    if (!participant) {
      throw new MoralServiceError(
        401,
        "PARTICIPANT_AUTH_REQUIRED",
        "Informe seu vulgo e PIN para alfinetar esta obra."
      );
    }

    const artwork = await this.deps.repository.findArtworkCoreByIdOrSlug(
      idCheck.data
    );
    if (!artwork) {
      throw new MoralServiceError(404, "ARTWORK_NOT_FOUND", "Obra não encontrada.");
    }

    let created: CreateArtworkPinResult;
    try {
      created = await this.deps.repository.createPinAtomic({
        artworkId: artwork.id,
        participantId: participant.id,
        placementData: parsedBody.data.placement,
        maxNewPinsPerDay: this.deps.maxNewPinsPerParticipantPerDay,
        now,
      });
    } catch (err) {
      if (err instanceof MoralRepositoryRuleError) {
        throw mapRuleErrorToServiceError(err);
      }
      throw err;
    }

    const effectiveToken =
      issuedSessionToken ?? params.sessionCookieToken ?? null;
    const state = await this.getArtworkPinsState({
      artworkIdentifier: artwork.id,
      sessionCookieToken: effectiveToken,
      nowMs: now.getTime(),
    });

    return { pin: created, state, issuedSessionToken };
  }

  /**
   * `DELETE /api/artworks/[id]/pins/me` (Seção 6.4):
   * retira logicamente apenas o alfinete ativo do participante autenticado.
   */
  async removeMyPin(params: {
    readonly artworkIdentifier: string;
    readonly sessionCookieToken?: string | null;
    readonly headers: Headers;
    readonly clientIp: string;
    readonly now?: Date;
  }): Promise<{
    readonly removed: RemoveArtworkPinResult;
    readonly state: ArtworkPinsStateDTO;
  }> {
    const idCheck = artworkIdParamSchema.safeParse(params.artworkIdentifier);
    if (!idCheck.success) {
      throw new MoralServiceError(400, "INVALID_ARTWORK_ID", "Obra inválida.");
    }

    const automation = detectAutomationOrPrefetch({
      method: "DELETE",
      headers: params.headers,
    });
    if (automation.blocked) {
      throw new MoralServiceError(
        403,
        "AUTOMATION_BLOCKED",
        "Ação bloqueada para requisições automatizadas."
      );
    }

    const now = params.now ?? new Date();
    const participant = await this.getAuthenticatedParticipant(
      params.sessionCookieToken,
      now.getTime()
    );
    if (!participant) {
      throw new MoralServiceError(
        401,
        "PARTICIPANT_AUTH_REQUIRED",
        "Autentique-se com vulgo e PIN para retirar seu alfinete."
      );
    }

    const networkHash = computeDailyNetworkHash(
      params.clientIp,
      this.deps.networkSaltSecret,
      now
    );
    const rate = await this.deps.repository.consumeRateLimit(
      "artwork_pin_remove:network",
      networkHash,
      60,
      40
    );
    if (!rate.allowed) {
      throw new MoralServiceError(
        429,
        "RATE_LIMITED",
        "Muitas requisições em pouco tempo. Aguarde alguns instantes.",
        rate.retryAfterSeconds
      );
    }

    const artwork = await this.deps.repository.findArtworkCoreByIdOrSlug(
      idCheck.data
    );
    if (!artwork) {
      throw new MoralServiceError(404, "ARTWORK_NOT_FOUND", "Obra não encontrada.");
    }

    let removed: RemoveArtworkPinResult;
    try {
      removed = await this.deps.repository.removePinAtomic({
        artworkId: artwork.id,
        participantId: participant.id,
        now,
      });
    } catch (err) {
      if (err instanceof MoralRepositoryRuleError) {
        throw mapRuleErrorToServiceError(err);
      }
      throw err;
    }

    const state = await this.getArtworkPinsState({
      artworkIdentifier: artwork.id,
      sessionCookieToken: params.sessionCookieToken,
      nowMs: now.getTime(),
    });

    return { removed, state };
  }

  /**
   * `GET /api/collection` (Seções 7 e 14.2):
   * coleção estritamente privada do participante autenticado, sempre exibindo
   * a imagem original e a ficha técnica da obra de origem.
   */
  async getMyCollection(
    sessionCookieToken: string | undefined | null,
    nowMs?: number
  ): Promise<ParticipantCollectionDTO> {
    const participant = await this.getAuthenticatedParticipant(
      sessionCookieToken,
      nowMs
    );
    if (!participant) {
      throw new MoralServiceError(
        401,
        "PARTICIPANT_AUTH_REQUIRED",
        "Autentique-se com seu vulgo e PIN para acessar sua Coleção."
      );
    }

    const items = await this.deps.repository.listParticipantCollection(
      participant.id
    );

    return {
      participant: {
        vulgo: participant.vulgo,
        vulgo_slug: participant.vulgo_slug,
        accent_color:
          participant.accent_color ??
          deriveParticipantAccentColor(participant.vulgo_slug),
      },
      total_items: items.length,
      items,
    };
  }

  /**
   * Diagnóstico interno (exclusivo de backend/admin): reconcilia todos os pilares
   * diretamente do livro-razão `participant_activity_events`.
   */
  async getInternalMoralBreakdown(
    participantId: string
  ): Promise<InternalMoralBreakdown> {
    const events =
      await this.deps.repository.listValidActivityEventsByParticipant(
        participantId
      );
    return reconcileMoralFromLedger(participantId, events);
  }

  /**
   * `GET /api/participants/[vulgo_slug]/moral` (Seção 8.8):
   * retorna EXCLUSIVAMENTE o valor consolidado da Moral (sem pilares, marcos,
   * fórmula, ranking global ou dados sensíveis).
   */
  async getPublicParticipantMoral(
    vulgoSlugRaw: string
  ): Promise<PublicParticipantMoralDTO | null> {
    const { vulgoSlug } = normalizeVulgo(vulgoSlugRaw);
    if (vulgoSlug.length < 2) return null;

    const participant =
      await this.deps.repository.findParticipantByVulgoSlug(vulgoSlug);
    if (!participant) return null;

    const breakdown = await this.getInternalMoralBreakdown(participant.id);
    return {
      vulgo: participant.vulgo,
      vulgo_slug: participant.vulgo_slug,
      moral: breakdown.moral,
    };
  }
}

export async function getPublicParticipantMoralSafe(
  vulgoSlug: string
): Promise<PublicParticipantMoralDTO | null> {
  try {
    const service = createProductionMoralService();
    if (!service) return null;
    return await service.getPublicParticipantMoral(vulgoSlug);
  } catch {
    return null;
  }
}
