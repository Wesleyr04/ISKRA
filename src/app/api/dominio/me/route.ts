import { cookies } from "next/headers";
import { connection, NextResponse } from "next/server";
import { dominioMeQuerySchema } from "@/domain/schemas/dominio.schema";
import { getSaoPauloSeasonMonth } from "@/lib/dominio/season";
import {
  ISKRA_VISITOR_COOKIE_NAME,
  isValidVisitorCookieValue,
} from "@/lib/dominio/session";
import {
  createProductionDominioService,
  DominioServiceError,
} from "@/services/dominio.service";

/**
 * Endpoint da Névoa de Guerra (`GET /api/dominio/me?month=YYYY-MM`).
 * Lê `iskra_vid` exclusivamente no servidor, resolve `session_hash` internamente
 * e retorna APENAS identificadores públicos de territórios desbloqueados.
 */
export async function GET(request: Request) {
  await connection();
  const { searchParams } = new URL(request.url);
  const parsed = dominioMeQuerySchema.safeParse({
    month: searchParams.get("month") || undefined,
  });

  if (!parsed.success) {
    return NextResponse.json(
      { error: "INVALID_MONTH", message: "Formato de mês inválido (YYYY-MM)." },
      { status: 400, headers: { "Cache-Control": "no-store" } }
    );
  }

  const month = parsed.data.month ?? getSaoPauloSeasonMonth();

  try {
    const service = createProductionDominioService();
    if (!service) {
      return NextResponse.json(
        {
          month,
          unlocked_state_codes: [],
          unlocked_neighborhood_ids: [],
          states_unlocked_count: 0,
          total_states: 27,
          neighborhoods_unlocked_count: 0,
          source: "preview",
        },
        { status: 200, headers: { "Cache-Control": "no-store" } }
      );
    }

    const cookieStore = await cookies();
    const rawCookie = cookieStore.get(ISKRA_VISITOR_COOKIE_NAME)?.value;
    const validCookie = isValidVisitorCookieValue(rawCookie) ? rawCookie : null;

    const passport = await service.getVisitorPassport({
      visitorCookieValue: validCookie,
      month,
    });

    return NextResponse.json(passport, {
      status: 200,
      headers: { "Cache-Control": "no-store" },
    });
  } catch (err) {
    if (err instanceof DominioServiceError) {
      if (err.status >= 500) {
        console.error("[ISKRA:GET /api/dominio/me]", {
          code: err.code,
          status: err.status,
        });
        return NextResponse.json(
          {
            error: "PASSPORT_LOAD_FAILED",
            message: "Não foi possível carregar seu progresso territorial.",
          },
          { status: err.status, headers: { "Cache-Control": "no-store" } }
        );
      }
      return NextResponse.json(
        { error: err.code, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }

    console.error("[ISKRA:GET /api/dominio/me] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });

    return NextResponse.json(
      {
        error: "PASSPORT_LOAD_FAILED",
        message: "Não foi possível carregar seu progresso territorial.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
