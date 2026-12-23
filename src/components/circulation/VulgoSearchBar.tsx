"use client";

import * as React from "react";
import Link from "next/link";
import { ArrowUpRight, Search, X } from "lucide-react";
import type { VulgoSearchResultDTO } from "@/domain/types/vulgo";
import { cn } from "@/lib/utils";

const SEARCH_DEBOUNCE_MS = 250;

export interface VulgoSearchBarProps {
  className?: string;
}

/**
 * Pesquisa editorial de artistas pelo vulgo na página `/obras`.
 * - Debounce de 250ms chamando `GET /api/vulgos?q=...`;
 * - `text-base sm:text-sm` para evitar auto-zoom indesejado no iOS;
 * - `Escape` e clique fora fecham o painel de sugestões.
 */
export function VulgoSearchBar({ className }: VulgoSearchBarProps) {
  const [query, setQuery] = React.useState("");
  const [results, setResults] = React.useState<VulgoSearchResultDTO[]>([]);
  const [open, setOpen] = React.useState(false);
  const [loading, setLoading] = React.useState(false);
  const [hasSearched, setHasSearched] = React.useState(false);
  const [errorText, setErrorText] = React.useState<string | null>(null);

  const containerRef = React.useRef<HTMLDivElement | null>(null);
  const inputRef = React.useRef<HTMLInputElement | null>(null);

  React.useEffect(() => {
    const handleOutsideClick = (event: MouseEvent) => {
      if (
        containerRef.current &&
        !containerRef.current.contains(event.target as Node)
      ) {
        setOpen(false);
      }
    };
    document.addEventListener("mousedown", handleOutsideClick);
    return () => document.removeEventListener("mousedown", handleOutsideClick);
  }, []);

  React.useEffect(() => {
    const trimmed = query.trim();
    if (trimmed.length === 0) {
      return;
    }

    const controller = new AbortController();
    const timer = window.setTimeout(async () => {
      setLoading(true);
      setErrorText(null);
      try {
        const res = await fetch(
          `/api/vulgos?q=${encodeURIComponent(trimmed)}`,
          {
            cache: "no-store",
            signal: controller.signal,
          }
        );
        const data = (await res.json().catch(() => null)) as
          | { ok?: boolean; artists?: VulgoSearchResultDTO[]; message?: string }
          | null;

        if (!res.ok || !data?.ok || !Array.isArray(data.artists)) {
          setResults([]);
          setHasSearched(true);
          setErrorText(data?.message ?? "Não foi possível pesquisar agora.");
          return;
        }

        setResults(data.artists);
        setHasSearched(true);
        setOpen(true);
      } catch (err) {
        if ((err as { name?: string })?.name === "AbortError") return;
        setResults([]);
        setHasSearched(true);
        setErrorText("Erro de conexão ao pesquisar vulgos.");
      } finally {
        setLoading(false);
      }
    }, SEARCH_DEBOUNCE_MS);

    return () => {
      window.clearTimeout(timer);
      controller.abort();
    };
  }, [query]);

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    if (query.trim().length > 0) {
      setOpen(true);
    }
  };

  const handleKeyDown = (e: React.KeyboardEvent<HTMLInputElement>) => {
    if (e.key === "Escape") {
      setOpen(false);
      inputRef.current?.blur();
    }
  };

  const handleClear = () => {
    setQuery("");
    setResults([]);
    setHasSearched(false);
    setOpen(false);
    setErrorText(null);
    inputRef.current?.focus();
  };

  const showPanel =
    open && query.trim().length > 0 && (loading || hasSearched || Boolean(errorText));

  return (
    <div ref={containerRef} className={cn("relative w-full md:max-w-sm", className)}>
      <form role="search" onSubmit={handleSubmit} className="relative">
        <Search
          className="pointer-events-none absolute top-1/2 left-3.5 size-4 -translate-y-1/2 text-[#f4f1ea]/45"
          aria-hidden="true"
        />
        <input
          ref={inputRef}
          type="search"
          value={query}
          onChange={(e) => {
            const nextVal = e.target.value;
            setQuery(nextVal);
            if (nextVal.trim().length > 0) {
              setOpen(true);
            } else {
              setOpen(false);
              setResults([]);
              setHasSearched(false);
              setLoading(false);
              setErrorText(null);
            }
          }}
          onFocus={() => {
            if (query.trim().length > 0) setOpen(true);
          }}
          onKeyDown={handleKeyDown}
          placeholder="Pesquisar artista pelo vulgo..."
          aria-label="Pesquisar artista pelo vulgo"
          autoComplete="off"
          spellCheck={false}
          className="h-10 w-full rounded-sm border border-white/15 bg-[#141414] pr-9 pl-10 text-base text-[#f4f1ea] placeholder:text-[#f4f1ea]/40 transition-colors focus:border-[#ff4d2e]/70 focus:outline-none sm:text-sm"
        />
        {query.length > 0 ? (
          <button
            type="button"
            onClick={handleClear}
            aria-label="Limpar pesquisa por vulgo"
            className="absolute top-1/2 right-2.5 inline-flex size-6 -translate-y-1/2 items-center justify-center rounded-sm text-[#f4f1ea]/50 transition hover:text-[#f4f1ea] cursor-pointer"
          >
            <X className="size-3.5" aria-hidden="true" />
          </button>
        ) : null}
      </form>

      {showPanel ? (
        <div
          role="region"
          aria-label="Sugestões de artistas por vulgo"
          className="absolute top-full right-0 left-0 z-30 mt-1.5 overflow-hidden rounded-sm border border-white/15 bg-[#0c0c0c] shadow-2xl"
        >
          {loading ? (
            <p className="px-3.5 py-3 font-mono text-xs text-[#f4f1ea]/50">
              Buscando vulgos...
            </p>
          ) : errorText ? (
            <p
              role="alert"
              className="px-3.5 py-3 font-mono text-xs text-[#ff4d2e]"
            >
              {errorText}
            </p>
          ) : results.length === 0 ? (
            <p className="px-3.5 py-3 font-mono text-xs text-[#f4f1ea]/55">
              Nenhum vulgo encontrado.
            </p>
          ) : (
            <ul className="max-h-72 divide-y divide-white/[0.06] overflow-y-auto">
              {results.map((artist) => (
                <li key={artist.id}>
                  <Link
                    href={`/vulgo/${artist.vulgoSlug}`}
                    onClick={() => setOpen(false)}
                    className="group flex items-center justify-between gap-3 px-3.5 py-2.5 transition-colors hover:bg-[#141414]"
                  >
                    <span className="flex min-w-0 items-center gap-2.5">
                      <span
                        aria-hidden="true"
                        className="size-2 shrink-0 rounded-full"
                        style={{ backgroundColor: artist.accentColor }}
                      />
                      <span className="truncate font-mono text-xs text-[#f4f1ea] group-hover:text-white">
                        {artist.vulgo}
                      </span>
                      <span className="shrink-0 font-mono text-[11px] text-[#f4f1ea]/50 tabular-nums">
                        · {artist.artworksCount}{" "}
                        {artist.artworksCount === 1 ? "obra" : "obras"}
                      </span>
                    </span>
                    <span className="inline-flex shrink-0 items-center gap-2 font-mono text-[10px] text-[#f4f1ea]/45 tabular-nums">
                      {artist.totalMoral > 0 ? (
                        <span>{artist.totalMoral} moral</span>
                      ) : null}
                      <ArrowUpRight
                        className="size-3.5 text-[#f4f1ea]/35 transition-colors group-hover:text-[#ff4d2e]"
                        aria-hidden="true"
                      />
                    </span>
                  </Link>
                </li>
              ))}
            </ul>
          )}
        </div>
      ) : null}
    </div>
  );
}
