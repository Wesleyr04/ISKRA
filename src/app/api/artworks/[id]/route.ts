import { revalidatePath } from "next/cache";
import { NextResponse } from "next/server";
import { extractTrustedClientIp } from "@/lib/circulation/network-hash";
import {
  CirculationServiceError,
  createProductionCirculationService,
} from "@/services/circulation.service";

/**
 * `DELETE /api/artworks/[id]`:
 * Remoção de obra pelo próprio artista (autenticado com Vulgo + PIN) para liberar
 * vaga na cota de 10 obras visíveis, com limpeza física imediata no Storage.
 */
export async function DELETE(
  request: Request,
  context: { params: Promise<{ id: string }> }
) {
  try {
    const service = createProductionCirculationService();
    if (!service) {
      return NextResponse.json(
        {
          ok: false,
          code: "SUPABASE_NOT_CONFIGURED",
          error: "Configuração do Supabase indisponível.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const { id } = await context.params;
    const body = await request.json().catch(() => null);
    if (!body || typeof body !== "object" || Array.isArray(body)) {
      return NextResponse.json(
        { ok: false, code: "INVALID_JSON", error: "Corpo JSON inválido." },
        { status: 400, headers: { "Cache-Control": "no-store" } }
      );
    }

    const clientIp = extractTrustedClientIp(request.headers);
    const removed = await service.removeArtworkByArtist({
      artworkId: id,
      rawBody: body,
      clientIp,
    });

    revalidatePath("/");
    revalidatePath("/obras");
    revalidatePath("/dominio");
    revalidatePath(`/obra/${removed.slug}`);
    if (removed.vulgo_slug) {
      revalidatePath(`/vulgo/${removed.vulgo_slug}`);
    }

    return NextResponse.json(removed, {
      status: 200,
      headers: { "Cache-Control": "no-store" },
    });
  } catch (err) {
    if (err instanceof CirculationServiceError) {
      const headers: Record<string, string> = { "Cache-Control": "no-store" };
      if (err.retryAfterSeconds) {
        headers["Retry-After"] = String(err.retryAfterSeconds);
      }
      if (err.status >= 500) {
        console.error("[ISKRA:DELETE /api/artworks/[id]]", {
          code: err.code,
          status: err.status,
          message: err.message,
        });
        return NextResponse.json(
          {
            ok: false,
            code: "ARTWORK_DELETE_FAILED",
            error: "Não foi possível remover a obra agora.",
            message: "Não foi possível remover a obra agora.",
          },
          { status: err.status, headers }
        );
      }
      return NextResponse.json(
        {
          ok: false,
          code: err.code,
          error: err.message,
          message: err.message,
        },
        { status: err.status, headers }
      );
    }

    console.error("[ISKRA:DELETE /api/artworks/[id]] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
      error_message: err instanceof Error ? err.message : String(err),
    });

    return NextResponse.json(
      {
        ok: false,
        code: "ARTWORK_DELETE_FAILED",
        error: "Não foi possível remover a obra agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
