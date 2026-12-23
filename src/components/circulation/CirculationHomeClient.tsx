"use client";

import * as React from "react";
import Link from "next/link";
import { ArrowRight, MapPin, Plus, Volume2 } from "lucide-react";
import type { Neighborhood, PublicArtworkDTO } from "@/domain/types/circulation";
import { CityCombobox } from "@/components/ui/CityCombobox";
import { resolveSafeVulgoSlug } from "@/lib/circulation/vulgo-slug";
import { VulgoSearchBar } from "./VulgoSearchBar";

export interface HomeMunicipalCityOption {
  readonly state_code: string;
  readonly city_slug: string;
  readonly city_name: string;
}

export type HomeSortMode = "recent" | "most_sparks" | "trending";

export interface CirculationHomeClientProps {
  artworks: readonly PublicArtworkDTO[];
  neighborhoods: readonly Neighborhood[];
  municipalCities?: readonly HomeMunicipalCityOption[];
  source: "supabase" | "preview";
}

export function CirculationHomeClient({
  artworks,
  neighborhoods,
  municipalCities = [],
  source,
}: CirculationHomeClientProps) {
  const [stateFilter, setStateFilter] = React.useState("");
  const [cityFilter, setCityFilter] = React.useState("");
  const [neighborhoodFilter, setNeighborhoodFilter] = React.useState("");
  const [sortMode, setSortMode] = React.useState<HomeSortMode>("recent");

  const availableStates = React.useMemo(() => {
    const set = new Set<string>();
    for (const n of neighborhoods) set.add(n.state_code);
    for (const c of municipalCities) set.add(c.state_code);
    return Array.from(set).sort();
  }, [neighborhoods, municipalCities]);

  const availableCities = React.useMemo(() => {
    if (!stateFilter) return [];
    const map = new Map<string, string>();
    for (const n of neighborhoods) {
      if (n.state_code === stateFilter) {
        map.set(n.city_slug, n.city_name);
      }
    }
    for (const c of municipalCities) {
      if (c.state_code === stateFilter && !map.has(c.city_slug)) {
        map.set(c.city_slug, c.city_name);
      }
    }
    return Array.from(map.entries())
      .map(([city_slug, city_name]) => ({ city_slug, city_name }))
      .sort((a, b) => a.city_name.localeCompare(b.city_name, "pt-BR"));
  }, [neighborhoods, municipalCities, stateFilter]);

  const availableNeighborhoods = React.useMemo(() => {
    if (!stateFilter || !cityFilter) return [];
    return neighborhoods.filter(
      (n) => n.state_code === stateFilter && n.city_slug === cityFilter
    );
  }, [neighborhoods, stateFilter, cityFilter]);

  const filteredArtworks = React.useMemo(() => {
    const filtered = artworks.filter((art) => {
      if (stateFilter && art.neighborhood.state_code !== stateFilter) {
        return false;
      }
      if (cityFilter && art.neighborhood.city_slug !== cityFilter) {
        return false;
      }
      if (neighborhoodFilter && art.neighborhood.slug !== neighborhoodFilter) {
        return false;
      }
      return true;
    });

    if (sortMode === "most_sparks") {
      return [...filtered].sort((a, b) => {
        const moralA = Math.max(a.moral ?? 0, a.sparks?.total_sparks ?? 0);
        const moralB = Math.max(b.moral ?? 0, b.sparks?.total_sparks ?? 0);
        if (moralB !== moralA) return moralB - moralA;
        return Date.parse(b.created_at) - Date.parse(a.created_at);
      });
    }

    if (sortMode === "trending") {
      return [...filtered].sort((a, b) => {
        const recentDiff =
          (b.sparks?.recent_sparks ?? 0) - (a.sparks?.recent_sparks ?? 0);
        if (recentDiff !== 0) return recentDiff;
        const totalDiff =
          (b.sparks?.total_sparks ?? 0) - (a.sparks?.total_sparks ?? 0);
        if (totalDiff !== 0) return totalDiff;
        return Date.parse(b.created_at) - Date.parse(a.created_at);
      });
    }

    return filtered;
  }, [artworks, stateFilter, cityFilter, neighborhoodFilter, sortMode]);

  return (
    <div className="mx-auto w-full max-w-6xl px-5 py-6 md:px-8 md:py-12 space-y-5 md:space-y-8">
      {/* Abertura compacta para manter a 1ª linha de obras acima da dobra no mobile */}
      <section className="flex flex-col gap-3 border-b border-white/10 pb-5 md:flex-row md:items-end md:justify-between md:pb-7">
        <div className="max-w-2xl space-y-1.5 md:space-y-2.5">
          <p className="font-mono text-[10px] tracking-[0.22em] text-[#ff4d2e] uppercase md:text-[11px]">
            Circulação Artística · Brasil
          </p>
          <h1 className="text-2xl font-light leading-[1.12] tracking-tight text-white sm:text-4xl">
            Obras em circulação
          </h1>
          <p className="hidden text-sm leading-relaxed text-white/60 sm:block">
            Filtre por estado, cidade e bairro ou ordene pelas obras com mais
            moral acumulada na rua.
          </p>
        </div>

        <div className="hidden md:flex md:items-center md:gap-3">
          <Link
            href="/enviar"
            className="inline-flex items-center gap-2 bg-white px-5 py-2.5 text-xs font-medium tracking-widest text-black uppercase transition hover:bg-[#ff4d2e] hover:text-white"
          >
            <Plus className="size-3.5" aria-hidden="true" />
            <span>Publicar obra</span>
          </Link>
        </div>
      </section>

      {source === "preview" ? (
        <div className="rounded-sm border border-white/10 bg-white/[0.03] px-3.5 py-2 font-mono text-[11px] text-[#8E8E93]">
          Prévia local ativa (Supabase ainda não conectado em{" "}
          <code className="text-[#F5F5F7]">.env.local</code>).
        </div>
      ) : null}

      {/* Pesquisa editorial de artista por vulgo + filtros territoriais compactos */}
      <section
        aria-label="Filtrar obras por vulgo e território"
        className="space-y-3"
      >
        <VulgoSearchBar />

        <div className="grid grid-cols-2 gap-2 md:flex md:flex-wrap md:items-center md:gap-2.5">
          <select
            aria-label="Filtrar por estado"
            value={stateFilter}
            onChange={(e) => {
              setStateFilter(e.target.value);
              setCityFilter("");
              setNeighborhoodFilter("");
            }}
            className="h-10 w-full rounded-sm border border-white/10 bg-white/[0.03] px-2.5 font-mono text-xs text-[#f4f1ea] focus:border-white/40 focus:outline-none md:w-auto md:min-w-[155px]"
          >
            <option value="" className="bg-[#0c0c0c]">
              Todos os estados
            </option>
            {availableStates.map((uf) => (
              <option key={uf} value={uf} className="bg-[#0c0c0c]">
                {uf}
              </option>
            ))}
          </select>

          <CityCombobox
            ariaLabel="Filtrar por cidade"
            disabled={!stateFilter}
            placeholder="Todas as cidades"
            emptyOptionLabel="Todas as cidades"
            value={cityFilter}
            onChange={(nextCity) => {
              setCityFilter(nextCity);
              setNeighborhoodFilter("");
            }}
            options={availableCities.map((c) => ({
              value: c.city_slug,
              label: c.city_name,
            }))}
            className="w-full md:w-56"
            inputClassName="h-10 rounded-sm border-white/10 bg-white/[0.03] py-0 font-mono text-base sm:text-xs text-[#f4f1ea] focus:border-white/40"
          />

          <select
            aria-label="Filtrar por bairro"
            disabled={!cityFilter}
            value={neighborhoodFilter}
            onChange={(e) => setNeighborhoodFilter(e.target.value)}
            className="h-10 w-full rounded-sm border border-white/10 bg-white/[0.03] px-2.5 font-mono text-xs text-[#f4f1ea] disabled:cursor-not-allowed disabled:text-[#8E8E93] disabled:opacity-60 focus:border-white/40 focus:outline-none md:w-auto md:min-w-[160px]"
          >
            <option value="" className="bg-[#0c0c0c]">
              Todos os bairros
            </option>
            {availableNeighborhoods.map((nb) => (
              <option key={nb.id} value={nb.slug} className="bg-[#0c0c0c]">
                {nb.name}
              </option>
            ))}
          </select>

          <select
            id="home-sort-mode"
            aria-label="Ordenar obras"
            value={sortMode}
            onChange={(e) => setSortMode(e.target.value as HomeSortMode)}
            className="h-10 w-full rounded-sm border border-white/10 bg-white/[0.03] px-2.5 font-mono text-xs text-[#f4f1ea] focus:border-white/40 focus:outline-none md:ml-auto md:w-auto md:min-w-[155px]"
          >
            <option value="recent" className="bg-[#0c0c0c]">
              Ordenar: Recentes
            </option>
            <option value="most_sparks" className="bg-[#0c0c0c]">
              Ordenar: Mais moral
            </option>
            <option value="trending" className="bg-[#0c0c0c]">
              Ordenar: Em alta
            </option>
          </select>
        </div>

        <div className="flex flex-wrap items-center justify-between gap-2 pt-0.5">
          <Link
            href="/prints"
            className="inline-flex items-center gap-1.5 rounded-sm border border-white/15 bg-white/[0.03] px-3 py-1.5 font-mono text-[11px] tracking-[0.12em] text-[#f4f1ea]/85 uppercase transition hover:border-[#ff4d2e] hover:text-[#ff4d2e]"
          >
            <span>Prints à venda →</span>
          </Link>

          {stateFilter || cityFilter || neighborhoodFilter ? (
            <button
              type="button"
              onClick={() => {
                setStateFilter("");
                setCityFilter("");
                setNeighborhoodFilter("");
              }}
              className="font-mono text-[11px] text-white/60 underline underline-offset-4 hover:text-[#ff4d2e] cursor-pointer"
            >
              Limpar filtros
            </button>
          ) : null}
        </div>
      </section>

      {/* Grade de obras publicadas */}
      {filteredArtworks.length === 0 ? (
        <div className="rounded-2xl border border-white/[0.08] bg-[#111113] p-10 text-center space-y-3">
          <p className="font-serif text-2xl text-[#F5F5F7]">
            Ainda não há obras publicadas por aqui
          </p>
          <p className="mx-auto max-w-md text-sm text-[#8E8E93]">
            Quando um artista publicar uma obra nesta região, ela aparecerá
            neste espaço.
          </p>
          <div className="pt-2">
            <Link
              href="/enviar"
              className="inline-flex items-center gap-1.5 font-mono text-xs tracking-[0.12em] text-[#D0BD65] uppercase underline-offset-4 hover:underline"
            >
              <span>Publicar a primeira obra</span>
              <ArrowRight className="size-3.5" aria-hidden="true" />
            </Link>
          </div>
        </div>
      ) : (
        <section
          aria-label="Obras em circulação"
          className="grid gap-6 sm:grid-cols-2 lg:grid-cols-3"
        >
          {filteredArtworks.map((artwork) => {
            const cover = artwork.images[0];
            const safeVulgoSlug = resolveSafeVulgoSlug(
              artwork.participant.vulgo_slug,
              artwork.participant.vulgo
            );
            return (
              <article
                key={artwork.id}
                className="group flex flex-col overflow-hidden rounded-2xl border border-white/[0.08] bg-[#111113] transition-colors hover:border-white/25"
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
                      className="absolute inset-0 h-full w-full object-cover transition-transform duration-500 group-hover:scale-[1.02]"
                    />
                  ) : null}
                  {artwork.audio ? (
                    <span className="absolute right-3 bottom-3 inline-flex items-center gap-1 rounded-full bg-black/75 px-2.5 py-1 font-mono text-[10px] text-[#F5F5F7] backdrop-blur-sm">
                      <Volume2 className="size-3" aria-hidden="true" />
                      <span>Áudio</span>
                    </span>
                  ) : null}
                </Link>

                <div className="flex flex-1 flex-col justify-between gap-4 p-5">
                  <div className="space-y-2">
                    <div className="flex items-center justify-between gap-2">
                      {safeVulgoSlug ? (
                        <Link
                          href={`/vulgo/${safeVulgoSlug}`}
                          className="relative z-10 inline-flex items-center gap-1.5 rounded-full border border-white/10 bg-[#141414] px-2.5 py-0.5 font-mono text-xs text-[#f4f1ea] transition-colors hover:border-[#ff4d2e]/60 hover:text-white"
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

                      <span className="font-mono text-[10px] tracking-[0.12em] text-[#8E8E93] uppercase">
                        {artwork.neighborhood.state_code}
                      </span>
                    </div>

                    <Link href={`/obra/${artwork.slug}`} className="block">
                      <h2 className="font-serif text-2xl leading-snug text-[#F5F5F7] group-hover:text-white">
                        {artwork.title}
                      </h2>
                    </Link>

                    {artwork.print?.available ? (
                      <Link
                        href="/prints"
                        className="inline-flex items-center rounded-sm border border-white/15 bg-white/[0.03] px-2 py-0.5 font-mono text-[10px] tracking-[0.14em] text-[#f4f1ea]/80 uppercase transition hover:border-[#ff4d2e] hover:text-[#ff4d2e]"
                      >
                        Print disponível
                      </Link>
                    ) : null}
                  </div>

                  <div className="flex items-center justify-between gap-2 border-t border-white/[0.06] pt-3 font-mono text-[11px] text-[#8E8E93]">
                    <span className="inline-flex items-center gap-1 truncate">
                      <MapPin className="size-3 shrink-0" aria-hidden="true" />
                      <span className="truncate">
                        {artwork.neighborhood.name} ·{" "}
                        {artwork.neighborhood.city_name}
                      </span>
                    </span>
                    <div className="flex shrink-0 items-center gap-3">
                      <span
                        title={`${Math.max(artwork.moral ?? 0, artwork.sparks?.total_sparks ?? 0)} moral`}
                        aria-label={`${Math.max(artwork.moral ?? 0, artwork.sparks?.total_sparks ?? 0)} moral`}
                        className="inline-flex items-center gap-1 font-mono text-[#F5F5F7]/90 tabular-nums"
                      >
                        <span>{Math.max(artwork.moral ?? 0, artwork.sparks?.total_sparks ?? 0)}</span>
                        <span className="text-[10px] text-[#8E8E93]">moral</span>
                      </span>
                      <Link
                        href={`/obra/${artwork.slug}`}
                        className="text-[#F5F5F7] hover:underline"
                      >
                        Ver →
                      </Link>
                    </div>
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
