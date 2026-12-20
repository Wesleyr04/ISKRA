import "server-only";
import { computeHmacSha256Hex } from "@/lib/security/crypto";

/**
 * Normaliza endereço IP (remove prefixo IPv4-mapped IPv6 e espaços) para hash pseudônimo diário.
 * Jamais persistir o IP normalizado em tabelas de aplicação (Seção 8.1).
 */
export function normalizeIpAddress(rawIp: string | null | undefined): string {
  if (!rawIp) return "0.0.0.0";
  const first = rawIp.split(",")[0]?.trim().toLowerCase() ?? "";
  if (!first) return "0.0.0.0";
  const withoutMappedPrefix = first.replace(/^::ffff:/, "");
  return withoutMappedPrefix.slice(0, 64);
}

/**
 * Extrai IP priorizando cabeçalhos da infraestrutura confiável Vercel.
 */
export function extractTrustedClientIp(headers: Headers): string {
  const vercelForwarded = headers.get("x-vercel-forwarded-for");
  if (vercelForwarded) {
    return normalizeIpAddress(vercelForwarded);
  }
  const realIp = headers.get("x-real-ip");
  if (realIp) {
    return normalizeIpAddress(realIp);
  }
  const forwardedFor = headers.get("x-forwarded-for");
  if (forwardedFor) {
    return normalizeIpAddress(forwardedFor);
  }
  return "0.0.0.0";
}

/**
 * Retorna a data civil `YYYY-MM-DD` em `America/Sao_Paulo` para rotação diária do hash de rede.
 */
export function getSaoPauloDateKey(now: Date = new Date()): string {
  const formatter = new Intl.DateTimeFormat("en-CA", {
    timeZone: "America/Sao_Paulo",
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
  });
  return formatter.format(now);
}

/**
 * Calcula `network_hash = HMAC-SHA256(secret, data_sp + "|" + ip_normalizado)` (Seção 8.1).
 * Usado exclusivamente como sinal temporário de proteção contra abuso / CGNAT-aware.
 */
export function computeDailyNetworkHash(
  rawIp: string,
  secret: string,
  now: Date = new Date()
): string {
  const dateSp = getSaoPauloDateKey(now);
  const ipNorm = normalizeIpAddress(rawIp);
  return computeHmacSha256Hex(`${dateSp}|${ipNorm}`, secret);
}
