import * as React from "react";
import type { Metadata } from "next";
import { cookies } from "next/headers";
import { notFound } from "next/navigation";
import { connection } from "next/server";
import { SiteShell } from "@/components/layout";
import { ArtworkDetailView } from "@/components/circulation/ArtworkDetailView";
import {
  EMPTY_ARTWORK_SPARK_SUMMARY,
  type SparkLevel,
} from "@/domain/types/sparks";
import { getServerSupabaseEnv } from "@/lib/env";
import {
  ISKRA_SPARK_PASS_COOKIE_NAME,
  verifySparkPassToken,
} from "@/lib/sparks/token";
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

  let canSpark = false;
  let viewerSparkLevel: SparkLevel = 0;

  const env = getServerSupabaseEnv();
  if (env.sessionHmacSecret) {
    const cookieStore = await cookies();
    const rawPass = cookieStore.get(ISKRA_SPARK_PASS_COOKIE_NAME)?.value;
    const verified = verifySparkPassToken(rawPass, env.sessionHmacSecret);
    if (verified && verified.artwork_id === artwork.id) {
      canSpark = true;
      const adminClient = createSupabaseAdminClient();
      if (adminClient) {
        const sparksRepo = new SupabaseSparksRepository(adminClient);
        viewerSparkLevel = await sparksRepo
          .getVisitorSparkLevel({
            artworkId: artwork.id,
            visitorHash: verified.visitor_hash,
          })
          .catch(() => 0 as SparkLevel);
      }
    }
  }

  return (
    <ArtworkDetailView
      artwork={artwork}
      initialSparkSummary={artwork.sparks ?? EMPTY_ARTWORK_SPARK_SUMMARY}
      initialCanSpark={canSpark}
      initialViewerSparkLevel={viewerSparkLevel}
    />
  );
}

/**
 * Rota `/obra/[slug]` (Seção 5.1):
 * REGRA ABSOLUTA — nunca gera pontuação para o DOMÍNIO.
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
