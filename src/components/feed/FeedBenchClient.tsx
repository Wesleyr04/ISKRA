"use client";

import * as React from "react";
import {
  ArrowUpRight,
  Clock,
  ExternalLink,
  FileText,
  Film,
  Grid3X3,
  HardDrive,
  Image as ImageIcon,
  LayoutPanelLeft,
  Plus,
  Search,
  Trash2,
} from "lucide-react";
import {
  FEED_CATEGORY_LABELS,
  FEED_FILTER_LABELS,
  FEED_MEDIA_TYPE_LABELS,
  type FeedCategory,
  type FeedEntryDTO,
  type FeedFilterKey,
} from "@/domain/types/feed";
import {
  formatDuration,
  formatFeedDate,
  formatFeedShortDate,
  formatFileSize,
  getExternalHostLabel,
  isSafeExternalHttpUrl,
} from "@/lib/feed/format";
import { cn } from "@/lib/utils";
import { FeedEntryModal } from "./FeedEntryModal";

export type FeedViewMode = "split" | "board";

export interface FeedBenchClientProps {
  readonly initialEntries: readonly FeedEntryDTO[];
  readonly initialSelectedId?: string | null;
  readonly initialOpenNewModal?: boolean;
  readonly isStaff?: boolean;
}

const FILTER_ORDER: readonly FeedFilterKey[] = [
  "all",
  "video_local",
  "indicacao",
  "processo",
  "nota",
];

function normalizeSearch(value: string): string {
  return value
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .trim();
}

function CategoryIcon({
  category,
  className = "h-3.5 w-3.5",
}: {
  category: FeedCategory;
  className?: string;
}) {
  switch (category) {
    case "video_local":
      return <Film className={className} aria-hidden="true" />;
    case "indicacao":
      return <ArrowUpRight className={className} aria-hidden="true" />;
    case "processo":
      return <ImageIcon className={className} aria-hidden="true" />;
    case "nota":
      return <FileText className={className} aria-hidden="true" />;
  }
}

