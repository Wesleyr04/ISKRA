import "server-only";
import crypto from "node:crypto";
import type { StaffUser } from "@/domain/types/auth";
import type {
  AdminQrPromoTemplateDTO,
  PublicQrPromoTemplateDTO,
  QrPromoTemplateRecord,
} from "@/domain/types/qr-templates";
import {
  computeAndValidateQrPlacement,
  createQrTemplateFieldsSchema,
  createQrTemplateFromQuarantineSchema,
  QR_TEMPLATE_STAGING_PREFIX,
  QrPlacementValidationError,
  qrTemplateUploadUrlRequestSchema,
  slugifyQrTemplateName,
  updateQrTemplateSchema,
} from "@/domain/schemas/qr-templates.schema";
import { MediaInspectionError } from "@/lib/circulation/media-inspector";
import {
  composeArtworkQrKitPng,
  inspectAndReprocessTemplateImage,
} from "@/lib/circulation/qr-kit";
import { buildQrPublicUrl } from "@/lib/circulation/vulgo";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";
import type {
  QrTemplatesRepository,
  QrTemplatesStorageAdapter,
} from "@/repositories/contracts/qr-templates.repository";
import {
  SupabaseQrTemplatesRepository,
  SupabaseQrTemplatesStorage,
} from "@/repositories/supabase/supabase-qr-templates.repository";

export class QrTemplatesServiceError extends Error {
  readonly status: number;
  readonly code: string;

  constructor(status: number, code: string, message: string) {
    super(message);
    this.status = status;
    this.code = code;
    this.name = "QrTemplatesServiceError";
  }
}

export interface QrTemplatesServiceDeps {
  readonly repository: QrTemplatesRepository;
  readonly storage: QrTemplatesStorageAdapter;
}

export function createProductionQrTemplatesService(): QrTemplatesService | null {
  const adminClient = createSupabaseAdminClient();
  if (!adminClient) return null;

  return new QrTemplatesService({
    repository: new SupabaseQrTemplatesRepository(adminClient),
    storage: new SupabaseQrTemplatesStorage(adminClient),
  });
}

export async function listPublicActiveQrTemplates(): Promise<
  PublicQrPromoTemplateDTO[]
> {
  const service = createProductionQrTemplatesService();
  if (!service) return [];
  try {
    return await service.listPublicActiveTemplates();
  } catch {
    return [];
  }
}

export class QrTemplatesService {
  constructor(private readonly deps: QrTemplatesServiceDeps) {}

  private toPublicDTO(record: QrPromoTemplateRecord): PublicQrPromoTemplateDTO {
    return {
      id: record.id,
      slug: record.slug,
      name: record.name,
      description: record.description,
      imageUrl: this.deps.storage.getPublicUrl(record.image_path),
      imageWidth: record.image_width,
      imageHeight: record.image_height,
      qrXRatio: record.qr_x_ratio,
      qrYRatio: record.qr_y_ratio,
      qrSizeRatio: record.qr_size_ratio,
      qrQuietZone: record.qr_quiet_zone,
      displayOrder: record.display_order,
    };
  }

  private toAdminDTO(record: QrPromoTemplateRecord): AdminQrPromoTemplateDTO {
    return {
      ...this.toPublicDTO(record),
      imagePath: record.image_path,
      active: record.active,
      createdAt: record.created_at,
      updatedAt: record.updated_at,
    };
  }

  async listPublicActiveTemplates(): Promise<PublicQrPromoTemplateDTO[]> {
    const records = await this.deps.repository.listActiveTemplates();
    return records.map((r) => this.toPublicDTO(r));
  }

  async listAdminTemplates(): Promise<AdminQrPromoTemplateDTO[]> {
    const records = await this.deps.repository.listAllTemplates();
    return records.map((r) => this.toAdminDTO(r));
  }

