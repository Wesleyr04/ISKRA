import "server-only";
import {
  dominioQuerySchema,
  qrCodeParamSchema,
  qrInteractionRequestSchema,
} from "@/domain/schemas/dominio.schema";
import type {
  DominioOverviewResponse,
  LocationScope,
  LocationStatus,
  VisitorPassportResponse,
} from "@/domain/types/dominio";
import { computeDailyNetworkHash } from "@/lib/circulation/network-hash";
import { detectAutomationOrPrefetch } from "@/lib/dominio/bot-detection";
import {
  isWithinSupportedTerritoryBounds,
  quantizePointToHexCell,
  resolveFallbackCityCenter,
} from "@/lib/dominio/hex-grid";
import { computeDominioOverview } from "@/lib/dominio/ranking";
import { getSaoPauloSeasonMonth } from "@/lib/dominio/season";
import { computeVisitorSessionHash } from "@/lib/dominio/session";
import { getServerSupabaseEnv } from "@/lib/env";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";
import type { DominioRepository } from "@/repositories/contracts/dominio.repository";
import { DEFAULT_CITY_MAPS } from "@/repositories/memory/in-memory-dominio.repository";
import {
  PREVIEW_PUBLIC_ARTWORKS,
  SEED_NEIGHBORHOODS,
} from "@/repositories/memory/in-memory-circulation.repository";
import { SupabaseDominioRepository } from "@/repositories/supabase/supabase-dominio.repository";

export class DominioServiceError extends Error {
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
    this.name = "DominioServiceError";
  }
}

export interface DominioServiceDeps {
  readonly repository: DominioRepository;
  readonly sessionHmacSecret: string;
  readonly networkSaltSecret: string;
  readonly maxForcePerArtworkPerMonth: number;
  readonly geolocationMaxAccuracyMeters: number;
  readonly geolocationBoundaryToleranceMeters?: number;
  readonly source: "supabase" | "preview";
}

export function createProductionDominioService(): DominioService | null {
  const adminClient = createSupabaseAdminClient();
  if (!adminClient) return null;

  const env = getServerSupabaseEnv();
  if (!env.sessionHmacSecret || !env.networkSaltSecret) {
    throw new DominioServiceError(
      503,
      "MISSING_SECURITY_SECRETS",
      "ISKRA_SESSION_HMAC_SECRET e ISKRA_NETWORK_SALT_SECRET são obrigatórios no servidor."
    );
  }

  return new DominioService({
    repository: new SupabaseDominioRepository(adminClient, env.siteUrl),
    sessionHmacSecret: env.sessionHmacSecret,
    networkSaltSecret: env.networkSaltSecret,
    maxForcePerArtworkPerMonth: env.maxForcePerArtworkPerMonth,
    geolocationMaxAccuracyMeters: env.geolocationMaxAccuracyMeters,
    geolocationBoundaryToleranceMeters: env.geolocationBoundaryToleranceMeters,
    source: "supabase",
  });
}

export class DominioService {
  constructor(private readonly deps: DominioServiceDeps) {}

  async getQrTargetPreview(qrCodeRaw: string) {
    const parsed = qrCodeParamSchema.safeParse(qrCodeRaw);
    if (!parsed.success) return null;
    return this.deps.repository.findArtworkPreviewByQrCode(parsed.data);
  }

