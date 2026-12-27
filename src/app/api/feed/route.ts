import { NextResponse } from "next/server";
import { connection } from "next/server";
import { AuthGuardError, requireStaffRole } from "@/services/auth.service";
import {
  createFeedEntry,
  FeedServiceError,
  listFeedEntries,
} from "@/services/feed.service";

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
 * `GET /api/feed`
 * Lista registros públicos do Feed (`public.feed_entries`), ordenados do mais recente ao mais antigo.
 */
export async function GET(request: Request) {
  await connection();
  try {
    const url = new URL(request.url);
    const limitParam = Number(url.searchParams.get("limit") ?? "100");
    const limit = Number.isFinite(limitParam)
      ? Math.max(1, Math.min(Math.round(limitParam), 500))
      : 100;

    const result = await listFeedEntries(limit);
    return NextResponse.json(
      { ok: true, ...result },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    console.error("[ISKRA:GET /api/feed] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });
    return NextResponse.json(
      {
        ok: false,
        error: "FEED_LIST_FAILED",
        message: "Não foi possível carregar os registros do feed agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}

/**
 * `POST /api/feed`
 * Cria um novo registro no Feed (`video_local`, `indicacao`, `processo` ou `nota`).
 * Acesso restrito à equipe editorial/administrativa autenticada (`requireStaffRole`).
 */
export async function POST(request: Request) {
  try {
    const staff = await requireStaffRole(["admin", "editor"]);
    const body = await request.json().catch(() => null);
    if (!body || typeof body !== "object" || Array.isArray(body)) {
      return NextResponse.json(
        { ok: false, error: "INVALID_JSON", message: "Corpo JSON inválido." },
        { status: 400, headers: { "Cache-Control": "no-store" } }
      );
    }

    const entry = await createFeedEntry({ rawBody: body, staff });
    return NextResponse.json(
      { ok: true, entry },
      { status: 201, headers: { "Cache-Control": "no-store" } }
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
    console.error("[ISKRA:POST /api/feed] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
      error_message: err instanceof Error ? err.message : String(err),
    });
    return NextResponse.json(
      {
        ok: false,
        error: "FEED_CREATE_FAILED",
        message: "Não foi possível publicar no feed agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
