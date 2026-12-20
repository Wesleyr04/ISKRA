import { NextResponse } from "next/server";
import { requireStaffRole } from "@/services/auth.service";
import { createProductionAdminV4Service } from "@/services/admin-v4.service";
import {
  ADMIN_NO_STORE_HEADERS,
  adminErrorResponse,
} from "@/lib/admin/v4-http";

export async function GET(request: Request) {
  try {
    await requireStaffRole(["admin", "editor"]);
    const service = createProductionAdminV4Service();
    if (!service) {
      return NextResponse.json(
        {
          error: "SUPABASE_NOT_CONFIGURED",
          message: "Supabase não configurado no servidor.",
        },
        { status: 503, headers: ADMIN_NO_STORE_HEADERS }
      );
    }

    const { searchParams } = new URL(request.url);
    const month = searchParams.get("month");
    const overview = await service.getOverview(month);

    return NextResponse.json(overview, {
      status: 200,
      headers: ADMIN_NO_STORE_HEADERS,
    });
  } catch (err) {
    return adminErrorResponse(
      err,
      "Não foi possível carregar os dados administrativos."
    );
  }
}
