"use client";

import * as React from "react";
import Link from "next/link";
import { ArrowRight, ArrowUpRight, Film, Image as ImageIcon, FileText, Bookmark } from "lucide-react";
import {
  FEED_CATEGORY_LABELS,
  FEED_MEDIA_TYPE_LABELS,
  type FeedCategory,
  type FeedEntryDTO,
} from "@/domain/types/feed";
import {
  formatDuration,
  formatFeedDate,
  formatFeedShortDate,
} from "@/lib/feed/format";
import { cn } from "@/lib/utils";

export interface HomeFeedShowcaseProps {
  readonly entries: readonly FeedEntryDTO[];
  readonly total: number;
  readonly isStaff?: boolean;
}

function CategoryIcon({ category }: { category: FeedCategory }) {
  switch (category) {
    case "video_local":
      return <Film className="h-3.5 w-3.5" aria-hidden="true" />;
    case "indicacao":
      return <ArrowUpRight className="h-3.5 w-3.5" aria-hidden="true" />;
    case "processo":
      return <ImageIcon className="h-3.5 w-3.5" aria-hidden="true" />;
    case "nota":
      return <FileText className="h-3.5 w-3.5" aria-hidden="true" />;
  }
}

export function HomeFeedShowcase({
  entries,
  total,
  isStaff = false,
}: HomeFeedShowcaseProps) {
  const featured = entries[0] ?? null;
  const previousThree = entries.slice(1, 4);
  const safeTotal = Math.max(total, entries.length);

  if (!featured) {
    return (
      <div
        data-testid="home-feed-showcase"
        className="grid grid-cols-1 border border-[#222222] bg-[#111111] lg:h-[420px] lg:grid-cols-[55fr_45fr]"
      >
        {/* Coluna Esquerda — Estado vazio editorial limpo */}
        <div className="flex flex-col justify-between border-b border-[#222222] p-6 sm:p-8 lg:border-r lg:border-b-0">
          <div className="space-y-3">
            <p className="font-mono text-[10px] uppercase tracking-[0.22em] text-[#d9483b]">
              ACERVO EM FLUXO
            </p>
            <h3 className="font-serif text-3xl font-normal leading-tight text-[#f4f1ea] sm:text-4xl">
              Nenhum registro publicado no feed ainda.
            </h3>
            <p className="max-w-lg text-sm leading-relaxed text-[#f4f1ea]/65">
              Vídeos locais, indicações comentadas, processos de ateliê e notas
              editoriais aparecem aqui em altura fixa, sempre apontando para a
              bancada completa em /feed.
            </p>
          </div>

          <div className="mt-6 flex flex-wrap items-center gap-3 border-t border-[#222222] pt-5">
            {isStaff ? (
              <Link
                href="/feed?novo=1"
                className="inline-flex items-center gap-2 rounded-none border border-[#d9483b] bg-[#d9483b]/10 px-4 py-2.5 font-mono text-[11px] uppercase tracking-[0.16em] text-[#f4f1ea] transition hover:bg-[#d9483b] hover:text-white"
              >
                <span>+ PUBLICAR NO FEED</span>
              </Link>
            ) : null}
            <Link
              href="/feed"
              className="inline-flex items-center gap-2 rounded-none border border-[#222222] bg-[#0b0b0b] px-4 py-2.5 font-mono text-[11px] uppercase tracking-[0.16em] text-[#f4f1ea]/80 transition hover:border-[#f4f1ea]/40 hover:text-white"
            >
              <span>ABRIR BANCADA DO FEED</span>
              <ArrowRight className="h-3.5 w-3.5" aria-hidden="true" />
            </Link>
          </div>
        </div>

        {/* Coluna Direita — Estrutura fixa de 3 linhas + rodapé */}
        <div className="flex flex-col justify-between bg-[#0b0b0b]">
          <div className="flex flex-1 flex-col divide-y divide-[#222222]">
            {[0, 1, 2].map((slot) => (
              <div
                key={slot}
                className="flex flex-1 items-center justify-between px-6 py-4"
              >
                <div className="space-y-1">
                  <span className="font-mono text-[10px] uppercase tracking-[0.18em] text-[#f4f1ea]/30">
                    REGISTRO 0{slot + 2}
                  </span>
                  <p className="text-xs text-[#f4f1ea]/35">
                    Aguardando novas entradas no fluxo editorial.
                  </p>
                </div>
                <Bookmark
                  className="h-3.5 w-3.5 text-[#f4f1ea]/20"
                  aria-hidden="true"
                />
              </div>
            ))}
          </div>

          <Link
            href="/feed"
            className="flex items-center justify-between border-t border-[#222222] bg-[#111111] px-6 py-4 font-mono text-[11px] uppercase tracking-[0.16em] text-[#f4f1ea] transition hover:bg-[#171717] hover:text-[#d9483b]"
          >
            <span>VER TODOS OS 0 REGISTROS NO FEED →</span>
          </Link>
        </div>
      </div>
    );
  }

  const featuredDuration = formatDuration(featured.duration_seconds);
  const featuredDate = formatFeedDate(featured.created_at);
  const previewImageUrl =
    featured.thumbnail_url ??
    (featured.category === "processo" || featured.media_type === "imagem"
      ? featured.media_url
      : null);

  return (
    <div
      data-testid="home-feed-showcase"
      className="grid grid-cols-1 border border-[#222222] bg-[#111111] lg:h-[468px] lg:grid-cols-[55fr_45fr]"
    >
      {/* COLUNA ESQUERDA (~55%): Apenas o registro mais recente com preview visual */}
      <article className="flex flex-col justify-between overflow-hidden border-b border-[#222222] bg-[#111111] lg:border-r lg:border-b-0">
        {/* Preview visual travado em proporção estável */}
        <Link
          href={`/feed?id=${encodeURIComponent(featured.id)}`}
          className="group relative block h-52 w-full shrink-0 overflow-hidden border-b border-[#222222] bg-[#0b0b0b] sm:h-60 lg:h-[250px]"
        >
          {featured.category === "video_local" && featured.media_url ? (
            <video
              src={featured.media_url}
              poster={featured.thumbnail_url ?? undefined}
              muted
              playsInline
              preload="metadata"
              className="h-full w-full object-cover transition duration-500 group-hover:scale-[1.01]"
            />
          ) : previewImageUrl ? (
            // eslint-disable-next-line @next/next/no-img-element
            <img
              src={previewImageUrl}
              alt={featured.title}
              className="h-full w-full object-cover transition duration-500 group-hover:scale-[1.01]"
            />
          ) : (
            <div className="flex h-full w-full flex-col justify-between bg-[#0b0b0b] p-6">
              <div className="flex items-center justify-between font-mono text-[10px] uppercase tracking-[0.2em] text-[#d9483b]">
                <span className="inline-flex items-center gap-1.5">
                  <CategoryIcon category={featured.category} />
                  <span>{FEED_CATEGORY_LABELS[featured.category]}</span>
                </span>
                {featured.highlight_timestamp ? (
                  <span className="border border-[#222222] bg-[#111111] px-2 py-0.5 text-[#f4f1ea]/80">
                    @{featured.highlight_timestamp}
                  </span>
                ) : null}
              </div>

              <div className="space-y-1">
                {featured.source_name ? (
                  <p className="font-mono text-[11px] uppercase tracking-[0.16em] text-[#f4f1ea]/50">
                    {featured.source_name}
                  </p>
                ) : null}
                <p className="font-serif text-2xl italic leading-snug text-[#f4f1ea]/80 line-clamp-3">
                  “{featured.note}”
                </p>
              </div>
            </div>
          )}

          {/* Micro-etiqueta sobre a mídia */}
          <div className="pointer-events-none absolute top-3 left-3 flex items-center gap-2">
            <span className="border border-[#222222] bg-[#0b0b0b]/90 px-2.5 py-1 font-mono text-[10px] uppercase tracking-[0.18em] text-[#d9483b]">
              {FEED_CATEGORY_LABELS[featured.category]}
            </span>
            {featuredDuration ? (
              <span className="border border-[#222222] bg-[#0b0b0b]/90 px-2 py-1 font-mono text-[10px] tabular-nums text-[#f4f1ea]/85">
                {featuredDuration}
              </span>
            ) : null}
          </div>
        </Link>

        {/* Bloco editorial do destaque */}
        <div className="flex flex-1 flex-col justify-between p-5 sm:p-6">
          <div className="space-y-2.5">
            <div className="flex flex-wrap items-center gap-2 font-mono text-[10px] uppercase tracking-[0.16em] text-[#f4f1ea]/55">
              <span className="text-[#d9483b]">MAIS RECENTE</span>
              {featured.media_type ? (
                <>
                  <span>·</span>
                  <span>{FEED_MEDIA_TYPE_LABELS[featured.media_type]}</span>
                </>
              ) : null}
              {featured.source_name ? (
                <>
                  <span>·</span>
                  <span className="truncate max-w-[180px]">
                    {featured.source_name}
                  </span>
                </>
              ) : null}
              {featuredDate ? (
                <>
                  <span>·</span>
                  <span className="tabular-nums">{featuredDate}</span>
                </>
              ) : null}
            </div>

            <Link
              href={`/feed?id=${encodeURIComponent(featured.id)}`}
              className="block group"
            >
              <h3 className="font-serif text-2xl font-normal leading-tight text-[#f4f1ea] transition group-hover:text-white line-clamp-2 sm:text-[28px]">
                {featured.title}
              </h3>
            </Link>

            <p className="text-sm leading-relaxed text-[#f4f1ea]/65 line-clamp-3">
              {featured.note}
            </p>
          </div>

          <div className="mt-4 flex items-center justify-between pt-2">
            <Link
              href={`/feed?id=${encodeURIComponent(featured.id)}`}
              className="inline-flex items-center gap-1.5 font-mono text-[11px] uppercase tracking-[0.16em] text-[#f4f1ea] transition hover:text-[#d9483b]"
            >
              <span>Abrir no leitor</span>
              <ArrowRight className="h-3.5 w-3.5" aria-hidden="true" />
            </Link>

            {isStaff ? (
              <Link
                href="/feed?novo=1"
                className="font-mono text-[10px] uppercase tracking-[0.16em] text-[#d9483b] transition hover:text-white"
              >
                + PUBLICAR NO FEED
              </Link>
            ) : null}
          </div>
        </div>
      </article>

      {/* COLUNA DIREITA (~45%): Exatamente os 3 registros anteriores + barra de ação fixa */}
      <div className="flex flex-col justify-between bg-[#0b0b0b]">
        <div
          aria-label="Registros anteriores do feed"
          className="flex flex-1 flex-col divide-y divide-[#222222]"
        >
          {[0, 1, 2].map((slotIdx) => {
            const item = previousThree[slotIdx];
            if (!item) {
              return (
                <div
                  key={`placeholder-${slotIdx}`}
                  className="flex flex-1 items-center justify-between px-5 py-4 sm:px-6"
                >
                  <span className="font-mono text-[10px] uppercase tracking-[0.18em] text-[#f4f1ea]/25">
                    — Espaço reservado do arquivo
                  </span>
                </div>
              );
            }

            const dur = formatDuration(item.duration_seconds);
            const dateLabel = formatFeedShortDate(item.created_at);

            return (
              <Link
                key={item.id}
                href={`/feed?id=${encodeURIComponent(item.id)}`}
                className={cn(
                  "group flex flex-1 flex-col justify-center gap-2 px-5 py-4 transition hover:bg-[#111111] sm:px-6"
                )}
              >
                <div className="flex items-center justify-between gap-3 font-mono text-[10px] uppercase tracking-[0.18em]">
                  <span className="inline-flex items-center gap-1.5 text-[#d9483b]">
                    <CategoryIcon category={item.category} />
                    <span>{FEED_CATEGORY_LABELS[item.category]}</span>
                  </span>
                  <span className="shrink-0 tabular-nums text-[#f4f1ea]/45">
                    {dur ? `${dur} · ${dateLabel}` : dateLabel}
                  </span>
                </div>

                <h4 className="font-serif text-lg font-normal leading-snug text-[#f4f1ea]/90 transition group-hover:text-white line-clamp-2 sm:text-xl">
                  {item.title}
                </h4>

                {item.source_name ? (
                  <p className="truncate font-mono text-[10px] uppercase tracking-[0.14em] text-[#f4f1ea]/45">
                    {item.source_name}
                  </p>
                ) : null}
              </Link>
            );
          })}
        </div>

        {/* Rodapé fixo da coluna direita */}
        <Link
          href="/feed"
          data-testid="home-feed-all-link"
          className="flex items-center justify-between border-t border-[#222222] bg-[#111111] px-5 py-4 font-mono text-[11px] uppercase tracking-[0.16em] text-[#f4f1ea] transition hover:bg-[#171717] hover:text-[#d9483b] sm:px-6"
        >
          <span>VER TODOS OS {safeTotal} REGISTROS NO FEED →</span>
        </Link>
      </div>
    </div>
  );
}
