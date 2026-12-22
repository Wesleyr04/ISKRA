import * as React from "react";
import type { Metadata } from "next";
import { cookies } from "next/headers";
import { notFound } from "next/navigation";
import { connection } from "next/server";
import { SiteShell } from "@/components/layout";
import { ArtworkDetailView } from "@/components/circulation/ArtworkDetailView";
import { getServerSupabaseEnv } from "@/lib/env";
import {
  deriveIgnitionVisitorHash,
  ISKRA_VISITOR_COOKIE_NAME,
  isValidIgnitionVisitorCookie,
  resolveVisitorHashSalt,
} from "@/lib/sparks/visitor";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";
import { SupabaseSparksRepository } from "@/repositories/supabase/supabase-sparks.repository";
import { getPublicArtworkBySlug } from "@/services/circulation.service";

export const metadata: Metadata = {
  title: "Obra",
  description: "Visualização digital de obra publicada na ISKRA.",
};

async function ArtworkPageContent({
  paramsPromise,
}: {
  paramsPromise: Promise<{ slug: string }>;
}) {
  await connection();
  const { slug } = await paramsPromise;
  const { artwork } = await getPublicArtworkBySlug(slug);

  if (!artwork) {
    notFound();
  }

  let initialVisitorCount = 0;
  let initialSparksCount = artwork.sparks?.total_sparks ?? 0;
  let initialMoral = artwork.moral ?? initialSparksCount;
  let initialUniqueVisitors = artwork.sparks?.unique_visitors ?? 0;

  const adminClient = createSupabaseAdminClient();
  if (adminClient) {
    const env = getServerSupabaseEnv();
    const cookieStore = await cookies();
    const rawVisitorCookie = cookieStore.get(ISKRA_VISITOR_COOKIE_NAME)?.value;

    let visitorHash: string | null = null;
    if (isValidIgnitionVisitorCookie(rawVisitorCookie)) {
      try {
        const salt = resolveVisitorHashSalt(
          env.visitorSalt ?? env.sessionHmacSecret
        );
        visitorHash = deriveIgnitionVisitorHash(rawVisitorCookie, salt);
      } catch {
        visitorHash = null;
      }
    }

    const sparksRepo = new SupabaseSparksRepository(adminClient);
    const snapshot = await sparksRepo
      .getArtworkIgnitionSnapshot({
        artworkId: artwork.id,
        visitorHash,
      })
      .catch(() => null);

    if (snapshot) {
      initialVisitorCount = snapshot.visitorCount;
      initialSparksCount = Math.max(initialSparksCount, snapshot.sparksCount);
      initialMoral = Math.max(initialMoral, snapshot.moral);
      initialUniqueVisitors = Math.max(
        initialUniqueVisitors,
        snapshot.uniqueVisitors
      );
    }
  }

  return (
    <ArtworkDetailView
      artwork={artwork}
      initialVisitorCount={initialVisitorCount}
      initialSparksCount={initialSparksCount}
      initialMoral={initialMoral}
      initialUniqueVisitors={initialUniqueVisitors}
    />
  );
}

/**
 * Rota `/obra/[slug]` (Seção 5.1):
 * REGRA ABSOLUTA — a visualização simples nunca gera pontuação territorial no DOMÍNIO;
 * a ignição (Brasa Contida) persiste atomicamente via `/api/obras/[id]/spark`.
 */
export default function ObraPage({
  params,
}: {
  params: Promise<{ slug: string }>;
}) {
  return (
    <SiteShell>
      <React.Suspense
        fallback={
          <div className="mx-auto w-full max-w-[1280px] px-5 py-12 sm:px-8 lg:px-12">
            <div className="h-[60vh] animate-pulse rounded-2xl bg-[#111113]" />
          </div>
        }
      >
        <ArtworkPageContent paramsPromise={params} />
      </React.Suspense>
    </SiteShell>
  );
}
