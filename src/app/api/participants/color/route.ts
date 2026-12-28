import { cookies } from "next/headers";
import { NextResponse } from "next/server";
import { updateParticipantColorSchema } from "@/domain/schemas/circulation.schema";
import { extractTrustedClientIp } from "@/lib/circulation/network-hash";
import {
  buildParticipantCookieOptions,
  ISKRA_PARTICIPANT_COOKIE_NAME,
} from "@/lib/moral/participant-session";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";
import {
  createProductionMoralService,
  MoralServiceError,
} from "@/services/moral.service";

/**
 * `PATCH /api/participants/color`
 * Permite que um vulgo existente atualize sua `accent_color` escolhendo uma cor
 * da paleta curada (`VULGO_COLOR_PALETTE`).
 *
 * Autorização estritamente no backend:
 * - Aceita `vulgo + PIN` (validado com scrypt + lockout contra brute force)
 *   OU sessão assinada `iskra_participant` ativa;
 * - Valida `accent_color` contra a lista fechada (impede cores escuras/inválidas).
 */
export async function PATCH(request: Request) {
  try {
    const moralService = createProductionMoralService();
    const adminClient = createSupabaseAdminClient();
    if (!moralService || !adminClient) {
      return NextResponse.json(
        {
          ok: false,
          error: "SUPABASE_NOT_CONFIGURED",
          message: "Serviço de participantes indisponível neste ambiente.",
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

    const parsed = updateParticipantColorSchema.safeParse(body);
    if (!parsed.success) {
      return NextResponse.json(
        {
          ok: false,
          error: "INVALID_COLOR",
          message:
            parsed.error.issues[0]?.message ??
            "Cor inválida. Escolha uma cor da paleta curada.",
        },
        { status: 400, headers: { "Cache-Control": "no-store" } }
      );
    }

    let participantId: string;
    let vulgo: string;
    let vulgoSlug: string;
    let issuedSessionToken: string | null = null;

    if (parsed.data.vulgo && parsed.data.pin) {
      const clientIp = extractTrustedClientIp(request.headers);
      const auth = await moralService.authenticateParticipant({
        rawBody: { vulgo: parsed.data.vulgo, pin: parsed.data.pin },
        clientIp,
      });
      participantId = auth.participant.id;
      vulgo = auth.participant.vulgo;
      vulgoSlug = auth.participant.vulgo_slug;
      issuedSessionToken = auth.sessionToken;
    } else {
      const cookieStore = await cookies();
      const token = cookieStore.get(ISKRA_PARTICIPANT_COOKIE_NAME)?.value;
      const sessionParticipant =
        await moralService.getAuthenticatedParticipant(token);
      if (!sessionParticipant) {
        return NextResponse.json(
          {
            ok: false,
            error: "PARTICIPANT_AUTH_REQUIRED",
            message: "Informe seu vulgo e PIN para alterar a cor do vulgo.",
          },
          { status: 401, headers: { "Cache-Control": "no-store" } }
        );
      }
      participantId = sessionParticipant.id;
      vulgo = sessionParticipant.vulgo;
      vulgoSlug = sessionParticipant.vulgo_slug;
    }

    const { error: updateError } = await adminClient
      .from("participants")
      .update({ accent_color: parsed.data.accent_color })
      .eq("id", participantId);

    if (updateError) {
      console.error("[ISKRA:PATCH /api/participants/color] update failed", {
        code: updateError.code,
        message: updateError.message,
      });
      return NextResponse.json(
        {
          ok: false,
          error: "COLOR_UPDATE_FAILED",
          message: "Não foi possível atualizar a cor do vulgo agora.",
        },
        { status: 500, headers: { "Cache-Control": "no-store" } }
      );
    }

    const response = NextResponse.json(
      {
        ok: true,
        participant: {
          vulgo,
          vulgo_slug: vulgoSlug,
          accent_color: parsed.data.accent_color,
        },
      },
      { status: 200, headers: { "Cache-Control": "no-store" } }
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
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: err.status, headers }
      );
    }

    console.error("[ISKRA:PATCH /api/participants/color] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });
    return NextResponse.json(
      {
        ok: false,
        error: "COLOR_UPDATE_FAILED",
        message: "Não foi possível atualizar a cor do vulgo agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
