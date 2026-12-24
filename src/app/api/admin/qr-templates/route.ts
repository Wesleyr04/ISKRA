import { revalidatePath } from "next/cache";
import { NextResponse } from "next/server";
import { AuthGuardError, requireStaffRole } from "@/services/auth.service";
import {
  createProductionQrTemplatesService,
  QrTemplatesServiceError,
} from "@/services/qr-templates.service";

function parseBooleanFormField(raw: FormDataEntryValue | null, fallback: boolean): boolean {
  if (raw === null) return fallback;
  const s = String(raw).trim().toLowerCase();
  if (s === "true" || s === "1" || s === "on") return true;
  if (s === "false" || s === "0" || s === "off") return false;
  return fallback;
}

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

export async function GET() {
  try {
    await requireStaffRole(["admin", "editor"]);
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

    const templates = await service.listAdminTemplates();
    return NextResponse.json(
      { ok: true, templates },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    if (err instanceof AuthGuardError) {
      return handleAdminAuthError(err);
    }
    console.error("[ISKRA:GET /api/admin/qr-templates]", {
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

export async function POST(request: Request) {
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

    const contentType = (
      request.headers?.get("content-type") ?? ""
    ).toLowerCase();
    let created;

    if (contentType.includes("application/json")) {
      const body = await request.json().catch(() => null);
      if (!body || typeof body !== "object" || Array.isArray(body)) {
        return NextResponse.json(
          { ok: false, error: "INVALID_JSON", message: "Corpo JSON inválido." },
          { status: 400, headers: { "Cache-Control": "no-store" } }
        );
      }
      created = await service.createTemplateFromQuarantine({
        staff,
        rawBody: body,
      });
    } else {
      const formData = await request.formData().catch(() => null);
      if (!formData) {
        return NextResponse.json(
          {
            ok: false,
            error: "INVALID_BODY",
            message: "Envie JSON com quarantinePath ou multipart/form-data válido.",
          },
          { status: 400, headers: { "Cache-Control": "no-store" } }
        );
      }

      const fileEntry = formData.get("image");
      if (!(fileEntry instanceof File) || fileEntry.size === 0) {
        return NextResponse.json(
          {
            ok: false,
            error: "IMAGE_REQUIRED",
            message: "Selecione uma imagem-base (PNG, JPEG ou WebP).",
          },
          { status: 400, headers: { "Cache-Control": "no-store" } }
        );
      }

      const arrayBuffer = await fileEntry.arrayBuffer();
      const imageBuffer = Buffer.from(arrayBuffer);

      created = await service.createTemplate({
        staff,
        imageBuffer,
        declaredMime: fileEntry.type || undefined,
        rawFields: {
          name: String(formData.get("name") ?? ""),
          description: String(formData.get("description") ?? ""),
          qr_x_ratio: formData.get("qr_x_ratio"),
          qr_y_ratio: formData.get("qr_y_ratio"),
          qr_size_ratio: formData.get("qr_size_ratio"),
          qr_quiet_zone: parseBooleanFormField(
            formData.get("qr_quiet_zone"),
            true
          ),
          active: parseBooleanFormField(formData.get("active"), true),
          display_order: formData.get("display_order") ?? 0,
        },
      });
    }

    revalidatePath("/enviar");
    revalidatePath("/admin");

    return NextResponse.json(
      { ok: true, template: created },
      { status: 201, headers: { "Cache-Control": "no-store" } }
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
            error: "QR_TEMPLATE_CREATE_FAILED",
            message:
              "Não foi possível salvar a arte de divulgação agora. Tente novamente em instantes.",
          },
          { status: err.status, headers: { "Cache-Control": "no-store" } }
        );
      }
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }
    console.error("[ISKRA:POST /api/admin/qr-templates] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
      error_message: err instanceof Error ? err.message : String(err),
    });
    return NextResponse.json(
      {
        ok: false,
        error: "QR_TEMPLATE_CREATE_FAILED",
        message:
          "Não foi possível salvar a arte de divulgação agora. Tente novamente em instantes.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
