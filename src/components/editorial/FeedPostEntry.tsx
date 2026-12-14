import * as React from "react";
import Link from "next/link";
import { ArrowUpRight } from "lucide-react";
import { ArtworkFrame, Badge } from "@/components/ui";
import { EditorialMeta } from "@/components/editorial/EditorialMeta";
import {
  POST_FORMAT_LABELS,
  type Post,
} from "@/domain/types/iskra";
import { formatEditorialDate } from "@/lib/formatters";
import { cn } from "@/lib/utils";

export interface FeedPostEntryProps {
  post: Post;
  isLead?: boolean;
}

/**
 * Renderiza cada publicação do feed editorial respeitando a natureza de seu formato.
 * Evita homogeneização em cartões idênticos.
 */
export function FeedPostEntry({ post, isLead = false }: FeedPostEntryProps) {
  const formatLabel = POST_FORMAT_LABELS[post.format];
  const formattedDate = formatEditorialDate(post.published_at);
  const readingLabel = `${post.reading_time_minutes} min`;
  const postHref = `/publicacoes/${post.slug}`;

  /* Formato: NOTA (publicação individual no feed com página própria, separada de editorial_notes) */
  if (post.format === "note") {
    return (
      <article
        data-post-format="note"
        className="border-l-2 border-charcoal bg-surface-elevated px-6 py-7 sm:px-8 sm:py-8"
      >
        <EditorialMeta
          format={formatLabel}
          category={post.category.name}
          date={formattedDate}
          readingTime={readingLabel}
        />

        <h2 className="mt-4 font-serif text-3xl leading-[1.15] text-charcoal sm:text-[2.1rem]">
          <Link
            href={postHref}
            className="decoration-stone underline-offset-4 hover:underline"
          >
            {post.title}
          </Link>
        </h2>

        <p className="mt-4 max-w-2xl font-sans text-base leading-[1.72] text-charcoal/85">
          {post.excerpt}
        </p>

        <div className="mt-5 flex flex-wrap items-center justify-between gap-3">
          <Link
            href={postHref}
            className="inline-flex items-center gap-1.5 font-tech text-[11px] font-medium tracking-[0.15em] text-charcoal uppercase transition-colors hover:text-oxide"
          >
            <span>Abrir nota completa</span>
            <ArrowUpRight className="size-3.5" aria-hidden="true" />
          </Link>

          {post.is_demo ? (
            <span className="font-tech text-[10px] tracking-[0.14em] text-muted-foreground uppercase">
              Demonstração
            </span>
          ) : null}
        </div>
      </article>
    );
  }

  /* Formato: ENSAIO VISUAL (narrativa conduzida por imagem ampla e legendas) */
  if (post.format === "visual_essay") {
    return (
      <article data-post-format="visual_essay" className="space-y-5">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <EditorialMeta
            format={formatLabel}
            category={post.category.name}
            date={formattedDate}
            readingTime={readingLabel}
          />
          {post.is_demo ? (
            <span className="font-tech text-[10px] tracking-[0.14em] text-muted-foreground uppercase">
              Demonstração
            </span>
          ) : null}
        </div>

        {post.cover_media ? (
          <Link href={postHref} className="block group">
            <ArtworkFrame
              src={post.cover_media.src}
              alt={post.cover_media.alt}
              aspect="wide"
              fit="cover"
              caption={post.cover_media.caption}
              credit={post.cover_media.credit}
            />
          </Link>
        ) : null}

        <div className="grid gap-4 sm:grid-cols-12 sm:items-baseline">
          <h2 className="font-serif text-3xl leading-[1.12] text-charcoal sm:col-span-7 sm:text-4xl">
            <Link
              href={postHref}
              className="decoration-stone underline-offset-4 hover:underline"
            >
              {post.title}
            </Link>
          </h2>
          <div className="space-y-3 sm:col-span-5">
            <p className="font-sans text-sm leading-relaxed text-muted-foreground">
              {post.excerpt}
            </p>
            <Link
              href={postHref}
              className="inline-flex items-center gap-1.5 font-tech text-[11px] font-medium tracking-[0.15em] text-oxide uppercase transition-colors hover:text-charcoal"
            >
              <span>Ver ensaio completo</span>
              <ArrowUpRight className="size-3.5" aria-hidden="true" />
            </Link>
          </div>
        </div>
      </article>
    );
  }

  /* Formato: ENTREVISTA (destaca voz/trecho dialógico) */
  if (post.format === "interview") {
    const firstQuote = post.blocks.find((b) => b.block_type === "quote");

    return (
      <article
        data-post-format="interview"
        className="border-y border-stone/50 py-8 space-y-5"
      >
        <div className="flex flex-wrap items-center justify-between gap-3">
          <EditorialMeta
            format={formatLabel}
            category={post.category.name}
            author={post.author.name}
            date={formattedDate}
          />
          {post.is_demo ? (
            <span className="font-tech text-[10px] tracking-[0.14em] text-muted-foreground uppercase">
              Roteiro demonstrativo
            </span>
          ) : null}
        </div>

        <h2 className="font-serif text-3xl leading-[1.12] text-charcoal sm:text-4xl">
          <Link
            href={postHref}
            className="decoration-stone underline-offset-4 hover:underline"
          >
            {post.title}
          </Link>
        </h2>

        {firstQuote?.content_text ? (
          <blockquote className="border-l-2 border-oxide pl-5 font-serif text-2xl italic leading-snug text-charcoal/90">
            “{firstQuote.content_text}”
          </blockquote>
        ) : null}

        <p className="max-w-2xl font-sans text-base leading-relaxed text-muted-foreground">
          {post.excerpt}
        </p>

        <Link
          href={postHref}
          className="inline-flex items-center gap-1.5 font-tech text-[11px] font-medium tracking-[0.15em] text-charcoal uppercase transition-colors hover:text-oxide"
        >
          <span>Ler conversa na íntegra</span>
          <ArrowUpRight className="size-3.5" aria-hidden="true" />
        </Link>
      </article>
    );
  }

  /* Formato: PROCESSO ou PUBLICAÇÃO COMERCIAL (composição assimétrica imagem + contexto lado a lado) */
  if (post.format === "process" || post.format === "commercial") {
    return (
      <article
        data-post-format={post.format}
        className="grid gap-6 sm:grid-cols-12 sm:items-start sm:gap-8"
      >
        {post.cover_media ? (
          <div className="sm:col-span-5">
            <Link href={postHref} className="block">
              <ArtworkFrame
                src={post.cover_media.src}
                alt={post.cover_media.alt}
                aspect="portrait"
                fit="contain"
              />
            </Link>
          </div>
        ) : null}

        <div
          className={cn(
            "space-y-4",
            post.cover_media ? "sm:col-span-7" : "sm:col-span-12"
          )}
        >
          <div className="flex flex-wrap items-center justify-between gap-2">
            <EditorialMeta
              format={formatLabel}
              category={post.category.name}
              date={formattedDate}
              readingTime={readingLabel}
            />
          </div>

          <h2 className="font-serif text-3xl leading-[1.12] text-charcoal sm:text-[2.25rem]">
            <Link
              href={postHref}
              className="decoration-stone underline-offset-4 hover:underline"
            >
              {post.title}
            </Link>
          </h2>

          <p className="font-sans text-base leading-[1.7] text-muted-foreground">
            {post.excerpt}
          </p>

          <div className="flex flex-wrap items-center gap-5 pt-1">
            <Link
              href={postHref}
              className="inline-flex items-center gap-1.5 font-tech text-[11px] font-medium tracking-[0.15em] text-charcoal uppercase transition-colors hover:text-oxide"
            >
              <span>
                {post.format === "commercial"
                  ? "Ler contexto da edição"
                  : "Acompanhar processo"}
              </span>
              <ArrowUpRight className="size-3.5" aria-hidden="true" />
            </Link>

            {post.related_artwork_slugs[0] ? (
              <Link
                href={`/galeria/${post.related_artwork_slugs[0]}`}
                className="font-serif text-base italic text-oxide underline-offset-4 hover:underline"
              >
                Ver obra na galeria →
              </Link>
            ) : null}
          </div>
        </div>
      </article>
    );
  }

  /* Formatos: ARTIGO (destaque principal), DESCOBERTA e REFERÊNCIA */
  return (
    <article data-post-format={post.format} className="space-y-5">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <EditorialMeta
          format={formatLabel}
          category={post.category.name}
          author={post.author.name}
          date={formattedDate}
          readingTime={readingLabel}
        />
        {post.is_demo ? (
          <Badge variant="subtle">Demo</Badge>
        ) : null}
      </div>

      <h2
        className={cn(
          "font-serif text-charcoal leading-[1.08]",
          isLead ? "type-display" : "type-post-title"
        )}
      >
        <Link
          href={postHref}
          className="decoration-stone underline-offset-4 hover:underline"
        >
          {post.title}
        </Link>
      </h2>

      {post.subtitle ? (
        <p className="type-subtitle max-w-2xl text-muted-foreground">
          {post.subtitle}
        </p>
      ) : null}

      {post.cover_media ? (
        <Link href={postHref} className="block pt-1">
          <ArtworkFrame
            src={post.cover_media.src}
            alt={post.cover_media.alt}
            aspect={post.cover_aspect ?? "landscape"}
            fit="contain"
            priority={isLead}
            caption={post.cover_media.caption}
            credit={post.cover_media.credit}
          />
        </Link>
      ) : null}

      <p className="max-w-2xl font-sans text-base leading-[1.75] text-charcoal/88">
        {post.excerpt}
      </p>

      <div className="flex flex-wrap items-center justify-between gap-4 pt-1">
        <Link
          href={postHref}
          className="inline-flex items-center gap-1.5 font-tech text-[11px] font-medium tracking-[0.15em] text-charcoal uppercase transition-colors hover:text-oxide"
        >
          <span>Continuar leitura</span>
          <ArrowUpRight className="size-3.5" aria-hidden="true" />
        </Link>

        <div className="flex flex-wrap gap-2">
          {post.tags.slice(0, 3).map((tag) => (
            <Link
              key={tag.id}
              href={`/explorar?tag=${tag.slug}`}
              className="font-tech text-[10px] tracking-[0.14em] text-muted-foreground uppercase transition-colors hover:text-charcoal"
            >
              #{tag.name}
            </Link>
          ))}
        </div>
      </div>
    </article>
  );
}
