import * as React from "react";
import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { connection } from "next/server";
import { ArrowRight, MapPin } from "lucide-react";
import { SiteShell } from "@/components/layout";
import { formatArtworkLocation } from "@/lib/circulation/location-format";
import { getPublicParticipantMoralSafe } from "@/services/moral.service";
import { getPublicVulgoProfile } from "@/services/vulgo.service";

interface VulgoPageProps {
  params: Promise<{ vulgo_slug: string }>;
}

function formatArtworksCount(count: number): string {
  return count === 1 ? "1 obra publicada" : `${count} obras publicadas`;
}

function formatDominatedCount(count: number): string {
  return count === 1 ? "1 bairro dominado" : `${count} bairros dominados`;
}

export async function generateMetadata({
  params,
}: VulgoPageProps): Promise<Metadata> {
  const { vulgo_slug } = await params;
  try {
    const { profile } = await getPublicVulgoProfile(vulgo_slug);
    if (!profile) {
      return {
        title: "Vulgo não encontrado",
        description: "Perfil artístico não localizado no acervo do ISKRA.",
      };
    }

    return {
      title: `${profile.vulgo} · Vulgo`,
      description: `${formatArtworksCount(profile.artworksCount)} · ${formatDominatedCount(profile.dominatedNeighborhoodsCount)} no ISKRA.`,
    };
  } catch {
    return {
      title: "Vulgo",
      description: "Portfólio público de obras publicadas no ISKRA.",
    };
  }
}

