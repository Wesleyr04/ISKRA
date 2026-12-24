import { cookies } from "next/headers";
import { connection, NextResponse } from "next/server";
import { extractTrustedClientIp } from "@/lib/circulation/network-hash";
import {
  buildClearParticipantCookieOptions,
  buildParticipantCookieOptions,
  ISKRA_PARTICIPANT_COOKIE_NAME,
} from "@/lib/moral/participant-session";
import {
  createProductionMoralService,
  MoralServiceError,
} from "@/services/moral.service";

export async function GET() {
  await connection();
  try {
    const service = createProductionMoralService();
    if (!service) {
      return NextResponse.json(
        { ok: true, authenticated: false, participant: null },
        { status: 200, headers: { "Cache-Control": "no-store" } }
      );
    }

    const cookieStore = await cookies();
    const token = cookieStore.get(ISKRA_PARTICIPANT_COOKIE_NAME)?.value;
    const participant = await service.getAuthenticatedParticipant(token);

    if (!participant) {
      return NextResponse.json(
        { ok: true, authenticated: false, participant: null },
        { status: 200, headers: { "Cache-Control": "no-store" } }
      );
    }

    return NextResponse.json(
      {
        ok: true,
        authenticated: true,
        participant: {
          vulgo: participant.vulgo,
          vulgo_slug: participant.vulgo_slug,
          accent_color: participant.accent_color,
        },
      },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    console.error("[ISKRA:GET /api/participants/session]", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });
    return NextResponse.json(
      { ok: false, error: "SESSION_CHECK_FAILED", message: "Erro ao verificar sessão." },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}

export async function POST(request: Request) {
  try {
    const service = createProductionMoralService();
    if (!service) {
      return NextResponse.json(
        {
          ok: false,
          error: "SUPABASE_NOT_CONFIGURED",
          message: "Autenticação indisponível neste ambiente.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const body = await request.json().catch(() => null);
    if (!body || typeof body !== "object" || Array.isArray(body)) {
      return NextResponse.json(
        { ok: false, error: "INVALID_JSON", message: "Corpo JSON inválido." },
        { status: 400, headers: { "Cache-Control": "no-store" } }
      );
    }

    const clientIp = extractTrustedClientIp(request.headers);
    const { participant, sessionToken } = await service.authenticateParticipant({
      rawBody: body,
      clientIp,
    });

    const response = NextResponse.json(
      {
        ok: true,
        participant: {
          vulgo: participant.vulgo,
          vulgo_slug: participant.vulgo_slug,
          accent_color: participant.accent_color,
        },
      },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );

    response.cookies.set(
      ISKRA_PARTICIPANT_COOKIE_NAME,
      sessionToken,
      buildParticipantCookieOptions()
    );

    return response;
  } catch (err) {
    if (err instanceof MoralServiceError) {
      const headers: Record<string, string> = { "Cache-Control": "no-store" };
      if (err.retryAfterSeconds) {
        headers["Retry-After"] = String(err.retryAfterSeconds);
      }
      if (err.status >= 500) {
        console.error("[ISKRA:POST /api/participants/session]", {
          code: err.code,
          status: err.status,
        });
        return NextResponse.json(
          {
            ok: false,
            error: "PARTICIPANT_AUTH_FAILED",
            message: "Não foi possível autenticar seu vulgo agora.",
          },
          { status: err.status, headers }
        );
      }
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: err.status, headers }
      );
    }

    console.error("[ISKRA:POST /api/participants/session] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });
    return NextResponse.json(
      {
        ok: false,
        error: "PARTICIPANT_AUTH_FAILED",
        message: "Não foi possível autenticar seu vulgo agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}

export async function DELETE() {
  const response = NextResponse.json(
    { ok: true },
    { status: 200, headers: { "Cache-Control": "no-store" } }
  );
  response.cookies.set(
    ISKRA_PARTICIPANT_COOKIE_NAME,
    "",
    buildClearParticipantCookieOptions()
  );
  return response;
}
