import "server-only";
import crypto from "node:crypto";
import sharp, { type Metadata } from "sharp";
import {
  hasAllowedAudioExtension,
  V4_MEDIA_LIMITS,
} from "@/domain/schemas/circulation.schema";

export class MediaInspectionError extends Error {
  readonly code:
    | "FILE_TOO_LARGE"
    | "EMPTY_FILE"
    | "BLOCKED_PAYLOAD"
    | "INVALID_MAGIC_BYTES"
    | "MIME_MISMATCH"
    | "DIMENSIONS_EXCEEDED"
    | "MALFORMED_MEDIA";

  constructor(
    code: MediaInspectionError["code"],
    message: string
  ) {
    super(message);
    this.code = code;
    this.name = "MediaInspectionError";
  }
}

export interface ReprocessedImageResult {
  readonly buffer: Buffer;
  readonly mimeType: "image/webp";
  readonly extension: "webp";
  readonly width: number;
  readonly height: number;
  readonly sizeBytes: number;
  /** SHA-256 em hexadecimal minúsculo do arquivo WebP final processado (Seção 2.4 / 9.6). */
  readonly fileHash: string;
}

export type CanonicalAudioMime =
  | "audio/mpeg"
  | "audio/wav"
  | "audio/ogg"
  | "audio/mp4";

export type CanonicalAudioExtension = "mp3" | "wav" | "ogg" | "m4a";

export interface InspectedAudioHeaderResult {
  readonly mimeType: CanonicalAudioMime;
  readonly extension: CanonicalAudioExtension;
  readonly sizeBytes: number;
}

export interface InspectedAudioResult extends InspectedAudioHeaderResult {
  readonly buffer: Buffer;
}

const DANGEROUS_TEXT_PREFIXES = [
  "<svg",
  "<?xml",
  "<!doctype",
  "<html",
  "<script",
  "<iframe",
  "<head",
  "<body",
];

function assertNoMarkupPayload(buffer: Buffer): void {
  const headText = buffer
    .subarray(0, Math.min(buffer.length, 512))
    .toString("utf8")
    .trimStart()
    .toLowerCase();

  for (const sig of DANGEROUS_TEXT_PREFIXES) {
    if (headText.startsWith(sig) || headText.includes("<svg") || headText.includes("<script")) {
      throw new MediaInspectionError(
        "BLOCKED_PAYLOAD",
        "SVG, HTML e scripts são estritamente bloqueados no upload de mídia."
      );
    }
  }
}

export type DetectedImageMagic = "image/jpeg" | "image/png" | "image/webp";

export function detectImageMagicBytes(buffer: Buffer): DetectedImageMagic | null {
  if (buffer.length < 12) return null;

  // JPEG: FF D8 FF
  if (buffer[0] === 0xff && buffer[1] === 0xd8 && buffer[2] === 0xff) {
    return "image/jpeg";
  }

  // PNG: 89 50 4E 47 0D 0A 1A 0A
  if (
    buffer[0] === 0x89 &&
    buffer[1] === 0x50 &&
    buffer[2] === 0x4e &&
    buffer[3] === 0x47 &&
    buffer[4] === 0x0d &&
    buffer[5] === 0x0a &&
    buffer[6] === 0x1a &&
    buffer[7] === 0x0a
  ) {
    return "image/png";
  }

  // WebP: RIFF....WEBP
  if (
    buffer.subarray(0, 4).toString("ascii") === "RIFF" &&
    buffer.subarray(8, 12).toString("ascii") === "WEBP"
  ) {
    return "image/webp";
  }

  return null;
}

export type DetectedAudioMagic = {
  readonly mimeType: CanonicalAudioMime;
  readonly extension: CanonicalAudioExtension;
};

const VALID_RIFF_WAVE_SUBCHUNKS = new Set([
  "fmt ",
  "JUNK",
  "LIST",
  "bext",
  "fact",
  "data",
  "iXML",
  "PAD ",
  "FLLR",
  "cue ",
  "smpl",
  "PEAK",
]);

function isValidRiffWaveHeader(buffer: Buffer): boolean {
  if (buffer.length < 20) return false;
  if (buffer.subarray(0, 4).toString("ascii") !== "RIFF") return false;
  if (buffer.subarray(8, 12).toString("ascii") !== "WAVE") return false;

  const riffChunkSize = buffer.readUInt32LE(4);
  // Cabeçalho WAVE mínimo: 4 bytes ("WAVE") + 8 bytes (subchunk id+size)
  if (riffChunkSize < 12) return false;

  const firstSubchunkId = buffer.subarray(12, 16).toString("ascii");
  if (VALID_RIFF_WAVE_SUBCHUNKS.has(firstSubchunkId)) {
    return true;
  }

  // Aceita outros subchunks RIFF com 4 bytes ASCII imprimíveis e tamanho estrutural plausível
  return /^[\x20-\x7e]{4}$/.test(firstSubchunkId);
}

