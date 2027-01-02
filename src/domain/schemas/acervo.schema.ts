import { z } from "zod";

const UUID_REGEX =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

/**
 * Gera slug URL-safe a partir do nome livre da pasta (sem acentos, lowercase, hífens).
 */
export function slugifyAcervoPastaNome(nome: string): string {
  return nome
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-+|-+$/g, "")
    .slice(0, 80);
}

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

const optionalParentIdSchema = z
  .union([z.string(), z.null(), z.undefined()])
  .transform((value) => {
    if (typeof value !== "string") return null;
    const trimmed = value.trim();
    return trimmed.length > 0 ? trimmed : null;
  })
  .refine((value) => value === null || UUID_REGEX.test(value), {
    message: "Pasta pai inválida.",
  });

export const createAcervoPastaSchema = z.object({
  nome: z
    .string()
    .trim()
    .min(1, "Informe o nome da pasta.")
    .max(60, "O nome da pasta deve ter no máximo 60 caracteres.")
    .refine((val) => slugifyAcervoPastaNome(val).length > 0, {
      message: "O nome da pasta deve conter ao menos uma letra ou número.",
    }),
  parent_id: optionalParentIdSchema.optional().default(null),
  ordem: z.coerce.number().int().min(0).max(9999).optional().default(0),
});

export const updateAcervoPastaSchema = z
  .object({
    nome: z
      .string()
      .trim()
      .min(1, "Informe o nome da pasta.")
      .max(60, "O nome da pasta deve ter no máximo 60 caracteres.")
      .refine((val) => slugifyAcervoPastaNome(val).length > 0, {
        message: "O nome da pasta deve conter ao menos uma letra ou número.",
      })
      .optional(),
    parent_id: z
      .union([z.string(), z.null()])
      .transform((value) => {
        if (typeof value !== "string") return null;
        const trimmed = value.trim();
        return trimmed.length > 0 ? trimmed : null;
      })
      .refine((value) => value === null || UUID_REGEX.test(value), {
        message: "Pasta pai inválida.",
      })
      .optional(),
    ordem: z.coerce.number().int().min(0).max(9999).optional(),
  })
  .refine(
    (data) =>
      data.nome !== undefined ||
      data.parent_id !== undefined ||
      data.ordem !== undefined,
    {
      message: "Informe o novo nome, a pasta pai ou a nova ordem da pasta.",
    }
  );

export const createAcervoItemSchema = z.object({
  titulo: z
    .string()
    .trim()
    .min(2, "Informe um título com pelo menos 2 caracteres.")
    .max(140, "O título deve ter no máximo 140 caracteres."),
  pasta_id: z
    .string()
    .trim()
    .refine((value) => UUID_REGEX.test(value), {
      message: "Selecione uma pasta válida para este arquivo.",
    }),
  descricao_curta: optionalTrimmedString(120, "A descrição curta"),
  formato: optionalTrimmedString(24, "O formato"),
  tamanho: optionalTrimmedString(32, "O tamanho"),
  drive_url: z
    .string()
    .trim()
    .refine(isSafeHttpsUrl, {
      message:
        "Informe uma URL válida iniciada com https:// (link do Google Drive).",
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

export const updateAcervoItemSchema = z
  .object({
    titulo: z
      .string()
      .trim()
      .min(2, "Informe um título com pelo menos 2 caracteres.")
      .max(140, "O título deve ter no máximo 140 caracteres.")
      .optional(),
    pasta_id: z
      .union([z.string(), z.null()])
      .transform((value) => {
        if (typeof value !== "string") return null;
        const trimmed = value.trim();
        return trimmed.length > 0 ? trimmed : null;
      })
      .refine((value) => value === null || UUID_REGEX.test(value), {
        message: "Pasta inválida.",
      })
      .optional(),
    descricao_curta: optionalTrimmedString(120, "A descrição curta").optional(),
    formato: optionalTrimmedString(24, "O formato").optional(),
    tamanho: optionalTrimmedString(32, "O tamanho").optional(),
    drive_url: z
      .string()
      .trim()
      .refine(isSafeHttpsUrl, {
        message:
          "Informe uma URL válida iniciada com https:// (link do Google Drive).",
      })
      .optional(),
    obra_id: z
      .union([z.string(), z.null()])
      .transform((value) => {
        if (typeof value !== "string") return null;
        const trimmed = value.trim();
        return trimmed.length > 0 ? trimmed : null;
      })
      .refine((value) => value === null || UUID_REGEX.test(value), {
        message: "ID de obra inválido.",
      })
      .optional(),
  })
  .refine((data) => Object.keys(data).length > 0, {
    message: "Informe ao menos um campo para atualizar.",
  });

export type CreateAcervoPastaInput = z.infer<typeof createAcervoPastaSchema>;
export type UpdateAcervoPastaInput = z.infer<typeof updateAcervoPastaSchema>;
export type CreateAcervoItemInput = z.infer<typeof createAcervoItemSchema>;
export type UpdateAcervoItemInput = z.infer<typeof updateAcervoItemSchema>;
