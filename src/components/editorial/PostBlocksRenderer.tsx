import * as React from "react";
import Link from "next/link";
import { ArrowUpRight } from "lucide-react";
import { ArtworkFrame, Divider } from "@/components/ui";
import { EditorialQuote } from "@/components/editorial/EditorialQuote";
import type { Artwork, PostBlock } from "@/domain/types/iskra";
import { cn } from "@/lib/utils";

export interface PostBlocksRendererProps {
  blocks: readonly PostBlock[];
  artworksBySlug: Readonly<Record<string, Artwork>>;
}

export function PostBlocksRenderer({
  blocks,
  artworksBySlug,
}: PostBlocksRendererProps) {
  const ordered = [...blocks].sort((a, b) => a.position - b.position);

  return (
    <div className="space-y-8">
      {ordered.map((block) => {
        if (block.block_type === "paragraph" && block.content_text) {
          return (
            <p
              key={block.id}
              className="type-editorial-body max-w-[var(--iskra-reading-measure)] text-charcoal/92"
            >
              {block.content_text}
            </p>
          );
        }

        if (block.block_type === "heading" && block.content_text) {
          return (
            <h2
              key={block.id}
              className="max-w-[var(--iskra-reading-measure)] pt-4 font-serif text-3xl leading-[1.15] text-charcoal sm:text-4xl"
            >
              {block.content_text}
            </h2>
          );
        }

        if (block.block_type === "quote" && block.content_text) {
          return (
            <EditorialQuote
              key={block.id}
              quote={block.content_text}
              attribution={block.secondary_text}
              className={cn(
                "my-6",
                block.layout_variant === "wide"
                  ? "max-w-3xl"
                  : "max-w-[var(--iskra-reading-measure)]"
              )}
            />
          );
        }

        if (block.block_type === "image" && block.media) {
          return (
            <div
              key={block.id}
              className={cn(
                block.layout_variant === "wide" ? "w-full" : "max-w-3xl"
              )}
            >
              <ArtworkFrame
                src={block.media.src}
                alt={block.media.alt}
                aspect="landscape"
                fit="contain"
                caption={block.caption ?? block.media.caption}
                credit={block.credit ?? block.media.credit}
              />
            </div>
          );
        }

        if (
          block.block_type === "gallery" &&
          block.gallery_media &&
          block.gallery_media.length > 0
        ) {
          return (
            <figure key={block.id} className="space-y-4">
              <div className="grid gap-6 sm:grid-cols-2">
                {block.gallery_media.map((media) => (
                  <ArtworkFrame
                    key={media.id}
                    src={media.src}
                    alt={media.alt}
                    aspect="portrait"
                    fit="contain"
                    caption={media.caption}
                  />
                ))}
              </div>
              {block.caption ? (
                <figcaption className="type-caption">{block.caption}</figcaption>
              ) : null}
            </figure>
          );
        }

        if (block.block_type === "video_embed" && block.media) {
          return (
            <figure key={block.id} className="max-w-3xl space-y-3">
              <div className="relative aspect-[16/10] w-full overflow-hidden border border-stone/50 bg-surface">
                <video
                  src={block.media.src}
                  controls
                  muted
                  playsInline
                  preload="metadata"
                  aria-label={block.media.alt}
                  className="h-full w-full object-cover"
                />
              </div>
              {block.caption ?? block.media.caption ? (
                <figcaption className="type-caption">
                  {block.caption ?? block.media.caption}
                </figcaption>
              ) : null}
            </figure>
          );
        }

        if (block.block_type === "interview_qa" && block.content_text) {
          return (
            <div
              key={block.id}
              className="max-w-[var(--iskra-reading-measure)] space-y-3 border-t border-stone/45 pt-6"
            >
              <p className="font-tech text-xs font-medium tracking-[0.12em] text-oxide uppercase">
                Pergunta
              </p>
              <p className="font-serif text-2xl leading-snug text-charcoal">
                {block.content_text}
              </p>
              {block.secondary_text ? (
                <p className="type-editorial-body pt-1 text-charcoal/90">
                  {block.secondary_text}
                </p>
              ) : null}
            </div>
          );
        }

        if (block.block_type === "reference_link" && block.external_url) {
          const isInternal = block.external_url.startsWith("/");
          return (
            <div
              key={block.id}
              className="max-w-[var(--iskra-reading-measure)] border border-stone/60 bg-surface-elevated p-5"
            >
              <span className="type-meta text-muted-foreground">
                Referência conectada
              </span>
              <div className="mt-2">
                {isInternal ? (
                  <Link
                    href={block.external_url}
                    className="inline-flex items-center gap-1.5 font-serif text-2xl text-charcoal underline decoration-stone underline-offset-4 hover:text-oxide"
                  >
                    <span>{block.content_text ?? block.external_url}</span>
                    <ArrowUpRight className="size-4" aria-hidden="true" />
                  </Link>
                ) : (
                  <a
                    href={block.external_url}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="inline-flex items-center gap-1.5 font-serif text-2xl text-charcoal underline decoration-stone underline-offset-4 hover:text-oxide"
                  >
                    <span>{block.content_text ?? block.external_url}</span>
                    <ArrowUpRight className="size-4" aria-hidden="true" />
                  </a>
                )}
              </div>
              {block.secondary_text ? (
                <p className="mt-2 font-sans text-sm text-muted-foreground">
                  {block.secondary_text}
                </p>
              ) : null}
            </div>
          );
        }

        if (block.block_type === "artwork_callout" && block.artwork_slug) {
          const artwork = artworksBySlug[block.artwork_slug];
          if (!artwork) return null;

          return (
            <div
              key={block.id}
              className="max-w-3xl border border-stone/60 bg-surface-elevated p-5 sm:p-6"
            >
              <div className="grid gap-5 sm:grid-cols-12 sm:items-center">
                <div className="sm:col-span-4">
                  <ArtworkFrame
                    src={artwork.primary_media.src}
                    alt={artwork.primary_media.alt}
                    aspect="portrait"
                    fit="contain"
                    sizes="(max-width: 640px) 80vw, 220px"
                  />
                </div>
                <div className="space-y-2.5 sm:col-span-8">
                  <span className="type-meta text-oxide">
                    Em diálogo com a Galeria
                  </span>
                  <h3 className="font-serif text-2xl text-charcoal">
                    {artwork.title}
                  </h3>
                  <p className="font-tech text-[11px] tracking-[0.12em] text-muted-foreground uppercase">
                    {artwork.year} · {artwork.technique}
                  </p>
                  {block.content_text ? (
                    <p className="font-sans text-sm leading-relaxed text-muted-foreground">
                      {block.content_text}
                    </p>
                  ) : null}
                  <Link
                    href={`/galeria/${artwork.slug}`}
                    className="inline-flex items-center gap-1.5 pt-1 font-tech text-[11px] font-medium tracking-[0.15em] text-charcoal uppercase transition-colors hover:text-oxide"
                  >
                    <span>Ver obra e contexto</span>
                    <ArrowUpRight className="size-3.5" aria-hidden="true" />
                  </Link>
                </div>
              </div>
            </div>
          );
        }

        if (block.block_type === "divider") {
          return <Divider key={block.id} className="my-6 max-w-2xl" />;
        }

        return null;
      })}
    </div>
  );
}
