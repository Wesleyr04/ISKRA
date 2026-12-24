import type { QrPromoTemplateRecord } from "@/domain/types/qr-templates";
import type { ArtworkStatus } from "@/domain/types/circulation";

export interface QrTemplateArtworkLookup {
  readonly id: string;
  readonly slug: string;
  readonly qr_code: string;
  readonly status: ArtworkStatus;
}

export interface CreateQrTemplateInsert {
  readonly id: string;
  readonly name: string;
  readonly slug: string;
  readonly description: string | null;
  readonly image_bucket: "iskra-media-public";
  readonly image_path: string;
  readonly image_width: number;
  readonly image_height: number;
  readonly qr_x_ratio: number;
  readonly qr_y_ratio: number;
  readonly qr_size_ratio: number;
  readonly qr_quiet_zone: boolean;
  readonly active: boolean;
  readonly display_order: number;
}

export interface UpdateQrTemplatePatch {
  readonly name?: string;
  readonly description?: string | null;
  readonly qr_x_ratio?: number;
  readonly qr_y_ratio?: number;
  readonly qr_size_ratio?: number;
  readonly qr_quiet_zone?: boolean;
  readonly active?: boolean;
  readonly display_order?: number;
}

export interface QrTemplatesRepository {
  listActiveTemplates(): Promise<QrPromoTemplateRecord[]>;
  listAllTemplates(): Promise<QrPromoTemplateRecord[]>;
  findTemplateById(id: string): Promise<QrPromoTemplateRecord | null>;
  findActiveTemplateBySlugOrId(
    identifier: string
  ): Promise<QrPromoTemplateRecord | null>;
  slugExists(slug: string): Promise<boolean>;
  insertTemplate(data: CreateQrTemplateInsert): Promise<QrPromoTemplateRecord>;
  updateTemplate(
    id: string,
    patch: UpdateQrTemplatePatch
  ): Promise<QrPromoTemplateRecord | null>;
  deleteTemplate(id: string): Promise<QrPromoTemplateRecord | null>;
  findArtworkForQrKit(
    identifier: string
  ): Promise<QrTemplateArtworkLookup | null>;
  recordAdminAuditLog(entry: {
    readonly adminId: string;
    readonly action: string;
    readonly entityType: string;
    readonly entityId: string;
    readonly changes: Record<string, unknown>;
    readonly reason?: string | null;
  }): Promise<void>;
}

export interface QrTemplateSignedStagingUpload {
  readonly path: string;
  readonly signedUrl: string;
  readonly token: string;
}

export interface QrTemplatesStorageAdapter {
  createStagingSignedUpload(
    path: string
  ): Promise<QrTemplateSignedStagingUpload>;
  downloadStagingImage(path: string): Promise<Buffer>;
  removeStagingImage(path: string): Promise<void>;
  uploadTemplateImage(
    path: string,
    buffer: Buffer,
    contentType: "image/png" | "image/webp"
  ): Promise<void>;
  downloadTemplateImage(path: string): Promise<Buffer>;
  removeTemplateImage(path: string): Promise<void>;
  getPublicUrl(path: string): string;
}
