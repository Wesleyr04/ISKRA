import "server-only";
import { createSupabaseServerClient } from "@/lib/supabase/server";
import type {
  ArtistUpsertInput,
  EditorialNoteUpsertInput,
  ModerationDecisionInput,
  PostUpsertInput,
  ProjectUpsertInput,
} from "@/domain/schemas/admin.schema";

export interface AdminDashboardMetrics {
  readonly publishedPosts: number;
  readonly draftPosts: number;
  readonly scheduledPosts: number;
  readonly editorialNotes: number;
  readonly artworks: number;
  readonly artists: number;
  readonly projects: number;
  readonly recentOrders: number;
  readonly pendingSubmissions: number;
  readonly pendingComments: number;
}

export interface AdminPostRow {
  readonly id: string;
  readonly slug: string;
  readonly title: string;
  readonly format: string;
  readonly status: string;
  readonly is_macro_featured: boolean;
  readonly comments_enabled: boolean;
  readonly published_at: string | null;
  readonly updated_at: string;
  readonly is_demo: boolean;
}

export interface AdminEditorialNoteRow {
  readonly id: string;
  readonly body: string;
  readonly note_kind: string;
  readonly status: string;
  readonly published_at: string | null;
  readonly created_at: string;
}

export interface AdminCommentRow {
  readonly id: string;
  readonly post_id: string;
  readonly author_name: string;
  readonly author_email: string;
  readonly body: string;
  readonly status: string;
  readonly created_at: string;
}

export interface AdminSubmissionRow {
  readonly id: string;
  readonly submission_type: string;
  readonly sender_name: string;
  readonly sender_email: string;
  readonly subject: string;
  readonly message: string;
  readonly status: string;
  readonly created_at: string;
}

