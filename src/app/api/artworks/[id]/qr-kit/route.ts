import { NextResponse } from "next/server";
import { qrKitQuerySchema } from "@/domain/schemas/qr-templates.schema";
import {
  resolvePublicSiteUrl,
  SiteUrlConfigurationError,
} from "@/lib/site-url";
import {
  createProductionQrTemplatesService,
  QrTemplatesServiceError,
} from "@/services/qr-templates.service";

/**
 * `GET /api/artworks/[id]/qr-kit?template=<slug-ou-id>`
 * Aceita tanto `slug` quanto `id` (UUID) da obra no segmento `[id]`.
 * Compõe apenas o QR Code oficial `/q/[qr_code]` da obra sobre a arte-base ativa
 * usando `sharp` + `qrcode`, retornando PNG em alta resolução pronto para download.
 */
export async function GET(
  request: Request,
  context: { params: Promise<{ id: string }> }
) {
  const { id } = await context.params;
  const { searchParams } = new URL(request.url);
  const parsedQuery = qrKitQuerySchema.safeParse({
    template: searchParams.get("template") ?? "",
  });

  if (!parsedQuery.success) {
    return NextResponse.json(
      {
        ok: false,
        error: "INVALID_TEMPLATE",
        message:
          parsedQuery.error.issues[0]?.message ??
          "Parâmetro template inválido.",
      },
      { status: 400, headers: { "Cache-Control": "no-store" } }
    );
  }

  const service = createProductionQrTemplatesService();
  if (!service) {
    return NextResponse.json(
      {
        ok: false,
        error: "SUPABASE_NOT_CONFIGURED",
        message: "Serviço de geração de artes indisponível neste ambiente.",
      },
      { status: 503, headers: { "Cache-Control": "no-store" } }
    );
  }

  let siteUrl: string;
  try {
    siteUrl = resolvePublicSiteUrl({
      headers: request.headers,
      requestUrl: request.url,
    });
  } catch (err) {
    if (err instanceof SiteUrlConfigurationError) {
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }
    throw err;
  }

  try {
    const result = await service.renderArtworkQrKitPng({
      artworkIdentifier: id,
      templateIdentifier: parsedQuery.data.template,
      siteUrl,
    });

    return new NextResponse(new Uint8Array(result.buffer), {
      status: 200,
      headers: {
        "Content-Type": "image/png",
        "Content-Disposition": `attachment; filename="${result.filename}"`,
        "Cache-Control": "private, max-age=300",
      },
    });
  } catch (err) {
    if (err instanceof QrTemplatesServiceError) {
      if (err.status >= 500) {
        return NextResponse.json(
          {
            ok: false,
            error: "QR_KIT_RENDER_FAILED",
            message:
              "Não foi possível gerar a arte com o QR Code agora. Tente novamente em instantes.",
          },
          { status: err.status, headers: { "Cache-Control": "no-store" } }
        );
      }
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }
    console.error("[ISKRA:GET /api/artworks/[id]/qr-kit] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
      error_message: err instanceof Error ? err.message : String(err),
    });
    return NextResponse.json(
      {
        ok: false,
        error: "QR_KIT_RENDER_FAILED",
        message:
          "Não foi possível gerar a arte com o QR Code agora. Tente novamente em instantes.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
