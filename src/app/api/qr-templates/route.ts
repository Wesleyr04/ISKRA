import { NextResponse } from "next/server";
import { createProductionQrTemplatesService } from "@/services/qr-templates.service";

export async function GET() {
  try {
    const service = createProductionQrTemplatesService();
    if (!service) {
      return NextResponse.json(
        { ok: true, templates: [] },
        { status: 200, headers: { "Cache-Control": "no-store" } }
      );
    }

    const templates = await service.listPublicActiveTemplates();
    return NextResponse.json(
      { ok: true, templates },
      {
        status: 200,
        headers: { "Cache-Control": "public, max-age=60, stale-while-revalidate=300" },
      }
    );
  } catch (err) {
    console.error("[ISKRA:GET /api/qr-templates]", {
      error_name: err instanceof Error ? err.name : "UnknownError",
      error_message: err instanceof Error ? err.message : String(err),
    });
    return NextResponse.json(
      {
        ok: false,
        error: "QR_TEMPLATES_LIST_FAILED",
        message: "Não foi possível carregar as artes de divulgação agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
