import { z } from "zod";

export const MAX_SPARKS_PER_VISITOR = 10 as const;

const UUID_REGEX =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const SLUG_REGEX = /^[a-z0-9]+(?:-[a-z0-9]+)*$/;

export function isUuidIdentifier(value: string): boolean {
  return UUID_REGEX.test(value.trim());
}

/**
 * Payload estrito de ignição: o servidor NUNCA aceita `visitorHash`, `delta` livre
 * ou `moral` final enviados pelo cliente (`.strict()` rejeita campos extras com HTTP 400).
 */
export const ignitionSparkInputSchema = z
  .object({
    targetCount: z
      .number({ message: "Informe uma carga numérica inteira entre 1 e 10." })
      .int("A carga deve ser um número inteiro.")
      .min(1, "A carga mínima de ignição é 1.")
      .max(MAX_SPARKS_PER_VISITOR, `A carga máxima por visitante é ${MAX_SPARKS_PER_VISITOR}.`),
  })
  .strict();

export const artworkIdentifierParamSchema = z
  .string()
  .trim()
  .min(2, "Identificador de obra inválido.")
  .max(120, "Identificador de obra inválido.")
  .refine(
    (val) => UUID_REGEX.test(val) || SLUG_REGEX.test(val),
    "Identificador de obra inválido."
  );

export const artworkSlugParamSchema = z
  .string()
  .trim()
  .min(2, "Slug de obra inválido.")
  .max(120, "Slug de obra inválido.")
  .regex(/^[a-z0-9-]+$/, "Slug de obra inválido.");

export type IgnitionSparkInput = z.infer<typeof ignitionSparkInputSchema>;