  private async resolveUniqueSlug(name: string): Promise<string> {
    const base = slugifyQrTemplateName(name);
    if (!(await this.deps.repository.slugExists(base))) {
      return base;
    }
    for (let i = 2; i <= 20; i++) {
      const candidate = `${base}-${i}`;
      if (!(await this.deps.repository.slugExists(candidate))) {
        return candidate;
      }
    }
    return `${base}-${crypto.randomBytes(3).toString("hex")}`;
  }

  async authorizeTemplateStagingUpload(params: {
    readonly rawBody: unknown;
  }): Promise<{
    readonly uploadUrl: string;
    readonly token: string;
    readonly path: string;
    readonly bucket: "iskra-media-quarantine";
  }> {
    const parsed = qrTemplateUploadUrlRequestSchema.safeParse(params.rawBody);
    if (!parsed.success) {
      throw new QrTemplatesServiceError(
        400,
        "VALIDATION_ERROR",
        parsed.error.issues[0]?.message ?? "Dados do arquivo inválidos."
      );
    }

    const ext =
      parsed.data.mimeType === "image/png"
        ? "png"
        : parsed.data.mimeType === "image/webp"
          ? "webp"
          : "jpg";
    const stagingPath = `${QR_TEMPLATE_STAGING_PREFIX}${crypto.randomUUID()}.${ext}`;

    try {
      const signed =
        await this.deps.storage.createStagingSignedUpload(stagingPath);
      return {
        uploadUrl: signed.signedUrl,
        token: signed.token,
        path: signed.path,
        bucket: "iskra-media-quarantine",
      };
    } catch (err) {
      console.error("[ISKRA:qrTemplates.uploadUrl]", {
        error_name: err instanceof Error ? err.name : "UnknownError",
        error_message: err instanceof Error ? err.message : String(err),
      });
      throw new QrTemplatesServiceError(
        500,
        "UPLOAD_URL_FAILED",
        "Não foi possível autorizar o envio da arte agora. Tente novamente em instantes."
      );
    }
  }

  async createTemplateFromQuarantine(params: {
    readonly staff: StaffUser;
    readonly rawBody: unknown;
  }): Promise<AdminQrPromoTemplateDTO> {
    const parsed = createQrTemplateFromQuarantineSchema.safeParse(
      params.rawBody
    );
    if (!parsed.success) {
      const firstIssue = parsed.error.issues[0];
      const isPathIssue = firstIssue?.path.includes("quarantinePath");
      throw new QrTemplatesServiceError(
        400,
        isPathIssue ? "INVALID_QUARANTINE_PATH" : "VALIDATION_ERROR",
        firstIssue?.message ?? "Dados inválidos para cadastro da arte QR."
      );
    }

    const { quarantinePath } = parsed.data;
    try {
      let imageBuffer: Buffer;
      try {
        imageBuffer =
          await this.deps.storage.downloadStagingImage(quarantinePath);
      } catch (err) {
        console.error("[ISKRA:qrTemplates.downloadStaging]", {
          error_name: err instanceof Error ? err.name : "UnknownError",
          error_message: err instanceof Error ? err.message : String(err),
        });
        throw new QrTemplatesServiceError(
          404,
          "STAGING_FILE_NOT_FOUND",
          "Arquivo temporário não encontrado na quarentena. Envie a imagem novamente."
        );
      }

      return await this.createTemplate({
        staff: params.staff,
        imageBuffer,
        rawFields: {
          name: parsed.data.name,
          description: parsed.data.description ?? "",
          qr_x_ratio: parsed.data.qrXRatio,
          qr_y_ratio: parsed.data.qrYRatio,
          qr_size_ratio: parsed.data.qrSizeRatio,
          qr_quiet_zone: parsed.data.qrQuietZone,
          active: parsed.data.active,
          display_order: parsed.data.displayOrder,
        },
      });
    } finally {
      await this.deps.storage
        .removeStagingImage(quarantinePath)
        .catch((err) => {
          console.error("[ISKRA:qrTemplates.cleanupStaging]", {
            error_name: err instanceof Error ? err.name : "UnknownError",
            error_message: err instanceof Error ? err.message : String(err),
          });
        });
    }
  }

