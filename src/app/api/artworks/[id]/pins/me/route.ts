import { revalidatePath } from "next/cache";
import { cookies } from "next/headers";
import { NextResponse } from "next/server";
import { extractTrustedClientIp } from "@/lib/circulation/network-hash";
import { ISKRA_PARTICIPANT_COOKIE_NAME } from "@/lib/moral/participant-session";
import {
  createProductionMoralService,
  MoralServiceError,
} from "@/services/moral.service";

/**
 * `DELETE /api/artworks/[id]/pins/me` (v4.6 Seção 6.4):
 * retira logicamente somente o alfinete ativo do participante autenticado.
 * Não remove a entrada da Coleção e não reverte eventos históricos de Moral.
 */
export async function DELETE(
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
    const cookieStore = await cookies();
    const token = cookieStore.get(ISKRA_PARTICIPANT_COOKIE_NAME)?.value ?? null;
    const clientIp = extractTrustedClientIp(request.headers);

    const { removed, state } = await service.removeMyPin({
      artworkIdentifier: id,
      sessionCookieToken: token,
      headers: request.headers,
      clientIp,
    });

    revalidatePath("/colecao");

    return NextResponse.json(
      { ok: true, removed, state },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    if (err instanceof MoralServiceError) {
      const headers: Record<string, string> = { "Cache-Control": "no-store" };
      if (err.retryAfterSeconds) {
        headers["Retry-After"] = String(err.retryAfterSeconds);
      }
      if (err.status >= 500) {
        console.error("[ISKRA:DELETE /api/artworks/[id]/pins/me]", {
          code: err.code,
          status: err.status,
        });
        return NextResponse.json(
          {
            ok: false,
            error: "PIN_REMOVE_FAILED",
            message: "Não foi possível retirar seu alfinete agora.",
          },
          { status: err.status, headers }
        );
      }
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: err.status, headers }
      );
    }

    console.error("[ISKRA:DELETE /api/artworks/[id]/pins/me] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });
    return NextResponse.json(
      {
        ok: false,
        error: "PIN_REMOVE_FAILED",
        message: "Não foi possível retirar seu alfinete agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
