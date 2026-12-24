import { z } from "zod";
import { pinInputSchema, vulgoInputSchema } from "./circulation.schema";

const SAFE_PIN_NOTE_REGEX = /^[^<>]*$/;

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
  note: z
    .string()
    .trim()
    .max(40, "Texto curto no alfinete deve ter no máximo 40 caracteres.")
    .regex(SAFE_PIN_NOTE_REGEX, "Caracteres HTML não são permitidos.")
    .optional()
    .nullable()
    .transform((v) => (v && v.length > 0 ? v : null)),
});

export const participantSessionLoginSchema = z.object({
  vulgo: vulgoInputSchema,
  pin: pinInputSchema,
});

/**
 * Payload de `POST /api/artworks/[id]/pins`:
 * aceita credenciais opcionais (`vulgo` + `pin`) quando o participante ainda não
 * possui cookie `iskra_participant` ativo, ou apenas `placement` quando já autenticado.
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
    vulgo: vulgoInputSchema.optional(),
    pin: pinInputSchema.optional(),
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
