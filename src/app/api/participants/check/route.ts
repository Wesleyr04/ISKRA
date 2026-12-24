import { NextResponse } from "next/server";
import { participantCheckQuerySchema } from "@/domain/schemas/circulation.schema";
import {
  deriveParticipantAccentColor,
  normalizeVulgo,
} from "@/lib/circulation/vulgo";
import { getServerSupabaseEnv } from "@/lib/env";
import { PREVIEW_PUBLIC_ARTWORKS } from "@/repositories/memory/in-memory-circulation.repository";
import {
  CirculationServiceError,
  createProductionCirculationService,
} from "@/services/circulation.service";

export async function GET(request: Request) {
  const { searchParams } = new URL(request.url);
  const parsed = participantCheckQuerySchema.safeParse({
    vulgo: searchParams.get("vulgo") ?? "",
  });

  if (!parsed.success) {
    return NextResponse.json(
      {
        error: "INVALID_VULGO",
        message: parsed.error.issues[0]?.message ?? "Vulgo inválido.",
      },
      { status: 400, headers: { "Cache-Control": "no-store" } }
    );
  }

  try {
    const service = createProductionCirculationService();

    // Se o Supabase ainda não estiver configurado em .env.local, normaliza e informa estado de prévia sem reservar
    if (!service) {
      const { displayVulgo, vulgoSlug } = normalizeVulgo(parsed.data.vulgo);
      if (vulgoSlug.length < 2) {
        return NextResponse.json(
          {
            error: "INVALID_VULGO",
            message: "O vulgo precisa ter ao menos 2 caracteres alfanuméricos.",
          },
          { status: 400, headers: { "Cache-Control": "no-store" } }
        );
      }

      const previewCount = PREVIEW_PUBLIC_ARTWORKS.filter(
        (a) => a.participant.vulgo_slug === vulgoSlug
      ).length;
      const existsInPreview = previewCount > 0;

      return NextResponse.json(
        {
          display_vulgo: displayVulgo,
          vulgo_slug: vulgoSlug,
          available: !existsInPreview,
          restricted: false,
          artworks_today_count: 0,
          max_artworks_per_day:
            getServerSupabaseEnv().maxArtworksPerParticipantPerDay,
          suggested_accent_color: deriveParticipantAccentColor(vulgoSlug),
          source: "preview",
        },
        { status: 200, headers: { "Cache-Control": "no-store" } }
      );
    }

    const result = await service.checkVulgoAvailability(parsed.data.vulgo);
    return NextResponse.json(
      { ...result, source: "supabase" },
      { status: 200, headers: { "Cache-Control": "no-store" } }
    );
  } catch (err) {
    if (err instanceof CirculationServiceError) {
      if (err.status >= 500) {
        console.error("[ISKRA:GET /api/participants/check]", {
          code: err.code,
          status: err.status,
          message: err.message,
        });
        return NextResponse.json(
          {
            error: "INTERNAL_ERROR",
            message:
              "Não foi possível verificar a disponibilidade do vulgo agora. Tente novamente em instantes.",
          },
          { status: err.status, headers: { "Cache-Control": "no-store" } }
        );
      }
      return NextResponse.json(
        { error: err.code, message: err.message },
        { status: err.status, headers: { "Cache-Control": "no-store" } }
      );
    }
    console.error("[ISKRA:GET /api/participants/check] unexpected", {
      error_name: err instanceof Error ? err.name : "UnknownError",
      error_message: err instanceof Error ? err.message : String(err),
    });
    return NextResponse.json(
      {
        error: "INTERNAL_ERROR",
        message:
          "Não foi possível verificar a disponibilidade do vulgo agora. Tente novamente em instantes.",
      },
      { status: 500, headers: { "Cache-Control": "no-store" } }
    );
  }
}
