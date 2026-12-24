import "server-only";
import type { SupabaseClient } from "@supabase/supabase-js";
import { isValidQrTemplateStagingPath } from "@/domain/schemas/qr-templates.schema";
import type { QrPromoTemplateRecord } from "@/domain/types/qr-templates";
import type {
  CreateQrTemplateInsert,
  QrTemplateArtworkLookup,
  QrTemplateSignedStagingUpload,
  QrTemplatesRepository,
  QrTemplatesStorageAdapter,
  UpdateQrTemplatePatch,
} from "@/repositories/contracts/qr-templates.repository";

const TEMPLATE_PUBLIC_COLUMNS =
  "id, name, slug, description, image_bucket, image_path, image_width, image_height, qr_x_ratio, qr_y_ratio, qr_size_ratio, qr_quiet_zone, active, display_order, created_at, updated_at";

const UUID_REGEX =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

function isMissingTableError(error: { code?: string; message?: string } | null): boolean {
  if (!error) return false;
  if (error.code === "PGRST205" || error.code === "42P01") return true;
  const msg = (error.message ?? "").toLowerCase();
  return msg.includes("qr_promo_templates") && msg.includes("schema cache");
}

function assertSafeTemplatePath(path: string): void {
  if (!path.startsWith("qr-templates/") || path.includes("..") || path.includes("\\")) {
    throw new Error("Caminho de arte-base fora do prefixo autorizado.");
  }
}

function assertSafeStagingPath(path: string): void {
  if (!isValidQrTemplateStagingPath(path)) {
    throw new Error("Caminho temporário fora do prefixo autorizado.");
  }
}

export class SupabaseQrTemplatesStorage implements QrTemplatesStorageAdapter {
  constructor(private readonly client: SupabaseClient) {}

  async createStagingSignedUpload(
    path: string
  ): Promise<QrTemplateSignedStagingUpload> {
    assertSafeStagingPath(path);
    const { data, error } = await this.client.storage
      .from("iskra-media-quarantine")
      .createSignedUploadUrl(path, { upsert: true });

    if (error || !data) {
      throw new Error(
        `Falha ao gerar URL assinada de quarentena: ${error?.message ?? "erro desconhecido"}`
      );
    }

    return {
      path: data.path,
      signedUrl: data.signedUrl,
      token: data.token,
    };
  }

  async downloadStagingImage(path: string): Promise<Buffer> {
    assertSafeStagingPath(path);
    const { data, error } = await this.client.storage
      .from("iskra-media-quarantine")
      .download(path);

    if (error || !data) {
      throw new Error(
        `Arquivo temporário indisponível na quarentena (${path}): ${error?.message ?? "ausente"}`
      );
    }
    const arrayBuf = await data.arrayBuffer();
    return Buffer.from(arrayBuf);
  }

  async removeStagingImage(path: string): Promise<void> {
    assertSafeStagingPath(path);
    await this.client.storage.from("iskra-media-quarantine").remove([path]);
  }

  async uploadTemplateImage(
    path: string,
    buffer: Buffer,
    contentType: "image/png" | "image/webp"
  ): Promise<void> {
    assertSafeTemplatePath(path);
    const { error } = await this.client.storage
      .from("iskra-media-public")
      .upload(path, buffer, {
        contentType,
        upsert: true,
        cacheControl: "31536000",
      });
    if (error) {
      throw new Error(`Falha ao gravar arte-base no Storage: ${error.message}`);
    }
  }

  async downloadTemplateImage(path: string): Promise<Buffer> {
    assertSafeTemplatePath(path);
    const { data, error } = await this.client.storage
      .from("iskra-media-public")
      .download(path);
    if (error || !data) {
      throw new Error(
        `Arte-base indisponível no Storage (${path}): ${error?.message ?? "ausente"}`
      );
    }
    const arrayBuf = await data.arrayBuffer();
    return Buffer.from(arrayBuf);
  }

  async removeTemplateImage(path: string): Promise<void> {
    assertSafeTemplatePath(path);
    await this.client.storage.from("iskra-media-public").remove([path]);
  }

  getPublicUrl(path: string): string {
    const { data } = this.client.storage
      .from("iskra-media-public")
      .getPublicUrl(path);
    return data.publicUrl;
  }
}

export class SupabaseQrTemplatesRepository implements QrTemplatesRepository {
  constructor(private readonly client: SupabaseClient) {}

  async listActiveTemplates(): Promise<QrPromoTemplateRecord[]> {
    const { data, error } = await this.client
      .from("qr_promo_templates")
      .select(TEMPLATE_PUBLIC_COLUMNS)
      .eq("active", true)
      .order("display_order", { ascending: true })
      .order("created_at", { ascending: true });

    if (error) {
      if (isMissingTableError(error)) return [];
      throw new Error(error.message);
    }
    return (data ?? []) as QrPromoTemplateRecord[];
  }

