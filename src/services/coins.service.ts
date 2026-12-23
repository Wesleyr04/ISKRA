import "server-only";
import { throwStreetCoinInputSchema } from "@/domain/schemas/coins.schema";
import { qrCodeParamSchema } from "@/domain/schemas/dominio.schema";
import { artworkIdentifierParamSchema } from "@/domain/schemas/sparks.schema";
import {
  MAX_DAILY_NETWORK_COINS,
  STREET_PASS_LOCKED_NOTICE,
  type StreetCoinWalletDTO,
  type ThrowStreetCoinResultDTO,
} from "@/domain/types/coins";
import {
  computeDeviceDayHash,
  computeNetworkDayHash,
  getSaoPauloDateString,
  resolveOrCreateSignedVisitor,
  resolveStreetPassSecret,
  signStreetPassToken,
  verifySignedVisitorCookie,
  verifyStreetPassToken,
} from "@/lib/coins/street-pass";
import { getServerSupabaseEnv } from "@/lib/env";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";
import {
  CoinsRepositoryConflictError,
  type CoinsRepository,
} from "@/repositories/contracts/coins.repository";
import { PREVIEW_PUBLIC_ARTWORKS } from "@/repositories/memory/in-memory-circulation.repository";
import { InMemoryCoinsRepository } from "@/repositories/memory/in-memory-coins.repository";
import { SupabaseCoinsRepository } from "@/repositories/supabase/supabase-coins.repository";

export class CoinsServiceError extends Error {
  readonly status: number;
  readonly code: string;

  constructor(status: number, code: string, message: string) {
    super(message);
    this.status = status;
    this.code = code;
    this.name = "CoinsServiceError";
  }
}

export interface CoinsServiceDeps {
  readonly repository: CoinsRepository;
  readonly hmacSecret: string;
  readonly networkDailyCap?: number;
}

export function createProductionCoinsService(): CoinsService | null {
  const adminClient = createSupabaseAdminClient();
  if (!adminClient) return null;

  const env = getServerSupabaseEnv();
  let hmacSecret: string;
  try {
    hmacSecret = resolveStreetPassSecret(
      env.sessionHmacSecret ?? env.visitorSalt
    );
  } catch (err) {
    throw new CoinsServiceError(
      503,
      "MISSING_SECURITY_SECRETS",
      err instanceof Error
        ? err.message
        : "Segredo HMAC não configurado no servidor."
    );
  }

  return new CoinsService({
    repository: new SupabaseCoinsRepository(adminClient),
    hmacSecret,
    networkDailyCap: MAX_DAILY_NETWORK_COINS,
  });
}

export function createPreviewCoinsService(): CoinsService {
  const repo = new InMemoryCoinsRepository(
    PREVIEW_PUBLIC_ARTWORKS.map((art) => ({
      id: art.id,
      slug: art.slug,
      qr_code: art.qr_code,
      status: art.status,
      moral: art.moral ?? art.sparks?.total_sparks ?? 0,
      vulgo_slug: art.participant.vulgo_slug,
    }))
  );
  return new CoinsService({
    repository: repo,
    hmacSecret: resolveStreetPassSecret(),
    networkDailyCap: MAX_DAILY_NETWORK_COINS,
  });
}

export class CoinsService {
  private readonly networkDailyCap: number;

  constructor(private readonly deps: CoinsServiceDeps) {
    this.networkDailyCap =
      deps.networkDailyCap ?? MAX_DAILY_NETWORK_COINS;
  }

