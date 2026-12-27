import "server-only";
import crypto from "node:crypto";
import type { StaffUser } from "@/domain/types/auth";
import {
  FEED_CATEGORIES,
  FEED_MEDIA_BUCKET,
  FEED_MEDIA_TYPES,
  type FeedCategory,
  type FeedEntryDTO,
  type FeedListResult,
  type FeedMediaType,
} from "@/domain/types/feed";
import {
  createFeedEntrySchema,
  feedUploadUrlSchema,
} from "@/domain/schemas/feed.schema";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";
import { getPublicSupabaseEnv } from "@/lib/env";

export class FeedServiceError extends Error {
  readonly code: string;
  readonly status: number;

  constructor(code: string, message: string, status = 400) {
    super(message);
    this.name = "FeedServiceError";
    this.code = code;
    this.status = status;
  }
}

function isMissingTableError(
  error: { code?: string; message?: string } | null
): boolean {
  if (!error) return false;
  const code = error.code ?? "";
  const msg = (error.message ?? "").toLowerCase();
  return (
    code === "42P01" ||
    code === "PGRST205" ||
    msg.includes("does not exist") ||
    msg.includes("could not find the table")
  );
}

function resolvePublicStorageUrl(storagePath: string | null): string | null {
  if (!storagePath) return null;
  const clean = storagePath.trim().replace(/^\/+/, "");
  if (!clean) return null;
  const { supabaseUrl } = getPublicSupabaseEnv();
  if (!supabaseUrl) return null;
  const base = supabaseUrl.replace(/\/+$/, "");
  return `${base}/storage/v1/object/public/${FEED_MEDIA_BUCKET}/${clean}`;
}

function normalizeCategory(raw: unknown): FeedCategory {
  const val = String(raw ?? "").trim();
  if ((FEED_CATEGORIES as readonly string[]).includes(val)) {
    return val as FeedCategory;
  }
  return "nota";
}

function normalizeMediaType(
  raw: unknown,
  category: FeedCategory
): FeedMediaType | null {
  const val = String(raw ?? "").trim();
  if ((FEED_MEDIA_TYPES as readonly string[]).includes(val)) {
    return val as FeedMediaType;
  }
  if (category === "video_local") return "video";
  if (category === "nota") return "texto";
  return null;
}

function mapFeedRow(row: Record<string, unknown>): FeedEntryDTO {
  const category = normalizeCategory(row.category);
  const mediaStoragePath =
    typeof row.media_storage_path === "string" &&
    row.media_storage_path.trim().length > 0
      ? row.media_storage_path.trim()
      : null;

  const rawThumb =
    typeof row.thumbnail_url === "string" && row.thumbnail_url.trim().length > 0
      ? row.thumbnail_url.trim()
      : null;

  const resolvedThumb =
    rawThumb && !rawThumb.startsWith("http") && !rawThumb.startsWith("/")
      ? resolvePublicStorageUrl(rawThumb)
      : rawThumb;

  return {
    id: String(row.id ?? ""),
    category,
    media_type: normalizeMediaType(row.media_type, category),
    title: String(row.title ?? "").trim(),
    note: String(row.note ?? "").trim(),
    external_url:
      typeof row.external_url === "string" && row.external_url.trim().length > 0
        ? row.external_url.trim()
        : null,
    source_name:
      typeof row.source_name === "string" && row.source_name.trim().length > 0
        ? row.source_name.trim()
        : null,
    thumbnail_url: resolvedThumb,
    media_storage_path: mediaStoragePath,
    media_url: resolvePublicStorageUrl(mediaStoragePath),
    duration_seconds:
      typeof row.duration_seconds === "number" &&
      Number.isFinite(row.duration_seconds)
        ? Math.round(row.duration_seconds)
        : null,
    file_size_bytes:
      typeof row.file_size_bytes === "number" &&
      Number.isFinite(row.file_size_bytes)
        ? Math.round(row.file_size_bytes)
        : typeof row.file_size_bytes === "string" &&
            /^\d+$/.test(row.file_size_bytes)
          ? Number(row.file_size_bytes)
          : null,
    highlight_timestamp:
      typeof row.highlight_timestamp === "string" &&
      row.highlight_timestamp.trim().length > 0
        ? row.highlight_timestamp.trim()
        : null,
    created_at:
      typeof row.created_at === "string"
        ? row.created_at
        : new Date().toISOString(),
  };
}

