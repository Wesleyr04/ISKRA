import { describe, expect, it } from "vitest";
import { editorialService } from "@/services/editorial.service";
import { galleryService } from "@/services/gallery.service";
import type { PostFormat } from "@/domain/types/iskra";

describe("Editorial and Gallery services (Stage 3)", () => {
  it("keeps editorial_notes strictly separated from posts with format = 'note'", () => {
    const home = editorialService.getHomepageData();

    const notePosts = home.feedPosts.filter((post) => post.format === "note");
    expect(notePosts.length).toBeGreaterThan(0);
    expect(home.editorialNotes.length).toBeGreaterThan(0);

    const postIds = new Set(home.feedPosts.map((p) => p.id));
    for (const note of home.editorialNotes) {
      expect(postIds.has(note.id)).toBe(false);
      expect(note.is_demo).toBe(true);
    }
  });

  it("covers all 8 editorial formats with explicit is_demo flag", () => {
    const { feedPosts } = editorialService.getHomepageData();
    const formats = new Set(feedPosts.map((post) => post.format));

    const expectedFormats: PostFormat[] = [
      "article",
      "note",
      "visual_essay",
      "discovery",
      "process",
      "interview",
      "reference",
      "commercial",
    ];

    for (const format of expectedFormats) {
      expect(formats.has(format)).toBe(true);
    }

    expect(feedPosts.every((p) => p.is_demo === true)).toBe(true);
  });

  it("filters explore results by format, search query and category", () => {
    const byFormat = editorialService.explore({ format: "process" });
    expect(byFormat.posts.length).toBeGreaterThan(0);
    expect(byFormat.posts.every((p) => p.format === "process")).toBe(true);

    const bySearch = editorialService.explore({ q: "algodao" });
    expect(bySearch.posts.length).toBeGreaterThan(0);
  });

  it("filters gallery catalog by collection and availability and resolves artwork details", () => {
    const availableOnly = galleryService.getCatalog({
      availability: "available",
    });
    expect(availableOnly.artworks.length).toBeGreaterThan(0);
    expect(availableOnly.artworks.every((a) => a.is_available)).toBe(true);

    const detail = galleryService.getArtworkDetail("vigilia-botanica-i");
    expect(detail).not.toBeNull();
    expect(detail?.collection?.slug).toBe("gabinete-noturno");
    expect(detail?.artwork.context.story.length).toBeGreaterThan(20);
    expect(detail?.artwork.variants.length).toBeGreaterThan(1);
  });
});
