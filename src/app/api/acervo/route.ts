import { NextResponse } from "next/server";
import { connection } from "next/server";
import {
  ACERVO_CATEGORIAS,
  type AcervoCategoria,
} from "@/domain/types/acervo";
import { AuthGuardError, requireStaffRole } from "@/services/auth.service";
import {
  AcervoServiceError,
  createAcervoItem,
  listAcervoItems,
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
 * `GET /api/acervo`
 * Leitura 100% pública dos itens do Acervo (sem cadastro nem trava de QR).
 */
export async function GET(request: Request) {
  await connection();
  try {
    const url = new URL(request.url);
    const limitParam = Number(url.searchParams.get("limit") ?? "200");
    const limit = Number.isFinite(limitParam)
      ? Math.max(1, Math.min(Math.round(limitParam), 500))
      : 200;

    const rawCat = url.searchParams.get("categoria")?.trim();
    const categoria =
      rawCat && (ACERVO_CATEGORIAS as readonly string[]).includes(rawCat)
        ? (rawCat as AcervoCategoria)
        : undefined;

    const result = await listAcervoItems({ limit, categoria });
    return NextResponse.json(
      { ok: true, ...result },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    console.error("[RUÍDO:GET /api/acervo] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });
    return NextResponse.json(
      {
        ok: false,
        error: "ACERVO_LIST_FAILED",
        message: "Não foi possível carregar o acervo agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}

/**
 * `POST /api/acervo`
 * Cadastra um novo item no Acervo (restrito exclusivamente a `admin`).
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

    const item = await createAcervoItem({ rawBody: body, staff });
    return NextResponse.json(
      { ok: true, item },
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
    console.error("[RUÍDO:POST /api/acervo] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });
    return NextResponse.json(
      {
        ok: false,
        error: "ACERVO_CREATE_FAILED",
        message: "Não foi possível cadastrar o item no Acervo agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
