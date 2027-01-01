import * as React from "react";
import type { Metadata } from "next";
import { connection } from "next/server";
import { SiteShell } from "@/components/layout";
import { SendArtworkForm } from "@/components/circulation/SendArtworkForm";
import {
  getArtworkPostPublishReceiptBySlug,
  listPublicMunicipalCities,
  listPublicNeighborhoods,
} from "@/services/circulation.service";
import { listPublicActiveQrTemplates } from "@/services/qr-templates.service";

export const metadata: Metadata = {
  title: "Enviar Obra",
  description:
    "Publique sua obra no RUÍDO com vulgo protegido por PIN, escolha o território e baixe seu QR Code permanente em PNG e SVG.",
};

async function SendArtworkContent({
  searchParamsPromise,
}: {
  searchParamsPromise: Promise<{ publicada?: string }>;
}) {
  await connection();
  const sp = await searchParamsPromise;
  const publishedSlug =
    typeof sp?.publicada === "string" ? sp.publicada.trim() : undefined;

  const [
    { source, neighborhoods },
    municipalCities,
    qrTemplates,
    initialSubmitted,
  ] = await Promise.all([
    listPublicNeighborhoods(),
    listPublicMunicipalCities(),
    listPublicActiveQrTemplates(),
    publishedSlug
      ? getArtworkPostPublishReceiptBySlug(publishedSlug)
      : Promise.resolve(null),
  ]);
  return (
    <SendArtworkForm
      neighborhoods={neighborhoods}
      municipalCities={municipalCities}
      qrTemplates={qrTemplates}
      storageSource={source}
      initialSubmitted={initialSubmitted}
      initialSubmittedSlug={publishedSlug ?? null}
    />
  );
}

export default function EnviarPage({
  searchParams,
}: {
  searchParams: Promise<{ publicada?: string }>;
}) {
  return (
    <SiteShell>
      <div className="mx-auto w-full max-w-[1280px] px-5 py-8 sm:px-8 lg:px-12 lg:py-12 space-y-8">
        <React.Suspense
          fallback={
            <div className="mx-auto h-96 max-w-2xl animate-pulse rounded-2xl bg-[#111113]" />
          }
        >
          <SendArtworkContent searchParamsPromise={searchParams} />
        </React.Suspense>
      </div>
    </SiteShell>
  );
}
