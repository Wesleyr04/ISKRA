import { NextResponse } from "next/server";
import { PREVIEW_PUBLIC_ARTWORKS } from "@/repositories/memory/in-memory-circulation.repository";
import { createProductionDominioService } from "@/services/dominio.service";

/**
 * Requisições HEAD (ex.: previews de mensageiros/bots) nunca executam efeitos colaterais.
 */
export async function HEAD() {
  return new NextResponse(null, {
    status: 204,
    headers: { "Cache-Control": "no-store" },
  });
}

/**
 * Desacoplamento mínimo da Fase 1 (remoção de Moedas de Rua).
 * A restauração integral do fluxo `/q/[code]` em 2 etapas com GPS opcional
 * (`QrInteractionClient.tsx`) está agendada para a Fase 2.
 */
export async function GET(
  request: Request,
  context: { params: Promise<{ code: string }> }
) {
  try {
    const { code } = await context.params;
    const trimmed = code.trim();
    if (trimmed.length < 4) {
      return NextResponse.json(
        { ok: false, code: "INVALID_QR_CODE", error: "QR Code inválido." },
        { status: 400, headers: { "Cache-Control": "no-store" } }
      );
    }

    const dominioService = createProductionDominioService();
    let slug: string | null = null;

    if (dominioService) {
      const target = await dominioService.getQrTargetPreview(trimmed);
      slug = target?.artwork?.slug ?? null;
    } else {
      slug =
        PREVIEW_PUBLIC_ARTWORKS.find((art) => art.qr_code === trimmed)?.slug ??
        null;
    }

    if (!slug) {
      return NextResponse.json(
        { ok: false, code: "QR_NOT_FOUND", error: "Obra não encontrada." },
        { status: 404, headers: { "Cache-Control": "no-store" } }
      );
    }

    const destination = new URL(`/obra/${slug}`, request.url);
    return NextResponse.redirect(destination, {
      status: 302,
      headers: { "Cache-Control": "no-store" },
    });
  } catch {
    return NextResponse.json(
      {
        ok: false,
        code: "QR_ENTRY_FAILED",
        error: "Não foi possível validar o QR Code desta obra.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
