import { revalidatePath } from "next/cache";
import { cookies } from "next/headers";
import { connection, NextResponse } from "next/server";
import { extractTrustedClientIp } from "@/lib/circulation/network-hash";
import {
  buildParticipantCookieOptions,
  ISKRA_PARTICIPANT_COOKIE_NAME,
} from "@/lib/moral/participant-session";
import {
  createProductionMoralService,
  MoralServiceError,
} from "@/services/moral.service";

function handleCollectionError(err: unknown, contextTag: string, fallbackMsg: string) {
  if (err instanceof MoralServiceError) {
    const headers: Record<string, string> = { "Cache-Control": "no-store" };
    if (err.retryAfterSeconds) {
      headers["Retry-After"] = String(err.retryAfterSeconds);
    }
    if (err.status >= 500) {
      console.error(`[ISKRA:${contextTag}]`, {
        code: err.code,
        status: err.status,
      });
      return NextResponse.json(
        { ok: false, error: "COLLECTION_FAILED", message: fallbackMsg },
        { status: err.status, headers }
      );
    }
    return NextResponse.json(
      { ok: false, error: err.code, message: err.message },
      { status: err.status, headers }
    );
  }

  console.error(`[ISKRA:${contextTag}] unexpected`, {
    error_name: err instanceof Error ? err.name : "UnknownError",
  });
  return NextResponse.json(
    { ok: false, error: "COLLECTION_FAILED", message: fallbackMsg },
    { status: 500, headers: { "Cache-Control": "no-store" } }
  );
}

/**
 * `GET /api/collection`:
 * retorna a Coleção privada do participante autenticado lida exclusivamente
 * da tabela dedicada `collection_items` (totalmente independente de alfinetes).
 */
export async function GET() {
  await connection();
  try {
    const service = createProductionMoralService();
    if (!service) {
      return NextResponse.json(
        {
          ok: false,
          error: "SUPABASE_NOT_CONFIGURED",
          message: "Coleção indisponível neste ambiente.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const cookieStore = await cookies();
    const token = cookieStore.get(ISKRA_PARTICIPANT_COOKIE_NAME)?.value ?? null;
    const collection = await service.getMyCollection(token);

    return NextResponse.json(
      { ok: true, ...collection },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    return handleCollectionError(
      err,
      "GET /api/collection",
      "Não foi possível carregar sua Coleção agora."
    );
  }
}

/**
 * `POST /api/collection`:
 * adiciona uma obra à Coleção pessoal (`collection_items`) sem interferir na Moral.
 */
export async function POST(request: Request) {
  try {
    const service = createProductionMoralService();
    if (!service) {
      return NextResponse.json(
        {
          ok: false,
          error: "SUPABASE_NOT_CONFIGURED",
          message: "Coleção indisponível neste ambiente.",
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

    const cookieStore = await cookies();
    const token = cookieStore.get(ISKRA_PARTICIPANT_COOKIE_NAME)?.value ?? null;
    const clientIp = extractTrustedClientIp(request.headers);

    const result = await service.addToCollection({
      rawBody: body,
      sessionCookieToken: token,
      headers: request.headers,
      clientIp,
    });

    revalidatePath("/colecao");

    const response = NextResponse.json(
      {
        ok: true,
        in_collection: result.in_collection,
        artwork_id: result.artwork_id,
        viewer_vulgo: result.viewer_vulgo,
      },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );

    if (result.issuedSessionToken) {
      response.cookies.set(
        ISKRA_PARTICIPANT_COOKIE_NAME,
        result.issuedSessionToken,
        buildParticipantCookieOptions()
      );
    }

    return response;
  } catch (err) {
    return handleCollectionError(
      err,
      "POST /api/collection",
      "Não foi possível salvar a obra na sua Coleção agora."
    );
  }
}

/**
 * `DELETE /api/collection`:
 * remove imediatamente uma obra da Coleção pessoal (`collection_items`) sem interferir na Moral.
 */
export async function DELETE(request: Request) {
  try {
    const service = createProductionMoralService();
    if (!service) {
      return NextResponse.json(
        {
          ok: false,
          error: "SUPABASE_NOT_CONFIGURED",
          message: "Coleção indisponível neste ambiente.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const url = new URL(request.url);
    let artworkId = url.searchParams.get("artwork_id") ?? "";
    if (!artworkId) {
      const body = (await request.json().catch(() => null)) as {
        artwork_id?: string;
      } | null;
      artworkId = typeof body?.artwork_id === "string" ? body.artwork_id : "";
    }

    const cookieStore = await cookies();
    const token = cookieStore.get(ISKRA_PARTICIPANT_COOKIE_NAME)?.value ?? null;

    const result = await service.removeFromCollection({
      artworkIdentifier: artworkId,
      sessionCookieToken: token,
      headers: request.headers,
    });

    revalidatePath("/colecao");

    return NextResponse.json(
      {
        ok: true,
        in_collection: result.in_collection,
        artwork_id: result.artwork_id,
      },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    return handleCollectionError(
      err,
      "DELETE /api/collection",
      "Não foi possível remover a obra da sua Coleção agora."
    );
  }
}
