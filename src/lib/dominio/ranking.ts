import type { CityMap, Neighborhood, Participant } from "@/domain/types/circulation";
import type {
  DominioCityCatalogEntry,
  DominioExpansionSummary,
  DominioHexCellSummary,
  DominioInfluenceSummary,
  DominioOverviewResponse,
  DominioRankingEntry,
  DominioRegionParticipantEntry,
  DominioRegionSummary,
  QrScanRecord,
} from "@/domain/types/dominio";
import { resolveSafeVulgoColor } from "@/lib/circulation/vulgo-palette";
import { deriveParticipantAccentColor } from "@/lib/circulation/vulgo";
import {
  BRAZIL_REFERENCE_CITIES,
  isValidHexCellId,
  resolveFallbackCityCenter,
} from "@/lib/dominio/hex-grid";
import {
  computeMoralPercentage,
  roundMoralPoints,
} from "@/lib/dominio/moral-formula";

export const BRAZIL_STATES: readonly { readonly code: string; readonly name: string }[] = [
  { code: "AC", name: "Acre" },
  { code: "AL", name: "Alagoas" },
  { code: "AP", name: "Amapá" },
  { code: "AM", name: "Amazonas" },
  { code: "BA", name: "Bahia" },
  { code: "CE", name: "Ceará" },
  { code: "DF", name: "Distrito Federal" },
  { code: "ES", name: "Espírito Santo" },
  { code: "GO", name: "Goiás" },
  { code: "MA", name: "Maranhão" },
  { code: "MT", name: "Mato Grosso" },
  { code: "MS", name: "Mato Grosso do Sul" },
  { code: "MG", name: "Minas Gerais" },
  { code: "PA", name: "Pará" },
  { code: "PB", name: "Paraíba" },
  { code: "PR", name: "Paraná" },
  { code: "PE", name: "Pernambuco" },
  { code: "PI", name: "Piauí" },
  { code: "RJ", name: "Rio de Janeiro" },
  { code: "RN", name: "Rio Grande do Norte" },
  { code: "RS", name: "Rio Grande do Sul" },
  { code: "RO", name: "Rondônia" },
  { code: "RR", name: "Roraima" },
  { code: "SC", name: "Santa Catarina" },
  { code: "SP", name: "São Paulo" },
  { code: "SE", name: "Sergipe" },
  { code: "TO", name: "Tocantins" },
] as const;

interface ParticipantAcc {
  participantId: string;
  force: number;
  artworks: Set<string>;
  lastValidScanAt: string;
  territories: Set<string>;
}

/**
 * Comparador determinístico oficial da Seção 6.8:
 * 1. Maior força acumulada (`COUNT(*) WHERE counted_for_dominio = true`);
 * 2. Maior quantidade de obras distintas (`COUNT(DISTINCT artwork_id)`);
 * 3. Menor `MAX(created_at)` entre os eventos válidos (quem alcançou primeiro a pontuação);
 * 4. Identificador estável `participant_id` para timestamps idênticos.
 */
export function compareRankingEntries(
  a: {
    participant_id: string;
    territorial_force: number;
    distinct_artworks: number;
    last_valid_scan_at: string;
  },
  b: {
    participant_id: string;
    territorial_force: number;
    distinct_artworks: number;
    last_valid_scan_at: string;
  }
): number {
  if (b.territorial_force !== a.territorial_force) {
    return b.territorial_force - a.territorial_force;
  }
  if (b.distinct_artworks !== a.distinct_artworks) {
    return b.distinct_artworks - a.distinct_artworks;
  }
  if (a.last_valid_scan_at !== b.last_valid_scan_at) {
    return a.last_valid_scan_at.localeCompare(b.last_valid_scan_at);
  }
  return a.participant_id.localeCompare(b.participant_id);
}

function resolveIntensityLevel(
  totalForce: number,
  dominancePct: number
): DominioRegionSummary["intensity_level"] {
  if (totalForce <= 0) return "inactive";
  if (dominancePct >= 65) return "consolidated";
  if (dominancePct >= 45) return "leading";
  return "contested";
}

