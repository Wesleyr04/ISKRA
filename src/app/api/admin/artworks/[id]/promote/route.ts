import { NextResponse } from "next/server";
import { AuthGuardError, requireStaffRole } from "@/services/auth.service";
import {
  CirculationServiceError,
  createProductionCirculationService,
} from "@/services/circulation.service";

export async function POST(
  request: Request,
  context: { params: Promise<{ id: string }> }
) {
  try {
    const staff = await requireStaffRole(["admin", "editor"]);
    const service = createProductionCirculationService();
    if (!service) {
      return NextResponse.json(
        {
          error: "SUPABASE_NOT_CONFIGURED",
          message: "Supabase não configurado no servidor.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const { id } = await context.params;
    const body = (await request.json().catch(() => ({}))) as {
      reason?: string;
    };

    const result = await service.promoteArtworkMedia({
      artworkId: id,
      adminId: staff.id,
      reason:
        typeof body?.reason === "string" ? body.reason.slice(0, 400) : null,
    });

    return NextResponse.json(result, {
      status: 200,
      headers: { "Cache-Control": "no-store" },
    });
  } catch (err) {
    if (err instanceof AuthGuardError) {
      const status =
        err.code === "NOT_CONFIGURED"
          ? 503
          : err.code === "UNAUTHENTICATED"
            ? 401
            : 403;
      return NextResponse.json(
        { error: err.code, message: err.message },
        { status, headers: { "Cache-Control": "no-store" } }
      );
    }

    if (err instanceof CirculationServiceError) {
      return NextResponse.json(
        { error: err.code, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }

    return NextResponse.json(
      {
        error: "PROMOTION_FAILED",
        message: "Não foi possível promover a mídia da obra.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
