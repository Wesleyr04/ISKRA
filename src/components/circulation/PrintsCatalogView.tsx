"use client";

import * as React from "react";
import Link from "next/link";
import { ArrowUpRight, MapPin } from "lucide-react";
import type { PublicArtworkDTO } from "@/domain/types/circulation";
import { formatArtworkLocation } from "@/lib/circulation/location-format";
import { resolveSafeVulgoSlug } from "@/lib/circulation/vulgo-slug";

export interface PrintsCatalogViewProps {
  prints: readonly PublicArtworkDTO[];
}

function formatPriceBRL(cents: number | null): string {
  if (cents === null) return "Sob consulta";
  return new Intl.NumberFormat("pt-BR", {
    style: "currency",
    currency: "BRL",
  }).format(cents / 100);
}

/**
 * Página pública `/prints` (Seção 10):
 * Dimensão complementar da ISKRA para obras com `print_available = true`.
 * Sem checkout nem gateway de pagamento nesta etapa.
 */
export function PrintsCatalogView({ prints }: PrintsCatalogViewProps) {
  return (
    <div className="mx-auto w-full max-w-[1440px] px-5 py-8 sm:px-8 lg:px-12 lg:py-12 space-y-10">
      <header className="max-w-2xl space-y-3 border-b border-white/[0.08] pb-7">
        <p className="font-mono text-[11px] tracking-[0.2em] text-[#D0BD65] uppercase">
          ISKRA · Prints Autorais
        </p>
        <h1 className="font-serif text-4xl tracking-tight text-[#F5F5F7] sm:text-5xl">
          Tiragens disponíveis
        </h1>
        <p className="text-sm leading-relaxed text-[#8E8E93]">
          A comercialização integra a ISKRA como extensão complementar da
          circulação artística. Apenas obras publicadas e habilitadas pela
          administração aparecem nesta seleção.
        </p>
      </header>

      {prints.length === 0 ? (
        <section
          aria-label="Nenhum print disponível"
          className="rounded-2xl border border-white/[0.08] bg-[#111113] p-10 text-center space-y-3"
        >
          <p className="font-serif text-2xl text-[#F5F5F7]">
            Nenhum print habilitado no momento
          </p>
          <p className="mx-auto max-w-md text-sm text-[#8E8E93]">
            Assim que novas tiragens forem liberadas pela curadoria no painel
            administrativo, elas aparecerão aqui com suas informações técnicas.
          </p>
          <div className="pt-2">
            <Link
              href="/"
              className="inline-flex items-center gap-1.5 rounded-full border border-white/20 px-4 py-2 font-mono text-xs text-[#F5F5F7] uppercase hover:border-white"
            >
              Explorar obras em circulação
            </Link>
          </div>
        </section>
      ) : (
        <section
          aria-label="Catálogo de prints disponíveis"
          className="grid gap-6 sm:grid-cols-2 lg:grid-cols-3"
        >
          {prints.map((artwork) => {
            const cover = artwork.images[0];
            const safeVulgoSlug = resolveSafeVulgoSlug(
              artwork.participant.vulgo_slug,
              artwork.participant.vulgo
            );
            return (
              <article
                key={artwork.id}
                className="flex flex-col overflow-hidden rounded-2xl border border-white/[0.08] bg-[#111113] transition-colors hover:border-white/25"
              >
                <Link
                  href={`/obra/${artwork.slug}`}
                  className="block overflow-hidden bg-black"
                >
                  {cover ? (
                    // eslint-disable-next-line @next/next/no-img-element
                    <img
                      src={cover.url}
                      alt={artwork.title}
                      className="aspect-[4/3] w-full object-cover"
                    />
                  ) : (
                    <div className="flex aspect-[4/3] items-center justify-center font-mono text-xs text-[#8E8E93]">
                      Sem imagem
                    </div>
                  )}
                </Link>

                <div className="flex flex-1 flex-col justify-between gap-4 p-5">
                  <div className="space-y-2.5">
                    <div className="flex items-center justify-between gap-2">
                      {safeVulgoSlug ? (
                        <Link
                          href={`/vulgo/${safeVulgoSlug}`}
                          className="inline-flex items-center gap-1.5 rounded-full border border-white/10 bg-[#141414] px-2.5 py-0.5 font-mono text-xs text-[#f4f1ea] transition-colors hover:border-[#ff4d2e]/60 hover:text-white"
                        >
                          <span
                            aria-hidden="true"
                            className="size-2 rounded-full"
                            style={{
                              backgroundColor: artwork.participant.accent_color,
                            }}
                          />
                          <span>{artwork.participant.vulgo}</span>
                        </Link>
                      ) : (
                        <span className="inline-flex items-center gap-1.5 font-mono text-xs text-[#F5F5F7]">
                          <span
                            aria-hidden="true"
                            className="size-2 rounded-full"
                            style={{
                              backgroundColor: artwork.participant.accent_color,
                            }}
                          />
                          <span>{artwork.participant.vulgo}</span>
                        </span>
                      )}

                      <span className="font-mono text-xs font-medium text-[#D0BD65]">
                        {formatPriceBRL(artwork.print?.price_cents ?? null)}
                      </span>
                    </div>

                    <h2 className="font-serif text-2xl leading-snug text-[#F5F5F7]">
                      <Link
                        href={`/obra/${artwork.slug}`}
                        className="hover:underline"
                      >
                        {artwork.title}
                      </Link>
                    </h2>

                    <p className="inline-flex items-center gap-1.5 font-mono text-[11px] text-[#8E8E93]">
                      <MapPin className="size-3" aria-hidden="true" />
                      <span>
                        {formatArtworkLocation({
                          neighborhoodName: artwork.neighborhood.name,
                          neighborhoodSlug: artwork.neighborhood.slug,
                          cityName: artwork.neighborhood.city_name,
                          stateCode: artwork.neighborhood.state_code,
                          includeState: true,
                        })}
                      </span>
                    </p>

                    {artwork.print?.info ? (
                      <p className="line-clamp-3 text-xs leading-relaxed text-[#8E8E93]">
                        {artwork.print.info}
                      </p>
                    ) : null}
                  </div>

                  <div className="border-t border-white/[0.06] pt-3">
                    <Link
                      href={`/obra/${artwork.slug}`}
                      className="inline-flex items-center gap-1.5 font-mono text-[11px] tracking-[0.12em] text-[#F5F5F7] uppercase hover:text-[#D0BD65]"
                    >
                      <span>Ver obra e detalhes do print</span>
                      <ArrowUpRight className="size-3.5" aria-hidden="true" />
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