  /**
   * Processa uma interação de QR Code em `/api/qr/[code]/interaction` (Seção 5.2 e Seção 7):
   * - Detecta `HEAD`, prefetch, previews e bots conhecidos;
   * - Aplica rate limit por `network_hash` diário (CGNAT-aware);
   * - Deriva `session_hash` internamente a partir do cookie `iskra_vid`;
   * - Quando há GPS dentro do limite de precisão (`ISKRA_GEOLOCATION_MAX_ACCURACY_METERS`),
   *   resolve coordenadas em memória via PostGIS `ST_Contains` (nunca persiste lat/lng!);
   * - Chama `register_qr_scan` uma única vez com autoridade estrita do servidor.
   */
  async processQrInteraction(params: {
    qrCode: string;
    method: string;
    headers: Headers;
    clientIp: string;
    visitorCookieValue: string;
    rawBody: unknown;
    now?: Date;
  }) {
    const codeCheck = qrCodeParamSchema.safeParse(params.qrCode);
    if (!codeCheck.success) {
      throw new DominioServiceError(
        400,
        "INVALID_QR_CODE",
        "Código QR inválido."
      );
    }

    const automation = detectAutomationOrPrefetch({
      method: params.method,
      headers: params.headers,
    });

    const sessionHash = computeVisitorSessionHash(
      params.visitorCookieValue,
      this.deps.sessionHmacSecret
    );

    // HEAD nunca contabiliza e não precisa ler corpo
    if (automation.reason === "head_request") {
      return {
        operation_status: "rejected" as const,
        artwork_slug: null,
        counted_for_general_influence: false,
        counted_for_dominio: false,
        rejection_reason: "head_request",
        location_scope: "general" as const,
        season_month: getSaoPauloSeasonMonth(params.now),
      };
    }

    const bodyCheck = qrInteractionRequestSchema.safeParse(params.rawBody);
    if (!bodyCheck.success) {
      throw new DominioServiceError(
        400,
        "INVALID_INTERACTION_PAYLOAD",
        bodyCheck.error.issues[0]?.message ?? "Payload de interação inválido."
      );
    }

    // Rate limit por rede diário (complementar, sem tratar IP como identidade individual)
    const networkHash = computeDailyNetworkHash(
      params.clientIp,
      this.deps.networkSaltSecret,
      params.now
    );
    const rateCheck = await this.deps.repository.consumeRateLimit(
      "qr_interaction:network",
      networkHash,
      60,
      90
    );

    let preRejectionReason: string | null = automation.blocked
      ? automation.reason
      : null;

    if (!rateCheck.allowed) {
      preRejectionReason = "rate_limited";
    }

    let locationScope: LocationScope = "general";
    let locationStatus: LocationStatus = "not_requested";
    let detectedNeighborhoodId: string | null = null;
    let detectedCitySlug: string | null = null;
    let detectedStateCode: string | null = null;
    let hexCellId: string | null = null;
    let accuracyMeters: number | null = null;

    if (bodyCheck.data.mode === "with_location") {
      const roundedAccuracy = Math.round(bodyCheck.data.accuracy_meters);
      accuracyMeters = roundedAccuracy;

      if (roundedAccuracy > this.deps.geolocationMaxAccuracyMeters) {
        // Precisão insuficiente -> classifica como influência geral sem atribuição territorial
        locationStatus = "inaccurate";
        locationScope = "general";
      } else if (!preRejectionReason) {
        const rawLat = bodyCheck.data.latitude;
        const rawLng = bodyCheck.data.longitude;

        // Validação de bounds geográficos (rejeita 0,0, NaN e pontos fora do Brasil)
        if (!isWithinSupportedTerritoryBounds(rawLat, rawLng)) {
          locationScope = "general";
          locationStatus = "unavailable";
        } else {
          // Coordenadas usadas APENAS em memória para resolver a geometria mais específica
          // (com margem urbana configurável no PostGIS) e quantizar em célula hexagonal (~750 m);
          // lat/lng exatas são descartadas aqui.
          const resolved =
            await this.deps.repository.resolveTerritoryFromCoordinates(
              rawLat,
              rawLng,
              this.deps.geolocationBoundaryToleranceMeters ?? 75
            );

          if (resolved && resolved.location_scope !== "general") {
            locationScope = resolved.location_scope;
            locationStatus = "verified";
            detectedNeighborhoodId = resolved.detected_neighborhood_id;
            detectedCitySlug = resolved.detected_city_slug;
            detectedStateCode = resolved.detected_state_code;
            hexCellId = quantizePointToHexCell(rawLat, rawLng);
          } else {
            // Fora de geometrias conhecidas -> influência geral sem aproximação!
            locationScope = "general";
            locationStatus = "unavailable";
          }
        }
      } else {
        locationStatus = "not_requested";
      }
    } else {
      locationScope = "general";
      locationStatus = bodyCheck.data.reason;
    }

    const result = await this.deps.repository.registerQrScanAtomic({
      qrCode: codeCheck.data,
      sessionHash,
      maxForcePerArtwork: this.deps.maxForcePerArtworkPerMonth,
      locationScope,
      locationStatus,
      detectedNeighborhoodId,
      detectedCitySlug,
      detectedStateCode,
      hexCellId,
      accuracyMeters,
      preRejectionReason,
      now: params.now,
    });

    return result;
  }

