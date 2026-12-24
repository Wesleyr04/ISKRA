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

/**
 * `POST /api/admin/qr-templates/upload-url`
 * Etapa 1 do upload de Artes QR (até 10 MB, evitando o teto de 4,5 MB da Vercel):
 * valida metadados do arquivo no servidor e emite Signed Upload URL no bucket
 * privado `iskra-media-quarantine` sob `qr-templates-staging/{uuid}.{ext}`.
 */
export async function POST(request: Request) {
  try {
    await requireStaffRole(["admin"]);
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

    const body = await request.json().catch(() => null);
    if (!body || typeof body !== "object" || Array.isArray(body)) {
      return NextResponse.json(
        { ok: false, error: "INVALID_JSON", message: "Corpo JSON inválido." },
        { status: 400, headers: { "Cache-Control": "no-store" } }
      );
    }

    const signed = await service.authorizeTemplateStagingUpload({
      rawBody: body,
    });

    return NextResponse.json(
      { ok: true, ...signed },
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
            error: "UPLOAD_URL_FAILED",
            message:
              "Não foi possível autorizar o envio da arte agora. Tente novamente em instantes.",
          },
          { status: err.status, headers: { "Cache-Control": "no-store" } }
        );
      }
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }
    console.error("[ISKRA:POST /api/admin/qr-templates/upload-url] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
      error_message: err instanceof Error ? err.message : String(err),
    });
    return NextResponse.json(
      {
        ok: false,
        error: "UPLOAD_URL_FAILED",
        message:
          "Não foi possível autorizar o envio da arte agora. Tente novamente em instantes.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
