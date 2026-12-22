import "server-only";
import crypto from "node:crypto";
import { ISKRA_VISITOR_COOKIE_NAME } from "@/lib/dominio/session";

export { ISKRA_VISITOR_COOKIE_NAME };

/** 1 ano (31536000s) para persistir o progresso individual de ignição do visitante. */
export const ISKRA_SPARK_VISITOR_COOKIE_MAX_AGE_SECONDS = 31536000 as const;

const DEV_FALLBACK_VISITOR_SALT = "iskra-dev-visitor-salt-local-only-32chars";
const VISITOR_COOKIE_PATTERN = /^[a-f0-9]{32,128}$/i;

export function isValidIgnitionVisitorCookie(
  raw: string | null | undefined
): raw is string {
  return typeof raw === "string" && VISITOR_COOKIE_PATTERN.test(raw.trim());
}

export function generateIgnitionVisitorCookieValue(): string {
  return crypto.randomBytes(32).toString("hex");
}

/**
 * Resolve o salt de servidor para derivação SHA-256 do `visitor_hash`.
 * - Prioridade: `explicitSalt` -> `ISKRA_VISITOR_SALT` -> `ISKRA_SESSION_HMAC_SECRET`.
 * - Fallback determinístico permitido APENAS em desenvolvimento ou testes automatizados.
 */
export function resolveVisitorHashSalt(explicitSalt?: string): string {
  const candidate =
    explicitSalt?.trim() ||
    process.env.ISKRA_VISITOR_SALT?.trim() ||
    process.env.ISKRA_SESSION_HMAC_SECRET?.trim();

  if (candidate && candidate.length >= 16) {
    return candidate;
  }

  const isProd =
    process.env.NODE_ENV === "production" && !process.env.VITEST;
  if (isProd) {
    throw new Error(
      "ISKRA_VISITOR_SALT (ou ISKRA_SESSION_HMAC_SECRET) não configurado no ambiente de produção."
    );
  }

  return DEV_FALLBACK_VISITOR_SALT;
}

/**
 * Deriva `visitor_hash = SHA-256(salt + ":" + iskra_vid)` exclusivamente no servidor.
 */
export function deriveIgnitionVisitorHash(
  visitorCookieValue: string,
  salt: string
): string {
  return crypto
    .createHash("sha256")
    .update(`${salt}:${visitorCookieValue.trim()}`)
    .digest("hex");
}

export function resolveOrCreateVisitorIdentity(params: {
  readonly rawCookieValue: string | null | undefined;
  readonly salt: string;
}): {
  readonly visitorId: string;
  readonly visitorHash: string;
  readonly isNewCookie: boolean;
} {
  if (isValidIgnitionVisitorCookie(params.rawCookieValue)) {
    const visitorId = params.rawCookieValue.trim();
    return {
      visitorId,
      visitorHash: deriveIgnitionVisitorHash(visitorId, params.salt),
      isNewCookie: false,
    };
  }

  const visitorId = generateIgnitionVisitorCookieValue();
  return {
    visitorId,
    visitorHash: deriveIgnitionVisitorHash(visitorId, params.salt),
    isNewCookie: true,
  };
}

export function buildIgnitionVisitorCookieOptions() {
  return {
    httpOnly: true,
    sameSite: "lax" as const,
    path: "/",
    maxAge: ISKRA_SPARK_VISITOR_COOKIE_MAX_AGE_SECONDS,
    secure: process.env.NODE_ENV === "production",
  };
}
