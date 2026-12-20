import * as React from "react";
import type { Metadata } from "next";
import { cookies } from "next/headers";
import { connection } from "next/server";
import { SiteShell } from "@/components/layout";
import { DominioClient } from "@/components/dominio/DominioClient";
import {
  getSaoPauloSeasonMonth,
  listRecentSeasonMonths,
} from "@/lib/dominio/season";
import {
  ISKRA_VISITOR_COOKIE_NAME,
  isValidVisitorCookieValue,
} from "@/lib/dominio/session";
import { listPublicNeighborhoods } from "@/services/circulation.service";
import {
  buildEmptyPreviewDominioOverview,
  createProductionDominioService,
} from "@/services/dominio.service";

export const metadata: Metadata = {
  title: "DOMÍNIO",
  description:
    "Mapa territorial em 2 camadas (Brasil e Bairros), ranking mensal, influência geral, EXPANSÃO e Névoa de Guerra da ISKRA.",
};

async function DominioPageContent() {
  await connection();
  const currentMonth = getSaoPauloSeasonMonth();
  const recentMonths = listRecentSeasonMonths(6);
  const service = createProductionDominioService();
  const { neighborhoods } = await listPublicNeighborhoods();

  if (!service) {
    const previewOverview = buildEmptyPreviewDominioOverview({
      month: currentMonth,
      scope: "br",
    });
    return (
      <DominioClient
        initialOverview={previewOverview}
        initialPassport={{
          month: currentMonth,
          unlocked_state_codes: [],
          unlocked_neighborhood_ids: [],
          states_unlocked_count: 0,
          total_states: 27,
          neighborhoods_unlocked_count: 0,
          source: "preview",
        }}
        availableMonths={recentMonths}
        neighborhoods={neighborhoods}
      />
    );
  }

  const cookieStore = await cookies();
  const rawCookie = cookieStore.get(ISKRA_VISITOR_COOKIE_NAME)?.value;
  const validCookie = isValidVisitorCookieValue(rawCookie) ? rawCookie : null;

  const [overview, passport] = await Promise.all([
    service.getDominioOverview({ month: currentMonth, scope: "br" }),
    service.getVisitorPassport({
      visitorCookieValue: validCookie,
      month: currentMonth,
    }),
  ]);

  return (
    <DominioClient
      initialOverview={overview}
      initialPassport={passport}
      availableMonths={recentMonths}
      neighborhoods={neighborhoods}
    />
  );
}

export default function DominioPage() {
  return (
    <SiteShell>
      <React.Suspense
        fallback={
          <div className="mx-auto w-full max-w-[1440px] px-5 py-12 sm:px-8 lg:px-12">
            <div className="h-[65vh] animate-pulse rounded-2xl bg-[#111113]" />
          </div>
        }
      >
        <DominioPageContent />
      </React.Suspense>
    </SiteShell>
  );
}
