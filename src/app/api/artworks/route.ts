import { revalidatePath } from "next/cache";
import { NextResponse } from "next/server";
import {
  DAILY_ARTWORK_LIMIT_REACHED_CODE,
  listArtworksQuerySchema,
} from "@/domain/schemas/circulation.schema";
import { getServerSupabaseEnv } from "@/lib/env";
import { extractTrustedClientIp } from "@/lib/circulation/network-hash";
import {
  buildParticipantCookieOptions,
  ISKRA_PARTICIPANT_COOKIE_NAME,
} from "@/lib/moral/participant-session";
import { createProductionMoralService } from "@/services/moral.service";
import {
  resolvePublicSiteUrl,
  SiteUrlConfigurationError,
  tryResolvePublicSiteUrl,
} from "@/lib/site-url";
import {
  CirculationServiceError,
  createProductionCirculationService,
  listPublicArtworks,
} from "@/services/circulation.service";

export async function GET(request: Request) {
  const { searchParams } = new URL(request.url);
  const parsed = listArtworksQuerySchema.safeParse({
    state: searchParams.get("state") || undefined,
    city: searchParams.get("city") || undefined,
    neighborhood: searchParams.get("neighborhood") || undefined,
    vulgo: searchParams.get("vulgo") || undefined,
    limit: searchParams.get("limit") || undefined,
  });

  if (!parsed.success) {
    return NextResponse.json(
      {
        error: "INVALID_QUERY",
        message: parsed.error.issues[0]?.message ?? "Parâmetros de filtro inválidos.",
      },
      { status: 400, headers: { "Cache-Control": "no-store" } }
    );
  }

  try {
    const siteUrl = tryResolvePublicSiteUrl({
      headers: request.headers,
      requestUrl: request.url,
    });
    const result = await listPublicArtworks(parsed.data, siteUrl);
    return NextResponse.json(result, {
      status: 200,
      headers: { "Cache-Control": "no-store" },
    });
  } catch {
    return NextResponse.json(
      {
        error: "ARTWORKS_LIST_FAILED",
        message: "Não foi possível carregar as obras publicadas.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}

export async function POST(request: Request) {
  try {
    const siteUrl = resolvePublicSiteUrl({
      headers: request.headers,
      requestUrl: request.url,
    });
    const service = createProductionCirculationService({ siteUrl });
    if (!service) {
      return NextResponse.json(
        {
          error: "SUPABASE_NOT_CONFIGURED",
          message:
            "O projeto Supabase exclusivo da ISKRA ainda não foi configurado em .env.local. Publicação desabilitada com segurança.",
        },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    const body = await request.json().catch(() => null);
    if (!body || typeof body !== "object") {
      return NextResponse.json(
        { error: "INVALID_JSON", message: "Corpo JSON inválido." },
        { status: 400, headers: { "Cache-Control": "no-store" } }
      );
    }

    const clientIp = extractTrustedClientIp(request.headers);
    const created = await service.finalizeArtworkSubmission(body, clientIp);

    revalidatePath("/");
    revalidatePath("/obras");
    revalidatePath("/dominio");
    revalidatePath(`/obra/${created.slug}`);
    if (created.participant?.vulgo_slug) {
      revalidatePath(`/vulgo/${created.participant.vulgo_slug}`);
    }

    const response = NextResponse.json(created, {
      status: 201,
      headers: { "Cache-Control": "no-store" },
    });

    // Emite automaticamente a sessão HttpOnly do participante ao publicar obra
    // para que ele não precise redigitar vulgo/PIN ao alfinetar ou abrir /colecao
    if (created.participant?.vulgo_slug) {
      try {
        const moralService = createProductionMoralService();
        const token = moralService
          ? await moralService.issueSessionTokenByVulgoSlug(
              created.participant.vulgo_slug
            )
          : null;
        if (token) {
          response.cookies.set(
            ISKRA_PARTICIPANT_COOKIE_NAME,
            token,
            buildParticipantCookieOptions()
          );
        }
      } catch {
        // Nunca falhar a publicação por erro auxiliar de sessão
      }
    }

    return response;
  } catch (err) {
    if (err instanceof SiteUrlConfigurationError) {
      return NextResponse.json(
        { error: err.code, message: err.message },
        { status: 503, headers: { "Cache-Control": "no-store" } }
      );
    }

    if (err instanceof CirculationServiceError) {
      const headers: Record<string, string> = { "Cache-Control": "no-store" };
      if (err.retryAfterSeconds) {
        headers["Retry-After"] = String(err.retryAfterSeconds);
      }
      if (err.code === DAILY_ARTWORK_LIMIT_REACHED_CODE) {
        return NextResponse.json(
          {
            ok: false,
            code: DAILY_ARTWORK_LIMIT_REACHED_CODE,
            error: err.message,
            message: err.message,
            limit: getServerSupabaseEnv().maxArtworksPerParticipantPerDay,
          },
          { status: 429, headers }
        );
      }
      // Nunca expor mensagens técnicas internas para erros 5xx
      if (err.status >= 500) {
        console.error("[ISKRA:POST /api/artworks]", {
          code: err.code,
          status: err.status,
          message: err.message,
        });
        return NextResponse.json(
          {
            ok: false,
            code: "ARTWORK_CREATE_FAILED",
            error: "ARTWORK_CREATE_FAILED",
            message:
              "Não foi possível concluir a publicação agora. Tente novamente em instantes.",
          },
          { status: err.status, headers }
        );
      }
      return NextResponse.json(
        {
          ok: false,
          code: err.code,
          error: err.code,
          message: err.message,
          retry_after_seconds: err.retryAfterSeconds,
        },
        { status: err.status, headers }
      );
    }

    console.error("[ISKRA:POST /api/artworks] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
      error_message: err instanceof Error ? err.message : String(err),
    });

    return NextResponse.json(
      {
        ok: false,
        code: "ARTWORK_CREATE_FAILED",
        error: "ARTWORK_CREATE_FAILED",
        message:
          "Não foi possível concluir a publicação agora. Tente novamente em instantes.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
