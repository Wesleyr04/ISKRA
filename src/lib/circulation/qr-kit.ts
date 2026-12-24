import "server-only";
import QRCode from "qrcode";
import sharp, { type Metadata } from "sharp";
import {
  computeAndValidateQrPlacement,
  QR_TEMPLATE_LIMITS,
} from "@/domain/schemas/qr-templates.schema";
import {
  detectImageMagicBytes,
  MediaInspectionError,
} from "@/lib/circulation/media-inspector";

const DANGEROUS_PREFIXES = [
  "<svg",
  "<?xml",
  "<!doctype",
  "<html",
  "<script",
  "<iframe",
];

function assertNoMarkup(buffer: Buffer): void {
  const head = buffer
    .subarray(0, Math.min(buffer.length, 512))
    .toString("utf8")
    .trimStart()
    .toLowerCase();
  for (const sig of DANGEROUS_PREFIXES) {
    if (head.startsWith(sig) || head.includes("<svg") || head.includes("<script")) {
      throw new MediaInspectionError(
        "BLOCKED_PAYLOAD",
        "SVG, HTML e scripts são bloqueados no envio de artes-base."
      );
    }
  }
}

export interface ReprocessedTemplateImage {
  readonly buffer: Buffer;
  readonly mimeType: "image/png" | "image/webp";
  readonly extension: "png" | "webp";
  readonly width: number;
  readonly height: number;
  readonly sizeBytes: number;
}

/**
 * Vistoria e reprocessa a arte-base de divulgação do QR Code via `sharp`:
 * - Valida tamanho <= 10 MB, magic bytes (PNG/JPEG/WebP), bloqueio de SVG/HTML e dimensões <= 4096×4096;
 * - Aplica orientação EXIF e remove integralmente EXIF/GPS/XMP;
 * - Preserva PNG para entradas PNG (nitidez máxima / transparência) e WebP alta qualidade (q=92) para JPEG/WebP.
 */
export async function inspectAndReprocessTemplateImage(input: {
  readonly buffer: Buffer;
  readonly declaredMime?: string;
}): Promise<ReprocessedTemplateImage> {
  const { buffer, declaredMime } = input;

  if (!buffer || buffer.length === 0) {
    throw new MediaInspectionError("EMPTY_FILE", "Arquivo de imagem vazio.");
  }

  if (buffer.length > QR_TEMPLATE_LIMITS.maxImageSizeBytes) {
    throw new MediaInspectionError(
      "FILE_TOO_LARGE",
      "A arte-base excede o limite máximo de 10 MB."
    );
  }

  assertNoMarkup(buffer);

  const detectedMime = detectImageMagicBytes(buffer);
  if (!detectedMime) {
    throw new MediaInspectionError(
      "INVALID_MAGIC_BYTES",
      "Assinatura binária inválida. Envie apenas PNG, JPEG ou WebP."
    );
  }

  if (declaredMime) {
    const normalized = declaredMime.trim().toLowerCase();
    const canonical = normalized === "image/jpg" ? "image/jpeg" : normalized;
    if (canonical !== detectedMime) {
      throw new MediaInspectionError(
        "MIME_MISMATCH",
        "O tipo MIME declarado não corresponde à assinatura real da imagem."
      );
    }
  }

  let metadata: Metadata;
  try {
    metadata = await sharp(buffer, {
      failOn: "truncated",
      limitInputPixels:
        QR_TEMPLATE_LIMITS.maxDimensionPx * QR_TEMPLATE_LIMITS.maxDimensionPx,
    }).metadata();
  } catch {
    throw new MediaInspectionError(
      "MALFORMED_MEDIA",
      "Não foi possível ler a arte-base. O arquivo parece corrompido ou excede 4096×4096px."
    );
  }

  const width = metadata.width ?? 0;
  const height = metadata.height ?? 0;
  if (
    width < 1 ||
    height < 1 ||
    width > QR_TEMPLATE_LIMITS.maxDimensionPx ||
    height > QR_TEMPLATE_LIMITS.maxDimensionPx
  ) {
    throw new MediaInspectionError(
      "DIMENSIONS_EXCEEDED",
      `As dimensões da arte-base (${width}×${height}px) excedem o limite máximo de ${QR_TEMPLATE_LIMITS.maxDimensionPx}×${QR_TEMPLATE_LIMITS.maxDimensionPx}px.`
    );
  }

  if (
    metadata.format !== "png" &&
    metadata.format !== "jpeg" &&
    metadata.format !== "webp"
  ) {
    throw new MediaInspectionError(
      "INVALID_MAGIC_BYTES",
      "Formato de arte-base não autorizado."
    );
  }

  try {
    const pipeline = sharp(buffer, {
      failOn: "truncated",
      limitInputPixels:
        QR_TEMPLATE_LIMITS.maxDimensionPx * QR_TEMPLATE_LIMITS.maxDimensionPx,
    }).rotate();

    if (metadata.format === "png") {
      const { data, info } = await pipeline
        .png({ compressionLevel: 6 })
        .toBuffer({ resolveWithObject: true });

      return {
        buffer: data,
        mimeType: "image/png",
        extension: "png",
        width: info.width,
        height: info.height,
        sizeBytes: data.byteLength,
      };
    }

    const { data, info } = await pipeline
      .webp({ quality: 92, effort: 4 })
      .toBuffer({ resolveWithObject: true });

    return {
      buffer: data,
      mimeType: "image/webp",
      extension: "webp",
      width: info.width,
      height: info.height,
      sizeBytes: data.byteLength,
    };
  } catch (err) {
    if (err instanceof MediaInspectionError) throw err;
    throw new MediaInspectionError(
      "MALFORMED_MEDIA",
      "Falha ao reprocessar a arte-base com segurança."
    );
  }
}