const CITY_DISPLAY_OVERRIDES: Record<string, string> = {
  guaira: "Guaíra",
  "ribeirao-preto": "Ribeirão Preto",
  "sao-paulo": "São Paulo",
  "sao-bernardo-do-campo": "São Bernardo do Campo",
  "sao-caetano-do-sul": "São Caetano do Sul",
  "sao-jose-dos-campos": "São José dos Campos",
  "sao-jose-do-rio-preto": "São José do Rio Preto",
  "sao-sebastiao": "São Sebastião",
  "sao-vicente": "São Vicente",
  "sao-carlos": "São Carlos",
  "sao-manuel": "São Manuel",
  "santo-andre": "Santo André",
  "braganca-paulista": "Bragança Paulista",
  "ribeirao-pires": "Ribeirão Pires",
  "hortolandia": "Hortolândia",
  "paulinia": "Paulínia",
  "guaruja": "Guarujá",
  "guaratingueta": "Guaratinguetá",
  "itanhaem": "Itanhaém",
  "itarare": "Itararé",
  "jundiai": "Jundiaí",
  "maua": "Mauá",
  "mongagua": "Mongaguá",
  "sumare": "Sumaré",
  "tambau": "Tambaú",
  "tatui": "Tatuí",
  "taubate": "Taubaté",
  "cubatao": "Cubatão",
  "marilia": "Marília",
  "aracatuba": "Araçatuba",
  "assis": "Assis",
  "barretos": "Barretos",
  "colina": "Colina",
  "franca": "Franca",
};

const LOWER_CONNECTORS = new Set(["da", "das", "de", "do", "dos", "e"]);

export function formatCityDisplayNameFromSlug(citySlug: string): string {
  const override = CITY_DISPLAY_OVERRIDES[citySlug];
  if (override) return override;
  return citySlug
    .split("-")
    .filter(Boolean)
    .map((word, idx) => {
      if (idx > 0 && LOWER_CONNECTORS.has(word)) return word;
      return word.charAt(0).toUpperCase() + word.slice(1);
    })
    .join(" ");
}

