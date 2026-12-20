import { NextResponse } from "next/server";
import { extractTrustedClientIp } from "@/lib/circulation/network-hash";
import {
  CirculationServiceError,
  createProductionCirculationService,
} from "@/services/circulation.service";

export async function POST(request: Request) {
  try {
    const service = createProductionCirculationService();
    if (!service) {
      return NextResponse.json(
        {
          error: "SUPABASE_NOT_CONFIGURED",
          message:
            "O projeto Supabase exclusivo da ISKRA ainda não foi configurado em .env.local. Envio de mídia desabilitado com segurança.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const body = await request.json().catch(() => null);
    if (!body || typeof body !== "object") {
      return NextResponse.json(
        { error: "INVALID_JSON", message: "Corpo JSON inválido." },
        { status: 400, headers: { "Cache-Control": "no-store" } }
      );
    }

    const clientIp = extractTrustedClientIp(request.headers);
    const authorization = await service.authorizeUpload(body, clientIp);

    return NextResponse.json(authorization, {
      status: 201,
      headers: { "Cache-Control": "no-store" },
    });
  } catch (err) {
    if (err instanceof CirculationServiceError) {
      const headers: Record<string, string> = { "Cache-Control": "no-store" };
      if (err.retryAfterSeconds) {
        headers["Retry-After"] = String(err.retryAfterSeconds);
      }
      return NextResponse.json(
        {
          error: err.code,
          message: err.message,
          retry_after_seconds: err.retryAfterSeconds,
        },
        { status: err.status, headers }
      );
    }

    return NextResponse.json(
      {
        error: "UPLOAD_AUTHORIZE_FAILED",
        message: "Não foi possível autorizar o envio dos arquivos.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
