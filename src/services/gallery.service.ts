import {
  galleryFilterSchema,
  type GalleryFilter,
} from "@/domain/schemas/iskra.schema";
import type { Artwork, Collection, Post } from "@/domain/types/iskra";
import type { ContentRepository } from "@/repositories/contracts/content.repository";
import { demoContentRepository } from "@/repositories/demo/demo-content.repository";

function normalizeText(value: string): string {
  return value
    .normalize("NFD")
    .replace(/\p{Diacritic}/gu, "")
    .toLowerCase();
}

export interface GalleryCatalogResult {
  readonly filter: GalleryFilter;
  readonly collections: readonly Collection[];
  readonly artworks: readonly Artwork[];
  readonly collectionMap: Readonly<Record<string, Collection>>;
}

export interface ArtworkDetailResult {
  readonly artwork: Artwork;
  readonly collection: Collection | null;
  readonly relatedArtworks: readonly Artwork[];
  readonly relatedPosts: readonly Post[];
}

export function createGalleryService(
  repo: ContentRepository = demoContentRepository
) {
  return {
    getCatalog(
      rawInput: Record<string, string | string[] | undefined> = {}
    ): GalleryCatalogResult {
      const flatInput = {
        q: Array.isArray(rawInput.q) ? rawInput.q[0] : rawInput.q,
        collection: Array.isArray(rawInput.collection)
          ? rawInput.collection[0]
          : rawInput.collection,
        availability: Array.isArray(rawInput.availability)
          ? rawInput.availability[0]
          : rawInput.availability,
        edition: Array.isArray(rawInput.edition)
          ? rawInput.edition[0]
          : rawInput.edition,
      };

      const parsed = galleryFilterSchema.safeParse(flatInput);
      const filter: GalleryFilter = parsed.success
        ? parsed.data
        : { q: "", availability: "all", edition: "all" };

      const qNorm = normalizeText(filter.q);
      const collections = repo.getCollections();
      const collectionMap: Record<string, Collection> = {};
      for (const col of collections) {
        collectionMap[col.slug] = col;
      }

      const artworks = repo.getArtworks().filter((artwork) => {
        if (filter.collection && artwork.collection_slug !== filter.collection) {
          return false;
        }
        if (filter.availability === "available" && !artwork.is_available) {
          return false;
        }
        if (filter.availability === "archive" && artwork.is_available) {
          return false;
        }
        if (filter.edition !== "all" && artwork.edition_type !== filter.edition) {
          return false;
        }
        if (qNorm) {
          const haystacks = [
            artwork.title,
            artwork.subtitle,
            artwork.technique,
            artwork.year,
            collectionMap[artwork.collection_slug]?.title ?? "",
          ];
          return haystacks.some((h) => normalizeText(h).includes(qNorm));
        }
        return true;
      });

      return {
        filter,
        collections,
        artworks,
        collectionMap,
      };
    },

    getAllArtworkSlugs(): string[] {
      return repo.getArtworks().map((a) => a.slug);
    },

    getArtworkDetail(slug: string): ArtworkDetailResult | null {
      const artwork = repo.getArtworkBySlug(slug);
      if (!artwork) return null;

      const collection = repo.getCollectionBySlug(artwork.collection_slug);
      const relatedArtworks = artwork.related_artwork_slugs
        .map((s) => repo.getArtworkBySlug(s))
        .filter((item): item is Artwork => Boolean(item));

      const allPosts = repo.getPublishedPosts();
      const relatedPosts = allPosts.filter(
        (post) =>
          artwork.related_post_slugs.includes(post.slug) ||
          post.related_artwork_slugs.includes(artwork.slug)
      );

      return {
        artwork,
        collection,
        relatedArtworks,
        relatedPosts,
      };
    },

    getStartingPriceCents(artwork: Artwork): number | null {
      const activePrices = artwork.variants
        .filter((v) => v.is_active)
        .map((v) => v.price_cents);
      if (activePrices.length === 0) return null;
      return Math.min(...activePrices);
    },
  };
}

export const galleryService = createGalleryService();
