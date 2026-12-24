import { cookies } from "next/headers";
import { NextResponse } from "next/server";
import { extractTrustedClientIp } from "@/lib/circulation/network-hash";
import {
  buildVisitorCookieOptions,
  generateVisitorCookieValue,
  ISKRA_VISITOR_COOKIE_NAME,
  isValidVisitorCookieValue,
} from "@/lib/dominio/session";
import {
  createProductionDominioService,
  DominioServiceError,
} from "@/services/dominio.service";

/**
 * Regra absoluta da Seção 5.2: requisições `HEAD` NUNCA executam contabilização.
 */
export async function HEAD() {
  return new NextResponse(null, {
    status: 204,
    headers: { "Cache-Control": "no-store" },
  });
}

export async function POST(
  request: Request,
  context: { params: Promise<{ code: string }> }
) {
  try {
    const service = createProductionDominioService();
    if (!service) {
      return NextResponse.json(
        {
          error: "SUPABASE_NOT_CONFIGURED",
          message:
            "Configuração do Supabase indisponível para contabilização de QR Code.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const { code } = await context.params;
    const body = await request.json().catch(() => null);
    if (!body || typeof body !== "object") {
      return NextResponse.json(
        { error: "INVALID_JSON", message: "Corpo JSON inválido." },
        { status: 400, headers: { "Cache-Control": "no-store" } }
      );
    }

    const cookieStore = await cookies();
    const existingCookie = cookieStore.get(ISKRA_VISITOR_COOKIE_NAME)?.value;
    const hasValidCookie = isValidVisitorCookieValue(existingCookie);
    const visitorCookieValue = hasValidCookie
      ? existingCookie
      : generateVisitorCookieValue();

    const clientIp = extractTrustedClientIp(request.headers);

    const result = await service.processQrInteraction({
      qrCode: code,
      method: request.method,
      headers: request.headers,
      clientIp,
      visitorCookieValue,
      rawBody: body,
    });

    const response = NextResponse.json(result, {
      status: result.operation_status === "not_found" ? 404 : 200,
      headers: { "Cache-Control": "no-store" },
    });

    if (!hasValidCookie) {
      response.cookies.set(
        ISKRA_VISITOR_COOKIE_NAME,
        visitorCookieValue,
        buildVisitorCookieOptions()
      );
    }

    return response;
  } catch (err) {
    if (err instanceof DominioServiceError) {
      const headers: Record<string, string> = { "Cache-Control": "no-store" };
      if (err.retryAfterSeconds) {
        headers["Retry-After"] = String(err.retryAfterSeconds);
      }
      if (err.status >= 500) {
        console.error("[ISKRA:POST /api/qr/[code]/interaction]", {
          code: err.code,
          status: err.status,
        });
        return NextResponse.json(
          {
            error: "QR_INTERACTION_FAILED",
            message: "Não foi possível registrar a interação do QR Code.",
          },
          { status: err.status, headers }
        );
      }
      return NextResponse.json(
        { error: err.code, message: err.message },
        { status: err.status, headers }
      );
    }

    console.error("[ISKRA:POST /api/qr/[code]/interaction] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });

    return NextResponse.json(
      {
        error: "QR_INTERACTION_FAILED",
        message: "Não foi possível registrar a interação do QR Code.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
