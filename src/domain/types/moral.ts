import type { ArtworkTechnicalSheet } from "./circulation";

export type ArtworkPinStatus = "active" | "removed";

export type ArtworkPinStyle = "stamp" | "tape" | "tag" | "cover";

export interface ArtworkPinPlacement {
  /** Posição horizontal proporcional (0..1) em relação à imagem original. */
  readonly x: number;
  /** Posição vertical proporcional (0..1) em relação à imagem original. */
  readonly y: number;
  /** Escala visual do selo/intervenção (0.35..3.0 — permite inclusive cobrir a obra). */
  readonly scale: number;
  /** Rotação em graus (-45..45). */
  readonly rotation: number;
  /** Estilo visual da camada de intervenção. */
  readonly style: ArtworkPinStyle;
  /** Mensagem curta "Um salve" associada ao alfinete (máx. 140 caracteres). */
  readonly note?: string | null;
}

export interface ArtworkPinRecord {
  readonly id: string;
  readonly artwork_id: string;
  readonly participant_id: string;
  readonly status: ArtworkPinStatus;
  readonly placement_data: ArtworkPinPlacement;
  readonly salve?: string | null;
  readonly hex_cell_id?: string | null;
  readonly detected_state_code?: string | null;
  readonly detected_city_slug?: string | null;
  readonly detected_neighborhood_id?: string | null;
  readonly created_at: string;
  readonly removed_at: string | null;
}

export interface PublicArtworkPinItem {
  readonly id: string;
  readonly participant_vulgo: string;
  readonly participant_vulgo_slug: string;
  readonly participant_accent_color: string;
  readonly placement: ArtworkPinPlacement;
  /** Mensagem opcional "Um salve" (máx. 140 chars), exibida apenas no popover do alfinete. */
  readonly salve?: string | null;
  readonly created_at: string;
  readonly is_mine: boolean;
}

export interface ArtworkPinsStateDTO {
  readonly artwork_id: string;
  /** Hype público: COUNT(*) dos alfinetes ativos da obra. */
  readonly hype: number;
  /** Se o participante atual está autenticado na sessão por vulgo + PIN. */
  readonly viewer_authenticated: boolean;
  /** Vulgo do participante autenticado (quando autenticado). */
  readonly viewer_vulgo: string | null;
  /** True quando o participante autenticado é o autor da obra (proibido autoalfinetar). */
  readonly viewer_is_author: boolean;
  /**
   * Autorização histórica por obra (mantida para compatibilidade de metadado).
   */
  readonly viewer_has_unlocked: boolean;
  /** True se o participante possui alfinete ativo nesta obra neste momento. */
  readonly viewer_has_active_pin: boolean;
  readonly viewer_active_pin_id: string | null;
  /** True se esta obra está salva na Coleção independente (`collection_items`) do visitante. */
  readonly viewer_in_collection?: boolean;
  /** Lista pública de alfinetes ativos da obra (revelada no front via toggle "Ver salves"). */
  readonly pins: readonly PublicArtworkPinItem[];
}

export interface CreateArtworkPinResult {
  readonly pin_id: string;
  readonly artwork_id: string;
  readonly participant_id: string;
  readonly status: "active";
  readonly placement_data: ArtworkPinPlacement;
  readonly created_at: string;
  readonly is_first_pin: boolean;
  readonly hype_count: number;
}

export interface RemoveArtworkPinResult {
  readonly removed_pin_id: string;
  readonly removed_at: string;
  readonly hype_count: number;
}

export interface ArtworkCollectionEntryRecord {
  readonly id: string;
  readonly participant_id: string;
  readonly artwork_id: string;
  readonly first_pin_id: string | null;
  readonly acquired_at: string;
}

export interface CollectionArtworkItemDTO {
  readonly entry_id: string;
  readonly acquired_at: string;
  readonly artwork_id: string;
  readonly slug: string;
  readonly title: string;
  readonly description: string;
  readonly materials: string | null;
  readonly technical_sheet: ArtworkTechnicalSheet | null;
  /** Imagem ORIGINAL da obra — jamais a composição com alfinetes (Seção 7.4). */
  readonly original_image_url: string | null;
  readonly artist: {
    readonly vulgo: string;
    readonly vulgo_slug: string;
    readonly accent_color: string;
  };
  readonly territory: {
    readonly neighborhood_name: string;
    readonly city_name: string;
    readonly state_code: string;
  };
  readonly has_active_pin: boolean;
}

export interface ParticipantCollectionDTO {
  readonly participant: {
    readonly vulgo: string;
    readonly vulgo_slug: string;
    readonly accent_color: string;
  };
  readonly total_items: number;
  readonly items: readonly CollectionArtworkItemDTO[];
}

export type ActivityEventType =
  | "production_published"
  | "recognition_pin_received"
  | "circulation_pin_created";

export type MoralPillar = "production" | "recognition" | "circulation";

export interface ParticipantActivityEventRecord {
  readonly id: string;
  readonly participant_id: string;
  readonly actor_participant_id: string;
  readonly artwork_id: string | null;
  readonly event_type: ActivityEventType;
  readonly pillar: MoralPillar;
  readonly source_table: string;
  readonly source_id: string;
  readonly valid: boolean;
  readonly created_at: string;
  readonly reversed_at: string | null;
}

/**
 * Contrato PÚBLICO de Moral (Seção 8.8):
 * expõe EXCLUSIVAMENTE o valor consolidado, sem pilares, marcos ou fórmula.
 */
export interface PublicParticipantMoralDTO {
  readonly vulgo: string;
  readonly vulgo_slug: string;
  readonly moral: number;
}

/**
 * Diagnóstico interno de Moral (restrito ao backend e ao painel `/admin`).
 */
export interface InternalMoralBreakdown {
  readonly production_raw: number;
  readonly circulation_raw: number;
  readonly recognition_raw: number;
  readonly production_milestone: number;
  readonly circulation_milestone: number;
  readonly recognition_milestone: number;
  readonly moral: number;
}
