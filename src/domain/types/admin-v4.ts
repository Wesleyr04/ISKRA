import type {
  ArtworkMediaBucket,
  ArtworkStatus,
  CityMap,
  Neighborhood,
  ParticipantStatus,
  V4AdminAuditLog,
} from "./circulation";

export interface AdminArtworkImageInfo {
  readonly id: string;
  readonly bucket: ArtworkMediaBucket;
  readonly path: string;
  readonly position: 0 | 1 | 2;
  readonly width: number;
  readonly height: number;
  readonly preview_url: string | null;
}

export interface AdminArtworkRow {
  readonly id: string;
  readonly slug: string;
  readonly qr_code: string;
  readonly title: string;
  readonly description: string;
  readonly status: ArtworkStatus;
  readonly participant: {
    readonly id: string;
    readonly vulgo: string;
    readonly vulgo_slug: string;
    readonly status: ParticipantStatus;
    readonly accent_color: string;
  };
  readonly neighborhood: {
    readonly id: string;
    readonly state_code: string;
    readonly city_name: string;
    readonly city_slug: string;
    readonly name: string;
    readonly active: boolean;
  };
  readonly images: readonly AdminArtworkImageInfo[];
  readonly has_private_media: boolean;
  readonly audio_bucket: ArtworkMediaBucket | null;
  readonly audio_path: string | null;
  readonly audio_title: string | null;
  readonly print_available: boolean;
  readonly print_price_cents: number | null;
  readonly print_info: string | null;
  /** Contato privado de `artwork_contacts` (visível exclusivamente a staff autenticado). */
  readonly contact_value: string | null;
  readonly created_at: string;
  readonly updated_at: string;
}

export interface AdminParticipantRow {
  readonly id: string;
  readonly vulgo: string;
  readonly vulgo_slug: string;
  readonly accent_color: string;
  readonly status: ParticipantStatus;
  readonly created_at: string;
  readonly artworks_count: number;
  readonly published_artworks_count: number;
  readonly failed_attempts: number;
  readonly locked_until: string | null;
  /** Contatos associados às obras do participante para verificação humana de recuperação de PIN. */
  readonly recovery_contacts: readonly {
    readonly artwork_id: string;
    readonly artwork_title: string;
    readonly contact_value: string;
    readonly created_at: string;
  }[];
}

export interface AdminTerritoryRow extends Neighborhood {
  readonly boundary_count: number;
  readonly artworks_count: number;
}

export interface AdminSeasonMetrics {
  readonly month: string;
  readonly artworks_by_status: {
    readonly pending: number;
    readonly published: number;
    readonly hidden: number;
    readonly deleted: number;
  };
  readonly prints_available_count: number;
  readonly participants_active: number;
  readonly participants_restricted: number;
  readonly active_neighborhoods: number;
  readonly inactive_neighborhoods: number;
  readonly active_city_maps: number;
  readonly active_boundaries: number;
  readonly scans_total_events: number;
  readonly scans_counted_general: number;
  readonly scans_counted_territorial: number;
  readonly scans_non_localized_general: number;
  readonly scans_rejected_or_duplicate: number;
  readonly localization_rate_pct: number;
}

export interface AdminV4OverviewDTO {
  readonly data_source: "supabase" | "memory";
  readonly month: string;
  readonly available_months: readonly string[];
  readonly metrics: AdminSeasonMetrics;
  readonly artworks: readonly AdminArtworkRow[];
  readonly participants: readonly AdminParticipantRow[];
  readonly neighborhoods: readonly AdminTerritoryRow[];
  readonly city_maps: readonly CityMap[];
  readonly audit_logs: readonly V4AdminAuditLog[];
}
