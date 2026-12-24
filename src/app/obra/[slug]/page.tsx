import * as React from "react";
import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { connection } from "next/server";
import { SiteShell } from "@/components/layout";
import { ArtworkDetailView } from "@/components/circulation/ArtworkDetailView";
import { getPublicArtworkBySlug } from "@/services/circulation.service";
import { listPublicActiveQrTemplates } from "@/services/qr-templates.service";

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
  const [{ artwork }, qrTemplates] = await Promise.all([
    getPublicArtworkBySlug(slug),
    listPublicActiveQrTemplates(),
  ]);

  if (!artwork) {
    notFound();
  }

  return <ArtworkDetailView artwork={artwork} qrTemplates={qrTemplates} />;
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
