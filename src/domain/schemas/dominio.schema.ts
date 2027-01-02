import { z } from "zod";

export const seasonMonthSchema = z
  .string()
  .trim()
  .regex(/^\d{4}-(0[1-9]|1[0-2])$/, "Temporada deve estar no formato YYYY-MM.");

export const qrCodeParamSchema = z
  .string()
  .trim()
  .regex(/^[A-Za-z0-9]{12}$/, "Código QR inválido.");

/**
 * Payload aceito em `POST /api/qr/[code]/interaction`.
 * Estritamente rejeita/ignora qualquer campo de autoridade (participant_id, neighborhood_id,
 * season_month, limites ou flags) — o servidor calcula e valida tudo.
 */
export const qrInteractionRequestSchema = z.discriminatedUnion("mode", [
  z.object({
    mode: z.literal("with_location"),
    latitude: z.number().finite().min(-90).max(90),
    longitude: z.number().finite().min(-180).max(180),
    accuracy_meters: z.number().finite().positive().max(100000),
  }),
  z.object({
    mode: z.literal("without_location"),
    reason: z
      .enum([
        "denied",
        "unavailable",
        "timeout",
        "unsupported",
        "not_requested",
      ])
      .default("not_requested"),
  }),
]);

export const dominioQuerySchema = z.object({
  month: seasonMonthSchema.optional(),
  scope: z.enum(["br", "state", "city"]).default("br"),
  state: z
    .string()
    .trim()
    .toUpperCase()
    .regex(/^[A-Z]{2}$/)
    .optional(),
  city: z
    .string()
    .trim()
    .toLowerCase()
    .regex(/^[a-z0-9]+(?:-[a-z0-9]+)*$/)
    .optional(),
});

export const dominioMeQuerySchema = z.object({
  month: seasonMonthSchema.optional(),
});