  /**
   * Rota de entrada física `/q/[code]`:
   * Valida o QR da obra publicada, garante o cookie assinado `iskra_vid`
   * e emite o passe de rua `iskra_street_pass` (30 min, exclusivo para esta obra).
   */
  async issueStreetPassForQrCode(params: {
    readonly qrCode: string;
    readonly visitorCookieValue: string | null | undefined;
    readonly now?: Date;
  }): Promise<{
    readonly artworkId: string;
    readonly slug: string;
    readonly streetPassToken: string;
    readonly visitorCookieToSet?: string;
  }> {
    const codeCheck = qrCodeParamSchema.safeParse(params.qrCode);
    if (!codeCheck.success) {
      throw new CoinsServiceError(404, "INVALID_QR_CODE", "QR Code inválido.");
    }

    const artwork = await this.deps.repository.findPublishedArtworkByQrCode(
      codeCheck.data
    );
    if (!artwork) {
      throw new CoinsServiceError(
        404,
        "ARTWORK_NOT_FOUND",
        "Obra não encontrada ou indisponível."
      );
    }

    const visitor = resolveOrCreateSignedVisitor({
      rawCookieValue: params.visitorCookieValue,
      hmacSecret: this.deps.hmacSecret,
    });

    const nowMs = (params.now ?? new Date()).getTime();
    const streetPassToken = signStreetPassToken(
      {
        artwork_id: artwork.id,
        slug: artwork.slug,
        visitor_id: visitor.visitorId,
      },
      this.deps.hmacSecret,
      nowMs
    );

    return {
      artworkId: artwork.id,
      slug: artwork.slug,
      streetPassToken,
      visitorCookieToSet: visitor.isNewOrUpgraded
        ? visitor.cookieValue
        : undefined,
    };
  }

  /**
   * Consulta o estado da carteira diária (`4 · 3 · 2 · 1`) e elegibilidade
   * de passe de rua para uma obra específica (SSR e `GET /api/obras/[slug]/coins`).
   */
  async getWalletStateForArtwork(params: {
    readonly identifier: string;
    readonly visitorCookieValue: string | null | undefined;
    readonly streetPassToken: string | null | undefined;
    readonly clientIp: string;
    readonly userAgent: string;
    readonly now?: Date;
  }): Promise<StreetCoinWalletDTO & { readonly artworkId: string; readonly slug: string }> {
    const idCheck = artworkIdentifierParamSchema.safeParse(params.identifier);
    if (!idCheck.success) {
      throw new CoinsServiceError(
        400,
        "INVALID_ARTWORK_IDENTIFIER",
        "Identificador de obra inválido."
      );
    }

    const artwork = await this.deps.repository.findPublishedArtworkByIdOrSlug(
      idCheck.data
    );
    if (!artwork) {
      throw new CoinsServiceError(
        404,
        "ARTWORK_NOT_FOUND",
        "Obra não encontrada."
      );
    }

    const now = params.now ?? new Date();
    const dayBrt = getSaoPauloDateString(now);

    const verifiedVisitorId = verifySignedVisitorCookie(
      params.visitorCookieValue,
      this.deps.hmacSecret
    );
    const verifiedPass = verifyStreetPassToken(
      params.streetPassToken,
      this.deps.hmacSecret,
      now.getTime()
    );

    const hasStreetPass =
      verifiedPass !== null &&
      verifiedPass.artwork_id === artwork.id &&
      verifiedPass.slug === artwork.slug;

    const effectiveVisitorId =
      verifiedVisitorId ?? (hasStreetPass ? verifiedPass.visitor_id : null);

    const deviceDayHash = computeDeviceDayHash({
      clientIp: params.clientIp,
      userAgent: params.userAgent,
      dayBrt,
      serverSalt: this.deps.hmacSecret,
    });

    const snapshot = await this.deps.repository.getWalletSnapshotForArtwork({
      artworkId: artwork.id,
      visitorId: effectiveVisitorId,
      deviceDayHash,
      dayBrt,
    });

    return {
      artworkId: artwork.id,
      slug: artwork.slug,
      dayBrt,
      availableCoins: snapshot.availableCoins,
      usedCoins: snapshot.usedCoins,
      thrownOnArtwork: snapshot.thrownOnArtwork,
      hasStreetPass,
      moral: snapshot.moral,
    };
  }

