"use client";

import * as React from "react";
import Link from "next/link";
import { ExternalLink, Plus, RefreshCw, Trash2 } from "lucide-react";
import {
  FEED_CATEGORY_LABELS,
  type FeedEntryDTO,
} from "@/domain/types/feed";
import {
  formatDuration,
  formatFeedDate,
  formatFileSize,
} from "@/lib/feed/format";
import { FeedEntryModal } from "@/components/feed/FeedEntryModal";

export function AdminFeedTab() {
  const [entries, setEntries] = React.useState<FeedEntryDTO[]>([]);
  const [loading, setLoading] = React.useState(true);
  const [modalOpen, setModalOpen] = React.useState(false);
  const [deletingId, setDeletingId] = React.useState<string | null>(null);
  const [feedback, setFeedback] = React.useState<{
    type: "ok" | "error";
    text: string;
  } | null>(null);

  const fetchEntries = React.useCallback(async () => {
    const res = await fetch("/api/feed?limit=200", { cache: "no-store" });
    const data = (await res.json().catch(() => ({}))) as {
      ok?: boolean;
      entries?: FeedEntryDTO[];
      message?: string;
    };
    if (!res.ok) {
      throw new Error(data.message ?? "Não foi possível carregar o feed.");
    }
    return data.entries ?? [];
  }, []);

  const loadEntries = React.useCallback(async () => {
    setLoading(true);
    setFeedback(null);
    try {
      const next = await fetchEntries();
      setEntries(next);
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao carregar feed.",
      });
    } finally {
      setLoading(false);
    }
  }, [fetchEntries]);

  React.useEffect(() => {
    let active = true;
    fetchEntries()
      .then((next) => {
        if (!active) return;
        setEntries(next);
      })
      .catch((err: unknown) => {
        if (!active) return;
        setFeedback({
          type: "error",
          text: err instanceof Error ? err.message : "Erro ao carregar feed.",
        });
      })
      .finally(() => {
        if (active) setLoading(false);
      });
    return () => {
      active = false;
    };
  }, [fetchEntries]);

  const handleDelete = async (entry: FeedEntryDTO) => {
    const confirmed = window.confirm(
      `Confirmar exclusão do registro "${entry.title}" do feed?`
    );
    if (!confirmed) return;

    setDeletingId(entry.id);
    setFeedback(null);
    try {
      const res = await fetch(`/api/feed/${encodeURIComponent(entry.id)}`, {
        method: "DELETE",
      });
      const data = (await res.json().catch(() => ({}))) as {
        message?: string;
      };
      if (!res.ok) {
        throw new Error(data.message ?? "Falha ao remover registro.");
      }
      setEntries((prev) => prev.filter((item) => item.id !== entry.id));
      setFeedback({
        type: "ok",
        text: `Registro "${entry.title}" removido do feed.`,
      });
    } catch (err) {
      setFeedback({
        type: "error",
        text: err instanceof Error ? err.message : "Erro ao remover registro.",
      });
    } finally {
      setDeletingId(null);
    }
  };

  return (
    <section aria-label="Gestão do Feed Editorial" className="space-y-5">
      <div className="flex flex-col gap-3 border border-[#222222] bg-[#111111] p-5 sm:flex-row sm:items-center sm:justify-between">
        <div>
          <p className="font-mono text-[10px] uppercase tracking-[0.2em] text-[#6FA3B8]">
            FEED · ACERVO EM FLUXO
          </p>
          <h2 className="mt-1 font-serif text-2xl font-normal text-[#f4f1ea]">
            Registros do Feed ({entries.length})
          </h2>
          <p className="mt-1 text-xs text-[#f4f1ea]/55">
            Publique vídeos locais (bucket feed-media até 50 MB), indicações,
            processos e notas editoriais.
          </p>
        </div>

        <div className="flex flex-wrap items-center gap-2">
          <Link
            href="/feed"
            className="inline-flex items-center gap-1.5 rounded-none border border-[#222222] bg-[#0b0b0b] px-3 py-2 font-mono text-[11px] uppercase tracking-[0.14em] text-[#f4f1ea]/75 transition hover:border-[#f4f1ea]/40 hover:text-white"
          >
            <span>Abrir /feed</span>
            <ExternalLink className="h-3.5 w-3.5" aria-hidden="true" />
          </Link>
          <button
            type="button"
            onClick={() => void loadEntries()}
            disabled={loading}
            className="inline-flex items-center gap-1.5 rounded-none border border-[#222222] bg-[#0b0b0b] px-3 py-2 font-mono text-[11px] uppercase tracking-[0.14em] text-[#f4f1ea]/75 transition hover:border-[#f4f1ea]/40 hover:text-white cursor-pointer"
          >
            <RefreshCw
              className={`h-3.5 w-3.5 ${loading ? "animate-spin" : ""}`}
              aria-hidden="true"
            />
            <span>Atualizar</span>
          </button>
          <button
            type="button"
            onClick={() => setModalOpen(true)}
            className="inline-flex items-center gap-1.5 rounded-none border border-[#6FA3B8] bg-[#6FA3B8] px-4 py-2 font-mono text-[11px] font-medium uppercase tracking-[0.14em] text-[#0c0c0c] transition hover:bg-[#94C5D8] hover:border-[#94C5D8] cursor-pointer"
          >
            <Plus className="h-3.5 w-3.5" aria-hidden="true" />
            <span>PUBLICAR NO FEED</span>
          </button>
        </div>
      </div>

      {feedback ? (
        <div
          role={feedback.type === "error" ? "alert" : "status"}
          className={`border px-4 py-3 font-mono text-xs ${
            feedback.type === "error"
              ? "border-red-500/60 bg-red-500/10 text-[#f4f1ea]"
              : "border-emerald-400/35 bg-emerald-500/10 text-emerald-200"
          }`}
        >
          {feedback.text}
        </div>
      ) : null}

      {loading ? (
        <div className="border border-[#222222] bg-[#111111] p-8 text-center font-mono text-xs uppercase tracking-[0.16em] text-[#f4f1ea]/45">
          Carregando registros do feed...
        </div>
      ) : entries.length === 0 ? (
        <div className="border border-[#222222] bg-[#111111] p-8 text-center space-y-2">
          <p className="font-serif text-xl text-[#f4f1ea]">
            Nenhum registro no feed ainda.
          </p>
          <p className="text-xs text-[#f4f1ea]/55">
            Clique em &ldquo;+ PUBLICAR NO FEED&rdquo; para criar o primeiro
            registro.
          </p>
        </div>
      ) : (
        <div className="divide-y divide-[#222222] border border-[#222222] bg-[#111111]">
          {entries.map((entry) => {
            const dur = formatDuration(entry.duration_seconds);
            const size = formatFileSize(entry.file_size_bytes);

            return (
              <article
                key={entry.id}
                className="flex flex-col gap-3 p-4 sm:flex-row sm:items-center sm:justify-between"
              >
                <div className="min-w-0 space-y-1">
                  <div className="flex flex-wrap items-center gap-2 font-mono text-[10px] uppercase tracking-[0.16em]">
                    <span className="text-[#6FA3B8]">
                      {FEED_CATEGORY_LABELS[entry.category]}
                    </span>
                    <span className="text-[#f4f1ea]/35">·</span>
                    <span className="tabular-nums text-[#f4f1ea]/50">
                      {formatFeedDate(entry.created_at)}
                    </span>
                    {dur ? (
                      <>
                        <span className="text-[#f4f1ea]/35">·</span>
                        <span className="tabular-nums text-[#f4f1ea]/60">
                          {dur}
                        </span>
                      </>
                    ) : null}
                    {size ? (
                      <>
                        <span className="text-[#f4f1ea]/35">·</span>
                        <span className="tabular-nums text-[#f4f1ea]/60">
                          {size}
                        </span>
                      </>
                    ) : null}
                  </div>
                  <h3 className="font-serif text-xl font-normal text-[#f4f1ea]">
                    {entry.title}
                  </h3>
                  <p className="line-clamp-2 text-xs text-[#f4f1ea]/60">
                    {entry.note}
                  </p>
                </div>

                <div className="flex shrink-0 items-center gap-2">
                  <Link
                    href={`/feed?id=${encodeURIComponent(entry.id)}`}
                    className="rounded-none border border-[#222222] bg-[#0b0b0b] px-3 py-1.5 font-mono text-[10px] uppercase tracking-[0.14em] text-[#f4f1ea]/75 transition hover:border-[#f4f1ea]/40 hover:text-white"
                  >
                    Ver no leitor
                  </Link>
                  <button
                    type="button"
                    onClick={() => void handleDelete(entry)}
                    disabled={deletingId === entry.id}
                    className="inline-flex items-center gap-1 rounded-none border border-[#222222] bg-[#0b0b0b] px-3 py-1.5 font-mono text-[10px] uppercase tracking-[0.14em] text-[#f4f1ea]/65 transition hover:border-red-500/70 hover:text-red-400 disabled:opacity-50 cursor-pointer"
                  >
                    <Trash2 className="h-3 w-3" aria-hidden="true" />
                    <span>Remover</span>
                  </button>
                </div>
              </article>
            );
          })}
        </div>
      )}

      <FeedEntryModal
        open={modalOpen}
        onClose={() => setModalOpen(false)}
        onCreated={(entry) => {
          setEntries((prev) => [entry, ...prev]);
          setFeedback({
            type: "ok",
            text: `Registro "${entry.title}" publicado no feed.`,
          });
        }}
      />
    </section>
  );
}