  async createTemplate(params: {
    readonly staff: StaffUser;
    readonly imageBuffer: Buffer;
    readonly declaredMime?: string;
    readonly rawFields: unknown;
  }): Promise<AdminQrPromoTemplateDTO> {
    const parsed = createQrTemplateFieldsSchema.safeParse(params.rawFields);
    if (!parsed.success) {
      throw new QrTemplatesServiceError(
        400,
        "VALIDATION_ERROR",
        parsed.error.issues[0]?.message ?? "Dados inválidos para a arte QR."
      );
    }

    let processed;
    try {
      processed = await inspectAndReprocessTemplateImage({
        buffer: params.imageBuffer,
        declaredMime: params.declaredMime,
      });
    } catch (err) {
      if (err instanceof MediaInspectionError) {
        throw new QrTemplatesServiceError(422, err.code, err.message);
      }
      throw new QrTemplatesServiceError(
        422,
        "INVALID_IMAGE",
        "Não foi possível processar a imagem enviada."
      );
    }

    try {
      computeAndValidateQrPlacement({
        imageWidth: processed.width,
        imageHeight: processed.height,
        qrXRatio: parsed.data.qr_x_ratio,
        qrYRatio: parsed.data.qr_y_ratio,
        qrSizeRatio: parsed.data.qr_size_ratio,
      });
    } catch (err) {
      if (err instanceof QrPlacementValidationError) {
        throw new QrTemplatesServiceError(422, err.code, err.message);
      }
      throw err;
    }

    const templateId = crypto.randomUUID();
    const slug = await this.resolveUniqueSlug(parsed.data.name);
    const imagePath = `qr-templates/${templateId}.${processed.extension}`;

    let uploaded = false;
    try {
      await this.deps.storage.uploadTemplateImage(
        imagePath,
        processed.buffer,
        processed.mimeType
      );
      uploaded = true;

      const created = await this.deps.repository.insertTemplate({
        id: templateId,
        name: parsed.data.name,
        slug,
        description: parsed.data.description ?? null,
        image_bucket: "iskra-media-public",
        image_path: imagePath,
        image_width: processed.width,
        image_height: processed.height,
        qr_x_ratio: parsed.data.qr_x_ratio,
        qr_y_ratio: parsed.data.qr_y_ratio,
        qr_size_ratio: parsed.data.qr_size_ratio,
        qr_quiet_zone: parsed.data.qr_quiet_zone,
        active: parsed.data.active,
        display_order: parsed.data.display_order,
      });

      await this.deps.repository.recordAdminAuditLog({
        adminId: params.staff.id,
        action: "qr_template.create",
        entityType: "qr_promo_template",
        entityId: created.id,
        changes: {
          name: created.name,
          slug: created.slug,
          image_width: created.image_width,
          image_height: created.image_height,
          qr_x_ratio: created.qr_x_ratio,
          qr_y_ratio: created.qr_y_ratio,
          qr_size_ratio: created.qr_size_ratio,
          qr_quiet_zone: created.qr_quiet_zone,
          active: created.active,
          display_order: created.display_order,
        },
      });

      return this.toAdminDTO(created);
    } catch (err) {
      if (uploaded) {
        await this.deps.storage.removeTemplateImage(imagePath).catch(() => {});
      }
      if (err instanceof QrTemplatesServiceError) throw err;
      console.error("[ISKRA:qrTemplates.create]", {
        error_name: err instanceof Error ? err.name : "UnknownError",
        error_message: err instanceof Error ? err.message : String(err),
      });
      throw new QrTemplatesServiceError(
        500,
        "QR_TEMPLATE_CREATE_FAILED",
        "Não foi possível salvar a arte de divulgação agora. Tente novamente em instantes."
      );
    }
  }

