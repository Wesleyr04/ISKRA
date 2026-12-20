import "server-only";
import {
  computeHmacSha256Hex,
  generateOpaqueToken,
} from "@/lib/security/crypto";

export const ISKRA_VISITOR_COOKIE_NAME = "iskra_vid" as const;
export const ISKRA_VISITOR_COOKIE_TTL_SECONDS = 60 * 60 * 24 * 180; // 180 dias (Seção 6.5)

/**
 * Gera valor aleatório de 32 bytes (64 chars hex) para o cookie anônimo `iskra_vid`.
 */
export function generateVisitorCookieValue(): string {
  return generateOpaqueToken(32);
}

export function isValidVisitorCookieValue(
  raw: string | null | undefined
): raw is string {
  return typeof raw === "string" && /^[a-f0-9]{64}$/i.test(raw.trim());
}

/**
 * Deriva `session_hash = HMAC-SHA256(ISKRA_SESSION_HMAC_SECRET, cookie_value)` (Seção 6.5).
 * O valor original do cookie nunca é persistido em `qr_scans` e o hash nunca é exposto em APIs.
 */
export function computeVisitorSessionHash(
  cookieValue: string,
  hmacSecret: string
): string {
  if (!hmacSecret || hmacSecret.length < 16) {
    throw new Error("ISKRA_SESSION_HMAC_SECRET ausente ou curto demais.");
  }
  return computeHmacSha256Hex(cookieValue.trim(), hmacSecret);
}

export function buildVisitorCookieOptions() {
  return {
    httpOnly: true,
    secure: process.env.NODE_ENV === "production",
    sameSite: "lax" as const,
    path: "/",
    maxAge: ISKRA_VISITOR_COOKIE_TTL_SECONDS,
  };
}
