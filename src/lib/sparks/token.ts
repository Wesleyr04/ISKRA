import "server-only";
import type { LocationScope } from "@/domain/types/dominio";
import type { SparkPassPayload } from "@/domain/types/sparks";
import {
  computeHmacSha256Hex,
  verifyHmacSha256Signature,
} from "@/lib/security/crypto";

export const ISKRA_SPARK_PASS_COOKIE_NAME = "iskra_spark_pass" as const;
/** Expiração curta de 30 minutos para manter elegibilidade ligada ao scan real do QR Code. */
export const ISKRA_SPARK_PASS_TTL_SECONDS = 30 * 60;

const VALID_SCOPES = new Set<LocationScope>([
  "neighborhood",
  "city",
  "state",
  "general",
]);

export function signSparkPassToken(
  input: {
    readonly artwork_id: string;
    readonly qr_scan_id: string | null;
    readonly visitor_hash: string;
    readonly has_gps_verified: boolean;
    readonly location_scope: LocationScope;
  },
  hmacSecret: string,
  nowMs = Date.now(),
  ttlSeconds = ISKRA_SPARK_PASS_TTL_SECONDS
): string {
  if (!hmacSecret || hmacSecret.length < 16) {
    throw new Error("ISKRA_SESSION_HMAC_SECRET ausente ou curto demais.");
  }

  const iat = Math.floor(nowMs / 1000);
  const exp = iat + Math.max(60, Math.floor(ttlSeconds));
  const payload: SparkPassPayload = {
    artwork_id: input.artwork_id,
    qr_scan_id: input.qr_scan_id,
    visitor_hash: input.visitor_hash,
    has_gps_verified: Boolean(input.has_gps_verified),
    location_scope: VALID_SCOPES.has(input.location_scope)
      ? input.location_scope
      : "general",
    iat,
    exp,
  };

  const encoded = Buffer.from(JSON.stringify(payload), "utf8").toString(
    "base64url"
  );
  const sig = computeHmacSha256Hex(encoded, hmacSecret);
  return `${encoded}.${sig}`;
}

export function verifySparkPassToken(
  rawToken: string | null | undefined,
  hmacSecret: string,
  nowMs = Date.now()
): SparkPassPayload | null {
  if (!rawToken || !hmacSecret || hmacSecret.length < 16) return null;

  const parts = rawToken.trim().split(".");
  if (parts.length !== 2) return null;

  const [encoded, sig] = parts;
  if (!encoded || !sig) return null;
  if (!verifyHmacSha256Signature(encoded, sig, hmacSecret)) {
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
    typeof obj.visitor_hash !== "string" ||
    !/^[a-f0-9]{64}$/i.test(obj.visitor_hash) ||
    typeof obj.has_gps_verified !== "boolean" ||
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

  const rawScope =
    typeof obj.location_scope === "string" &&
    VALID_SCOPES.has(obj.location_scope as LocationScope)
      ? (obj.location_scope as LocationScope)
      : "general";

  const qrScanId =
    typeof obj.qr_scan_id === "string" && obj.qr_scan_id.trim().length > 0
      ? obj.qr_scan_id.trim()
      : null;

  return {
    artwork_id: obj.artwork_id.trim(),
    qr_scan_id: qrScanId,
    visitor_hash: obj.visitor_hash.toLowerCase(),
    has_gps_verified: obj.has_gps_verified,
    location_scope: rawScope,
    iat: obj.iat,
    exp: obj.exp,
  };
}

export function buildSparkPassCookieOptions() {
  return {
    httpOnly: true,
    secure: process.env.NODE_ENV === "production",
    sameSite: "lax" as const,
    path: "/",
    maxAge: ISKRA_SPARK_PASS_TTL_SECONDS,
  };
}
