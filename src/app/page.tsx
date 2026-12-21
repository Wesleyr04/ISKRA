import * as React from "react";
import Link from "next/link";
import { connection } from "next/server";
import { ArrowRight, MapPin } from "lucide-react";
import { HomeDiarioCarousel } from "@/components/home/HomeDiarioCarousel";
import { SiteShell } from "@/components/layout";
import { OrbitHero } from "@/components/ui/orbit-cards-hero";
import { listTopMoralArtworksForOrbit } from "@/services/circulation.service";
import { listDiarioPosts } from "@/services/diario.service";

async function HomeHeroSection() {
  await connection();
  const featuredArtworks = await listTopMoralArtworksForOrbit(3);

  return <OrbitHero featuredArtworks={featuredArtworks} />;
}

async function HomeDiarioSection() {
  await connection();
  const { posts } = await listDiarioPosts(2);
  return <HomeDiarioCarousel posts={posts} />;
}

export default function HomePage() {
  return (
    <SiteShell>
      {/* 1. HERO ORBITAL 3D PROTAGONISTA — Intro contida + 4 rotas e Top 3 obras com mais moral */}
      <React.Suspense fallback={<OrbitHero />}>
        <HomeHeroSection />
      </React.Suspense>

      <div className="mx-auto max-w-6xl px-5 md:px-8">
        {/* 2. DIÁRIO / FEED — Fluxo lateralizado com Prints disponíveis e registros reais do Supabase */}
        <section id="diario" className="scroll-mt-20 py-12 md:py-20">
          <div className="mb-8 flex items-end justify-between md:mb-10">
            <div>
              <p className="font-mono text-[11px] uppercase tracking-[0.2em] text-white/40">
                Diário / Feed
              </p>
              <h2 className="mt-2 text-2xl font-light text-white md:text-3xl">
                Processos, vídeos e notas
              </h2>
            </div>
            <Link
              href="/explorar"
              className="hidden text-xs uppercase tracking-widest text-white/60 transition hover:text-white sm:inline-block"
            >
              Ver tudo →
            </Link>
          </div>

          <React.Suspense
            fallback={
              <div className="h-32 animate-pulse border border-white/10 bg-white/[0.02]" />
            }
          >
            <HomeDiarioSection />
          </React.Suspense>
        </section>

        <hr className="border-white/10" />

        {/* 3. ENTRADA PRO DOMÍNIO — Separado do resto, sem dominar a Home */}
        <section className="py-12 md:py-20">
          <div className="flex flex-col justify-between gap-8 border border-white/10 bg-white/[0.02] p-8 md:flex-row md:items-center md:p-12">
            <div className="max-w-lg">
              <div className="mb-3 inline-flex items-center gap-2 font-mono text-[11px] uppercase tracking-[0.2em] text-[#ff4d2e]">
                <MapPin className="h-3.5 w-3.5" aria-hidden="true" />
                <span>Disputa Mensal</span>
              </div>
              <h2 className="text-2xl font-light text-white md:text-3xl">
                DOMÍNIO: acompanhe o território
              </h2>
              <p className="mt-3 text-sm leading-relaxed text-white/60">
                A camada competitiva do Iskra agora vive em seu próprio espaço.
                Abra o mapa para ver quais regiões estão ativas e como cada obra
                soma presença no mês.
              </p>
            </div>

            <Link
              href="/dominio"
              className="inline-flex shrink-0 items-center justify-center gap-2 border border-[#ff4d2e] px-6 py-3 text-xs font-medium uppercase tracking-widest text-[#ff4d2e] transition hover:bg-[#ff4d2e] hover:text-white"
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
