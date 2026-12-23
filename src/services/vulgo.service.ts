import "server-only";
import {
  sanitizeVulgoSearchTerm,
  vulgoSearchQuerySchema,
  vulgoSlugParamSchema,
} from "@/domain/schemas/vulgo.schema";
import type {
  PublicVulgoProfileDTO,
  VulgoSearchResultDTO,
} from "@/domain/types/vulgo";
import { normalizeVulgo } from "@/lib/circulation/vulgo";
import { getSaoPauloSeasonMonth } from "@/lib/dominio/season";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";
import type { VulgoRepository } from "@/repositories/contracts/vulgo.repository";
import { PREVIEW_PUBLIC_ARTWORKS } from "@/repositories/memory/in-memory-circulation.repository";
import {
  InMemoryVulgoRepository,
  type InMemoryVulgoParticipantSeed,
} from "@/repositories/memory/in-memory-vulgo.repository";
import { SupabaseVulgoRepository } from "@/repositories/supabase/supabase-vulgo.repository";

export class VulgoServiceError extends Error {
  readonly status: number;
  readonly code: string;

  constructor(status: number, code: string, message: string) {
    super(message);
    this.status = status;
    this.code = code;
    this.name = "VulgoServiceError";
  }
}

export class VulgoService {
  constructor(private readonly repository: VulgoRepository) {}

  async searchPublicVulgos(params: {
    readonly rawQuery: string | null | undefined;
    readonly rawLimit?: string | number | null;
  }): Promise<VulgoSearchResultDTO[]> {
    const parsed = vulgoSearchQuerySchema.safeParse({
      q: params.rawQuery ?? "",
      limit: params.rawLimit ?? undefined,
    });

    if (!parsed.success) {
      throw new VulgoServiceError(
        400,
        "INVALID_SEARCH_QUERY",
        parsed.error.issues[0]?.message ?? "Termo de pesquisa inválido."
      );
    }

    const sanitizedQuery = sanitizeVulgoSearchTerm(parsed.data.q);
    const normalizedSlugQuery = normalizeVulgo(sanitizedQuery).vulgoSlug;

    if (sanitizedQuery.length === 0 && normalizedSlugQuery.length === 0) {
      return [];
    }

    return this.repository.searchPublicVulgos({
      sanitizedQuery,
      normalizedSlugQuery,
      limit: parsed.data.limit,
    });
  }

  async getPublicProfileBySlug(
    rawSlug: string,
    now = new Date()
  ): Promise<PublicVulgoProfileDTO | null> {
    const parsed = vulgoSlugParamSchema.safeParse(rawSlug);
    if (!parsed.success) return null;

    const normalizedSlug = normalizeVulgo(parsed.data).vulgoSlug;
    if (normalizedSlug.length < 2) return null;

    const seasonMonth = getSaoPauloSeasonMonth(now);
    return this.repository.findPublicProfileBySlug(normalizedSlug, seasonMonth);
  }
}

function createPreviewVulgoRepository(): InMemoryVulgoRepository {
  const seen = new Map<string, InMemoryVulgoParticipantSeed>();
  for (const art of PREVIEW_PUBLIC_ARTWORKS) {
    const slug = art.participant.vulgo_slug;
    if (!seen.has(slug)) {
      seen.set(slug, {
        id: `preview-${slug}`,
        vulgo: art.participant.vulgo,
        vulgo_slug: slug,
        accent_color: art.participant.accent_color,
        status: "active",
        created_at: art.created_at,
      });
    }
  }
  return new InMemoryVulgoRepository(
    Array.from(seen.values()),
    PREVIEW_PUBLIC_ARTWORKS
  );
}

export function createProductionVulgoService(options?: {
  readonly siteUrl?: string;
}): VulgoService {
  const adminClient = createSupabaseAdminClient();
  if (!adminClient) {
    return new VulgoService(createPreviewVulgoRepository());
  }
  return new VulgoService(
    new SupabaseVulgoRepository(adminClient, options?.siteUrl)
  );
}

export async function getPublicVulgoProfile(
  rawSlug: string
): Promise<{
  source: "supabase" | "preview";
  profile: PublicVulgoProfileDTO | null;
}> {
  const adminClient = createSupabaseAdminClient();
  const service = createProductionVulgoService();
  const profile = await service.getPublicProfileBySlug(rawSlug);
  return {
    source: adminClient ? "supabase" : "preview",
    profile,
  };
}
