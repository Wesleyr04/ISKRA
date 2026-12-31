import fs from "node:fs";
import path from "node:path";
import * as React from "react";
import Link from "next/link";
import { connection } from "next/server";
import { ArrowRight, MapPin } from "lucide-react";
import { HomeFeedShowcase } from "@/components/home/HomeFeedShowcase";
import { SiteShell } from "@/components/layout";
import { OrbitHero } from "@/components/ui/orbit-cards-hero";
import { listTopMoralArtworksForOrbit } from "@/services/circulation.service";
import { listFeedEntries } from "@/services/feed.service";

function resolveOptionalHeroWaterVideos(): {
  mp4?: string;
  webm?: string;
} {
  const videosDir = path.join(process.cwd(), "public", "videos");
  const mp4Path = path.join(videosDir, "ruido-hero-water.mp4");
  const webmPath = path.join(videosDir, "ruido-hero-water.webm");
  return {
    mp4: fs.existsSync(mp4Path) ? "/videos/ruido-hero-water.mp4" : undefined,
    webm: fs.existsSync(webmPath) ? "/videos/ruido-hero-water.webm" : undefined,
  };
}

async function HomeHeroSection() {
  await connection();
  const featuredArtworks = await listTopMoralArtworksForOrbit(3);
  const heroVideos = resolveOptionalHeroWaterVideos();

  return (
    <OrbitHero
      featuredArtworks={featuredArtworks}
      heroVideoMp4Src={heroVideos.mp4}
      heroVideoWebmSrc={heroVideos.webm}
    />
  );
}

async function HomeFeedSection() {
  await connection();
  const { entries, total } = await listFeedEntries(4);
  return <HomeFeedShowcase entries={entries} total={total} />;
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
              <p className="font-mono text-[11px] uppercase tracking-[0.22em] text-[#6FA3B8]">
                REGISTROS · EM PROPAGAÇÃO
              </p>
              <h2 className="mt-2 font-serif text-3xl font-normal text-[#f4f1ea] md:text-4xl">
                Acervo em fluxo
              </h2>
            </div>
            <Link
              href="/feed"
              className="hidden font-mono text-[11px] uppercase tracking-[0.18em] text-[#f4f1ea]/65 transition hover:text-[#94C5D8] sm:inline-block"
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
              <div className="mb-3 inline-flex items-center gap-2 font-mono text-[11px] uppercase tracking-[0.2em] text-[#6FA3B8]">
                <MapPin className="h-3.5 w-3.5" aria-hidden="true" />
                <span>Disputa Mensal</span>
              </div>
              <h2 className="font-serif text-2xl font-normal text-[#f4f1ea] md:text-3xl">
                DOMÍNIO: acompanhe o território
              </h2>
              <p className="mt-3 text-sm leading-relaxed text-[#f4f1ea]/60">
                A camada territorial do RUÍDO agora vive em seu próprio espaço.
                Abra o mapa para ver quais regiões estão ativas e como cada obra
                se propaga no mês.
              </p>
            </div>

            <Link
              href="/dominio"
              className="inline-flex shrink-0 items-center justify-center gap-2 rounded-none border border-[#6FA3B8] px-6 py-3 font-mono text-xs font-medium uppercase tracking-widest text-[#94C5D8] transition hover:bg-[#6FA3B8] hover:text-[#0c0c0c]"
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
