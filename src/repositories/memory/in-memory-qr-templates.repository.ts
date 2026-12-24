import crypto from "node:crypto";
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

export class InMemoryQrTemplatesStorage implements QrTemplatesStorageAdapter {
  readonly files = new Map<string, { buffer: Buffer; contentType: string }>();
  readonly stagingFiles = new Map<
    string,
    { buffer: Buffer; contentType: string }
  >();

  async createStagingSignedUpload(
    path: string
  ): Promise<QrTemplateSignedStagingUpload> {
    if (!isValidQrTemplateStagingPath(path)) {
      throw new Error("Caminho de staging inválido.");
    }
    const token = crypto.randomBytes(16).toString("hex");
    return {
      path,
      signedUrl: `https://storage.local/iskra-media-quarantine/${path}?token=${token}`,
      token,
    };
  }

  async downloadStagingImage(path: string): Promise<Buffer> {
    if (!isValidQrTemplateStagingPath(path)) {
      throw new Error("Caminho de staging inválido.");
    }
    const found = this.stagingFiles.get(path);
    if (!found) {
      throw new Error(`Arquivo temporário ausente em memória: ${path}`);
    }
    return found.buffer;
  }

  async removeStagingImage(path: string): Promise<void> {
    this.stagingFiles.delete(path);
  }

  async uploadTemplateImage(
    path: string,
    buffer: Buffer,
    contentType: "image/png" | "image/webp"
  ): Promise<void> {
    this.files.set(path, { buffer: Buffer.from(buffer), contentType });
  }

  async downloadTemplateImage(path: string): Promise<Buffer> {
    const found = this.files.get(path);
    if (!found) {
      throw new Error(`Arte-base não encontrada em memória: ${path}`);
    }
    return found.buffer;
  }

  async removeTemplateImage(path: string): Promise<void> {
    this.files.delete(path);
  }

  getPublicUrl(path: string): string {
    return `https://storage.local/iskra-media-public/${path}`;
  }
}

export interface InMemoryQrAuditLog {
  readonly adminId: string;
  readonly action: string;
  readonly entityType: string;
  readonly entityId: string;
  readonly changes: Record<string, unknown>;
  readonly reason: string | null;
  readonly createdAt: string;
}

export class InMemoryQrTemplatesRepository implements QrTemplatesRepository {
  readonly templates = new Map<string, QrPromoTemplateRecord>();
  readonly artworks = new Map<string, QrTemplateArtworkLookup>();
  readonly auditLogs: InMemoryQrAuditLog[] = [];

  constructor(initialArtworks: readonly QrTemplateArtworkLookup[] = []) {
    for (const art of initialArtworks) {
      this.artworks.set(art.id, art);
    }
  }

  private sortRecords(records: QrPromoTemplateRecord[]): QrPromoTemplateRecord[] {
    return [...records].sort(
      (a, b) =>
        a.display_order - b.display_order ||
        a.created_at.localeCompare(b.created_at)
    );
  }

  async listActiveTemplates(): Promise<QrPromoTemplateRecord[]> {
    return this.sortRecords(
      Array.from(this.templates.values()).filter((t) => t.active)
    );
  }

  async listAllTemplates(): Promise<QrPromoTemplateRecord[]> {
    return this.sortRecords(Array.from(this.templates.values()));
  }

  async findTemplateById(id: string): Promise<QrPromoTemplateRecord | null> {
    return this.templates.get(id) ?? null;
  }

  async findActiveTemplateBySlugOrId(
    identifier: string
  ): Promise<QrPromoTemplateRecord | null> {
    const trimmed = identifier.trim().toLowerCase();
    for (const t of this.templates.values()) {
      if (!t.active) continue;
      if (t.id.toLowerCase() === trimmed || t.slug.toLowerCase() === trimmed) {
        return t;
      }
    }
    return null;
  }

  async slugExists(slug: string): Promise<boolean> {
    for (const t of this.templates.values()) {
      if (t.slug === slug) return true;
    }
    return false;
  }

  async insertTemplate(
    data: CreateQrTemplateInsert
  ): Promise<QrPromoTemplateRecord> {
    const now = new Date().toISOString();
    const record: QrPromoTemplateRecord = {
      ...data,
      created_at: now,
      updated_at: now,
    };
    this.templates.set(record.id, record);
    return record;
  }

  async updateTemplate(
    id: string,
    patch: UpdateQrTemplatePatch
  ): Promise<QrPromoTemplateRecord | null> {
    const existing = this.templates.get(id);
    if (!existing) return null;
    const updated: QrPromoTemplateRecord = {
      ...existing,
      ...(patch.name !== undefined ? { name: patch.name } : {}),
      ...(patch.description !== undefined
        ? { description: patch.description }
        : {}),
      ...(patch.qr_x_ratio !== undefined ? { qr_x_ratio: patch.qr_x_ratio } : {}),
      ...(patch.qr_y_ratio !== undefined ? { qr_y_ratio: patch.qr_y_ratio } : {}),
      ...(patch.qr_size_ratio !== undefined
        ? { qr_size_ratio: patch.qr_size_ratio }
        : {}),
      ...(patch.qr_quiet_zone !== undefined
        ? { qr_quiet_zone: patch.qr_quiet_zone }
        : {}),
      ...(patch.active !== undefined ? { active: patch.active } : {}),
      ...(patch.display_order !== undefined
        ? { display_order: patch.display_order }
        : {}),
      updated_at: new Date().toISOString(),
    };
    this.templates.set(id, updated);
    return updated;
  }

  async deleteTemplate(id: string): Promise<QrPromoTemplateRecord | null> {
    const existing = this.templates.get(id);
    if (!existing) return null;
    this.templates.delete(id);
    return existing;
  }

  async findArtworkForQrKit(
    identifier: string
  ): Promise<QrTemplateArtworkLookup | null> {
    const trimmed = identifier.trim();
    for (const art of this.artworks.values()) {
      if (art.id === trimmed || art.slug === trimmed) {
        return art;
      }
    }
    return null;
  }

  async recordAdminAuditLog(entry: {
    readonly adminId: string;
    readonly action: string;
    readonly entityType: string;
    readonly entityId: string;
    readonly changes: Record<string, unknown>;
    readonly reason?: string | null;
  }): Promise<void> {
    this.auditLogs.push({
      adminId: entry.adminId,
      action: entry.action,
      entityType: entry.entityType,
      entityId: entry.entityId,
      changes: entry.changes,
      reason: entry.reason ?? null,
      createdAt: new Date().toISOString(),
    });
  }
}
