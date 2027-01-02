"use client";

import * as React from "react";
import Link from "next/link";
import { ExternalLink, FolderOpen, Plus, RefreshCw, Trash2 } from "lucide-react";
import type { AdminArtworkRow } from "@/domain/types/admin-v4";
import {
  ACERVO_CATEGORIAS,
  ACERVO_CATEGORIA_LABELS,
  type AcervoCategoria,
  type AcervoItemDTO,
} from "@/domain/types/acervo";
import { isSafeHttpsUrl } from "@/domain/schemas/acervo.schema";

export interface AdminAcervoTabProps {
  readonly artworks: readonly AdminArtworkRow[];
}

export function AdminAcervoTab({ artworks }: AdminAcervoTabProps) {
  const [items, setItems] = React.useState<AcervoItemDTO[]>([]);
  const [loading, setLoading] = React.useState(true);
  const [submitting, setSubmitting] = React.useState(false);
  const [deletingId, setDeletingId] = React.useState<string | null>(null);
  const [feedback, setFeedback] = React.useState<{
    type: "ok" | "error";
    text: string;
  } | null>(null);

  const [titulo, setTitulo] = React.useState("");
  const [categoria, setCategoria] = React.useState<AcervoCategoria>("samples");
  const [descricaoCurta, setDescricaoCurta] = React.useState("");
  const [formato, setFormato] = React.useState("");
  const [tamanho, setTamanho] = React.useState("");
  const [driveUrl, setDriveUrl] = React.useState("");
  const [obraId, setObraId] = React.useState("");

  const artworksById = React.useMemo(() => {
    const map = new Map<string, AdminArtworkRow>();
    for (const art of artworks) {
      map.set(art.id, art);
    }
    return map;
  }, [artworks]);

  const selectableArtworks = React.useMemo(
    () => artworks.filter((a) => a.status !== "deleted"),
    [artworks]
  );

  const fetchItems = React.useCallback(async () => {
    const res = await fetch("/api/acervo?limit=200", { cache: "no-store" });
    const data = (await res.json().catch(() => ({}))) as {
      ok?: boolean;
      items?: AcervoItemDTO[];
      message?: string;
    };
    if (!res.ok) {
      throw new Error(data.message ?? "Não foi possível carregar o acervo.");
    }
    return data.items ?? [];
  }, []);

  const loadItems = React.useCallback(async () => {
    setLoading(true);
    setFeedback(null);
    try {
      const next = await fetchItems();
      setItems(next);
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao carregar o acervo.",
      });
    } finally {
      setLoading(false);
    }
  }, [fetchItems]);

  React.useEffect(() => {
    let active = true;
    fetchItems()
      .then((next) => {
        if (active) setItems(next);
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
  }, [fetchItems]);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (submitting) return;
    setFeedback(null);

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

    setSubmitting(true);
    try {
      const res = await fetch("/api/acervo", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          titulo: trimmedTitle,
          categoria,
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
      setCategoria("samples");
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
      setSubmitting(false);
    }
  };

  const handleDelete = async (item: AcervoItemDTO) => {
    const confirmed = window.confirm(
      `Confirmar exclusão de "${item.titulo}" do Acervo?`
    );
    if (!confirmed) return;

    setDeletingId(item.id);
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
      setDeletingId(null);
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
            onClick={() => void loadItems()}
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

      {/* Formulário enxuto de cadastro */}
      <form
        onSubmit={handleSubmit}
        data-testid="admin-acervo-form"
        className="rounded-xl border border-white/[0.08] bg-[#111113] p-5 space-y-4"
      >
        <p className="font-mono text-[11px] tracking-[0.14em] text-[#94C5D8] uppercase">
          Novo item no Acervo
        </p>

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
              placeholder="Ex.: Pack de Samples de Rua Vol. 01"
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
            />
          </label>

          <label className="block space-y-1.5 text-xs">
            <span className="block font-mono text-[10px] text-[#8E8E93] uppercase">
              Categoria *
            </span>
            <select
              value={categoria}
              onChange={(e) => setCategoria(e.target.value as AcervoCategoria)}
              className="w-full rounded-lg border border-white/15 bg-[#09090B] px-3 py-2 text-xs text-[#F5F5F7] focus:border-white focus:outline-none"
            >
              {ACERVO_CATEGORIAS.map((cat) => (
                <option key={cat} value={cat}>
                  {ACERVO_CATEGORIA_LABELS[cat]}
                </option>
              ))}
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
          disabled={submitting}
          className="inline-flex items-center gap-2 rounded-lg bg-[#6FA3B8] px-4 py-2 font-mono text-xs font-medium text-[#0c0c0c] uppercase transition-colors hover:bg-[#94C5D8] disabled:opacity-50 cursor-pointer"
        >
          <Plus className="size-3.5" aria-hidden="true" />
          <span>{submitting ? "Publicando..." : "Adicionar ao Acervo"}</span>
        </button>
      </form>

      {/* Lista de itens cadastrados */}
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
                    <span className="border border-[#6FA3B8]/35 bg-[#6FA3B8]/10 px-2 py-0.5 text-[#94C5D8]">
                      {ACERVO_CATEGORIA_LABELS[item.categoria]}
                    </span>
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
                    disabled={deletingId === item.id}
                    onClick={() => void handleDelete(item)}
                    className="inline-flex items-center gap-1.5 rounded-lg border border-red-400/35 bg-red-500/10 px-3 py-1.5 font-mono text-[11px] text-red-200 uppercase hover:bg-red-500/20 disabled:opacity-50 cursor-pointer"
                  >
                    <Trash2 className="size-3.5" aria-hidden="true" />
                    <span>
                      {deletingId === item.id ? "Excluindo..." : "Excluir"}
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
