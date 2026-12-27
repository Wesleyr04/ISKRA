import { z } from "zod";
import {
  FEED_CATEGORIES,
  FEED_MEDIA_LIMITS,
  FEED_MEDIA_TYPES,
} from "@/domain/types/feed";

const SAFE_HTTP_URL_SCHEMA = z
  .string()
  .trim()
  .max(1000, "URL muito longa.")
  .refine((val) => {
    try {
      const parsed = new URL(val);
      return parsed.protocol === "https:" || parsed.protocol === "http:";
    } catch {
      return false;
    }
  }, "Informe uma URL válida iniciada por https:// ou http://.");

const SAFE_STORAGE_PATH_SCHEMA = z
  .string()
  .trim()
  .min(3)
  .max(240)
  .refine(
    (val) =>
      /^(videos|images|thumbnails)\/[a-zA-Z0-9._-]+$/.test(val) &&
      !val.includes(".."),
    "Caminho de mídia inválido no bucket feed-media."
  );

const TIMESTAMP_SCHEMA = z
  .string()
  .trim()
  .max(24)
  .refine(
    (val) => /^(\d{1,2}:)?\d{1,2}:\d{2}$/.test(val),
    "Formato de tempo inválido. Use MM:SS ou HH:MM:SS (ex.: 14:20)."
  );

const optionalTrimmedString = (maxLen: number) =>
  z
    .string()
    .trim()
    .max(maxLen)
    .optional()
    .nullable()
    .transform((v) => (v && v.length > 0 ? v : null));

export const createFeedEntrySchema = z
  .object({
    category: z.enum(FEED_CATEGORIES),
    media_type: z.enum(FEED_MEDIA_TYPES).optional().nullable(),
    title: z
      .string()
      .trim()
      .min(2, "Informe um título com pelo menos 2 caracteres.")
      .max(180, "O título deve ter no máximo 180 caracteres."),
    note: z
      .string()
      .trim()
      .min(4, "Escreva uma nota editorial (mínimo 4 caracteres).")
      .max(1600, "A nota deve ter no máximo 1600 caracteres."),
    external_url: z
      .union([SAFE_HTTP_URL_SCHEMA, z.literal(""), z.null()])
      .optional()
      .transform((v) => (typeof v === "string" && v.length > 0 ? v : null)),
    source_name: optionalTrimmedString(140),
    thumbnail_url: z
      .union([
        SAFE_HTTP_URL_SCHEMA,
        z
          .string()
          .trim()
          .refine(
            (v) => v.startsWith("/") && !v.startsWith("//"),
            "Caminho relativo inválido."
          ),
        z.literal(""),
        z.null(),
      ])
      .optional()
      .transform((v) => (typeof v === "string" && v.length > 0 ? v : null)),
    media_storage_path: z
      .union([SAFE_STORAGE_PATH_SCHEMA, z.literal(""), z.null()])
      .optional()
      .transform((v) => (typeof v === "string" && v.length > 0 ? v : null)),
    duration_seconds: z
      .union([z.number(), z.string(), z.null()])
      .optional()
      .transform((v) => {
        if (v === null || v === undefined || v === "") return null;
        const n = typeof v === "number" ? v : Number(v);
        return Number.isFinite(n) ? Math.round(n) : Number.NaN;
      })
      .refine(
        (v) => v === null || (Number.isInteger(v) && v >= 0 && v <= 86400),
        "Duração inválida (0 a 86400 segundos)."
      ),
    file_size_bytes: z
      .union([z.number(), z.string(), z.null()])
      .optional()
      .transform((v) => {
        if (v === null || v === undefined || v === "") return null;
        const n = typeof v === "number" ? v : Number(v);
        return Number.isFinite(n) ? Math.round(n) : Number.NaN;
      })
      .refine(
        (v) =>
          v === null ||
          (Number.isInteger(v) &&
            v >= 0 &&
            v <= FEED_MEDIA_LIMITS.maxVideoBytes),
        "Tamanho do arquivo excede o limite de 50 MB."
      ),
    highlight_timestamp: z
      .union([TIMESTAMP_SCHEMA, z.literal(""), z.null()])
      .optional()
      .transform((v) => (typeof v === "string" && v.length > 0 ? v : null)),
  })
  .superRefine((data, ctx) => {
    if (data.category === "video_local" && !data.media_storage_path) {
      ctx.addIssue({
        code: z.ZodIssueCode.custom,
        path: ["media_storage_path"],
        message: "Envie um vídeo local para registros da categoria Vídeo.",
      });
    }
    if (data.category === "indicacao" && !data.external_url) {
      ctx.addIssue({
        code: z.ZodIssueCode.custom,
        path: ["external_url"],
        message: "Informe o link externo para registros de Indicação.",
      });
    }
  });

export type CreateFeedEntryInput = z.infer<typeof createFeedEntrySchema>;

export const feedUploadUrlSchema = z
  .object({
    slot: z.enum(["video", "image", "thumbnail"]),
    filename: z.string().trim().min(1).max(180),
    mime_type: z.string().trim().toLowerCase().min(3).max(80),
    size_bytes: z.number().int().positive(),
  })
  .superRefine((data, ctx) => {
    if (data.slot === "video") {
      if (
        !(FEED_MEDIA_LIMITS.allowedVideoMimes as readonly string[]).includes(
          data.mime_type
        )
      ) {
        ctx.addIssue({
          code: z.ZodIssueCode.custom,
          path: ["mime_type"],
          message: "Formato de vídeo não suportado. Use MP4, WebM ou MOV.",
        });
      }
      if (data.size_bytes > FEED_MEDIA_LIMITS.maxVideoBytes) {
        ctx.addIssue({
          code: z.ZodIssueCode.custom,
          path: ["size_bytes"],
          message: "O vídeo ultrapassa o limite máximo de 50 MB.",
        });
      }
    } else {
      const normalizedMime =
        data.mime_type === "image/jpg" ? "image/jpeg" : data.mime_type;
      if (
        !(FEED_MEDIA_LIMITS.allowedImageMimes as readonly string[]).includes(
          normalizedMime
        )
      ) {
        ctx.addIssue({
          code: z.ZodIssueCode.custom,
          path: ["mime_type"],
          message: "Formato de imagem não suportado. Use JPG, PNG ou WebP.",
        });
      }
      if (data.size_bytes > FEED_MEDIA_LIMITS.maxImageBytes) {
        ctx.addIssue({
          code: z.ZodIssueCode.custom,
          path: ["size_bytes"],
          message: "A imagem ultrapassa o limite máximo de 10 MB.",
        });
      }
    }
  });

export type FeedUploadUrlInput = z.infer<typeof feedUploadUrlSchema>;
