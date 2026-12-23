import "server-only";
import crypto from "node:crypto";
import type { StreetPassPayload } from "@/domain/types/coins";
import { ISKRA_VISITOR_COOKIE_NAME } from "@/lib/dominio/session";
import {
  computeHmacSha256Hex,
  verifyHmacSha256Signature,
} from "@/lib/security/crypto";

export { ISKRA_VISITOR_COOKIE_NAME };

export const ISKRA_STREET_PASS_COOKIE_NAME = "iskra_street_pass" as const;
/** Expiração curta de 30 minutos para autorizar a reação exclusivamente após o QR físico. */
export const ISKRA_STREET_PASS_TTL_SECONDS = 30 * 60;
/** 1 ano para manter a carteira anônima do visitante sem login. */
export const ISKRA_SIGNED_VISITOR_COOKIE_TTL_SECONDS = 60 * 60 * 24 * 365;

const DEV_FALLBACK_STREET_SECRET =
  "iskra-dev-street-pass-secret-local-only-32chars!!";

const UUID_REGEX =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const LEGACY_HEX_VISITOR_REGEX = /^[a-f0-9]{32,128}$/i;

export function resolveStreetPassSecret(explicitSecret?: string): string {
  const candidate =
    explicitSecret?.trim() ||
    process.env.ISKRA_SESSION_HMAC_SECRET?.trim() ||
    process.env.ISKRA_VISITOR_SALT?.trim();

  if (candidate && candidate.length >= 16) {
    return candidate;
  }

  const isProd = process.env.NODE_ENV === "production" && !process.env.VITEST;
  if (isProd) {
    throw new Error(
      "ISKRA_SESSION_HMAC_SECRET não configurado no ambiente de produção."
    );
  }

  return DEV_FALLBACK_STREET_SECRET;
}

/**
 * Retorna a data civil atual (`YYYY-MM-DD`) no fuso `America/Sao_Paulo` (BRT),
 * zerando a carteira exatamente à meia-noite de Brasília.
 */
export function getSaoPauloDateString(now: Date = new Date()): string {
  const parts = new Intl.DateTimeFormat("en-CA", {
    timeZone: "America/Sao_Paulo",
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
  }).formatToParts(now);

  const year = parts.find((p) => p.type === "year")?.value ?? "2026";
  const month = parts.find((p) => p.type === "month")?.value ?? "01";
  const day = parts.find((p) => p.type === "day")?.value ?? "01";
  return `${year}-${month}-${day}`;
}

/**
 * Assina um UUID de visitante anônimo para o cookie `iskra_vid` (`<uuid>.<hmac>`).
 */
export function signVisitorIdCookie(
  visitorUuid: string,
  hmacSecret: string
): string {
  const clean = visitorUuid.trim().toLowerCase();
  const sig = computeHmacSha256Hex(`vid:${clean}`, hmacSecret);
  return `${clean}.${sig}`;
}

/**
 * Extrai o `visitor_id` de um cookie `iskra_vid` assinado (ou legado hex de 64 chars).
 * Qualquer cookie adulterado é rejeitado (`null`).
 */
export function verifySignedVisitorCookie(
  rawCookie: string | null | undefined,
  hmacSecret: string
): string | null {
  if (!rawCookie) return null;
  const trimmed = rawCookie.trim();
  if (trimmed.length === 0) return null;

  const dotIdx = trimmed.indexOf(".");
  if (dotIdx > 0) {
    const idPart = trimmed.slice(0, dotIdx);
    const sigPart = trimmed.slice(dotIdx + 1);
    if (!UUID_REGEX.test(idPart) || !sigPart) return null;
    if (!verifyHmacSha256Signature(`vid:${idPart.toLowerCase()}`, sigPart, hmacSecret)) {
      return null;
    }
    return idPart.toLowerCase();
  }

  // Compatibilidade com cookies `iskra_vid` hex 64-chars já existentes no navegador do visitante
  if (LEGACY_HEX_VISITOR_REGEX.test(trimmed)) {
    return trimmed.toLowerCase();
  }

  return null;
}

export function resolveOrCreateSignedVisitor(params: {
  readonly rawCookieValue: string | null | undefined;
  readonly hmacSecret: string;
}): {
  readonly visitorId: string;
  readonly cookieValue: string;
  readonly isNewOrUpgraded: boolean;
} {
  const verified = verifySignedVisitorCookie(
    params.rawCookieValue,
    params.hmacSecret
  );
  if (verified) {
    const isAlreadySignedUuid =
      typeof params.rawCookieValue === "string" &&
      params.rawCookieValue.includes(".");
    return {
      visitorId: verified,
      cookieValue: isAlreadySignedUuid
        ? params.rawCookieValue!.trim()
        : signVisitorIdCookie(crypto.randomUUID(), params.hmacSecret),
      isNewOrUpgraded: false,
    };
  }

  const freshUuid = crypto.randomUUID();
  return {
    visitorId: freshUuid,
    cookieValue: signVisitorIdCookie(freshUuid, params.hmacSecret),
    isNewOrUpgraded: true,
  };
}

