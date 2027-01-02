import "server-only";
import type { StaffUser } from "@/domain/types/auth";
import type {
  AcervoItemDTO,
  AcervoListResult,
  AcervoPastaDTO,
} from "@/domain/types/acervo";
import {
  createAcervoItemSchema,
  createAcervoPastaSchema,
  isSafeHttpsUrl,
  slugifyAcervoPastaNome,
  updateAcervoItemSchema,
  updateAcervoPastaSchema,
} from "@/domain/schemas/acervo.schema";
import { wouldCreateAcervoPastaCycle } from "@/lib/acervo/pastas-tree";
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

function isMissingSchemaError(
  error: { code?: string; message?: string } | null
): boolean {
  if (!error) return false;
  const code = error.code ?? "";
  const msg = (error.message ?? "").toLowerCase();
  return (
    code === "42P01" ||
    code === "42703" ||
    code === "PGRST205" ||
    code === "PGRST204" ||
    msg.includes("does not exist") ||
    msg.includes("could not find the table") ||
    msg.includes("could not find a relationship")
  );
}

function mapPastaRow(row: Record<string, unknown>): AcervoPastaDTO {
  const rawParentId =
    typeof row.parent_id === "string" && UUID_REGEX.test(row.parent_id.trim())
      ? row.parent_id.trim()
      : null;

  return {
    id: String(row.id ?? ""),
    nome: String(row.nome ?? "").trim(),
    slug: String(row.slug ?? "").trim(),
    parent_id: rawParentId,
    ordem:
      typeof row.ordem === "number" && Number.isFinite(row.ordem)
        ? Math.round(row.ordem)
        : 0,
    created_at:
      typeof row.created_at === "string"
        ? row.created_at
        : new Date().toISOString(),
  };
}

