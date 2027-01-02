import { NextResponse } from "next/server";
import { qrFormatQuerySchema } from "@/domain/schemas/circulation.schema";
import {
  buildSinalPublicUrl,
  generateUrlQrPng,
  generateUrlQrSvg,
} from "@/lib/circulation/qr";
import {
  resolvePublicSiteUrl,
  SiteUrlConfigurationError,
} from "@/lib/site-url";
import { AuthGuardError, requireStaffRole } from "@/services/auth.service";

/**
 * `GET /api/admin/sinal-qr?format=png|svg`
 * Gera o QR Code institucional permanente apontando para `https://<dominio>/sinal`
 * para impressão de lambes e adesivos da Ruído (restrito a staff autenticado no /admin).
 */
export async function GET(request: Request) {
  try {
    await requireStaffRole(["admin", "editor"]);
  } catch (err) {
    if (err instanceof AuthGuardError) {
      const status =
        err.code === "NOT_CONFIGURED"
          ? 503
          : err.code === "UNAUTHENTICATED"
            ? 401
            : 403;
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status, headers: { "Cache-Control": "no-store" } }
      );
    }
    throw err;
  }

  const { searchParams } = new URL(request.url);
  const parsedFormat = qrFormatQuerySchema.safeParse({
    format: searchParams.get("format") ?? "svg",
  });

  if (!parsedFormat.success) {
    return NextResponse.json(
      {
        ok: false,
        error: "INVALID_FORMAT",
        message: "Use format=png ou format=svg.",
      },
      { status: 400, headers: { "Cache-Control": "no-store" } }
    );
  }

  let sinalUrl: string;
  try {
    const siteUrl = resolvePublicSiteUrl({
      headers: request.headers,
      requestUrl: request.url,
    });
    sinalUrl = buildSinalPublicUrl(siteUrl);
  } catch (err) {
    if (err instanceof SiteUrlConfigurationError) {
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }
    throw err;
  }

  const isPreview = searchParams.get("preview") === "1";

  if (parsedFormat.data.format === "png") {
    const pngBuffer = await generateUrlQrPng(sinalUrl);
    return new NextResponse(new Uint8Array(pngBuffer), {
      status: 200,
      headers: {
        "Content-Type": "image/png",
        "Content-Disposition": isPreview
          ? 'inline; filename="ruido-qr-sinal.png"'
          : 'attachment; filename="ruido-qr-sinal.png"',
        "Cache-Control": "no-store",
      },
    });
  }

  const svgString = await generateUrlQrSvg(sinalUrl);
  return new NextResponse(svgString, {
    status: 200,
    headers: {
      "Content-Type": "image/svg+xml; charset=utf-8",
      "Content-Disposition": isPreview
        ? 'inline; filename="ruido-qr-sinal.svg"'
        : 'attachment; filename="ruido-qr-sinal.svg"',
      "Cache-Control": "no-store",
    },
  });
}