export function signStreetPassToken(
  input: {
    readonly artwork_id: string;
    readonly slug: string;
    readonly visitor_id: string;
  },
  hmacSecret: string,
  nowMs = Date.now(),
  ttlSeconds = ISKRA_STREET_PASS_TTL_SECONDS
): string {
  if (!hmacSecret || hmacSecret.length < 16) {
    throw new Error("Segredo HMAC ausente para assinatura do passe de rua.");
  }

  const iat = Math.floor(nowMs / 1000);
  const exp = iat + Math.max(60, Math.floor(ttlSeconds));
  const payload: StreetPassPayload = {
    artwork_id: input.artwork_id.trim(),
    slug: input.slug.trim(),
    visitor_id: input.visitor_id.trim().toLowerCase(),
    iat,
    exp,
  };

  const encoded = Buffer.from(JSON.stringify(payload), "utf8").toString(
    "base64url"
  );
  const sig = computeHmacSha256Hex(`street_pass:${encoded}`, hmacSecret);
  return `${encoded}.${sig}`;
}

export function verifyStreetPassToken(
  rawToken: string | null | undefined,
  hmacSecret: string,
  nowMs = Date.now()
): StreetPassPayload | null {
  if (!rawToken || !hmacSecret || hmacSecret.length < 16) return null;

  const parts = rawToken.trim().split(".");
  if (parts.length !== 2) return null;

  const [encoded, sig] = parts;
  if (!encoded || !sig) return null;
  if (!verifyHmacSha256Signature(`street_pass:${encoded}`, sig, hmacSecret)) {
    return null;
  }

  let parsed: unknown;
  try {
    parsed = JSON.parse(Buffer.from(encoded, "base64url").toString("utf8"));
  } catch {
    return null;
  }

  if (!parsed || typeof parsed !== "object") return null;
  const obj = parsed as Record<string, unknown>;

  if (
    typeof obj.artwork_id !== "string" ||
    obj.artwork_id.trim().length < 2 ||
    typeof obj.slug !== "string" ||
    obj.slug.trim().length < 2 ||
    typeof obj.visitor_id !== "string" ||
    obj.visitor_id.trim().length < 16 ||
    typeof obj.iat !== "number" ||
    typeof obj.exp !== "number" ||
    !Number.isFinite(obj.iat) ||
    !Number.isFinite(obj.exp)
  ) {
    return null;
  }

  const nowSec = Math.floor(nowMs / 1000);
  if (nowSec >= obj.exp || obj.exp - obj.iat > 60 * 60 * 2) {
    return null;
  }

  return {
    artwork_id: obj.artwork_id.trim(),
    slug: obj.slug.trim(),
    visitor_id: obj.visitor_id.trim().toLowerCase(),
    iat: obj.iat,
    exp: obj.exp,
  };
}

/**
 * Trava anti-aba anônima: `sha256(IP + User-Agent + data_BRT + server_salt)`.
 */
export function computeDeviceDayHash(params: {
  readonly clientIp: string;
  readonly userAgent: string;
  readonly dayBrt: string;
  readonly serverSalt: string;
}): string {
  const cleanIp = params.clientIp.trim().toLowerCase() || "0.0.0.0";
  const cleanUa = params.userAgent.trim().toLowerCase().slice(0, 300) || "unknown";
  return crypto
    .createHash("sha256")
    .update(`device:${cleanIp}|${cleanUa}|${params.dayBrt}|${params.serverSalt}`)
    .digest("hex");
}

/**
 * Trava de rede (CGNAT/Wi-Fi folgado): `sha256(IP + data_BRT + server_salt)`.
 */
export function computeNetworkDayHash(params: {
  readonly clientIp: string;
  readonly dayBrt: string;
  readonly serverSalt: string;
}): string {
  const cleanIp = params.clientIp.trim().toLowerCase() || "0.0.0.0";
  return crypto
    .createHash("sha256")
    .update(`network:${cleanIp}|${params.dayBrt}|${params.serverSalt}`)
    .digest("hex");
}

export function buildStreetPassCookieOptions() {
  return {
    httpOnly: true,
    secure: process.env.NODE_ENV === "production",
    sameSite: "lax" as const,
    path: "/",
    maxAge: ISKRA_STREET_PASS_TTL_SECONDS,
  };
}

export function buildSignedVisitorCookieOptions() {
  return {
    httpOnly: true,
    secure: process.env.NODE_ENV === "production",
    sameSite: "lax" as const,
    path: "/",
    maxAge: ISKRA_SIGNED_VISITOR_COOKIE_TTL_SECONDS,
  };
}
