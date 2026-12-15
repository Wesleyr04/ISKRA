import { verifyHmacSha256Signature } from "@/lib/security/crypto";

export interface PaguezyConfig {
  readonly env: "sandbox" | "production";
  readonly apiBaseUrl: string;
  readonly apiKey: string;
  readonly webhookSecret: string;
}

export interface CreatePaguezySessionInput {
  readonly orderNumber: string;
  readonly amountCents: number;
  readonly currency: "BRL";
  readonly customerName: string;
  readonly customerEmail: string;
  readonly returnUrl: string;
  readonly webhookUrl: string;
}

export interface CreatePaguezySessionResult {
  readonly externalSessionId: string;
  readonly checkoutUrl: string;
  readonly mode: "sandbox" | "production";
}

export function getPaguezyConfig(): PaguezyConfig | null {
  const apiBaseUrl = process.env.PAGUEZY_API_BASE_URL?.trim();
  const apiKey = process.env.PAGUEZY_API_KEY?.trim();
  const webhookSecret = process.env.PAGUEZY_WEBHOOK_SECRET?.trim();
  const rawEnv = process.env.PAGUEZY_ENV?.trim();

  if (!apiBaseUrl || !apiKey || !webhookSecret) {
    return null;
  }

  return {
    env: rawEnv === "production" ? "production" : "sandbox",
    apiBaseUrl: apiBaseUrl.replace(/\/+$/, ""),
    apiKey,
    webhookSecret,
  };
}

export function isPaguezyConfigured(): boolean {
  return getPaguezyConfig() !== null;
}

export function verifyPaguezyWebhookSignature(
  rawBody: string,
  signatureHeader: string | null
): boolean {
  const config = getPaguezyConfig();
  if (!config) return false;
  return verifyHmacSha256Signature(rawBody, signatureHeader, config.webhookSecret);
}

/**
 * Cria sessão de pagamento oficial no Paguezy (nunca simula aprovação).
 * Exige credenciais reais de sandbox ou produção configuradas no servidor.
 */
export async function createPaguezyCheckoutSession(
  input: CreatePaguezySessionInput
): Promise<CreatePaguezySessionResult> {
  const config = getPaguezyConfig();
  if (!config) {
    throw new Error(
      "PAGUEZY_NOT_CONFIGURED: Configure PAGUEZY_API_BASE_URL, PAGUEZY_API_KEY e PAGUEZY_WEBHOOK_SECRET no servidor (.env.local) para iniciar pagamentos em sandbox."
    );
  }

  const response = await fetch(`${config.apiBaseUrl}/v1/checkout/sessions`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      Authorization: `Bearer ${config.apiKey}`,
      "Idempotency-Key": `iskra-order-${input.orderNumber}`,
    },
    body: JSON.stringify({
      reference_id: input.orderNumber,
      amount_cents: input.amountCents,
      currency: input.currency,
      customer: {
        name: input.customerName,
        email: input.customerEmail,
      },
      return_url: input.returnUrl,
      webhook_url: input.webhookUrl,
      environment: config.env,
    }),
  });

  if (!response.ok) {
    throw new Error(
      `Falha ao comunicar com o gateway Paguezy (HTTP ${response.status}).`
    );
  }

  const payload = (await response.json()) as {
    id?: string;
    checkout_url?: string;
  };

  if (!payload.id || !payload.checkout_url) {
    throw new Error("Resposta inválida do gateway Paguezy ao criar sessão.");
  }

  return {
    externalSessionId: payload.id,
    checkoutUrl: payload.checkout_url,
    mode: config.env,
  };
}
