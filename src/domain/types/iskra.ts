export type PostFormat =
  | "article"
  | "note"
  | "visual_essay"
  | "discovery"
  | "process"
  | "interview"
  | "reference"
  | "commercial";

export type PostStatus = "draft" | "scheduled" | "published" | "archived";

export type EditorialNoteKind =
  | "observation"
  | "reflection"
  | "recommendation"
  | "reference"
  | "curatorial"
  | "event";

export type BlockLayoutVariant =
  | "default"
  | "wide"
  | "full"
  | "offset_left"
  | "offset_right"
  | "pair";

export type PostBlockType =
  | "paragraph"
  | "heading"
  | "quote"
  | "image"
  | "gallery"
  | "video_embed"
  | "interview_qa"
  | "reference_link"
  | "artwork_callout"
  | "divider";

export interface MediaAsset {
  readonly id: string;
  readonly src: string;
  readonly alt: string;
  readonly caption?: string;
  readonly credit?: string;
  readonly license_info: string;
  readonly width?: number;
  readonly height?: number;
  readonly kind?: "image" | "video";
  readonly is_demo: boolean;
}

export interface Author {
  readonly id: string;
  readonly slug: string;
  readonly name: string;
  readonly role_title: string;
  readonly bio: string;
  readonly is_demo: boolean;
}

export interface Category {
  readonly id: string;
  readonly slug: string;
  readonly name: string;
  readonly description: string;
}

export interface Tag {
  readonly id: string;
  readonly slug: string;
  readonly name: string;
}

export interface PostBlock {
  readonly id: string;
  readonly position: number;
  readonly block_type: PostBlockType;
  readonly layout_variant: BlockLayoutVariant;
  readonly content_text?: string;
  readonly secondary_text?: string;
  readonly media?: MediaAsset;
  readonly gallery_media?: readonly MediaAsset[];
  readonly artwork_slug?: string;
  readonly external_url?: string;
  readonly caption?: string;
  readonly credit?: string;
}

export interface Post {
  readonly id: string;
  readonly slug: string;
  readonly format: PostFormat;
  readonly status: PostStatus;
  readonly title: string;
  readonly subtitle?: string;
  readonly excerpt: string;
  readonly author: Author;
  readonly category: Category;
  readonly tags: readonly Tag[];
  readonly cover_media?: MediaAsset;
  readonly cover_aspect?: "landscape" | "portrait" | "square" | "wide" | "editorial";
  readonly is_macro_featured: boolean;
  readonly macro_priority: number;
  readonly comments_enabled: boolean;
  readonly reading_time_minutes: number;
  readonly published_at: string;
  readonly blocks: readonly PostBlock[];
  readonly related_artist_slugs: readonly string[];
  readonly related_project_slugs: readonly string[];
  readonly related_artwork_slugs: readonly string[];
  readonly related_post_slugs: readonly string[];
  readonly is_demo: boolean;
}

/**
 * Estrutura estritamente separada de `posts` (mesmo quando `format = 'note'`).
 * Destinada exclusivamente aos registros breves do espaço complementar da homepage.
 */
export interface EditorialNote {
  readonly id: string;
  readonly title?: string;
  readonly body: string;
  readonly note_kind: EditorialNoteKind;
  readonly published_at: string;
  readonly related_post_slug?: string;
  readonly related_artist_slug?: string;
  readonly related_artwork_slug?: string;
  readonly external_url?: string;
  readonly external_label?: string;
  readonly is_demo: boolean;
}

export interface Artist {
  readonly id: string;
  readonly slug: string;
  readonly name: string;
  readonly discipline: string;
  readonly location: string;
  readonly short_bio: string;
  readonly biography: readonly string[];
  readonly portrait_media?: MediaAsset;
  readonly external_links: readonly { label: string; url: string }[];
  readonly related_project_slugs: readonly string[];
  readonly is_demo: boolean;
}