  async updateTemplate(params: {
    readonly staff: StaffUser;
    readonly templateId: string;
    readonly rawPatch: unknown;
  }): Promise<AdminQrPromoTemplateDTO> {
    const parsed = updateQrTemplateSchema.safeParse(params.rawPatch);
    if (!parsed.success) {
      throw new QrTemplatesServiceError(
        400,
        "VALIDATION_ERROR",
        parsed.error.issues[0]?.message ?? "Dados de atualização inválidos."
      );
    }

    const existing = await this.deps.repository.findTemplateById(
      params.templateId
    );
    if (!existing) {
      throw new QrTemplatesServiceError(
        404,
        "TEMPLATE_NOT_FOUND",
        "Arte de divulgação não encontrada."
      );
    }

    const nextX = parsed.data.qr_x_ratio ?? existing.qr_x_ratio;
    const nextY = parsed.data.qr_y_ratio ?? existing.qr_y_ratio;
    const nextSize = parsed.data.qr_size_ratio ?? existing.qr_size_ratio;

    try {
      computeAndValidateQrPlacement({
        imageWidth: existing.image_width,
        imageHeight: existing.image_height,
        qrXRatio: nextX,
        qrYRatio: nextY,
        qrSizeRatio: nextSize,
      });
    } catch (err) {
      if (err instanceof QrPlacementValidationError) {
        throw new QrTemplatesServiceError(422, err.code, err.message);
      }
      throw err;
    }

    try {
      const updated = await this.deps.repository.updateTemplate(existing.id, {
        ...(parsed.data.name !== undefined ? { name: parsed.data.name } : {}),
        ...(parsed.data.description !== undefined
          ? { description: parsed.data.description }
          : {}),
        ...(parsed.data.qr_x_ratio !== undefined
          ? { qr_x_ratio: parsed.data.qr_x_ratio }
          : {}),
        ...(parsed.data.qr_y_ratio !== undefined
          ? { qr_y_ratio: parsed.data.qr_y_ratio }
          : {}),
        ...(parsed.data.qr_size_ratio !== undefined
          ? { qr_size_ratio: parsed.data.qr_size_ratio }
          : {}),
        ...(parsed.data.qr_quiet_zone !== undefined
          ? { qr_quiet_zone: parsed.data.qr_quiet_zone }
          : {}),
        ...(parsed.data.active !== undefined ? { active: parsed.data.active } : {}),
        ...(parsed.data.display_order !== undefined
          ? { display_order: parsed.data.display_order }
          : {}),
      });

      if (!updated) {
        throw new QrTemplatesServiceError(
          404,
          "TEMPLATE_NOT_FOUND",
          "Arte de divulgação não encontrada."
        );
      }

      await this.deps.repository.recordAdminAuditLog({
        adminId: params.staff.id,
        action: "qr_template.update",
        entityType: "qr_promo_template",
        entityId: updated.id,
        changes: {
          before: {
            name: existing.name,
            qr_x_ratio: existing.qr_x_ratio,
            qr_y_ratio: existing.qr_y_ratio,
            qr_size_ratio: existing.qr_size_ratio,
            qr_quiet_zone: existing.qr_quiet_zone,
            active: existing.active,
            display_order: existing.display_order,
          },
          after: {
            name: updated.name,
            qr_x_ratio: updated.qr_x_ratio,
            qr_y_ratio: updated.qr_y_ratio,
            qr_size_ratio: updated.qr_size_ratio,
            qr_quiet_zone: updated.qr_quiet_zone,
            active: updated.active,
            display_order: updated.display_order,
          },
        },
      });

      return this.toAdminDTO(updated);
    } catch (err) {
      if (err instanceof QrTemplatesServiceError) throw err;
      console.error("[ISKRA:qrTemplates.update]", {
        error_name: err instanceof Error ? err.name : "UnknownError",
        error_message: err instanceof Error ? err.message : String(err),
      });
      throw new QrTemplatesServiceError(
        500,
        "QR_TEMPLATE_UPDATE_FAILED",
        "Não foi possível atualizar a arte de divulgação agora."
      );
    }
  }

