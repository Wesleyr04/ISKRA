"use client";

import * as React from "react";
import Link from "next/link";
import {
  POST_FORMAT_LABELS,
  type Post,
  type PostFormat,
} from "@/domain/types/iskra";
import { FeedPostEntry } from "./FeedPostEntry";
import { cn } from "@/lib/utils";

export interface HomeFeedStreamProps {
  posts: readonly Post[];
}

const FORMAT_FILTER_ORDER: readonly ("all" | PostFormat)[] = [
  "all",
  "article",
  "visual_essay",
  "process",
  "interview",
  "discovery",
  "note",
  "reference",
  "commercial",
];

/**
 * Fluxo contínuo protagonista da homepage — estritamente em UMA ÚNICA COLUNA PRINCIPAL.
 */
export function HomeFeedStream({ posts }: HomeFeedStreamProps) {
  const [selectedFormat, setSelectedFormat] = React.useState<"all" | PostFormat>(
    "all"
  );

  const visiblePosts = React.useMemo(() => {
    if (selectedFormat === "all") return posts;
    return posts.filter((post) => post.format === selectedFormat);
  }, [posts, selectedFormat]);

  return (
    <section
      aria-labelledby="editorial-feed-heading"
      data-home-zone="editorial-feed"
      className="space-y-10"
    >
      <div className="flex flex-col gap-4 border-b border-stone/50 pb-5">
        <div className="flex flex-wrap items-baseline justify-between gap-3">
          <h1
            id="editorial-feed-heading"
            className="font-tech text-[11px] font-medium tracking-[0.18em] text-muted-foreground uppercase"
          >
            Feed Editorial · Caderno Vivo
          </h1>

          <Link
            href="/explorar"
            className="font-tech text-[11px] tracking-[0.14em] text-oxide uppercase underline-offset-4 hover:underline"
          >
            Explorar arquivo completo →
          </Link>
        </div>

        {/* Filtro editorial discreto sem fragmentar a navegação em seções separadas */}
        <div
          role="tablist"
          aria-label="Filtrar publicações por formato"
          className="flex gap-2 overflow-x-auto pb-1"
        >
          {FORMAT_FILTER_ORDER.map((format) => {
            const active = selectedFormat === format;
            const label =
              format === "all" ? "Tudo" : POST_FORMAT_LABELS[format];
            return (
              <button
                key={format}
                type="button"
                role="tab"
                aria-selected={active}
                onClick={() => setSelectedFormat(format)}
                className={cn(
                  "shrink-0 border px-3 py-1.5 font-tech text-[10px] font-medium tracking-[0.14em] uppercase transition-colors cursor-pointer",
                  active
                    ? "border-charcoal bg-charcoal text-paper"
                    : "border-stone/60 bg-transparent text-muted-foreground hover:border-charcoal hover:text-charcoal"
                )}
              >
                {label}
              </button>
            );
          })}
        </div>
      </div>

      {/* Coluna única protagonista — fluxo contínuo de publicações */}
      {visiblePosts.length > 0 ? (
        <div className="divide-y divide-stone/45">
          {visiblePosts.map((post, idx) => (
            <div key={post.id} className="py-10 first:pt-0 last:pb-2">
              <FeedPostEntry
                post={post}
                isLead={selectedFormat === "all" && idx === 0}
              />
            </div>
          ))}
        </div>
      ) : (
        <div className="border border-stone/50 bg-surface-elevated p-8 text-center">
          <p className="font-serif text-2xl text-charcoal">
            Nenhuma publicação encontrada neste formato.
          </p>
          <button
            type="button"
            onClick={() => setSelectedFormat("all")}
            className="mt-4 font-tech text-xs tracking-[0.15em] text-oxide uppercase underline-offset-4 hover:underline cursor-pointer"
          >
            Ver todas as publicações
          </button>
        </div>
      )}
    </section>
  );
}