export interface CulturalProject {
  readonly id: string;
  readonly slug: string;
  readonly title: string;
  readonly subtitle: string;
  readonly year: string;
  readonly discipline: string;
  readonly status_label: string;
  readonly summary: string;
  readonly description: readonly string[];
  readonly cover_media?: MediaAsset;
  readonly related_artist_slugs: readonly string[];
  readonly related_post_slugs: readonly string[];
  readonly external_url?: string;
  readonly is_demo: boolean;
}

export interface Exhibition {
  readonly id: string;
  readonly slug: string;
  readonly title: string;
  readonly venue: string;
  readonly city: string;
  readonly period_label: string;
  readonly summary: string;
  readonly cover_media?: MediaAsset;
  readonly is_macro_featured: boolean;
  readonly is_demo: boolean;
}

export interface CulturalReference {
  readonly id: string;
  readonly slug: string;
  readonly title: string;
  readonly reference_type:
    | "book"
    | "film"
    | "music"
    | "essay"
    | "archive"
    | "movement"
    | "publication";
  readonly creator_name: string;
  readonly year: string;
  readonly curatorial_note: string;
  readonly category_slug: string;
  readonly external_url?: string;
  readonly is_demo: boolean;
}

export interface Collection {
  readonly id: string;
  readonly slug: string;
  readonly title: string;
  readonly subtitle: string;
  readonly description: string;
  readonly year: string;
  readonly cover_media: MediaAsset;
  readonly is_macro_featured: boolean;
  readonly is_demo: boolean;
}

export type EditionType = "open" | "limited" | "unique";

export interface PrintVariant {
  readonly id: string;
  readonly sku: string;
  readonly label: string;
  readonly dimensions_cm: string;
  readonly paper_material: string;
  readonly finish: string;
  readonly price_cents: number;
  readonly currency: "BRL";
  readonly stock_quantity: number;
  readonly edition_limit?: number;
  readonly is_active: boolean;
}

export interface Artwork {
  readonly id: string;
  readonly slug: string;
  readonly collection_slug: string;
  readonly title: string;
  readonly subtitle: string;
  readonly year: string;
  readonly technique: string;
  readonly edition_type: EditionType;
  readonly edition_total?: number;
  readonly is_available: boolean;
  readonly is_macro_featured: boolean;
  readonly primary_media: MediaAsset;
  readonly gallery_media: readonly MediaAsset[];
  readonly variants: readonly PrintVariant[];
  /* Dimensão B — O Contexto */
  readonly context: {
    readonly story: string;
    readonly inspiration: string;
    readonly creative_process: string;
    readonly artistic_intention: string;
    readonly references_note: string;
    readonly personal_notes?: string;
  };
  readonly related_artwork_slugs: readonly string[];
  readonly related_post_slugs: readonly string[];
  readonly is_demo: boolean;
}

export interface MacroHighlight {
  readonly id: string;
  readonly kind: "artwork" | "collection" | "exhibition" | "editorial";
  readonly kicker: string;
  readonly meta: string;
  readonly title: string;
  readonly summary: string;
  readonly href: string;
  readonly media: MediaAsset;
  readonly aspect: "landscape" | "portrait" | "square" | "editorial";
  readonly is_demo: boolean;
}

export const POST_FORMAT_LABELS: Record<PostFormat, string> = {
  article: "Artigo",
  note: "Nota",
  visual_essay: "Ensaio visual",
  discovery: "Descoberta",
  process: "Processo",
  interview: "Entrevista",
  reference: "Referência",
  commercial: "Galeria & Obra",
};

export const EDITORIAL_NOTE_KIND_LABELS: Record<EditorialNoteKind, string> = {
  observation: "Observação",
  reflection: "Reflexão",
  recommendation: "Recomendação",
  reference: "Referência",
  curatorial: "Nota curatorial",
  event: "Agenda cultural",
};

export const REFERENCE_TYPE_LABELS: Record<
  CulturalReference["reference_type"],
  string
> = {
  book: "Livro",
  film: "Cinema",
  music: "Música",
  essay: "Ensaio",
  archive: "Arquivo",
  movement: "Movimento",
  publication: "Publicação independente",
};
