import { NextResponse } from "next/server";
import { requireStaffRole } from "@/services/auth.service";
import { createProductionAdminV4Service } from "@/services/admin-v4.service";
import {
  ADMIN_NO_STORE_HEADERS,
  adminErrorResponse,
} from "@/lib/admin/v4-http";

export async function PATCH(
  request: Request,
  context: { params: Promise<{ id: string }> }
) {
  try {
    const staff = await requireStaffRole(["admin"]);
    const service = createProductionAdminV4Service();
    if (!service) {
      return NextResponse.json(
        { error: "SUPABASE_NOT_CONFIGURED", message: "Supabase não configurado." },
        { status: 503, headers: ADMIN_NO_STORE_HEADERS }
      );
    }

    const { id } = await context.params;
    const body = await request.json().catch(() => null);
    const participant = await service.updateParticipantStatus({
      staff,
      participantId: id,
      input: body,
    });

    return NextResponse.json(
      { participant },
      { status: 200, headers: ADMIN_NO_STORE_HEADERS }
    );
  } catch (err) {
    return adminErrorResponse(
      err,
      "Não foi possível atualizar o status do participante."
    );
  }
}
