export type IskraStorageBucket =
  | "editorial-media"
  | "artwork-display"
  | "artwork-originals";

export interface StoragePolicySpec {
  readonly bucket: IskraStorageBucket;
  readonly maxSizeBytes: number;
  readonly allowedMimeTypes: readonly string[];
  readonly requiredRole: "editor" | "admin";
}

export const STORAGE_POLICIES: Record<IskraStorageBucket, StoragePolicySpec> = {
  "editorial-media": {
    bucket: "editorial-media",
    maxSizeBytes: 15 * 1024 * 1024, // 15 MB
    allowedMimeTypes: [
      "image/jpeg",
      "image/png",
      "image/webp",
      "image/avif",
      "video/mp4",
    ],
    requiredRole: "editor",
  },
  "artwork-display": {
    bucket: "artwork-display",
    maxSizeBytes: 25 * 1024 * 1024, // 25 MB
    allowedMimeTypes: ["image/jpeg", "image/png", "image/webp", "image/avif"],
    requiredRole: "admin",
  },
  "artwork-originals": {
    bucket: "artwork-originals",
    maxSizeBytes: 100 * 1024 * 1024, // 100 MB
    allowedMimeTypes: ["image/tiff", "image/png", "image/jpeg"],
    requiredRole: "admin",
  },
};

const MIME_TO_EXT: Record<string, string> = {
  "image/jpeg": "jpg",
  "image/png": "png",
  "image/webp": "webp",
  "image/avif": "avif",
  "image/tiff": "tiff",
  "video/mp4": "mp4",
};

export interface UploadValidationResult {
  readonly ok: boolean;
  readonly error?: string;
}

export function validateUploadMetadata(input: {
  bucket: IskraStorageBucket;
  mimeType: string;
  sizeBytes: number;
  altText: string;
}): UploadValidationResult {
  const policy = STORAGE_POLICIES[input.bucket];

  if (!policy.allowedMimeTypes.includes(input.mimeType)) {
    return {
      ok: false,
      error: `Formato não permitido (${input.mimeType}) para o bucket ${input.bucket}.`,
    };
  }

  if (input.sizeBytes <= 0 || input.sizeBytes > policy.maxSizeBytes) {
    return {
      ok: false,
      error: `Tamanho de arquivo fora do limite permitido (${Math.round(
        policy.maxSizeBytes / (1024 * 1024)
      )} MB).`,
    };
  }

  if (input.altText.trim().length < 3) {
    return {
      ok: false,
      error: "Texto alternativo (alt) obrigatório com no mínimo 3 caracteres.",
    };
  }

  return { ok: true };
}

export function buildSafeStoragePath(
  bucket: IskraStorageBucket,
  mimeType: string,
  uniqueId: string
): string {
  const ext = MIME_TO_EXT[mimeType] ?? "bin";
  const safeId = uniqueId.replace(/[^a-zA-Z0-9_-]/g, "");
  return `${bucket}/${safeId}.${ext}`;
}
