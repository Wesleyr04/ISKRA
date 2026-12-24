import { NextResponse } from "next/server";
import {
  createProductionMoralService,
  MoralServiceError,
} from "@/services/moral.service";

/**
 * `GET /api/participants/[vulgo_slug]/moral` (v4.6 Seção 8.8):
 * retorna EXCLUSIVAMENTE o valor consolidado da Moral para exibição pública,
 * sem detalhamento de pilares, marcos triangulares, fórmula ou dados privados.
 */
export async function GET(
  _request: Request,
  context: { params: Promise<{ vulgo_slug: string }> }
) {
  try {
    const { vulgo_slug } = await context.params;
    const service = createProductionMoralService();
    if (!service) {
      return NextResponse.json(
        { ok: false, error: "PARTICIPANT_NOT_FOUND", message: "Vulgo não encontrado." },
        { status: 404, headers: { "Cache-Control": "no-store" } }
      );
    }

    const result = await service.getPublicParticipantMoral(vulgo_slug);
    if (!result) {
      return NextResponse.json(
        { ok: false, error: "PARTICIPANT_NOT_FOUND", message: "Vulgo não encontrado." },
        { status: 404, headers: { "Cache-Control": "no-store" } }
      );
    }

    // Contrato público estrito: apenas vulgo, vulgo_slug e valor consolidado `moral`
    return NextResponse.json(
      {
        ok: true,
        vulgo: result.vulgo,
        vulgo_slug: result.vulgo_slug,
        moral: result.moral,
      },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    if (err instanceof MoralServiceError && err.status < 500) {
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }

    console.error("[ISKRA:GET /api/participants/[vulgo_slug]/moral]", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });
    return NextResponse.json(
      {
        ok: false,
        error: "MORAL_LOAD_FAILED",
        message: "Não foi possível consultar a Moral deste participante agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
