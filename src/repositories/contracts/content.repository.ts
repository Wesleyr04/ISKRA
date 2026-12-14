import type {
  Artist,
  Artwork,
  Category,
  Collection,
  CulturalProject,
  CulturalReference,
  EditorialNote,
  Exhibition,
  MacroHighlight,
  Post,
  Tag,
} from "@/domain/types/iskra";

/**
 * Contrato da camada de Repositório.
 * Na Etapa 3 é implementado por `demoContentRepository` (`is_demo: true`).
 * Na Etapa 4 será implementado por `supabaseContentRepository` sem alterar UI ou Services.
 */
export interface ContentRepository {
  getPublishedPosts(): readonly Post[];
  getPostBySlug(slug: string): Post | null;
  getEditorialNotes(): readonly EditorialNote[];
  getMacroHighlights(): readonly MacroHighlight[];
  getCategories(): readonly Category[];
  getTags(): readonly Tag[];
  getArtists(): readonly Artist[];
  getArtistBySlug(slug: string): Artist | null;
  getProjects(): readonly CulturalProject[];
  getProjectBySlug(slug: string): CulturalProject | null;
  getExhibitions(): readonly Exhibition[];
  getReferences(): readonly CulturalReference[];
  getCollections(): readonly Collection[];
  getCollectionBySlug(slug: string): Collection | null;
  getArtworks(): readonly Artwork[];
  getArtworkBySlug(slug: string): Artwork | null;
}