function resolveExtensionForMime(mime: string): string {
  switch (mime) {
    case "video/mp4":
      return "mp4";
    case "video/webm":
      return "webm";
    case "video/quicktime":
      return "mov";
    case "image/jpeg":
    case "image/jpg":
      return "jpg";
    case "image/png":
      return "png";
    case "image/webp":
      return "webp";
    default:
      return "bin";
  }
}

/**
 * Consulta registros reais de `public.feed_entries` ordenados do mais recente
 * para o mais antigo. Nunca inventa registros fictícios se a tabela ainda
 * estiver vazia ou ausente.
 */
export async function listFeedEntries(limit = 100): Promise<FeedListResult> {
  const adminClient = createSupabaseAdminClient();
  if (!adminClient) {
    return { source: "empty", total: 0, entries: [] };
  }

  const safeLimit = Math.max(1, Math.min(limit, 500));
  const { data, error, count } = await adminClient
    .from("feed_entries")
    .select(
      "id, category, media_type, title, note, external_url, source_name, thumbnail_url, media_storage_path, duration_seconds, file_size_bytes, highlight_timestamp, created_at",
      { count: "exact" }
    )
    .order("created_at", { ascending: false })
    .limit(safeLimit);

  if (error) {
    if (isMissingTableError(error)) {
      return { source: "empty", total: 0, entries: [] };
    }
    console.error("[ISKRA:listFeedEntries] query failed", {
      code: error.code,
      message: error.message,
    });
    return { source: "empty", total: 0, entries: [] };
  }

  const rows = (data ?? []) as Record<string, unknown>[];
  const entries = rows
    .map(mapFeedRow)
    .filter((entry) => entry.id.length > 0 && entry.title.length > 0);

  return {
    source: "supabase",
    total: typeof count === "number" ? count : entries.length,
    entries,
  };
}

/**
 * Emite Signed Upload URL para envio direto ao bucket `feed-media`
 * (vídeos locais até 50 MB ou imagens/capas até 10 MB), evitando o teto de 4,5 MB da Vercel.
 */
export async function authorizeFeedMediaUpload(params: {
  rawBody: unknown;
  staff: StaffUser;
}): Promise<{
  bucket: typeof FEED_MEDIA_BUCKET;
  storage_path: string;
  signed_url: string;
  public_url: string | null;
  content_type: string;
}> {
  const parsed = feedUploadUrlSchema.safeParse(params.rawBody);
  if (!parsed.success) {
    const firstIssue = parsed.error.issues[0];
    throw new FeedServiceError(
      "INVALID_UPLOAD_REQUEST",
      firstIssue?.message ?? "Parâmetros de upload inválidos.",
      400
    );
  }

  const adminClient = createSupabaseAdminClient();
  if (!adminClient) {
    throw new FeedServiceError(
      "SUPABASE_NOT_CONFIGURED",
      "Supabase não configurado no servidor.",
      503
    );
  }

  const normalizedMime =
    parsed.data.mime_type === "image/jpg"
      ? "image/jpeg"
      : parsed.data.mime_type;
  const ext = resolveExtensionForMime(normalizedMime);
  const folder =
    parsed.data.slot === "video"
      ? "videos"
      : parsed.data.slot === "thumbnail"
        ? "thumbnails"
        : "images";
  const storagePath = `${folder}/${crypto.randomUUID()}.${ext}`;

  const { data, error } = await adminClient.storage
    .from(FEED_MEDIA_BUCKET)
    .createSignedUploadUrl(storagePath, { upsert: true });

  if (error || !data?.signedUrl) {
    console.error("[ISKRA:authorizeFeedMediaUpload] storage error", {
      staffId: params.staff.id,
      message: error?.message ?? "missing signedUrl",
    });
    throw new FeedServiceError(
      "STORAGE_SIGN_FAILED",
      "Não foi possível autorizar o envio de mídia do feed agora.",
      500
    );
  }

  return {
    bucket: FEED_MEDIA_BUCKET,
    storage_path: storagePath,
    signed_url: data.signedUrl,
    public_url: resolvePublicStorageUrl(storagePath),
    content_type: normalizedMime,
  };
}

/**
 * Cria um novo registro no Feed (`public.feed_entries`) com auditoria administrativa.
 */
