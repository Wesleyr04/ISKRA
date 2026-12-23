import { revalidatePath } from "next/cache";
import { cookies } from "next/headers";
import { NextResponse } from "next/server";
import { extractTrustedClientIp } from "@/lib/circulation/network-hash";
import {
  buildSignedVisitorCookieOptions,
  ISKRA_STREET_PASS_COOKIE_NAME,
  ISKRA_VISITOR_COOKIE_NAME,
} from "@/lib/coins/street-pass";
import {
  CoinsServiceError,
  createProductionCoinsService,
} from "@/services/coins.service";

export async function GET(
  request: Request,
  context: { params: Promise<{ slug: string }> }
) {
  try {
    const service = createProductionCoinsService();
    if (!service) {
      return NextResponse.json(
        {
          ok: false,
          code: "SUPABASE_NOT_CONFIGURED",
          error: "Configuração do Supabase indisponível.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const { slug } = await context.params;
    const cookieStore = await cookies();
    const visitorCookieValue = cookieStore.get(ISKRA_VISITOR_COOKIE_NAME)?.value;
    const streetPassToken = cookieStore.get(ISKRA_STREET_PASS_COOKIE_NAME)?.value;

    const wallet = await service.getWalletStateForArtwork({
      identifier: slug,
      visitorCookieValue,
      streetPassToken,
      clientIp: extractTrustedClientIp(request.headers),
      userAgent: request.headers.get("user-agent") ?? "",
    });

    return NextResponse.json(
      { ok: true, ...wallet },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    if (err instanceof CoinsServiceError) {
      return NextResponse.json(
        { ok: false, code: err.code, error: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }

    return NextResponse.json(
      {
        ok: false,
        code: "WALLET_FETCH_FAILED",
        error: "Não foi possível consultar sua carteira do dia.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}

export async function POST(
  request: Request,
  context: { params: Promise<{ slug: string }> }
) {
  try {
    const service = createProductionCoinsService();
    if (!service) {
      return NextResponse.json(
        {
          ok: false,
          code: "SUPABASE_NOT_CONFIGURED",
          error: "Configuração do Supabase indisponível.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const { slug } = await context.params;
    const body = await request.json().catch(() => null);
    if (!body || typeof body !== "object" || Array.isArray(body)) {
      return NextResponse.json(
        {
          ok: false,
          code: "INVALID_JSON",
          error: "Corpo JSON inválido.",
        },
        { status: 400, headers: { "Cache-Control": "no-store" } }
      );
    }

    const cookieStore = await cookies();
    const visitorCookieValue = cookieStore.get(ISKRA_VISITOR_COOKIE_NAME)?.value;
    const streetPassToken = cookieStore.get(ISKRA_STREET_PASS_COOKIE_NAME)?.value;

    const { result, visitorCookieToSet } = await service.throwCoin({
      identifier: slug,
      rawBody: body,
      visitorCookieValue,
      streetPassToken,
      clientIp: extractTrustedClientIp(request.headers),
      userAgent: request.headers.get("user-agent") ?? "",
    });

    revalidatePath("/");
    revalidatePath("/obras");
    revalidatePath("/dominio");
    revalidatePath(`/obra/${result.slug}`);
    if (result.vulgoSlug) {
      revalidatePath(`/vulgo/${result.vulgoSlug}`);
    }

    const response = NextResponse.json(result, {
      status: 200,
      headers: { "Cache-Control": "no-store" },
    });

    if (visitorCookieToSet) {
      response.cookies.set(
        ISKRA_VISITOR_COOKIE_NAME,
        visitorCookieToSet,
        buildSignedVisitorCookieOptions()
      );
    }

    return response;
  } catch (err) {
    if (err instanceof CoinsServiceError) {
      return NextResponse.json(
        { ok: false, code: err.code, error: err.message, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }

    return NextResponse.json(
      {
        ok: false,
        code: "COIN_THROW_FAILED",
        error: "Não foi possível registrar sua moeda agora.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
