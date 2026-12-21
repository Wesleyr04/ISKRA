import crypto from "node:crypto";
import {
  isLocalHostname,
  isProductionRuntime,
  resolvePublicSiteUrl,
} from "@/lib/site-url";

const BASE62_ALPHABET =
  "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";

const ACCENT_PALETTE = [
  "#D0BD65",
  "#E07A5F",
  "#38BDF8",
  "#4ADE80",
  "#C084FC",
  "#FB7185",
  "#FBBF24",
  "#2DD4BF",
  "#818CF8",
  "#F97316",
] as const;

export interface NormalizedVulgo {
  readonly displayVulgo: string;
  readonly vulgoSlug: string;
}

/**
 * Normalização canônica de vulgos no servidor (Seção 2.1):
 * - Converte para minúsculas;
 * - Remove acentos e diacríticos (NFD);
 * - Colapsa espaços consecutivos;
 * - Remove pontuação supérflua;
 * - Produz representação canônica estável (`Sombra`, `sombra`, `SÓMBRA` -> `sombra`).
 */
export function normalizeVulgo(raw: string): NormalizedVulgo {
  const displayVulgo = raw.trim().replace(/\s+/g, " ");
  const vulgoSlug = displayVulgo
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9\s-]/g, "")
    .replace(/[\s_-]+/g, "-")
    .replace(/^-+|-+$/g, "");

  return { displayVulgo, vulgoSlug };
}

/**
 * Normaliza qualquer nome geográfico (cidade, bairro) em slug canônico estável.
 */
export function normalizeCanonicalSlug(raw: string): string {
  return raw
    .trim()
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9\s-]/g, "")
    .replace(/[\s_-]+/g, "-")
    .replace(/^-+|-+$/g, "");
}

/**
 * Deriva deterministicamente uma cor hexadecimal legível em tema dark a partir de `vulgo_slug`
 * caso o participante não tenha informado `accent_color`.
 */
export function deriveParticipantAccentColor(vulgoSlug: string): string {
  let hash = 2166136261;
  for (let i = 0; i < vulgoSlug.length; i++) {
    hash ^= vulgoSlug.charCodeAt(i);
    hash = Math.imul(hash, 16777619);
  }
  const idx = (hash >>> 0) % ACCENT_PALETTE.length;
  return ACCENT_PALETTE[idx];
}

/**
 * Gera código QR opaco, aleatório, não sequencial e criptograficamente seguro
 * com exatamente 12 caracteres Base62 usando rejection sampling (zero viés de módulo).
 */
export function generateOpaqueQrCode(length = 12): string {
  const chars: string[] = [];
  // 248 é o maior múltiplo de 62 menor que 256 (62 * 4 = 248)
  const maxValidByte = 248;

  while (chars.length < length) {
    const bytes = crypto.randomBytes(length * 2);
    for (let i = 0; i < bytes.length && chars.length < length; i++) {
      const b = bytes[i];
      if (b < maxValidByte) {
        chars.push(BASE62_ALPHABET[b % 62]);
      }
    }
  }

  return chars.join("");
}

/**
 * Constrói slug público legível para `/obra/[slug]` combinando título normalizado
 * e sufixo estável derivado do QR Code (evita colisões sem expor sequência numérica).
 */
export function buildArtworkSlug(title: string, qrCode: string): string {
  const base = normalizeCanonicalSlug(title).slice(0, 64) || "obra";
  const suffix = qrCode.slice(0, 6).toLowerCase();
  return `${base}-${suffix}`;
}

/**
 * Monta a URL definitiva do QR Code (`/q/[code]`) a partir da URL pública resolvida do projeto.
 * Em produção/Vercel, jamais permite emitir `localhost` no destino do QR Code.
 */
export function buildQrPublicUrl(qrCode: string, siteUrl?: string): string {
  const trimmed = siteUrl?.trim().replace(/\/+$/, "");
  let effectiveBase = trimmed;

  if (!effectiveBase) {
    effectiveBase = resolvePublicSiteUrl();
  } else if (isProductionRuntime()) {
    try {
      const parsed = new URL(effectiveBase);
      if (isLocalHostname(parsed.hostname) || parsed.protocol !== "https:") {
        effectiveBase = resolvePublicSiteUrl();
      }
    } catch {
      effectiveBase = resolvePublicSiteUrl();
    }
  }

  return `${effectiveBase}/q/${encodeURIComponent(qrCode)}`;
}
