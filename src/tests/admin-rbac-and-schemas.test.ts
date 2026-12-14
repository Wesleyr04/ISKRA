import { describe, expect, it } from "vitest";
import { canAccessAdminModule, hasRequiredRole } from "@/domain/types/auth";
import {
  editorialNoteUpsertSchema,
  moderationDecisionSchema,
  postUpsertSchema,
} from "@/domain/schemas/admin.schema";
import {
  buildSafeStoragePath,
  validateUploadMetadata,
} from "@/lib/supabase/storage";

describe("Admin RBAC, Zod schemas and Storage validation (Stage 4)", () => {
  it("enforces RBAC separation between admin, editor and anonymous roles", () => {
    expect(canAccessAdminModule("admin", "gallery")).toBe(true);
    expect(canAccessAdminModule("admin", "orders")).toBe(true);
    expect(canAccessAdminModule("editor", "editorial")).toBe(true);
    expect(canAccessAdminModule("editor", "notes")).toBe(true);
    expect(canAccessAdminModule("editor", "moderation")).toBe(true);
    expect(canAccessAdminModule("editor", "gallery")).toBe(false);
    expect(canAccessAdminModule("editor", "orders")).toBe(false);
    expect(canAccessAdminModule(null, "dashboard")).toBe(false);

    expect(hasRequiredRole("admin", ["admin"])).toBe(true);
    expect(hasRequiredRole("editor", ["admin"])).toBe(false);
  });

  it("validates scheduled posts require scheduled_for while notes allow minimal fields", () => {
    const validNote = postUpsertSchema.safeParse({
      slug: "nota-de-bancada",
      format: "note",
      status: "draft",
      title: "Nota breve de ateliê",
      excerpt: "Uma observação curta sobre luz e papel sem exigir campos supérfluos.",
      blocks: [
        {
          position: 0,
          block_type: "paragraph",
          layout_variant: "default",
          content_text: "Texto breve.",
        },
      ],
    });
    expect(validNote.success).toBe(true);

    const invalidScheduled = postUpsertSchema.safeParse({
      slug: "ensaio-agendado",
      format: "article",
      status: "scheduled",
      title: "Ensaio futuro",
      excerpt: "Publicação agendada sem informar data deve falhar na validação.",
      blocks: [
        {
          position: 0,
          block_type: "paragraph",
          layout_variant: "default",
          content_text: "Parágrafo.",
        },
      ],
    });
    expect(invalidScheduled.success).toBe(false);
  });

  it("validates editorial_notes and moderation decisions strictly", () => {
    expect(
      editorialNoteUpsertSchema.safeParse({
        body: "Registro breve sobre pranchas naturalistas.",
        note_kind: "observation",
        status: "published",
      }).success
    ).toBe(true);

    expect(
      editorialNoteUpsertSchema.safeParse({
        body: "Oi",
        note_kind: "observation",
        status: "published",
      }).success
    ).toBe(false);

    expect(
      moderationDecisionSchema.safeParse({
        id: "not-a-uuid",
        decision: "approved",
      }).success
    ).toBe(false);
  });

  it("rejects disallowed MIME types, oversized files and missing alt text on upload", () => {
    expect(
      validateUploadMetadata({
        bucket: "editorial-media",
        mimeType: "image/webp",
        sizeBytes: 1024 * 500,
        altText: "Fotografia de caderno sobre mesa",
      }).ok
    ).toBe(true);

    expect(
      validateUploadMetadata({
        bucket: "artwork-display",
        mimeType: "application/javascript",
        sizeBytes: 1024,
        altText: "Arquivo malicioso",
      }).ok
    ).toBe(false);

    expect(
      validateUploadMetadata({
        bucket: "editorial-media",
        mimeType: "image/png",
        sizeBytes: 1024,
        altText: " ",
      }).ok
    ).toBe(false);

    expect(
      buildSafeStoragePath("editorial-media", "image/webp", "abc-123/../hack")
    ).toBe("editorial-media/abc-123hack.webp");
  });
});
