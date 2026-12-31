import * as React from "react";
import type { Metadata } from "next";
import { cookies } from "next/headers";
import { notFound } from "next/navigation";
import { connection } from "next/server";
import { SiteShell } from "@/components/layout";
import { ArtworkDetailView } from "@/components/circulation/ArtworkDetailView";
import type { ArtworkPinsStateDTO } from "@/domain/types/moral";
import { ISKRA_PARTICIPANT_COOKIE_NAME } from "@/lib/moral/participant-session";
import { getPublicArtworkBySlug } from "@/services/circulation.service";
import { createProductionMoralService } from "@/services/moral.service";

export const metadata: Metadata = {
  title: "Obra",
  description: "Visualização digital de obra em propagação no RUÍDO.",
};

async function ArtworkPageContent({
  paramsPromise,
}: {
  paramsPromise: Promise<{ slug: string }>;
}) {
  await connection();
  const [{ slug }, cookieStore] = await Promise.all([paramsPromise, cookies()]);
  const { artwork } = await getPublicArtworkBySlug(slug);

  if (!artwork) {
    notFound();
  }

  let initialPinsState: ArtworkPinsStateDTO | undefined;
  try {
    const moralService = createProductionMoralService();
    if (moralService) {
      const token = cookieStore.get(ISKRA_PARTICIPANT_COOKIE_NAME)?.value ?? null;
      initialPinsState = await moralService.getArtworkPinsState({
        artworkIdentifier: artwork.id,
        sessionCookieToken: token,
      });
    }
  } catch {
    initialPinsState = undefined;
  }

  return (
    <ArtworkDetailView
      artwork={artwork}
      initialPinsState={initialPinsState}
    />
  );
}

/**
 * Rota `/obra/[slug]` (Seção 5.1):
 * Visualização pública da obra. Jamais gera pontuação para o DOMÍNIO.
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