export function FeedBenchClient({
  initialEntries,
  initialSelectedId = null,
  initialOpenNewModal = false,
  isStaff = false,
}: FeedBenchClientProps) {
  const [entries, setEntries] = React.useState<FeedEntryDTO[]>(() => [
    ...initialEntries,
  ]);
  const [query, setQuery] = React.useState("");
  const [activeFilter, setActiveFilter] = React.useState<FeedFilterKey>("all");
  const [viewMode, setViewMode] = React.useState<FeedViewMode>("split");
  const [selectedId, setSelectedId] = React.useState<string | null>(() => {
    if (
      initialSelectedId &&
      initialEntries.some((item) => item.id === initialSelectedId)
    ) {
      return initialSelectedId;
    }
    return initialEntries[0]?.id ?? null;
  });
  const [modalOpen, setModalOpen] = React.useState(
    Boolean(isStaff && initialOpenNewModal)
  );
  const [deletingId, setDeletingId] = React.useState<string | null>(null);
  const [actionError, setActionError] = React.useState<string | null>(null);

  const itemRefs = React.useRef<Map<string, HTMLButtonElement>>(new Map());
  const readerRef = React.useRef<HTMLDivElement | null>(null);

  // Busca instantânea (título, fonte e nota do autor)
  const searchMatched = React.useMemo(() => {
    const needle = normalizeSearch(query);
    if (!needle) return entries;
    return entries.filter((entry) => {
      const haystack = normalizeSearch(
        `${entry.title} ${entry.source_name ?? ""} ${entry.note}`
      );
      return haystack.includes(needle);
    });
  }, [entries, query]);

  // Contadores dinâmicos por filtro refletindo a busca atual
  const filterCounts = React.useMemo<Record<FeedFilterKey, number>>(() => {
    const counts: Record<FeedFilterKey, number> = {
      all: searchMatched.length,
      video_local: 0,
      indicacao: 0,
      processo: 0,
      nota: 0,
    };
    for (const item of searchMatched) {
      counts[item.category] += 1;
    }
    return counts;
  }, [searchMatched]);

  // Lista final filtrada
  const filteredEntries = React.useMemo(() => {
    if (activeFilter === "all") return searchMatched;
    return searchMatched.filter((entry) => entry.category === activeFilter);
  }, [activeFilter, searchMatched]);

  // Mantém seleção válida sempre sincronizada com o filtro atual (derivada sem setState em effect)
  const selectedEntry = React.useMemo(() => {
    if (filteredEntries.length === 0) return null;
    return (
      filteredEntries.find((entry) => entry.id === selectedId) ??
      filteredEntries[0]
    );
  }, [filteredEntries, selectedId]);

  // Sincroniza query param `?id=` sem recarregar nem empilhar histórico
  const syncUrlWithId = React.useCallback((id: string | null) => {
    if (typeof window === "undefined") return;
    try {
      const url = new URL(window.location.href);
      if (id) {
        url.searchParams.set("id", id);
      } else {
        url.searchParams.delete("id");
      }
      url.searchParams.delete("novo");
      window.history.replaceState(null, "", `${url.pathname}${url.search}`);
    } catch {
      // Ignora em ambientes de teste sem history completa
    }
  }, []);

  const selectEntry = React.useCallback(
    (id: string, switchToSplit = false) => {
      setSelectedId(id);
      syncUrlWithId(id);
      if (switchToSplit) {
        setViewMode("split");
      }
      if (readerRef.current && typeof readerRef.current.scrollTo === "function") {
        readerRef.current.scrollTo({ top: 0, behavior: "smooth" });
      }
    },
    [syncUrlWithId]
  );

  // Navegação por teclado ↑ / ↓ no modo ÍNDICE + LEITOR
  React.useEffect(() => {
    if (viewMode !== "split" || modalOpen) return;

    const handleKeyDown = (e: KeyboardEvent) => {
      if (e.key !== "ArrowDown" && e.key !== "ArrowUp") return;
      const target = e.target as HTMLElement | null;
      const tag = target?.tagName?.toLowerCase();
      if (
        tag === "input" ||
        tag === "textarea" ||
        tag === "select" ||
        target?.isContentEditable
      ) {
        return;
      }
      if (filteredEntries.length === 0) return;

      e.preventDefault();
      const currentIdx = filteredEntries.findIndex(
        (item) => item.id === selectedEntry?.id
      );
      const nextIdx =
        e.key === "ArrowDown"
          ? Math.min(filteredEntries.length - 1, Math.max(0, currentIdx) + 1)
          : Math.max(0, (currentIdx < 0 ? 0 : currentIdx) - 1);

      const nextEntry = filteredEntries[nextIdx];
      if (!nextEntry) return;
      selectEntry(nextEntry.id);
      const btn = itemRefs.current.get(nextEntry.id);
      if (btn && typeof btn.scrollIntoView === "function") {
        btn.scrollIntoView({ block: "nearest" });
      }
    };

    window.addEventListener("keydown", handleKeyDown);
    return () => window.removeEventListener("keydown", handleKeyDown);
  }, [filteredEntries, modalOpen, selectEntry, selectedEntry, viewMode]);

  const handleCreated = React.useCallback(
    (entry: FeedEntryDTO) => {
      setEntries((prev) => [entry, ...prev]);
      setActiveFilter("all");
      setQuery("");
      setViewMode("split");
      setSelectedId(entry.id);
      syncUrlWithId(entry.id);
    },
    [syncUrlWithId]
  );

  const handleDelete = async (entry: FeedEntryDTO) => {
    const confirmed = window.confirm(
      `Remover o registro "${entry.title}" do feed?`
    );
    if (!confirmed) return;

    setDeletingId(entry.id);
    setActionError(null);
    try {
      const res = await fetch(`/api/feed/${encodeURIComponent(entry.id)}`, {
        method: "DELETE",
      });
      const data = (await res.json().catch(() => ({}))) as {
        ok?: boolean;
        message?: string;
      };
      if (!res.ok) {
        throw new Error(data.message ?? "Não foi possível remover o registro.");
      }
      setEntries((prev) => prev.filter((item) => item.id !== entry.id));
    } catch (err) {
      setActionError(
        err instanceof Error ? err.message : "Erro ao remover registro."
      );
    } finally {
      setDeletingId(null);
    }
  };

  const selectedIndexPosition = selectedEntry
    ? filteredEntries.findIndex((item) => item.id === selectedEntry.id)
    : -1;

  return (
    <div className="flex h-full min-h-[calc(100vh-3.5rem)] flex-col bg-[#0b0b0b] text-[#f4f1ea] md:h-[calc(100vh-4rem)] md:min-h-0 md:overflow-hidden">
      {/* ================================================================= */}
      {/* BARRA SUPERIOR DE CONTROLE (Fixa no topo da bancada)              */}
      {/* ================================================================= */}
      <div className="shrink-0 border-b border-[#222222] bg-[#111111]">
        <div className="mx-auto flex max-w-[1440px] flex-col gap-3 px-4 py-3.5 md:px-6">
          {/* Linha 1: Título editorial + Busca instantânea + Alternador + Ação Staff */}
          <div className="flex flex-col gap-3 lg:flex-row lg:items-center lg:justify-between">
            <div className="flex flex-col gap-0.5">
              <div className="flex items-baseline justify-between gap-4 lg:justify-start">
                <div className="flex items-baseline gap-3">
                  <span className="font-mono text-[10px] uppercase tracking-[0.22em] text-[#6FA3B8]">
                    REGISTROS
                  </span>
                  <h1 className="font-serif text-xl font-normal tracking-tight text-[#f4f1ea] sm:text-2xl">
                    Acervo em fluxo
                  </h1>
                </div>
                <span className="font-mono text-[11px] tabular-nums text-[#f4f1ea]/45">
                  {entries.length}{" "}
                  {entries.length === 1 ? "registro" : "registros"}
                </span>
              </div>
              <p className="text-xs text-[#f4f1ea]/60">
                Obras que você encontrou e interagiu.
              </p>
            </div>

            <div className="flex flex-col gap-2 sm:flex-row sm:items-center">
              {/* Campo de busca instantânea */}
              <div className="relative flex-1 sm:w-72 lg:w-80">
                <Search
                  className="pointer-events-none absolute top-1/2 left-3 h-3.5 w-3.5 -translate-y-1/2 text-[#f4f1ea]/40"
                  aria-hidden="true"
                />
                <input
                  type="search"
                  value={query}
                  onChange={(e) => setQuery(e.target.value)}
                  placeholder="Buscar título, fonte ou nota..."
                  aria-label="Buscar registros no feed"
                  className="h-9 w-full rounded-none border border-[#222222] bg-[#0b0b0b] pr-3 pl-9 text-xs text-[#f4f1ea] placeholder:text-[#f4f1ea]/35 focus:border-[#f4f1ea]/50 focus:outline-none"
                />
              </div>

              {/* Alternador de visualização: ÍNDICE + LEITOR | PRANCHA */}
              <div
                role="group"
                aria-label="Modo de visualização do feed"
                className="inline-flex shrink-0 border border-[#222222] bg-[#0b0b0b]"
              >
                <button
                  type="button"
                  onClick={() => setViewMode("split")}
                  aria-pressed={viewMode === "split"}
                  className={cn(
                    "inline-flex h-9 items-center gap-1.5 rounded-none px-3 font-mono text-[10px] uppercase tracking-[0.14em] transition cursor-pointer",
                    viewMode === "split"
                      ? "bg-[#1b1b1b] text-[#f4f1ea] border-b-2 border-[#6FA3B8]"
                      : "text-[#f4f1ea]/55 hover:text-white"
                  )}
                >
                  <LayoutPanelLeft className="h-3.5 w-3.5" aria-hidden="true" />
                  <span>ÍNDICE + LEITOR</span>
                </button>
                <button
                  type="button"
                  onClick={() => setViewMode("board")}
                  aria-pressed={viewMode === "board"}
                  className={cn(
                    "inline-flex h-9 items-center gap-1.5 rounded-none border-l border-[#222222] px-3 font-mono text-[10px] uppercase tracking-[0.14em] transition cursor-pointer",
                    viewMode === "board"
                      ? "bg-[#1b1b1b] text-[#f4f1ea] border-b-2 border-[#6FA3B8]"
                      : "text-[#f4f1ea]/55 hover:text-white"
                  )}
                >
                  <Grid3X3 className="h-3.5 w-3.5" aria-hidden="true" />
                  <span>PRANCHA</span>
                </button>
              </div>

              {/* Ação coerente para equipe autenticada */}
              {isStaff ? (
                <button
                  type="button"
                  onClick={() => setModalOpen(true)}
                  className="inline-flex h-9 shrink-0 items-center justify-center gap-1.5 rounded-none border border-[#6FA3B8] bg-[#6FA3B8] px-3.5 font-mono text-[10px] font-medium uppercase tracking-[0.14em] text-[#0c0c0c] transition hover:bg-[#94C5D8] hover:border-[#94C5D8] cursor-pointer"
                >
                  <Plus className="h-3.5 w-3.5" aria-hidden="true" />
                  <span>PUBLICAR NO FEED</span>
                </button>
              ) : null}
            </div>
          </div>

          {/* Linha 2: Filtros por tipo com contadores dinâmicos + dica de teclado */}
          <div className="flex flex-wrap items-center justify-between gap-2 border-t border-[#222222] pt-2.5">
            <div
              role="tablist"
              aria-label="Filtrar feed por categoria"
              className="flex flex-wrap items-center gap-1.5"
            >
              {FILTER_ORDER.map((key) => {
                const active = activeFilter === key;
                const count = filterCounts[key];
                return (
                  <button
                    key={key}
                    type="button"
                    role="tab"
                    aria-selected={active}
                    onClick={() => setActiveFilter(key)}
                    className={cn(
                      "inline-flex items-center gap-2 rounded-none border px-2.5 py-1 font-mono text-[10px] uppercase tracking-[0.14em] transition cursor-pointer",
                      active
                        ? "border-[#6FA3B8] bg-[rgba(111,163,184,0.14)] text-[#f4f1ea]"
                        : "border-[#222222] bg-[#0b0b0b] text-[#f4f1ea]/55 hover:border-[#f4f1ea]/35 hover:text-white"
                    )}
                  >
                    <span>{FEED_FILTER_LABELS[key]}</span>{" "}
                    <span
                      className={cn(
                        "tabular-nums",
                        active ? "text-[#94C5D8]" : "text-[#f4f1ea]/40"
                      )}
                    >
                      {count}
                    </span>
                  </button>
                );
              })}
            </div>

            {viewMode === "split" ? (
              <p className="hidden font-mono text-[10px] uppercase tracking-[0.16em] text-[#f4f1ea]/35 md:block">
                Navegar: teclas ↑ ↓
              </p>
            ) : null}
          </div>
        </div>
      </div>

      {actionError ? (
        <div
          role="alert"
          className="shrink-0 border-b border-red-500/60 bg-red-500/10 px-6 py-2 font-mono text-xs text-[#f4f1ea]"
        >
          {actionError}
        </div>
      ) : null}

      {/* ================================================================= */}
      {/* CORPO DA BANCADA EDITORIAL (Sem scroll infinito global no desktop) */}
      {/* ================================================================= */}
      {filteredEntries.length === 0 ? (
        <div className="flex flex-1 items-center justify-center p-6">
          <div className="max-w-md border border-[#222222] bg-[#111111] p-8 text-center space-y-3">
            <p className="font-mono text-[10px] uppercase tracking-[0.22em] text-[#6FA3B8]">
              ACERVO EM FLUXO
            </p>
            <h2 className="font-serif text-2xl font-normal text-[#f4f1ea]">
              {entries.length === 0
                ? "Nenhum registro publicado ainda."
                : "Nenhum registro corresponde ao filtro atual."}
            </h2>
            <p className="text-sm leading-relaxed text-[#f4f1ea]/60">
              {entries.length === 0
                ? "Quando vídeos locais, indicações, processos ou notas forem publicados no feed, eles aparecerão nesta bancada."
                : "Ajuste o termo da busca ou selecione outra categoria na barra superior."}
            </p>
            {entries.length > 0 ? (
              <button
                type="button"
                onClick={() => {
                  setQuery("");
                  setActiveFilter("all");
                }}
                className="mt-2 inline-flex rounded-none border border-[#222222] bg-[#0b0b0b] px-4 py-2 font-mono text-[10px] uppercase tracking-[0.16em] text-[#f4f1ea] transition hover:border-[#6FA3B8] cursor-pointer"
              >
                Limpar filtros
              </button>
            ) : isStaff ? (
              <button
                type="button"
                onClick={() => setModalOpen(true)}
                className="mt-2 inline-flex items-center gap-1.5 rounded-none border border-[#6FA3B8] bg-[#6FA3B8] px-4 py-2 font-mono text-[10px] uppercase tracking-[0.16em] text-[#0c0c0c] transition hover:bg-[#94C5D8] hover:border-[#94C5D8] cursor-pointer"
              >
                <Plus className="h-3.5 w-3.5" aria-hidden="true" />
                <span>NOVO REGISTRO</span>
              </button>
            ) : null}
          </div>
        </div>
      ) : viewMode === "split" ? (
        /* MODO 1: ÍNDICE + LEITOR (Padrão) */
        <div className="mx-auto grid w-full max-w-[1440px] flex-1 grid-cols-1 md:min-h-0 md:grid-cols-[360px_1fr] lg:grid-cols-[410px_1fr]">
          {/* PAINEL ESQUERDO: Índice compactado com scroll interno */}
          <aside
            aria-label="Índice de registros do feed"
            className="flex flex-col border-b border-[#222222] bg-[#0b0b0b] md:min-h-0 md:border-r md:border-b-0"
          >
            <div className="flex shrink-0 items-center justify-between border-b border-[#222222] bg-[#111111]/60 px-4 py-2 font-mono text-[10px] uppercase tracking-[0.18em] text-[#f4f1ea]/45">
              <span>ÍNDICE</span>
              <span className="tabular-nums">
                {selectedIndexPosition >= 0 ? selectedIndexPosition + 1 : 0} /{" "}
                {filteredEntries.length}
              </span>
            </div>

            <div className="max-h-64 divide-y divide-[#222222] overflow-y-auto md:max-h-none md:flex-1">
              {filteredEntries.map((entry) => {
                const active = selectedEntry?.id === entry.id;
                const dur = formatDuration(entry.duration_seconds);
                const shortDate = formatFeedShortDate(entry.created_at);

                return (
                  <button
                    key={entry.id}
                    ref={(el) => {
                      if (el) itemRefs.current.set(entry.id, el);
                      else itemRefs.current.delete(entry.id);
                    }}
                    type="button"
                    onClick={() => selectEntry(entry.id)}
                    aria-current={active ? "true" : undefined}
                    className={cn(
                      "group relative flex w-full flex-col gap-1.5 rounded-none px-4 py-3.5 text-left transition cursor-pointer",
                      active
                        ? "bg-[#111111] border-l-2 border-l-[#6FA3B8]"
                        : "bg-[#0b0b0b] hover:bg-[#111111]/60"
                    )}
                  >
                    <div className="flex items-center justify-between gap-2 font-mono text-[10px] uppercase tracking-[0.16em]">
                      <span
                        className={cn(
                          "inline-flex items-center gap-1.5",
                          active ? "text-[#94C5D8]" : "text-[#6FA3B8]/80"
                        )}
                      >
                        <CategoryIcon category={entry.category} className="h-3 w-3" />
                        <span>{FEED_CATEGORY_LABELS[entry.category]}</span>
                      </span>
                      <span className="shrink-0 tabular-nums text-[#f4f1ea]/45">
                        {dur ? `${dur} · ${shortDate}` : shortDate}
                      </span>
                    </div>

                    <p
                      className={cn(
                        "font-serif text-base leading-snug line-clamp-2",
                        active ? "text-white" : "text-[#f4f1ea]/80 group-hover:text-white"
                      )}
                    >
                      {entry.title}
                    </p>

                    {entry.source_name ? (
                      <p className="truncate font-mono text-[10px] uppercase tracking-[0.14em] text-[#f4f1ea]/40">
                        {entry.source_name}
                      </p>
                    ) : null}
                  </button>
                );
              })}
            </div>
          </aside>

          {/* PAINEL DIREITO: Leitor Editorial amplo (rolagem interna contida se necessário) */}
          <section
            ref={readerRef}
            aria-label="Leitor editorial do feed"
            data-testid="feed-reader-panel"
            className="flex flex-col bg-[#0b0b0b] md:min-h-0 md:overflow-y-auto"
          >
            {selectedEntry ? (
              <article className="mx-auto flex w-full max-w-4xl flex-1 flex-col justify-between p-5 sm:p-8 lg:p-10">
                <div className="space-y-6">
                  {/* Metadados superiores */}
                  <div className="flex flex-wrap items-center justify-between gap-3 border-b border-[#222222] pb-4">
                    <div className="flex flex-wrap items-center gap-2.5 font-mono text-[10px] uppercase tracking-[0.18em]">
                      <span className="inline-flex items-center gap-1.5 border border-[rgba(111,163,184,0.35)] bg-[rgba(111,163,184,0.14)] px-2.5 py-1 text-[#94C5D8]">
                        <CategoryIcon category={selectedEntry.category} className="h-3 w-3" />
                        <span>{FEED_CATEGORY_LABELS[selectedEntry.category]}</span>
                      </span>
                      {selectedEntry.media_type ? (
                        <span className="border border-[#222222] bg-[#111111] px-2.5 py-1 text-[#f4f1ea]/70">
                          {FEED_MEDIA_TYPE_LABELS[selectedEntry.media_type]}
                        </span>
                      ) : null}
                      {selectedEntry.highlight_timestamp ? (
                        <span className="inline-flex items-center gap-1 border border-[#222222] bg-[#111111] px-2.5 py-1 tabular-nums text-[#f4f1ea]/80">
                          <Clock className="h-3 w-3 text-[#6FA3B8]" aria-hidden="true" />
                          <span>Trecho {selectedEntry.highlight_timestamp}</span>
                        </span>
                      ) : null}
                    </div>

                    <div className="flex items-center gap-3 font-mono text-[11px] tabular-nums text-[#f4f1ea]/50">
                      <span>{formatFeedDate(selectedEntry.created_at)}</span>
                      {isStaff ? (
                        <button
                          type="button"
                          onClick={() => void handleDelete(selectedEntry)}
                          disabled={deletingId === selectedEntry.id}
                          aria-label={`Remover registro ${selectedEntry.title}`}
                          className="inline-flex items-center gap-1 rounded-none border border-[#222222] bg-[#111111] px-2.5 py-1 text-[10px] uppercase tracking-[0.14em] text-[#f4f1ea]/60 transition hover:border-red-500/70 hover:text-red-400 disabled:opacity-50 cursor-pointer"
                        >
                          <Trash2 className="h-3 w-3" aria-hidden="true" />
                          <span>Remover</span>
                        </button>
                      ) : null}
                    </div>
                  </div>

                  {/* Título serifado */}
                  <div className="space-y-2">
                    <h2 className="font-serif text-3xl font-normal leading-tight text-[#f4f1ea] sm:text-4xl">
                      {selectedEntry.title}
                    </h2>
                    {selectedEntry.source_name ? (
                      <p className="font-mono text-xs uppercase tracking-[0.16em] text-[#f4f1ea]/55">
                        Fonte · {selectedEntry.source_name}
                      </p>
                    ) : null}
                  </div>

                  {/* Área de Mídia em Destaque */}
                  {selectedEntry.category === "video_local" &&
                  selectedEntry.media_url ? (
                    <div className="border border-[#222222] bg-[#111111]">
                      <video
                        key={selectedEntry.id}
                        src={selectedEntry.media_url}
                        poster={selectedEntry.thumbnail_url ?? undefined}
                        controls
                        playsInline
                        preload="metadata"
                        data-testid="feed-local-video-player"
                        className="max-h-[46vh] w-full bg-black object-contain"
                      />
                    </div>
                  ) : selectedEntry.thumbnail_url ||
                    (selectedEntry.media_url &&
                      (selectedEntry.category === "processo" ||
                        selectedEntry.media_type === "imagem")) ? (
                    <div className="border border-[#222222] bg-[#111111]">
                      {/* eslint-disable-next-line @next/next/no-img-element */}
                      <img
                        src={
                          selectedEntry.media_url &&
                          selectedEntry.category === "processo"
                            ? selectedEntry.media_url
                            : (selectedEntry.thumbnail_url ??
                              selectedEntry.media_url ??
                              "")
                        }
                        alt={selectedEntry.title}
                        className="max-h-[44vh] w-full bg-black object-contain"
                      />
                    </div>
                  ) : null}

                  {/* Nota curatorial / autoral */}
                  <div className="border border-[#222222] bg-[#111111] p-5 sm:p-6">
                    <p className="mb-2.5 font-mono text-[10px] uppercase tracking-[0.2em] text-[#6FA3B8]">
                      NOTA EDITORIAL
                    </p>
                    <p className="whitespace-pre-line text-sm leading-relaxed text-[#f4f1ea]/85 sm:text-[15px]">
                      {selectedEntry.note}
                    </p>
                  </div>

                  {/* Link externo validado (Indicações) */}
                  {isSafeExternalHttpUrl(selectedEntry.external_url) ? (
                    <div className="flex flex-wrap items-center justify-between gap-4 border border-[#222222] bg-[#111111] px-5 py-4">
                      <div className="space-y-0.5">
                        <p className="font-mono text-[10px] uppercase tracking-[0.18em] text-[#f4f1ea]/45">
                          REFERÊNCIA EXTERNA
                        </p>
                        <p className="font-mono text-xs text-[#f4f1ea]/85">
                          {getExternalHostLabel(selectedEntry.external_url)}
                          {selectedEntry.highlight_timestamp
                            ? ` · ir para ${selectedEntry.highlight_timestamp}`
                            : ""}
                        </p>
                      </div>
                      <a
                        href={selectedEntry.external_url}
                        target="_blank"
                        rel="noopener noreferrer"
                        className="inline-flex items-center gap-2 rounded-none border border-[#6FA3B8] bg-[rgba(111,163,184,0.14)] px-4 py-2 font-mono text-[11px] uppercase tracking-[0.16em] text-[#f4f1ea] transition hover:bg-[#6FA3B8] hover:text-[#0c0c0c]"
                      >
                        <span>Abrir referência</span>
                        <ExternalLink className="h-3.5 w-3.5" aria-hidden="true" />
                      </a>
                    </div>
                  ) : null}
                </div>

                {/* Rodapé técnico de metadados */}
                <footer className="mt-6 flex flex-wrap items-center gap-x-5 gap-y-2 border-t border-[#222222] pt-4 font-mono text-[10px] uppercase tracking-[0.16em] text-[#f4f1ea]/45">
                  {formatDuration(selectedEntry.duration_seconds) ? (
                    <span className="inline-flex items-center gap-1.5 tabular-nums">
                      <Clock className="h-3 w-3 text-[#6FA3B8]" aria-hidden="true" />
                      <span>Duração: {formatDuration(selectedEntry.duration_seconds)}</span>
                    </span>
                  ) : null}
                  {formatFileSize(selectedEntry.file_size_bytes) ? (
                    <span className="inline-flex items-center gap-1.5 tabular-nums">
                      <HardDrive className="h-3 w-3 text-[#f4f1ea]/40" aria-hidden="true" />
                      <span>Arquivo local: {formatFileSize(selectedEntry.file_size_bytes)}</span>
                    </span>
                  ) : null}
                  <span>ID: {selectedEntry.id.slice(0, 8)}</span>
                </footer>
              </article>
            ) : null}
          </section>
        </div>
      ) : (
        /* MODO 2: PRANCHA (Grade compacta de 3 colunas com scroll interno) */
        <section
          aria-label="Prancha visual do feed"
          data-testid="feed-board-grid"
          className="mx-auto w-full max-w-[1440px] flex-1 p-4 md:min-h-0 md:overflow-y-auto md:p-6"
        >
          <div className="grid grid-cols-1 gap-4 sm:grid-cols-2 lg:grid-cols-3">
            {filteredEntries.map((entry) => {
              const dur = formatDuration(entry.duration_seconds);
              const thumb =
                entry.thumbnail_url ??
                (entry.category === "processo" || entry.media_type === "imagem"
                  ? entry.media_url
                  : null);

              return (
                <button
                  key={entry.id}
                  type="button"
                  onClick={() => selectEntry(entry.id, true)}
                  className="group flex flex-col justify-between rounded-none border border-[#222222] bg-[#111111] text-left transition hover:border-[#6FA3B8]/70 cursor-pointer"
                >
                  {/* Miniatura / capa */}
                  <div className="relative h-44 w-full overflow-hidden border-b border-[#222222] bg-[#0b0b0b]">
                    {entry.category === "video_local" && entry.media_url ? (
                      <video
                        src={entry.media_url}
                        poster={entry.thumbnail_url ?? undefined}
                        muted
                        playsInline
                        preload="metadata"
                        className="h-full w-full object-cover"
                      />
                    ) : thumb ? (
                      // eslint-disable-next-line @next/next/no-img-element
                      <img
                        src={thumb}
                        alt={entry.title}
                        className="h-full w-full object-cover transition duration-500 group-hover:scale-[1.02]"
                      />
                    ) : (
                      <div className="flex h-full w-full flex-col justify-between p-4">
                        <span className="font-mono text-[10px] uppercase tracking-[0.18em] text-[#6FA3B8]">
                          {FEED_CATEGORY_LABELS[entry.category]}
                        </span>
                        <p className="font-serif text-lg italic leading-snug text-[#f4f1ea]/70 line-clamp-3">
                          “{entry.note}”
                        </p>
                      </div>
                    )}

                    <div className="pointer-events-none absolute top-2.5 left-2.5 flex items-center gap-1.5">
                      <span className="border border-[#222222] bg-[#0b0b0b]/90 px-2 py-0.5 font-mono text-[9px] uppercase tracking-[0.18em] text-[#6FA3B8]">
                        {FEED_CATEGORY_LABELS[entry.category]}
                      </span>
                      {dur ? (
                        <span className="border border-[#222222] bg-[#0b0b0b]/90 px-2 py-0.5 font-mono text-[9px] tabular-nums text-[#f4f1ea]/80">
                          {dur}
                        </span>
                      ) : null}
                    </div>
                  </div>

                  {/* Corpo do card da prancha */}
                  <div className="flex flex-1 flex-col justify-between gap-3 p-4">
                    <div className="space-y-1.5">
                      <h3 className="font-serif text-xl font-normal leading-snug text-[#f4f1ea] transition group-hover:text-white line-clamp-2">
                        {entry.title}
                      </h3>
                      <p className="text-xs leading-relaxed text-[#f4f1ea]/60 line-clamp-2">
                        {entry.note}
                      </p>
                    </div>

                    <div className="flex items-center justify-between border-t border-[#222222] pt-2.5 font-mono text-[10px] uppercase tracking-[0.14em] text-[#f4f1ea]/45">
                      <span className="truncate max-w-[65%]">
                        {entry.source_name ?? "RUÍDO"}
                      </span>
                      <span className="shrink-0 tabular-nums">
                        {formatFeedShortDate(entry.created_at)}
                      </span>
                    </div>
                  </div>
                </button>
              );
            })}
          </div>
        </section>
      )}

      {/* Modal de criação (+ PUBLICAR NO FEED / NOVO REGISTRO) restrito a staff */}
      {isStaff ? (
        <FeedEntryModal
          open={modalOpen}
          onClose={() => setModalOpen(false)}
          onCreated={handleCreated}
        />
      ) : null}
    </div>
  );
}
