import * as React from "react";
import Link from "next/link";
import { connection } from "next/server";
import { ArrowRight, MapPin } from "lucide-react";
import { HomeFeedShowcase } from "@/components/home/HomeFeedShowcase";
import { SiteShell } from "@/components/layout";
import { OrbitHero } from "@/components/ui/orbit-cards-hero";
import { getCurrentStaffSession } from "@/services/auth.service";
import { listTopMoralArtworksForOrbit } from "@/services/circulation.service";
import { listFeedEntries } from "@/services/feed.service";

async function HomeHeroSection() {
  await connection();
  const featuredArtworks = await listTopMoralArtworksForOrbit(3);

  return <OrbitHero featuredArtworks={featuredArtworks} />;
}

async function HomeFeedSection() {
  await connection();
  const [{ entries, total }, staffSession] = await Promise.all([
    listFeedEntries(4),
    getCurrentStaffSession(),
  ]);
  return (
    <HomeFeedShowcase
      entries={entries}
      total={total}
      isStaff={Boolean(staffSession.user)}
    />
  );
}

export default function HomePage() {
  return (
    <SiteShell>
      {/* 1. HERO ORBITAL 3D PROTAGONISTA — 3 rotas (Obras, Prints disponíveis, Domínio) + Top 3 obras */}
      <React.Suspense fallback={<OrbitHero />}>
        <HomeHeroSection />
      </React.Suspense>

      <div className="mx-auto max-w-6xl px-5 md:px-8">
        {/* 2. FEED / ACERVO EM FLUXO — Bloco chamariz de altura fixa lateralizada */}
        <section id="feed" className="scroll-mt-20 py-12 md:py-16">
          <div className="mb-6 flex items-end justify-between gap-4 md:mb-8">
            <div>
              <p className="font-mono text-[11px] uppercase tracking-[0.22em] text-[#d9483b]">
                FEED · ACERVO EM FLUXO
              </p>
              <h2 className="mt-2 font-serif text-3xl font-normal text-[#f4f1ea] md:text-4xl">
                Acervo em fluxo
              </h2>
            </div>
            <Link
              href="/feed"
              className="hidden font-mono text-[11px] uppercase tracking-[0.18em] text-[#f4f1ea]/65 transition hover:text-[#d9483b] sm:inline-block"
            >
              Abrir feed →
            </Link>
          </div>

          <React.Suspense
            fallback={
              <div className="h-[468px] animate-pulse border border-[#222222] bg-[#111111]" />
            }
          >
            <HomeFeedSection />
          </React.Suspense>
        </section>

        <hr className="border-[#222222]" />

        {/* 3. ENTRADA PRO DOMÍNIO — Separado do resto, sem dominar a Home */}
        <section className="py-12 md:py-20">
          <div className="flex flex-col justify-between gap-8 border border-[#222222] bg-[#111111] p-8 md:flex-row md:items-center md:p-12">
            <div className="max-w-lg">
              <div className="mb-3 inline-flex items-center gap-2 font-mono text-[11px] uppercase tracking-[0.2em] text-[#d9483b]">
                <MapPin className="h-3.5 w-3.5" aria-hidden="true" />
                <span>Disputa Mensal</span>
              </div>
              <h2 className="font-serif text-2xl font-normal text-[#f4f1ea] md:text-3xl">
                DOMÍNIO: acompanhe o território
              </h2>
              <p className="mt-3 text-sm leading-relaxed text-[#f4f1ea]/60">
                A camada competitiva do Iskra agora vive em seu próprio espaço.
                Abra o mapa para ver quais regiões estão ativas e como cada obra
                soma presença no mês.
              </p>
            </div>

            <Link
              href="/dominio"
              className="inline-flex shrink-0 items-center justify-center gap-2 rounded-none border border-[#d9483b] px-6 py-3 font-mono text-xs font-medium uppercase tracking-widest text-[#d9483b] transition hover:bg-[#d9483b] hover:text-white"
            >
              <span>Entrar no mapa</span>
              <ArrowRight className="h-3.5 w-3.5" aria-hidden="true" />
            </Link>
          </div>
        </section>
      </div>
    </SiteShell>
  );
}
