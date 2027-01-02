import { NextResponse } from "next/server";
import { connection } from "next/server";
import { AuthGuardError, requireStaffRole } from "@/services/auth.service";
import {
  AcervoServiceError,
  createAcervoPasta,
  listAcervoPastas,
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
 * `GET /api/acervo/pastas`
 * Lista pastas dinâmicas públicas do Acervo.
 */
export async function GET() {
  await connection();
  try {
    const result = await listAcervoPastas();
    return NextResponse.json(
      { ok: true, ...result },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    console.error("[RUÍDO:GET /api/acervo/pastas] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });
    return NextResponse.json(
      {
        ok: false,
        error: "ACERVO_PASTAS_LIST_FAILED",
        message: "Não foi possível carregar as pastas do Acervo agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}

/**
 * `POST /api/acervo/pastas`
 * Cria uma nova pasta dinâmica (restrito exclusivamente a `admin`).
 */
export async function POST(request: Request) {
  try {
    const staff = await requireStaffRole(["admin"]);
    const body = await request.json().catch(() => null);
    if (!body || typeof body !== "object" || Array.isArray(body)) {
      return NextResponse.json(
        { ok: false, error: "INVALID_JSON", message: "Corpo JSON inválido." },
        { status: 400, headers: { "Cache-Control": "no-store" } }
      );
    }

    const pasta = await createAcervoPasta({ rawBody: body, staff });
    return NextResponse.json(
      { ok: true, pasta },
      { status: 201, headers: { "Cache-Control": "no-store" } }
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
    console.error("[RUÍDO:POST /api/acervo/pastas] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });
    return NextResponse.json(
      {
        ok: false,
        error: "ACERVO_PASTA_CREATE_FAILED",
        message: "Não foi possível criar a pasta agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