export function computeDominioOverview(params: {
  month: string;
  scope: "br" | "state" | "city";
  state?: string | null;
  city?: string | null;
  cityCenter?: { lat: number; lng: number } | null;
  scans: readonly QrScanRecord[];
  participants: readonly Participant[];
  neighborhoods: readonly Neighborhood[];
  cityMaps: readonly CityMap[];
  cityBoundaries?: readonly { state_code: string; city_slug: string }[];
  source: "supabase" | "preview";
}): DominioOverviewResponse {
  const {
    month,
    scope,
    scans,
    participants,
    neighborhoods,
    cityMaps,
    cityBoundaries = [],
    source,
  } = params;
  const targetState = params.state?.toUpperCase() ?? null;
  const targetCity = params.city ?? null;

  const participantMap = new Map<string, Participant>();
  for (const p of participants) {
    participantMap.set(p.id, p);
  }

  const neighborhoodMap = new Map<string, Neighborhood>();
  for (const n of neighborhoods) {
    neighborhoodMap.set(n.id, n);
  }

  const monthValidScans = scans.filter(
    (s) => s.season_month === month && s.counted_for_general_influence
  );

  // Influência Geral + Não Localizada + Territorial (sem soma dupla — Seção 6.11)
  let territorialInfluence = 0;
  let nonLocalizedInfluence = 0;

  const expStates = new Set<string>();
  const expCities = new Set<string>();
  const expNeighborhoods = new Set<string>();
  const expByLevel = { neighborhood: 0, city: 0, state: 0 };

  for (const s of monthValidScans) {
    if (s.counted_for_dominio && s.location_scope !== "general") {
      territorialInfluence += 1;
      if (s.detected_state_code) expStates.add(s.detected_state_code);
      if (s.detected_state_code && s.detected_city_slug) {
        expCities.add(`${s.detected_state_code}:${s.detected_city_slug}`);
      }
      if (s.detected_neighborhood_id) {
        expNeighborhoods.add(s.detected_neighborhood_id);
      }
      if (s.location_scope === "neighborhood") expByLevel.neighborhood += 1;
      else if (s.location_scope === "city") expByLevel.city += 1;
      else if (s.location_scope === "state") expByLevel.state += 1;
    } else {
      nonLocalizedInfluence += 1;
    }
  }

  const influenceSummary: DominioInfluenceSummary = {
    total_general_influence: monthValidScans.length,
    territorial_influence: territorialInfluence,
    non_localized_general_influence: nonLocalizedInfluence,
  };

  const expansionSummary: DominioExpansionSummary = {
    distinct_states: expStates.size,
    distinct_cities: expCities.size,
    distinct_neighborhoods: expNeighborhoods.size,
    by_level: expByLevel,
  };

  // Filtra eventos territoriais para o escopo selecionado (DOMÍNIO usa SOMENTE counted_for_dominio)
  const scopedDominioScans = monthValidScans.filter((s) => {
    if (!s.counted_for_dominio || s.location_scope === "general") return false;
    if (scope === "br" || scope === "state") {
      if (targetState && s.detected_state_code !== targetState) return false;
      return Boolean(s.detected_state_code);
    }
    // Escopo municipal: exige cidade (e UF se fornecida)
    if (targetState && s.detected_state_code !== targetState) return false;
    if (targetCity && s.detected_city_slug !== targetCity) return false;
    return Boolean(s.detected_city_slug);
  });

  // Ranking geral do recorte
  const participantAccMap = new Map<string, ParticipantAcc>();
  for (const s of scopedDominioScans) {
    let acc = participantAccMap.get(s.participant_id);
    if (!acc) {
      acc = {
        participantId: s.participant_id,
        force: 0,
        artworks: new Set<string>(),
        lastValidScanAt: s.created_at,
        territories: new Set<string>(),
      };
      participantAccMap.set(s.participant_id, acc);
    }
    const weight = s.moral_weight ?? 1;
    acc.force = roundMoralPoints(acc.force + weight);
    acc.artworks.add(s.artwork_id);
    if (s.created_at > acc.lastValidScanAt) {
      acc.lastValidScanAt = s.created_at;
    }
    if (scope === "br" && s.detected_state_code) {
      acc.territories.add(s.detected_state_code);
    } else if (scope === "state" && s.detected_city_slug) {
      acc.territories.add(s.detected_city_slug);
    } else if (scope === "city" && s.detected_neighborhood_id) {
      acc.territories.add(s.detected_neighborhood_id);
    }
  }

  const totalScopedForce = roundMoralPoints(
    scopedDominioScans.reduce((sum, s) => sum + (s.moral_weight ?? 1), 0)
  );
  const rankings: DominioRankingEntry[] = Array.from(participantAccMap.values())
    .map((acc) => {
      const p = participantMap.get(acc.participantId);
      const vulgoSlug = p?.vulgo_slug ?? acc.participantId.slice(0, 8);
      const dominancePct = computeMoralPercentage(acc.force, totalScopedForce);
      return {
        participant_id: acc.participantId,
        vulgo: p?.vulgo ?? "Participante",
        vulgo_slug: vulgoSlug,
        accent_color: resolveSafeVulgoColor(
          p?.accent_color,
          vulgoSlug
        ),
        territorial_force: acc.force,
        distinct_artworks: acc.artworks.size,
        last_valid_scan_at: acc.lastValidScanAt,
        dominance_pct: dominancePct,
        capillarity: acc.territories.size,
      };
    })
    .sort(compareRankingEntries);

  // Construção das regiões (27 UFs em `br`, cidades da UF em `state` ou bairros da cidade em `city`)
  const regions: DominioRegionSummary[] = [];

  if (scope === "br") {
    for (const uf of BRAZIL_STATES) {
      const ufScans = monthValidScans.filter(
        (s) => s.counted_for_dominio && s.detected_state_code === uf.code
      );
      regions.push(
        buildRegionSummary({
          regionKey: uf.code,
          regionLabel: uf.name,
          svgRegionId: uf.code,
          regionScans: ufScans,
          participantMap,
        })
      );
    }
  } else if (scope === "state") {
    const stateCityNames = new Map<string, string>();
    for (const nb of neighborhoods) {
      if (!targetState || nb.state_code === targetState) {
        if (!stateCityNames.has(nb.city_slug)) {
          stateCityNames.set(nb.city_slug, nb.city_name);
        }
      }
    }
    for (const cm of cityMaps) {
      if (cm.map_active && (!targetState || cm.state_code === targetState)) {
        stateCityNames.set(cm.city_slug, cm.city_name);
      }
    }
    for (const b of cityBoundaries) {
      if (!targetState || b.state_code === targetState) {
        if (!stateCityNames.has(b.city_slug)) {
          stateCityNames.set(
            b.city_slug,
            formatCityDisplayNameFromSlug(b.city_slug)
          );
        }
      }
    }
    for (const refCity of BRAZIL_REFERENCE_CITIES) {
      if (!targetState || refCity.state_code === targetState) {
        if (!stateCityNames.has(refCity.city_slug)) {
          stateCityNames.set(refCity.city_slug, refCity.city_name);
        }
      }
    }
    for (const s of scopedDominioScans) {
      if (s.detected_city_slug && !stateCityNames.has(s.detected_city_slug)) {
        stateCityNames.set(
          s.detected_city_slug,
          formatCityDisplayNameFromSlug(s.detected_city_slug)
        );
      }
    }

    for (const [citySlug, cityLabel] of stateCityNames.entries()) {
      const cityScans = scopedDominioScans.filter(
        (s) => s.detected_city_slug === citySlug
      );
      regions.push(
        buildRegionSummary({
          regionKey: citySlug,
          regionLabel: cityLabel,
          svgRegionId: null,
          regionScans: cityScans,
          participantMap,
        })
      );
    }

    regions.sort((a, b) => {
      if (b.total_force !== a.total_force) {
        return b.total_force - a.total_force;
      }
      return a.region_label.localeCompare(b.region_label, "pt-BR");
    });
  } else {
    const cityNeighborhoods = neighborhoods.filter(
      (n) =>
        (!targetState || n.state_code === targetState) &&
        (!targetCity || n.city_slug === targetCity)
    );

    for (const nb of cityNeighborhoods) {
      // Ranking por bairro considera exclusivamente eventos resolvidos no nível neighborhood
      const nbScans = monthValidScans.filter(
        (s) =>
          s.counted_for_dominio && s.detected_neighborhood_id === nb.id
      );
      regions.push(
        buildRegionSummary({
          regionKey: nb.id,
          regionLabel: nb.name,
          svgRegionId: nb.svg_region_id,
          regionScans: nbScans,
          participantMap,
        })
      );
    }
  }

  const activeCityMaps = cityMaps.filter((m) => m.map_active);
  const matchedCityMap =
    scope === "city" && targetState && targetCity
      ? activeCityMaps.find(
          (m) => m.state_code === targetState && m.city_slug === targetCity
        ) ?? null
      : null;

  // Catálogo unificado da Camada 2: mapas SVG ativos + cidades com bairros + cidades com limite municipal ativo ou scans `city`
  const cityCatalogMap = new Map<string, DominioCityCatalogEntry>();
  for (const nb of neighborhoods) {
    const key = `${nb.state_code}:${nb.city_slug}`;
    if (!cityCatalogMap.has(key)) {
      cityCatalogMap.set(key, {
        state_code: nb.state_code,
        city_slug: nb.city_slug,
        city_name: nb.city_name,
        coverage: "neighborhoods",
      });
    }
  }
  for (const cm of activeCityMaps) {
    const key = `${cm.state_code}:${cm.city_slug}`;
    cityCatalogMap.set(key, {
      state_code: cm.state_code,
      city_slug: cm.city_slug,
      city_name: cm.city_name,
      coverage: "svg_map",
    });
  }
  for (const b of cityBoundaries) {
    const key = `${b.state_code}:${b.city_slug}`;
    if (!cityCatalogMap.has(key)) {
      cityCatalogMap.set(key, {
        state_code: b.state_code,
        city_slug: b.city_slug,
        city_name: formatCityDisplayNameFromSlug(b.city_slug),
        coverage: "city_only",
      });
    }
  }
  for (const s of monthValidScans) {
    if (
      s.counted_for_dominio &&
      s.detected_state_code &&
      s.detected_city_slug
    ) {
      const key = `${s.detected_state_code}:${s.detected_city_slug}`;
      if (!cityCatalogMap.has(key)) {
        cityCatalogMap.set(key, {
          state_code: s.detected_state_code,
          city_slug: s.detected_city_slug,
          city_name: formatCityDisplayNameFromSlug(s.detected_city_slug),
          coverage: "city_only",
        });
      }
    }
  }
  for (const refCity of BRAZIL_REFERENCE_CITIES) {
    const key = `${refCity.state_code}:${refCity.city_slug}`;
    if (!cityCatalogMap.has(key)) {
      cityCatalogMap.set(key, {
        state_code: refCity.state_code,
        city_slug: refCity.city_slug,
        city_name: refCity.city_name,
        coverage: "city_only",
      });
    }
  }

  const municipalCities = Array.from(cityCatalogMap.values()).sort((a, b) => {
    const ufCmp = a.state_code.localeCompare(b.state_code);
    if (ufCmp !== 0) return ufCmp;
    return a.city_name.localeCompare(b.city_name, "pt-BR");
  });

  // Agregação Privacy-by-Design por célula hexagonal (~750 m):
  // Apenas totais por vulgo por célula opaca `hx8:<q>:<r>` (zero lat/lng, zero timestamps, zero session_hash).
  const hexGroups = new Map<string, QrScanRecord[]>();
  for (const s of scopedDominioScans) {
    if (isValidHexCellId(s.hex_cell_id)) {
      const list = hexGroups.get(s.hex_cell_id);
      if (list) list.push(s);
      else hexGroups.set(s.hex_cell_id, [s]);
    }
  }

  const hexCells: DominioHexCellSummary[] = Array.from(hexGroups.entries())
    .map(([cellId, cellScans]) => {
      const summary = buildRegionSummary({
        regionKey: cellId,
        regionLabel: cellId,
        svgRegionId: null,
        regionScans: cellScans,
        participantMap,
      });
      return {
        cell_id: cellId,
        total_force: summary.total_force,
        dominance_pct: summary.dominance_pct,
        is_tied: Boolean(summary.is_tied),
        leader: summary.leader
          ? {
              vulgo: summary.leader.vulgo,
              vulgo_slug: summary.leader.vulgo_slug,
              accent_color: summary.leader.accent_color,
              force: summary.leader.force,
            }
          : null,
        participants: (summary.participants ?? []).map((p) => ({
          vulgo: p.vulgo,
          vulgo_slug: p.vulgo_slug,
          accent_color: p.accent_color,
          force: p.force,
          pct: p.pct,
        })),
      };
    })
    .sort((a, b) => {
      if (b.total_force !== a.total_force) {
        return b.total_force - a.total_force;
      }
      return a.cell_id.localeCompare(b.cell_id);
    });

  const resolvedCityCenter =
    scope === "city"
      ? (params.cityCenter ?? resolveFallbackCityCenter(targetState, targetCity))
      : null;

  return {
    month,
    scope,
    state: targetState,
    city: targetCity,
    city_center: resolvedCityCenter,
    has_active_svg_map: scope === "br" ? true : matchedCityMap !== null,
    city_map: matchedCityMap,
    active_city_maps: activeCityMaps,
    municipal_cities: municipalCities,
    rankings,
    regions,
    hex_cells: hexCells,
    influence_summary: influenceSummary,
    expansion_summary: expansionSummary,
    source,
  };
}