function mapAcervoItemRow(
  row: Record<string, unknown>,
  pastasById: ReadonlyMap<string, AcervoPastaDTO>
): AcervoItemDTO {
  const rawUrl = typeof row.drive_url === "string" ? row.drive_url.trim() : "";
  const pastaId =
    typeof row.pasta_id === "string" && UUID_REGEX.test(row.pasta_id.trim())
      ? row.pasta_id.trim()
      : null;

  const joined = row.acervo_pastas as
    | { nome?: unknown; slug?: unknown }
    | Array<{ nome?: unknown; slug?: unknown }>
    | null
    | undefined;
  const joinedPasta = Array.isArray(joined) ? joined[0] : joined;
  const fromMap = pastaId ? pastasById.get(pastaId) : undefined;

  const pastaNome =
    (typeof joinedPasta?.nome === "string" && joinedPasta.nome.trim()) ||
    fromMap?.nome ||
    null;
  const pastaSlug =
    (typeof joinedPasta?.slug === "string" && joinedPasta.slug.trim()) ||
    fromMap?.slug ||
    null;

  return {
    id: String(row.id ?? ""),
    titulo: String(row.titulo ?? "").trim(),
    pasta_id: pastaId,
    pasta_nome: pastaNome,
    pasta_slug: pastaSlug,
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
 * Lista todas as pastas dinâmicas do Acervo (`public.acervo_pastas`),
 * ordenadas por `ordem ASC, created_at ASC`. Zero dados mockados.
 */
export async function listAcervoPastas(): Promise<{
  readonly pastas: readonly AcervoPastaDTO[];
  readonly source: "supabase" | "empty";
}> {
  const client = createSupabaseAdminClient();
  if (!client) {
    return { pastas: [], source: "empty" };
  }

  let { data, error } = await client
    .from("acervo_pastas")
    .select("id, nome, slug, parent_id, ordem, created_at")
    .order("ordem", { ascending: true })
    .order("created_at", { ascending: true });

  // Compatibilidade caso a migration 202701020005 (parent_id) ainda não tenha sido aplicada
  if (
    error &&
    (error.code === "42703" ||
      error.code === "PGRST204" ||
      /parent_id/i.test(error.message ?? ""))
  ) {
    const fallback = await client
      .from("acervo_pastas")
      .select("id, nome, slug, ordem, created_at")
      .order("ordem", { ascending: true })
      .order("created_at", { ascending: true });
    data = fallback.data as typeof data;
    error = fallback.error;
  }

  if (error) {
    if (!isMissingSchemaError(error)) {
      console.error("[RUÍDO:listAcervoPastas]", {
        code: error.code,
        message: error.message,
      });
    }
    return { pastas: [], source: "empty" };
  }

  const pastas = Array.isArray(data)
    ? (data as Record<string, unknown>[])
        .map(mapPastaRow)
        .filter((p) => Boolean(p.id && p.nome))
    : [];

  return { pastas, source: "supabase" };
}

/**
 * Cria uma nova pasta dinâmica no Acervo (restrito a `admin`).
 */
export async function createAcervoPasta(params: {
  rawBody: unknown;
  staff: StaffUser;
}): Promise<AcervoPastaDTO> {
  if (params.staff.role !== "admin") {
    throw new AcervoServiceError(
      "FORBIDDEN",
      "Apenas administradores podem criar pastas no Acervo.",
      403
    );
  }

  const parsed = createAcervoPastaSchema.safeParse(params.rawBody);
  if (!parsed.success) {
    throw new AcervoServiceError(
      "VALIDATION_ERROR",
      parsed.error.issues[0]?.message ?? "Nome de pasta inválido.",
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

  const nome = parsed.data.nome;
  const slug = slugifyAcervoPastaNome(nome);
  const parentId = parsed.data.parent_id ?? null;
  const ordem = parsed.data.ordem ?? 0;

  if (parentId) {
    const { data: parentRow, error: parentErr } = await client
      .from("acervo_pastas")
      .select("id")
      .eq("id", parentId)
      .maybeSingle();

    if (parentErr) {
      if (isMissingSchemaError(parentErr)) {
        throw new AcervoServiceError(
          "ACERVO_SCHEMA_PENDING",
          "Execute a migration 202701020005_ruido_acervo_subpastas.sql no Supabase antes de criar subpastas.",
          503
        );
      }
      throw new AcervoServiceError(
        "ACERVO_PASTA_PARENT_LOOKUP_FAILED",
        "Não foi possível validar a pasta pai selecionada.",
        500
      );
    }
    if (!parentRow) {
      throw new AcervoServiceError(
        "INVALID_PARENT_PASTA",
        "A pasta pai selecionada não existe mais.",
        400
      );
    }
  }

  let { data, error } = await client
    .from("acervo_pastas")
    .insert({ nome, slug, parent_id: parentId, ordem })
    .select("id, nome, slug, parent_id, ordem, created_at")
    .single();

  // Fallback seguro apenas quando parent_id é null e a coluna ainda não existe no remoto
  if (
    error &&
    parentId === null &&
    (error.code === "42703" ||
      error.code === "PGRST204" ||
      /parent_id/i.test(error.message ?? ""))
  ) {
    const fallback = await client
      .from("acervo_pastas")
      .insert({ nome, slug, ordem })
      .select("id, nome, slug, ordem, created_at")
      .single();
    data = fallback.data as typeof data;
    error = fallback.error;
  }

  if (error || !data) {
    if (error?.code === "23505") {
      throw new AcervoServiceError(
        "DUPLICATE_PASTA",
        "Já existe uma pasta com este nome neste nível do Acervo.",
        409
      );
    }
    if (
      parentId !== null &&
      error &&
      (error.code === "42703" ||
        error.code === "PGRST204" ||
        /parent_id/i.test(error.message ?? ""))
    ) {
      throw new AcervoServiceError(
        "ACERVO_SUBPASTAS_SCHEMA_PENDING",
        "Execute a migration 202701020005_ruido_acervo_subpastas.sql no Supabase para habilitar subpastas.",
        503
      );
    }
    if (isMissingSchemaError(error)) {
      throw new AcervoServiceError(
        "ACERVO_SCHEMA_PENDING",
        "A tabela public.acervo_pastas ainda não foi aplicada no Supabase. Execute a migration 202701020002_ruido_acervo_pastas.sql.",
        503
      );
    }
    throw new AcervoServiceError(
      "ACERVO_PASTA_CREATE_FAILED",
      "Não foi possível criar a pasta agora.",
      500
    );
  }

  const created = mapPastaRow(data as Record<string, unknown>);

  await client
    .from("admin_audit_logs")
    .insert({
      admin_user_id: params.staff.id,
      action: "acervo_pasta.create",
      entity_type: "acervo_pasta",
      entity_id: created.id,
      reason: created.nome,
      metadata: { slug: created.slug },
    })
    .then(() => undefined, () => undefined);

  return created;
}

/**
 * Renomeia ou reordena uma pasta existente do Acervo (restrito a `admin`).
 */
export async function updateAcervoPasta(params: {
  id: string;
  rawBody: unknown;
  staff: StaffUser;
}): Promise<AcervoPastaDTO> {
  if (params.staff.role !== "admin") {
    throw new AcervoServiceError(
      "FORBIDDEN",
      "Apenas administradores podem editar pastas do Acervo.",
      403
    );
  }

  const id = params.id.trim();
  if (!UUID_REGEX.test(id)) {
    throw new AcervoServiceError("INVALID_ID", "ID da pasta inválido.", 400);
  }

  const parsed = updateAcervoPastaSchema.safeParse(params.rawBody);
  if (!parsed.success) {
    throw new AcervoServiceError(
      "VALIDATION_ERROR",
      parsed.error.issues[0]?.message ?? "Dados da pasta inválidos.",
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
  if (parsed.data.nome !== undefined) {
    patch.nome = parsed.data.nome;
    patch.slug = slugifyAcervoPastaNome(parsed.data.nome);
  }
  if (parsed.data.ordem !== undefined) {
    patch.ordem = parsed.data.ordem;
  }
  if (parsed.data.parent_id !== undefined) {
    const nextParentId = parsed.data.parent_id;
    if (nextParentId === id) {
      throw new AcervoServiceError(
        "PASTA_CYCLE_FORBIDDEN",
        "Uma pasta não pode ser movida para dentro de si mesma.",
        400
      );
    }

    const { pastas: allPastas } = await listAcervoPastas();
    if (
      nextParentId !== null &&
      !allPastas.some((p) => p.id === nextParentId)
    ) {
      throw new AcervoServiceError(
        "INVALID_PARENT_PASTA",
        "A pasta de destino selecionada não existe mais.",
        400
      );
    }

    if (wouldCreateAcervoPastaCycle(id, nextParentId, allPastas)) {
      throw new AcervoServiceError(
        "PASTA_CYCLE_FORBIDDEN",
        "Não é possível mover uma pasta para dentro de uma subpasta dela mesma.",
        400
      );
    }

    patch.parent_id = nextParentId;
  }

  let { data, error } = await client
    .from("acervo_pastas")
    .update(patch)
    .eq("id", id)
    .select("id, nome, slug, parent_id, ordem, created_at")
    .maybeSingle();

  if (
    error &&
    parsed.data.parent_id === undefined &&
    (error.code === "42703" ||
      error.code === "PGRST204" ||
      /parent_id/i.test(error.message ?? ""))
  ) {
    const fallback = await client
      .from("acervo_pastas")
      .update(patch)
      .eq("id", id)
      .select("id, nome, slug, ordem, created_at")
      .maybeSingle();
    data = fallback.data as typeof data;
    error = fallback.error;
  }

  if (error) {
    if (error.code === "23505") {
      throw new AcervoServiceError(
        "DUPLICATE_PASTA",
        "Já existe outra pasta com este nome neste nível do Acervo.",
        409
      );
    }
    if (/PASTA_CYCLE_FORBIDDEN/i.test(error.message ?? "")) {
      throw new AcervoServiceError(
        "PASTA_CYCLE_FORBIDDEN",
        "Não é possível mover uma pasta para dentro de si mesma ou de uma subpasta sua.",
        400
      );
    }
    if (
      parsed.data.parent_id !== undefined &&
      (error.code === "42703" ||
        error.code === "PGRST204" ||
        /parent_id/i.test(error.message ?? ""))
    ) {
      throw new AcervoServiceError(
        "ACERVO_SUBPASTAS_SCHEMA_PENDING",
        "Execute a migration 202701020005_ruido_acervo_subpastas.sql no Supabase para mover pastas.",
        503
      );
    }
    if (isMissingSchemaError(error)) {
      throw new AcervoServiceError(
        "ACERVO_SCHEMA_PENDING",
        "A tabela public.acervo_pastas ainda não foi aplicada no Supabase.",
        503
      );
    }
    throw new AcervoServiceError(
      "ACERVO_PASTA_UPDATE_FAILED",
      "Não foi possível atualizar a pasta agora.",
      500
    );
  }

  if (!data) {
    throw new AcervoServiceError("NOT_FOUND", "Pasta não encontrada.", 404);
  }

  const updated = mapPastaRow(data as Record<string, unknown>);

  await client
    .from("admin_audit_logs")
    .insert({
      admin_user_id: params.staff.id,
      action: "acervo_pasta.update",
      entity_type: "acervo_pasta",
      entity_id: updated.id,
      reason: updated.nome,
      metadata: { slug: updated.slug },
    })
    .then(() => undefined, () => undefined);

  return updated;
}

/**
 * Exclui uma pasta dinâmica do Acervo (`ON DELETE SET NULL` preserva os itens).
 */
export async function deleteAcervoPasta(params: {
  id: string;
  staff: StaffUser;
}): Promise<{ id: string }> {
  if (params.staff.role !== "admin") {
    throw new AcervoServiceError(
      "FORBIDDEN",
      "Apenas administradores podem excluir pastas do Acervo.",
      403
    );
  }

  const id = params.id.trim();
  if (!UUID_REGEX.test(id)) {
    throw new AcervoServiceError("INVALID_ID", "ID da pasta inválido.", 400);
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
    .from("acervo_pastas")
    .select("id, nome")
    .eq("id", id)
    .maybeSingle();

  if (fetchErr) {
    if (isMissingSchemaError(fetchErr)) {
      throw new AcervoServiceError(
        "ACERVO_SCHEMA_PENDING",
        "A tabela public.acervo_pastas ainda não foi aplicada no Supabase.",
        503
      );
    }
    throw new AcervoServiceError(
      "ACERVO_PASTA_DELETE_FAILED",
      "Não foi possível localizar a pasta para exclusão.",
      500
    );
  }

  if (!existing) {
    throw new AcervoServiceError("NOT_FOUND", "Pasta não encontrada.", 404);
  }

  const { error: delErr } = await client
    .from("acervo_pastas")
    .delete()
    .eq("id", id);

  if (delErr) {
    throw new AcervoServiceError(
      "ACERVO_PASTA_DELETE_FAILED",
      "Não foi possível excluir a pasta agora.",
      500
    );
  }

  await client
    .from("admin_audit_logs")
    .insert({
      admin_user_id: params.staff.id,
      action: "acervo_pasta.delete",
      entity_type: "acervo_pasta",
      entity_id: id,
      reason: String(existing.nome ?? "Exclusão de pasta do acervo"),
    })
    .then(() => undefined, () => undefined);

  return { id };
}

/**
 * Lista itens públicos e pastas dinâmicas do Acervo (`public.acervo_itens` + `public.acervo_pastas`).
 * Zero dados mockados: se não houver registros ou schema ainda pendente, retorna `[]`.
 */
export async function listAcervoItems(options?: {
  limit?: number;
  pastaId?: string;
}): Promise<AcervoListResult> {
  const client = createSupabaseAdminClient();
  if (!client) {
    return { items: [], pastas: [], total: 0, source: "empty" };
  }

  const safeLimit = Math.max(1, Math.min(options?.limit ?? 200, 500));
  const { pastas, source: pastasSource } = await listAcervoPastas();
  const pastasById = new Map(pastas.map((p) => [p.id, p]));

  let query = client
    .from("acervo_itens")
    .select(
      "id, titulo, pasta_id, descricao_curta, formato, tamanho, drive_url, obra_id, created_at, acervo_pastas(nome, slug)",
      { count: "exact" }
    )
    .order("created_at", { ascending: false })
    .limit(safeLimit);

  if (options?.pastaId && UUID_REGEX.test(options.pastaId)) {
    query = query.eq("pasta_id", options.pastaId);
  }

  const { data, error, count } = await query;

  if (error) {
    if (isMissingSchemaError(error)) {
      return { items: [], pastas, total: 0, source: pastasSource };
    }
    console.error("[RUÍDO:listAcervoItems]", {
      code: error.code,
      message: error.message,
    });
    return { items: [], pastas, total: 0, source: pastasSource };
  }

  const rows = Array.isArray(data)
    ? (data as Record<string, unknown>[])
        .map((row) => mapAcervoItemRow(row, pastasById))
        .filter((item) => Boolean(item.id && item.drive_url))
    : [];

  return {
    items: rows,
    pastas,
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
      "id, titulo, pasta_id, descricao_curta, formato, tamanho, drive_url, obra_id, created_at, acervo_pastas(nome, slug)"
    )
    .eq("obra_id", trimmed)
    .order("created_at", { ascending: false })
    .limit(20);

  if (error) {
    if (!isMissingSchemaError(error)) {
      console.error("[RUÍDO:listAcervoItemsByObraId]", {
        code: error.code,
        message: error.message,
      });
    }
    return [];
  }

  const emptyMap = new Map<string, AcervoPastaDTO>();
  return Array.isArray(data)
    ? (data as Record<string, unknown>[])
        .map((row) => mapAcervoItemRow(row, emptyMap))
        .filter((item) => Boolean(item.id && item.drive_url))
    : [];
}

/**
 * Cadastra um novo item no Acervo vinculado a uma pasta dinâmica (exclusivo para `admin`).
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

  // Confirma que a pasta dinâmica existe
  const { data: pastaRow, error: pastaErr } = await client
    .from("acervo_pastas")
    .select("id, nome, slug, ordem, created_at")
    .eq("id", input.pasta_id)
    .maybeSingle();

  if (pastaErr) {
    if (isMissingSchemaError(pastaErr)) {
      throw new AcervoServiceError(
        "ACERVO_SCHEMA_PENDING",
        "A tabela public.acervo_pastas ainda não foi aplicada no Supabase. Execute a migration 202701020002_ruido_acervo_pastas.sql.",
        503
      );
    }
    throw new AcervoServiceError(
      "ACERVO_PASTA_LOOKUP_FAILED",
      "Não foi possível validar a pasta selecionada.",
      500
    );
  }

  if (!pastaRow) {
    throw new AcervoServiceError(
      "INVALID_PASTA_ID",
      "A pasta selecionada não existe mais. Atualize a página e tente novamente.",
      400
    );
  }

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
      pasta_id: input.pasta_id,
      descricao_curta: input.descricao_curta,
      formato: input.formato ? input.formato.toUpperCase() : null,
      tamanho: input.tamanho,
      drive_url: input.drive_url,
      obra_id: input.obra_id,
    })
    .select(
      "id, titulo, pasta_id, descricao_curta, formato, tamanho, drive_url, obra_id, created_at"
    )
    .single();

  if (error || !data) {
    if (isMissingSchemaError(error)) {
      throw new AcervoServiceError(
        "ACERVO_SCHEMA_PENDING",
        "Execute a migration 202701020002_ruido_acervo_pastas.sql no Supabase antes de cadastrar itens.",
        503
      );
    }
    throw new AcervoServiceError(
      "ACERVO_INSERT_FAILED",
      "Não foi possível cadastrar o item no Acervo agora.",
      500
    );
  }

  const pastaDto = mapPastaRow(pastaRow as Record<string, unknown>);
  const created = mapAcervoItemRow(
    data as Record<string, unknown>,
    new Map([[pastaDto.id, pastaDto]])
  );

  await client
    .from("admin_audit_logs")
    .insert({
      admin_user_id: params.staff.id,
      action: "acervo.create",
      entity_type: "acervo_item",
      entity_id: created.id,
      reason: created.titulo,
      metadata: {
        pasta_id: created.pasta_id,
        pasta_nome: created.pasta_nome,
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
  if (d.pasta_id !== undefined) patch.pasta_id = d.pasta_id;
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
      "id, titulo, pasta_id, descricao_curta, formato, tamanho, drive_url, obra_id, created_at, acervo_pastas(nome, slug)"
    )
    .maybeSingle();

  if (error) {
    if (isMissingSchemaError(error)) {
      throw new AcervoServiceError(
        "ACERVO_SCHEMA_PENDING",
        "Execute a migration 202701020002_ruido_acervo_pastas.sql no Supabase.",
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
    throw new AcervoServiceError(
      "NOT_FOUND",
      "Item do Acervo não encontrado.",
      404
    );
  }

  const updated = mapAcervoItemRow(
    data as Record<string, unknown>,
    new Map<string, AcervoPastaDTO>()
  );

  await client
    .from("admin_audit_logs")
    .insert({
      admin_user_id: params.staff.id,
      action: "acervo.update",
      entity_type: "acervo_item",
      entity_id: updated.id,
      reason: updated.titulo,
      metadata: { pasta_id: updated.pasta_id },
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
    if (isMissingSchemaError(fetchErr)) {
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
    throw new AcervoServiceError(
      "NOT_FOUND",
      "Item do Acervo não encontrado.",
      404
    );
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
