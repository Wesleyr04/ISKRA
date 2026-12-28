import { revalidatePath } from "next/cache";
import { cookies } from "next/headers";
import { NextResponse } from "next/server";
import { extractTrustedClientIp } from "@/lib/circulation/network-hash";
import {
  buildParticipantCookieOptions,
  ISKRA_PARTICIPANT_COOKIE_NAME,
} from "@/lib/moral/participant-session";
import {
  createProductionMoralService,
  MoralServiceError,
} from "@/services/moral.service";

/**
 * `GET /api/artworks/[id]/pins` (v4.6 Seção 6.3 e 6.5):
 * - Retorna Hype publicamente;
 * - Retorna lista de alfinetes ativos SOMENTE se o participante autenticado já
 *   alfinetou historicamente esta obra (`viewer_has_unlocked === true`).
 */
export async function GET(
  _request: Request,
  context: { params: Promise<{ id: string }> }
) {
  try {
    const { id } = await context.params;
    const service = createProductionMoralService();
    if (!service) {
      return NextResponse.json(
        {
          ok: true,
          artwork_id: id,
          hype: 0,
          viewer_authenticated: false,
          viewer_vulgo: null,
          viewer_is_author: false,
          viewer_has_unlocked: true,
          viewer_has_active_pin: false,
          viewer_active_pin_id: null,
          viewer_in_collection: false,
          pins: [],
        },
        { status: 200, headers: { "Cache-Control": "no-store" } }
      );
    }

    const cookieStore = await cookies();
    const token = cookieStore.get(ISKRA_PARTICIPANT_COOKIE_NAME)?.value ?? null;
    const state = await service.getArtworkPinsState({
      artworkIdentifier: id,
      sessionCookieToken: token,
    });

    return NextResponse.json(
      { ok: true, ...state },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    if (err instanceof MoralServiceError) {
      if (err.status >= 500) {
        console.error("[ISKRA:GET /api/artworks/[id]/pins]", {
          code: err.code,
          status: err.status,
        });
        return NextResponse.json(
          {
            ok: false,
            error: "PINS_LOAD_FAILED",
            message: "Não foi possível carregar os alfinetes desta obra.",
          },
          { status: err.status, headers: { "Cache-Control": "no-store" } }
        );
      }
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }

    console.error("[ISKRA:GET /api/artworks/[id]/pins] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });
    return NextResponse.json(
      {
        ok: false,
        error: "PINS_LOAD_FAILED",
        message: "Não foi possível carregar os alfinetes desta obra.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}

/**
 * `POST /api/artworks/[id]/pins` (v4.6 Seção 6.2, 6.4, 7 e 8):
 * cria alfinete ativo em obra publicada de terceiro, garantindo atomicidade,
 * 1 alfinete ativo por participante/obra, entrada única na Coleção e emissão
 * única de +1 Circulação / +1 Reconhecimento na 1.ª alfinetada.
 */
export async function POST(
  request: Request,
  context: { params: Promise<{ id: string }> }
) {
  try {
    const service = createProductionMoralService();
    if (!service) {
      return NextResponse.json(
        {
          ok: false,
          error: "SUPABASE_NOT_CONFIGURED",
          message: "Serviço indisponível neste ambiente.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const { id } = await context.params;
    const body = await request.json().catch(() => null);
    if (!body || typeof body !== "object" || Array.isArray(body)) {
      return NextResponse.json(
        { ok: false, error: "INVALID_JSON", message: "Corpo JSON inválido." },
        { status: 400, headers: { "Cache-Control": "no-store" } }
      );
    }

    const cookieStore = await cookies();
    const token = cookieStore.get(ISKRA_PARTICIPANT_COOKIE_NAME)?.value ?? null;
    const clientIp = extractTrustedClientIp(request.headers);

    const { pin, state, issuedSessionToken } = await service.createPin({
      artworkIdentifier: id,
      sessionCookieToken: token,
      rawBody: body,
      headers: request.headers,
      clientIp,
    });

    revalidatePath("/dominio");

    const response = NextResponse.json(
      { ok: true, pin, state },
      { status: 201, headers: { "Cache-Control": "no-store" } }
    );

    if (issuedSessionToken) {
      response.cookies.set(
        ISKRA_PARTICIPANT_COOKIE_NAME,
        issuedSessionToken,
        buildParticipantCookieOptions()
      );
    }

    return response;
  } catch (err) {
    if (err instanceof MoralServiceError) {
      const headers: Record<string, string> = { "Cache-Control": "no-store" };
      if (err.retryAfterSeconds) {
        headers["Retry-After"] = String(err.retryAfterSeconds);
      }
      if (err.status >= 500) {
        console.error("[ISKRA:POST /api/artworks/[id]/pins]", {
          code: err.code,
          status: err.status,
        });
        return NextResponse.json(
          {
            ok: false,
            error: "PIN_CREATE_FAILED",
            message: "Não foi possível registrar seu alfinete agora.",
          },
          { status: err.status, headers }
        );
      }
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: err.status, headers }
      );
    }

    console.error("[ISKRA:POST /api/artworks/[id]/pins] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
      error_message:
        err instanceof Error
          ? err.message.replace(/scrypt\$[^\s"'`]+/gi, "[REDACTED]")
          : "UnknownError",
    });
    return NextResponse.json(
      {
        ok: false,
        error: "PIN_CREATE_FAILED",
        message: "Não foi possível registrar seu alfinete agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
