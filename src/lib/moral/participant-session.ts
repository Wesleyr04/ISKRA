import crypto from "node:crypto";

export const ISKRA_PARTICIPANT_COOKIE_NAME = "iskra_participant";
export const ISKRA_PARTICIPANT_COOKIE_TTL_SECONDS = 60 * 60 * 24 * 7; // 7 dias

export interface ParticipantSessionPayload {
  readonly pid: string;
  readonly slug: string;
  readonly vulgo: string;
  readonly iat: number;
  readonly exp: number;
}

function signEncodedPayload(encodedPayload: string, secret: string): string {
  return crypto
    .createHmac("sha256", secret)
    .update(`participant_session:${encodedPayload}`)
    .digest("base64url");
}

/**
 * Cria token assinado por HMAC-SHA256 para o cookie `HttpOnly` de sessão
 * do participante autenticado por vulgo + PIN. Jamais contém PIN ou hash.
 */
export function createParticipantSessionToken(
  params: {
    readonly participantId: string;
    readonly vulgoSlug: string;
    readonly vulgo: string;
    readonly nowMs?: number;
  },
  hmacSecret: string
): string {
  const nowSec = Math.floor((params.nowMs ?? Date.now()) / 1000);
  const payload: ParticipantSessionPayload = {
    pid: params.participantId,
    slug: params.vulgoSlug,
    vulgo: params.vulgo,
    iat: nowSec,
    exp: nowSec + ISKRA_PARTICIPANT_COOKIE_TTL_SECONDS,
  };

  const encoded = Buffer.from(JSON.stringify(payload), "utf8").toString(
    "base64url"
  );
  const signature = signEncodedPayload(encoded, hmacSecret);
  return `${encoded}.${signature}`;
}

/**
 * Valida assinatura em tempo constante e expiração do cookie `iskra_participant`.
 */
export function verifyParticipantSessionToken(
  token: string | undefined | null,
  hmacSecret: string,
  nowMs?: number
): ParticipantSessionPayload | null {
  if (!token || typeof token !== "string") return null;
  const parts = token.split(".");
  if (parts.length !== 2) return null;

  const [encoded, providedSig] = parts;
  if (!encoded || !providedSig) return null;

  const expectedSig = signEncodedPayload(encoded, hmacSecret);
  const a = Buffer.from(providedSig, "utf8");
  const b = Buffer.from(expectedSig, "utf8");
  if (a.length !== b.length || !crypto.timingSafeEqual(a, b)) {
    return null;
  }

  try {
    const parsed = JSON.parse(
      Buffer.from(encoded, "base64url").toString("utf8")
    ) as Partial<ParticipantSessionPayload>;

    if (
      typeof parsed.pid !== "string" ||
      typeof parsed.slug !== "string" ||
      typeof parsed.vulgo !== "string" ||
      typeof parsed.exp !== "number" ||
      typeof parsed.iat !== "number"
    ) {
      return null;
    }

    const nowSec = Math.floor((nowMs ?? Date.now()) / 1000);
    if (parsed.exp <= nowSec) {
      return null;
    }

    return parsed as ParticipantSessionPayload;
  } catch {
    return null;
  }
}

export function buildParticipantCookieOptions() {
  return {
    httpOnly: true,
    secure: process.env.NODE_ENV === "production",
    sameSite: "lax" as const,
    path: "/",
    maxAge: ISKRA_PARTICIPANT_COOKIE_TTL_SECONDS,
  };
}

export function buildClearParticipantCookieOptions() {
  return {
    httpOnly: true,
    secure: process.env.NODE_ENV === "production",
    sameSite: "lax" as const,
    path: "/",
    maxAge: 0,
  };
}
