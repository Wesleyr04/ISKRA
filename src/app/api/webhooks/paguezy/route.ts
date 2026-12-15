import { NextResponse } from "next/server";
import { paguezyWebhookEventSchema } from "@/domain/schemas/commerce.schema";
import {
  isPaguezyConfigured,
  verifyPaguezyWebhookSignature,
} from "@/services/payment/paguezy.provider";
import { processPaguezyWebhookEvent } from "@/services/checkout.service";

/**
 * Endpoint oficial para recebimento de webhooks do gateway Paguezy.
 * Exige assinatura HMAC-SHA256 válida e garante idempotência via `webhook_events`.
 */
export async function POST(request: Request) {
  if (!isPaguezyConfigured()) {
    return NextResponse.json(
      { error: "Gateway Paguezy não configurado no servidor." },
      { status: 503 }
    );
  }

  const rawBody = await request.text();
  const signature = request.headers.get("x-paguezy-signature");

  if (!verifyPaguezyWebhookSignature(rawBody, signature)) {
    return NextResponse.json(
      { error: "Assinatura de webhook inválida." },
      { status: 401 }
    );
  }

  let jsonPayload: unknown;
  try {
    jsonPayload = JSON.parse(rawBody);
  } catch {
    return NextResponse.json(
      { error: "Payload JSON malformado." },
      { status: 400 }
    );
  }

  const parsed = paguezyWebhookEventSchema.safeParse(jsonPayload);
  if (!parsed.success) {
    return NextResponse.json(
      { error: "Estrutura de evento Paguezy inválida." },
      { status: 422 }
    );
  }

  try {
    const result = await processPaguezyWebhookEvent(parsed.data, rawBody);
    return NextResponse.json(result, { status: 200 });
  } catch (error) {
    return NextResponse.json(
      {
        error:
          error instanceof Error
            ? error.message
            : "Erro interno ao processar webhook.",
      },
      { status: 500 }
    );
  }
}
