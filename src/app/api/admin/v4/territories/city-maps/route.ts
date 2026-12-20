import { NextResponse } from "next/server";
import { requireStaffRole } from "@/services/auth.service";
import { createProductionAdminV4Service } from "@/services/admin-v4.service";
import {
  ADMIN_NO_STORE_HEADERS,
  adminErrorResponse,
} from "@/lib/admin/v4-http";

export async function PUT(request: Request) {
  try {
    const staff = await requireStaffRole(["admin"]);
    const service = createProductionAdminV4Service();
    if (!service) {
      return NextResponse.json(
        { error: "SUPABASE_NOT_CONFIGURED", message: "Supabase não configurado." },
        { status: 503, headers: ADMIN_NO_STORE_HEADERS }
      );
    }

    const body = await request.json().catch(() => null);
    const cityMap = await service.upsertCityMap({
      staff,
      input: body,
    });

    return NextResponse.json(
      { city_map: cityMap },
      { status: 200, headers: ADMIN_NO_STORE_HEADERS }
    );
  } catch (err) {
    return adminErrorResponse(
      err,
      "Não foi possível atualizar o mapa municipal (city_maps)."
    );
  }
}
