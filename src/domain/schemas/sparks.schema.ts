import { z } from "zod";

export const sparkLevelInputSchema = z.object({
  level: z.union([z.literal(0), z.literal(1), z.literal(2), z.literal(3)]),
});

export const artworkSlugParamSchema = z
  .string()
  .trim()
  .min(2, "Slug de obra inválido.")
  .max(120, "Slug de obra inválido.")
  .regex(/^[a-z0-9-]+$/, "Slug de obra inválido.");

export type SparkLevelInput = z.infer<typeof sparkLevelInputSchema>;
