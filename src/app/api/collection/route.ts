import { cookies } from "next/headers";
import { connection, NextResponse } from "next/server";
import { ISKRA_PARTICIPANT_COOKIE_NAME } from "@/lib/moral/participant-session";
import {
  createProductionMoralService,
  MoralServiceError,
} from "@/services/moral.service";

/**
 * `GET /api/collection` (v4.6 Seções 7 e 14.2):
 * retorna a Coleção privada do participante autenticado por vulgo + PIN,
 * contendo exclusivamente a imagem original e a ficha técnica de cada obra.
 */
export async function GET() {
  await connection();
  try {
    const service = createProductionMoralService();
    if (!service) {
      return NextResponse.json(
        {
          ok: false,
          error: "SUPABASE_NOT_CONFIGURED",
          message: "Coleção indisponível neste ambiente.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const cookieStore = await cookies();
    const token = cookieStore.get(ISKRA_PARTICIPANT_COOKIE_NAME)?.value ?? null;
    const collection = await service.getMyCollection(token);

    return NextResponse.json(
      { ok: true, ...collection },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    if (err instanceof MoralServiceError) {
      if (err.status >= 500) {
        console.error("[ISKRA:GET /api/collection]", {
          code: err.code,
          status: err.status,
        });
        return NextResponse.json(
          {
            ok: false,
            error: "COLLECTION_LOAD_FAILED",
            message: "Não foi possível carregar sua Coleção agora.",
          },
          { status: err.status, headers: { "Cache-Control": "no-store" } }
        );
      }
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }

    console.error("[ISKRA:GET /api/collection] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });
    return NextResponse.json(
      {
        ok: false,
        error: "COLLECTION_LOAD_FAILED",
        message: "Não foi possível carregar sua Coleção agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
