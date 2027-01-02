import { NextResponse } from "next/server";
import { AuthGuardError, requireStaffRole } from "@/services/auth.service";
import {
  AcervoServiceError,
  deleteAcervoPasta,
  updateAcervoPasta,
} from "@/services/acervo.service";

function handleAuthError(err: AuthGuardError) {
  const status =
    err.code === "NOT_CONFIGURED"
      ? 503
      : err.code === "UNAUTHENTICATED"
        ? 401
        : 403;
  return NextResponse.json(
    { ok: false, error: err.code, message: err.message },
    { status, headers: { "Cache-Control": "no-store" } }
  );
}

/**
 * `PATCH /api/acervo/pastas/[id]`
 * Renomeia ou altera ordem de uma pasta do Acervo (restrito a `admin`).
 */
export async function PATCH(
  request: Request,
  context: { params: Promise<{ id: string }> }
) {
  try {
    const staff = await requireStaffRole(["admin"]);
    const { id } = await context.params;
    const body = await request.json().catch(() => null);
    if (!body || typeof body !== "object" || Array.isArray(body)) {
      return NextResponse.json(
        { ok: false, error: "INVALID_JSON", message: "Corpo JSON inválido." },
        { status: 400, headers: { "Cache-Control": "no-store" } }
      );
    }

    const pasta = await updateAcervoPasta({ id, rawBody: body, staff });
    return NextResponse.json(
      { ok: true, pasta },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    if (err instanceof AuthGuardError) {
      return handleAuthError(err);
    }
    if (err instanceof AcervoServiceError) {
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }
    console.error("[RUÍDO:PATCH /api/acervo/pastas/[id]] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });
    return NextResponse.json(
      {
        ok: false,
        error: "ACERVO_PASTA_UPDATE_FAILED",
        message: "Não foi possível atualizar a pasta agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}

/**
 * `DELETE /api/acervo/pastas/[id]`
 * Exclui pasta dinâmica (`ON DELETE SET NULL` mantém os arquivos intactos).
 */
export async function DELETE(
  _request: Request,
  context: { params: Promise<{ id: string }> }
) {
  try {
    const staff = await requireStaffRole(["admin"]);
    const { id } = await context.params;
    const result = await deleteAcervoPasta({ id, staff });
    return NextResponse.json(
      { ok: true, ...result },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    if (err instanceof AuthGuardError) {
      return handleAuthError(err);
    }
    if (err instanceof AcervoServiceError) {
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }
    console.error("[RUÍDO:DELETE /api/acervo/pastas/[id]] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });
    return NextResponse.json(
      {
        ok: false,
        error: "ACERVO_PASTA_DELETE_FAILED",
        message: "Não foi possível excluir a pasta agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
