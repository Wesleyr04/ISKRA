import "server-only";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";

export type DiarioPostTipo = "VIDEO" | "TEXTO";

export interface DiarioPostDTO {
  readonly id: string;
  readonly tipo: DiarioPostTipo;
  readonly titulo: string;
  readonly autor: string;
  readonly resumo: string;
  readonly midia_url: string | null;
  readonly created_at: string;
}

function isMissingTableError(
  error: { code?: string; message?: string } | null
): boolean {
  if (!error) return false;
  const code = error.code ?? "";
  const msg = (error.message ?? "").toLowerCase();
  return (
    code === "42P01" ||
    code === "PGRST205" ||
    msg.includes("does not exist") ||
    msg.includes("could not find the table")
  );
}

function normalizeTipo(raw: unknown): DiarioPostTipo {
  return String(raw ?? "").toUpperCase() === "VIDEO" ? "VIDEO" : "TEXTO";
}

function mapRow(row: Record<string, unknown>): DiarioPostDTO {
  return {
    id: String(row.id ?? ""),
    tipo: normalizeTipo(row.tipo),
    titulo: String(row.titulo ?? "").trim(),
    autor: String(row.autor ?? "").trim() || "ISKRA",
    resumo: String(row.resumo ?? "").trim(),
    midia_url:
      typeof row.midia_url === "string" && row.midia_url.trim().length > 0
        ? row.midia_url.trim()
        : null,
    created_at:
      typeof row.created_at === "string"
        ? row.created_at
        : new Date().toISOString(),
  };
}

/**
 * Consulta registros reais do Diário / Feed no Supabase (`feed_posts` ou `diario`).
 * Nunca inventa dados fictícios: se a tabela ainda não existir ou estiver vazia,
 * retorna lista vazia para renderização do estado editorial limpo.
 */
export async function listDiarioPosts(limit = 2): Promise<{
  source: "supabase" | "empty";
  posts: DiarioPostDTO[];
}> {
  const adminClient = createSupabaseAdminClient();
  if (!adminClient) {
    return { source: "empty", posts: [] };
  }

  for (const table of ["feed_posts", "diario"] as const) {
    const { data, error } = await adminClient
      .from(table)
      .select("id, tipo, titulo, autor, resumo, midia_url, created_at")
      .order("created_at", { ascending: false })
      .limit(limit);

    if (error) {
      if (isMissingTableError(error)) {
        continue;
      }
      return { source: "empty", posts: [] };
    }

    const rows = (data ?? []) as Record<string, unknown>[];
    const posts = rows
      .map(mapRow)
      .filter((p) => p.id.length > 0 && p.titulo.length > 0);
    return { source: "supabase", posts };
  }

  return { source: "empty", posts: [] };
}
