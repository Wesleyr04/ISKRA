import "server-only";
import { isSupabaseConfigured } from "@/lib/env";
import {
  supabaseAdminRepository,
  type AdminDashboardMetrics,
} from "@/repositories/supabase/supabase-admin.repository";
import { demoContentRepository } from "@/repositories/demo/demo-content.repository";

export interface AdminOverviewData {
  readonly dataSource: "supabase" | "demo_readonly";
  readonly metrics: AdminDashboardMetrics;
}

export const adminService = {
  async getDashboardOverview(): Promise<AdminOverviewData> {
    if (isSupabaseConfigured()) {
      const liveMetrics = await supabaseAdminRepository.getDashboardMetrics();
      if (liveMetrics) {
        return {
          dataSource: "supabase",
          metrics: liveMetrics,
        };
      }
    }

    const demoPosts = demoContentRepository.getPublishedPosts();
    return {
      dataSource: "demo_readonly",
      metrics: {
        publishedPosts: demoPosts.length,
        draftPosts: 0,
        scheduledPosts: 0,
        editorialNotes: demoContentRepository.getEditorialNotes().length,
        artworks: demoContentRepository.getArtworks().length,
        artists: demoContentRepository.getArtists().length,
        projects: demoContentRepository.getProjects().length,
        recentOrders: 0,
        pendingSubmissions: 0,
        pendingComments: 0,
      },
    };
  },

  async getPostsForAdmin() {
    if (isSupabaseConfigured()) {
      const rows = await supabaseAdminRepository.listPosts();
      if (rows) return { dataSource: "supabase" as const, posts: rows };
    }

    return {
      dataSource: "demo_readonly" as const,
      posts: demoContentRepository.getPublishedPosts().map((post) => ({
        id: post.id,
        slug: post.slug,
        title: post.title,
        format: post.format,
        status: post.status,
        is_macro_featured: post.is_macro_featured,
        comments_enabled: post.comments_enabled,
        published_at: post.published_at,
        updated_at: post.published_at,
        is_demo: post.is_demo,
      })),
    };
  },

  async getEditorialNotesForAdmin() {
    if (isSupabaseConfigured()) {
      const rows = await supabaseAdminRepository.listEditorialNotes();
      if (rows) return { dataSource: "supabase" as const, notes: rows };
    }

    return {
      dataSource: "demo_readonly" as const,
      notes: demoContentRepository.getEditorialNotes().map((note) => ({
        id: note.id,
        body: note.body,
        note_kind: note.note_kind,
        status: "published",
        published_at: note.published_at,
        created_at: note.published_at,
      })),
    };
  },

  async getArtistsAndProjectsForAdmin() {
    if (isSupabaseConfigured()) {
      const data = await supabaseAdminRepository.listArtistsAndProjects();
      if (data) return { dataSource: "supabase" as const, ...data };
    }

    return {
      dataSource: "demo_readonly" as const,
      artists: demoContentRepository.getArtists().map((a) => ({
        id: a.id,
        slug: a.slug,
        name: a.name,
        discipline: a.discipline,
        location: a.location,
        is_published: true,
        updated_at: "2026-12-14",
      })),
      projects: demoContentRepository.getProjects().map((p) => ({
        id: p.id,
        slug: p.slug,
        title: p.title,
        discipline: p.discipline,
        year: p.year,
        is_published: true,
        updated_at: "2026-12-14",
      })),
    };
  },

  async getModerationQueuesForAdmin() {
    if (isSupabaseConfigured()) {
      const data = await supabaseAdminRepository.listModerationQueues();
      if (data) return { dataSource: "supabase" as const, ...data };
    }

    return {
      dataSource: "demo_readonly" as const,
      comments: [],
      submissions: [],
    };
  },
};