export function detectAudioMagicBytes(buffer: Buffer): DetectedAudioMagic | null {
  if (buffer.length < 12) return null;

  // WAV: RIFF + tamanho válido + WAVE + subchunk RIFF válido
  if (isValidRiffWaveHeader(buffer)) {
    return { mimeType: "audio/wav", extension: "wav" };
  }

  // OGG: "OggS"
  if (buffer.subarray(0, 4).toString("ascii") === "OggS") {
    return { mimeType: "audio/ogg", extension: "ogg" };
  }

  // MP3 com tag ID3v2 ("ID3" + major version <= 4 + flags/synchsafe válidos)
  if (
    buffer.subarray(0, 3).toString("ascii") === "ID3" &&
    buffer[3] <= 4 &&
    buffer[4] !== 0xff
  ) {
    return { mimeType: "audio/mpeg", extension: "mp3" };
  }

  // MP3 frame sync sem ID3:
  // - 11 bits de sync (0xFF + top 3 bits 111)
  // - versão MPEG != 01 (reservado)
  // - layer != 00 (reservado)
  // - bitrate index != 1111 (inválido)
  if (
    buffer[0] === 0xff &&
    (buffer[1] & 0xe0) === 0xe0 &&
    (buffer[1] & 0x18) !== 0x08 &&
    (buffer[1] & 0x06) !== 0x00 &&
    (buffer[2] & 0xf0) !== 0xf0
  ) {
    return { mimeType: "audio/mpeg", extension: "mp3" };
  }

  // M4A / MP4 ISO Base Media: bytes 4..7 == "ftyp"
  if (buffer.subarray(4, 8).toString("ascii") === "ftyp") {
    const majorBrand = buffer.subarray(8, 12).toString("ascii");
    if (
      ["M4A ", "M4B ", "mp42", "mp41", "isom", "iso2", "qt  "].includes(
        majorBrand
      )
    ) {
      return { mimeType: "audio/mp4", extension: "m4a" };
    }
  }

  return null;
}

const AUDIO_MIME_TO_CANONICAL: Record<string, CanonicalAudioMime> = {
  "audio/mpeg": "audio/mpeg",
  "audio/mp3": "audio/mpeg",
  "audio/wav": "audio/wav",
  "audio/x-wav": "audio/wav",
  "audio/wave": "audio/wav",
  "audio/vnd.wave": "audio/wav",
  "audio/ogg": "audio/ogg",
  "application/ogg": "audio/ogg",
  "audio/mp4": "audio/mp4",
  "audio/x-m4a": "audio/mp4",
  "audio/aac": "audio/mp4",
};

const AUDIO_EXT_TO_CANONICAL: Record<string, CanonicalAudioMime> = {
  ".mp3": "audio/mpeg",
  ".wav": "audio/wav",
  ".ogg": "audio/ogg",
  ".m4a": "audio/mp4",
};

export function normalizeDeclaredAudioMime(
  declaredMime: string | undefined
): CanonicalAudioMime | "application/octet-stream" | null {
  if (!declaredMime) return null;
  const cleaned = declaredMime.trim().toLowerCase().split(";")[0]?.trim() ?? "";
  if (cleaned === "application/octet-stream") {
    return "application/octet-stream";
  }
  return AUDIO_MIME_TO_CANONICAL[cleaned] ?? null;
}

function getCanonicalMimeFromFilename(
  filename: string | undefined
): CanonicalAudioMime | null {
  if (!filename) return null;
  const trimmed = filename.trim().toLowerCase();
  const dotIdx = trimmed.lastIndexOf(".");
  if (dotIdx < 0) return null;
  return AUDIO_EXT_TO_CANONICAL[trimmed.slice(dotIdx)] ?? null;
}

/**
 * Vistoria técnica completa e reprocessamento seguro de imagem via `sharp` (Seção 2.4):
 * 1. Valida tamanho (<= 20 MB) e rejeita SVG/HTML/scripts;
 * 2. Verifica magic bytes reais e consistência com MIME declarado (case-insensitive, `image/jpg` -> `image/jpeg`);
 * 3. Valida integridade estrutural com `failOn: "truncated"` e `limitInputPixels = 100 MP`
 *    (aceita fotos reais de câmera mobile 12–64 MP, JPEG progressivo e segmentos MPF/EXIF/GainMap sem falso positivo,
 *    mantendo bloqueio real contra arquivos truncados/corrompidos e decompression bombs);
 * 4. Aplica rotação EXIF nos pixels, redimensiona automaticamente para lado maior <= 2560 px,
 *    remove integralmente EXIF/GPS/metadados e reencoda em WebP limpo.
 */