async function VulgoProfileContent({
  paramsPromise,
}: {
  paramsPromise: Promise<{ vulgo_slug: string }>;
}) {
  await connection();
  const { vulgo_slug } = await paramsPromise;
  const [{ profile }, moralData] = await Promise.all([
    getPublicVulgoProfile(vulgo_slug),
    getPublicParticipantMoralSafe(vulgo_slug),
  ]);

  if (!profile) {
    notFound();
  }

  const newsreaderStyle: React.CSSProperties = {
    fontFamily:
      'var(--font-newsreader), var(--font-instrument-serif), Georgia, "Times New Roman", serif',
  };

  return (
    <div className="mx-auto w-full max-w-6xl px-5 py-8 md:px-8 md:py-12 space-y-10">
      <header className="space-y-4 border-b border-white/10 pb-8">
        <div className="flex flex-wrap items-center gap-3">
          <p className="font-mono text-[11px] tracking-[0.24em] text-[#ff4d2e] uppercase">
            ARTISTA · VULGO
          </p>
          <span className="inline-flex items-center gap-1.5 rounded-full border border-white/15 bg-[#141414] px-2.5 py-0.5 font-mono text-[11px] text-[#f4f1ea]/65">
            <span
              aria-hidden="true"
              className="size-2 rounded-full"
              style={{ backgroundColor: profile.accentColor }}
            />
            <span>@{profile.vulgoSlug}</span>
          </span>
        </div>

        <h1
          style={newsreaderStyle}
          className="text-4xl font-normal tracking-tight text-[#f4f1ea] sm:text-5xl md:text-6xl"
        >
          {profile.vulgo}
        </h1>

        {/* Linha de contadores reais no topo + Moral consolidada (Seção 8.8: sem pilares nem fórmula) */}
        <div className="flex flex-wrap items-center gap-x-4 gap-y-2">
          <p
            data-testid="vulgo-counters"
            className="font-mono text-xs tracking-[0.06em] text-[#f4f1ea]/75 tabular-nums sm:text-sm"
          >
            {formatArtworksCount(profile.artworksCount)} ·{" "}
            {formatDominatedCount(profile.dominatedNeighborhoodsCount)}
          </p>
          {moralData ? (
            <span
              data-testid="vulgo-moral-badge"
              className="inline-flex items-center rounded-sm border border-[#D0BD65]/40 bg-[#D0BD65]/10 px-2.5 py-0.5 font-mono text-xs font-medium tracking-[0.08em] text-[#D0BD65] tabular-nums"
            >
              Moral {moralData.moral}
            </span>
          ) : null}
        </div>

        {/* Bairros atualmente dominados no ciclo mensal */}
        {profile.dominatedNeighborhoods.length > 0 ? (
          <div
            aria-label="Bairros dominados no ciclo atual"
            className="flex flex-wrap items-center gap-2 pt-1"
          >
            {profile.dominatedNeighborhoods.map((nb) => (
              <Link
                key={nb.id}
                href="/dominio"
                className="inline-flex items-center gap-1.5 rounded-sm border border-[#ff4d2e]/35 bg-[#141414] px-2.5 py-1 font-mono text-[11px] text-[#f4f1ea]/85 transition-colors hover:border-[#ff4d2e] hover:text-white"
              >
                <MapPin
                  className="size-3 text-[#ff4d2e]"
                  aria-hidden="true"
                />
                <span>
                  {nb.name} · {nb.cityName}/{nb.stateCode}
                </span>
              </Link>
            ))}
          </div>
        ) : null}
      </header>

      {profile.artworks.length === 0 ? (
        <section
          aria-label="Nenhuma obra visível"
          className="border border-white/10 bg-[#141414]/60 p-8 md:p-10 space-y-3"
        >
          <p className="font-serif text-2xl text-[#f4f1ea]">
            Nenhuma obra publicada por este vulgo no momento.
          </p>
          <p className="max-w-md text-sm leading-relaxed text-[#f4f1ea]/55">
            Explore o catálogo geral para descobrir outras obras e artistas em
            circulação.
          </p>
          <div className="pt-2">
            <Link
              href="/obras"
              className="inline-flex items-center gap-2 font-mono text-xs tracking-[0.14em] text-[#ff4d2e] uppercase hover:underline"
            >
              <span>Explorar obras</span>
              <ArrowRight className="size-3.5" aria-hidden="true" />
            </Link>
          </div>
        </section>
      ) : (
        <section
          aria-label={`Obras de ${profile.vulgo}`}
          className="grid grid-cols-1 gap-6 sm:grid-cols-2 lg:grid-cols-3"
        >
          {profile.artworks.map((artwork) => {
            const cover = artwork.images[0];
            return (
              <article
                key={artwork.id}
                className="group flex flex-col overflow-hidden border border-white/10 bg-[#141414]/60 transition-colors hover:border-white/30"
              >
                <Link
                  href={`/obra/${artwork.slug}`}
                  className="relative block aspect-[4/5] w-full overflow-hidden bg-black"
                >
                  {cover ? (
                    // eslint-disable-next-line @next/next/no-img-element
                    <img
                      src={cover.url}
                      alt={artwork.title}
                      className="absolute inset-0 h-full w-full object-cover transition-transform duration-500 group-hover:scale-[1.03]"
                    />
                  ) : null}
                </Link>

                <div className="flex flex-1 flex-col justify-between gap-3.5 p-5">
                  <Link href={`/obra/${artwork.slug}`} className="block">
                    <h2
                      style={newsreaderStyle}
                      className="text-2xl leading-snug text-[#f4f1ea] transition-colors group-hover:text-white"
                    >
                      {artwork.title}
                    </h2>
                  </Link>

                  <div className="flex items-center justify-between gap-2 border-t border-white/[0.08] pt-3 font-mono text-[11px] text-[#f4f1ea]/55">
                    <span className="inline-flex min-w-0 items-center gap-1.5">
                      <MapPin className="size-3 shrink-0" aria-hidden="true" />
                      <span className="truncate">
                        {formatArtworkLocation({
                          neighborhoodName: artwork.neighborhood.name,
                          neighborhoodSlug: artwork.neighborhood.slug,
                          cityName: artwork.neighborhood.city_name,
                          stateCode: artwork.neighborhood.state_code,
                          includeState: true,
                        })}
                      </span>
                    </span>

                    <Link
                      href={`/obra/${artwork.slug}`}
                      className="shrink-0 text-[#f4f1ea]/85 hover:text-white hover:underline"
                    >
                      Ver →
                    </Link>
                  </div>
                </div>
              </article>
            );
          })}
        </section>
      )}
    </div>
  );
}

export default function VulgoPage({ params }: VulgoPageProps) {
  return (
    <SiteShell>
      <React.Suspense
        fallback={
          <div className="mx-auto w-full max-w-6xl px-5 py-12 md:px-8">
            <div className="h-72 animate-pulse border border-white/10 bg-[#141414]" />
          </div>
        }
      >
        <VulgoProfileContent paramsPromise={params} />
      </React.Suspense>
    </SiteShell>
  );
}
