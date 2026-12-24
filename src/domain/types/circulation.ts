export type ParticipantStatus = "active" | "restricted";

/** Campos complementares opcionais da ficha técnica da obra (Seção 9.5). */
export interface ArtworkTechnicalSheet {
  readonly technique?: string;
  readonly dimensions?: string;
  readonly year?: string;
  readonly support?: string;
  readonly edition?: string;
  readonly notes?: string;
}

export type ArtworkStatus = "pending" | "published" | "hidden" | "deleted";

export type V4MediaBucket =
  | "iskra-media-public"
  | "iskra-media-private"
  | "iskra-media-quarantine";

export type ArtworkMediaBucket = "iskra-media-public" | "iskra-media-private";

export interface Participant {
  readonly id: string;
  readonly vulgo: string;
  readonly vulgo_slug: string;
  readonly accent_color: string | null;
  readonly status: ParticipantStatus;
  readonly created_at: string;
}

/**
 * Uso estritamente SERVER-ONLY. Jamais serializar ou expor em respostas HTTP ou logs.
 */
export interface ParticipantCredentialsRecord {
  readonly participant_id: string;
  readonly pin_hash: string;
  readonly failed_attempts: number;
  readonly locked_until: string | null;
  readonly updated_at: string;
}

export interface Neighborhood {
  readonly id: string;
  readonly state_code: string;
  readonly city_name: string;
  readonly city_slug: string;
  readonly name: string;
  readonly slug: string;
  readonly svg_region_id: string | null;
  readonly active: boolean;
  readonly display_order: number;
  readonly created_at: string;
}

export interface CityMap {
  readonly id: string;
  readonly state_code: string;
  readonly city_slug: string;
  readonly city_name: string;
  readonly svg_asset_path: string;
  readonly map_active: boolean;
  readonly created_at: string;
  readonly updated_at: string;
}

export interface V4Artwork {
  readonly id: string;
  readonly participant_id: string;
  readonly neighborhood_id: string;
  readonly qr_code: string;
  readonly slug: string;
  readonly title: string;
  readonly description: string;
  readonly materials: string | null;
  readonly technical_sheet: ArtworkTechnicalSheet | null;
  readonly status: ArtworkStatus;
  readonly audio_bucket: ArtworkMediaBucket | null;
  readonly audio_path: string | null;
  readonly audio_title: string | null;
  readonly print_available: boolean;
  readonly print_price_cents: number | null;
  readonly print_info: string | null;
  readonly created_at: string;
  readonly updated_at: string;
}

export interface V4ArtworkImage {
  readonly id: string;
  readonly artwork_id: string;
  readonly bucket: ArtworkMediaBucket;
  readonly path: string;
  readonly position: 0 | 1 | 2;
  readonly width: number;
  readonly height: number;
  readonly file_hash: string | null;
  readonly created_at: string;
}

/** Uso estritamente administrativo / servidor (Seção 9.7). */
export interface V4ArtworkContact {
  readonly artwork_id: string;
  readonly contact_value: string;
  readonly created_at: string;
}

export interface V4AdminAuditLog {
  readonly id: string;
  readonly admin_id: string;
  readonly action: string;
  readonly entity_type: string;
  readonly entity_id: string;
  readonly changes: Record<string, unknown>;
  readonly reason: string | null;
  readonly created_at: string;
}

export interface DeclaredUploadFileSpec {
  readonly slot: "image" | "audio";
  readonly position?: 0 | 1 | 2;
  readonly quarantine_path: string;
  readonly mime_type: string;
  readonly size_bytes: number;
  readonly filename?: string;
}

export interface UploadSessionRecord {
  readonly id: string;
  readonly vulgo_slug: string;
  readonly network_hash: string;
  readonly declared_files: readonly DeclaredUploadFileSpec[];
  readonly status: "authorized" | "completed" | "aborted" | "expired";
  readonly expires_at: string;
  readonly created_at: string;
  readonly completed_at: string | null;
}

/** DTO público para listagens e páginas (/ , /obra/[slug], /vulgo/[vulgo_slug]) */
export interface PublicArtworkImageDTO {
  readonly id: string;
  readonly position: 0 | 1 | 2;
  readonly url: string;
  readonly width: number;
  readonly height: number;
}

export interface PublicArtworkDTO {
  readonly id: string;
  readonly slug: string;
  readonly qr_code: string;
  readonly qr_url: string;
  readonly title: string;
  readonly description: string;
  readonly materials?: string | null;
  readonly technical_sheet?: ArtworkTechnicalSheet | null;
  readonly status: ArtworkStatus;
  readonly created_at: string;
  readonly participant: {
    readonly vulgo: string;
    readonly vulgo_slug: string;
    readonly accent_color: string;
  };
  readonly neighborhood: {
    readonly id: string;
    readonly state_code: string;
    readonly city_name: string;
    readonly city_slug: string;
    readonly name: string;
    readonly slug: string;
  };
  readonly images: readonly PublicArtworkImageDTO[];
  readonly audio: {
    readonly url: string;
    readonly title: string | null;
  } | null;
  readonly print: {
    readonly available: boolean;
    readonly price_cents: number | null;
    readonly info: string | null;
  } | null;
}

export interface PublicParticipantProfileDTO {
  readonly vulgo: string;
  readonly vulgo_slug: string;
  readonly accent_color: string;
  readonly created_at: string;
  readonly artworks: readonly PublicArtworkDTO[];
}
