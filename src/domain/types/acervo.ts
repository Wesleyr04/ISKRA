export interface AcervoPastaDTO {
  readonly id: string;
  readonly nome: string;
  readonly slug: string;
  readonly parent_id: string | null;
  readonly ordem: number;
  readonly created_at: string;
}

export interface AcervoItemDTO {
  readonly id: string;
  readonly titulo: string;
  readonly pasta_id: string | null;
  readonly pasta_nome: string | null;
  readonly pasta_slug: string | null;
  readonly descricao_curta: string | null;
  readonly formato: string | null;
  readonly tamanho: string | null;
  readonly drive_url: string;
  readonly obra_id: string | null;
  readonly created_at: string;
}

export interface AcervoListResult {
  readonly items: readonly AcervoItemDTO[];
  readonly pastas: readonly AcervoPastaDTO[];
  readonly total: number;
  readonly source: "supabase" | "empty";
}