  async listAllTemplates(): Promise<QrPromoTemplateRecord[]> {
    const { data, error } = await this.client
      .from("qr_promo_templates")
      .select(TEMPLATE_PUBLIC_COLUMNS)
      .order("display_order", { ascending: true })
      .order("created_at", { ascending: true });

    if (error) {
      if (isMissingTableError(error)) return [];
      throw new Error(error.message);
    }
    return (data ?? []) as QrPromoTemplateRecord[];
  }

  async findTemplateById(id: string): Promise<QrPromoTemplateRecord | null> {
    if (!UUID_REGEX.test(id)) return null;
    const { data, error } = await this.client
      .from("qr_promo_templates")
      .select(TEMPLATE_PUBLIC_COLUMNS)
      .eq("id", id)
      .maybeSingle();

    if (error) {
      if (isMissingTableError(error)) return null;
      throw new Error(error.message);
    }
    return (data as QrPromoTemplateRecord | null) ?? null;
  }

  async findActiveTemplateBySlugOrId(
    identifier: string
  ): Promise<QrPromoTemplateRecord | null> {
    const trimmed = identifier.trim();
    if (!trimmed) return null;

    const query = this.client
      .from("qr_promo_templates")
      .select(TEMPLATE_PUBLIC_COLUMNS)
      .eq("active", true);

    const filtered = UUID_REGEX.test(trimmed)
      ? query.eq("id", trimmed)
      : query.eq("slug", trimmed.toLowerCase());

    const { data, error } = await filtered.maybeSingle();
    if (error) {
      if (isMissingTableError(error)) return null;
      throw new Error(error.message);
    }
    return (data as QrPromoTemplateRecord | null) ?? null;
  }

  async slugExists(slug: string): Promise<boolean> {
    const { data, error } = await this.client
      .from("qr_promo_templates")
      .select("id")
      .eq("slug", slug)
      .maybeSingle();
    if (error) {
      if (isMissingTableError(error)) return false;
      throw new Error(error.message);
    }
    return Boolean(data);
  }

  async insertTemplate(
    data: CreateQrTemplateInsert
  ): Promise<QrPromoTemplateRecord> {
    assertSafeTemplatePath(data.image_path);
    const { data: inserted, error } = await this.client
      .from("qr_promo_templates")
      .insert(data)
      .select(TEMPLATE_PUBLIC_COLUMNS)
      .single();

    if (error || !inserted) {
      throw new Error(error?.message ?? "Falha ao inserir arte-base.");
    }
    return inserted as QrPromoTemplateRecord;
  }

  async updateTemplate(
    id: string,
    patch: UpdateQrTemplatePatch
  ): Promise<QrPromoTemplateRecord | null> {
    if (!UUID_REGEX.test(id)) return null;
    const { data, error } = await this.client
      .from("qr_promo_templates")
      .update({
        ...patch,
        updated_at: new Date().toISOString(),
      })
      .eq("id", id)
      .select(TEMPLATE_PUBLIC_COLUMNS)
      .maybeSingle();

    if (error) throw new Error(error.message);
    return (data as QrPromoTemplateRecord | null) ?? null;
  }

  async deleteTemplate(id: string): Promise<QrPromoTemplateRecord | null> {
    if (!UUID_REGEX.test(id)) return null;
    const { data, error } = await this.client
      .from("qr_promo_templates")
      .delete()
      .eq("id", id)
      .select(TEMPLATE_PUBLIC_COLUMNS)
      .maybeSingle();

    if (error) throw new Error(error.message);
    return (data as QrPromoTemplateRecord | null) ?? null;
  }

  async findArtworkForQrKit(
    identifier: string
  ): Promise<QrTemplateArtworkLookup | null> {
    const trimmed = identifier.trim();
    if (!trimmed) return null;

    const query = this.client
      .from("artworks")
      .select("id, slug, qr_code, status");

    const filtered = UUID_REGEX.test(trimmed)
      ? query.eq("id", trimmed)
      : query.eq("slug", trimmed);

    const { data, error } = await filtered.maybeSingle();
    if (error) throw new Error(error.message);
    return (data as QrTemplateArtworkLookup | null) ?? null;
  }

  async recordAdminAuditLog(entry: {
    readonly adminId: string;
    readonly action: string;
    readonly entityType: string;
    readonly entityId: string;
    readonly changes: Record<string, unknown>;
    readonly reason?: string | null;
  }): Promise<void> {
    const { error } = await this.client.from("admin_audit_logs").insert({
      admin_id: entry.adminId,
      action: entry.action,
      entity_type: entry.entityType,
      entity_id: entry.entityId,
      changes: entry.changes,
      reason: entry.reason ?? null,
    });
    if (error) {
      throw new Error(`Falha ao gravar auditoria administrativa: ${error.message}`);
    }
  }
}
