import { connection, NextResponse } from "next/server";
import {
  buildEmptyPreviewDominioOverview,
  createProductionDominioService,
  DominioServiceError,
} from "@/services/dominio.service";

export async function GET(request: Request) {
  await connection();
  const { searchParams } = new URL(request.url);
  const query = {
    month: searchParams.get("month") || undefined,
    scope: searchParams.get("scope") || undefined,
    state: searchParams.get("state") || undefined,
    city: searchParams.get("city") || undefined,
  };

  try {
    const service = createProductionDominioService();
    if (!service) {
      const preview = buildEmptyPreviewDominioOverview({
        month: query.month,
        scope: query.scope === "city" ? "city" : "br",
        state: query.state ?? null,
        city: query.city ?? null,
      });
      return NextResponse.json(preview, {
        status: 200,
        headers: { "Cache-Control": "no-store" },
      });
    }

    const overview = await service.getDominioOverview(query);
    return NextResponse.json(overview, {
      status: 200,
      headers: { "Cache-Control": "no-store" },
    });
  } catch (err) {
    if (err instanceof DominioServiceError) {
      if (err.status >= 500) {
        console.error("[ISKRA:GET /api/dominio]", {
          code: err.code,
          status: err.status,
        });
        return NextResponse.json(
          {
            error: "DOMINIO_LOAD_FAILED",
            message: "Não foi possível carregar os dados do DOMÍNIO.",
          },
          { status: err.status, headers: { "Cache-Control": "no-store" } }
        );
      }
      return NextResponse.json(
        { error: err.code, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }

    console.error("[ISKRA:GET /api/dominio] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });

    return NextResponse.json(
      {
        error: "DOMINIO_LOAD_FAILED",
        message: "Não foi possível carregar os dados do DOMÍNIO.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
