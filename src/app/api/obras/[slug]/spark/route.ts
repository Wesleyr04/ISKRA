import { revalidatePath } from "next/cache";
import { cookies } from "next/headers";
import { NextResponse } from "next/server";
import { extractTrustedClientIp } from "@/lib/circulation/network-hash";
import {
  buildIgnitionVisitorCookieOptions,
  ISKRA_VISITOR_COOKIE_NAME,
} from "@/lib/sparks/visitor";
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
          ok: false,
          error: "SUPABASE_NOT_CONFIGURED",
          message: "Configuração do Supabase indisponível.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const { slug } = await context.params;
    const cookieStore = await cookies();
    const visitorCookieValue = cookieStore.get(ISKRA_VISITOR_COOKIE_NAME)?.value;

    const state = await service.getArtworkIgnitionState({
      identifier: slug,
      visitorCookieValue,
    });

    return NextResponse.json(state, {
      status: 200,
      headers: { "Cache-Control": "no-store" },
    });
  } catch (err) {
    if (err instanceof SparksServiceError) {
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }

    return NextResponse.json(
      {
        ok: false,
        error: "SPARK_FETCH_FAILED",
        message: "Não foi possível consultar a ignição da obra.",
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
          ok: false,
          error: "SUPABASE_NOT_CONFIGURED",
          message: "Configuração do Supabase indisponível.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const { slug } = await context.params;
    const body = await request.json().catch(() => null);
    if (!body || typeof body !== "object" || Array.isArray(body)) {
      return NextResponse.json(
        {
          ok: false,
          error: "INVALID_JSON",
          message: "Corpo JSON inválido.",
        },
        { status: 400, headers: { "Cache-Control": "no-store" } }
      );
    }

    const cookieStore = await cookies();
    const visitorCookieValue = cookieStore.get(ISKRA_VISITOR_COOKIE_NAME)?.value;
    const clientIp = extractTrustedClientIp(request.headers);

    const { state, newVisitorCookieValue } = await service.applyArtworkIgnition({
      identifier: slug,
      rawBody: body,
      visitorCookieValue,
      clientIp,
    });

    // Revalida rotas públicas afetadas após persistência confirmada no Supabase
    revalidatePath("/");
    revalidatePath("/obras");
    revalidatePath("/dominio");
    revalidatePath(`/obra/${state.slug}`);
    if (state.vulgoSlug) {
      revalidatePath(`/vulgo/${state.vulgoSlug}`);
    }

    const response = NextResponse.json(state, {
      status: 200,
      headers: { "Cache-Control": "no-store" },
    });

    if (newVisitorCookieValue) {
      response.cookies.set(
        ISKRA_VISITOR_COOKIE_NAME,
        newVisitorCookieValue,
        buildIgnitionVisitorCookieOptions()
      );
    }

    return response;
  } catch (err) {
    if (err instanceof SparksServiceError) {
      const headers: Record<string, string> = { "Cache-Control": "no-store" };
      if (err.retryAfterSeconds) {
        headers["Retry-After"] = String(err.retryAfterSeconds);
      }
      return NextResponse.json(
        {
          ok: false,
          error: err.code,
          message: err.message,
          retry_after_seconds: err.retryAfterSeconds,
        },
        { status: err.status, headers }
      );
    }

    return NextResponse.json(
      {
        ok: false,
        error: "SPARK_UPDATE_FAILED",
        message: "Não foi possível salvar sua ignição agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
