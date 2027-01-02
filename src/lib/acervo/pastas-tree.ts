import type { AcervoPastaDTO } from "@/domain/types/acervo";

export interface AcervoPastaTreeNode {
  readonly pasta: AcervoPastaDTO;
  readonly depth: number;
  readonly fullPath: string;
  readonly ancestorIds: readonly string[];
  readonly childIds: readonly string[];
  readonly descendantIds: readonly string[];
}

function comparePastas(a: AcervoPastaDTO, b: AcervoPastaDTO): number {
  if (a.ordem !== b.ordem) return a.ordem - b.ordem;
  const dateCmp = a.created_at.localeCompare(b.created_at);
  if (dateCmp !== 0) return dateCmp;
  return a.nome.localeCompare(b.nome, "pt-BR");
}

/**
 * Constrói uma visão hierárquica determinística e segura contra ciclos
 * para todas as pastas do Acervo (Raiz → Subpastas → Sub-subpastas).
 */
export function buildAcervoPastasTree(
  pastas: readonly AcervoPastaDTO[]
): AcervoPastaTreeNode[] {
  const byId = new Map<string, AcervoPastaDTO>();
  for (const p of pastas) {
    byId.set(p.id, p);
  }

  const childrenByParent = new Map<string | null, AcervoPastaDTO[]>();
  for (const p of pastas) {
    // Se o parent_id não existe mais na lista (ou aponta para si mesmo), trata como raiz
    const safeParentId =
      p.parent_id && p.parent_id !== p.id && byId.has(p.parent_id)
        ? p.parent_id
        : null;
    const list = childrenByParent.get(safeParentId);
    if (list) list.push(p);
    else childrenByParent.set(safeParentId, [p]);
  }

  for (const list of childrenByParent.values()) {
    list.sort(comparePastas);
  }

  const result: AcervoPastaTreeNode[] = [];
  const visitedGlobal = new Set<string>();

  const collectDescendants = (
    id: string,
    guard: Set<string>
  ): string[] => {
    const out: string[] = [];
    const kids = childrenByParent.get(id) ?? [];
    for (const child of kids) {
      if (guard.has(child.id)) continue;
      guard.add(child.id);
      out.push(child.id);
      out.push(...collectDescendants(child.id, guard));
    }
    return out;
  };

  const walk = (
    parentId: string | null,
    depth: number,
    ancestors: readonly AcervoPastaDTO[]
  ) => {
    const kids = childrenByParent.get(parentId) ?? [];
    for (const pasta of kids) {
      if (visitedGlobal.has(pasta.id)) continue;
      visitedGlobal.add(pasta.id);

      const nextAncestors = [...ancestors, pasta];
      const fullPath = nextAncestors.map((a) => a.nome).join(" / ");
      const directKids = (childrenByParent.get(pasta.id) ?? []).map(
        (c) => c.id
      );
      const descendantIds = collectDescendants(
        pasta.id,
        new Set<string>([pasta.id])
      );

      result.push({
        pasta,
        depth,
        fullPath,
        ancestorIds: ancestors.map((a) => a.id),
        childIds: directKids,
        descendantIds,
      });

      if (depth < 16) {
        walk(pasta.id, depth + 1, nextAncestors);
      }
    }
  };

  walk(null, 0, []);

  // Fallback para qualquer nó órfão em eventual ciclo legado
  for (const pasta of [...pastas].sort(comparePastas)) {
    if (!visitedGlobal.has(pasta.id)) {
      visitedGlobal.add(pasta.id);
      result.push({
        pasta,
        depth: 0,
        fullPath: pasta.nome,
        ancestorIds: [],
        childIds: [],
        descendantIds: [],
      });
    }
  }

  return result;
}

/**
 * Retorna a cadeia de ancestrais da raiz até a pasta informada (inclusive),
 * usada para montar breadcrumbs (`Acervo / Livros / Romance`).
 */
export function getAcervoPastaTrail(
  pastaId: string | null,
  pastas: readonly AcervoPastaDTO[]
): AcervoPastaDTO[] {
  if (!pastaId) return [];
  const byId = new Map<string, AcervoPastaDTO>(pastas.map((p) => [p.id, p]));
  const trail: AcervoPastaDTO[] = [];
  const seen = new Set<string>();

  let cursor: AcervoPastaDTO | undefined = byId.get(pastaId);
  while (cursor && !seen.has(cursor.id)) {
    seen.add(cursor.id);
    trail.unshift(cursor);
    cursor = cursor.parent_id ? byId.get(cursor.parent_id) : undefined;
  }

  return trail;
}

/**
 * Formata o caminho completo de uma pasta (`Livros / Romance`).
 */
export function formatAcervoPastaPath(
  pastaId: string | null,
  pastas: readonly AcervoPastaDTO[]
): string | null {
  const trail = getAcervoPastaTrail(pastaId, pastas);
  if (trail.length === 0) return null;
  return trail.map((p) => p.nome).join(" / ");
}

/**
 * Verifica se atribuir `candidateParentId` como pai de `pastaId` geraria ciclo
 * (auto-referência ou mover uma pasta para dentro de um descendente seu).
 */
export function wouldCreateAcervoPastaCycle(
  pastaId: string,
  candidateParentId: string | null,
  pastas: readonly Pick<AcervoPastaDTO, "id" | "parent_id">[]
): boolean {
  if (!candidateParentId) return false;
  if (candidateParentId === pastaId) return true;

  const parentById = new Map<string, string | null>(
    pastas.map((p) => [p.id, p.parent_id ?? null])
  );
  const visited = new Set<string>([pastaId]);
  let cursor: string | null = candidateParentId;

  while (cursor) {
    if (cursor === pastaId) return true;
    if (visited.has(cursor)) return true;
    visited.add(cursor);
    cursor = parentById.get(cursor) ?? null;
  }

  return false;
}

/**
 * Retorna o conjunto `{ pastaId, ...descendentes }` para filtragem hierárquica.
 */
export function getAcervoSubtreeIds(
  pastaId: string,
  pastas: readonly AcervoPastaDTO[]
): Set<string> {
  const tree = buildAcervoPastasTree(pastas);
  const node = tree.find((n) => n.pasta.id === pastaId);
  const set = new Set<string>([pastaId]);
  if (node) {
    for (const desc of node.descendantIds) {
      set.add(desc);
    }
  }
  return set;
}
