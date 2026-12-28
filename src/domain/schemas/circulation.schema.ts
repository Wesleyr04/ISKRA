import { z } from "zod";
import { isAllowedVulgoColor } from "@/lib/circulation/vulgo-palette";

export const DEFAULT_MAX_ARTWORKS_PER_PARTICIPANT_PER_DAY = 5 as const;
export const DAILY_ARTWORK_LIMIT_REACHED_CODE =
  "DAILY_ARTWORK_LIMIT_REACHED" as const;
export const DUPLICATE_IMAGE_HASH_CODE = "DUPLICATE_IMAGE_HASH" as const;

export function buildDailyArtworkLimitMessage(limit: number): string {
  return `Você atingiu o limite diário de ${limit} ${limit === 1 ? "obra publicada" : "obras publicadas"} hoje. Volte amanhã para publicar novas obras.`;
}

export const DUPLICATE_IMAGE_HASH_MESSAGE =
  "Esta imagem já foi publicada anteriormente por este vulgo. Envie uma imagem diferente." as const;

export const V4_MEDIA_LIMITS = {
  minImages: 1,
  maxImages: 3,
  /** Teto de entrada por imagem (suporta fotos reais de câmera mobile; client otimiza antes do PUT assinado). */
  maxImageSizeBytes: 20 * 1024 * 1024, // 20 MB
  /** Lado maior final após redimensionamento automático (WebP limpo sem EXIF/GPS). */
  maxOutputImageDimensionPx: 2560,
  /** Limite legado mantido por compatibilidade com referências existentes. */
  maxImageDimensionPx: 4096,
  /** Teto de dimensão de entrada para aceitar câmeras de 12–64 MP sem abrir brecha a image bombs. */
  maxInputImageDimensionPx: 14000,
  /** Teto total de pixels de entrada (100 MP) contra decompression bombs sem falso positivo em celulares modernos. */
  maxInputImagePixels: 100_000_000,
  allowedImageMimeTypes: ["image/jpeg", "image/png", "image/webp"] as const,
  defaultMaxAudioSizeMb: 50,
  maxAudioSizeBytes: 50 * 1024 * 1024, // 50 MB (Seção 2.5 v4.6)
  allowedAudioExtensions: [".mp3", ".wav", ".ogg", ".m4a"] as const,
  canonicalAudioMimeTypes: [
    "audio/mpeg",
    "audio/wav",
    "audio/ogg",
    "audio/mp4",
  ] as const,
  allowedAudioMimeTypes: [
    "audio/mpeg",
    "audio/mp3",
    "audio/wav",
    "audio/x-wav",
    "audio/wave",
    "audio/vnd.wave",
    "audio/ogg",
    "application/ogg",
    "audio/mp4",
    "audio/x-m4a",
    "audio/aac",
    "application/octet-stream",
  ] as const,
  uploadSessionTtlSeconds: 15 * 60, // 15 minutos
} as const;

export function hasAllowedAudioExtension(filename: string | undefined): boolean {
  if (!filename) return false;
  const trimmed = filename.trim().toLowerCase();
  const dotIdx = trimmed.lastIndexOf(".");
  if (dotIdx < 0) return false;
  const ext = trimmed.slice(dotIdx);
  return (V4_MEDIA_LIMITS.allowedAudioExtensions as readonly string[]).includes(
    ext
  );
}

export const vulgoInputSchema = z
  .string()
  .trim()
  .min(2, "O vulgo deve ter pelo menos 2 caracteres.")
  .max(40, "O vulgo deve ter no máximo 40 caracteres.");