export async function inspectAndReprocessImage(input: {
  buffer: Buffer;
  declaredMime?: string;
}): Promise<ReprocessedImageResult> {
  const { buffer, declaredMime } = input;

  if (!buffer || buffer.length === 0) {
    throw new MediaInspectionError("EMPTY_FILE", "Arquivo de imagem vazio.");
  }

  if (buffer.length > V4_MEDIA_LIMITS.maxImageSizeBytes) {
    const maxMb = Math.round(V4_MEDIA_LIMITS.maxImageSizeBytes / (1024 * 1024));
    throw new MediaInspectionError(
      "FILE_TOO_LARGE",
      `A imagem excede o limite máximo permitido de ${maxMb} MB.`
    );
  }

  assertNoMarkupPayload(buffer);

  const detectedMime = detectImageMagicBytes(buffer);
  if (!detectedMime) {
    throw new MediaInspectionError(
      "INVALID_MAGIC_BYTES",
      "Assinatura binária de imagem inválida. Envie apenas JPEG, PNG ou WebP."
    );
  }

  if (declaredMime) {
    const normalizedDeclared = declaredMime.trim().toLowerCase();
    const canonicalDeclared =
      normalizedDeclared === "image/jpg" ? "image/jpeg" : normalizedDeclared;
    if (canonicalDeclared !== detectedMime) {
      throw new MediaInspectionError(
        "MIME_MISMATCH",
        `Tipo MIME declarado (${declaredMime}) incompatível com a assinatura real (${detectedMime}).`
      );
    }
  }

  let metadata: Metadata;
  try {
    metadata = await sharp(buffer, {
      failOn: "truncated",
      limitInputPixels: V4_MEDIA_LIMITS.maxInputImagePixels,
    }).metadata();
  } catch (err) {
    const msg = err instanceof Error ? err.message.toLowerCase() : "";
    if (msg.includes("pixel limit")) {
      throw new MediaInspectionError(
        "DIMENSIONS_EXCEEDED",
        "A resolução da imagem excede o limite máximo de segurança (100 megapixels). Reduza a resolução antes de enviar."
      );
    }
    throw new MediaInspectionError(
      "MALFORMED_MEDIA",
      "Não foi possível ler a imagem. O arquivo parece corrompido ou truncado."
    );
  }

  const width = metadata.width ?? 0;
  const height = metadata.height ?? 0;

  if (
    width < 1 ||
    height < 1 ||
    width > V4_MEDIA_LIMITS.maxInputImageDimensionPx ||
    height > V4_MEDIA_LIMITS.maxInputImageDimensionPx ||
    width * height > V4_MEDIA_LIMITS.maxInputImagePixels
  ) {
    throw new MediaInspectionError(
      "DIMENSIONS_EXCEEDED",
      `Dimensões da imagem (${width}x${height}) fora do limite de segurança permitido (máximo ${V4_MEDIA_LIMITS.maxInputImageDimensionPx}px por lado).`
    );
  }

  if (
    metadata.format !== "jpeg" &&
    metadata.format !== "png" &&
    metadata.format !== "webp"
  ) {
    throw new MediaInspectionError(
      "INVALID_MAGIC_BYTES",
      "Formato de imagem não autorizado."
    );
  }

  try {
    // `.rotate()` orienta os pixels; `.resize(inside, withoutEnlargement)` limita lado maior a 2560px;
    // ausência de `.withMetadata()` remove integralmente EXIF, GPS, XMP e perfis sensíveis.
    const { data, info } = await sharp(buffer, {
      failOn: "truncated",
      limitInputPixels: V4_MEDIA_LIMITS.maxInputImagePixels,
    })
      .rotate()
      .resize({
        width: V4_MEDIA_LIMITS.maxOutputImageDimensionPx,
        height: V4_MEDIA_LIMITS.maxOutputImageDimensionPx,
        fit: "inside",
        withoutEnlargement: true,
      })
      .webp({ quality: 84, effort: 4 })
      .toBuffer({ resolveWithObject: true });

    if (
      info.width < 1 ||
      info.height < 1 ||
      info.width > V4_MEDIA_LIMITS.maxOutputImageDimensionPx ||
      info.height > V4_MEDIA_LIMITS.maxOutputImageDimensionPx
    ) {
      throw new MediaInspectionError(
        "DIMENSIONS_EXCEEDED",
        `Imagem reprocessada excedeu o limite máximo de ${V4_MEDIA_LIMITS.maxOutputImageDimensionPx}px.`
      );
    }

    const fileHash = crypto.createHash("sha256").update(data).digest("hex");

    return {
      buffer: data,
      mimeType: "image/webp",
      extension: "webp",
      width: info.width,
      height: info.height,
      sizeBytes: data.byteLength,
      fileHash,
    };
  } catch (err) {
    if (err instanceof MediaInspectionError) throw err;
    throw new MediaInspectionError(
      "MALFORMED_MEDIA",
      "Falha ao decodificar ou reprocessar a imagem com segurança."
    );
  }
}

