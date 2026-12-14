"use client";

import * as React from "react";
import Link from "next/link";
import { Container } from "@/components/ui";
import type {
  EditorialNote,
  MacroHighlight,
  Post,
  PostFormat,
} from "@/domain/types/iskra";
import { FeedPostEntry } from "./FeedPostEntry";
import { MacroShowcaseWidget } from "./MacroShowcaseWidget";
import { EditorialNotesRail } from "./EditorialNotesRail";
import { cn } from "@/lib/utils";

export interface HomeFeedStreamProps {
  posts: readonly Post[];
  macroHighlights: readonly MacroHighlight[];
  editorialNotes: readonly EditorialNote[];
}

const FEED_FILTERS: readonly {
  readonly id: "all" | PostFormat;
  readonly label: string;
}[] = [
  { id: "all", label: "Tudo" },
  { id: "article", label: "Artigos" },
  { id: "visual_essay", label: "Ensaios" },
  { id: "process", label: "Processos" },
  { id: "interview", label: "Entrevistas" },
  { id: "discovery", label: "Descobertas" },
  { id: "note", label: "Notas" },
  { id: "reference", label: "Referências" },
  { id: "commercial", label: "Galeria" },
];

/**
 * Experiência principal da Homepage ISKRA:
 * 1. Feed Editorial protagonista em UMA ÚNICA COLUNA PRINCIPAL (sem scrollbar nos filtros).
 * 2. Exibição Macro em escala panorâmica real (Carvão + Papel + Faísca).
 * 3. Notas Editoriais (`editorial_notes`) em coluna lateral limpa com amplo respiro.
 */
export function HomeFeedStream({
  posts,
  macroHighlights,
  editorialNotes,
}: HomeFeedStreamProps) {
  const [selectedFormat, setSelectedFormat] = React.useState<"all" | PostFormat>(
    "all"
  );

  const visiblePosts = React.useMemo(() => {
    if (selectedFormat === "all") return posts;
    return posts.filter((post) => post.format === selectedFormat);
  }, [posts, selectedFormat]);

  const splitIndex = selectedFormat === "all" && visiblePosts.length > 2 ? 2 : visiblePosts.length;
  const upperPosts = visiblePosts.slice(0, splitIndex);
  const lowerPosts = visiblePosts.slice(splitIndex);

  return (
    <div className="space-y-16 lg:space-y-20">
      {/* ZONA SUPERIOR: Feed Protagonista (8 col) + Notas Editoriais respirando ao lado (4 col) */}
      <Container className="pt-10 sm:pt-14">
        <div className="grid gap-14 lg:grid-cols-12 lg:items-start lg:gap-14">
          {/* ÁREA A — FEED EDITORIAL PROTAGONISTA (Coluna única principal) */}
          <section
            aria-labelledby="editorial-feed-heading"
            data-home-zone="editorial-feed"
            className="space-y-10 lg:col-span-8"
          >
            {/* Cabeçalho do feed + filtros com wrap limpo (ZERO scrollbar horizontal) */}
            <div className="space-y-5 border-b border-charcoal/25 pb-6">
              <div className="flex flex-wrap items-baseline justify-between gap-4">
                <h1
                  id="editorial-feed-heading"
                  className="font-serif text-4xl leading-none text-charcoal sm:text-5xl"
                >
                  Feed Editorial
                </h1>

                <Link
                  href="/explorar"
                  className="font-tech text-[11px] font-medium tracking-[0.14em] text-oxide uppercase underline-offset-4 hover:text-charcoal hover:underline"
                >
                  Explorar arquivo →
                </Link>
              </div>

              <div
                role="tablist"
                aria-label="Filtrar publicações por formato"
                className="flex flex-wrap items-center gap-2"
              >
                {FEED_FILTERS.map((filter) => {
                  const active = selectedFormat === filter.id;
                  return (
                    <button
                      key={filter.id}
                      type="button"
                      role="tab"
                      aria-selected={active}
                      onClick={() => setSelectedFormat(filter.id)}
                      className={cn(
                        "border px-3 py-1.5 font-tech text-[11px] font-medium tracking-[0.12em] uppercase transition-colors cursor-pointer",
                        active
                          ? "border-charcoal bg-charcoal text-spark"
                          : "border-stone bg-transparent text-charcoal/80 hover:border-oxide hover:text-oxide"
                      )}
                    >
                      {filter.label}
                    </button>
                  );
                })}
              </div>
            </div>

            {upperPosts.length > 0 ? (
              <div className="divide-y divide-stone/80">
                {upperPosts.map((post, idx) => (
                  <div key={post.id} className="py-10 first:pt-0 last:pb-0">
                    <FeedPostEntry
                      post={post}
                      isLead={selectedFormat === "all" && idx === 0}
                    />
                  </div>
                ))}
              </div>
            ) : (
              <div className="border border-stone bg-surface p-8 text-center">
                <p className="font-serif text-2xl text-charcoal">
                  Nenhuma publicação neste formato.
                </p>
                <button
                  type="button"
                  onClick={() => setSelectedFormat("all")}
                  className="mt-4 font-tech text-xs tracking-[0.14em] text-oxide uppercase hover:underline cursor-pointer"
                >
                  Ver todo o feed
                </button>
              </div>
            )}
          </section>

          {/* ÁREA C — NOTAS EDITORIAIS (Respirando livremente na lateral, subordinada ao feed) */}
          <aside className="lg:sticky lg:top-24 lg:col-span-4 lg:border-l lg:border-stone/80 lg:pl-10">
            <EditorialNotesRail notes={editorialNotes} />
          </aside>
        </div>
      </Container>

      {/* ÁREA B — EXIBIÇÃO MACRO (Janela visual panorâmica real em Carvão + Faísca, nunca apertada na lateral) */}
      <MacroShowcaseWidget items={macroHighlights} />

      {/* CONTINUAÇÃO DO FEED EDITORIAL EM COLUNA ÚNICA PROTAGONISTA */}
      {lowerPosts.length > 0 ? (
        <Container className="pb-16 sm:pb-20">
          <div className="grid lg:grid-cols-12">
            <div className="divide-y divide-stone/80 lg:col-span-8">
              {lowerPosts.map((post) => (
                <div key={post.id} className="py-10 first:pt-0 last:pb-0">
                  <FeedPostEntry post={post} />
                </div>
              ))}
            </div>
          </div>
        </Container>
      ) : (
        <div className="pb-6" />
      )}
    </div>
  );
}
