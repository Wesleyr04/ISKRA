import type { ArtPreset } from "@/components/ui/glass-folder-cards";
import type { Artwork } from "@/domain/types/iskra";
import { editorialService } from "@/services/editorial.service";
import { galleryService } from "@/services/gallery.service";
import { EDITORIAL_NOTE_KIND_LABELS, POST_FORMAT_LABELS } from "@/domain/types/iskra";
import { formatEditorialDate } from "@/lib/formatters";

export type MediaHighlightKey =
  | "all"
  | "audio"
  | "video"
  | "photo"
  | "text"
  | "works";

export interface WorkFolioItem {
  readonly id: string;
  readonly slug: string;
  readonly title: string;
  readonly year: string;
  readonly technique: string;
  readonly dimensions: string;
  readonly edition: string;
  readonly image: string;
  readonly alt: string;
  readonly meta: string;
  readonly isAvailable: boolean;
}

export interface WorkFolderSeries {
  readonly id: string;
  readonly label: string;
  readonly meta: string;
  readonly art: ArtPreset;
  readonly seed: number;
  readonly action: "more" | "none";
  readonly catalogHref: string;
  readonly labelPlacement?: "bottom-left" | "top-left" | "top-right";
  readonly items: readonly WorkFolioItem[];
}

export interface AudioFeedItem {
  readonly id: string;
  readonly title: string;
  readonly subtitle: string;
  readonly dateLabel: string;
  readonly durationLabel: string;
  readonly durationSeconds: number;
  readonly src: string;
  readonly bars: readonly number[];
}

export interface VideoFeedItem {
  readonly id: string;
  readonly title: string;
  readonly caption: string;
  readonly dateLabel: string;
  readonly durationLabel: string;
  readonly src: string;
}

export interface PhotoFeedItem {
  readonly id: string;
  readonly title: string;
  readonly caption: string;
  readonly dateLabel: string;
  readonly location: string;
  readonly src: string;
  readonly alt: string;
}

export interface TextFeedItem {
  readonly id: string;
  readonly category: string;
  readonly dateLabel: string;
  readonly title: string;
  readonly body: string;
  readonly readingTime?: string;
  readonly href?: string;
  readonly source: "editorial_note" | "post";
}

export interface DarkFeedData {
  readonly folders: readonly WorkFolderSeries[];
  readonly audios: readonly AudioFeedItem[];
  readonly videos: readonly VideoFeedItem[];
  readonly photos: readonly PhotoFeedItem[];
  readonly texts: readonly TextFeedItem[];
}

function toFolioItem(artwork: Artwork): WorkFolioItem {
  const firstVariant = artwork.variants[0];
  const dimensions = firstVariant?.dimensions_cm ?? "Dimensão variável";
  const edition =
    artwork.edition_type === "limited" && artwork.edition_total
      ? `Edição de ${artwork.edition_total}`
      : artwork.edition_type === "unique"
        ? "Prova única"
        : "Edição aberta";

  return {
    id: artwork.id,
    slug: artwork.slug,
    title: artwork.title,
    year: artwork.year,
    technique: artwork.technique,
    dimensions,
    edition,
    image: artwork.primary_media.src,
    alt: artwork.primary_media.alt,
    meta: `${dimensions} · ${artwork.year}`,
    isAvailable: artwork.is_available,
  };
}

