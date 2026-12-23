import { z } from "zod";
import { MAX_VULGO_SEARCH_LIMIT } from "@/domain/types/vulgo";

export const vulgoSearchQuerySchema = z.object({
  q: z
    .string({ message: "Informe um termo de pesquisa." })
    .trim()
    .min(1, "Digite ao menos 1 caractere para pesquisar.")
    .max(60, "Termo de pesquisa muito longo."),
  limit: z.coerce
    .number()
    .int()
    .min(1)
    .max(MAX_VULGO_SEARCH_LIMIT)
    .default(MAX_VULGO_SEARCH_LIMIT),
});

export const vulgoSlugParamSchema = z
  .string()
  .trim()
  .min(2, "Slug de vulgo inválido.")
  .max(100, "Slug de vulgo inválido.");

/**
 * Remove caracteres de controle/curinga do PostgREST/ILIKE (`%`, `_`, `,`, `(`, `)`)
 * para impedir injeção de filtro na cláusula `.or(...)`.
 */
export function sanitizeVulgoSearchTerm(raw: string): string {
  return raw
    .trim()
    .replace(/[%_,()\\*]/g, " ")
    .replace(/\s+/g, " ")
    .trim();
}