export const supabaseAdminRepository = {
  async getDashboardMetrics(): Promise<AdminDashboardMetrics | null> {
    const supabase = await createSupabaseServerClient();
    if (!supabase) return null;

    const [
      publishedPosts,
      draftPosts,
      scheduledPosts,
      editorialNotes,
      artworks,
      artists,
      projects,
      recentOrders,
      pendingSubmissions,
      pendingComments,
    ] = await Promise.all([
      supabase
        .from("posts")
        .select("id", { count: "exact", head: true })
        .eq("status", "published"),
      supabase
        .from("posts")
        .select("id", { count: "exact", head: true })
        .eq("status", "draft"),
      supabase
        .from("posts")
        .select("id", { count: "exact", head: true })
        .eq("status", "scheduled"),
      supabase
        .from("editorial_notes")
        .select("id", { count: "exact", head: true }),
      supabase.from("artworks").select("id", { count: "exact", head: true }),
      supabase.from("artists").select("id", { count: "exact", head: true }),
      supabase.from("projects").select("id", { count: "exact", head: true }),
      supabase.from("orders").select("id", { count: "exact", head: true }),
      supabase
        .from("submissions")
        .select("id", { count: "exact", head: true })
        .eq("status", "pending"),
      supabase
        .from("comments")
        .select("id", { count: "exact", head: true })
        .eq("status", "pending"),
    ]);

    return {
      publishedPosts: publishedPosts.count ?? 0,
      draftPosts: draftPosts.count ?? 0,
      scheduledPosts: scheduledPosts.count ?? 0,
      editorialNotes: editorialNotes.count ?? 0,
      artworks: artworks.count ?? 0,
      artists: artists.count ?? 0,
      projects: projects.count ?? 0,
      recentOrders: recentOrders.count ?? 0,
      pendingSubmissions: pendingSubmissions.count ?? 0,
      pendingComments: pendingComments.count ?? 0,
    };
  },

  async listPosts(): Promise<AdminPostRow[] | null> {
    const supabase = await createSupabaseServerClient();
    if (!supabase) return null;

    const { data, error } = await supabase
      .from("posts")
      .select(
        "id, slug, title, format, status, is_macro_featured, comments_enabled, published_at, updated_at, is_demo"
      )
      .order("updated_at", { ascending: false })
      .limit(100);

    if (error) throw new Error(error.message);
    return (data ?? []) as AdminPostRow[];
  },

  async upsertPost(input: PostUpsertInput, actorId: string) {
    const supabase = await createSupabaseServerClient();
    if (!supabase) {
      throw new Error("Supabase não configurado.");
    }

    const postPayload = {
      slug: input.slug,
      format: input.format,
      status: input.status,
      title: input.title,
      subtitle: input.subtitle || null,
      excerpt: input.excerpt,
      category_id: input.category_id || null,
      cover_aspect: input.cover_aspect,
      is_macro_featured: input.is_macro_featured,
      comments_enabled: input.comments_enabled,
      reading_time_minutes: input.reading_time_minutes,
      published_at:
        input.status === "published" ? new Date().toISOString() : null,
      scheduled_for:
        input.status === "scheduled" && input.scheduled_for
          ? input.scheduled_for
          : null,
      created_by: actorId,
    };

    const { data: savedPost, error: postError } = input.id
      ? await supabase
          .from("posts")
          .update(postPayload)
          .eq("id", input.id)
          .select("id, slug")
          .single()
      : await supabase
          .from("posts")
          .insert(postPayload)
          .select("id, slug")
          .single();

    if (postError || !savedPost) {
      throw new Error(postError?.message ?? "Erro ao salvar publicação.");
    }

    if (input.id) {
      await supabase.from("post_blocks").delete().eq("post_id", savedPost.id);
    }

    const blocksPayload = input.blocks.map((block, index) => ({
      post_id: savedPost.id,
      position: index,
      block_type: block.block_type,
      layout_variant: block.layout_variant,
      content_text: block.content_text ?? null,
      secondary_text: block.secondary_text ?? null,
      external_url: block.external_url || null,
      caption: block.caption ?? null,
      credit: block.credit ?? null,
    }));

    const { error: blocksError } = await supabase
      .from("post_blocks")
      .insert(blocksPayload);

    if (blocksError) {
      throw new Error(blocksError.message);
    }

    return savedPost;
  },

  async updatePostStatus(
    postId: string,
    status: "draft" | "scheduled" | "published" | "archived"
  ) {
    const supabase = await createSupabaseServerClient();
    if (!supabase) throw new Error("Supabase não configurado.");

    const { error } = await supabase
      .from("posts")
      .update({
        status,
        published_at: status === "published" ? new Date().toISOString() : null,
      })
      .eq("id", postId);

    if (error) throw new Error(error.message);
  },

  async listEditorialNotes(): Promise<AdminEditorialNoteRow[] | null> {
    const supabase = await createSupabaseServerClient();
    if (!supabase) return null;

    const { data, error } = await supabase
      .from("editorial_notes")
      .select("id, body, note_kind, status, published_at, created_at")
      .order("created_at", { ascending: false })
      .limit(100);

    if (error) throw new Error(error.message);
    return (data ?? []) as AdminEditorialNoteRow[];
  },

  async createEditorialNote(input: EditorialNoteUpsertInput, actorId: string) {
    const supabase = await createSupabaseServerClient();
    if (!supabase) throw new Error("Supabase não configurado.");

    const { error } = await supabase.from("editorial_notes").insert({
      title: input.title || null,
      body: input.body,
      note_kind: input.note_kind,
      status: input.status,
      published_at:
        input.status === "published" ? new Date().toISOString() : null,
      external_url: input.external_url || null,
      external_label: input.external_label || null,
      created_by: actorId,
    });

    if (error) throw new Error(error.message);
  },

  async listArtistsAndProjects() {
    const supabase = await createSupabaseServerClient();
    if (!supabase) return null;

    const [artistsRes, projectsRes] = await Promise.all([
      supabase
        .from("artists")
        .select("id, slug, name, discipline, location, is_published, updated_at")
        .order("updated_at", { ascending: false }),
      supabase
        .from("projects")
        .select("id, slug, title, discipline, year, is_published, updated_at")
        .order("updated_at", { ascending: false }),
    ]);

    if (artistsRes.error) throw new Error(artistsRes.error.message);
    if (projectsRes.error) throw new Error(projectsRes.error.message);

    return {
      artists: artistsRes.data ?? [],
      projects: projectsRes.data ?? [],
    };
  },

  async createArtist(input: ArtistUpsertInput) {
    const supabase = await createSupabaseServerClient();
    if (!supabase) throw new Error("Supabase não configurado.");

    const biography = input.biography_text
      .split(/\n{2,}/)
      .map((p) => p.trim())
      .filter(Boolean);

    const { error } = await supabase.from("artists").insert({
      slug: input.slug,
      name: input.name,
      discipline: input.discipline,
      location: input.location || null,
      short_bio: input.short_bio,
      biography,
      website_url: input.website_url || null,
      is_published: input.is_published,
    });

    if (error) throw new Error(error.message);
  },

  async createProject(input: ProjectUpsertInput) {
    const supabase = await createSupabaseServerClient();
    if (!supabase) throw new Error("Supabase não configurado.");

    const description = input.description_text
      .split(/\n{2,}/)
      .map((p) => p.trim())
      .filter(Boolean);

    const { error } = await supabase.from("projects").insert({
      slug: input.slug,
      title: input.title,
      subtitle: input.subtitle || null,
      year: input.year || null,
      discipline: input.discipline || null,
      status_label: input.status_label || null,
      summary: input.summary,
      description,
      external_url: input.external_url || null,
      is_published: input.is_published,
    });

    if (error) throw new Error(error.message);
  },

  async listModerationQueues() {
    const supabase = await createSupabaseServerClient();
    if (!supabase) return null;

    const [commentsRes, submissionsRes] = await Promise.all([
      supabase
        .from("comments")
        .select(
          "id, post_id, author_name, author_email, body, status, created_at"
        )
        .order("created_at", { ascending: false })
        .limit(50),
      supabase
        .from("submissions")
        .select(
          "id, submission_type, sender_name, sender_email, subject, message, status, created_at"
        )
        .order("created_at", { ascending: false })
        .limit(50),
    ]);

    if (commentsRes.error) throw new Error(commentsRes.error.message);
    if (submissionsRes.error) throw new Error(submissionsRes.error.message);

    return {
      comments: (commentsRes.data ?? []) as AdminCommentRow[],
      submissions: (submissionsRes.data ?? []) as AdminSubmissionRow[],
    };
  },

  async moderateComment(input: ModerationDecisionInput, actorId: string) {
    const supabase = await createSupabaseServerClient();
    if (!supabase) throw new Error("Supabase não configurado.");

    const { error } = await supabase
      .from("comments")
      .update({
        status: input.decision,
        moderated_by: actorId,
        moderated_at: new Date().toISOString(),
      })
      .eq("id", input.id);

    if (error) throw new Error(error.message);
  },

  async moderateSubmission(input: ModerationDecisionInput, actorId: string) {
    const supabase = await createSupabaseServerClient();
    if (!supabase) throw new Error("Supabase não configurado.");

    const { error } = await supabase
      .from("submissions")
      .update({
        status: input.decision,
        review_notes: input.reviewNotes ?? null,
        reviewed_by: actorId,
        reviewed_at: new Date().toISOString(),
      })
      .eq("id", input.id);

    if (error) throw new Error(error.message);
  },
};
