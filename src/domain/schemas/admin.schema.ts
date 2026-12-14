import { z } from "zod";
import { postFormatSchema } from "./iskra.schema";

const slugPattern = /^[a-z0-9]+(?:-[a-z0-9]+)*$/;

export const postBlockInputSchema = z.object({
  position: z.number().int().min(0),
  block_type: z.enum([
    "paragraph",
    "heading",
    "quote",
    "image",
    "gallery",
    "video_embed",
    "interview_qa",
    "reference_link",
    "artwork_callout",
    "divider",
  ]),
  layout_variant: z
    .enum(["default", "wide", "full", "offset_left", "offset_right", "pair"])
    .default("default"),
  content_text: z.string().trim().max(12000).optional(),
  secondary_text: z.string().trim().max(12000).optional(),
  external_url: z.string().trim().url().optional().or(z.literal("")),
  caption: z.string().trim().max(500).optional(),
  credit: z.string().trim().max(250).optional(),
});

export const postUpsertSchema = z
  .object({
    id: z.string().uuid().optional(),
    slug: z
      .string()
      .trim()
      .min(3, "Slug deve ter ao menos 3 caracteres.")
      .max(120)
      .regex(slugPattern, "Use apenas letras minúsculas, números e hífens."),
    format: postFormatSchema,
    status: z.enum(["draft", "scheduled", "published", "archived"]),
    title: z.string().trim().min(3, "Título obrigatório.").max(220),
    subtitle: z.string().trim().max(320).optional().or(z.literal("")),
    excerpt: z.string().trim().min(10, "Resumo obrigatório.").max(800),
    category_id: z.string().uuid().optional().or(z.literal("")),
    cover_aspect: z
      .enum(["landscape", "portrait", "square", "wide", "editorial"])
      .default("landscape"),
    is_macro_featured: z.boolean().default(false),
    comments_enabled: z.boolean().default(false),
    reading_time_minutes: z.coerce.number().int().min(1).max(120).default(3),
    scheduled_for: z.string().trim().optional().or(z.literal("")),
    blocks: z.array(postBlockInputSchema).min(1, "Adicione ao menos um bloco de conteúdo."),
  })
  .superRefine((data, ctx) => {
    if (data.status === "scheduled" && !data.scheduled_for) {
      ctx.addIssue({
        code: "custom",
        path: ["scheduled_for"],
        message: "Informe a data/hora de agendamento para publicações agendadas.",
      });
    }
  });

export type PostUpsertInput = z.infer<typeof postUpsertSchema>;

export const postStatusUpdateSchema = z.object({
  postId: z.string().uuid(),
  status: z.enum(["draft", "scheduled", "published", "archived"]),
});

export const editorialNoteUpsertSchema = z.object({
  id: z.string().uuid().optional(),
  title: z.string().trim().max(160).optional().or(z.literal("")),
  body: z
    .string()
    .trim()
    .min(5, "A nota editorial deve ter ao menos 5 caracteres.")
    .max(600, "Notas editoriais devem ser breves (máx. 600 caracteres)."),
  note_kind: z.enum([
    "observation",
    "reflection",
    "recommendation",
    "reference",
    "curatorial",
    "event",
  ]),
  status: z.enum(["draft", "published", "archived"]).default("draft"),
  external_url: z.string().trim().url().optional().or(z.literal("")),
  external_label: z.string().trim().max(120).optional().or(z.literal("")),
});

export type EditorialNoteUpsertInput = z.infer<typeof editorialNoteUpsertSchema>;

export const artistUpsertSchema = z.object({
  id: z.string().uuid().optional(),
  slug: z.string().trim().min(2).max(120).regex(slugPattern),
  name: z.string().trim().min(2).max(160),
  discipline: z.string().trim().min(2).max(160),
  location: z.string().trim().max(120).optional().or(z.literal("")),
  short_bio: z.string().trim().min(10).max(500),
  biography_text: z.string().trim().min(10).max(6000),
  website_url: z.string().trim().url().optional().or(z.literal("")),
  is_published: z.boolean().default(false),
});

export type ArtistUpsertInput = z.infer<typeof artistUpsertSchema>;

export const projectUpsertSchema = z.object({
  id: z.string().uuid().optional(),
  slug: z.string().trim().min(2).max(120).regex(slugPattern),
  title: z.string().trim().min(2).max(180),
  subtitle: z.string().trim().max(240).optional().or(z.literal("")),
  year: z.string().trim().max(24).optional().or(z.literal("")),
  discipline: z.string().trim().max(140).optional().or(z.literal("")),
  status_label: z.string().trim().max(80).optional().or(z.literal("")),
  summary: z.string().trim().min(10).max(600),
  description_text: z.string().trim().min(10).max(6000),
  external_url: z.string().trim().url().optional().or(z.literal("")),
  is_published: z.boolean().default(false),
});

export type ProjectUpsertInput = z.infer<typeof projectUpsertSchema>;

export const moderationDecisionSchema = z.object({
  id: z.string().uuid(),
  decision: z.enum(["approved", "rejected", "archived"]),
  reviewNotes: z.string().trim().max(500).optional(),
});

export type ModerationDecisionInput = z.infer<typeof moderationDecisionSchema>;
