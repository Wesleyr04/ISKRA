import { z } from "zod";
import {
  accentColorInputSchema,
  pinInputSchema,
  vulgoInputSchema,
} from "./circulation.schema";

const SAFE_PIN_NOTE_REGEX = /^[^<>]*$/;

function sanitizeSalveText(raw: string | null | undefined): string | null {
  if (!raw) return null;
  const cleaned = raw
    .replace(/[\u0000-\u001F\u007F]/g, " ")
    .replace(/\s+/g, " ")
    .trim();
  return cleaned.length > 0 ? cleaned : null;
}

export const pinSalveSchema = z
  .string()
  .trim()
  .max(140, "O salve deve ter no máximo 140 caracteres.")
  .regex(SAFE_PIN_NOTE_REGEX, "Caracteres HTML (< ou >) não são permitidos.")
  .optional()
  .nullable()
  .transform((v) => sanitizeSalveText(v));

export const artworkPinPlacementSchema = z.object({
  x: z.coerce
    .number()
    .finite()
    .min(0.02, "Coordenada X fora da obra.")
    .max(0.98, "Coordenada X fora da obra.")
    .transform((n) => Math.round(n * 10000) / 10000),
  y: z.coerce
    .number()
    .finite()
    .min(0.02, "Coordenada Y fora da obra.")
    .max(0.98, "Coordenada Y fora da obra.")
    .transform((n) => Math.round(n * 10000) / 10000),
  scale: z.coerce
    .number()
    .finite()
    .min(0.35)
    .max(3.0)
    .default(1)
    .transform((n) => Math.round(n * 100) / 100),
  rotation: z.coerce
    .number()
    .finite()
    .min(-45)
    .max(45)
    .default(0)
    .transform((n) => Math.round(n * 10) / 10),
  style: z.enum(["stamp", "tape", "tag", "cover"]).default("stamp"),
  note: pinSalveSchema,
});

export const pinLocationSchema = z.object({
  latitude: z.coerce
    .number()
    .finite("Latitude inválida.")
    .min(-90, "Latitude fora do intervalo válido.")
    .max(90, "Latitude fora do intervalo válido."),
  longitude: z.coerce
    .number()
    .finite("Longitude inválida.")
    .min(-180, "Longitude fora do intervalo válido.")
    .max(180, "Longitude fora do intervalo válido."),
  accuracy_meters: z.coerce
    .number()
    .finite("Precisão de GPS inválida.")
    .min(0)
    .max(50000)
    .optional()
    .default(50),
});

export const participantSessionLoginSchema = z.object({
  vulgo: vulgoInputSchema,
  pin: pinInputSchema,
});

/**
 * Payload de `POST /api/artworks/[id]/pins`:
 * - Exige `location` (GPS convertido em célula hexagonal ~750 m no servidor e descartado);
 * - Aceita `salve` opcional (máx. 140 chars, sanitizado contra XSS);
 * - Aceita credenciais `{ vulgo, pin, accent_color? }` com criação automática de vulgo sob demanda.
 */
export const createArtworkPinRequestSchema = z
  .object({
    placement: artworkPinPlacementSchema.default({
      x: 0.5,
      y: 0.5,
      scale: 1,
      rotation: 0,
      style: "stamp",
      note: null,
    }),
    salve: pinSalveSchema,
    location: pinLocationSchema.optional().nullable(),
    vulgo: vulgoInputSchema.optional(),
    pin: pinInputSchema.optional(),
    accent_color: accentColorInputSchema.optional(),
  })
  .superRefine((data, ctx) => {
    const hasVulgo = Boolean(data.vulgo);
    const hasPin = Boolean(data.pin);
    if (hasVulgo !== hasPin) {
      ctx.addIssue({
        code: z.ZodIssueCode.custom,
        message: "Informe tanto o vulgo quanto o PIN para autenticar.",
        path: hasVulgo ? ["pin"] : ["vulgo"],
      });
    }
  });

export const artworkIdParamSchema = z
  .string()
  .trim()
  .min(2, "Identificador de obra inválido.")
  .max(120, "Identificador de obra inválido.")
  .regex(/^[A-Za-z0-9-]+$/, "Identificador de obra inválido.");

/**
 * Payload de `POST /api/collection` e `DELETE /api/collection`
 * (totalmente independente de alfinetes e sem impacto na Moral).
 */
export const collectionMutationSchema = z
  .object({
    artwork_id: artworkIdParamSchema,
    vulgo: vulgoInputSchema.optional(),
    pin: pinInputSchema.optional(),
    accent_color: accentColorInputSchema.optional(),
  })
  .superRefine((data, ctx) => {
    const hasVulgo = Boolean(data.vulgo);
    const hasPin = Boolean(data.pin);
    if (hasVulgo !== hasPin) {
      ctx.addIssue({
        code: z.ZodIssueCode.custom,
        message: "Informe tanto o vulgo quanto o PIN para autenticar.",
        path: hasVulgo ? ["pin"] : ["vulgo"],
      });
    }
  });
