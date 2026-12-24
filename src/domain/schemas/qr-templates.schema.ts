import { z } from "zod";
import type { QrPlacementPixels } from "@/domain/types/qr-templates";

export const QR_TEMPLATE_LIMITS = {
  maxImageSizeBytes: 10 * 1024 * 1024, // 10 MB
  maxDimensionPx: 4096,
  minQrSizePx: 120,
  minQrSizeRatio: 0.08,
  maxQrSizeRatio: 0.95,
  allowedMimeTypes: ["image/png", "image/jpeg", "image/webp"] as const,
} as const;

export class QrPlacementValidationError extends Error {
  readonly code: "QR_SIZE_TOO_SMALL" | "QR_OUT_OF_BOUNDS" | "INVALID_DIMENSIONS";

  constructor(code: QrPlacementValidationError["code"], message: string) {
    super(message);
    this.code = code;
    this.name = "QrPlacementValidationError";
  }
}

export function slugifyQrTemplateName(raw: string): string {
  const base = raw
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-+|-+$/g, "")
    .slice(0, 64);
  return base || "arte-qr";
}

export function computeAndValidateQrPlacement(input: {
  readonly imageWidth: number;
  readonly imageHeight: number;
  readonly qrXRatio: number;
  readonly qrYRatio: number;
  readonly qrSizeRatio: number;
}): QrPlacementPixels {
  const { imageWidth, imageHeight, qrXRatio, qrYRatio, qrSizeRatio } = input;

  if (
    !Number.isFinite(imageWidth) ||
    !Number.isFinite(imageHeight) ||
    imageWidth < 1 ||
    imageHeight < 1
  ) {
    throw new QrPlacementValidationError(
      "INVALID_DIMENSIONS",
      "Dimensões da arte-base inválidas."
    );
  }

  if (
    !Number.isFinite(qrXRatio) ||
    !Number.isFinite(qrYRatio) ||
    !Number.isFinite(qrSizeRatio) ||
    qrXRatio < 0 ||
    qrXRatio >= 1 ||
    qrYRatio < 0 ||
    qrYRatio >= 1 ||
    qrSizeRatio < QR_TEMPLATE_LIMITS.minQrSizeRatio ||
    qrSizeRatio > QR_TEMPLATE_LIMITS.maxQrSizeRatio
  ) {
    throw new QrPlacementValidationError(
      "QR_OUT_OF_BOUNDS",
      "As proporções de posição/tamanho do QR Code estão fora da faixa permitida."
    );
  }

  const left = Math.round(qrXRatio * imageWidth);
  const top = Math.round(qrYRatio * imageHeight);
  const size = Math.round(qrSizeRatio * imageWidth);

  if (size < QR_TEMPLATE_LIMITS.minQrSizePx) {
    throw new QrPlacementValidationError(
      "QR_SIZE_TOO_SMALL",
      `O QR Code ficaria com ${size}px — o mínimo legível é ${QR_TEMPLATE_LIMITS.minQrSizePx}px.`
    );
  }

  if (
    left < 0 ||
    top < 0 ||
    left + size > imageWidth ||
    top + size > imageHeight
  ) {
    throw new QrPlacementValidationError(
      "QR_OUT_OF_BOUNDS",
      `O quadrado do QR (${size}×${size}px em x=${left}, y=${top}) ultrapassa os limites da arte (${imageWidth}×${imageHeight}px).`
    );
  }

  return { left, top, size };
}

const finiteRatioX = z.coerce
  .number()
  .finite()
  .min(0, "Posição X deve ser >= 0.")
  .lt(1, "Posição X deve ser < 1.");

const finiteRatioY = z.coerce
  .number()
  .finite()
  .min(0, "Posição Y deve ser >= 0.")
  .lt(1, "Posição Y deve ser < 1.");

const finiteSizeRatio = z.coerce
  .number()
  .finite()
  .min(
    QR_TEMPLATE_LIMITS.minQrSizeRatio,
    "Tamanho do QR deve ser pelo menos 8% da largura."
  )
  .max(
    QR_TEMPLATE_LIMITS.maxQrSizeRatio,
    "Tamanho do QR deve ser no máximo 95% da largura."
  );

