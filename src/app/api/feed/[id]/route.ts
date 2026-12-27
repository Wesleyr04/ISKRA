import { NextResponse } from "next/server";
import { AuthGuardError, requireStaffRole } from "@/services/auth.service";
import { deleteFeedEntry, FeedServiceError } from "@/services/feed.service";

function handleAuthError(err: AuthGuardError) {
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
 * `DELETE /api/feed/[id]`
 * Remove registro do Feed (e mídia local associada em `feed-media`).
 * Restrito à equipe autenticada (`requireStaffRole`).
 */
export async function DELETE(
  _request: Request,
  context: { params: Promise<{ id: string }> }
) {
  try {
    const staff = await requireStaffRole(["admin", "editor"]);
    const { id } = await context.params;
    const deleted = await deleteFeedEntry({ id, staff });
    return NextResponse.json(
      { ok: true, ...deleted },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    if (err instanceof AuthGuardError) {
      return handleAuthError(err);
    }
    if (err instanceof FeedServiceError) {
      return NextResponse.json(
        { ok: false, error: err.code, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }
    console.error("[ISKRA:DELETE /api/feed/[id]] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });
    return NextResponse.json(
      {
        ok: false,
        error: "FEED_DELETE_FAILED",
        message: "Não foi possível remover o registro do feed agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
