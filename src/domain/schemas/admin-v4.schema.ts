import { z } from "zod";
import { BRAZILIAN_STATES } from "@/lib/circulation/brazil-states";
import { pinInputSchema } from "./circulation.schema";

const VALID_STATE_CODES = new Set<string>(BRAZILIAN_STATES.map((s) => s.code));

export const adminArtworkStatusSchema = z.object({
  status: z.enum(["published", "hidden", "deleted"]),
  reason: z.string().trim().max(400).optional(),
});

export const adminArtworkPrintSchema = z
  .object({
    print_available: z.boolean(),
    print_price_cents: z
      .number()
      .int("Informe o preço em centavos inteiros.")
      .min(0, "O preço não pode ser negativo.")
      .max(100_000_000, "Valor de print fora do intervalo permitido.")
      .nullable(),
    print_info: z.string().trim().max(2000).nullable().optional(),
    reason: z.string().trim().max(400).optional(),
  })
  .superRefine((val, ctx) => {
    if (val.print_available && val.print_price_cents === null) {
      ctx.addIssue({
        code: z.ZodIssueCode.custom,
        path: ["print_price_cents"],
        message: "Informe o preço em centavos para disponibilizar o print.",
      });
    }
  });

export const adminParticipantStatusSchema = z.object({
  status: z.enum(["active", "restricted"]),
  reason: z
    .string()
    .trim()
    .min(3, "Informe uma justificativa com pelo menos 3 caracteres.")
    .max(400),
});

export const adminResetPinSchema = z
  .object({
    new_pin: pinInputSchema.optional(),
    generate_random: z.boolean().optional().default(false),
    reason: z
      .string()
      .trim()
      .min(5, "Informe a justificativa da recuperação de PIN (mín. 5 caracteres).")
      .max(400),
  })
  .superRefine((val, ctx) => {
    if (!val.generate_random && !val.new_pin) {
      ctx.addIssue({
        code: z.ZodIssueCode.custom,
        path: ["new_pin"],
        message: "Informe o novo PIN ou habilite a geração automática.",
      });
    }
  });

export const adminCreateNeighborhoodSchema = z.object({
  state_code: z
    .string()
    .trim()
    .toUpperCase()
    .refine((v) => VALID_STATE_CODES.has(v), "UF brasileira inválida."),
  city_name: z
    .string()
    .trim()
    .min(2, "Informe o nome da cidade.")
    .max(120),
  name: z
    .string()
    .trim()
    .min(2, "Informe o nome do bairro.")
    .max(120),
  svg_region_id: z
    .string()
    .trim()
    .regex(
      /^[a-zA-Z0-9_-]{1,80}$/,
      "svg_region_id deve conter apenas letras, números, hífens ou underscores."
    )
    .nullable()
    .optional(),
  display_order: z.number().int().min(0).max(9999).optional().default(0),
  reason: z.string().trim().max(400).optional(),
});

export const adminToggleNeighborhoodSchema = z.object({
  active: z.boolean(),
  reason: z.string().trim().max(400).optional(),
});

export const adminUpsertCityMapSchema = z.object({
  state_code: z
    .string()
    .trim()
    .toUpperCase()
    .refine((v) => VALID_STATE_CODES.has(v), "UF brasileira inválida."),
  city_name: z.string().trim().min(2).max(120),
  city_slug: z
    .string()
    .trim()
    .toLowerCase()
    .regex(/^[a-z0-9]+(?:-[a-z0-9]+)*$/, "Slug de cidade inválido."),
  svg_asset_path: z
    .string()
    .trim()
    .min(4)
    .max(200)
    .refine(
      (v) =>
        /^\/(maps|svg)\/[a-zA-Z0-9/_-]+\.(json|svg)$/.test(v) &&
        !v.includes(".."),
      "O caminho do mapa deve ser um asset interno seguro em /maps/*.json ou /svg/*.svg."
    ),
  map_active: z.boolean(),
  reason: z.string().trim().max(400).optional(),
});

export type AdminArtworkStatusInput = z.infer<typeof adminArtworkStatusSchema>;
export type AdminArtworkPrintInput = z.infer<typeof adminArtworkPrintSchema>;
export type AdminParticipantStatusInput = z.infer<
  typeof adminParticipantStatusSchema
>;
export type AdminResetPinInput = z.infer<typeof adminResetPinSchema>;
export type AdminCreateNeighborhoodInput = z.infer<
  typeof adminCreateNeighborhoodSchema
>;
export type AdminToggleNeighborhoodInput = z.infer<
  typeof adminToggleNeighborhoodSchema
>;
export type AdminUpsertCityMapInput = z.infer<typeof adminUpsertCityMapSchema>;
