"use client";

import * as React from "react";
import Image from "next/image";
import { ArrowLeft, ArrowUpRight } from "lucide-react";
import {
  type Artwork,
  type FeedBlock,
  type FeedPost,
} from "@/data/iskra";
import { VideoHeader } from "@/components/VideoHeader";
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

  const relatedEntry = selectedPost?.relatedArtworkId
    ? artworksById.get(selectedPost.relatedArtworkId)
    : undefined;

  return (
    <div
      ref={scrollContainerRef}
      className={cn(
        "h-full min-h-0 w-full overflow-y-auto bg-background",
        className
      )}
    >
      {selectedPost ? (
        /* LEITURA COMPLETA DE UMA PUBLICAÇÃO NA PRÓPRIA COLUNA DO FEED */
        <article className="flex flex-col pb-12">
          <div className="sticky top-0 z-10 flex h-12 items-center justify-between border-b border-border/80 bg-background/95 px-6 backdrop-blur-[2px] sm:px-7">
            <button
              type="button"
              onClick={handleBackToFeed}
              className="inline-flex items-center gap-2 font-mono text-[10px] tracking-[0.18em] text-muted-foreground uppercase transition-colors hover:text-foreground cursor-pointer focus-visible:outline-none focus-visible:underline"
            >
              <ArrowLeft className="size-3" aria-hidden="true" />
              <span>Voltar ao caderno</span>
            </button>

            {selectedPostBlock ? (
              <span className="font-mono text-[10px] tracking-[0.18em] text-muted-foreground/80 uppercase">
                {selectedPostBlock.label}
              </span>
            ) : null}
          </div>

          <div className="px-6 pt-7 sm:px-7">
            <div className="flex flex-wrap items-center gap-x-2.5 gap-y-1 font-mono text-[10px] tracking-[0.16em] text-muted-foreground uppercase">
              <time>{selectedPost.date}</time>
              <span aria-hidden="true">·</span>
              <span>{selectedPost.tag}</span>
              <span aria-hidden="true">·</span>
              <span>{selectedPost.readingTime}</span>
            </div>

            <h1 className="mt-3 font-serif text-[25px] leading-[1.22] font-normal tracking-tight text-foreground">
              {selectedPost.title}
            </h1>

            <p className="mt-4 font-serif text-[16px] italic leading-[1.68] text-muted-foreground">
              {selectedPost.excerpt}
            </p>

            {selectedPost.imageSrc ? (
              <figure className="mt-6">
                <div className="relative aspect-[16/11] w-full overflow-hidden bg-surface">
                  <Image
                    src={selectedPost.imageSrc}
                    alt={selectedPost.imageAlt ?? selectedPost.title}
                    fill
                    sizes="(max-width: 1024px) 90vw, 30vw"
                    className="object-cover"
                  />
                </div>
                {selectedPost.imageCaption ? (
                  <figcaption className="mt-2 font-serif text-[13px] italic text-muted-foreground">
                    {selectedPost.imageCaption}
                  </figcaption>
                ) : null}
              </figure>
            ) : null}

            <div className="mt-6 space-y-4 font-serif text-[16.5px] leading-[1.82] text-foreground/90">
              {selectedPost.content.map((paragraph, index) => (
                <p key={index}>{paragraph}</p>
              ))}
            </div>

            {/* Diálogo editorial com obra do arquivo (sem preço ou apelo comercial) */}
            {relatedEntry ? (
              <div className="mt-9 border-t border-border/80 pt-5">
                <span className="block font-mono text-[10px] tracking-[0.18em] text-muted-foreground uppercase">
                  Em diálogo com este texto
                </span>

                <button
                  type="button"
                  onClick={() => onSelectArtwork(relatedEntry.artwork.id)}
                  className="group mt-3 flex w-full items-center gap-4 py-1 text-left cursor-pointer focus-visible:outline-none focus-visible:underline"
                >
                  <div className="relative h-16 w-12 shrink-0 overflow-hidden bg-surface">
                    <Image
                      src={relatedEntry.artwork.imageSrc}
                      alt={relatedEntry.artwork.imageAlt}
                      fill
                      sizes="48px"
                      className="object-cover transition-transform duration-500 group-hover:scale-[1.04]"
                    />
                  </div>

                  <div className="min-w-0 flex-1">
                    <p className="font-serif text-[17px] leading-snug text-foreground group-hover:underline underline-offset-4">
                      {relatedEntry.artwork.title}
                    </p>
                    <p className="mt-0.5 font-mono text-[10px] tracking-[0.14em] text-muted-foreground uppercase">
                      {relatedEntry.artwork.year} · {relatedEntry.artwork.dimensions}
                    </p>
                    <span className="mt-1.5 inline-flex items-center gap-1 font-mono text-[10px] tracking-[0.14em] text-foreground/80 uppercase">
                      <span>
                        {selectedPost.relatedArtworkPrompt ??
                          "Trazer para a exibição principal"}
                      </span>
                      <ArrowUpRight className="size-3" aria-hidden="true" />
                    </span>
                  </div>
                </button>
              </div>
            ) : null}
          </div>
        </article>
      ) : (
        /* FLUXO CONTÍNUO DO CADERNO: VÍDEO DE DESTAQUE + BLOCOS DE PUBLICAÇÕES */
        <div className="flex flex-col pb-12">
          <VideoHeader />

          <div className="px-6 sm:px-7">
            {blocks.map((block) => {
              const blockPosts = posts.filter(
                (post) => post.blockId === block.id
              );
              if (blockPosts.length === 0) return null;

              return (
                <section
                  key={block.id}
                  aria-labelledby={`feed-section-${block.id}`}
                  className="pt-7 first:pt-3 first:border-t first:border-border/80"
                >
                  {/* Rubrica discreta de seção editorial (sem barra de fundo) */}
                  <div className="mb-4 flex items-baseline justify-between border-b border-border/70 pb-2">
                    <h2
                      id={`feed-section-${block.id}`}
                      className="font-mono text-[10px] font-medium tracking-[0.22em] text-muted-foreground uppercase"
                    >
                      {block.label}
                    </h2>
                    <span className="font-serif text-xs italic text-muted-foreground/80">
                      {blockPosts.length}{" "}
                      {blockPosts.length === 1 ? "nota" : "notas"}
                    </span>
                  </div>

                  {/* Entradas do bloco */}
                  <div className="divide-y divide-border/60">
                    {blockPosts.map((post) => {
                      const linkedArtwork = post.relatedArtworkId
                        ? artworksById.get(post.relatedArtworkId)
                        : undefined;

                      return (
                        <article
                          key={post.id}
                          className="py-5 first:pt-1 last:pb-2"
                        >
                          <button
                            type="button"
                            onClick={() => handleOpenPost(post.id)}
                            className="group block w-full text-left cursor-pointer focus-visible:outline-none"
                          >
                            <div className="flex items-center gap-2 font-mono text-[10px] tracking-[0.16em] text-muted-foreground uppercase">
                              <time>{post.date}</time>
                              <span aria-hidden="true">·</span>
                              <span>{post.tag}</span>
                            </div>

                            {post.imageSrc ? (
                              <div className="relative mt-3 mb-3 aspect-[16/10] w-full overflow-hidden bg-surface">
                                <Image
                                  src={post.imageSrc}
                                  alt={post.imageAlt ?? post.title}
                                  fill
                                  sizes="(max-width: 1024px) 88vw, 28vw"
                                  className="object-cover transition-transform duration-700 ease-out group-hover:scale-[1.02]"
                                />
                              </div>
                            ) : null}

                            <h3 className="mt-2 font-serif text-[19.5px] leading-[1.3] font-normal text-foreground decoration-foreground/35 underline-offset-4 group-hover:underline">
                              {post.title}
                            </h3>

                            <p className="mt-2 font-serif text-[15px] leading-[1.68] text-muted-foreground">
                              {post.excerpt}
                            </p>
                          </button>

                          <div className="mt-3 flex flex-wrap items-center justify-between gap-2">
                            <button
                              type="button"
                              onClick={() => handleOpenPost(post.id)}
                              className="font-mono text-[10px] tracking-[0.16em] text-foreground/75 uppercase transition-colors hover:text-foreground cursor-pointer focus-visible:outline-none focus-visible:underline"
                            >
                              Continuar leitura ({post.readingTime})
                            </button>

                            {linkedArtwork ? (
                              <button
                                type="button"
                                onClick={() =>
                                  onSelectArtwork(linkedArtwork.artwork.id)
                                }
                                className="font-serif text-[13px] italic text-muted-foreground transition-colors hover:text-foreground cursor-pointer focus-visible:outline-none focus-visible:underline"
                              >
                                ver {linkedArtwork.artwork.title} →
                              </button>
                            ) : null}
                          </div>
                        </article>
                      );
                    })}
                  </div>
                </section>
              );
            })}

            {/* Colofão pessoal e silencioso */}
            <footer className="mt-8 border-t border-border/70 pt-5">
              <p className="font-serif text-[13.5px] italic leading-relaxed text-muted-foreground">
                Arquivo pessoal mantido no ateliê. Textos, fragmentos de
                pesquisa e pinturas em observação lenta.
              </p>
            </footer>
          </div>
        </div>
      )}
    </div>
  );
}
