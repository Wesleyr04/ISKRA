"use client";

import * as React from "react";
import Link from "next/link";
import { ArrowRight, MapPin, Plus, Volume2 } from "lucide-react";
import type { Neighborhood, PublicArtworkDTO } from "@/domain/types/circulation";
import { CityCombobox } from "@/components/ui/CityCombobox";
import { IskraSparkGlyph } from "./IskraSparkControl";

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
        const diff =
          (b.sparks?.total_sparks ?? 0) - (a.sparks?.total_sparks ?? 0);
        if (diff !== 0) return diff;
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
    <div className="mx-auto w-full max-w-[1440px] px-5 py-8 sm:px-8 lg:px-12 lg:py-12 space-y-10">
      {/* Abertura editorial mobile-first */}
      <section className="flex flex-col gap-6 border-b border-white/[0.08] pb-8 lg:flex-row lg:items-end lg:justify-between">
        <div className="max-w-2xl space-y-3">
          <p className="font-mono text-[11px] tracking-[0.2em] text-[#8E8E93] uppercase">
            Circulação Artística Físico-Digital · Brasil
          </p>
          <h1 className="font-serif text-4xl leading-[1.06] tracking-tight text-[#F5F5F7] sm:text-5xl lg:text-6xl">
            Obras em passagem, vulgos em circulação
          </h1>
          <p className="text-sm leading-relaxed text-[#8E8E93] sm:text-base">
            Publique sem cadastro tradicional, proteja seu vulgo com PIN e gere
            um QR Code permanente para distribuir fisicamente pelas ruas.
          </p>
        </div>

        <div className="flex flex-wrap items-center gap-3">
          <Link
            href="/enviar"
            className="inline-flex items-center gap-2 rounded-full bg-white px-5 py-3 font-mono text-xs font-medium tracking-[0.14em] text-[#09090B] uppercase transition-opacity hover:opacity-90"
          >
            <Plus className="size-3.5" aria-hidden="true" />
            <span>Enviar obra</span>
          </Link>
        </div>
      </section>

      {source === "preview" ? (
        <div className="rounded-xl border border-white/10 bg-[#111113] px-4 py-2.5 font-mono text-[11px] text-[#8E8E93]">
          Prévia local ativa (Supabase ainda não conectado em{" "}
          <code className="text-[#F5F5F7]">.env.local</code>).
        </div>
      ) : null}

      {/* Filtros territoriais enxutos (Estado -> Cidade pesquisável -> Bairro) + Ordenação */}
      <section
        aria-label="Filtrar obras por território"
        className="flex flex-wrap items-center justify-between gap-3"
      >
        <div className="flex flex-wrap items-center gap-3">
          <select
            aria-label="Filtrar por estado"
            value={stateFilter}
            onChange={(e) => {
              setStateFilter(e.target.value);
              setCityFilter("");
              setNeighborhoodFilter("");
            }}
            className="rounded-lg border border-white/15 bg-[#111113] px-3 py-2 font-mono text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
          >
            <option value="">Todos os estados</option>
            {availableStates.map((uf) => (
              <option key={uf} value={uf}>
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
            className="w-56"
          />

          <select
            aria-label="Filtrar por bairro"
            disabled={!cityFilter}
            value={neighborhoodFilter}
            onChange={(e) => setNeighborhoodFilter(e.target.value)}
            className="rounded-lg border border-white/15 bg-[#111113] px-3 py-2 font-mono text-xs text-[#F5F5F7] disabled:cursor-not-allowed disabled:border-white/10 disabled:text-[#8E8E93] disabled:opacity-70 focus:border-white focus:outline-none"
          >
            <option value="">Todos os bairros</option>
            {availableNeighborhoods.map((nb) => (
              <option key={nb.id} value={nb.slug}>
                {nb.name}
              </option>
            ))}
          </select>

          {stateFilter || cityFilter || neighborhoodFilter ? (
            <button
              type="button"
              onClick={() => {
                setStateFilter("");
                setCityFilter("");
                setNeighborhoodFilter("");
              }}
              className="font-mono text-[11px] text-[#8E8E93] underline underline-offset-4 hover:text-[#F5F5F7] cursor-pointer"
            >
              Limpar filtros
            </button>
          ) : null}
        </div>

        <div className="flex items-center gap-2">
          <label
            htmlFor="home-sort-mode"
            className="font-mono text-[11px] text-[#8E8E93]"
          >
            Ordenar:
          </label>
          <select
            id="home-sort-mode"
            aria-label="Ordenar obras"
            value={sortMode}
            onChange={(e) => setSortMode(e.target.value as HomeSortMode)}
            className="rounded-lg border border-white/15 bg-[#111113] px-3 py-2 font-mono text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
          >
            <option value="recent">Mais recentes</option>
            <option value="most_sparks">Mais faíscas</option>
            <option value="trending">Em alta</option>
          </select>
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
            return (
              <article
                key={artwork.id}
                className="group flex flex-col overflow-hidden rounded-2xl border border-white/[0.08] bg-[#111113] transition-colors hover:border-white/25"
              >
                <Link
                  href={`/obra/${artwork.slug}`}
                  className="relative block aspect-[4/5] overflow-hidden bg-black"
                >
                  {cover ? (
                    // eslint-disable-next-line @next/next/no-img-element
                    <img
                      src={cover.url}
                      alt={artwork.title}
                      className="h-full w-full object-cover transition-transform duration-500 group-hover:scale-[1.02]"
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
                      <Link
                        href={`/vulgo/${artwork.participant.vulgo_slug}`}
                        className="inline-flex items-center gap-1.5 font-mono text-xs text-[#F5F5F7] hover:underline"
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

                      <span className="font-mono text-[10px] tracking-[0.12em] text-[#8E8E93] uppercase">
                        {artwork.neighborhood.state_code}
                      </span>
                    </div>

                    <Link href={`/obra/${artwork.slug}`} className="block">
                      <h2 className="font-serif text-2xl leading-snug text-[#F5F5F7] group-hover:text-white">
                        {artwork.title}
                      </h2>
                    </Link>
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
                        title={`${artwork.sparks?.total_sparks ?? 0} faíscas`}
                        aria-label={`${artwork.sparks?.total_sparks ?? 0} faíscas`}
                        className="inline-flex items-center gap-1 text-[#F5F5F7]/90"
                      >
                        <IskraSparkGlyph
                          level={(artwork.sparks?.total_sparks ?? 0) > 0 ? 1 : 0}
                          size={13}
                        />
                        <span>{artwork.sparks?.total_sparks ?? 0}</span>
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
