import { z } from "zod";

export const V4_MEDIA_LIMITS = {
  minImages: 1,
  maxImages: 3,
  maxImageSizeBytes: 5 * 1024 * 1024, // 5 MB (Seção 2.4)
  maxImageDimensionPx: 4096, // 4096 x 4096 px (Seção 2.4)
  allowedImageMimeTypes: ["image/jpeg", "image/png", "image/webp"] as const,
  maxAudioSizeBytes: 10 * 1024 * 1024, // 10 MB (Seção 2.5)
  allowedAudioMimeTypes: [
    "audio/mpeg",
    "audio/ogg",
    "audio/mp4",
    "audio/x-m4a",
  ] as const,
  uploadSessionTtlSeconds: 15 * 60, // 15 minutos
} as const;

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
  .regex(/^#[0-9A-Fa-f]{6}$/, "Cor de destaque deve estar em formato hexadecimal (#RRGGBB).")
  .optional()
  .or(z.literal(""));

export const uploadAuthorizeFileSchema = z.discriminatedUnion("slot", [
  z.object({
    slot: z.literal("image"),
    position: z.union([z.literal(0), z.literal(1), z.literal(2)]),
    mime_type: z.enum(V4_MEDIA_LIMITS.allowedImageMimeTypes),
    size_bytes: z
      .number()
      .int()
      .min(1)
      .max(V4_MEDIA_LIMITS.maxImageSizeBytes),
    filename: z.string().trim().min(1).max(180).optional(),
  }),
  z.object({
    slot: z.literal("audio"),
    mime_type: z.enum(V4_MEDIA_LIMITS.allowedAudioMimeTypes),
    size_bytes: z
      .number()
      .int()
      .min(1)
      .max(V4_MEDIA_LIMITS.maxAudioSizeBytes),
    filename: z.string().trim().min(1).max(180).optional(),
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
