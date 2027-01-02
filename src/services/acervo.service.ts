import "server-only";
import type { StaffUser } from "@/domain/types/auth";
import {
  ACERVO_CATEGORIAS,
  type AcervoCategoria,
  type AcervoItemDTO,
  type AcervoListResult,
} from "@/domain/types/acervo";
import {
  createAcervoItemSchema,
  isSafeHttpsUrl,
  updateAcervoItemSchema,
} from "@/domain/schemas/acervo.schema";
import { createSupabaseAdminClient } from "@/lib/supabase/admin";

const UUID_REGEX =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

export class AcervoServiceError extends Error {
  readonly code: string;
  readonly status: number;

  constructor(code: string, message: string, status = 400) {
    super(message);
    this.name = "AcervoServiceError";
    this.code = code;
    this.status = status;
  }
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

function normalizeCategoria(raw: unknown): AcervoCategoria {
  const val = String(raw ?? "").trim();
  if ((ACERVO_CATEGORIAS as readonly string[]).includes(val)) {
    return val as AcervoCategoria;
  }
  return "outros";
}

function mapAcervoRow(row: Record<string, unknown>): AcervoItemDTO {
  const rawUrl = typeof row.drive_url === "string" ? row.drive_url.trim() : "";
  return {
    id: String(row.id ?? ""),
    titulo: String(row.titulo ?? "").trim(),
    categoria: normalizeCategoria(row.categoria),
    descricao_curta:
      typeof row.descricao_curta === "string" &&
      row.descricao_curta.trim().length > 0
        ? row.descricao_curta.trim()
        : null,
    formato:
      typeof row.formato === "string" && row.formato.trim().length > 0
        ? row.formato.trim().toUpperCase()
        : null,
    tamanho:
      typeof row.tamanho === "string" && row.tamanho.trim().length > 0
        ? row.tamanho.trim()
        : null,
    drive_url: isSafeHttpsUrl(rawUrl) ? rawUrl : "",
    obra_id:
      typeof row.obra_id === "string" && UUID_REGEX.test(row.obra_id.trim())
        ? row.obra_id.trim()
        : null,
    created_at:
      typeof row.created_at === "string"
        ? row.created_at
        : new Date().toISOString(),
  };
}

/**
 * Lista itens públicos do Acervo (`public.acervo_itens`), do mais recente ao mais antigo.
 * Zero dados mockados: se não houver tabela/credenciais ou registros, retorna `[]`.
 */
export async function listAcervoItems(options?: {
  limit?: number;
  categoria?: AcervoCategoria;
}): Promise<AcervoListResult> {
  const client = createSupabaseAdminClient();
  if (!client) {
    return { items: [], total: 0, source: "empty" };
  }

  const safeLimit = Math.max(1, Math.min(options?.limit ?? 200, 500));

  let query = client
    .from("acervo_itens")
    .select(
      "id, titulo, categoria, descricao_curta, formato, tamanho, drive_url, obra_id, created_at",
      { count: "exact" }
    )
    .order("created_at", { ascending: false })
    .limit(safeLimit);

  if (options?.categoria) {
    query = query.eq("categoria", options.categoria);
  }

  const { data, error, count } = await query;

  if (error) {
    if (isMissingTableError(error)) {
      return { items: [], total: 0, source: "empty" };
    }
    console.error("[RUÍDO:listAcervoItems]", {
      code: error.code,
      message: error.message,
    });
    return { items: [], total: 0, source: "empty" };
  }

  const rows = Array.isArray(data)
    ? (data as Record<string, unknown>[])
        .map(mapAcervoRow)
        .filter((item) => Boolean(item.id && item.drive_url))
    : [];

  return {
    items: rows,
    total: typeof count === "number" ? count : rows.length,
    source: "supabase",
  };
}

/**
 * Lista itens do Acervo vinculados a uma obra específica (`obra_id`),
 * para exibir o card discreto de download em `/obra/[slug]`.
 */
export async function listAcervoItemsByObraId(
  obraId: string
): Promise<AcervoItemDTO[]> {
  const trimmed = obraId.trim();
  if (!UUID_REGEX.test(trimmed)) return [];

  const client = createSupabaseAdminClient();
  if (!client) return [];

  const { data, error } = await client
    .from("acervo_itens")
    .select(
      "id, titulo, categoria, descricao_curta, formato, tamanho, drive_url, obra_id, created_at"
    )
    .eq("obra_id", trimmed)
    .order("created_at", { ascending: false })
    .limit(20);

  if (error) {
    if (!isMissingTableError(error)) {
      console.error("[RUÍDO:listAcervoItemsByObraId]", {
        code: error.code,
        message: error.message,
      });
    }
    return [];
  }

  return Array.isArray(data)
    ? (data as Record<string, unknown>[])
        .map(mapAcervoRow)
        .filter((item) => Boolean(item.id && item.drive_url))
    : [];
}

/**
 * Cadastra um novo item no Acervo (exclusivo para `admin`).
 */
export async function createAcervoItem(params: {
  rawBody: unknown;
  staff: StaffUser;
}): Promise<AcervoItemDTO> {
  if (params.staff.role !== "admin") {
    throw new AcervoServiceError(
      "FORBIDDEN",
      "Apenas administradores podem cadastrar itens no Acervo.",
      403
    );
  }

  const parsed = createAcervoItemSchema.safeParse(params.rawBody);
  if (!parsed.success) {
    throw new AcervoServiceError(
      "VALIDATION_ERROR",
      parsed.error.issues[0]?.message ?? "Dados do item do Acervo inválidos.",
      400
    );
  }

  const client = createSupabaseAdminClient();
  if (!client) {
    throw new AcervoServiceError(
      "NOT_CONFIGURED",
      "Supabase não configurado no servidor.",
      503
    );
  }

  const input = parsed.data;

  // Se `obra_id` foi informado, confirma que a obra existe antes de vincular
  if (input.obra_id) {
    const { data: obra, error: obraErr } = await client
      .from("artworks")
      .select("id")
      .eq("id", input.obra_id)
      .maybeSingle();

    if (obraErr || !obra) {
      throw new AcervoServiceError(
        "INVALID_OBRA_ID",
        "A obra selecionada para vínculo não foi encontrada.",
        400
      );
    }
  }

  const { data, error } = await client
    .from("acervo_itens")
    .insert({
      titulo: input.titulo,
      categoria: input.categoria,
      descricao_curta: input.descricao_curta,
      formato: input.formato ? input.formato.toUpperCase() : null,
      tamanho: input.tamanho,
      drive_url: input.drive_url,
      obra_id: input.obra_id,
    })
    .select(
      "id, titulo, categoria, descricao_curta, formato, tamanho, drive_url, obra_id, created_at"
    )
    .single();

  if (error || !data) {
    if (isMissingTableError(error)) {
      throw new AcervoServiceError(
        "ACERVO_SCHEMA_PENDING",
        "A tabela public.acervo_itens ainda não foi aplicada no Supabase. Execute a migration 202701020001_ruido_acervo_itens.sql.",
        503
      );
    }
    throw new AcervoServiceError(
      "ACERVO_INSERT_FAILED",
      "Não foi possível cadastrar o item no Acervo agora.",
      500
    );
  }

  const created = mapAcervoRow(data as Record<string, unknown>);

  // Trilha de auditoria administrativa (best-effort)
  await client
    .from("admin_audit_logs")
    .insert({
      admin_user_id: params.staff.id,
      action: "acervo.create",
      entity_type: "acervo_item",
      entity_id: created.id,
      reason: created.titulo,
      metadata: {
        categoria: created.categoria,
        obra_id: created.obra_id,
      },
    })
    .then(() => undefined, () => undefined);

  return created;
}

/**
 * Atualiza um item existente no Acervo (exclusivo para `admin`).
 */
export async function updateAcervoItem(params: {
  id: string;
  rawBody: unknown;
  staff: StaffUser;
}): Promise<AcervoItemDTO> {
  if (params.staff.role !== "admin") {
    throw new AcervoServiceError(
      "FORBIDDEN",
      "Apenas administradores podem editar itens do Acervo.",
      403
    );
  }

  const id = params.id.trim();
  if (!UUID_REGEX.test(id)) {
    throw new AcervoServiceError("INVALID_ID", "ID do item inválido.", 400);
  }

  const parsed = updateAcervoItemSchema.safeParse(params.rawBody);
  if (!parsed.success) {
    throw new AcervoServiceError(
      "VALIDATION_ERROR",
      parsed.error.issues[0]?.message ?? "Dados de atualização inválidos.",
      400
    );
  }

  const client = createSupabaseAdminClient();
  if (!client) {
    throw new AcervoServiceError(
      "NOT_CONFIGURED",
      "Supabase não configurado no servidor.",
      503
    );
  }

  const patch: Record<string, unknown> = {};
  const d = parsed.data;
  if (d.titulo !== undefined) patch.titulo = d.titulo;
  if (d.categoria !== undefined) patch.categoria = d.categoria;
  if (d.descricao_curta !== undefined) patch.descricao_curta = d.descricao_curta;
  if (d.formato !== undefined) {
    patch.formato = d.formato ? d.formato.toUpperCase() : null;
  }
  if (d.tamanho !== undefined) patch.tamanho = d.tamanho;
  if (d.drive_url !== undefined) patch.drive_url = d.drive_url;
  if (d.obra_id !== undefined) patch.obra_id = d.obra_id;

  const { data, error } = await client
    .from("acervo_itens")
    .update(patch)
    .eq("id", id)
    .select(
      "id, titulo, categoria, descricao_curta, formato, tamanho, drive_url, obra_id, created_at"
    )
    .maybeSingle();

  if (error) {
    if (isMissingTableError(error)) {
      throw new AcervoServiceError(
        "ACERVO_SCHEMA_PENDING",
        "A tabela public.acervo_itens ainda não foi aplicada no Supabase.",
        503
      );
    }
    throw new AcervoServiceError(
      "ACERVO_UPDATE_FAILED",
      "Não foi possível atualizar o item do Acervo.",
      500
    );
  }

  if (!data) {
    throw new AcervoServiceError("NOT_FOUND", "Item do Acervo não encontrado.", 404);
  }

  const updated = mapAcervoRow(data as Record<string, unknown>);

  await client
    .from("admin_audit_logs")
    .insert({
      admin_user_id: params.staff.id,
      action: "acervo.update",
      entity_type: "acervo_item",
      entity_id: updated.id,
      reason: updated.titulo,
      metadata: { categoria: updated.categoria },
    })
    .then(() => undefined, () => undefined);

  return updated;
}

/**
 * Remove um item do Acervo (exclusivo para `admin`).
 */
export async function deleteAcervoItem(params: {
  id: string;
  staff: StaffUser;
}): Promise<{ id: string }> {
  if (params.staff.role !== "admin") {
    throw new AcervoServiceError(
      "FORBIDDEN",
      "Apenas administradores podem excluir itens do Acervo.",
      403
    );
  }

  const id = params.id.trim();
  if (!UUID_REGEX.test(id)) {
    throw new AcervoServiceError("INVALID_ID", "ID do item inválido.", 400);
  }

  const client = createSupabaseAdminClient();
  if (!client) {
    throw new AcervoServiceError(
      "NOT_CONFIGURED",
      "Supabase não configurado no servidor.",
      503
    );
  }

  const { data: existing, error: fetchErr } = await client
    .from("acervo_itens")
    .select("id, titulo")
    .eq("id", id)
    .maybeSingle();

  if (fetchErr) {
    if (isMissingTableError(fetchErr)) {
      throw new AcervoServiceError(
        "ACERVO_SCHEMA_PENDING",
        "A tabela public.acervo_itens ainda não foi aplicada no Supabase.",
        503
      );
    }
    throw new AcervoServiceError(
      "ACERVO_DELETE_FAILED",
      "Não foi possível localizar o item para exclusão.",
      500
    );
  }

  if (!existing) {
    throw new AcervoServiceError("NOT_FOUND", "Item do Acervo não encontrado.", 404);
  }

  const { error: delErr } = await client
    .from("acervo_itens")
    .delete()
    .eq("id", id);

  if (delErr) {
    throw new AcervoServiceError(
      "ACERVO_DELETE_FAILED",
      "Não foi possível excluir o item do Acervo agora.",
      500
    );
  }

  await client
    .from("admin_audit_logs")
    .insert({
      admin_user_id: params.staff.id,
      action: "acervo.delete",
      entity_type: "acervo_item",
      entity_id: id,
      reason: String(existing.titulo ?? "Exclusão de item do acervo"),
    })
    .then(() => undefined, () => undefined);

  return { id };
}
