import { NextResponse } from "next/server";
import { tryResolvePublicSiteUrl } from "@/lib/site-url";
import {
  createProductionVulgoService,
  VulgoServiceError,
} from "@/services/vulgo.service";

export async function GET(request: Request) {
  try {
    const { searchParams } = new URL(request.url);
    const rawQuery = searchParams.get("q");
    const rawLimit = searchParams.get("limit");

    const siteUrl = tryResolvePublicSiteUrl({
      headers: request.headers,
      requestUrl: request.url,
    });
    const service = createProductionVulgoService({ siteUrl });

    const artists = await service.searchPublicVulgos({
      rawQuery,
      rawLimit,
    });

    return NextResponse.json(
      { ok: true, artists },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    if (err instanceof VulgoServiceError) {
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }

    return NextResponse.json(
      {
        ok: false,
        error: "VULGO_SEARCH_FAILED",
        message: "Não foi possível pesquisar vulgos agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
