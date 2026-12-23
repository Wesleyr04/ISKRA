import { cookies } from "next/headers";
import { NextResponse } from "next/server";
import {
  buildSignedVisitorCookieOptions,
  buildStreetPassCookieOptions,
  ISKRA_STREET_PASS_COOKIE_NAME,
  ISKRA_VISITOR_COOKIE_NAME,
} from "@/lib/coins/street-pass";
import {
  CoinsServiceError,
  createPreviewCoinsService,
  createProductionCoinsService,
} from "@/services/coins.service";

/**
 * Requisições HEAD (ex.: previews de mensageiros/bots) nunca emitem passe de rua.
 */
export async function HEAD() {
  return new NextResponse(null, {
    status: 204,
    headers: { "Cache-Control": "no-store" },
  });
}

/**
 * Rota de entrada física do QR Code (`GET /q/[code]`):
 * 1. Valida o token da obra publicada no servidor;
 * 2. Emite cookie `HttpOnly`, `SameSite=Lax`, `Secure` (em produção), assinado por HMAC
 *    (30 min) autorizando o arremesso de moeda EXCLUSIVAMENTE para aquela obra;
 * 3. Executa redirect `302` imediato para a URL limpa `/obra/[slug]` (sem `?qr=`).
 */
export async function GET(
  request: Request,
  context: { params: Promise<{ code: string }> }
) {
  try {
    const { code } = await context.params;
    const service =
      createProductionCoinsService() ?? createPreviewCoinsService();

    const cookieStore = await cookies();
    const rawVisitorCookie = cookieStore.get(ISKRA_VISITOR_COOKIE_NAME)?.value;

    const issued = await service.issueStreetPassForQrCode({
      qrCode: code,
      visitorCookieValue: rawVisitorCookie,
    });

    const destination = new URL(`/obra/${issued.slug}`, request.url);
    const response = NextResponse.redirect(destination, {
      status: 302,
      headers: { "Cache-Control": "no-store" },
    });

    if (issued.visitorCookieToSet) {
      response.cookies.set(
        ISKRA_VISITOR_COOKIE_NAME,
        issued.visitorCookieToSet,
        buildSignedVisitorCookieOptions()
      );
    }

    response.cookies.set(
      ISKRA_STREET_PASS_COOKIE_NAME,
      issued.streetPassToken,
      buildStreetPassCookieOptions()
    );

    return response;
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
        code: "QR_ENTRY_FAILED",
        error: "Não foi possível validar o QR Code desta obra.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
