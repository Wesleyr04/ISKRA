"use client";

import * as React from "react";
import Link from "next/link";
import {
  ArrowLeft,
  ChevronDown,
  ChevronRight,
  Compass,
  Eye,
  Globe2,
  Hexagon,
  Layers,
  List,
  MapPin,
  Palette,
  Trophy,
  X,
} from "lucide-react";
import type { Neighborhood } from "@/domain/types/circulation";
import type {
  DominioOverviewResponse,
  DominioRankingEntry,
  VisitorPassportResponse,
} from "@/domain/types/dominio";
import { formatSeasonMonthLabel } from "@/lib/dominio/season";
import { resolveSafeVulgoSlug } from "@/lib/circulation/vulgo-slug";
import { DEFAULT_VULGO_COLOR } from "@/lib/circulation/vulgo-palette";
import {
  BRAZIL_REFERENCE_CITIES,
  resolveFallbackCityCenter,
} from "@/lib/dominio/hex-grid";
import { BRAZIL_STATES, formatCityDisplayNameFromSlug } from "@/lib/dominio/ranking";
import {
  BRAZIL_NATIONAL_SVG_MAP,
  getMunicipalSvgMap,
  isSafeMunicipalSvgAssetPath,
  loadMunicipalSvgMapByAssetPath,
  type VectorMapDefinition,
} from "@/lib/dominio/svg-maps";
import { cn } from "@/lib/utils";
import { VulgoColorPicker } from "@/components/circulation/VulgoColorPicker";
import { CityCombobox } from "@/components/ui/CityCombobox";
import { DominioHexMap } from "./DominioHexMap";
import { DominioMapSvg } from "./DominioMapSvg";

export interface DominioClientProps {
  initialOverview: DominioOverviewResponse;
  initialPassport: VisitorPassportResponse;
  availableMonths: readonly string[];
  neighborhoods: readonly Neighborhood[];
}