export const pinInputSchema = z
  .string()
  .min(4, "O PIN deve ter entre 4 e 12 caracteres.")
  .max(12, "O PIN deve ter entre 4 e 12 caracteres.")
  .regex(
    /^[A-Za-z0-9!@#$%&*_.-]+$/,
    "O PIN não pode conter espaços ou caracteres de controle."
  );

export const accentColorInputSchema = z
  .string()
  .trim()
  .optional()
  .or(z.literal(""))
  .transform((val) => {
    const t = (val ?? "").trim().toLowerCase();
    return t.length > 0 ? t : "";
  })
  .refine(
    (val) => val === "" || isAllowedVulgoColor(val),
    "Escolha uma cor válida da paleta curada do ISKRA."
  );

export const updateParticipantColorSchema = z.object({
  accent_color: z
    .string()
    .trim()
    .transform((v) => v.toLowerCase())
    .refine(
      (v) => isAllowedVulgoColor(v),
      "Escolha uma cor válida da paleta curada do ISKRA."
    ),
  vulgo: vulgoInputSchema.optional(),
  pin: pinInputSchema.optional(),
});

export const uploadAuthorizeFileSchema = z.discriminatedUnion("slot", [
  z.object({
    slot: z.literal("image"),
    position: z.union([z.literal(0), z.literal(1), z.literal(2)]),
    mime_type: z
      .string()
      .trim()
      .toLowerCase()
      .transform((val) => (val === "image/jpg" ? "image/jpeg" : val))
      .pipe(z.enum(V4_MEDIA_LIMITS.allowedImageMimeTypes)),
    size_bytes: z
      .number()
      .int()
      .min(1)
      .max(V4_MEDIA_LIMITS.maxImageSizeBytes),
    filename: z.string().trim().min(1).max(180).optional(),
  }),
  z
    .object({
      slot: z.literal("audio"),
      mime_type: z
        .string()
        .trim()
        .toLowerCase()
        .pipe(z.enum(V4_MEDIA_LIMITS.allowedAudioMimeTypes)),
      size_bytes: z
        .number()
        .int()
        .min(1)
        .max(V4_MEDIA_LIMITS.maxAudioSizeBytes),
      filename: z.string().trim().min(1).max(180).optional(),
    })
    .superRefine((file, ctx) => {
      if (
        file.mime_type === "application/octet-stream" &&
        !hasAllowedAudioExtension(file.filename)
      ) {
        ctx.addIssue({
          code: z.ZodIssueCode.custom,
          path: ["filename"],
          message:
            "Arquivos com tipo genérico exigem extensão permitida (.mp3, .wav, .ogg ou .m4a).",
        });
      }
    }),
]);

export const uploadAuthorizeRequestSchema = z
  .object({
    vulgo: vulgoInputSchema,
    pin: pinInputSchema,
    is_new_participant: z.boolean(),
    files: z.array(uploadAuthorizeFileSchema).min(1).max(4),
  })
  .superRefine((data, ctx) => {
    const images = data.files.filter((f) => f.slot === "image");
    const audios = data.files.filter((f) => f.slot === "audio");

    if (
      images.length < V4_MEDIA_LIMITS.minImages ||
      images.length > V4_MEDIA_LIMITS.maxImages
    ) {
      ctx.addIssue({
        code: z.ZodIssueCode.custom,
        path: ["files"],
        message: "A obra deve incluir entre 1 e 3 imagens.",
      });
    }

    if (audios.length > 1) {
      ctx.addIssue({
        code: z.ZodIssueCode.custom,
        path: ["files"],
        message: "A obra pode incluir no máximo 1 arquivo de áudio.",
      });
    }

    const positions = new Set(images.map((img) => img.position));
    if (positions.size !== images.length || !positions.has(0)) {
      ctx.addIssue({
        code: z.ZodIssueCode.custom,
        path: ["files"],
        message: "As posições das imagens devem ser únicas e iniciar na posição 0 (capa).",
      });
    }
  });

export const municipalityFallbackSchema = z.object({
  state_code: z
    .string()
    .trim()
    .toUpperCase()
    .regex(/^[A-Z]{2}$/, "UF inválida."),
  city_slug: z
    .string()
    .trim()
    .toLowerCase()
    .regex(/^[a-z0-9]+(?:-[a-z0-9]+)*$/, "Cidade inválida."),
  city_name: z.string().trim().min(2).max(120),
});

const optionalShortField = (maxLen: number, label: string) =>
  z
    .string()
    .trim()
    .max(maxLen, `${label} excede ${maxLen} caracteres.`)
    .optional()
    .or(z.literal(""));

export const technicalSheetInputSchema = z
  .object({
    technique: optionalShortField(120, "A técnica"),
    dimensions: optionalShortField(80, "As dimensões"),
    year: optionalShortField(16, "O ano"),
    support: optionalShortField(120, "O suporte"),
    edition: optionalShortField(120, "A edição"),
    notes: optionalShortField(500, "As observações técnicas"),
  })
  .strict()
  .transform((sheet) => {
    const cleaned: Record<string, string> = {};
    for (const [k, v] of Object.entries(sheet)) {
      if (typeof v === "string" && v.trim().length > 0) {
        cleaned[k] = v.trim();
      }
    }
    return Object.keys(cleaned).length > 0 ? cleaned : null;
  });

export const materialsInputSchema = z
  .string()
  .trim()
  .max(500, "Os materiais excedem 500 caracteres.")
  .optional()
  .or(z.literal(""))
  .transform((val) => {
    const trimmed = val?.trim() ?? "";
    return trimmed.length > 0 ? trimmed : null;
  });

export const createArtworkRequestSchema = z
  .object({
    upload_session_id: z.string().uuid("upload_session_id inválido."),
    vulgo: vulgoInputSchema,
    pin: pinInputSchema,
    is_new_participant: z.boolean(),
    accent_color: accentColorInputSchema,
    neighborhood_id: z
      .string()
      .trim()
      .min(2, "Selecione o bairro da obra.")
      .max(120)
      .optional()
      .or(z.literal("")),
    municipality_fallback: municipalityFallbackSchema.optional(),
    title: z
      .string()
      .trim()
      .min(2, "O título deve ter pelo menos 2 caracteres.")
      .max(140, "O título deve ter no máximo 140 caracteres."),
    description: z
      .string()
      .trim()
      .max(4000, "A descrição excede 4000 caracteres.")
      .default(""),
    materials: materialsInputSchema.optional(),
    technical_sheet: technicalSheetInputSchema.nullable().optional(),
    audio_title: z
      .string()
      .trim()
      .max(140, "O título do áudio excede 140 caracteres.")
      .optional()
      .or(z.literal("")),
    contact_value: z
      .string()
      .trim()
      .min(3, "Informe ao menos 3 caracteres no contato privado.")
      .max(240, "O contato privado excede 240 caracteres.")
      .optional()
      .or(z.literal("")),
  })
  .superRefine((data, ctx) => {
    const hasNeighborhood =
      typeof data.neighborhood_id === "string" &&
      data.neighborhood_id.trim().length >= 2;
    if (!hasNeighborhood && !data.municipality_fallback) {
      ctx.addIssue({
        code: z.ZodIssueCode.custom,
        path: ["neighborhood_id"],
        message: "Selecione o bairro ou a cidade de origem da obra.",
      });
    }
  });

export const listArtworksQuerySchema = z.object({
  state: z
    .string()
    .trim()
    .toUpperCase()
    .regex(/^[A-Z]{2}$/)
    .optional(),
  city: z
    .string()
    .trim()
    .regex(/^[a-z0-9]+(?:-[a-z0-9]+)*$/)
    .optional(),
  neighborhood: z
    .string()
    .trim()
    .regex(/^[a-z0-9]+(?:-[a-z0-9]+)*$/)
    .optional(),
  vulgo: z
    .string()
    .trim()
    .regex(/^[a-z0-9]+(?:-[a-z0-9]+)*$/)
    .optional(),
  limit: z.coerce.number().int().min(1).max(60).default(24),
});

export const qrFormatQuerySchema = z.object({
  format: z.enum(["png", "svg"]).default("svg"),
});

export const participantCheckQuerySchema = z.object({
  vulgo: vulgoInputSchema,
});

export const removeArtistArtworkSchema = z
  .object({
    vulgo: vulgoInputSchema,
    pin: pinInputSchema,
  })
  .strict();
