import * as React from "react";
import type { Metadata } from "next";
import { connection } from "next/server";
import { SiteShell } from "@/components/layout";
import { CirculationHomeClient } from "@/components/circulation/CirculationHomeClient";
import {
  listPublicArtworks,
  listPublicMunicipalCities,
  listPublicNeighborhoods,
} from "@/services/circulation.service";

export const metadata: Metadata = {
  title: "Obras em Circulação",
  description:
    "Explore todas as obras em propagação no RUÍDO filtrando por estado, cidade, bairro ou pesquisando artistas pelo vulgo.",
};

async function ObrasCirculationContent() {
  await connection();
  const [artworksRes, neighborhoodsRes, municipalCities] = await Promise.all([
    listPublicArtworks({ limit: 48 }),
    listPublicNeighborhoods(),
    listPublicMunicipalCities(),
  ]);

  return (
    <CirculationHomeClient
      artworks={artworksRes.artworks}
      neighborhoods={neighborhoodsRes.neighborhoods}
      municipalCities={municipalCities}
      source={artworksRes.source}
    />
  );
}

export default function ObrasPage() {
  return (
    <SiteShell>
      <React.Suspense
        fallback={
          <div className="mx-auto w-full max-w-6xl px-5 py-12 md:px-8">
            <div className="h-64 animate-pulse border border-white/10 bg-white/[0.02]" />
          </div>
        }
      >
        <ObrasCirculationContent />
      </React.Suspense>
    </SiteShell>
  );
}