  /**
   * Executa o arremesso de uma moeda de rua (`4`, `3`, `2` ou `1`) em uma obra:
   * - Exige passe de rua válido (`iskra_street_pass`) emitido exclusivamente via QR Code da obra;
   * - Aplica travas anti-aba anônima (`device_day_hash`) e anti-flood de rede (`network_day_hash`);
   * - Persiste atomicamente na RPC `throw_street_coin` e soma diretamente na Moral da obra.
   */
  async throwCoin(params: {
    readonly identifier: string;
    readonly rawBody: unknown;
    readonly visitorCookieValue: string | null | undefined;
    readonly streetPassToken: string | null | undefined;
    readonly clientIp: string;
    readonly userAgent: string;
    readonly now?: Date;
  }): Promise<{
    readonly result: ThrowStreetCoinResultDTO;
    readonly visitorCookieToSet?: string;
  }> {
    const idCheck = artworkIdentifierParamSchema.safeParse(params.identifier);
    if (!idCheck.success) {
      throw new CoinsServiceError(
        400,
        "INVALID_ARTWORK_IDENTIFIER",
        "Identificador de obra inválido."
      );
    }

    const bodyCheck = throwStreetCoinInputSchema.safeParse(params.rawBody);
    if (!bodyCheck.success) {
      throw new CoinsServiceError(
        400,
        "INVALID_COIN_VALUE",
        bodyCheck.error.issues[0]?.message ??
          "Escolha uma moeda válida (4, 3, 2 ou 1)."
      );
    }

    const artwork = await this.deps.repository.findPublishedArtworkByIdOrSlug(
      idCheck.data
    );
    if (!artwork) {
      throw new CoinsServiceError(
        404,
        "ARTWORK_NOT_FOUND",
        "Obra não encontrada."
      );
    }

    const now = params.now ?? new Date();
    const verifiedPass = verifyStreetPassToken(
      params.streetPassToken,
      this.deps.hmacSecret,
      now.getTime()
    );

    if (
      !verifiedPass ||
      verifiedPass.artwork_id !== artwork.id ||
      verifiedPass.slug !== artwork.slug
    ) {
      throw new CoinsServiceError(
        403,
        "STREET_PASS_REQUIRED",
        STREET_PASS_LOCKED_NOTICE
      );
    }

    const verifiedVisitorId = verifySignedVisitorCookie(
      params.visitorCookieValue,
      this.deps.hmacSecret
    );
    const visitorId = verifiedVisitorId ?? verifiedPass.visitor_id;

    const dayBrt = getSaoPauloDateString(now);
    const deviceDayHash = computeDeviceDayHash({
      clientIp: params.clientIp,
      userAgent: params.userAgent,
      dayBrt,
      serverSalt: this.deps.hmacSecret,
    });
    const networkDayHash = computeNetworkDayHash({
      clientIp: params.clientIp,
      dayBrt,
      serverSalt: this.deps.hmacSecret,
    });

    try {
      const mutation = await this.deps.repository.throwStreetCoinAtomic({
        artworkId: artwork.id,
        visitorId,
        coinValue: bodyCheck.data.coinValue,
        deviceDayHash,
        networkDayHash,
        dayBrt,
        networkDailyCap: this.networkDailyCap,
        now,
      });

      return {
        result: {
          ok: true,
          artworkId: artwork.id,
          slug: artwork.slug,
          vulgoSlug: artwork.vulgo_slug,
          coinValue: mutation.coinValue,
          moral: mutation.newMoral,
          remainingCoins: mutation.remainingCoins,
          usedCoins: mutation.usedCoins,
          dayBrt: mutation.dayBrt,
        },
      };
    } catch (err) {
      if (err instanceof CoinsRepositoryConflictError) {
        if (err.code === "ARTWORK_NOT_FOUND") {
          throw new CoinsServiceError(404, err.code, err.message);
        }
        if (err.code === "NETWORK_DAILY_LIMIT_REACHED") {
          throw new CoinsServiceError(429, err.code, err.message);
        }
        throw new CoinsServiceError(409, err.code, err.message);
      }
      throw err;
    }
  }
}
