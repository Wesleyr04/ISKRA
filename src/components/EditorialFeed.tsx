"use client";

import * as React from "react";
import Image from "next/image";
import { ArrowLeft, ArrowUpRight } from "lucide-react";
import {
  type Artwork,
  type FeedBlock,
  type FeedPost,
  formatCurrencyBRL,
} from "@/data/iskra";
import { cn } from "@/lib/utils";

export interface EditorialFeedProps {
  blocks: readonly FeedBlock[];
  posts: readonly FeedPost[];
  artworks: readonly Artwork[];
  selectedPostId: string | null;
  onSelectPost: (postId: string | null) => void;
  onSelectArtwork: (artworkId: string) => void;
  className?: string;
}

export function EditorialFeed({
  blocks,
  posts,
  artworks,
  selectedPostId,
  onSelectPost,
  onSelectArtwork,
  className,
}: EditorialFeedProps) {
  const scrollContainerRef = React.useRef<HTMLDivElement | null>(null);

  const selectedPost = React.useMemo(
    () => posts.find((post) => post.id === selectedPostId) ?? null,
    [posts, selectedPostId]
  );

  const artworksById = React.useMemo(() => {
    const map = new Map<string, { artwork: Artwork; index: number }>();
    artworks.forEach((artwork, index) => {
      map.set(artwork.id, { artwork, index });
    });
    return map;
  }, [artworks]);

  const handleOpenPost = (postId: string) => {
    onSelectPost(postId);
    scrollContainerRef.current?.scrollTo({ top: 0, behavior: "smooth" });
  };

  const handleBackToFeed = () => {
    onSelectPost(null);
    scrollContainerRef.current?.scrollTo({ top: 0, behavior: "smooth" });
  };

  const selectedPostBlock = selectedPost
    ? blocks.find((b) => b.id === selectedPost.blockId)
    : null;

  const relatedEntry =
    selectedPost?.relatedArtworkId
      ? artworksById.get(selectedPost.relatedArtworkId)
      : undefined;

  return (
    <div
      ref={scrollContainerRef}
      className={cn(
        "flex-1 min-h-0 overflow-y-auto bg-background",
        className
      )}
    >
      {selectedPost ? (
        /* LEITURA INLINE COMPLETA NA COLUNA ESQUERDA */
        <article className="flex flex-col">
          <div className="sticky top-0 z-10 flex h-11 items-center justify-between border-b border-border bg-background/95 px-5 backdrop-blur-[2px]">
            <button
              type="button"
              onClick={handleBackToFeed}
              className="inline-flex items-center gap-2 font-mono text-[11px] tracking-[0.16em] text-foreground uppercase transition-opacity hover:opacity-65 cursor-pointer focus-visible:outline-none focus-visible:underline"
            >
              <ArrowLeft className="size-3.5" aria-hidden="true" />
              <span>Voltar ao feed</span>
            </button>

            {selectedPostBlock ? (
              <span className="font-mono text-[10px] tracking-[0.2em] text-muted-foreground uppercase">
                {selectedPostBlock.label}
              </span>
            ) : null}
          </div>

          <div className="px-5 py-6 sm:px-6">
            <div className="flex flex-wrap items-center gap-x-2.5 gap-y-1 font-mono text-[10px] tracking-[0.18em] text-muted-foreground uppercase">
              <time>{selectedPost.date}</time>
              <span aria-hidden="true">·</span>
              <span>{selectedPost.tag}</span>
              <span aria-hidden="true">·</span>
              <span>LEITURA {selectedPost.readingTime}</span>
            </div>

            <h1 className="mt-3 font-serif text-2xl leading-[1.2] font-normal tracking-tight text-foreground sm:text-[26px]">
              {selectedPost.title}
            </h1>

            <p className="mt-3 border-l border-foreground/30 pl-3.5 font-serif text-[15.5px] italic leading-relaxed text-muted-foreground">
              {selectedPost.excerpt}
            </p>

            <div className="mt-6 space-y-4 font-serif text-[16px] leading-[1.78] text-foreground/90">
              {selectedPost.content.map((paragraph, index) => (
                <p key={index}>{paragraph}</p>
              ))}
            </div>

            {/* Vínculo interativo Feed ↔ Obra */}
            {relatedEntry ? (
              <div className="mt-8 border-t border-border pt-5">
                <span className="block font-mono text-[10px] tracking-[0.2em] text-muted-foreground uppercase">
                  OBRA CITADA NESTA NOTA
                </span>

                <button
                  type="button"
                  onClick={() => onSelectArtwork(relatedEntry.artwork.id)}
                  className="group mt-2.5 flex w-full items-center gap-3.5 border border-border bg-surface/60 p-3 text-left transition-colors hover:border-foreground hover:bg-surface cursor-pointer focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-foreground"
                >
                  <div className="relative h-16 w-12 shrink-0 overflow-hidden border border-border bg-background">
                    <Image
                      src={relatedEntry.artwork.imageSrc}
                      alt={relatedEntry.artwork.imageAlt}
                      fill
                      sizes="48px"
                      className="object-cover"
                    />
                  </div>

                  <div className="min-w-0 flex-1">
                    <div className="flex items-center justify-between gap-2 font-mono text-[10px] tracking-[0.16em] text-muted-foreground uppercase">
                      <span>
                        OBRA {String(relatedEntry.index + 1).padStart(2, "0")} ·{" "}
                        {relatedEntry.artwork.year}
                      </span>
                      <span>
                        {relatedEntry.artwork.status === "available" &&
                        relatedEntry.artwork.price !== undefined
                          ? formatCurrencyBRL(relatedEntry.artwork.price)
                          : "ACERVO"}
                      </span>
                    </div>

                    <p className="mt-0.5 truncate font-serif text-base text-foreground">
                      {relatedEntry.artwork.title}
                    </p>

                    <span className="mt-1 inline-flex items-center gap-1 font-mono text-[10px] tracking-[0.15em] text-foreground uppercase group-hover:underline">
                      <span>
                        {selectedPost.relatedArtworkPrompt ??
                          "Exibir obra no palco"}
                      </span>
                      <ArrowUpRight className="size-3" aria-hidden="true" />
                    </span>
                  </div>
                </button>
              </div>
            ) : null}

            <div className="mt-8 border-t border-border pt-4">
              <button
                type="button"
                onClick={handleBackToFeed}
                className="inline-flex items-center gap-2 font-mono text-[11px] tracking-[0.16em] text-muted-foreground uppercase transition-colors hover:text-foreground cursor-pointer focus-visible:outline-none focus-visible:underline"
              >
                <ArrowLeft className="size-3.5" aria-hidden="true" />
                <span>Voltar para todos os blocos</span>
              </button>
            </div>
          </div>
        </article>
      ) : (
        /* LISTA ESTRUTURADA EM BLOCOS TEMÁTICOS */
        <div className="divide-y divide-border">
          {blocks.map((block) => {
            const blockPosts = posts.filter((post) => post.blockId === block.id);
            if (blockPosts.length === 0) return null;

            return (
              <section
                key={block.id}
                aria-labelledby={`feed-block-${block.id}`}
              >
                {/* Cabeçalho do Bloco Temático em Monospace */}
                <div className="flex items-baseline justify-between gap-3 border-b border-border bg-surface/55 px-5 py-2.5">
                  <h2
                    id={`feed-block-${block.id}`}
                    className="font-mono text-[11px] font-medium tracking-[0.22em] text-foreground uppercase"
                  >
                    {block.label}
                  </h2>
                  <span className="font-mono text-[10px] tracking-[0.16em] text-muted-foreground uppercase tabular-nums">
                    {String(blockPosts.length).padStart(2, "0")}
                  </span>
                </div>

                {/* Posts do Bloco */}
                <div className="divide-y divide-border">
                  {blockPosts.map((post) => {
                    const linkedArtwork = post.relatedArtworkId
                      ? artworksById.get(post.relatedArtworkId)
                      : undefined;

                    return (
                      <article
                        key={post.id}
                        className="px-5 py-4 transition-colors hover:bg-surface/45"
                      >
                        <button
                          type="button"
                          onClick={() => handleOpenPost(post.id)}
                          className="block w-full text-left cursor-pointer focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-foreground"
                        >
                          <div className="flex items-center justify-between gap-2 font-mono text-[10px] tracking-[0.18em] text-muted-foreground uppercase">
                            <span>
                              {post.date} · {post.tag}
                            </span>
                            <span>{post.readingTime}</span>
                          </div>

                          <h3 className="mt-1.5 font-serif text-[18px] leading-[1.28] font-normal text-foreground">
                            {post.title}
                          </h3>

                          <p className="mt-1.5 font-serif text-[14.5px] leading-relaxed text-muted-foreground">
                            {post.excerpt}
                          </p>

                          <span className="mt-2.5 inline-block font-mono text-[10px] tracking-[0.16em] text-foreground/80 uppercase underline-offset-4 hover:underline">
                            Ler nota →
                          </span>
                        </button>

                        {linkedArtwork ? (
                          <div className="mt-2.5 pt-2 border-t border-border/70">
                            <button
                              type="button"
                              onClick={() =>
                                onSelectArtwork(linkedArtwork.artwork.id)
                              }
                              className="inline-flex items-center gap-1.5 font-mono text-[10px] tracking-[0.14em] text-muted-foreground uppercase transition-colors hover:text-foreground cursor-pointer focus-visible:outline-none focus-visible:underline"
                            >
                              <span aria-hidden="true">↳</span>
                              <span>
                                Obra{" "}
                                {String(linkedArtwork.index + 1).padStart(
                                  2,
                                  "0"
                                )}
                                : {linkedArtwork.artwork.title}
                              </span>
                            </button>
                          </div>
                        ) : null}
                      </article>
                    );
                  })}
                </div>
              </section>
            );
          })}

          {/* Colofão discreto ao fim do diário */}
          <footer className="px-5 py-5 font-mono text-[10px] leading-relaxed tracking-[0.14em] text-muted-foreground uppercase">
            ISKRA · CADERNO ATUALIZADO NO ATELIÊ · VENDA DIRETA SEM CADASTRO
          </footer>
        </div>
      )}
    </div>
  );
}