export function getDarkFeedData(): DarkFeedData {
  const { artworks } = galleryService.getCatalog();
  const { feedPosts, editorialNotes } = editorialService.getHomepageData();

  const gabineteNoturno = artworks
    .filter((a) => a.collection_slug === "gabinete-noturno")
    .map(toFolioItem);
  const estudosDeCampo = artworks
    .filter((a) => a.collection_slug === "estudos-de-campo")
    .map(toFolioItem);
  const arquivoCompleto = artworks.map(toFolioItem);

  const folders: WorkFolderSeries[] = [
    {
      id: "folder-gabinete-noturno",
      label: "Gabinete Noturno",
      meta: `${gabineteNoturno.length} obras · 2026`,
      art: "ember",
      seed: 11,
      action: "more",
      catalogHref: "/galeria?collection=gabinete-noturno",
      labelPlacement: "bottom-left",
      items: gabineteNoturno,
    },
    {
      id: "folder-estudos-de-campo",
      label: "Estudos de Campo",
      meta: `${estudosDeCampo.length} obras · 2025`,
      art: "verdant",
      seed: 7,
      action: "more",
      catalogHref: "/galeria?collection=estudos-de-campo",
      labelPlacement: "bottom-left",
      items: estudosDeCampo,
    },
    {
      id: "folder-arquivo-completo",
      label: "Arquivo 2025–2026",
      meta: `${arquivoCompleto.length} obras · Séries`,
      art: "dusk",
      seed: 19,
      action: "none",
      catalogHref: "/galeria",
      labelPlacement: "bottom-left",
      items: arquivoCompleto,
    },
  ];

  const audios: AudioFeedItem[] = [
    {
      id: "audio-01",
      title: "Estudo Acústico Nº 01 — Sala de Provas",
      subtitle: "Paisagem sonora de ateliê · gravação de campo",
      dateLabel: "14 DEZ 2026",
      durationLabel: "00:14",
      durationSeconds: 14,
      src: "/audio/estudo-acustico-01.wav",
      bars: [28, 52, 40, 76, 64, 88, 56, 44, 70, 92, 60, 48, 82, 54, 38, 66, 74, 46, 32, 58, 42, 30],
    },
    {
      id: "audio-02",
      title: "Mesa de Pigmentos — Nota de Voz & Ambiência",
      subtitle: "Registro sonoro sobre ritmo de secagem e silêncio",
      dateLabel: "09 DEZ 2026",
      durationLabel: "00:12",
      durationSeconds: 12,
      src: "/audio/mesa-de-pigmentos-02.wav",
      bars: [22, 38, 60, 48, 72, 84, 52, 68, 44, 36, 78, 62, 50, 86, 58, 40, 64, 48, 34, 52, 38, 24],
    },
    {
      id: "audio-03",
      title: "Caderno Noturno — Pausa em Câmara Escura",
      subtitle: "Escuta lenta · referência de música de câmara",
      dateLabel: "02 DEZ 2026",
      durationLabel: "00:16",
      durationSeconds: 16,
      src: "/audio/caderno-noturno-03.wav",
      bars: [30, 42, 56, 64, 50, 78, 86, 72, 60, 48, 74, 90, 66, 54, 46, 70, 62, 44, 36, 48, 34, 22],
    },
  ];

  const videos: VideoFeedItem[] = [
    {
      id: "video-01",
      title: "Luz da manhã sobre a mesa de pigmentos e têmpera fresca",
      caption: "Registro silencioso em plano fixo no ateliê — observação lenta da superfície antes das provas em algodão.",
      dateLabel: "11 DEZ 2026",
      durationLabel: "LOOP · HD",
      src: "/feed/bastidores-atelie.mp4",
    },
  ];

  // Bastidores visuais próprios (sem expor nenhuma obra da galeria aberta na timeline)
  const photos: PhotoFeedItem[] = [
    {
      id: "photo-01",
      title: "Feixe oblíquo na sala de provas",
      caption: "Estudo de luz natural sobre a bancada vazia antes de abrir os cilindros de papel 350g.",
      dateLabel: "13 DEZ 2026",
      location: "São Paulo · Ateliê",
      src: "/photos/sala-de-provas-luz.svg",
      alt: "Estudo visual escuro com feixe oblíquo de luz sobre bancada de mapoteca minimalista.",
    },
    {
      id: "photo-02",
      title: "Enquadramento e silêncio na mapoteca",
      caption: "Geometria de bastidores: descanso das pranchas, margem e alinhamento antes da catalogação.",
      dateLabel: "05 DEZ 2026",
      location: "São Paulo · Arquivo",
      src: "/photos/bastidores-mapoteca.svg",
      alt: "Composição minimalista em tons escuros representando bastidores e estruturas de arquivo da mapoteca.",
    },
  ];

  const noteTexts: TextFeedItem[] = editorialNotes.map((note) => ({
    id: `note-${note.id}`,
    category: EDITORIAL_NOTE_KIND_LABELS[note.note_kind],
    dateLabel: formatEditorialDate(note.published_at),
    title: note.title ?? EDITORIAL_NOTE_KIND_LABELS[note.note_kind],
    body: note.body,
    href: note.related_post_slug
      ? `/publicacoes/${note.related_post_slug}`
      : note.related_artwork_slug
        ? `/galeria/${note.related_artwork_slug}`
        : undefined,
    source: "editorial_note",
  }));

  const postTexts: TextFeedItem[] = feedPosts
    .filter((p) => p.format !== "visual_essay")
    .map((post) => ({
      id: `post-${post.id}`,
      category: POST_FORMAT_LABELS[post.format],
      dateLabel: formatEditorialDate(post.published_at),
      title: post.title,
      body: post.excerpt,
      readingTime: `${post.reading_time_minutes} min`,
      href: `/publicacoes/${post.slug}`,
      source: "post",
    }));

  const texts: TextFeedItem[] = [...postTexts.slice(0, 3), ...noteTexts, ...postTexts.slice(3)];

  return {
    folders,
    audios,
    videos,
    photos,
    texts,
  };
}
