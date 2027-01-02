export const ACERVO_CATEGORIAS = [
  "samples",
  "hqs_zines",
  "livros",
  "outros",
] as const;

export type AcervoCategoria = (typeof ACERVO_CATEGORIAS)[number];

export type AcervoFiltroKey = "all" | AcervoCategoria;

export const ACERVO_CATEGORIA_LABELS: Record<AcervoCategoria, string> = {
  samples: "Samples",
  hqs_zines: "HQs & Zines",
  livros: "Livros",
  outros: "Outros",
};

export const ACERVO_FILTRO_LABELS: Record<AcervoFiltroKey, string> = {
  all: "Todos",
  samples: "Samples",
  hqs_zines: "HQs & Zines",
  livros: "Livros",
  outros: "Outros",
};

export interface AcervoItemDTO {
  readonly id: string;
  readonly titulo: string;
  readonly categoria: AcervoCategoria;
  readonly descricao_curta: string | null;
  readonly formato: string | null;
  readonly tamanho: string | null;
  readonly drive_url: string;
  readonly obra_id: string | null;
  readonly created_at: string;
}

export interface AcervoListResult {
  readonly items: readonly AcervoItemDTO[];
  readonly total: number;
  readonly source: "supabase" | "empty";
}