  async deleteTemplate(params: {
    readonly staff: StaffUser;
    readonly templateId: string;
  }): Promise<{ readonly id: string; readonly slug: string }> {
    const existing = await this.deps.repository.findTemplateById(
      params.templateId
    );
    if (!existing) {
      throw new QrTemplatesServiceError(
        404,
        "TEMPLATE_NOT_FOUND",
        "Arte de divulgação não encontrada."
      );
    }

    try {
      const removed = await this.deps.repository.deleteTemplate(existing.id);
      if (!removed) {
        throw new QrTemplatesServiceError(
          404,
          "TEMPLATE_NOT_FOUND",
          "Arte de divulgação não encontrada."
        );
      }

      await this.deps.storage
        .removeTemplateImage(removed.image_path)
        .catch((err) => {
          console.error("[ISKRA:qrTemplates.deleteStorage]", {
            path: removed.image_path,
            error_message: err instanceof Error ? err.message : String(err),
          });
        });

      await this.deps.repository.recordAdminAuditLog({
        adminId: params.staff.id,
        action: "qr_template.delete",
        entityType: "qr_promo_template",
        entityId: removed.id,
        changes: {
          name: removed.name,
          slug: removed.slug,
          image_path: removed.image_path,
        },
      });

      return { id: removed.id, slug: removed.slug };
    } catch (err) {
      if (err instanceof QrTemplatesServiceError) throw err;
      console.error("[ISKRA:qrTemplates.delete]", {
        error_name: err instanceof Error ? err.name : "UnknownError",
        error_message: err instanceof Error ? err.message : String(err),
      });
      throw new QrTemplatesServiceError(
        500,
        "QR_TEMPLATE_DELETE_FAILED",
        "Não foi possível remover a arte de divulgação agora."
      );
    }
  }

  async renderArtworkQrKitPng(params: {
    readonly artworkIdentifier: string;
    readonly templateIdentifier: string;
    readonly siteUrl: string;
  }): Promise<{
    readonly buffer: Buffer;
    readonly filename: string;
    readonly width: number;
    readonly height: number;
  }> {
    const artwork = await this.deps.repository.findArtworkForQrKit(
      params.artworkIdentifier
    );
    if (
      !artwork ||
      (artwork.status !== "published" && artwork.status !== "pending")
    ) {
      throw new QrTemplatesServiceError(
        404,
        "ARTWORK_NOT_FOUND",
        "Obra não encontrada ou indisponível para geração de arte."
      );
    }

    const template = await this.deps.repository.findActiveTemplateBySlugOrId(
      params.templateIdentifier
    );
    if (!template || !template.active) {
      throw new QrTemplatesServiceError(
        404,
        "TEMPLATE_NOT_FOUND",
        "Arte de divulgação não encontrada ou inativa."
      );
    }

    try {
      const templateBuffer = await this.deps.storage.downloadTemplateImage(
        template.image_path
      );
      const qrUrl = buildQrPublicUrl(artwork.qr_code, params.siteUrl);

      const composed = await composeArtworkQrKitPng({
        templateImageBuffer: templateBuffer,
        qrUrl,
        qrXRatio: template.qr_x_ratio,
        qrYRatio: template.qr_y_ratio,
        qrSizeRatio: template.qr_size_ratio,
        qrQuietZone: template.qr_quiet_zone,
      });

      return {
        buffer: composed.buffer,
        width: composed.width,
        height: composed.height,
        filename: `iskra-qr-${artwork.slug}-${template.slug}.png`,
      };
    } catch (err) {
      if (err instanceof QrTemplatesServiceError) throw err;
      if (err instanceof QrPlacementValidationError) {
        throw new QrTemplatesServiceError(422, err.code, err.message);
      }
      console.error("[ISKRA:qrTemplates.renderKit]", {
        template_id: template.id,
        error_name: err instanceof Error ? err.name : "UnknownError",
        error_message: err instanceof Error ? err.message : String(err),
      });
      throw new QrTemplatesServiceError(
        500,
        "QR_KIT_RENDER_FAILED",
        "Não foi possível gerar a arte com o QR Code agora. Tente novamente em instantes."
      );
    }
  }
}