export async function createFeedEntry(params: {
  rawBody: unknown;
  staff: StaffUser;
}): Promise<FeedEntryDTO> {
  const parsed = createFeedEntrySchema.safeParse(params.rawBody);
  if (!parsed.success) {
    const firstIssue = parsed.error.issues[0];
    throw new FeedServiceError(
      "INVALID_FEED_ENTRY",
      firstIssue?.message ?? "Dados inválidos para registro do feed.",
      400
    );
  }

  const adminClient = createSupabaseAdminClient();
  if (!adminClient) {
    throw new FeedServiceError(
      "SUPABASE_NOT_CONFIGURED",
      "Supabase não configurado no servidor.",
      503
    );
  }

  const input = parsed.data;
  const resolvedMediaType: FeedMediaType | null =
    input.media_type ??
    (input.category === "video_local"
      ? "video"
      : input.category === "nota"
        ? "texto"
        : input.category === "processo"
          ? input.media_storage_path
            ? "imagem"
            : "texto"
          : "artigo");

  const { data, error } = await adminClient
    .from("feed_entries")
    .insert({
      category: input.category,
      media_type: resolvedMediaType,
      title: input.title,
      note: input.note,
      external_url: input.external_url,
      source_name: input.source_name,
      thumbnail_url: input.thumbnail_url,
      media_storage_path: input.media_storage_path,
      duration_seconds: input.duration_seconds,
      file_size_bytes: input.file_size_bytes,
      highlight_timestamp: input.highlight_timestamp,
    })
    .select(
      "id, category, media_type, title, note, external_url, source_name, thumbnail_url, media_storage_path, duration_seconds, file_size_bytes, highlight_timestamp, created_at"
    )
    .single();

  if (error || !data) {
    console.error("[ISKRA:createFeedEntry] insert error", {
      code: error?.code,
      message: error?.message,
    });
    throw new FeedServiceError(
      "FEED_INSERT_FAILED",
      "Não foi possível salvar o registro no feed agora.",
      500
    );
  }

  const created = mapFeedRow(data as Record<string, unknown>);

  // Auditoria não-bloqueante em admin_audit_logs
  await adminClient
    .from("admin_audit_logs")
    .insert({
      actor_id: params.staff.id,
      action: "feed_entry.created",
      entity_type: "feed_entries",
      entity_id: created.id,
      metadata: {
        category: created.category,
        media_type: created.media_type,
        title: created.title,
      },
    })
    .then(
      () => undefined,
      () => undefined
    );

  return created;
}

/**
 * Remove um registro do Feed e limpa o arquivo local associado no bucket `feed-media`.
 */
export async function deleteFeedEntry(params: {
  id: string;
  staff: StaffUser;
}): Promise<{ id: string }> {
  if (!/^[0-9a-f-]{36}$/i.test(params.id)) {
    throw new FeedServiceError("INVALID_ID", "Identificador inválido.", 400);
  }

  const adminClient = createSupabaseAdminClient();
  if (!adminClient) {
    throw new FeedServiceError(
      "SUPABASE_NOT_CONFIGURED",
      "Supabase não configurado no servidor.",
      503
    );
  }

  const { data: existing, error: fetchError } = await adminClient
    .from("feed_entries")
    .select("id, title, media_storage_path")
    .eq("id", params.id)
    .maybeSingle();

  if (fetchError) {
    console.error("[ISKRA:deleteFeedEntry] fetch error", {
      code: fetchError.code,
      message: fetchError.message,
    });
    throw new FeedServiceError(
      "FEED_FETCH_FAILED",
      "Não foi possível consultar o registro do feed.",
      500
    );
  }

  if (!existing) {
    throw new FeedServiceError(
      "FEED_NOT_FOUND",
      "Registro do feed não encontrado.",
      404
    );
  }

  const { error: deleteError } = await adminClient
    .from("feed_entries")
    .delete()
    .eq("id", params.id);

  if (deleteError) {
    console.error("[ISKRA:deleteFeedEntry] delete error", {
      code: deleteError.code,
      message: deleteError.message,
    });
    throw new FeedServiceError(
      "FEED_DELETE_FAILED",
      "Não foi possível remover o registro do feed.",
      500
    );
  }

  if (
    typeof existing.media_storage_path === "string" &&
    existing.media_storage_path.trim().length > 0
  ) {
    await adminClient.storage
      .from(FEED_MEDIA_BUCKET)
      .remove([existing.media_storage_path.trim()])
      .catch(() => undefined);
  }

  await adminClient
    .from("admin_audit_logs")
    .insert({
      actor_id: params.staff.id,
      action: "feed_entry.deleted",
      entity_type: "feed_entries",
      entity_id: params.id,
      metadata: { title: existing.title },
    })
    .then(
      () => undefined,
      () => undefined
    );

  return { id: params.id };
}