export const createQrTemplateFieldsSchema = z.object({
  name: z
    .string()
    .trim()
    .min(2, "O nome da arte deve ter pelo menos 2 caracteres.")
    .max(100, "O nome da arte deve ter no máximo 100 caracteres."),
  description: z
    .string()
    .trim()
    .max(300, "A descrição deve ter no máximo 300 caracteres.")
    .optional()
    .or(z.literal(""))
    .transform((v) => {
      const t = v?.trim() ?? "";
      return t.length > 0 ? t : null;
    }),
  qr_x_ratio: finiteRatioX,
  qr_y_ratio: finiteRatioY,
  qr_size_ratio: finiteSizeRatio,
  qr_quiet_zone: z.boolean().default(true),
  active: z.boolean().default(true),
  display_order: z.coerce.number().int().min(0).max(9999).default(0),
});

export const updateQrTemplateSchema = z
  .object({
    name: z
      .string()
      .trim()
      .min(2, "O nome da arte deve ter pelo menos 2 caracteres.")
      .max(100, "O nome da arte deve ter no máximo 100 caracteres.")
      .optional(),
    description: z
      .string()
      .trim()
      .max(300, "A descrição deve ter no máximo 300 caracteres.")
      .nullable()
      .optional()
      .transform((v) => {
        if (v === undefined) return undefined;
        if (v === null) return null;
        const t = v.trim();
        return t.length > 0 ? t : null;
      }),
    qr_x_ratio: finiteRatioX.optional(),
    qr_y_ratio: finiteRatioY.optional(),
    qr_size_ratio: finiteSizeRatio.optional(),
    qr_quiet_zone: z.boolean().optional(),
    active: z.boolean().optional(),
    display_order: z.coerce.number().int().min(0).max(9999).optional(),
  })
  .strict();

export const qrKitQuerySchema = z.object({
  template: z
    .string()
    .trim()
    .min(1, "Informe o parâmetro template.")
    .max(120, "Identificador de template inválido.")
    .regex(/^[A-Za-z0-9-]+$/, "Identificador de template inválido."),
});

export const QR_TEMPLATE_STAGING_PREFIX = "qr-templates-staging/" as const;

export const QR_TEMPLATE_STAGING_PATH_REGEX =
  /^qr-templates-staging\/[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}\.(png|jpg|jpeg|webp)$/i;

export function isValidQrTemplateStagingPath(path: string): boolean {
  if (!path || path.includes("..") || path.includes("\\")) return false;
  return QR_TEMPLATE_STAGING_PATH_REGEX.test(path);
}

export const qrTemplateUploadUrlRequestSchema = z
  .object({
    fileName: z
      .string()
      .trim()
      .min(1, "Informe o nome do arquivo.")
      .max(200, "Nome do arquivo muito longo."),
    mimeType: z
      .string()
      .trim()
      .toLowerCase()
      .transform((val) => (val === "image/jpg" ? "image/jpeg" : val))
      .pipe(
        z.enum(QR_TEMPLATE_LIMITS.allowedMimeTypes, {
          message: "Formato não suportado. Envie apenas PNG, JPEG ou WebP.",
        })
      ),
    fileSize: z.coerce
      .number()
      .int("Tamanho de arquivo inválido.")
      .min(1, "O arquivo selecionado está vazio.")
      .max(
        QR_TEMPLATE_LIMITS.maxImageSizeBytes,
        "A imagem-base excede o limite máximo de 10 MB."
      ),
  })
  .strict();

export const createQrTemplateFromQuarantineSchema = z
  .object({
    quarantinePath: z
      .string()
      .trim()
      .refine(
        (val) => isValidQrTemplateStagingPath(val),
        "Caminho temporário inválido ou fora da área autorizada."
      ),
    name: z
      .string()
      .trim()
      .min(2, "O nome da arte deve ter pelo menos 2 caracteres.")
      .max(100, "O nome da arte deve ter no máximo 100 caracteres."),
    description: z
      .string()
      .trim()
      .max(300, "A descrição deve ter no máximo 300 caracteres.")
      .nullable()
      .optional()
      .or(z.literal(""))
      .transform((v) => {
        const t = typeof v === "string" ? v.trim() : "";
        return t.length > 0 ? t : null;
      }),
    qrXRatio: finiteRatioX,
    qrYRatio: finiteRatioY,
    qrSizeRatio: finiteSizeRatio,
    qrQuietZone: z.boolean().default(true),
    active: z.boolean().default(true),
    displayOrder: z.coerce.number().int().min(0).max(9999).default(0),
  })
  .strict();
