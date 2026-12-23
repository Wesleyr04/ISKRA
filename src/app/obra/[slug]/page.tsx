import * as React from "react";
import type { Metadata } from "next";
import { cookies, headers } from "next/headers";
import { notFound } from "next/navigation";
import { connection } from "next/server";
import { SiteShell } from "@/components/layout";
import { ArtworkDetailView } from "@/components/circulation/ArtworkDetailView";
import {
  STREET_COIN_VALUES,
  type StreetCoinWalletDTO,
} from "@/domain/types/coins";
import { extractTrustedClientIp } from "@/lib/circulation/network-hash";
import {
  getSaoPauloDateString,
  ISKRA_STREET_PASS_COOKIE_NAME,
  ISKRA_VISITOR_COOKIE_NAME,
} from "@/lib/coins/street-pass";
import {
  createPreviewCoinsService,
  createProductionCoinsService,
} from "@/services/coins.service";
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

  const fallbackMoral = artwork.moral ?? artwork.sparks?.total_sparks ?? 0;
  let initialWallet: StreetCoinWalletDTO = {
    dayBrt: getSaoPauloDateString(),
    availableCoins: [...STREET_COIN_VALUES],
    usedCoins: [],
    thrownOnArtwork: null,
    hasStreetPass: false,
    moral: fallbackMoral,
  };

  try {
    const coinsService =
      createProductionCoinsService() ?? createPreviewCoinsService();
    const [cookieStore, reqHeaders] = await Promise.all([cookies(), headers()]);
    const visitorCookieValue = cookieStore.get(ISKRA_VISITOR_COOKIE_NAME)?.value;
    const streetPassToken = cookieStore.get(ISKRA_STREET_PASS_COOKIE_NAME)?.value;

    const walletState = await coinsService.getWalletStateForArtwork({
      identifier: artwork.id,
      visitorCookieValue,
      streetPassToken,
      clientIp: extractTrustedClientIp(reqHeaders),
      userAgent: reqHeaders.get("user-agent") ?? "",
    });

    initialWallet = {
      dayBrt: walletState.dayBrt,
      availableCoins: walletState.availableCoins,
      usedCoins: walletState.usedCoins,
      thrownOnArtwork: walletState.thrownOnArtwork,
      hasStreetPass: walletState.hasStreetPass,
      moral: Math.max(fallbackMoral, walletState.moral),
    };
  } catch {
    // Mantém leitura degradada segura (bloqueada sem passe de rua)
  }

  return (
    <ArtworkDetailView
      artwork={artwork}
      initialWallet={initialWallet}
    />
  );
}

/**
 * Rota `/obra/[slug]`:
 * Visualização pública da obra. O arremesso de moedas (`4 · 3 · 2 · 1`) só libera
 * quando o visitante chega pelo QR físico (`/q/[code]`) com cookie de passe de rua.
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
