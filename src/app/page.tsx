import * as React from "react";
import { connection } from "next/server";
import { SiteShell } from "@/components/layout";
import { CirculationHomeClient } from "@/components/circulation/CirculationHomeClient";
import {
  listPublicArtworks,
  listPublicMunicipalCities,
  listPublicNeighborhoods,
} from "@/services/circulation.service";

async function HomeCirculationContent() {
  await connection();
  const [artworksRes, neighborhoodsRes, municipalCities] = await Promise.all([
    listPublicArtworks({ limit: 36 }),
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

export default function HomePage() {
  return (
    <SiteShell>
      <React.Suspense
        fallback={
          <div className="mx-auto w-full max-w-[1440px] px-5 py-12 sm:px-8 lg:px-12">
            <div className="h-64 animate-pulse rounded-2xl bg-[#111113]" />
          </div>
        }
      >
        <HomeCirculationContent />
      </React.Suspense>
    </SiteShell>
  );
}
