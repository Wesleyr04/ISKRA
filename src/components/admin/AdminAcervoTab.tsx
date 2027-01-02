"use client";

import * as React from "react";
import Link from "next/link";
import {
  Check,
  ExternalLink,
  FolderInput,
  FolderOpen,
  FolderPlus,
  Pencil,
  Plus,
  RefreshCw,
  Trash2,
  X,
} from "lucide-react";
import type { AdminArtworkRow } from "@/domain/types/admin-v4";
import type { AcervoItemDTO, AcervoPastaDTO } from "@/domain/types/acervo";
import { isSafeHttpsUrl } from "@/domain/schemas/acervo.schema";
import {
  buildAcervoPastasTree,
  formatAcervoPastaPath,
  wouldCreateAcervoPastaCycle,
} from "@/lib/acervo/pastas-tree";

export interface AdminAcervoTabProps {
  readonly artworks: readonly AdminArtworkRow[];
}

export function AdminAcervoTab({ artworks }: AdminAcervoTabProps) {
  const [pastas, setPastas] = React.useState<AcervoPastaDTO[]>([]);
  const [items, setItems] = React.useState<AcervoItemDTO[]>([]);
  const [loading, setLoading] = React.useState(true);
  const [feedback, setFeedback] = React.useState<{
    type: "ok" | "error";
    text: string;
  } | null>(null);

  // Estado do Gerenciador de Pastas (com suporte a subpastas e movimentação)
  const [newPastaNome, setNewPastaNome] = React.useState("");
  const [newPastaParentId, setNewPastaParentId] = React.useState("");
  const [creatingPasta, setCreatingPasta] = React.useState(false);
  const [editingPastaId, setEditingPastaId] = React.useState<string | null>(
    null
  );
  const [editingPastaNome, setEditingPastaNome] = React.useState("");
  const [movingPastaId, setMovingPastaId] = React.useState<string | null>(null);
  const [movingTargetParentId, setMovingTargetParentId] = React.useState("");
  const [savingPastaId, setSavingPastaId] = React.useState<string | null>(null);
  const [deletingPastaId, setDeletingPastaId] = React.useState<string | null>(
    null
  );

  // Estado do Formulário "Novo item no Acervo"
  const [titulo, setTitulo] = React.useState("");
  const [pastaId, setPastaId] = React.useState("");
  const [descricaoCurta, setDescricaoCurta] = React.useState("");
  const [formato, setFormato] = React.useState("");
  const [tamanho, setTamanho] = React.useState("");
  const [driveUrl, setDriveUrl] = React.useState("");
  const [obraId, setObraId] = React.useState("");
  const [submittingItem, setSubmittingItem] = React.useState(false);
  const [deletingItemId, setDeletingItemId] = React.useState<string | null>(
    null
  );

  const artworksById = React.useMemo(() => {
    const map = new Map<string, AdminArtworkRow>();
    for (const art of artworks) {
      map.set(art.id, art);
    }
    return map;
  }, [artworks]);

  const pastasById = React.useMemo(() => {
    const map = new Map<string, AcervoPastaDTO>();
    for (const pasta of pastas) {
      map.set(pasta.id, pasta);
    }
    return map;
  }, [pastas]);

  const pastasTree = React.useMemo(
    () => buildAcervoPastasTree(pastas),
    [pastas]
  );

  const itemCountByPastaId = React.useMemo(() => {
    const counts = new Map<string, number>();
    for (const item of items) {
      if (item.pasta_id) {
        counts.set(item.pasta_id, (counts.get(item.pasta_id) ?? 0) + 1);
      }
    }
    return counts;
  }, [items]);

  const selectableArtworks = React.useMemo(
    () => artworks.filter((a) => a.status !== "deleted"),
    [artworks]
  );

  const fetchAcervoData = React.useCallback(async () => {
    const res = await fetch("/api/acervo?limit=200", { cache: "no-store" });
    const data = (await res.json().catch(() => ({}))) as {
      ok?: boolean;
      items?: AcervoItemDTO[];
      pastas?: AcervoPastaDTO[];
      message?: string;
    };
    if (!res.ok) {
      throw new Error(data.message ?? "Não foi possível carregar o acervo.");
    }
    return {
      items: data.items ?? [],
      pastas: data.pastas ?? [],
    };
  }, []);

  const syncDefaultSelectedPasta = React.useCallback(
    (nextPastas: readonly AcervoPastaDTO[]) => {
      setPastaId((current) => {
        if (current && nextPastas.some((p) => p.id === current)) {
          return current;
        }
        return nextPastas[0]?.id ?? "";
      });
    },
    []
  );

  const loadData = React.useCallback(async () => {
    setLoading(true);
    setFeedback(null);
    try {
      const next = await fetchAcervoData();
      setPastas(next.pastas);
      setItems(next.items);
      syncDefaultSelectedPasta(next.pastas);
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao carregar o acervo.",
      });
    } finally {
      setLoading(false);
    }
  }, [fetchAcervoData, syncDefaultSelectedPasta]);

  React.useEffect(() => {
    let active = true;
    fetchAcervoData()
      .then((next) => {
        if (!active) return;
        setPastas(next.pastas);
        setItems(next.items);
        syncDefaultSelectedPasta(next.pastas);
      })
      .catch((err: unknown) => {
        if (!active) return;
        setFeedback({
          type: "error",
          text:
            err instanceof Error ? err.message : "Erro ao carregar o acervo.",
        });
      })
      .finally(() => {
        if (active) setLoading(false);
      });
    return () => {
      active = false;
    };
  }, [fetchAcervoData, syncDefaultSelectedPasta]);

  const handleCreatePasta = async (e: React.FormEvent) => {
    e.preventDefault();
    if (creatingPasta) return;
    setFeedback(null);

    const trimmed = newPastaNome.trim();
    if (!trimmed) {
      setFeedback({ type: "error", text: "Informe o nome da nova pasta." });
      return;
    }

    setCreatingPasta(true);
    try {
      const parentIdPayload = newPastaParentId.trim() || null;
      const res = await fetch("/api/acervo/pastas", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          nome: trimmed,
          parent_id: parentIdPayload,
          ordem: pastas.length,
        }),
      });
      const data = (await res.json().catch(() => ({}))) as {
        ok?: boolean;
        pasta?: AcervoPastaDTO;
        message?: string;
      };
      if (!res.ok || !data.ok || !data.pasta) {
        throw new Error(data.message ?? "Não foi possível criar a pasta.");
      }

      const nextPastas = [...pastas, data.pasta];
      setPastas(nextPastas);
      setNewPastaNome("");
      setNewPastaParentId("");
      setPastaId((curr) => curr || data.pasta!.id);
      const createdPath =
        formatAcervoPastaPath(data.pasta.id, nextPastas) ?? data.pasta.nome;
      setFeedback({
        type: "ok",
        text: `Pasta "${createdPath}" criada no Acervo.`,
      });
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao criar pasta.",
      });
    } finally {
      setCreatingPasta(false);
    }
  };

  const handleMovePasta = async (pasta: AcervoPastaDTO) => {
    if (savingPastaId) return;
    const nextParentId = movingTargetParentId.trim() || null;

    if (wouldCreateAcervoPastaCycle(pasta.id, nextParentId, pastas)) {
      setFeedback({
        type: "error",
        text: "Não é possível mover uma pasta para dentro de si mesma ou de uma subpasta sua.",
      });
      return;
    }

    setSavingPastaId(pasta.id);
    setFeedback(null);
    try {
      const res = await fetch(
        `/api/acervo/pastas/${encodeURIComponent(pasta.id)}`,
        {
          method: "PATCH",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({ parent_id: nextParentId }),
        }
      );
      const data = (await res.json().catch(() => ({}))) as {
        ok?: boolean;
        pasta?: AcervoPastaDTO;
        message?: string;
      };
      if (!res.ok || !data.ok || !data.pasta) {
        throw new Error(data.message ?? "Não foi possível mover a pasta.");
      }

      const updated = data.pasta;
      const nextPastas = pastas.map((p) => (p.id === updated.id ? updated : p));
      setPastas(nextPastas);
      setMovingPastaId(null);
      setMovingTargetParentId("");
      const updatedPath =
        formatAcervoPastaPath(updated.id, nextPastas) ?? updated.nome;
      setFeedback({
        type: "ok",
        text: `Pasta movida para "${updatedPath}".`,
      });
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao mover pasta.",
      });
    } finally {
      setSavingPastaId(null);
    }
  };

  const handleRenamePasta = async (pasta: AcervoPastaDTO) => {
    if (savingPastaId) return;
    const trimmed = editingPastaNome.trim();
    if (!trimmed) {
      setFeedback({ type: "error", text: "Informe o novo nome da pasta." });
      return;
    }

    setSavingPastaId(pasta.id);
    setFeedback(null);
    try {
      const res = await fetch(
        `/api/acervo/pastas/${encodeURIComponent(pasta.id)}`,
        {
          method: "PATCH",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({ nome: trimmed }),
        }
      );
      const data = (await res.json().catch(() => ({}))) as {
        ok?: boolean;
        pasta?: AcervoPastaDTO;
        message?: string;
      };
      if (!res.ok || !data.ok || !data.pasta) {
        throw new Error(data.message ?? "Não foi possível renomear a pasta.");
      }

      const updated = data.pasta;
      setPastas((prev) => prev.map((p) => (p.id === updated.id ? updated : p)));
      setItems((prev) =>
        prev.map((item) =>
          item.pasta_id === updated.id
            ? { ...item, pasta_nome: updated.nome, pasta_slug: updated.slug }
            : item
        )
      );
      setEditingPastaId(null);
      setEditingPastaNome("");
      setFeedback({
        type: "ok",
        text: `Pasta renomeada para "${updated.nome}".`,
      });
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao renomear pasta.",
      });
    } finally {
      setSavingPastaId(null);
    }
  };

  const handleDeletePasta = async (pasta: AcervoPastaDTO) => {
    if (deletingPastaId) return;
    const countInside = itemCountByPastaId.get(pasta.id) ?? 0;
    const promptText =
      countInside > 0
        ? `A pasta "${pasta.nome}" possui ${countInside} ${countInside === 1 ? "item" : "itens"}. Os arquivos continuarão no Acervo sem pasta vinculada. Deseja excluir a pasta?`
        : `Confirmar exclusão da pasta "${pasta.nome}"?`;

    if (!window.confirm(promptText)) return;

    setDeletingPastaId(pasta.id);
    setFeedback(null);
    try {
      const res = await fetch(
        `/api/acervo/pastas/${encodeURIComponent(pasta.id)}`,
        { method: "DELETE" }
      );
      const data = (await res.json().catch(() => ({}))) as {
        ok?: boolean;
        message?: string;
      };
      if (!res.ok || !data.ok) {
        throw new Error(data.message ?? "Não foi possível excluir a pasta.");
      }

      const nextPastas = pastas
        .filter((p) => p.id !== pasta.id)
        .map((p) =>
          p.parent_id === pasta.id ? { ...p, parent_id: null } : p
        );
      setPastas(nextPastas);
      setItems((prev) =>
        prev.map((item) =>
          item.pasta_id === pasta.id
            ? { ...item, pasta_id: null, pasta_nome: null, pasta_slug: null }
            : item
        )
      );
      syncDefaultSelectedPasta(nextPastas);
      if (editingPastaId === pasta.id) {
        setEditingPastaId(null);
        setEditingPastaNome("");
      }
      if (movingPastaId === pasta.id) {
        setMovingPastaId(null);
        setMovingTargetParentId("");
      }
      setFeedback({
        type: "ok",
        text: `Pasta "${pasta.nome}" excluída.`,
      });
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao excluir pasta.",
      });
    } finally {
      setDeletingPastaId(null);
    }
  };

  const handleSubmitItem = async (e: React.FormEvent) => {
    e.preventDefault();
    if (submittingItem) return;
    setFeedback(null);

    if (pastas.length === 0 || !pastaId) {
      setFeedback({
        type: "error",
        text: "Crie e selecione uma pasta antes de adicionar um item ao Acervo.",
      });
      return;
    }

    const trimmedTitle = titulo.trim();
    const trimmedUrl = driveUrl.trim();
    if (trimmedTitle.length < 2) {
      setFeedback({
        type: "error",
        text: "Informe um título com pelo menos 2 caracteres.",
      });
      return;
    }

    if (!isSafeHttpsUrl(trimmedUrl)) {
      setFeedback({
        type: "error",
        text: "Informe uma URL válida iniciada com https:// (link do Google Drive).",
      });
      return;
    }

    if (descricaoCurta.trim().length > 120) {
      setFeedback({
        type: "error",
        text: "A descrição curta deve ter no máximo 120 caracteres.",
      });
      return;
    }

    setSubmittingItem(true);
    try {
      const res = await fetch("/api/acervo", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          titulo: trimmedTitle,
          pasta_id: pastaId,
          descricao_curta: descricaoCurta.trim() || null,
          formato: formato.trim() || null,
          tamanho: tamanho.trim() || null,
          drive_url: trimmedUrl,
          obra_id: obraId || null,
        }),
      });
      const data = (await res.json().catch(() => ({}))) as {
        ok?: boolean;
        item?: AcervoItemDTO;
        message?: string;
      };
      if (!res.ok || !data.ok || !data.item) {
        throw new Error(
          data.message ?? "Não foi possível cadastrar o item no Acervo."
        );
      }

      setItems((prev) => [data.item!, ...prev]);
      setTitulo("");
      setDescricaoCurta("");
      setFormato("");
      setTamanho("");
      setDriveUrl("");
      setObraId("");
      setFeedback({
        type: "ok",
        text: `Item "${data.item.titulo}" publicado no Acervo.`,
      });
    } catch (err) {
      setFeedback({
        type: "error",
        text:
          err instanceof Error
            ? err.message
            : "Erro ao cadastrar item no Acervo.",
      });
    } finally {
      setSubmittingItem(false);
    }
  };

  const handleDeleteItem = async (item: AcervoItemDTO) => {
    const confirmed = window.confirm(
      `Confirmar exclusão de "${item.titulo}" do Acervo?`
    );
    if (!confirmed) return;

    setDeletingItemId(item.id);
    setFeedback(null);
    try {
      const res = await fetch(`/api/acervo/${encodeURIComponent(item.id)}`, {
        method: "DELETE",
      });
      const data = (await res.json().catch(() => ({}))) as {
        ok?: boolean;
        message?: string;
      };
      if (!res.ok || !data.ok) {
        throw new Error(data.message ?? "Falha ao remover item do Acervo.");
      }
      setItems((prev) => prev.filter((curr) => curr.id !== item.id));
      setFeedback({
        type: "ok",
        text: `Item "${item.titulo}" removido do Acervo.`,
      });
    } catch (err) {
      setFeedback({
        type: "error",
        text:
          err instanceof Error ? err.message : "Erro ao excluir item do Acervo.",
      });
    } finally {
      setDeletingItemId(null);
    }
  };

  return (
    <section
      aria-label="Gestão do Acervo"
      data-testid="admin-acervo-tab"
      className="space-y-6"
    >
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div>
          <p className="font-mono text-[10px] tracking-[0.18em] text-[#6FA3B8] uppercase">
            Compartilhamento Livre · Google Drive
          </p>
          <h2 className="font-serif text-2xl text-[#F5F5F7]">
            Acervo ({items.length})
          </h2>
        </div>

        <div className="flex items-center gap-2">
          <Link
            href="/acervo"
            className="inline-flex items-center gap-1.5 rounded-lg border border-white/15 bg-[#111113] px-3 py-1.5 font-mono text-xs text-[#F5F5F7] hover:border-white/40"
          >
            <span>Ver /acervo</span>
            <ExternalLink className="size-3.5" aria-hidden="true" />
          </Link>
          <button
            type="button"
            disabled={loading}
            onClick={() => void loadData()}
            className="inline-flex items-center gap-1.5 rounded-lg border border-white/15 bg-[#111113] px-3 py-1.5 font-mono text-xs text-[#F5F5F7] hover:border-white/40 disabled:opacity-50 cursor-pointer"
          >
            <RefreshCw
              className={loading ? "size-3.5 animate-spin" : "size-3.5"}
              aria-hidden="true"
            />
            <span>Atualizar</span>
          </button>
        </div>
      </div>

      {feedback ? (
        <div
          role={feedback.type === "error" ? "alert" : "status"}
          className={
            feedback.type === "error"
              ? "rounded-xl border border-red-400/35 bg-red-500/10 px-4 py-3 font-mono text-xs text-red-200"
              : "rounded-xl border border-emerald-400/35 bg-emerald-500/10 px-4 py-3 font-mono text-xs text-emerald-200"
          }
        >
          {feedback.text}
        </div>
      ) : null}

      {/* 1. Gerenciador enxuto de Pastas Dinâmicas */}
      <div
        data-testid="admin-acervo-pastas-manager"
        className="rounded-xl border border-white/[0.08] bg-[#111113] p-5 space-y-4"
      >
        <div className="flex flex-wrap items-center justify-between gap-2">
          <p className="font-mono text-[11px] tracking-[0.14em] text-[#94C5D8] uppercase">
            Pastas do Acervo ({pastas.length})
          </p>
        </div>

        <form
          onSubmit={handleCreatePasta}
          data-testid="admin-acervo-pasta-form"
          className="flex flex-col gap-2.5 sm:flex-row"
        >
          <input
            type="text"
            maxLength={60}
            value={newPastaNome}
            onChange={(e) => setNewPastaNome(e.target.value)}
            placeholder="Nome da pasta (ex.: Livros, Romance, Zines...)"
            aria-label="Nome da nova pasta"
            className="flex-1 rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
          />
          <select
            value={newPastaParentId}
            onChange={(e) => setNewPastaParentId(e.target.value)}
            aria-label="Pasta pai"
            data-testid="admin-acervo-parent-select"
            className="rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 text-xs text-[#F5F5F7] focus:border-white focus:outline-none sm:w-56"
          >
            <option value="">Raiz (nenhuma)</option>
            {pastasTree.map((node) => (
              <option key={node.pasta.id} value={node.pasta.id}>
                {node.fullPath}
              </option>
            ))}
          </select>
          <button
            type="submit"
            disabled={creatingPasta}
            className="inline-flex shrink-0 items-center justify-center gap-1.5 rounded-lg border border-[#6FA3B8]/50 bg-[#6FA3B8]/15 px-4 py-2 font-mono text-xs text-[#94C5D8] uppercase transition-colors hover:bg-[#6FA3B8] hover:text-[#0c0c0c] disabled:opacity-50 cursor-pointer"
          >
            <FolderPlus className="size-3.5" aria-hidden="true" />
            <span>{creatingPasta ? "Criando..." : "+ Criar pasta"}</span>
          </button>
        </form>

        {pastasTree.length === 0 ? (
          <p className="text-xs text-[#8E8E93]">
            Nenhuma pasta criada ainda. Crie sua primeira pasta acima para
            organizar o Acervo.
          </p>
        ) : (
          <ul className="divide-y divide-white/[0.06] rounded-lg border border-white/[0.08] bg-[#09090B]">
            {pastasTree.map((node) => {
              const { pasta, depth, fullPath } = node;
              const count = itemCountByPastaId.get(pasta.id) ?? 0;
              const isEditing = editingPastaId === pasta.id;
              const isMoving = movingPastaId === pasta.id;
              const validMoveTargets = pastasTree.filter(
                (candidate) =>
                  !wouldCreateAcervoPastaCycle(
                    pasta.id,
                    candidate.pasta.id,
                    pastas
                  )
              );

              return (
                <li
                  key={pasta.id}
                  data-testid={`admin-acervo-pasta-row-${pasta.id}`}
                  data-depth={depth}
                  className="flex flex-wrap items-center justify-between gap-2 px-3.5 py-2.5"
                >
                  {isEditing ? (
                    <div className="flex flex-1 flex-wrap items-center gap-2">
                      <input
                        type="text"
                        maxLength={60}
                        value={editingPastaNome}
                        onChange={(e) => setEditingPastaNome(e.target.value)}
                        aria-label={`Novo nome para ${pasta.nome}`}
                        className="min-w-[160px] flex-1 rounded-md border border-white/25 bg-[#111113] px-2.5 py-1.5 text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
                      />
                      <button
                        type="button"
                        disabled={savingPastaId === pasta.id}
                        onClick={() => void handleRenamePasta(pasta)}
                        className="inline-flex items-center gap-1 rounded-md bg-[#6FA3B8] px-2.5 py-1.5 font-mono text-[10px] font-medium text-[#0c0c0c] uppercase hover:bg-[#94C5D8] disabled:opacity-50 cursor-pointer"
                      >
                        <Check className="size-3" aria-hidden="true" />
                        <span>Salvar</span>
                      </button>
                      <button
                        type="button"
                        onClick={() => {
                          setEditingPastaId(null);
                          setEditingPastaNome("");
                        }}
                        className="inline-flex items-center gap-1 rounded-md border border-white/15 px-2.5 py-1.5 font-mono text-[10px] text-[#8E8E93] uppercase hover:text-[#F5F5F7] cursor-pointer"
                      >
                        <X className="size-3" aria-hidden="true" />
                        <span>Cancelar</span>
                      </button>
                    </div>
                  ) : isMoving ? (
                    <div className="flex flex-1 flex-wrap items-center gap-2">
                      <span className="font-mono text-[11px] text-[#94C5D8]">
                        Mover “{pasta.nome}” para:
                      </span>
                      <select
                        value={movingTargetParentId}
                        onChange={(e) =>
                          setMovingTargetParentId(e.target.value)
                        }
                        aria-label={`Destino para mover ${pasta.nome}`}
                        className="min-w-[180px] flex-1 rounded-md border border-white/25 bg-[#111113] px-2.5 py-1.5 text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
                      >
                        <option value="">Raiz (nenhuma)</option>
                        {validMoveTargets.map((target) => (
                          <option key={target.pasta.id} value={target.pasta.id}>
                            {target.fullPath}
                          </option>
                        ))}
                      </select>
                      <button
                        type="button"
                        disabled={savingPastaId === pasta.id}
                        onClick={() => void handleMovePasta(pasta)}
                        className="inline-flex items-center gap-1 rounded-md bg-[#6FA3B8] px-2.5 py-1.5 font-mono text-[10px] font-medium text-[#0c0c0c] uppercase hover:bg-[#94C5D8] disabled:opacity-50 cursor-pointer"
                      >
                        <Check className="size-3" aria-hidden="true" />
                        <span>Salvar</span>
                      </button>
                      <button
                        type="button"
                        onClick={() => {
                          setMovingPastaId(null);
                          setMovingTargetParentId("");
                        }}
                        className="inline-flex items-center gap-1 rounded-md border border-white/15 px-2.5 py-1.5 font-mono text-[10px] text-[#8E8E93] uppercase hover:text-[#F5F5F7] cursor-pointer"
                      >
                        <X className="size-3" aria-hidden="true" />
                        <span>Cancelar</span>
                      </button>
                    </div>
                  ) : (
                    <>
                      <div
                        className="flex min-w-0 items-center gap-2"
                        style={{ paddingLeft: `${depth * 18}px` }}
                      >
                        {depth > 0 ? (
                          <span
                            aria-hidden="true"
                            className="shrink-0 font-mono text-xs text-[#6FA3B8]/80"
                          >
                            ↳
                          </span>
                        ) : null}
                        <span
                          title={fullPath}
                          className="truncate text-xs font-medium text-[#F5F5F7]"
                        >
                          {pasta.nome}
                        </span>
                        <span className="shrink-0 font-mono text-[10px] text-[#8E8E93] tabular-nums">
                          {count} {count === 1 ? "item" : "itens"}
                        </span>
                      </div>

                      <div className="flex shrink-0 flex-wrap items-center gap-1.5">
                        <button
                          type="button"
                          onClick={() => {
                            setEditingPastaId(null);
                            setMovingPastaId(pasta.id);
                            setMovingTargetParentId(pasta.parent_id ?? "");
                          }}
                          className="inline-flex items-center gap-1 rounded-md border border-white/15 bg-[#111113] px-2.5 py-1 font-mono text-[10px] text-[#94C5D8] uppercase hover:border-[#6FA3B8]/60 cursor-pointer"
                        >
                          <FolderInput className="size-3" aria-hidden="true" />
                          <span>Mover</span>
                        </button>
                        <button
                          type="button"
                          onClick={() => {
                            setMovingPastaId(null);
                            setEditingPastaId(pasta.id);
                            setEditingPastaNome(pasta.nome);
                          }}
                          className="inline-flex items-center gap-1 rounded-md border border-white/15 bg-[#111113] px-2.5 py-1 font-mono text-[10px] text-[#F5F5F7]/85 uppercase hover:border-white/40 cursor-pointer"
                        >
                          <Pencil className="size-3" aria-hidden="true" />
                          <span>Renomear</span>
                        </button>
                        <button
                          type="button"
                          disabled={deletingPastaId === pasta.id}
                          onClick={() => void handleDeletePasta(pasta)}
                          className="inline-flex items-center gap-1 rounded-md border border-red-400/30 bg-red-500/10 px-2.5 py-1 font-mono text-[10px] text-red-200 uppercase hover:bg-red-500/20 disabled:opacity-50 cursor-pointer"
                        >
                          <Trash2 className="size-3" aria-hidden="true" />
                          <span>Excluir</span>
                        </button>
                      </div>
                    </>
                  )}
                </li>
              );
            })}
          </ul>
        )}
      </div>

      {/* 2. Formulário enxuto de cadastro de Novo Item */}
      <form
        onSubmit={handleSubmitItem}
        data-testid="admin-acervo-form"
        className="rounded-xl border border-white/[0.08] bg-[#111113] p-5 space-y-4"
      >
        <p className="font-mono text-[11px] tracking-[0.14em] text-[#94C5D8] uppercase">
          Novo item no Acervo
        </p>

        {pastas.length === 0 ? (
          <p
            role="note"
            data-testid="admin-acervo-no-pastas-notice"
            className="rounded-lg border border-amber-400/35 bg-amber-500/10 px-3.5 py-2.5 text-xs text-[#F5F5F7]"
          >
            Crie sua primeira pasta no bloco acima para poder cadastrar arquivos
            no Acervo.
          </p>
        ) : null}

        <div className="grid gap-4 sm:grid-cols-2">
          <label className="block space-y-1.5 text-xs">
            <span className="block font-mono text-[10px] text-[#8E8E93] uppercase">
              Título *
            </span>
            <input
              type="text"
              required
              minLength={2}
              maxLength={140}
              value={titulo}
              onChange={(e) => setTitulo(e.target.value)}
              placeholder="Ex.: Pack Vol. 01"
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
            />
          </label>

          <label className="block space-y-1.5 text-xs">
            <span className="block font-mono text-[10px] text-[#8E8E93] uppercase">
              Pasta *
            </span>
            <select
              required
              disabled={pastas.length === 0}
              value={pastaId}
              onChange={(e) => setPastaId(e.target.value)}
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 text-xs text-[#F5F5F7] focus:border-white focus:outline-none disabled:opacity-50"
            >
              {pastasTree.length === 0 ? (
                <option value="">Crie uma pasta acima</option>
              ) : (
                pastasTree.map((node) => (
                  <option key={node.pasta.id} value={node.pasta.id}>
                    {node.fullPath}
                  </option>
                ))
              )}
            </select>
          </label>
        </div>

        <label className="block space-y-1.5 text-xs">
          <span className="block font-mono text-[10px] text-[#8E8E93] uppercase">
            Link público do Google Drive (https://) *
          </span>
          <input
            type="url"
            required
            value={driveUrl}
            onChange={(e) => setDriveUrl(e.target.value)}
            placeholder="https://drive.google.com/drive/folders/..."
            className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 font-mono text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
          />
        </label>

        <div className="grid gap-4 sm:grid-cols-3">
          <label className="block space-y-1.5 text-xs">
            <span className="block font-mono text-[10px] text-[#8E8E93] uppercase">
              Formato (opcional)
            </span>
            <input
              type="text"
              maxLength={24}
              value={formato}
              onChange={(e) => setFormato(e.target.value)}
              placeholder="ZIP, PDF, WAV, PASTA"
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 font-mono text-xs text-[#F5F5F7] uppercase focus:border-white focus:outline-none"
            />
          </label>

          <label className="block space-y-1.5 text-xs">
            <span className="block font-mono text-[10px] text-[#8E8E93] uppercase">
              Tamanho (opcional)
            </span>
            <input
              type="text"
              maxLength={32}
              value={tamanho}
              onChange={(e) => setTamanho(e.target.value)}
              placeholder="85 MB, 32 pág."
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 font-mono text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
            />
          </label>

          <label className="block space-y-1.5 text-xs">
            <span className="block font-mono text-[10px] text-[#8E8E93] uppercase">
              Vincular a obra (opcional)
            </span>
            <select
              value={obraId}
              onChange={(e) => setObraId(e.target.value)}
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
            >
              <option value="">Sem vínculo com obra</option>
              {selectableArtworks.map((art) => (
                <option key={art.id} value={art.id}>
                  {art.title} ({art.participant.vulgo})
                </option>
              ))}
            </select>
          </label>
        </div>

        <label className="block space-y-1.5 text-xs">
          <div className="flex items-center justify-between">
            <span className="font-mono text-[10px] text-[#8E8E93] uppercase">
              Descrição curta (opcional · máx. 120 caracteres)
            </span>
            <span className="font-mono text-[10px] text-[#8E8E93] tabular-nums">
              {descricaoCurta.length}/120
            </span>
          </div>
          <input
            type="text"
            maxLength={120}
            value={descricaoCurta}
            onChange={(e) => setDescricaoCurta(e.target.value)}
            placeholder="Uma frase curta descrevendo o arquivo..."
            className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
          />
        </label>

        <button
          type="submit"
          disabled={submittingItem || pastas.length === 0}
          className="inline-flex items-center gap-2 rounded-lg bg-[#6FA3B8] px-4 py-2 font-mono text-xs font-medium text-[#0c0c0c] uppercase transition-colors hover:bg-[#94C5D8] disabled:opacity-50 cursor-pointer"
        >
          <Plus className="size-3.5" aria-hidden="true" />
          <span>
            {submittingItem ? "Publicando..." : "Adicionar ao Acervo"}
          </span>
        </button>
      </form>

      {/* 3. Lista de itens cadastrados */}
      {loading ? (
        <div className="rounded-xl border border-white/[0.08] bg-[#111113] p-6 font-mono text-xs text-[#8E8E93]">
          Carregando itens do Acervo...
        </div>
      ) : items.length === 0 ? (
        <div className="rounded-xl border border-white/[0.08] bg-[#111113] p-8 text-center space-y-2">
          <FolderOpen
            className="mx-auto size-5 text-[#8E8E93]"
            aria-hidden="true"
          />
          <p className="text-sm text-[#8E8E93]">
            Nenhum item cadastrado no Acervo ainda.
          </p>
        </div>
      ) : (
        <div className="space-y-3">
          {items.map((item) => {
            const linkedArtwork = item.obra_id
              ? artworksById.get(item.obra_id)
              : null;
            const pastaNome =
              formatAcervoPastaPath(item.pasta_id, pastas) ??
              item.pasta_nome ??
              (item.pasta_id ? pastasById.get(item.pasta_id)?.nome ?? null : null);
            const meta = [item.formato, item.tamanho]
              .filter(Boolean)
              .join(" · ");
            return (
              <article
                key={item.id}
                data-testid={`admin-acervo-row-${item.id}`}
                className="flex flex-col gap-3 rounded-xl border border-white/[0.08] bg-[#111113] p-4 sm:flex-row sm:items-center sm:justify-between"
              >
                <div className="min-w-0 space-y-1">
                  <div className="flex flex-wrap items-center gap-2 font-mono text-[10px] uppercase">
                    {pastaNome ? (
                      <span className="border border-[#6FA3B8]/35 bg-[#6FA3B8]/10 px-2 py-0.5 text-[#94C5D8]">
                        {pastaNome}
                      </span>
                    ) : (
                      <span className="border border-white/15 bg-white/5 px-2 py-0.5 text-[#8E8E93]">
                        Sem pasta
                      </span>
                    )}
                    {meta ? <span className="text-[#8E8E93]">{meta}</span> : null}
                    {linkedArtwork ? (
                      <span className="text-[#D0BD65]">
                        Obra: {linkedArtwork.title}
                      </span>
                    ) : null}
                  </div>
                  <h3 className="font-serif text-lg text-[#F5F5F7]">
                    {item.titulo}
                  </h3>
                  {item.descricao_curta ? (
                    <p className="text-xs text-[#8E8E93]">
                      {item.descricao_curta}
                    </p>
                  ) : null}
                  <p className="truncate font-mono text-[11px] text-[#8E8E93]/80">
                    {item.drive_url}
                  </p>
                </div>

                <div className="flex shrink-0 flex-wrap items-center gap-2">
                  <a
                    href={item.drive_url}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="inline-flex items-center gap-1.5 rounded-lg border border-white/15 bg-black/40 px-3 py-1.5 font-mono text-[11px] text-[#F5F5F7] uppercase hover:border-white/40"
                  >
                    <span>Abrir</span>
                    <ExternalLink className="size-3.5" aria-hidden="true" />
                  </a>
                  <button
                    type="button"
                    disabled={deletingItemId === item.id}
                    onClick={() => void handleDeleteItem(item)}
                    className="inline-flex items-center gap-1.5 rounded-lg border border-red-400/35 bg-red-500/10 px-3 py-1.5 font-mono text-[11px] text-red-200 uppercase hover:bg-red-500/20 disabled:opacity-50 cursor-pointer"
                  >
                    <Trash2 className="size-3.5" aria-hidden="true" />
                    <span>
                      {deletingItemId === item.id ? "Excluindo..." : "Excluir"}
                    </span>
                  </button>
                </div>
              </article>
            );
          })}
        </div>
      )}
    </section>
  );
}
