import type { CityMap } from "./circulation";

export type LocationScope = "neighborhood" | "city" | "state" | "general";

export type LocationStatus =
  | "verified"
  | "denied"
  | "unavailable"
  | "timeout"
  | "inaccurate"
  | "unsupported"
  | "not_requested";

export interface ResolvedTerritory {
  readonly location_scope: LocationScope;
  readonly detected_neighborhood_id: string | null;
  readonly detected_city_slug: string | null;
  readonly detected_state_code: string | null;
}

/**
 * Registro persistido em `qr_scans` (Seção 9.8).
 * NUNCA contém latitude ou longitude precisas.
 */
export interface QrScanRecord {
  readonly id: string;
  readonly artwork_id: string;
  readonly participant_id: string;
  readonly origin_neighborhood_id: string;
  readonly detected_neighborhood_id: string | null;
  readonly detected_city_slug: string | null;
  readonly detected_state_code: string | null;
  /** Índice hexagonal agregado (~750m, equivalente H3 res 7/8). Nunca lat/lng exatas. */
  readonly hex_cell_id?: string | null;
  readonly location_scope: LocationScope;
  readonly location_status: LocationStatus;
  readonly accuracy_meters: number | null;
  readonly season_month: string;
  readonly session_hash: string;
  readonly counted_for_general_influence: boolean;
  readonly counted_for_dominio: boolean;
  /** Peso interno opcional do evento na fórmula definitiva de Moral (QR = 10, obra ativa = 3, interação = 0.5; padrão 1). */
  readonly moral_weight?: number;
  readonly rejection_reason: string | null;
  readonly created_at: string;
}

export interface RegisterQrScanResult {
  readonly operation_status:
    | "counted"
    | "duplicate"
    | "cap_reached"
    | "rejected"
    | "not_found"
    | "artwork_unavailable";
  readonly artwork_slug: string | null;
  readonly counted_for_general_influence: boolean;
  readonly counted_for_dominio: boolean;
  readonly rejection_reason: string | null;
  readonly location_scope: LocationScope;
  readonly season_month: string;
}

export interface DominioRankingEntry {
  readonly participant_id: string;
  readonly vulgo: string;
  readonly vulgo_slug: string;
  readonly accent_color: string;
  readonly territorial_force: number;
  readonly distinct_artworks: number;
  readonly last_valid_scan_at: string;
  readonly dominance_pct: number;
  readonly capillarity: number;
}

export interface DominioRegionParticipantEntry {
  readonly participant_id: string;
  readonly vulgo: string;
  readonly vulgo_slug: string;
  readonly accent_color: string;
  readonly force: number;
  readonly pct: number;
}

export interface DominioRegionSummary {
  readonly region_key: string;
  readonly region_label: string;
  readonly svg_region_id: string | null;
  readonly total_force: number;
  readonly leader: {
    readonly participant_id: string;
    readonly vulgo: string;
    readonly vulgo_slug: string;
    readonly accent_color: string;
    readonly force: number;
  } | null;
  readonly dominance_pct: number;
  /** `true` quando há empate exato na pontuação do 1.º lugar na região (mapa fica neutro com borda `#a3a3a3`). */
  readonly is_tied?: boolean;
  /** Lista ordenada de todos os vulgos com presença/pontos válidos na região. */
  readonly participants?: readonly DominioRegionParticipantEntry[];
  readonly intensity_level: "inactive" | "contested" | "leading" | "consolidated";
}

export interface DominioInfluenceSummary {
  /** Total de interações válidas (localizadas + não localizadas, sem soma dupla) */
  readonly total_general_influence: number;
  /** Parcela com território identificado e validado (alimenta DOMÍNIO e EXPANSÃO) */
  readonly territorial_influence: number;
  /** Parcela sem localização territorial válida (exibida separadamente) */
  readonly non_localized_general_influence: number;
}

export interface DominioExpansionSummary {
  readonly distinct_states: number;
  readonly distinct_cities: number;
  readonly distinct_neighborhoods: number;
  readonly by_level: {
    readonly neighborhood: number;
    readonly city: number;
    readonly state: number;
  };
}

export interface DominioCityCatalogEntry {
  readonly state_code: string;
  readonly city_slug: string;
  readonly city_name: string;
  readonly coverage: "svg_map" | "neighborhoods" | "city_only";
}

export interface DominioHexCellSummary {
  readonly cell_id: string;
  readonly total_force: number;
  readonly dominance_pct: number;
  readonly is_tied: boolean;
  readonly leader: {
    readonly vulgo: string;
    readonly vulgo_slug: string;
    readonly accent_color: string;
    readonly force: number;
  } | null;
  readonly participants: readonly {
    readonly vulgo: string;
    readonly vulgo_slug: string;
    readonly accent_color: string;
    readonly force: number;
    readonly pct: number;
  }[];
}

export interface DominioNeighborhoodZone {
  readonly neighborhood_id: string;
  readonly neighborhood_name: string;
  readonly center_lat: number;
  readonly center_lng: number;
  readonly geojson_text: string | null;
  readonly total_force: number;
  readonly dominance_pct: number;
  readonly is_tied: boolean;
  readonly leader: {
    readonly vulgo: string;
    readonly vulgo_slug: string;
    readonly accent_color: string;
    readonly force: number;
  } | null;
  readonly participants: readonly {
    readonly vulgo: string;
    readonly vulgo_slug: string;
    readonly accent_color: string;
    readonly force: number;
    readonly pct: number;
  }[];
}

export interface DominioOverviewResponse {
  readonly month: string;
  readonly scope: "br" | "state" | "city";
  readonly state: string | null;
  readonly city: string | null;
  /** Centróide público da cidade selecionada (jamais coordenadas de usuários). */
  readonly city_center?: { readonly lat: number; readonly lng: number } | null;
  readonly has_active_svg_map: boolean;
  readonly city_map: CityMap | null;
  readonly active_city_maps: readonly CityMap[];
  readonly municipal_cities?: readonly DominioCityCatalogEntry[];
  readonly rankings: readonly DominioRankingEntry[];
  readonly regions: readonly DominioRegionSummary[];
  /** Dados exclusivamente agregados por célula hexagonal (~750m) sem timestamps individuais. */
  readonly hex_cells?: readonly DominioHexCellSummary[];
  /** Zonas de bairros agrupadas via PostGIS para o mapa ampliado (`BAIRROS & RUAS`). */
  readonly neighborhood_zones?: readonly DominioNeighborhoodZone[];
  readonly influence_summary: DominioInfluenceSummary;
  readonly expansion_summary: DominioExpansionSummary;
  readonly source: "supabase" | "preview";
}

/**
 * Retorno de `/api/dominio/me` (Névoa de Guerra / Passaporte de Circulação).
 * NUNCA expõe `session_hash` ou o valor do cookie `iskra_vid`.
 */
export interface VisitorPassportResponse {
  readonly month: string;
  readonly unlocked_state_codes: readonly string[];
  readonly unlocked_neighborhood_ids: readonly string[];
  readonly states_unlocked_count: number;
  readonly total_states: 27;
  readonly neighborhoods_unlocked_count: number;
  readonly source: "supabase" | "preview";
}