export function DominioClient({
  initialOverview,
  initialPassport,
  availableMonths,
  neighborhoods,
}: DominioClientProps) {
  const [overview, setOverview] =
    React.useState<DominioOverviewResponse>(initialOverview);
  const [passport, setPassport] =
    React.useState<VisitorPassportResponse>(initialPassport);
  const [mapMode, setMapMode] = React.useState<"dominio" | "fog_of_war">(
    "dominio"
  );
  const [selectedRegionKey, setSelectedRegionKey] = React.useState<
    string | null
  >(null);
  const [cityVisualMode, setCityVisualMode] = React.useState<"hex" | "svg">(
    "hex"
  );
  const [rankingScope, setRankingScope] = React.useState<"local" | "national">(
    initialOverview.scope === "br" ? "national" : "local"
  );
  const [nationalRankingsCache, setNationalRankingsCache] = React.useState<{
    month: string;
    rankings: readonly DominioRankingEntry[];
  }>(() => ({
    month: initialOverview.month,
    rankings: initialOverview.scope === "br" ? initialOverview.rankings : [],
  }));
  const [loading, setLoading] = React.useState(false);

  // Painel opcional para alteração de cor de vulgo existente via vulgo + PIN
  const [colorPanelOpen, setColorPanelOpen] = React.useState(false);
  const [colorVulgo, setColorVulgo] = React.useState("");
  const [colorPin, setColorPin] = React.useState("");
  const [selectedAccentColor, setSelectedAccentColor] = React.useState<string>(
    DEFAULT_VULGO_COLOR
  );
  const [savingVulgoColor, setSavingVulgoColor] = React.useState(false);
  const [colorFeedback, setColorFeedback] = React.useState<{
    type: "ok" | "error";
    text: string;
  } | null>(null);

  // Lista unificada de cidades disponíveis na Camada 2:
  // mapas SVG ativos, cidades com bairros e cidades com cobertura municipal (`location_scope = 'city'`)
  const citiesCatalog = React.useMemo(() => {
    const map = new Map<
      string,
      {
        state_code: string;
        city_slug: string;
        city_name: string;
        coverage: "svg_map" | "neighborhoods" | "city_only";
      }
    >();

    for (const n of neighborhoods) {
      const key = `${n.state_code}:${n.city_slug}`;
      if (!map.has(key)) {
        map.set(key, {
          state_code: n.state_code,
          city_slug: n.city_slug,
          city_name: n.city_name,
          coverage: "neighborhoods",
        });
      }
    }

    for (const cm of overview.active_city_maps) {
      const key = `${cm.state_code}:${cm.city_slug}`;
      map.set(key, {
        state_code: cm.state_code,
        city_slug: cm.city_slug,
        city_name: cm.city_name,
        coverage: "svg_map",
      });
    }

    for (const mc of overview.municipal_cities ?? []) {
      const key = `${mc.state_code}:${mc.city_slug}`;
      const prev = map.get(key);
      if (!prev) {
        map.set(key, { ...mc });
      } else if (mc.coverage === "svg_map" && prev.coverage !== "svg_map") {
        map.set(key, { ...mc });
      }
    }

    for (const refCity of BRAZIL_REFERENCE_CITIES) {
      const key = `${refCity.state_code}:${refCity.city_slug}`;
      if (!map.has(key)) {
        map.set(key, {
          state_code: refCity.state_code,
          city_slug: refCity.city_slug,
          city_name: refCity.city_name,
          coverage: "city_only",
        });
      }
    }

    return Array.from(map.values()).sort((a, b) => {
      const ufCmp = a.state_code.localeCompare(b.state_code);
      if (ufCmp !== 0) return ufCmp;
      return a.city_name.localeCompare(b.city_name, "pt-BR");
    });
  }, [neighborhoods, overview.active_city_maps, overview.municipal_cities]);

  const currentCityEntry = React.useMemo(() => {
    if (overview.scope !== "city" || !overview.state || !overview.city) {
      return null;
    }
    return (
      citiesCatalog.find(
        (c) => c.state_code === overview.state && c.city_slug === overview.city
      ) ?? null
    );
  }, [citiesCatalog, overview.city, overview.scope, overview.state]);

  const loadDominioState = React.useCallback(
    async (params: {
      month: string;
      scope: "br" | "state" | "city";
      state?: string | null;
      city?: string | null;
    }) => {
      setLoading(true);
      try {
        const qs = new URLSearchParams({
          month: params.month,
          scope: params.scope,
        });
        if (params.state) {
          qs.set("state", params.state);
          qs.set("uf", params.state);
        }
        if (params.city) {
          qs.set("city", params.city);
          qs.set("cidade", params.city);
        }

        const [ovRes, meRes] = await Promise.all([
          fetch(`/api/dominio?${qs.toString()}`, { cache: "no-store" }),
          fetch(`/api/dominio/me?month=${encodeURIComponent(params.month)}`, {
            cache: "no-store",
          }),
        ]);

        if (ovRes.ok) {
          const nextOv = (await ovRes.json()) as DominioOverviewResponse;
          setOverview(nextOv);
          setSelectedRegionKey(null);
          if (nextOv.scope === "br") {
            setNationalRankingsCache({
              month: nextOv.month,
              rankings: nextOv.rankings,
            });
            setRankingScope("national");
          } else {
            setRankingScope("local");
          }
        }
        if (meRes.ok) {
          const nextMe = (await meRes.json()) as VisitorPassportResponse;
          setPassport(nextMe);
        }
      } catch {
        // Falha transitória de rede ou ambiente headless sem mock de fetch
      } finally {
        setLoading(false);
      }
    },
    []
  );

  const handleToggleRankingScope = React.useCallback(
    async (nextScope: "local" | "national") => {
      setRankingScope(nextScope);
      if (
        nextScope === "national" &&
        overview.scope !== "br" &&
        (nationalRankingsCache.month !== overview.month ||
          nationalRankingsCache.rankings.length === 0)
      ) {
        try {
          const res = await fetch(
            `/api/dominio?month=${encodeURIComponent(overview.month)}&scope=br`,
            { cache: "no-store" }
          );
          if (res.ok) {
            const brOv = (await res.json()) as DominioOverviewResponse;
            setNationalRankingsCache({
              month: brOv.month,
              rankings: brOv.rankings,
            });
          }
        } catch {
          // Mantém cache atual silenciosamente
        }
      }
    },
    [nationalRankingsCache.month, nationalRankingsCache.rankings.length, overview.month, overview.scope]
  );

  const stateNameByCode = React.useMemo(() => {
    const map = new Map<string, string>();
    for (const s of BRAZIL_STATES) {
      map.set(s.code, s.name);
    }
    return map;
  }, []);

  const currentStateCode = React.useMemo(() => {
    if (overview.state) return overview.state.toUpperCase();
    if (
      overview.scope === "br" &&
      selectedRegionKey &&
      stateNameByCode.has(selectedRegionKey.toUpperCase())
    ) {
      return selectedRegionKey.toUpperCase();
    }
    return null;
  }, [overview.scope, overview.state, selectedRegionKey, stateNameByCode]);

  const currentStateLabel = currentStateCode
    ? stateNameByCode.get(currentStateCode) ?? currentStateCode
    : null;

  const currentCityLabel = React.useMemo(() => {
    if (overview.scope !== "city" || !overview.city) return null;
    return (
      currentCityEntry?.city_name ??
      formatCityDisplayNameFromSlug(overview.city)
    );
  }, [currentCityEntry?.city_name, overview.city, overview.scope]);

  // Escolhe melhor UF / cidade padrão ao clicar no seletor ESTADUAL ou BAIRROS & RUAS
  const resolveDefaultStateCode = React.useCallback((): string => {
    if (overview.state) return overview.state;
    if (selectedRegionKey && stateNameByCode.has(selectedRegionKey)) {
      return selectedRegionKey;
    }
    const activeState = overview.regions.find(
      (r) => r.total_force > 0 && stateNameByCode.has(r.region_key)
    );
    return activeState?.region_key ?? "SP";
  }, [overview.regions, overview.state, selectedRegionKey, stateNameByCode]);

  const resolveDefaultCityForState = React.useCallback(
    (uf: string): { state_code: string; city_slug: string } => {
      if (overview.scope === "state") {
        const activeCity = overview.regions.find((r) => r.total_force > 0);
        if (activeCity) {
          return { state_code: uf, city_slug: activeCity.region_key };
        }
      }
      const match = citiesCatalog.find((c) => c.state_code === uf);
      if (match) {
        return { state_code: match.state_code, city_slug: match.city_slug };
      }
      return { state_code: "SP", city_slug: "sao-paulo" };
    },
    [citiesCatalog, overview.regions, overview.scope]
  );

  const handleSelectRegionOnBrMap = React.useCallback(
    (regionId: string) => {
      setSelectedRegionKey(regionId);
      const summary = overview.regions.find(
        (r) => r.region_key === regionId || r.svg_region_id === regionId
      );
      if (summary && summary.total_force > 0 && stateNameByCode.has(summary.region_key)) {
        void loadDominioState({
          month: overview.month,
          scope: "state",
          state: summary.region_key,
        });
      }
    },
    [loadDominioState, overview.month, overview.regions, stateNameByCode]
  );

  const displayedRankings = React.useMemo(() => {
    if (overview.scope === "br") return overview.rankings;
    if (rankingScope === "national") {
      return nationalRankingsCache.month === overview.month
        ? nationalRankingsCache.rankings
        : overview.rankings;
    }
    return overview.rankings;
  }, [
    nationalRankingsCache.month,
    nationalRankingsCache.rankings,
    overview.month,
    overview.rankings,
    overview.scope,
    rankingScope,
  ]);

  const rankingHeaderTitle = React.useMemo(() => {
    if (overview.scope === "br" || rankingScope === "national") {
      return "RANKING · BRASIL";
    }
    if (overview.scope === "city" && currentCityLabel && overview.state) {
      return `RANKING · ${currentCityLabel.toUpperCase()} / ${overview.state}`;
    }
    if (overview.scope === "state" && currentStateLabel && overview.state) {
      return `RANKING · ${currentStateLabel.toUpperCase()} / ${overview.state}`;
    }
    return `RANKING · ${formatSeasonMonthLabel(overview.month, "short").toUpperCase()}`;
  }, [
    currentCityLabel,
    currentStateLabel,
    overview.month,
    overview.scope,
    overview.state,
    rankingScope,
  ]);

  const unlockedSet = React.useMemo(() => {
    const s = new Set<string>();
    for (const st of passport.unlocked_state_codes) s.add(st);
    for (const nbId of passport.unlocked_neighborhood_ids) s.add(nbId);
    return s;
  }, [passport]);

  const [loadedMunicipalSvg, setLoadedMunicipalSvg] = React.useState<{
    assetPath: string;
    map: VectorMapDefinition;
  } | null>(null);

  const inlineMunicipalSvg = React.useMemo(() => {
    if (overview.scope !== "city" || !overview.has_active_svg_map) return null;
    return getMunicipalSvgMap(overview.state, overview.city);
  }, [overview.city, overview.has_active_svg_map, overview.scope, overview.state]);

  const activeCityMapAssetPath = React.useMemo(() => {
    if (overview.scope !== "city" || !overview.has_active_svg_map) return null;
    const found = overview.active_city_maps.find(
      (m) =>
        m.state_code === overview.state &&
        m.city_slug === overview.city &&
        m.map_active
    );
    return found?.svg_asset_path ?? null;
  }, [
    overview.active_city_maps,
    overview.city,
    overview.has_active_svg_map,
    overview.scope,
    overview.state,
  ]);

  React.useEffect(() => {
    let active = true;
    const targetPath = activeCityMapAssetPath;
    if (inlineMunicipalSvg || !isSafeMunicipalSvgAssetPath(targetPath)) {
      return;
    }
    void loadMunicipalSvgMapByAssetPath(targetPath!).then((loaded) => {
      if (active && loaded && targetPath) {
        setLoadedMunicipalSvg({ assetPath: targetPath, map: loaded });
      }
    });
    return () => {
      active = false;
    };
  }, [activeCityMapAssetPath, inlineMunicipalSvg]);

  const activeMunicipalSvg =
    inlineMunicipalSvg ??
    (loadedMunicipalSvg &&
    loadedMunicipalSvg.assetPath === activeCityMapAssetPath
      ? loadedMunicipalSvg.map
      : null);
  const topLeaderLabel = overview.rankings[0]?.vulgo ?? null;

  const selectedRegionSummary = React.useMemo(
    () =>
      overview.regions.find(
        (r) =>
          r.region_key === selectedRegionKey ||
          r.svg_region_id === selectedRegionKey
      ) ?? null,
    [overview.regions, selectedRegionKey]
  );

  const handleSelectCityValue = (composite: string) => {
    if (!composite) {
      void loadDominioState({ month: overview.month, scope: "br" });
      return;
    }
    const [uf, citySlug] = composite.split(":");
    void loadDominioState({
      month: overview.month,
      scope: "city",
      state: uf,
      city: citySlug,
    });
  };

  const currentCityValue =
    overview.scope === "city" && overview.state && overview.city
      ? `${overview.state}:${overview.city}`
      : "";

  const totalCityRegions =
    overview.scope === "city" ? overview.regions.length : 0;

  const detailedStateCodes = React.useMemo(() => {
    const set = new Set<string>();
    for (const cm of overview.active_city_maps) {
      if (cm.map_active) set.add(cm.state_code);
    }
    return set;
  }, [overview.active_city_maps]);

  const seasonLabelLong = formatSeasonMonthLabel(overview.month, "long");
  const seasonLabelShort = formatSeasonMonthLabel(overview.month, "short");

  return (
    <div className="mx-auto w-full max-w-[1440px] px-5 py-8 sm:px-8 lg:px-12 lg:py-12 space-y-8">
      {/* Cabeçalho + Controles de Temporada, Camada e Modo Meu Mapa */}
      <header className="flex flex-col gap-5 border-b border-white/[0.08] pb-7 xl:flex-row xl:items-end xl:justify-between">
        <div className="max-w-2xl space-y-2">
          <p className="font-mono text-[11px] tracking-[0.2em] text-[#D0BD65] uppercase">
            DOMÍNIO · {seasonLabelLong}
          </p>
          <h1 className="font-serif text-4xl tracking-tight text-[#F5F5F7] sm:text-5xl">
            Moral em circulação
          </h1>
          <p className="text-sm leading-relaxed text-[#8E8E93]">
            Mapa das obras e territórios ativos na rua.
          </p>
        </div>

        <div className="flex flex-wrap items-center gap-2 lg:flex-nowrap">
          {/* Temporada (exibe formato legível mantendo YYYY-MM na API/URL) */}
          <select
            aria-label="Selecionar temporada mensal"
            value={overview.month}
            onChange={(e) =>
              void loadDominioState({
                month: e.target.value,
                scope: overview.scope,
                state: overview.state,
                city: overview.city,
              })
            }
            className="shrink-0 rounded-lg border border-white/15 bg-[#111113] px-3 py-2 font-mono text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
          >
            {availableMonths.map((m) => (
              <option key={m} value={m}>
                {formatSeasonMonthLabel(m, "short")}
              </option>
            ))}
          </select>

          {/* Alternar Camada 1 (Brasil) / Camada 2 (Municipal) */}
          <button
            type="button"
            onClick={() =>
              void loadDominioState({ month: overview.month, scope: "br" })
            }
            className={cn(
              "inline-flex shrink-0 items-center gap-1.5 rounded-lg px-3 py-2 font-mono text-xs uppercase transition-colors cursor-pointer",
              overview.scope === "br"
                ? "bg-white text-[#09090B] font-medium"
                : "border border-white/15 bg-[#111113] text-[#F5F5F7]/80 hover:border-white/40"
            )}
          >
            <Globe2 className="size-3.5" aria-hidden="true" />
            <span>Brasil</span>
          </button>

          <CityCombobox
            ariaLabel="Selecionar cidade na Camada 2"
            placeholder="Explorar cidade ou bairro"
            emptyOptionLabel="Brasil (visão nacional)"
            value={currentCityValue}
            onChange={(val) => handleSelectCityValue(val)}
            options={citiesCatalog.map((c) => ({
              value: `${c.state_code}:${c.city_slug}`,
              label: `${c.city_name} (${c.state_code})`,
              badge:
                c.coverage === "svg_map"
                  ? "Mapa SVG"
                  : c.coverage === "city_only"
                    ? "Municipal"
                    : "Lista",
              searchText: `${c.city_name} ${c.city_slug} ${c.state_code}`,
            }))}
            className="min-w-[210px] max-w-full flex-1 lg:w-[270px] lg:flex-none"
          />

          {/* Alternar DOMÍNIO vs. Meu Mapa (Névoa de Guerra) */}
          <button
            type="button"
            onClick={() =>
              setMapMode((prev) =>
                prev === "dominio" ? "fog_of_war" : "dominio"
              )
            }
            aria-pressed={mapMode === "fog_of_war"}
            className={cn(
              "inline-flex shrink-0 items-center gap-1.5 whitespace-nowrap rounded-lg px-3 py-2 font-mono text-xs uppercase transition-colors cursor-pointer",
              mapMode === "fog_of_war"
                ? "bg-[#D0BD65] text-[#09090B] font-medium"
                : "border border-white/15 bg-[#111113] text-[#F5F5F7]/80 hover:border-white/40"
            )}
          >
            <Eye className="size-3.5" aria-hidden="true" />
            <span>Meu Mapa</span>
          </button>

          {/* Alterar cor do vulgo existente via vulgo + PIN */}
          <button
            type="button"
            onClick={() => {
              setColorPanelOpen((prev) => !prev);
              setColorFeedback(null);
            }}
            aria-expanded={colorPanelOpen}
            className={cn(
              "inline-flex shrink-0 items-center gap-1.5 whitespace-nowrap rounded-lg px-3 py-2 font-mono text-xs uppercase transition-colors cursor-pointer",
              colorPanelOpen
                ? "bg-white text-[#09090B] font-medium"
                : "border border-white/15 bg-[#111113] text-[#F5F5F7]/80 hover:border-white/40"
            )}
          >
            <Palette className="size-3.5" aria-hidden="true" />
            <span>Cor do vulgo</span>
          </button>
        </div>
      </header>

      {/* Painel compacto para alterar cor do vulgo existente (autenticado por vulgo + PIN) */}
      {colorPanelOpen ? (
        <form
          onSubmit={async (e) => {
            e.preventDefault();
            setColorFeedback(null);
            setSavingVulgoColor(true);
            try {
              const res = await fetch("/api/participants/color", {
                method: "PATCH",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify({
                  vulgo: colorVulgo.trim() || undefined,
                  pin: colorPin.trim() || undefined,
                  accent_color: selectedAccentColor,
                }),
              });
              const data = (await res.json().catch(() => ({}))) as {
                ok?: boolean;
                message?: string;
                participant?: { vulgo: string; accent_color: string };
              };
              if (!res.ok || !data.ok) {
                throw new Error(
                  data.message ?? "Não foi possível atualizar a cor do vulgo."
                );
              }
              setColorFeedback({
                type: "ok",
                text: `Cor de ${data.participant?.vulgo ?? "seu vulgo"} atualizada!`,
              });
              setColorPin("");
              await loadDominioState({
                month: overview.month,
                scope: overview.scope,
                state: overview.state,
                city: overview.city,
              });
            } catch (err) {
              setColorFeedback({
                type: "error",
                text:
                  err instanceof Error
                    ? err.message
                    : "Erro ao atualizar cor do vulgo.",
              });
            } finally {
              setSavingVulgoColor(false);
            }
          }}
          className="rounded-xl border border-white/15 bg-[#111113] p-5 space-y-4"
        >
          <div className="flex items-center justify-between gap-2">
            <div>
              <p className="font-mono text-[10px] tracking-[0.16em] text-[#6FA3B8] uppercase">
                Identidade no DOMÍNIO
              </p>
              <h2 className="font-serif text-xl text-[#F5F5F7]">
                Alterar cor do meu vulgo
              </h2>
            </div>
            <button
              type="button"
              onClick={() => setColorPanelOpen(false)}
              aria-label="Fechar seletor de cor do vulgo"
              className="rounded border border-white/15 p-1.5 text-[#8E8E93] hover:text-white cursor-pointer"
            >
              <X className="size-3.5" aria-hidden="true" />
            </button>
          </div>

          <div className="grid gap-3 sm:grid-cols-2">
            <input
              type="text"
              value={colorVulgo}
              onChange={(e) => setColorVulgo(e.target.value)}
              placeholder="Seu vulgo (deixe vazio se já estiver na sessão)"
              aria-label="Vulgo para alterar cor"
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 text-xs text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none"
            />
            <input
              type="password"
              value={colorPin}
              onChange={(e) => setColorPin(e.target.value)}
              placeholder="Seu PIN"
              aria-label="PIN para alterar cor"
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 font-mono text-xs text-[#F5F5F7] placeholder:text-[#8E8E93]/60 focus:border-white focus:outline-none"
            />
          </div>

          <VulgoColorPicker
            value={selectedAccentColor}
            onChange={setSelectedAccentColor}
            label="Escolha a nova cor da paleta curada"
            disabled={savingVulgoColor}
          />

          <div className="flex flex-wrap items-center justify-between gap-3">
            {colorFeedback ? (
              <p
                role={colorFeedback.type === "error" ? "alert" : "status"}
                className={cn(
                  "font-mono text-xs",
                  colorFeedback.type === "error"
                    ? "text-[#fb7185]"
                    : "text-emerald-300"
                )}
              >
                {colorFeedback.text}
              </p>
            ) : (
              <span className="font-mono text-[11px] text-[#8E8E93]">
                A nova cor atualiza imediatamente os mapas SVG e o Ranking.
              </span>
            )}
            <button
              type="submit"
              disabled={savingVulgoColor}
              className="rounded-lg bg-white px-4 py-2 font-mono text-[11px] font-medium tracking-[0.12em] text-[#09090B] uppercase hover:opacity-90 disabled:opacity-50 cursor-pointer"
            >
              {savingVulgoColor ? "Salvando..." : "Salvar cor"}
            </button>
          </div>
        </form>
      ) : null}

      {/* Indicador compacto de Meu Mapa (sem contagens paralelas de força ou influência) */}
      <div className="flex flex-wrap items-center justify-between gap-2 rounded-xl border border-white/[0.08] bg-[#111113] px-4 py-2.5 text-xs">
        <span className="inline-flex items-center gap-1.5 font-mono text-[10px] tracking-[0.14em] text-[#D0BD65] uppercase">
          <Compass className="size-3.5" aria-hidden="true" />
          <span>Meu Mapa</span>
        </span>
        <span className="font-mono text-xs text-[#F5F5F7] tabular-nums">
          {overview.scope === "city" && totalCityRegions > 0
            ? `${passport.neighborhoods_unlocked_count} de ${totalCityRegions} bairros`
            : `${passport.states_unlocked_count} de 27 estados`}
        </span>
      </div>

      {loading ? (
        <p role="status" className="font-mono text-xs text-[#8E8E93]">
          Atualizando leitura territorial...
        </p>
      ) : null}

      {/* Área Principal: Drill-Down (Nacional -> Estadual -> Bairros & Ruas) + Ranking Sincronizado */}
      <div className="grid gap-6 lg:grid-cols-[1.35fr_1fr] lg:items-start">
        <div className="space-y-4">
          {/* Barra superior do mapa: Breadcrumb clicável + Seletor de visão em 3 níveis */}
          <div className="flex flex-col gap-3 rounded-xl border border-white/[0.08] bg-[#111113] px-4 py-3 sm:flex-row sm:items-center sm:justify-between">
            {/* Breadcrumb clicável: ← BRASIL › SÃO PAULO › RIBEIRÃO PRETO */}
            <nav
              aria-label="Navegação territorial do mapa"
              data-testid="dominio-breadcrumb"
              className="flex flex-wrap items-center gap-1.5 font-mono text-[11px] tracking-[0.08em] uppercase"
            >
              {overview.scope === "br" ? (
                <span className="text-[#F5F5F7]">BRASIL</span>
              ) : (
                <button
                  type="button"
                  onClick={() =>
                    void loadDominioState({ month: overview.month, scope: "br" })
                  }
                  className="inline-flex items-center gap-1 text-[#94C5D8] transition-colors hover:text-white cursor-pointer"
                >
                  <ArrowLeft className="size-3" aria-hidden="true" />
                  <span>BRASIL</span>
                </button>
              )}

              {overview.scope !== "br" && currentStateLabel && overview.state ? (
                <>
                  <ChevronRight
                    className="size-3 shrink-0 text-[#8E8E93]/60"
                    aria-hidden="true"
                  />
                  {overview.scope === "state" ? (
                    <span className="text-[#F5F5F7]">
                      {currentStateLabel.toUpperCase()}
                    </span>
                  ) : (
                    <button
                      type="button"
                      onClick={() =>
                        void loadDominioState({
                          month: overview.month,
                          scope: "state",
                          state: overview.state,
                        })
                      }
                      className="text-[#94C5D8] transition-colors hover:text-white cursor-pointer"
                    >
                      {currentStateLabel.toUpperCase()}
                    </button>
                  )}
                </>
              ) : null}

              {overview.scope === "city" && currentCityLabel ? (
                <>
                  <ChevronRight
                    className="size-3 shrink-0 text-[#8E8E93]/60"
                    aria-hidden="true"
                  />
                  <span className="text-[#F5F5F7]">
                    {currentCityLabel.toUpperCase()}
                  </span>
                </>
              ) : null}
            </nav>

            {/* Seletor de visão: NACIONAL | ESTADUAL | BAIRROS & RUAS */}
            <div
              role="tablist"
              aria-label="Nível de visão do mapa"
              data-testid="dominio-view-selector"
              className="flex items-center gap-1"
            >
              <button
                type="button"
                role="tab"
                aria-selected={overview.scope === "br"}
                onClick={() =>
                  void loadDominioState({ month: overview.month, scope: "br" })
                }
                className={cn(
                  "border px-2.5 py-1 font-mono text-[10px] tracking-[0.08em] uppercase transition-colors cursor-pointer",
                  overview.scope === "br"
                    ? "border-[#6FA3B8] bg-[rgba(111,163,184,0.18)] text-[#F5F5F7]"
                    : "border-white/10 bg-[#09090B] text-[#8E8E93] hover:border-white/30 hover:text-[#F5F5F7]"
                )}
              >
                NACIONAL
              </button>
              <button
                type="button"
                role="tab"
                aria-selected={overview.scope === "state"}
                onClick={() => {
                  const uf = resolveDefaultStateCode();
                  void loadDominioState({
                    month: overview.month,
                    scope: "state",
                    state: uf,
                  });
                }}
                className={cn(
                  "border px-2.5 py-1 font-mono text-[10px] tracking-[0.08em] uppercase transition-colors cursor-pointer",
                  overview.scope === "state"
                    ? "border-[#6FA3B8] bg-[rgba(111,163,184,0.18)] text-[#F5F5F7]"
                    : "border-white/10 bg-[#09090B] text-[#8E8E93] hover:border-white/30 hover:text-[#F5F5F7]"
                )}
              >
                ESTADUAL
              </button>
              <button
                type="button"
                role="tab"
                aria-selected={overview.scope === "city"}
                onClick={() => {
                  if (overview.scope === "city" && overview.state && overview.city) {
                    return;
                  }
                  const uf = resolveDefaultStateCode();
                  const target = resolveDefaultCityForState(uf);
                  void loadDominioState({
                    month: overview.month,
                    scope: "city",
                    state: target.state_code,
                    city: target.city_slug,
                  });
                }}
                className={cn(
                  "border px-2.5 py-1 font-mono text-[10px] tracking-[0.08em] uppercase transition-colors cursor-pointer",
                  overview.scope === "city"
                    ? "border-[#6FA3B8] bg-[rgba(111,163,184,0.18)] text-[#F5F5F7]"
                    : "border-white/10 bg-[#09090B] text-[#8E8E93] hover:border-white/30 hover:text-[#F5F5F7]"
                )}
              >
                BAIRROS &amp; RUAS
              </button>
            </div>
          </div>

          {overview.scope === "br" ? (
            <DominioMapSvg
              mapDef={BRAZIL_NATIONAL_SVG_MAP}
              regions={overview.regions}
              mode={mapMode}
              unlockedIds={unlockedSet}
              selectedRegionId={selectedRegionKey}
              onSelectRegion={handleSelectRegionOnBrMap}
              month={overview.month}
              topLeaderLabel={topLeaderLabel}
              territorialTotal={overview.influence_summary.territorial_influence}
              detailedStateCodes={detailedStateCodes}
            />
          ) : overview.scope === "state" ? (
            <section
              aria-label={`Visão estadual de ${currentStateLabel ?? overview.state ?? "Estado"}`}
              data-testid="dominio-state-view"
              className="rounded-2xl border border-white/[0.08] bg-[#111113] p-5 sm:p-6 space-y-5"
            >
              <div className="flex flex-wrap items-start justify-between gap-3 border-b border-white/[0.08] pb-4">
                <div className="space-y-1">
                  <p className="font-mono text-[10px] tracking-[0.16em] text-[#6FA3B8] uppercase">
                    VISÃO ESTADUAL · {overview.state ?? "UF"}
                  </p>
                  <h2 className="font-serif text-3xl text-[#F5F5F7]">
                    {currentStateLabel ?? overview.state ?? "Estado"}
                  </h2>
                  <p className="text-xs text-[#8E8E93]">
                    Selecione uma cidade abaixo para abrir o mapa ampliado de
                    bairros e ruas.
                  </p>
                </div>

                <div className="w-full sm:w-64">
                  <CityCombobox
                    ariaLabel={`Escolher cidade em ${currentStateLabel ?? overview.state ?? "UF"}`}
                    placeholder={`Buscar cidade em ${overview.state ?? "UF"}...`}
                    emptyOptionLabel="Voltar ao Brasil"
                    value=""
                    onChange={(val) => handleSelectCityValue(val)}
                    options={citiesCatalog
                      .filter((c) => !overview.state || c.state_code === overview.state)
                      .map((c) => ({
                        value: `${c.state_code}:${c.city_slug}`,
                        label: c.city_name,
                        badge: c.coverage === "svg_map" ? "SVG" : undefined,
                        searchText: `${c.city_name} ${c.city_slug}`,
                      }))}
                  />
                </div>
              </div>

              {overview.regions.length > 0 ? (
                <ul className="grid gap-3 sm:grid-cols-2">
                  {overview.regions.slice(0, 24).map((cityReg) => {
                    const hasActivity = cityReg.total_force > 0;
                    const borderColor = cityReg.is_tied
                      ? "rgba(163,163,163,0.45)"
                      : cityReg.leader
                        ? `${cityReg.leader.accent_color}55`
                        : "rgba(255,255,255,0.08)";
                    return (
                      <li key={cityReg.region_key}>
                        <button
                          type="button"
                          onClick={() =>
                            void loadDominioState({
                              month: overview.month,
                              scope: "city",
                              state: overview.state,
                              city: cityReg.region_key,
                            })
                          }
                          style={{ borderColor }}
                          className="flex w-full items-center justify-between gap-3 rounded-xl border bg-[#09090B] px-4 py-3 text-left transition-colors hover:bg-[#141418] cursor-pointer"
                        >
                          <div className="min-w-0 space-y-1">
                            <p className="truncate font-serif text-lg text-[#F5F5F7]">
                              {cityReg.region_label}
                            </p>
                            {hasActivity ? (
                              cityReg.is_tied ? (
                                <p className="font-mono text-[11px] text-[#a3a3a3]">
                                  Empate no 1.º · {cityReg.dominance_pct}%
                                </p>
                              ) : cityReg.leader ? (
                                <p className="inline-flex items-center gap-1.5 font-mono text-[11px]">
                                  <span
                                    aria-hidden="true"
                                    className="size-2 rounded-full"
                                    style={{
                                      backgroundColor:
                                        cityReg.leader.accent_color,
                                    }}
                                  />
                                  <span
                                    style={{
                                      color: cityReg.leader.accent_color,
                                    }}
                                  >
                                    {cityReg.leader.vulgo}
                                  </span>
                                  <span className="text-[#F5F5F7] tabular-nums">
                                    · {cityReg.dominance_pct}%
                                  </span>
                                </p>
                              ) : null
                            ) : (
                              <p className="font-mono text-[10px] text-[#8E8E93]">
                                Abrir mapa ampliado →
                              </p>
                            )}
                          </div>
                          <ChevronRight
                            className="size-4 shrink-0 text-[#8E8E93]"
                            aria-hidden="true"
                          />
                        </button>
                      </li>
                    );
                  })}
                </ul>
              ) : (
                <p className="rounded-xl border border-white/[0.06] bg-black/40 p-4 font-mono text-xs text-[#8E8E93]">
                  Nenhuma cidade com atividade registrada ainda neste estado.
                </p>
              )}
            </section>
          ) : (
            <div className="space-y-4">
              {activeMunicipalSvg ? (
                <div className="flex flex-wrap items-center justify-between gap-2 border border-[#222222] bg-[#111111] px-3 py-2">
                  <span className="font-mono text-[10px] tracking-[0.14em] text-[#8E8E93] uppercase">
                    Visualização municipal
                  </span>
                  <div className="flex items-center gap-1.5">
                    <button
                      type="button"
                      onClick={() => setCityVisualMode("hex")}
                      aria-pressed={cityVisualMode === "hex"}
                      className={cn(
                        "inline-flex items-center gap-1.5 border px-2.5 py-1 font-mono text-[10px] uppercase transition-colors cursor-pointer",
                        cityVisualMode === "hex"
                          ? "border-white bg-white text-[#0b0b0b] font-medium"
                          : "border-[#222222] bg-[#0b0b0b] text-[#8E8E93] hover:text-[#f4f1ea]"
                      )}
                    >
                      <Hexagon className="size-3" aria-hidden="true" />
                      <span>Bairros &amp; Ruas</span>
                    </button>
                    <button
                      type="button"
                      onClick={() => setCityVisualMode("svg")}
                      aria-pressed={cityVisualMode === "svg"}
                      className={cn(
                        "inline-flex items-center gap-1.5 border px-2.5 py-1 font-mono text-[10px] uppercase transition-colors cursor-pointer",
                        cityVisualMode === "svg"
                          ? "border-white bg-white text-[#0b0b0b] font-medium"
                          : "border-[#222222] bg-[#0b0b0b] text-[#8E8E93] hover:text-[#f4f1ea]"
                      )}
                    >
                      <Layers className="size-3" aria-hidden="true" />
                      <span>Bairros (SVG)</span>
                    </button>
                  </div>
                </div>
              ) : null}

              {activeMunicipalSvg && cityVisualMode === "svg" ? (
                <DominioMapSvg
                  mapDef={activeMunicipalSvg}
                  regions={overview.regions}
                  mode={mapMode}
                  unlockedIds={unlockedSet}
                  selectedRegionId={selectedRegionKey}
                  onSelectRegion={setSelectedRegionKey}
                  month={overview.month}
                  topLeaderLabel={topLeaderLabel}
                  territorialTotal={
                    overview.influence_summary.territorial_influence
                  }
                />
              ) : (
                <DominioHexMap
                  cityName={
                    currentCityLabel ??
                    overview.city ??
                    "Cidade"
                  }
                  stateCode={overview.state ?? "BR"}
                  cityCenter={
                    overview.city_center ??
                    resolveFallbackCityCenter(overview.state, overview.city)
                  }
                  hexCells={overview.hex_cells ?? []}
                  neighborhoodZones={overview.neighborhood_zones ?? []}
                  month={overview.month}
                  onReturnNational={() =>
                    void loadDominioState({ month: overview.month, scope: "br" })
                  }
                />
              )}

              {/* Lista complementar oficial de bairros / cobertura municipal quando a cidade não usa SVG */}
              {!activeMunicipalSvg ? (
                <section
                  aria-label="Ranking territorial em lista da cidade"
                  className="rounded-2xl border border-white/[0.08] bg-[#111113] p-5 sm:p-6 space-y-4"
                >
                  <div className="flex flex-wrap items-center justify-between gap-2 border-b border-white/[0.08] pb-3">
                    <div className="flex items-center gap-2 min-w-0">
                      <List className="size-4 shrink-0 text-[#D0BD65]" aria-hidden="true" />
                      <h2 className="truncate font-serif text-xl sm:text-2xl text-[#F5F5F7]">
                        {overview.regions.length > 0
                          ? `Bairros em lista (${currentCityEntry?.city_name ?? overview.city} / ${overview.state})`
                          : `Cobertura municipal (${currentCityEntry?.city_name ?? overview.city} / ${overview.state})`}
                      </h2>
                    </div>
                    <span className="shrink-0 rounded-full border border-white/15 px-2.5 py-0.5 font-mono text-[10px] text-[#8E8E93] uppercase">
                      {overview.regions.length > 0
                        ? "Mapa SVG ainda não ativado"
                        : "Modo Municipal · Sem SVG"}
                    </span>
                  </div>

                  <p className="text-xs leading-relaxed text-[#8E8E93]">
                    {overview.regions.length > 0
                      ? "Veja acima o mapa urbano por regiões (~750 m) e abaixo o resumo por bairro."
                      : "Veja acima o mapa urbano por regiões (~750 m) e abaixo o ranking da cidade."}
                  </p>

                  {overview.regions.length > 0 ? (
                    <ul className="divide-y divide-white/[0.06]">
                      {overview.regions.map((reg) => {
                        const unlocked = unlockedSet.has(reg.region_key);
                        return (
                          <li
                            key={reg.region_key}
                            className="flex flex-wrap items-center justify-between gap-3 py-3 text-xs"
                          >
                            <div className="flex items-center gap-2">
                              <MapPin className="size-3.5 text-[#8E8E93]" aria-hidden="true" />
                              <span className="font-medium text-[#F5F5F7]">
                                {reg.region_label}
                              </span>
                              {mapMode === "fog_of_war" && unlocked ? (
                                <span className="rounded bg-[#D0BD65]/20 px-1.5 py-0.5 font-mono text-[10px] text-[#D0BD65]">
                                  Desbloqueado
                                </span>
                              ) : null}
                            </div>

                            <div className="font-mono text-[11px] text-[#8E8E93]">
                              {reg.leader ? (
                                (() => {
                                  const leaderSlug = resolveSafeVulgoSlug(
                                    reg.leader.vulgo_slug,
                                    reg.leader.vulgo
                                  );
                                  return (
                                    <span>
                                      Líder:{" "}
                                      {leaderSlug ? (
                                        <Link
                                          href={`/vulgo/${leaderSlug}`}
                                          className="font-semibold underline-offset-4 hover:underline"
                                          style={{ color: reg.leader.accent_color }}
                                        >
                                          {reg.leader.vulgo}
                                        </Link>
                                      ) : (
                                        <strong
                                          style={{ color: reg.leader.accent_color }}
                                        >
                                          {reg.leader.vulgo}
                                        </strong>
                                      )}{" "}
                                      ·{" "}
                                      <strong className="text-[#F5F5F7] tabular-nums">
                                        {reg.dominance_pct}%
                                      </strong>
                                    </span>
                                  );
                                })()
                              ) : (
                                <span>Sem atividade no mês</span>
                              )}
                            </div>
                          </li>
                        );
                      })}
                    </ul>
                  ) : overview.rankings.length > 0 ? (
                    <ul className="divide-y divide-white/[0.06]">
                      {overview.rankings.map((entry, idx) => (
                        <li
                          key={entry.participant_id}
                          className="flex flex-wrap items-center justify-between gap-3 py-3 text-xs"
                        >
                          <div className="flex items-center gap-2">
                            <span className="font-mono text-[11px] text-[#8E8E93]">
                              #{idx + 1}
                            </span>
                            <span
                              aria-hidden="true"
                              className="size-2 rounded-full"
                              style={{ backgroundColor: entry.accent_color }}
                            />
                            {(() => {
                              const entrySlug = resolveSafeVulgoSlug(
                                entry.vulgo_slug,
                                entry.vulgo
                              );
                              return entrySlug ? (
                                <Link
                                  href={`/vulgo/${entrySlug}`}
                                  style={{ color: entry.accent_color }}
                                  className="font-medium underline-offset-4 hover:underline"
                                >
                                  {entry.vulgo}
                                </Link>
                              ) : (
                                <span
                                  style={{ color: entry.accent_color }}
                                  className="font-medium"
                                >
                                  {entry.vulgo}
                                </span>
                              );
                            })()}
                          </div>
                          <div className="font-mono text-xs text-[#F5F5F7] tabular-nums">
                            {entry.dominance_pct}%
                          </div>
                        </li>
                      ))}
                    </ul>
                  ) : (
                    <p className="rounded-xl border border-white/[0.06] bg-black/40 p-4 font-mono text-xs text-[#8E8E93]">
                      Nenhuma marca registrada aqui ainda.
                    </p>
                  )}
                </section>
              ) : null}
            </div>
          )}

          {/* Detalhe da região selecionada no mapa (disputa completa por vulgo) */}
          {selectedRegionSummary ? (
            <div
              data-testid="dominio-selected-region-detail"
              className="rounded-xl border border-white/15 bg-[#111113] p-4 space-y-4"
            >
              <div className="flex flex-wrap items-start justify-between gap-3">
                <div className="space-y-1">
                  <div className="flex flex-wrap items-center gap-2">
                    <p className="font-mono text-[10px] tracking-[0.14em] text-[#8E8E93] uppercase">
                      Território selecionado
                    </p>
                    {selectedRegionSummary.is_tied ? (
                      <span className="border border-[#a3a3a3]/60 bg-white/5 px-2 py-0.5 font-mono text-[10px] uppercase text-[#a3a3a3]">
                        Empate no 1.º lugar
                      </span>
                    ) : null}
                  </div>
                  <p className="font-serif text-2xl text-[#F5F5F7]">
                    {selectedRegionSummary.region_label}
                  </p>
                  <p className="font-mono text-xs text-[#8E8E93]">
                    {selectedRegionSummary.total_force > 0 ? (
                      selectedRegionSummary.is_tied ? (
                        <>
                          Empate exato no topo ·{" "}
                          <strong className="text-[#F5F5F7] tabular-nums">
                            {selectedRegionSummary.dominance_pct}%
                          </strong>
                        </>
                      ) : selectedRegionSummary.leader ? (
                        (() => {
                          const selSlug = resolveSafeVulgoSlug(
                            selectedRegionSummary.leader.vulgo_slug,
                            selectedRegionSummary.leader.vulgo
                          );
                          return (
                            <>
                              Líder:{" "}
                              {selSlug ? (
                                <Link
                                  href={`/vulgo/${selSlug}`}
                                  className="font-semibold underline underline-offset-4 hover:opacity-85"
                                  style={{
                                    color:
                                      selectedRegionSummary.leader.accent_color,
                                  }}
                                >
                                  {selectedRegionSummary.leader.vulgo}
                                </Link>
                              ) : (
                                <strong
                                  style={{
                                    color:
                                      selectedRegionSummary.leader.accent_color,
                                  }}
                                >
                                  {selectedRegionSummary.leader.vulgo}
                                </strong>
                              )}{" "}
                              ·{" "}
                              <strong className="text-[#F5F5F7] tabular-nums">
                                {selectedRegionSummary.dominance_pct}%
                              </strong>
                            </>
                          );
                        })()
                      ) : null
                    ) : (
                      "Nenhuma marca registrada aqui ainda."
                    )}
                  </p>
                </div>

                {overview.scope === "br" ? (
                  <div className="w-full sm:w-64">
                    <CityCombobox
                      ariaLabel={`Buscar cidade em ${selectedRegionSummary.region_label}`}
                      placeholder={`Buscar cidade em ${selectedRegionSummary.region_key}...`}
                      emptyOptionLabel="Ver Brasil inteiro"
                      value=""
                      onChange={(val) => handleSelectCityValue(val)}
                      options={citiesCatalog
                        .filter(
                          (c) =>
                            c.state_code === selectedRegionSummary.region_key
                        )
                        .map((c) => ({
                          value: `${c.state_code}:${c.city_slug}`,
                          label: c.city_name,
                          badge: c.coverage === "svg_map" ? "SVG" : undefined,
                          searchText: `${c.city_name} ${c.city_slug}`,
                        }))}
                    />
                  </div>
                ) : null}
              </div>

              {/* Lista ordenada de todos os nomes presentes na região (apenas % Moral) */}
              {selectedRegionSummary.participants &&
              selectedRegionSummary.participants.length > 0 ? (
                <div className="border-t border-white/[0.08] pt-3 space-y-2">
                  <p className="font-mono text-[10px] tracking-[0.14em] text-[#8E8E93] uppercase">
                    Disputa por espaço nesta região (% Moral)
                  </p>
                  <ol className="divide-y divide-white/[0.06]">
                    {selectedRegionSummary.participants.map((part, idx) => {
                      const partSlug = resolveSafeVulgoSlug(
                        part.vulgo_slug,
                        part.vulgo
                      );
                      return (
                        <li
                          key={part.participant_id}
                          className="flex items-center justify-between gap-3 py-2 text-xs"
                        >
                          <div className="flex min-w-0 items-center gap-2.5">
                            <span className="w-5 shrink-0 font-mono text-[10px] text-[#8E8E93]">
                              #{idx + 1}
                            </span>
                            <span
                              aria-hidden="true"
                              className="size-2.5 shrink-0 rounded-full"
                              style={{ backgroundColor: part.accent_color }}
                            />
                            {partSlug ? (
                              <Link
                                href={`/vulgo/${partSlug}`}
                                style={{ color: part.accent_color }}
                                className="truncate font-medium underline-offset-4 hover:underline"
                              >
                                {part.vulgo}
                              </Link>
                            ) : (
                              <span
                                style={{ color: part.accent_color }}
                                className="truncate font-medium"
                              >
                                {part.vulgo}
                              </span>
                            )}
                          </div>
                          <span className="shrink-0 font-mono text-xs font-medium text-[#F5F5F7] tabular-nums">
                            {part.pct}%
                          </span>
                        </li>
                      );
                    })}
                  </ol>
                </div>
              ) : null}
            </div>
          ) : null}

          {/* Bloco discreto "Na rua" — sugestões abertas de uso abaixo do mapa */}
          <details
            data-testid="dominio-na-rua-block"
            className="group rounded-xl border border-white/[0.08] bg-[#111113]"
          >
            <summary className="flex cursor-pointer list-none items-center justify-between gap-3 px-4 py-3.5 select-none [&::-webkit-details-marker]:hidden">
              <div className="min-w-0 space-y-0.5">
                <p className="font-mono text-[10px] tracking-[0.2em] text-[#6FA3B8] uppercase">
                  NA RUA
                </p>
                <p className="text-xs text-[#F5F5F7]/85">
                  O mapa só registra. O que você faz com ele é por sua conta.
                </p>
              </div>
              <ChevronDown
                className="size-4 shrink-0 text-[#8E8E93] transition-transform duration-200 group-open:rotate-180"
                aria-hidden="true"
              />
            </summary>

            <ul className="space-y-2.5 border-t border-white/[0.06] px-4 py-3.5 text-xs leading-relaxed text-[#8E8E93]">
              <li>
                <strong className="text-[#F5F5F7]">Sozinho:</strong> Escolha
                uma zona já acesa e vire para a sua cor — ou tente pintar o
                máximo de bairros que conseguir.
              </li>
              <li>
                <strong className="text-[#F5F5F7]">X1:</strong> Combine um
                prazo com outro vulgo para ver quem fecha com uma zona neutra
                acesa.
              </li>
              <li>
                <strong className="text-[#F5F5F7]">Em grupo:</strong> Dá para
                dividir um único vulgo coletivo ou usar cada um o seu com uma
                sigla em comum (ex:{" "}
                <code className="font-mono text-[#F5F5F7]/90">SombraZN</code>,{" "}
                <code className="font-mono text-[#F5F5F7]/90">VorazZN</code>).
              </li>
              <li>
                <strong className="text-[#F5F5F7]">Mesmo ponto:</strong> Junte
                uma galera num bairro ou praça no fim de semana para ver quem
                segura o território até domingo.
              </li>
            </ul>
          </details>
        </div>

        {/* Ranking Mensal Sincronizado (NACIONAL | LOCAL) — Apenas Moral em Porcentagem (%) */}
        <div className="space-y-4">
          <aside
            aria-label="Classificação mensal do DOMÍNIO"
            data-testid="dominio-ranking-card"
            className="rounded-2xl border border-white/[0.08] bg-[#111113] p-5 sm:p-6 space-y-4"
          >
            <div className="space-y-2.5 border-b border-white/[0.08] pb-3.5">
              <div className="flex flex-wrap items-center justify-between gap-2">
                <h2 className="inline-flex min-w-0 items-center gap-2 font-mono text-xs tracking-[0.12em] text-[#F5F5F7] uppercase">
                  <Trophy
                    className="size-4 shrink-0 text-[#D0BD65]"
                    aria-hidden="true"
                  />
                  <span className="truncate">{rankingHeaderTitle}</span>
                </h2>

                <div
                  role="tablist"
                  aria-label="Escopo do Ranking"
                  data-testid="dominio-ranking-toggle"
                  className="inline-flex shrink-0 items-center border border-white/15 bg-[#09090B]"
                >
                  <button
                    type="button"
                    role="tab"
                    aria-selected={
                      overview.scope === "br" || rankingScope === "national"
                    }
                    onClick={() => void handleToggleRankingScope("national")}
                    className={cn(
                      "px-2.5 py-1 font-mono text-[10px] tracking-[0.08em] uppercase transition-colors cursor-pointer",
                      overview.scope === "br" || rankingScope === "national"
                        ? "bg-[#6FA3B8] font-medium text-[#0c0c0c]"
                        : "text-[#8E8E93] hover:text-[#F5F5F7]"
                    )}
                  >
                    NACIONAL
                  </button>
                  <button
                    type="button"
                    role="tab"
                    disabled={overview.scope === "br"}
                    aria-selected={
                      overview.scope !== "br" && rankingScope === "local"
                    }
                    onClick={() => void handleToggleRankingScope("local")}
                    className={cn(
                      "px-2.5 py-1 font-mono text-[10px] tracking-[0.08em] uppercase transition-colors cursor-pointer disabled:cursor-not-allowed disabled:opacity-40",
                      overview.scope !== "br" && rankingScope === "local"
                        ? "bg-[#6FA3B8] font-medium text-[#0c0c0c]"
                        : "text-[#8E8E93] hover:text-[#F5F5F7]"
                    )}
                  >
                    LOCAL
                  </button>
                </div>
              </div>

              <div className="flex items-center justify-between gap-2">
                <p className="font-mono text-[11px] text-[#8E8E93]">
                  Moral em circulação (%)
                </p>
                <span className="font-mono text-[10px] text-[#8E8E93] uppercase">
                  {seasonLabelShort}
                </span>
              </div>
            </div>

            {displayedRankings.length === 0 ? (
              <div className="space-y-4 py-2">
                <p className="text-xs leading-relaxed text-[#8E8E93]">
                  Nenhuma marca registrada aqui ainda em {seasonLabelLong}.
                  Crave alfinetes com GPS nas obras para abrir a disputa do mês.
                </p>

                <div className="rounded-xl border border-white/[0.06] bg-black/40 p-4 space-y-2">
                  <p className="font-mono text-[10px] tracking-[0.14em] text-[#8E8E93] uppercase">
                    Como funciona
                  </p>
                  <ul className="space-y-1.5 text-xs leading-relaxed text-[#8E8E93]">
                    <li>
                      • Acessos via QR Code, obras ativas e interações somam
                      Moral e iluminam bairros e zonas aproximadas (~750 m) com
                      a cor do nome líder.
                    </li>
                    <li>
                      • Sua localização exata nunca é salva — apenas a região
                      aproximada (~750 m).
                    </li>
                    <li>
                      • Use os níveis Nacional, Estadual e Bairros &amp; Ruas
                      para explorar qualquer cidade.
                    </li>
                  </ul>
                </div>
              </div>
            ) : (
              <ol className="divide-y divide-white/[0.06]">
                {displayedRankings.map((entry, idx) => (
                  <li
                    key={entry.participant_id}
                    className="flex items-center justify-between gap-3 py-3"
                  >
                    <div className="flex min-w-0 items-center gap-3">
                      <span className="w-6 shrink-0 font-mono text-xs text-[#8E8E93] tabular-nums">
                        {String(idx + 1).padStart(2, "0")}
                      </span>
                      <span
                        aria-hidden="true"
                        className="size-2.5 shrink-0 rounded-full"
                        style={{ backgroundColor: entry.accent_color }}
                      />
                      {(() => {
                        const entrySlug = resolveSafeVulgoSlug(
                          entry.vulgo_slug,
                          entry.vulgo
                        );
                        return entrySlug ? (
                          <Link
                            href={`/vulgo/${entrySlug}`}
                            style={{ color: entry.accent_color }}
                            className="truncate font-medium text-sm underline-offset-4 hover:underline"
                          >
                            {entry.vulgo}
                          </Link>
                        ) : (
                          <span
                            style={{ color: entry.accent_color }}
                            className="truncate font-medium text-sm"
                          >
                            {entry.vulgo}
                          </span>
                        );
                      })()}
                    </div>

                    <span className="shrink-0 font-mono text-sm font-medium text-[#F5F5F7] tabular-nums">
                      {entry.dominance_pct}%
                    </span>
                  </li>
                ))}
              </ol>
            )}
          </aside>
        </div>
      </div>
    </div>
  );
}