/**
 * Vistoria técnica de arquivo de áudio usando apenas o cabeçalho parcial (ex.: 64 KB)
 * e o tamanho total verificado no Storage — evita alocar até 50 MB em RAM na Vercel.
 */
export function inspectAudioHeader(input: {
  headerBuffer: Buffer;
  totalSizeBytes: number;
  maxSizeBytes?: number;
  declaredMime?: string;
  declaredFilename?: string;
}): InspectedAudioHeaderResult {
  const {
    headerBuffer,
    totalSizeBytes,
    maxSizeBytes = V4_MEDIA_LIMITS.maxAudioSizeBytes,
    declaredMime,
    declaredFilename,
  } = input;

  if (!headerBuffer || headerBuffer.length === 0 || totalSizeBytes <= 0) {
    throw new MediaInspectionError("EMPTY_FILE", "Arquivo de áudio vazio.");
  }

  if (totalSizeBytes > maxSizeBytes) {
    const maxMb = Math.round(maxSizeBytes / (1024 * 1024));
    throw new MediaInspectionError(
      "FILE_TOO_LARGE",
      `O áudio excede o limite máximo permitido de ${maxMb} MB.`
    );
  }

  assertNoMarkupPayload(headerBuffer);

  const detected = detectAudioMagicBytes(headerBuffer);
  if (!detected) {
    throw new MediaInspectionError(
      "INVALID_MAGIC_BYTES",
      "Assinatura binária de áudio inválida. Envie apenas MP3, WAV, OGG ou M4A."
    );
  }

  if (declaredMime) {
    const normalizedDeclared = normalizeDeclaredAudioMime(declaredMime);
    if (!normalizedDeclared) {
      throw new MediaInspectionError(
        "MIME_MISMATCH",
        "Tipo de arquivo de áudio não suportado. Envie apenas MP3, WAV, OGG ou M4A."
      );
    }

    if (normalizedDeclared === "application/octet-stream") {
      if (!hasAllowedAudioExtension(declaredFilename)) {
        throw new MediaInspectionError(
          "MIME_MISMATCH",
          "Arquivo de áudio genérico exige extensão permitida (.mp3, .wav, .ogg ou .m4a)."
        );
      }
      const extCanonical = getCanonicalMimeFromFilename(declaredFilename);
      if (extCanonical && extCanonical !== detected.mimeType) {
        throw new MediaInspectionError(
          "MIME_MISMATCH",
          "A extensão informada não corresponde ao conteúdo real do arquivo de áudio."
        );
      }
    } else if (normalizedDeclared !== detected.mimeType) {
      throw new MediaInspectionError(
        "MIME_MISMATCH",
        "Tipo MIME de áudio incompatível com a assinatura real do arquivo."
      );
    }
  }

  return {
    mimeType: detected.mimeType,
    extension: detected.extension,
    sizeBytes: totalSizeBytes,
  };
}

/**
 * Vistoria técnica de buffer completo de áudio opcional (MP3, WAV, OGG, M4A até 50 MB — Seção 2.5).
 */
export function inspectAudioBuffer(input: {
  buffer: Buffer;
  declaredMime?: string;
  declaredFilename?: string;
  maxSizeBytes?: number;
}): InspectedAudioResult {
  const headerResult = inspectAudioHeader({
    headerBuffer: input.buffer.subarray(0, Math.min(input.buffer.length, 65536)),
    totalSizeBytes: input.buffer.byteLength,
    maxSizeBytes: input.maxSizeBytes,
    declaredMime: input.declaredMime,
    declaredFilename: input.declaredFilename,
  });

  return {
    buffer: input.buffer,
    mimeType: headerResult.mimeType,
    extension: headerResult.extension,
    sizeBytes: headerResult.sizeBytes,
  };
}