/**
 * Compõe apenas o QR Code da obra sobre a arte-base (sem textos dinâmicos)
 * usando `qrcode` + `sharp`, retornando PNG em alta resolução com dimensões
 * exatamente idênticas às da arte-base.
 */
export async function composeArtworkQrKitPng(input: {
  readonly templateImageBuffer: Buffer;
  readonly qrUrl: string;
  readonly qrXRatio: number;
  readonly qrYRatio: number;
  readonly qrSizeRatio: number;
  readonly qrQuietZone: boolean;
}): Promise<{ readonly buffer: Buffer; readonly width: number; readonly height: number }> {
  const baseMeta = await sharp(input.templateImageBuffer, {
    failOn: "truncated",
  }).metadata();

  const imageWidth = baseMeta.width ?? 0;
  const imageHeight = baseMeta.height ?? 0;

  const { left, top, size } = computeAndValidateQrPlacement({
    imageWidth,
    imageHeight,
    qrXRatio: input.qrXRatio,
    qrYRatio: input.qrYRatio,
    qrSizeRatio: input.qrSizeRatio,
  });

  const rawQrPng = await QRCode.toBuffer(input.qrUrl, {
    type: "png",
    errorCorrectionLevel: "M",
    margin: input.qrQuietZone ? 2 : 0,
    width: size,
    color: {
      dark: "#09090B",
      light: input.qrQuietZone ? "#FFFFFF" : "#00000000",
    },
  });

  // Garante exatamente `size × size` sem borramento (kernel nearest mantém módulos nítidos)
  const exactQrPng = await sharp(rawQrPng)
    .resize({
      width: size,
      height: size,
      fit: "contain",
      kernel: sharp.kernel.nearest,
      background: input.qrQuietZone
        ? { r: 255, g: 255, b: 255, alpha: 1 }
        : { r: 0, g: 0, b: 0, alpha: 0 },
    })
    .png()
    .toBuffer();

  // Teto seguro abaixo do limite de 4,5 MB de resposta HTTP das Serverless Functions da Vercel
  const MAX_SERVERLESS_PNG_BYTES = 4_000_000;

  let composed = await sharp(input.templateImageBuffer)
    .composite([{ input: exactQrPng, left, top }])
    .png({ compressionLevel: 6 })
    .toBuffer({ resolveWithObject: true });

  if (composed.data.byteLength > MAX_SERVERLESS_PNG_BYTES) {
    composed = await sharp(input.templateImageBuffer)
      .composite([{ input: exactQrPng, left, top }])
      .png({ compressionLevel: 9, palette: true, quality: 90, effort: 6 })
      .toBuffer({ resolveWithObject: true });
  }

  return {
    buffer: composed.data,
    width: composed.info.width,
    height: composed.info.height,
  };
}
