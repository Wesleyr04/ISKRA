import { revalidatePath } from "next/cache";
import { NextResponse } from "next/server";
import { AuthGuardError, requireStaffRole } from "@/services/auth.service";
import {
  createProductionQrTemplatesService,
  QrTemplatesServiceError,
} from "@/services/qr-templates.service";

function handleAdminAuthError(err: AuthGuardError) {
  const status =
    err.code === "UNAUTHENTICATED"
      ? 401
      : err.code === "FORBIDDEN"
        ? 403
        : 503;
  return NextResponse.json(
    { ok: false, error: err.code, message: err.message },
    { status, headers: { "Cache-Control": "no-store" } }
  );
}

export async function PATCH(
  request: Request,
  context: { params: Promise<{ id: string }> }
) {
  try {
    const staff = await requireStaffRole(["admin"]);
    const service = createProductionQrTemplatesService();
    if (!service) {
      return NextResponse.json(
        {
          ok: false,
          error: "SUPABASE_NOT_CONFIGURED",
          message: "Supabase ainda não configurado no servidor.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const { id } = await context.params;
    const body = await request.json().catch(() => null);
    if (!body || typeof body !== "object" || Array.isArray(body)) {
      return NextResponse.json(
        { ok: false, error: "INVALID_JSON", message: "Corpo JSON inválido." },
        { status: 400, headers: { "Cache-Control": "no-store" } }
      );
    }

    const updated = await service.updateTemplate({
      staff,
      templateId: id,
      rawPatch: body,
    });

    revalidatePath("/enviar");
    revalidatePath("/admin");

    return NextResponse.json(
      { ok: true, template: updated },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    if (err instanceof AuthGuardError) {
      return handleAdminAuthError(err);
    }
    if (err instanceof QrTemplatesServiceError) {
      if (err.status >= 500) {
        return NextResponse.json(
          {
            ok: false,
            error: "QR_TEMPLATE_UPDATE_FAILED",
            message:
              "Não foi possível atualizar a arte de divulgação agora. Tente novamente em instantes.",
          },
          { status: err.status, headers: { "Cache-Control": "no-store" } }
        );
      }
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }
    console.error("[ISKRA:PATCH /api/admin/qr-templates/[id]] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
      error_message: err instanceof Error ? err.message : String(err),
    });
    return NextResponse.json(
      {
        ok: false,
        error: "QR_TEMPLATE_UPDATE_FAILED",
        message:
          "Não foi possível atualizar a arte de divulgação agora. Tente novamente em instantes.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}

export async function DELETE(
  _request: Request,
  context: { params: Promise<{ id: string }> }
) {
  try {
    const staff = await requireStaffRole(["admin"]);
    const service = createProductionQrTemplatesService();
    if (!service) {
      return NextResponse.json(
        {
          ok: false,
          error: "SUPABASE_NOT_CONFIGURED",
          message: "Supabase ainda não configurado no servidor.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const { id } = await context.params;
    const removed = await service.deleteTemplate({ staff, templateId: id });

    revalidatePath("/enviar");
    revalidatePath("/admin");

    return NextResponse.json(
      { ok: true, removed },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    if (err instanceof AuthGuardError) {
      return handleAdminAuthError(err);
    }
    if (err instanceof QrTemplatesServiceError) {
      if (err.status >= 500) {
        return NextResponse.json(
          {
            ok: false,
            error: "QR_TEMPLATE_DELETE_FAILED",
            message:
              "Não foi possível remover a arte de divulgação agora. Tente novamente em instantes.",
          },
          { status: err.status, headers: { "Cache-Control": "no-store" } }
        );
      }
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }
    console.error("[ISKRA:DELETE /api/admin/qr-templates/[id]] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
      error_message: err instanceof Error ? err.message : String(err),
    });
    return NextResponse.json(
      {
        ok: false,
        error: "QR_TEMPLATE_DELETE_FAILED",
        message:
          "Não foi possível remover a arte de divulgação agora. Tente novamente em instantes.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
