import { NextResponse } from "next/server";
import { AuthGuardError, requireStaffRole } from "@/services/auth.service";
import {
  AcervoServiceError,
  deleteAcervoItem,
  updateAcervoItem,
} from "@/services/acervo.service";

function handleAuthError(err: AuthGuardError) {
  const status =
    err.code === "NOT_CONFIGURED"
      ? 503
      : err.code === "UNAUTHENTICATED"
        ? 401
        : 403;
  return NextResponse.json(
    {
      ok: false,
      error: err.code,
      message: err.message,
    },
    { status, headers: { "Cache-Control": "no-store" } }
  );
}

/**
 * `PATCH /api/acervo/[id]`
 * Atualiza item existente no Acervo (restrito exclusivamente a `admin`).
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

    const item = await updateAcervoItem({ id, rawBody: body, staff });
    return NextResponse.json(
      { ok: true, item },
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
    console.error("[RUÍDO:PATCH /api/acervo/[id]] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });
    return NextResponse.json(
      {
        ok: false,
        error: "ACERVO_UPDATE_FAILED",
        message: "Não foi possível atualizar o item do Acervo agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}

/**
 * `DELETE /api/acervo/[id]`
 * Exclui item do Acervo (restrito exclusivamente a `admin`).
 */
export async function DELETE(
  _request: Request,
  context: { params: Promise<{ id: string }> }
) {
  try {
    const staff = await requireStaffRole(["admin"]);
    const { id } = await context.params;
    const result = await deleteAcervoItem({ id, staff });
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
    console.error("[RUÍDO:DELETE /api/acervo/[id]] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });
    return NextResponse.json(
      {
        ok: false,
        error: "ACERVO_DELETE_FAILED",
        message: "Não foi possível excluir o item do Acervo agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
