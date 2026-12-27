export const FEED_CATEGORIES = [
  "video_local",
  "indicacao",
  "processo",
  "nota",
] as const;

export type FeedCategory = (typeof FEED_CATEGORIES)[number];

export const FEED_MEDIA_TYPES = [
  "video",
  "artigo",
  "livro",
  "imagem",
  "texto",
] as const;

export type FeedMediaType = (typeof FEED_MEDIA_TYPES)[number];

export type FeedFilterKey = "all" | FeedCategory;

export interface FeedEntryDTO {
  readonly id: string;
  readonly category: FeedCategory;
  readonly media_type: FeedMediaType | null;
  readonly title: string;
  readonly note: string;
  readonly external_url: string | null;
  readonly source_name: string | null;
  readonly thumbnail_url: string | null;
  readonly media_storage_path: string | null;
  /** URL pública resolvida a partir de `media_storage_path` no bucket `feed-media`. */
  readonly media_url: string | null;
  readonly duration_seconds: number | null;
  readonly file_size_bytes: number | null;
  readonly highlight_timestamp: string | null;
  readonly created_at: string;
}

export interface FeedListResult {
  readonly source: "supabase" | "empty";
  readonly total: number;
  readonly entries: readonly FeedEntryDTO[];
}

export const FEED_CATEGORY_LABELS: Record<FeedCategory, string> = {
  video_local: "Vídeo",
  indicacao: "Indicação",
  processo: "Processo",
  nota: "Nota",
};

export const FEED_FILTER_LABELS: Record<FeedFilterKey, string> = {
  all: "Tudo",
  video_local: "Vídeos",
  indicacao: "Indicações",
  processo: "Processos",
  nota: "Notas",
};

export const FEED_MEDIA_TYPE_LABELS: Record<FeedMediaType, string> = {
  video: "Vídeo",
  artigo: "Artigo",
  livro: "Livro",
  imagem: "Imagem",
  texto: "Texto",
};

export const FEED_MEDIA_BUCKET = "feed-media" as const;

export const FEED_MEDIA_LIMITS = {
  maxVideoBytes: 50 * 1024 * 1024, // 50 MB
  maxImageBytes: 10 * 1024 * 1024, // 10 MB
  allowedVideoMimes: [
    "video/mp4",
    "video/webm",
    "video/quicktime",
  ] as const,
  allowedImageMimes: [
    "image/jpeg",
    "image/png",
    "image/webp",
  ] as const,
} as const;
