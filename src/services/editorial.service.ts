import {
  exploreQuerySchema,
  type ExploreQuery,
} from "@/domain/schemas/iskra.schema";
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
import type { ContentRepository } from "@/repositories/contracts/content.repository";
import { demoContentRepository } from "@/repositories/demo/demo-content.repository";

const PAGE_SIZE = 6;

function normalizeText(value: string): string {
  return value
    .normalize("NFD")
    .replace(/\p{Diacritic}/gu, "")
    .toLowerCase();
}

export interface HomepageData {
  readonly feedPosts: readonly Post[];
  readonly macroHighlights: readonly MacroHighlight[];
  readonly editorialNotes: readonly EditorialNote[];
  readonly categories: readonly Category[];
}

export interface PostDetailData {
  readonly post: Post;
  readonly relatedPosts: readonly Post[];
  readonly relatedArtists: readonly Artist[];
  readonly relatedProjects: readonly CulturalProject[];
  readonly relatedArtworks: readonly Artwork[];
}

export interface ExploreResult {
  readonly query: ExploreQuery;
  readonly posts: readonly Post[];
  readonly totalPosts: number;
  readonly totalPages: number;
  readonly artists: readonly Artist[];
  readonly projects: readonly CulturalProject[];
  readonly exhibitions: readonly Exhibition[];
  readonly collections: readonly Collection[];
  readonly references: readonly CulturalReference[];
  readonly categories: readonly Category[];
  readonly tags: readonly Tag[];
}

