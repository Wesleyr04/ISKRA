import { z } from "zod";

export const postFormatSchema = z.enum([
  "article",
  "note",
  "visual_essay",
  "discovery",
  "process",
  "interview",
  "reference",
  "commercial",
]);

export const exploreSectionSchema = z.enum([
  "all",
  "posts",
  "artists",
  "projects",
  "exhibitions",
  "collections",
  "references",
]);

export const exploreSortSchema = z.enum(["recent", "oldest", "alpha"]);

export const exploreQuerySchema = z.object({
  q: z.string().trim().max(120).optional().default(""),
  section: exploreSectionSchema.optional().default("all"),
  format: postFormatSchema.optional(),
  category: z.string().trim().max(64).optional(),
  tag: z.string().trim().max(64).optional(),
  sort: exploreSortSchema.optional().default("recent"),
  page: z.coerce.number().int().min(1).max(100).optional().default(1),
});

export type ExploreQuery = z.infer<typeof exploreQuerySchema>;

export const galleryFilterSchema = z.object({
  q: z.string().trim().max(120).optional().default(""),
  collection: z.string().trim().max(64).optional(),
  availability: z.enum(["all", "available", "archive"]).optional().default("all"),
  edition: z.enum(["all", "limited", "open", "unique"]).optional().default("all"),
});

export type GalleryFilter = z.infer<typeof galleryFilterSchema>;
