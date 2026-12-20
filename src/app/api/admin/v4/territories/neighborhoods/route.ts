import { NextResponse } from "next/server";
import { requireStaffRole } from "@/services/auth.service";
import { createProductionAdminV4Service } from "@/services/admin-v4.service";
import {
  ADMIN_NO_STORE_HEADERS,
  adminErrorResponse,
} from "@/lib/admin/v4-http";

export async function POST(request: Request) {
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
    const neighborhood = await service.createNeighborhood({
      staff,
      input: body,
    });

    return NextResponse.json(
      { neighborhood },
      { status: 201, headers: ADMIN_NO_STORE_HEADERS }
    );
  } catch (err) {
    return adminErrorResponse(err, "Não foi possível cadastrar o bairro.");
  }
}