export function createEditorialService(
  repo: ContentRepository = demoContentRepository
) {
  return {
    getHomepageData(): HomepageData {
      const feedPosts = [...repo.getPublishedPosts()].sort((a, b) =>
        b.published_at.localeCompare(a.published_at)
      );
      const editorialNotes = [...repo.getEditorialNotes()].sort((a, b) =>
        b.published_at.localeCompare(a.published_at)
      );

      return {
        feedPosts,
        macroHighlights: repo.getMacroHighlights(),
        editorialNotes,
        categories: repo.getCategories(),
      };
    },

    getAllPostSlugs(): string[] {
      return repo.getPublishedPosts().map((post) => post.slug);
    },

    getPostDetail(slug: string): PostDetailData | null {
      const post = repo.getPostBySlug(slug);
      if (!post) return null;

      const allPosts = repo.getPublishedPosts();
      const relatedPosts = post.related_post_slugs
        .map((s) => allPosts.find((item) => item.slug === s))
        .filter((item): item is Post => Boolean(item));

      const relatedArtists = post.related_artist_slugs
        .map((s) => repo.getArtistBySlug(s))
        .filter((item): item is Artist => Boolean(item));

      const relatedProjects = post.related_project_slugs
        .map((s) => repo.getProjectBySlug(s))
        .filter((item): item is CulturalProject => Boolean(item));

      const relatedArtworks = post.related_artwork_slugs
        .map((s) => repo.getArtworkBySlug(s))
        .filter((item): item is Artwork => Boolean(item));

      return {
        post,
        relatedPosts,
        relatedArtists,
        relatedProjects,
        relatedArtworks,
      };
    },

    explore(rawInput: Record<string, string | string[] | undefined>): ExploreResult {
      const flatInput = {
        q: Array.isArray(rawInput.q) ? rawInput.q[0] : rawInput.q,
        section: Array.isArray(rawInput.section)
          ? rawInput.section[0]
          : rawInput.section,
        format: Array.isArray(rawInput.format)
          ? rawInput.format[0]
          : rawInput.format,
        category: Array.isArray(rawInput.category)
          ? rawInput.category[0]
          : rawInput.category,
        tag: Array.isArray(rawInput.tag) ? rawInput.tag[0] : rawInput.tag,
        sort: Array.isArray(rawInput.sort) ? rawInput.sort[0] : rawInput.sort,
        page: Array.isArray(rawInput.page) ? rawInput.page[0] : rawInput.page,
      };

      const parsed = exploreQuerySchema.safeParse(flatInput);
      const query: ExploreQuery = parsed.success
        ? parsed.data
        : {
            q: "",
            section: "all",
            sort: "recent",
            page: 1,
          };

      const qNorm = normalizeText(query.q);
      const matchesSearch = (...fields: Array<string | undefined>) => {
        if (!qNorm) return true;
        return fields.some((field) =>
          field ? normalizeText(field).includes(qNorm) : false
        );
      };

      let filteredPosts = repo.getPublishedPosts().filter((post) => {
        if (query.format && post.format !== query.format) return false;
        if (query.category && post.category.slug !== query.category) return false;
        if (
          query.tag &&
          !post.tags.some((tag) => tag.slug === query.tag)
        ) {
          return false;
        }
        return matchesSearch(
          post.title,
          post.subtitle,
          post.excerpt,
          post.category.name,
          ...post.tags.map((t) => t.name)
        );
      });

      filteredPosts = [...filteredPosts].sort((a, b) => {
        if (query.sort === "oldest") {
          return a.published_at.localeCompare(b.published_at);
        }
        if (query.sort === "alpha") {
          return a.title.localeCompare(b.title, "pt-BR");
        }
        return b.published_at.localeCompare(a.published_at);
      });

      const totalPosts = filteredPosts.length;
      const totalPages = Math.max(1, Math.ceil(totalPosts / PAGE_SIZE));
      const safePage = Math.min(query.page, totalPages);
      const paginatedPosts = filteredPosts.slice(
        (safePage - 1) * PAGE_SIZE,
        safePage * PAGE_SIZE
      );

      const artists = repo
        .getArtists()
        .filter((a) => matchesSearch(a.name, a.discipline, a.short_bio, a.location));

      const projects = repo
        .getProjects()
        .filter((p) =>
          matchesSearch(p.title, p.subtitle, p.summary, p.discipline)
        );

      const exhibitions = repo
        .getExhibitions()
        .filter((e) => matchesSearch(e.title, e.venue, e.city, e.summary));

      const collections = repo
        .getCollections()
        .filter((c) => matchesSearch(c.title, c.subtitle, c.description));

      const references = repo.getReferences().filter((r) => {
        if (query.category && r.category_slug !== query.category) return false;
        return matchesSearch(r.title, r.creator_name, r.curatorial_note);
      });

      return {
        query: { ...query, page: safePage },
        posts: paginatedPosts,
        totalPosts,
        totalPages,
        artists,
        projects,
        exhibitions,
        collections,
        references,
        categories: repo.getCategories(),
        tags: repo.getTags(),
      };
    },

    getAllArtistSlugs(): string[] {
      return repo.getArtists().map((a) => a.slug);
    },

    getArtistProfile(slug: string) {
      const artist = repo.getArtistBySlug(slug);
      if (!artist) return null;

      const relatedPosts = repo
        .getPublishedPosts()
        .filter((post) => post.related_artist_slugs.includes(artist.slug));

      const relatedProjects = artist.related_project_slugs
        .map((s) => repo.getProjectBySlug(s))
        .filter((item): item is CulturalProject => Boolean(item));

      return {
        artist,
        relatedPosts,
        relatedProjects,
      };
    },

    getAllProjectSlugs(): string[] {
      return repo.getProjects().map((p) => p.slug);
    },

    getProjectDetail(slug: string) {
      const project = repo.getProjectBySlug(slug);
      if (!project) return null;

      const relatedArtists = project.related_artist_slugs
        .map((s) => repo.getArtistBySlug(s))
        .filter((item): item is Artist => Boolean(item));

      const relatedPosts = repo
        .getPublishedPosts()
        .filter(
          (post) =>
            project.related_post_slugs.includes(post.slug) ||
            post.related_project_slugs.includes(project.slug)
        );

      return {
        project,
        relatedArtists,
        relatedPosts,
      };
    },
  };
}

export const editorialService = createEditorialService();
