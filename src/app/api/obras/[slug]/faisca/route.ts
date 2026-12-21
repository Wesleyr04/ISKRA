import { cookies } from "next/headers";
import { NextResponse } from "next/server";
import { extractTrustedClientIp } from "@/lib/circulation/network-hash";
import { ISKRA_SPARK_PASS_COOKIE_NAME } from "@/lib/sparks/token";
import {
  createProductionSparksService,
  SparksServiceError,
} from "@/services/sparks.service";

export async function GET(
  _request: Request,
  context: { params: Promise<{ slug: string }> }
) {
  try {
    const service = createProductionSparksService();
    if (!service) {
      return NextResponse.json(
        {
          error: "SUPABASE_NOT_CONFIGURED",
          message: "Configuração do Supabase indisponível.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const { slug } = await context.params;
    const cookieStore = await cookies();
    const sparkPassToken = cookieStore.get(ISKRA_SPARK_PASS_COOKIE_NAME)?.value;

    const state = await service.getPublicSparkState({
      slug,
      sparkPassToken,
    });

    return NextResponse.json(state, {
      status: 200,
      headers: { "Cache-Control": "no-store" },
    });
  } catch (err) {
    if (err instanceof SparksServiceError) {
      return NextResponse.json(
        { error: err.code, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }

    return NextResponse.json(
      {
        error: "SPARK_FETCH_FAILED",
        message: "Não foi possível consultar as faíscas da obra.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}

export async function POST(
  request: Request,
  context: { params: Promise<{ slug: string }> }
) {
  try {
    const service = createProductionSparksService();
    if (!service) {
      return NextResponse.json(
        {
          error: "SUPABASE_NOT_CONFIGURED",
          message: "Configuração do Supabase indisponível.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const { slug } = await context.params;
    const body = await request.json().catch(() => null);
    if (!body || typeof body !== "object") {
      return NextResponse.json(
        { error: "INVALID_JSON", message: "Corpo JSON inválido." },
        { status: 400, headers: { "Cache-Control": "no-store" } }
      );
    }

    const cookieStore = await cookies();
    const sparkPassToken = cookieStore.get(ISKRA_SPARK_PASS_COOKIE_NAME)?.value;
    const clientIp = extractTrustedClientIp(request.headers);

    const updated = await service.setArtworkSparkLevel({
      slug,
      rawBody: body,
      sparkPassToken,
      clientIp,
    });

    return NextResponse.json(updated, {
      status: 200,
      headers: { "Cache-Control": "no-store" },
    });
  } catch (err) {
    if (err instanceof SparksServiceError) {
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
        error: "SPARK_UPDATE_FAILED",
        message: "Não foi possível registrar sua faísca agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
