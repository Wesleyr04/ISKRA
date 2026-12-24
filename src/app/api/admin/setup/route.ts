import { revalidatePath } from "next/cache";
import { NextResponse } from "next/server";
import { extractTrustedClientIp } from "@/lib/circulation/network-hash";
import {
  AdminSetupServiceError,
  createProductionAdminSetupService,
} from "@/services/admin-setup.service";

/**
 * `POST /api/admin/setup` — Bootstrap único do primeiro administrador.
 * - Bloqueado com HTTP 404 quando `ISKRA_ADMIN_SETUP_SECRET` está ausente ou
 *   quando já existe ao menos 1 administrador ativo em `public.profiles`.
 * - Nunca vaza erros internos do Supabase/PostgREST nem loga senhas/segredos.
 */
export async function POST(request: Request) {
  try {
    const service = createProductionAdminSetupService();
    if (!service) {
      return NextResponse.json(
        { ok: false, error: "NOT_FOUND", message: "Recurso não encontrado." },
        { status: 404, headers: { "Cache-Control": "no-store" } }
      );
    }

    const body = await request.json().catch(() => null);
    if (!body || typeof body !== "object" || Array.isArray(body)) {
      return NextResponse.json(
        {
          ok: false,
          error: "INVALID_JSON",
          message: "Corpo JSON inválido.",
        },
        { status: 400, headers: { "Cache-Control": "no-store" } }
      );
    }

    const clientIp = extractTrustedClientIp(request.headers);
    const result = await service.executeBootstrap({
      rawBody: body,
      clientIp,
    });

    revalidatePath("/admin");
    revalidatePath("/admin/login");
    revalidatePath("/admin/setup");

    return NextResponse.json(result, {
      status: 201,
      headers: { "Cache-Control": "no-store" },
    });
  } catch (err) {
    if (err instanceof AdminSetupServiceError) {
      const headers: Record<string, string> = { "Cache-Control": "no-store" };
      if (err.retryAfterSeconds) {
        headers["Retry-After"] = String(err.retryAfterSeconds);
      }
      if (err.status >= 500) {
        return NextResponse.json(
          {
            ok: false,
            error: "ADMIN_SETUP_FAILED",
            message:
              "Não foi possível concluir a configuração agora. Tente novamente em instantes.",
          },
          { status: err.status, headers }
        );
      }
      return NextResponse.json(
        {
          ok: false,
          error: err.code,
          message: err.message,
          retry_after_seconds: err.retryAfterSeconds,
        },
        { status: err.status, headers }
      );
    }

    console.error("[ISKRA:POST /api/admin/setup] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
    });

    return NextResponse.json(
      {
        ok: false,
        error: "ADMIN_SETUP_FAILED",
        message:
          "Não foi possível concluir a configuração agora. Tente novamente em instantes.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
