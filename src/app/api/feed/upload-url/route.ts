import { NextResponse } from "next/server";
import { AuthGuardError, requireStaffRole } from "@/services/auth.service";
import {
  authorizeFeedMediaUpload,
  FeedServiceError,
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
 * `POST /api/feed/upload-url`
 * Emite Signed Upload URL para envio direto de vídeo local (até 50 MB) ou
 * imagem/capa (até 10 MB) ao bucket `feed-media`, evitando o teto de 4,5 MB da Vercel.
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

    const signed = await authorizeFeedMediaUpload({ rawBody: body, staff });
    return NextResponse.json(
      { ok: true, ...signed },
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
    console.error("[ISKRA:POST /api/feed/upload-url] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });
    return NextResponse.json(
      {
        ok: false,
        error: "FEED_UPLOAD_URL_FAILED",
        message: "Não foi possível autorizar o envio de mídia agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