  async getDominioOverview(rawQuery: {
    month?: string;
    scope?: string;
    state?: string;
    city?: string;
  }): Promise<DominioOverviewResponse> {
    const parsed = dominioQuerySchema.safeParse(rawQuery);
    if (!parsed.success) {
      throw new DominioServiceError(
        400,
        "INVALID_DOMINIO_QUERY",
        parsed.error.issues[0]?.message ?? "Parâmetros do DOMÍNIO inválidos."
      );
    }

    const month = parsed.data.month ?? getSaoPauloSeasonMonth();
    const shouldResolveCityCenter =
      parsed.data.scope === "city" &&
      Boolean(parsed.data.state) &&
      Boolean(parsed.data.city);

    const [
      scans,
      participants,
      neighborhoods,
      cityMaps,
      cityBoundaries,
      dbCityCenter,
    ] = await Promise.all([
      this.deps.repository.listScansBySeasonMonth(month),
      this.deps.repository.listAllParticipantsPublic(),
      this.deps.repository.listAllNeighborhoods(),
      this.deps.repository.listAllCityMaps(),
      this.deps.repository.listActiveCityBoundaries
        ? this.deps.repository.listActiveCityBoundaries()
        : Promise.resolve([]),
      shouldResolveCityCenter && this.deps.repository.getCityBoundaryCenter
        ? this.deps.repository
            .getCityBoundaryCenter(parsed.data.state!, parsed.data.city!)
            .catch(() => null)
        : Promise.resolve(null),
    ]);

    const cityCenter = shouldResolveCityCenter
      ? (dbCityCenter ??
        resolveFallbackCityCenter(parsed.data.state, parsed.data.city))
      : null;

    return computeDominioOverview({
      month,
      scope: parsed.data.scope,
      state: parsed.data.state ?? null,
      city: parsed.data.city ?? null,
      cityCenter,
      scans,
      participants,
      neighborhoods,
      cityMaps,
      cityBoundaries,
      source: this.deps.source,
    });
  }

  /**
   * Névoa de Guerra (`/api/dominio/me`):
   * Resolve `iskra_vid` em `session_hash` internamente e retorna SOMENTE os IDs públicos
   * dos territórios desbloqueados — jamais expõe `session_hash` ou cookie.
   */
  async getVisitorPassport(params: {
    visitorCookieValue: string | null;
    month?: string;
  }): Promise<VisitorPassportResponse> {
    const month = params.month ?? getSaoPauloSeasonMonth();

    if (!params.visitorCookieValue) {
      return {
        month,
        unlocked_state_codes: [],
        unlocked_neighborhood_ids: [],
        states_unlocked_count: 0,
        total_states: 27,
        neighborhoods_unlocked_count: 0,
        source: this.deps.source,
      };
    }

    const sessionHash = computeVisitorSessionHash(
      params.visitorCookieValue,
      this.deps.sessionHmacSecret
    );

    const unlocked =
      await this.deps.repository.listUnlockedTerritoriesForSession({
        sessionHash,
        month,
      });

    return {
      month,
      unlocked_state_codes: unlocked.unlockedStateCodes,
      unlocked_neighborhood_ids: unlocked.unlockedNeighborhoodIds,
      states_unlocked_count: unlocked.unlockedStateCodes.length,
      total_states: 27,
      neighborhoods_unlocked_count: unlocked.unlockedNeighborhoodIds.length,
      source: this.deps.source,
    };
  }
}

/**
 * Fallback seguro de leitura para `/dominio` quando o banco ainda não tem dados ou está sem env.
 */
export function buildEmptyPreviewDominioOverview(params: {
  month?: string;
  scope?: "br" | "city";
  state?: string | null;
  city?: string | null;
}): DominioOverviewResponse {
  const month = params.month ?? getSaoPauloSeasonMonth();
  const scope = params.scope ?? "br";
  return computeDominioOverview({
    month,
    scope,
    state: params.state ?? null,
    city: params.city ?? null,
    cityCenter:
      scope === "city"
        ? resolveFallbackCityCenter(params.state, params.city)
        : null,
    scans: [],
    participants: PREVIEW_PUBLIC_ARTWORKS.map((a, idx) => ({
      id: `preview-p-${idx}`,
      vulgo: a.participant.vulgo,
      vulgo_slug: a.participant.vulgo_slug,
      accent_color: a.participant.accent_color,
      status: "active",
      created_at: a.created_at,
    })),
    neighborhoods: [...SEED_NEIGHBORHOODS],
    cityMaps: [...DEFAULT_CITY_MAPS],
    source: "preview",
  });
}
