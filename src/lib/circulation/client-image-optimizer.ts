"use client";

import { V4_MEDIA_LIMITS } from "@/domain/schemas/circulation.schema";

const CLIENT_OPTIMIZE_MAX_EDGE = V4_MEDIA_LIMITS.maxOutputImageDimensionPx;
const CLIENT_OPTIMIZE_TRIGGER_BYTES = 2.5 * 1024 * 1024;

function replaceFileExtension(name: string, nextExt: string): string {
  const idx = name.lastIndexOf(".");
  const base = idx > 0 ? name.slice(0, idx) : name;
  return `${base}.${nextExt}`;
}

function canvasToBlob(
  canvas: HTMLCanvasElement,
  mimeType: string,
  quality: number
): Promise<Blob | null> {
  return new Promise((resolve) => {
    if (typeof canvas.toBlob !== "function") {
      resolve(null);
      return;
    }
    canvas.toBlob((blob) => resolve(blob), mimeType, quality);
  });
}

async function decodeImageDimensions(file: File): Promise<{
  source: CanvasImageSource;
  width: number;
  height: number;
  cleanup: () => void;
} | null> {
  if (typeof window === "undefined" || typeof document === "undefined") {
    return null;
  }

  if (typeof createImageBitmap === "function") {
    try {
      const bitmap = await createImageBitmap(file);
      return {
        source: bitmap,
        width: bitmap.width,
        height: bitmap.height,
        cleanup: () => bitmap.close(),
      };
    } catch {
      // Fallback para HTMLImageElement abaixo
    }
  }

  if (typeof URL === "undefined" || typeof URL.createObjectURL !== "function") {
    return null;
  }

  const objectUrl = URL.createObjectURL(file);
  try {
    const img = await new Promise<HTMLImageElement>((resolve, reject) => {
      const el = new Image();
      el.onload = () => resolve(el);
      el.onerror = () => reject(new Error("decode_failed"));
      el.src = objectUrl;
    });

    return {
      source: img,
      width: img.naturalWidth,
      height: img.naturalHeight,
      cleanup: () => URL.revokeObjectURL(objectUrl),
    };
  } catch {
    URL.revokeObjectURL(objectUrl);
    return null;
  }
}

/**
 * Redimensiona/comprime imagens grandes no navegador antes do upload assinado ao Supabase Storage:
 * - Mantém lado maior <= 2560 px;
 * - Converte para WebP (ou JPEG como fallback), já removendo EXIF/GPS no client;
 * - Se a imagem já for leve e menor que 2560 px, ou se o ambiente não suportar Canvas,
 *   retorna o arquivo original intacto (o servidor também reprocessa via `sharp`).
 */
export async function optimizeImageForUpload(file: File): Promise<File> {
  const decoded = await decodeImageDimensions(file);
  if (!decoded) return file;

  try {
    const { source, width, height } = decoded;
    if (width < 1 || height < 1) return file;

    const maxEdge = Math.max(width, height);
    const needsResize = maxEdge > CLIENT_OPTIMIZE_MAX_EDGE;
    const needsCompress = file.size > CLIENT_OPTIMIZE_TRIGGER_BYTES;

    if (!needsResize && !needsCompress) {
      return file;
    }

    const scale = needsResize ? CLIENT_OPTIMIZE_MAX_EDGE / maxEdge : 1;
    const targetWidth = Math.max(1, Math.round(width * scale));
    const targetHeight = Math.max(1, Math.round(height * scale));

    const canvas = document.createElement("canvas");
    canvas.width = targetWidth;
    canvas.height = targetHeight;
    const ctx = canvas.getContext("2d");
    if (!ctx) return file;

    ctx.drawImage(source, 0, 0, targetWidth, targetHeight);

    let blob = await canvasToBlob(canvas, "image/webp", 0.86);
    let finalMime = "image/webp";
    let finalExt = "webp";

    if (!blob || blob.type !== "image/webp") {
      blob = await canvasToBlob(canvas, "image/jpeg", 0.86);
      finalMime = "image/jpeg";
      finalExt = "jpg";
    }

    if (!blob || blob.size === 0) {
      return file;
    }

    // Só substitui se realmente redimensionou ou reduziu o tamanho final
    if (!needsResize && blob.size >= file.size) {
      return file;
    }

    return new File([blob], replaceFileExtension(file.name, finalExt), {
      type: finalMime,
      lastModified: file.lastModified,
    });
  } finally {
    decoded.cleanup();
  }
}
