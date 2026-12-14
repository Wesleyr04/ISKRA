import * as React from "react";
import Link from "next/link";
import { ArrowUpRight } from "lucide-react";
import { ArtworkFrame } from "@/components/ui";
import { EditorialMeta } from "@/components/editorial/EditorialMeta";
import { POST_FORMAT_LABELS, type Post } from "@/domain/types/iskra";
import { formatEditorialDate } from "@/lib/formatters";
import { cn } from "@/lib/utils";

export interface FeedPostEntryProps {
  post: Post;
  isLead?: boolean;
}

/**
 * Renderiza cada publicação do feed editorial respeitando a natureza de seu formato,
 * com contraste nítido da paleta ISKRA e sem ruído de micro-labels repetitivas.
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
        className="border-l-[3px] border-oxide bg-surface px-6 py-7 sm:px-8 sm:py-9"
      >
        <EditorialMeta
          format={formatLabel}
          date={formattedDate}
          readingTime={readingLabel}
        />

        <h2 className="mt-4 font-serif text-3xl leading-[1.12] text-charcoal sm:text-[2.2rem]">
          <Link
            href={postHref}
            className="decoration-oxide/50 underline-offset-4 hover:text-oxide hover:underline"
          >
            {post.title}
          </Link>
        </h2>

        <p className="mt-4 max-w-2xl font-sans text-base leading-[1.72] text-charcoal/88">
          {post.excerpt}
        </p>

        <Link
          href={postHref}
          className="mt-5 inline-flex items-center gap-1.5 font-tech text-[11px] font-medium tracking-[0.14em] text-oxide uppercase transition-colors hover:text-charcoal"
        >
          <span>Abrir nota</span>
          <ArrowUpRight className="size-3.5" aria-hidden="true" />
        </Link>
      </article>
    );
  }

  /* Formato: ENSAIO VISUAL (narrativa conduzida por imagem ampla e legendas) */
  if (post.format === "visual_essay") {
    return (
      <article data-post-format="visual_essay" className="space-y-5">
        <EditorialMeta
          format={formatLabel}
          category={post.category.name}
          date={formattedDate}
        />

        {post.cover_media ? (
          <Link href={postHref} className="block">
            <ArtworkFrame
              src={post.cover_media.src}
              alt={post.cover_media.alt}
              aspect="wide"
              fit="cover"
              caption={post.cover_media.caption}
            />
          </Link>
        ) : null}

        <div className="grid gap-4 pt-1 sm:grid-cols-12 sm:items-baseline">
          <h2 className="font-serif text-3xl leading-[1.1] text-charcoal sm:col-span-7 sm:text-4xl">
            <Link
              href={postHref}
              className="decoration-oxide/50 underline-offset-4 hover:text-oxide hover:underline"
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
              className="inline-flex items-center gap-1.5 font-tech text-[11px] font-medium tracking-[0.14em] text-oxide uppercase transition-colors hover:text-charcoal"
            >
              <span>Ver ensaio</span>
              <ArrowUpRight className="size-3.5" aria-hidden="true" />
            </Link>
          </div>
        </div>
      </article>
    );
  }

  /* Formato: ENTREVISTA (destaca voz/trecho dialógico sobre superfície Carvão) */
  if (post.format === "interview") {
    const firstQuote = post.blocks.find((b) => b.block_type === "quote");

    return (
      <article
        data-post-format="interview"
        className="bg-charcoal px-6 py-8 text-paper sm:px-9 sm:py-10 space-y-5"
      >
        <div className="flex flex-wrap items-center gap-3 font-tech text-[11px] font-medium tracking-[0.14em] uppercase">
          <span className="bg-spark px-2.5 py-1 text-charcoal">
            {formatLabel}
          </span>
          <span className="text-paper/70">
            {post.category.name} · {formattedDate}
          </span>
        </div>

        <h2 className="font-serif text-3xl leading-[1.1] text-paper sm:text-4xl">
          <Link
            href={postHref}
            className="decoration-spark underline-offset-4 hover:text-spark hover:underline"
          >
            {post.title}
          </Link>
        </h2>

        {firstQuote?.content_text ? (
          <blockquote className="border-l-2 border-spark pl-5 font-serif text-2xl italic leading-snug text-paper/95">
            “{firstQuote.content_text}”
          </blockquote>
        ) : null}

        <p className="max-w-2xl font-sans text-sm leading-relaxed text-paper/75">
          {post.excerpt}
        </p>

        <Link
          href={postHref}
          className="inline-flex items-center gap-1.5 font-tech text-[11px] font-medium tracking-[0.14em] text-spark uppercase transition-colors hover:text-paper"
        >
          <span>Ler conversa</span>
          <ArrowUpRight className="size-3.5" aria-hidden="true" />
        </Link>
      </article>
    );
  }

  /* Formato: PROCESSO ou PUBLICAÇÃO COMERCIAL (composição assimétrica imagem + contexto) */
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
          <EditorialMeta
            format={formatLabel}
            category={post.category.name}
            date={formattedDate}
          />

          <h2 className="font-serif text-3xl leading-[1.1] text-charcoal sm:text-[2.3rem]">
            <Link
              href={postHref}
              className="decoration-oxide/50 underline-offset-4 hover:text-oxide hover:underline"
            >
              {post.title}
            </Link>
          </h2>

          <p className="font-sans text-base leading-[1.7] text-muted-foreground">
            {post.excerpt}
          </p>

          <div className="flex flex-wrap items-center gap-6 pt-1">
            <Link
              href={postHref}
              className="inline-flex items-center gap-1.5 font-tech text-[11px] font-medium tracking-[0.14em] text-charcoal uppercase transition-colors hover:text-oxide"
            >
              <span>
                {post.format === "commercial"
                  ? "Ler sobre a edição"
                  : "Acompanhar processo"}
              </span>
              <ArrowUpRight className="size-3.5" aria-hidden="true" />
            </Link>

            {post.related_artwork_slugs[0] ? (
              <Link
                href={`/galeria/${post.related_artwork_slugs[0]}`}
                className="font-serif text-lg italic text-oxide underline-offset-4 hover:underline"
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
      <EditorialMeta
        format={formatLabel}
        category={post.category.name}
        date={formattedDate}
        readingTime={readingLabel}
      />

      <h2
        className={cn(
          "font-serif text-charcoal leading-[1.06]",
          isLead ? "type-display" : "type-post-title"
        )}
      >
        <Link
          href={postHref}
          className="decoration-oxide/50 underline-offset-4 hover:text-oxide hover:underline"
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
          />
        </Link>
      ) : null}

      <p className="max-w-2xl font-sans text-base leading-[1.75] text-charcoal/90">
        {post.excerpt}
      </p>

      <div className="flex flex-wrap items-center justify-between gap-4 pt-1">
        <Link
          href={postHref}
          className="inline-flex items-center gap-1.5 font-tech text-[11px] font-medium tracking-[0.14em] text-oxide uppercase transition-colors hover:text-charcoal"
        >
          <span>Continuar leitura</span>
          <ArrowUpRight className="size-3.5" aria-hidden="true" />
        </Link>

        <div className="flex flex-wrap gap-3">
          {post.tags.slice(0, 3).map((tag) => (
            <Link
              key={tag.id}
              href={`/explorar?tag=${tag.slug}`}
              className="font-tech text-[10px] tracking-[0.13em] text-muted-foreground uppercase transition-colors hover:text-charcoal"
            >
              #{tag.name}
            </Link>
          ))}
        </div>
      </div>
    </article>
  );
}
