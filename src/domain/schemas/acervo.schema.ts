import { z } from "zod";
import { ACERVO_CATEGORIAS } from "@/domain/types/acervo";

const UUID_REGEX =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

/**
 * Valida se a URL é estritamente `https://` com host válido (sem credenciais embutidas,
 * sem `javascript:`, `data:` ou `http:`).
 */
export function isSafeHttpsUrl(raw: string): boolean {
  const trimmed = raw.trim();
  if (!trimmed || trimmed.length > 2048) return false;
  try {
    const parsed = new URL(trimmed);
    if (parsed.protocol !== "https:") return false;
    if (parsed.username || parsed.password) return false;
    if (!parsed.hostname || !parsed.hostname.includes(".")) return false;
    return true;
  } catch {
    return false;
  }
}

const optionalTrimmedString = (maxLen: number, label: string) =>
  z
    .union([z.string(), z.null(), z.undefined()])
    .transform((value) => {
      if (typeof value !== "string") return null;
      const trimmed = value.trim();
      return trimmed.length > 0 ? trimmed : null;
    })
    .refine((value) => value === null || value.length <= maxLen, {
      message: `${label} deve ter no máximo ${maxLen} caracteres.`,
    });

export const createAcervoItemSchema = z.object({
  titulo: z
    .string()
    .trim()
    .min(2, "Informe um título com pelo menos 2 caracteres.")
    .max(140, "O título deve ter no máximo 140 caracteres."),
  categoria: z.enum(ACERVO_CATEGORIAS, {
    message: "Categoria inválida. Escolha Samples, HQs & Zines, Livros ou Outros.",
  }),
  descricao_curta: optionalTrimmedString(120, "A descrição curta"),
  formato: optionalTrimmedString(24, "O formato"),
  tamanho: optionalTrimmedString(32, "O tamanho"),
  drive_url: z
    .string()
    .trim()
    .refine(isSafeHttpsUrl, {
      message: "Informe uma URL válida iniciada com https:// (link do Google Drive).",
    }),
  obra_id: z
    .union([z.string(), z.null(), z.undefined()])
    .transform((value) => {
      if (typeof value !== "string") return null;
      const trimmed = value.trim();
      return trimmed.length > 0 ? trimmed : null;
    })
    .refine((value) => value === null || UUID_REGEX.test(value), {
      message: "ID de obra inválido.",
    }),
});

export const updateAcervoItemSchema = createAcervoItemSchema.partial().refine(
  (data) => Object.keys(data).length > 0,
  { message: "Informe ao menos um campo para atualizar." }
);

export type CreateAcervoItemInput = z.infer<typeof createAcervoItemSchema>;
export type UpdateAcervoItemInput = z.infer<typeof updateAcervoItemSchema>;
