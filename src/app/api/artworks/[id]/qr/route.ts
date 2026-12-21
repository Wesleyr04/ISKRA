import { NextResponse } from "next/server";
import { qrFormatQuerySchema } from "@/domain/schemas/circulation.schema";
import {
  generateArtworkQrPng,
  generateArtworkQrSvg,
} from "@/lib/circulation/qr";
import {
  resolvePublicSiteUrl,
  SiteUrlConfigurationError,
} from "@/lib/site-url";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";
import { PREVIEW_PUBLIC_ARTWORKS } from "@/repositories/memory/in-memory-circulation.repository";
import { SupabaseCirculationRepository } from "@/repositories/supabase/supabase-circulation.repository";

export async function GET(
  request: Request,
  context: { params: Promise<{ id: string }> }
) {
  const { id } = await context.params;
  const { searchParams } = new URL(request.url);
  const parsedFormat = qrFormatQuerySchema.safeParse({
    format: searchParams.get("format") ?? "svg",
  });

  if (!parsedFormat.success) {
    return NextResponse.json(
      { error: "INVALID_FORMAT", message: "Use format=png ou format=svg." },
      { status: 400, headers: { "Cache-Control": "no-store" } }
    );
  }

  let qrCode: string | null = null;
  let slug = "obra";

  const adminClient = createSupabaseAdminClient();
  if (adminClient) {
    const repo = new SupabaseCirculationRepository(adminClient);
    const found = await repo.findArtworkById(id);
    if (!found || found.artwork.status === "deleted") {
      return NextResponse.json(
        { error: "NOT_FOUND", message: "Obra não encontrada." },
        { status: 404, headers: { "Cache-Control": "no-store" } }
      );
    }
    // Permite download imediato inclusive para obras `pending` (Seção 3.2)
    qrCode = found.artwork.qr_code;
    slug = found.artwork.slug;
  } else {
    const preview = PREVIEW_PUBLIC_ARTWORKS.find(
      (a) => a.id === id || a.qr_code === id
    );
    if (!preview) {
      return NextResponse.json(
        { error: "NOT_FOUND", message: "Obra não encontrada." },
        { status: 404, headers: { "Cache-Control": "no-store" } }
      );
    }
    qrCode = preview.qr_code;
    slug = preview.slug;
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
        { error: err.code, message: err.message },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }
    throw err;
  }

  if (parsedFormat.data.format === "png") {
    const pngBuffer = await generateArtworkQrPng(qrCode, siteUrl);
    return new NextResponse(new Uint8Array(pngBuffer), {
      status: 200,
      headers: {
        "Content-Type": "image/png",
        "Content-Disposition": `attachment; filename="iskra-qr-${slug}.png"`,
        "Cache-Control": "no-store",
      },
    });
  }

  const svgString = await generateArtworkQrSvg(qrCode, siteUrl);
  return new NextResponse(svgString, {
    status: 200,
    headers: {
      "Content-Type": "image/svg+xml; charset=utf-8",
      "Content-Disposition": `attachment; filename="iskra-qr-${slug}.svg"`,
      "Cache-Control": "no-store",
    },
  });
}
