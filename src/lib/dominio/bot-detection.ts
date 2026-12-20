const KNOWN_BOT_PATTERNS: readonly RegExp[] = [
  /whatsapp/i,
  /telegrambot/i,
  /facebookexternalhit/i,
  /facebot/i,
  /instagram/i,
  /twitterbot/i,
  /slackbot/i,
  /discordbot/i,
  /linkedinbot/i,
  /googlebot/i,
  /bingbot/i,
  /duckduckbot/i,
  /applebot/i,
  /yandexbot/i,
  /baiduspider/i,
  /headlesschrome/i,
  /lighthouse/i,
];

export interface AutomationCheckResult {
  readonly blocked: boolean;
  readonly reason: "head_request" | "prefetch_or_preview" | "known_bot" | null;
}

/**
 * Identifica requisições `HEAD`, prefetch, previews e bots conhecidos (Seção 5.2).
 * Não depende exclusivamente de `User-Agent` — a deduplicação 24h e o teto mensal
 * continuam sendo aplicados atomicamente pela RPC no banco.
 */
export function detectAutomationOrPrefetch(params: {
  method: string;
  headers: Headers;
}): AutomationCheckResult {
  if (params.method.toUpperCase() === "HEAD") {
    return { blocked: true, reason: "head_request" };
  }

  const purpose = (params.headers.get("purpose") ?? "").toLowerCase();
  const secPurpose = (params.headers.get("sec-purpose") ?? "").toLowerCase();
  const xPurpose = (params.headers.get("x-purpose") ?? "").toLowerCase();
  const nextPrefetch = params.headers.get("next-router-prefetch");
  const middlewarePrefetch = params.headers.get("x-middleware-prefetch");

  if (
    purpose.includes("prefetch") ||
    purpose.includes("preview") ||
    secPurpose.includes("prefetch") ||
    secPurpose.includes("preview") ||
    xPurpose.includes("preview") ||
    nextPrefetch === "1" ||
    middlewarePrefetch === "1"
  ) {
    return { blocked: true, reason: "prefetch_or_preview" };
  }

  const userAgent = params.headers.get("user-agent") ?? "";
  if (userAgent.length > 0) {
    for (const pattern of KNOWN_BOT_PATTERNS) {
      if (pattern.test(userAgent)) {
        return { blocked: true, reason: "known_bot" };
      }
    }
  }

  return { blocked: false, reason: null };
}
