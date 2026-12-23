import { cookies } from "next/headers";
import { NextResponse } from "next/server";
import { extractTrustedClientIp } from "@/lib/circulation/network-hash";
import {
  buildVisitorCookieOptions,
  computeVisitorSessionHash,
  generateVisitorCookieValue,
  ISKRA_VISITOR_COOKIE_NAME,
  isValidVisitorCookieValue,
} from "@/lib/dominio/session";
import { getServerSupabaseEnv } from "@/lib/env";
import {
  buildStreetPassCookieOptions,
  ISKRA_STREET_PASS_COOKIE_NAME,
  signStreetPassToken,
} from "@/lib/coins/street-pass";
import {
  buildSparkPassCookieOptions,
  ISKRA_SPARK_PASS_COOKIE_NAME,
  signSparkPassToken,
} from "@/lib/sparks/token";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";
import {
  createProductionDominioService,
  DominioServiceError,
} from "@/services/dominio.service";

/**
 * Regra absoluta da Seção 5.2: requisições `HEAD` NUNCA executam contabilização.
 */
export async function HEAD() {
  return new NextResponse(null, {
    status: 204,
    headers: { "Cache-Control": "no-store" },
  });
}

export async function POST(
  request: Request,
  context: { params: Promise<{ code: string }> }
) {
  try {
    const service = createProductionDominioService();
    if (!service) {
      return NextResponse.json(
        {
          error: "SUPABASE_NOT_CONFIGURED",
          message:
            "Configuração do Supabase indisponível para contabilização de QR Code.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const { code } = await context.params;
    const body = await request.json().catch(() => null);
    if (!body || typeof body !== "object") {
      return NextResponse.json(
        { error: "INVALID_JSON", message: "Corpo JSON inválido." },
        { status: 400, headers: { "Cache-Control": "no-store" } }
      );
    }

    const cookieStore = await cookies();
    const existingCookie = cookieStore.get(ISKRA_VISITOR_COOKIE_NAME)?.value;
    const hasValidCookie = isValidVisitorCookieValue(existingCookie);
    const visitorCookieValue = hasValidCookie
      ? existingCookie
      : generateVisitorCookieValue();

    const clientIp = extractTrustedClientIp(request.headers);

    const result = await service.processQrInteraction({
      qrCode: code,
      method: request.method,
      headers: request.headers,
      clientIp,
      visitorCookieValue,
      rawBody: body,
    });

    const response = NextResponse.json(result, {
      status: result.operation_status === "not_found" ? 404 : 200,
      headers: { "Cache-Control": "no-store" },
    });

    if (!hasValidCookie) {
      response.cookies.set(
        ISKRA_VISITOR_COOKIE_NAME,
        visitorCookieValue,
        buildVisitorCookieOptions()
      );
    }

    // Emite passe HMAC curto (HttpOnly, SameSite=Lax, Secure) liberando a Faísca ISKRA
    // para qualquer scan humano válido via QR Code (com ou sem GPS).
    const isValidHumanQrScan =
      result.operation_status === "counted" ||
      result.operation_status === "duplicate" ||
      result.operation_status === "cap_reached";

    if (isValidHumanQrScan) {
      const env = getServerSupabaseEnv();
      const target = await service.getQrTargetPreview(code).catch(() => null);
      if (env.sessionHmacSecret && target?.artwork?.id) {
        const visitorHash = computeVisitorSessionHash(
          visitorCookieValue,
          env.sessionHmacSecret
        );

        let qrScanId: string | null = null;
        const adminClient = createSupabaseAdminClient();
        if (adminClient) {
          const { data: latestScan } = await adminClient
            .from("qr_scans")
            .select("id")
            .eq("artwork_id", target.artwork.id)
            .eq("session_hash", visitorHash)
            .order("created_at", { ascending: false })
            .limit(1)
            .maybeSingle();
          qrScanId = (latestScan as { id?: string } | null)?.id ?? null;
        }

        const sparkToken = signSparkPassToken(
          {
            artwork_id: target.artwork.id,
            qr_scan_id: qrScanId,
            visitor_hash: visitorHash,
            has_gps_verified: result.location_scope !== "general",
            location_scope: result.location_scope,
          },
          env.sessionHmacSecret
        );

        response.cookies.set(
          ISKRA_SPARK_PASS_COOKIE_NAME,
          sparkToken,
          buildSparkPassCookieOptions()
        );

        const streetPassToken = signStreetPassToken(
          {
            artwork_id: target.artwork.id,
            slug: target.artwork.slug,
            visitor_id: visitorCookieValue,
          },
          env.sessionHmacSecret
        );
        response.cookies.set(
          ISKRA_STREET_PASS_COOKIE_NAME,
          streetPassToken,
          buildStreetPassCookieOptions()
        );
      }
    }

    return response;
  } catch (err) {
    if (err instanceof DominioServiceError) {
      const headers: Record<string, string> = { "Cache-Control": "no-store" };
      if (err.retryAfterSeconds) {
        headers["Retry-After"] = String(err.retryAfterSeconds);
      }
      return NextResponse.json(
        { error: err.code, message: err.message },
        { status: err.status, headers }
      );
    }

    return NextResponse.json(
      {
        error: "QR_INTERACTION_FAILED",
        message: "Não foi possível registrar a interação do QR Code.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
