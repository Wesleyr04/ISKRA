import * as React from "react";
import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { connection } from "next/server";
import { MapPin, Plus } from "lucide-react";
import { SiteShell } from "@/components/layout";
import { getPublicParticipantBySlug } from "@/services/circulation.service";

export const metadata: Metadata = {
  title: "Vulgo",
  description: "Obras publicadas por participante na ISKRA.",
};

async function VulgoProfileContent({
  paramsPromise,
}: {
  paramsPromise: Promise<{ vulgo_slug: string }>;
}) {
  await connection();
  const { vulgo_slug } = await paramsPromise;
  const { profile } = await getPublicParticipantBySlug(vulgo_slug);

  if (!profile) {
    notFound();
  }

  const territories = Array.from(
    new Set(
      profile.artworks.map(
        (a) =>
          `${a.neighborhood.name} · ${a.neighborhood.city_name}/${a.neighborhood.state_code}`
      )
    )
  );

  return (
    <div className="mx-auto w-full max-w-[1440px] px-5 py-8 sm:px-8 lg:px-12 lg:py-12 space-y-10">
      <header className="flex flex-col gap-6 border-b border-white/[0.08] pb-8 sm:flex-row sm:items-end sm:justify-between">
        <div className="space-y-3">
          <div className="inline-flex items-center gap-2 rounded-full border border-white/15 bg-[#111113] px-3 py-1 font-mono text-xs text-[#8E8E93]">
            <span
              aria-hidden="true"
              className="size-2.5 rounded-full"
              style={{ backgroundColor: profile.accent_color }}
            />
            <span>@{profile.vulgo_slug}</span>
          </div>

          <h1 className="font-serif text-4xl tracking-tight text-[#F5F5F7] sm:text-5xl">
            {profile.vulgo}
          </h1>

          <p className="font-mono text-xs text-[#8E8E93]">
            {profile.artworks.length}{" "}
            {profile.artworks.length === 1
              ? "obra publicada"
              : "obras publicadas"}
            {territories.length > 0 ? ` · ${territories.join(" • ")}` : ""}
          </p>
        </div>

        <Link
          href="/enviar"
          className="inline-flex items-center gap-2 self-start rounded-full border border-white/20 bg-[#111113] px-4 py-2.5 font-mono text-xs text-[#F5F5F7] uppercase transition-colors hover:border-white sm:self-auto"
        >
          <Plus className="size-3.5" aria-hidden="true" />
          <span>Publicar nova obra</span>
        </Link>
      </header>

      {profile.artworks.length === 0 ? (
        <p className="text-sm text-[#8E8E93]">
          Nenhuma obra publicada por este vulgo no momento.
        </p>
      ) : (
        <section
          aria-label={`Obras de ${profile.vulgo}`}
          className="grid gap-6 sm:grid-cols-2 lg:grid-cols-3"
        >
          {profile.artworks.map((artwork) => {
            const cover = artwork.images[0];
            return (
              <article
                key={artwork.id}
                className="group overflow-hidden rounded-2xl border border-white/[0.08] bg-[#111113] transition-colors hover:border-white/25"
              >
                <Link
                  href={`/obra/${artwork.slug}`}
                  className="block aspect-[4/5] overflow-hidden bg-black"
                >
                  {cover ? (
                    // eslint-disable-next-line @next/next/no-img-element
                    <img
                      src={cover.url}
                      alt={artwork.title}
                      className="h-full w-full object-cover transition-transform duration-500 group-hover:scale-[1.02]"
                    />
                  ) : null}
                </Link>

                <div className="space-y-3 p-5">
                  <Link href={`/obra/${artwork.slug}`} className="block">
                    <h2 className="font-serif text-2xl text-[#F5F5F7] group-hover:text-white">
                      {artwork.title}
                    </h2>
                  </Link>
                  <p className="inline-flex items-center gap-1.5 font-mono text-[11px] text-[#8E8E93]">
                    <MapPin className="size-3 shrink-0" aria-hidden="true" />
                    <span>
                      {artwork.neighborhood.name} ·{" "}
                      {artwork.neighborhood.city_name} /{" "}
                      {artwork.neighborhood.state_code}
                    </span>
                  </p>
                </div>
              </article>
            );
          })}
        </section>
      )}
    </div>
  );
}

export default function VulgoPage({
  params,
}: {
  params: Promise<{ vulgo_slug: string }>;
}) {
  return (
    <SiteShell>
      <React.Suspense
        fallback={
          <div className="mx-auto w-full max-w-[1440px] px-5 py-12 sm:px-8 lg:px-12">
            <div className="h-72 animate-pulse rounded-2xl bg-[#111113]" />
          </div>
        }
      >
        <VulgoProfileContent paramsPromise={params} />
      </React.Suspense>
    </SiteShell>
  );
}
