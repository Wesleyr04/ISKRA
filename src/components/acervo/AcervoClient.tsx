"use client";

import * as React from "react";
import { ExternalLink, FolderOpen } from "lucide-react";
import type { AcervoItemDTO, AcervoPastaDTO } from "@/domain/types/acervo";
import { cn } from "@/lib/utils";

export interface AcervoClientProps {
  readonly initialItems: readonly AcervoItemDTO[];
  readonly initialPastas: readonly AcervoPastaDTO[];
}

function formatItemMeta(item: AcervoItemDTO): string | null {
  const parts = [item.formato, item.tamanho].filter(
    (part): part is string => Boolean(part && part.trim().length > 0)
  );
  return parts.length > 0 ? parts.join(" · ") : null;
}

export function AcervoClient({
  initialItems,
  initialPastas,
}: AcervoClientProps) {
  const [activePastaId, setActivePastaId] = React.useState<string>("all");

  const pastasById = React.useMemo(() => {
    const map = new Map<string, AcervoPastaDTO>();
    for (const p of initialPastas) {
      map.set(p.id, p);
    }
    return map;
  }, [initialPastas]);

  const filteredItems = React.useMemo(() => {
    if (activePastaId === "all") return initialItems;
    return initialItems.filter((item) => item.pasta_id === activePastaId);
  }, [activePastaId, initialItems]);

  return (
    <div className="mx-auto w-full max-w-5xl px-5 py-8 sm:px-8 lg:py-12 space-y-7">
      {/* Cabeçalho enxuto */}
      <header className="space-y-2 border-b border-white/[0.08] pb-6">
        <p className="font-mono text-[10px] tracking-[0.22em] text-[#6FA3B8] uppercase">
          ACERVO LIVRE · GOOGLE DRIVE
        </p>
        <h1 className="font-serif text-4xl tracking-tight text-[#f4f1ea] sm:text-5xl">
          Acervo
        </h1>
        <p className="text-sm text-[#8E8E93]">
          Arquivos e materiais livres para baixar.
        </p>
      </header>

      {/* Filtros dinâmicos em pílulas horizontais (Todos + cada pasta cadastrada) */}
      {initialPastas.length > 0 ? (
        <div
          role="tablist"
          aria-label="Filtrar acervo por pasta"
          data-testid="acervo-pastas-filter"
          className="no-scrollbar -mx-5 flex items-center gap-2 overflow-x-auto px-5 pb-1 sm:mx-0 sm:flex-wrap sm:px-0"
        >
          <button
            type="button"
            role="tab"
            aria-selected={activePastaId === "all"}
            onClick={() => setActivePastaId("all")}
            className={cn(
              "shrink-0 rounded-full border px-3.5 py-1.5 font-mono text-[11px] tracking-[0.08em] uppercase transition-colors cursor-pointer",
              activePastaId === "all"
                ? "border-[#6FA3B8] bg-[rgba(111,163,184,0.16)] text-[#f4f1ea]"
                : "border-[#222222] bg-[#111111] text-[#8E8E93] hover:border-white/30 hover:text-[#f4f1ea]"
            )}
          >
            Todos
          </button>

          {initialPastas.map((pasta) => {
            const isActive = activePastaId === pasta.id;
            return (
              <button
                key={pasta.id}
                type="button"
                role="tab"
                aria-selected={isActive}
                onClick={() => setActivePastaId(pasta.id)}
                className={cn(
                  "shrink-0 rounded-full border px-3.5 py-1.5 font-mono text-[11px] tracking-[0.08em] uppercase transition-colors cursor-pointer",
                  isActive
                    ? "border-[#6FA3B8] bg-[rgba(111,163,184,0.16)] text-[#f4f1ea]"
                    : "border-[#222222] bg-[#111111] text-[#8E8E93] hover:border-white/30 hover:text-[#f4f1ea]"
                )}
              >
                {pasta.nome}
              </button>
            );
          })}
        </div>
      ) : null}

      {/* Lista de itens ou estado vazio discreto (zero dados mockados) */}
      {filteredItems.length === 0 ? (
        <section
          aria-label="Acervo vazio"
          data-testid="acervo-empty-state"
          className="border border-[#222222] bg-[#111111] px-6 py-12 text-center space-y-2.5"
        >
          <FolderOpen
            className="mx-auto size-5 text-[#6FA3B8]/80"
            aria-hidden="true"
          />
          <p className="font-serif text-xl text-[#f4f1ea]">
            {initialItems.length === 0
              ? "Nenhum arquivo disponível ainda"
              : "Nenhum item nesta pasta"}
          </p>
          <p className="mx-auto max-w-sm text-xs leading-relaxed text-[#8E8E93]">
            {initialItems.length === 0
              ? "Os materiais livres para download serão publicados aqui assim que entrarem no acervo."
              : "Escolha outra pasta acima para ver os arquivos disponíveis."}
          </p>
        </section>
      ) : (
        <ul
          data-testid="acervo-items-grid"
          className="grid grid-cols-1 gap-4 sm:grid-cols-2"
        >
          {filteredItems.map((item) => {
            const meta = formatItemMeta(item);
            const pastaNome =
              item.pasta_nome ??
              (item.pasta_id ? pastasById.get(item.pasta_id)?.nome ?? null : null);

            return (
              <li
                key={item.id}
                data-testid={`acervo-card-${item.id}`}
                className="flex flex-col justify-between gap-4 border border-[#222222] bg-[#111111] p-5 transition-colors hover:border-white/20"
              >
                <div className="space-y-2">
                  {/* Nome dinâmico da pasta + metadado curto (formato · tamanho) */}
                  {pastaNome || meta ? (
                    <div className="flex flex-wrap items-center gap-2 font-mono text-[10px] tracking-[0.14em] uppercase">
                      {pastaNome ? (
                        <span className="border border-[#6FA3B8]/35 bg-[rgba(111,163,184,0.12)] px-2 py-0.5 text-[#94C5D8]">
                          {pastaNome}
                        </span>
                      ) : null}
                      {meta ? (
                        <span className="text-[#8E8E93] tabular-nums">
                          {meta}
                        </span>
                      ) : null}
                    </div>
                  ) : null}

                  {/* Título editorial */}
                  <h2 className="font-serif text-2xl leading-snug text-[#f4f1ea]">
                    {item.titulo}
                  </h2>

                  {/* Descrição curta (máx. 1 linha) */}
                  {item.descricao_curta ? (
                    <p className="line-clamp-1 text-xs leading-relaxed text-[#f4f1ea]/70">
                      {item.descricao_curta}
                    </p>
                  ) : null}
                </div>

                {/* Botão direto para o Google Drive */}
                <a
                  href={item.drive_url}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="inline-flex w-full items-center justify-center gap-2 border border-white/15 bg-[#0b0b0b] px-4 py-2.5 font-mono text-[11px] tracking-[0.12em] text-[#f4f1ea] uppercase transition-colors hover:border-[#6FA3B8] hover:bg-[#6FA3B8] hover:text-[#0c0c0c] sm:w-auto sm:self-start"
                >
                  <span>Abrir no Drive</span>
                  <ExternalLink
                    className="size-3.5 shrink-0"
                    aria-hidden="true"
                  />
                </a>
              </li>
            );
          })}
        </ul>
      )}
    </div>
  );
}
