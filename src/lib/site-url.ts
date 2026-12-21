/**
 * Resolução canônica e segura da URL pública da ISKRA (especialmente para QR Codes `/q/[code]`).
 *
 * Ordem de prioridade:
 * 1. `NEXT_PUBLIC_SITE_URL` (em produção/Vercel, exige HTTPS e rejeita `localhost`);
 * 2. `VERCEL_PROJECT_PRODUCTION_URL` (normalizado com `https://`; NUNCA usa `VERCEL_URL` puro de preview);
 * 3. Cabeçalhos da requisição (`x-forwarded-proto` + `x-forwarded-host` / `host`), `requestUrl`
 *    ou `window.location.origin` no client (somente se não for `localhost` em produção);
 * 4. `http://localhost:3000` exclusivamente em desenvolvimento/testes locais.
 */

const LOCAL_DEV_FALLBACK_URL = "http://localhost:3000";

export class SiteUrlConfigurationError extends Error {
  readonly code = "SITE_URL_NOT_CONFIGURED";

  constructor(
    message = "URL pública de produção não configurada. Defina NEXT_PUBLIC_SITE_URL com um domínio HTTPS válido (ex.: https://iskra-kappa.vercel.app)."
  ) {
    super(message);
    this.name = "SiteUrlConfigurationError";
  }
}

export type HeaderLike =
  | Headers
  | Record<string, string | null | undefined>;

export interface ResolvePublicSiteUrlOptions {
  readonly headers?: HeaderLike | null;
  readonly requestUrl?: string | null;
  readonly clientOrigin?: string | null;
  readonly env?: NodeJS.ProcessEnv;
}

export function isProductionRuntime(
  env: NodeJS.ProcessEnv = process.env
): boolean {
  return (
    env.NODE_ENV === "production" ||
    env.VERCEL === "1" ||
    env.VERCEL_ENV === "production" ||
    env.VERCEL_ENV === "preview"
  );
}

export function isLocalHostname(hostname: string): boolean {
  const normalized = hostname.trim().toLowerCase().replace(/^\[|\]$/g, "");
  return (
    normalized === "localhost" ||
    normalized === "127.0.0.1" ||
    normalized === "0.0.0.0" ||
    normalized === "::1" ||
    normalized.endsWith(".localhost") ||
    normalized.endsWith(".local")
  );
}

function readHeader(
  headers: HeaderLike | null | undefined,
  name: string
): string | undefined {
  if (!headers) return undefined;
  if (typeof (headers as Headers).get === "function") {
    const val = (headers as Headers).get(name);
    return val ? val.trim() : undefined;
  }
  const target = name.toLowerCase();
  for (const [k, v] of Object.entries(headers)) {
    if (k.toLowerCase() === target && typeof v === "string" && v.trim()) {
      return v.trim();
    }
  }
  return undefined;
}

function firstForwardedValue(raw: string | undefined): string | undefined {
  if (!raw) return undefined;
  const first = raw.split(",")[0]?.trim();
  return first && first.length > 0 ? first : undefined;
}

function parseValidatedOrigin(
  raw: string | null | undefined,
  options: {
    readonly requireHttps: boolean;
    readonly allowLocalhost: boolean;
    readonly defaultScheme?: "https" | "http";
  }
): string | null {
  const trimmed = raw?.trim();
  if (!trimmed) return null;

  const hasScheme = /^https?:\/\//i.test(trimmed);
  if (!hasScheme && !options.defaultScheme) {
    return null;
  }

  const candidate = hasScheme
    ? trimmed
    : `${options.defaultScheme}://${trimmed.replace(/^\/+/, "")}`;

  let parsed: URL;
  try {
    parsed = new URL(candidate);
  } catch {
    return null;
  }

  if (parsed.protocol !== "http:" && parsed.protocol !== "https:") {
    return null;
  }

  if (!parsed.hostname) {
    return null;
  }

  if (!options.allowLocalhost && isLocalHostname(parsed.hostname)) {
    return null;
  }

  if (options.requireHttps && parsed.protocol !== "https:") {
    return null;
  }

  return parsed.origin;
}

function resolveFromRequestHeaders(
  headers: HeaderLike | null | undefined,
  prod: boolean
): string | null {
  if (!headers) return null;
  const host =
    firstForwardedValue(readHeader(headers, "x-forwarded-host")) ??
    firstForwardedValue(readHeader(headers, "host"));
  if (!host) return null;

  const forwardedProto = firstForwardedValue(
    readHeader(headers, "x-forwarded-proto")
  )?.toLowerCase();

  // Em produção, exigimos HTTPS (não aceitamos downgrade HTTP explícito ou localhost)
  const scheme: "https" | "http" = prod
    ? forwardedProto === "http"
      ? "http"
      : "https"
    : forwardedProto === "https"
      ? "https"
      : "http";

  return parseValidatedOrigin(`${scheme}://${host}`, {
    requireHttps: prod,
    allowLocalhost: !prod,
  });
}

/**
 * Tenta resolver a URL pública base seguindo estritamente a ordem de prioridade segura.
 * Retorna `undefined` em produção se nenhuma fonte pública válida estiver disponível.
 */
export function tryResolvePublicSiteUrl(
  options: ResolvePublicSiteUrlOptions = {}
): string | undefined {
  const env = options.env ?? process.env;
  const prod = isProductionRuntime(env);

  // 1. NEXT_PUBLIC_SITE_URL (exige HTTPS e domínio não-local em produção)
  const fromPublicEnv = parseValidatedOrigin(env.NEXT_PUBLIC_SITE_URL, {
    requireHttps: prod,
    allowLocalhost: !prod,
  });
  if (fromPublicEnv) return fromPublicEnv;

  // 2. VERCEL_PROJECT_PRODUCTION_URL (com https://; evita VERCEL_URL puro de preview)
  const fromVercelProd = parseValidatedOrigin(
    env.VERCEL_PROJECT_PRODUCTION_URL,
    {
      requireHttps: true,
      allowLocalhost: false,
      defaultScheme: "https",
    }
  );
  if (fromVercelProd) return fromVercelProd;

  // 3a. Cabeçalhos da requisição (x-forwarded-proto + x-forwarded-host / host)
  const fromHeaders = resolveFromRequestHeaders(options.headers, prod);
  if (fromHeaders) return fromHeaders;

  // 3b. Origem explícita da URL da requisição
  const fromRequestUrl = parseValidatedOrigin(options.requestUrl, {
    requireHttps: prod,
    allowLocalhost: !prod,
  });
  if (fromRequestUrl) return fromRequestUrl;

  // 3c. Origem no client (`window.location.origin`), apenas quando não for localhost em produção
  const browserOrigin =
    options.clientOrigin ??
    (!options.env && typeof window !== "undefined"
      ? window.location.origin
      : null);
  const fromClient = parseValidatedOrigin(browserOrigin, {
    requireHttps: prod,
    allowLocalhost: !prod,
  });
  if (fromClient) return fromClient;

  // 4. Fallback `http://localhost:3000` exclusivamente em desenvolvimento/testes locais
  if (!prod) {
    return LOCAL_DEV_FALLBACK_URL;
  }

  return undefined;
}

/**
 * Resolve a URL pública base garantindo que em produção/Vercel NUNCA saia `localhost`.
 * Lança `SiteUrlConfigurationError` se nenhuma fonte pública válida existir em produção.
 */
export function resolvePublicSiteUrl(
  options: ResolvePublicSiteUrlOptions = {}
): string {
  const resolved = tryResolvePublicSiteUrl(options);
  if (!resolved) {
    throw new SiteUrlConfigurationError();
  }
  return resolved;
}