function buildRegionSummary(params: {
  regionKey: string;
  regionLabel: string;
  svgRegionId: string | null;
  regionScans: readonly QrScanRecord[];
  participantMap: Map<string, Participant>;
}): DominioRegionSummary {
  const { regionKey, regionLabel, svgRegionId, regionScans, participantMap } =
    params;

  const totalForce = roundMoralPoints(
    regionScans.reduce((sum, s) => sum + (s.moral_weight ?? 1), 0)
  );
  if (totalForce === 0) {
    return {
      region_key: regionKey,
      region_label: regionLabel,
      svg_region_id: svgRegionId,
      total_force: 0,
      leader: null,
      dominance_pct: 0,
      is_tied: false,
      participants: [],
      intensity_level: "inactive",
    };
  }

  const byParticipant = new Map<string, ParticipantAcc>();
  for (const s of regionScans) {
    let acc = byParticipant.get(s.participant_id);
    if (!acc) {
      acc = {
        participantId: s.participant_id,
        force: 0,
        artworks: new Set<string>(),
        lastValidScanAt: s.created_at,
        territories: new Set<string>(),
      };
      byParticipant.set(s.participant_id, acc);
    }
    acc.force = roundMoralPoints(acc.force + (s.moral_weight ?? 1));
    acc.artworks.add(s.artwork_id);
    if (s.created_at > acc.lastValidScanAt) {
      acc.lastValidScanAt = s.created_at;
    }
  }

  const ordered = Array.from(byParticipant.values())
    .map((acc) => ({
      participant_id: acc.participantId,
      territorial_force: acc.force,
      distinct_artworks: acc.artworks.size,
      last_valid_scan_at: acc.lastValidScanAt,
    }))
    .sort(compareRankingEntries);

  const regionParticipants: DominioRegionParticipantEntry[] = ordered.map(
    (entry) => {
      const part = participantMap.get(entry.participant_id);
      const slug = part?.vulgo_slug ?? entry.participant_id.slice(0, 8);
      return {
        participant_id: entry.participant_id,
        vulgo: part?.vulgo ?? "Participante",
        vulgo_slug: slug,
        accent_color: resolveSafeVulgoColor(
          part?.accent_color ?? deriveParticipantAccentColor(slug),
          slug
        ),
        force: entry.territorial_force,
        pct: computeMoralPercentage(entry.territorial_force, totalForce),
      };
    }
  );

  const top = regionParticipants[0];
  const isTied =
    regionParticipants.length >= 2 &&
    regionParticipants[0].force === regionParticipants[1].force;

  return {
    region_key: regionKey,
    region_label: regionLabel,
    svg_region_id: svgRegionId,
    total_force: totalForce,
    leader: {
      participant_id: top.participant_id,
      vulgo: top.vulgo,
      vulgo_slug: top.vulgo_slug,
      accent_color: top.accent_color,
      force: top.force,
    },
    dominance_pct: top.pct,
    is_tied: isTied,
    participants: regionParticipants,
    intensity_level: resolveIntensityLevel(totalForce, top.pct),
  };
}
