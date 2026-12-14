import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowLeft, ArrowUpRight } from "lucide-react";
import { SiteShell } from "@/components/layout";
import { ArtworkFrame, Badge, Container, Divider } from "@/components/ui";
import { EditorialMeta } from "@/components/editorial/EditorialMeta";
import { PostBlocksRenderer } from "@/components/editorial/PostBlocksRenderer";
import { ShareButton } from "@/components/editorial/ShareButton";
import { POST_FORMAT_LABELS, type Artwork } from "@/domain/types/iskra";
import { formatEditorialDate } from "@/lib/formatters";
import { editorialService } from "@/services/editorial.service";
import { galleryService } from "@/services/gallery.service";

interface PublicationPageProps {
  params: Promise<{ slug: string }>;
}

export function generateStaticParams() {
  return editorialService.getAllPostSlugs().map((slug) => ({ slug }));
}

export async function generateMetadata({
  params,
}: PublicationPageProps): Promise<Metadata> {
  const { slug } = await params;
  const detail = editorialService.getPostDetail(slug);
  if (!detail) {
    return { title: "Publicação não encontrada" };
  }

  return {
    title: detail.post.title,
    description: detail.post.excerpt,
  };
}

export default async function PublicationPage({ params }: PublicationPageProps) {
  const { slug } = await params;
  const detail = editorialService.getPostDetail(slug);

  if (!detail) {
    notFound();
  }

  const {
    post,
    relatedPosts,
    relatedArtists,
    relatedProjects,
    relatedArtworks,
  } = detail;

  const catalog = galleryService.getCatalog();
  const artworksBySlug: Record<string, Artwork> = {};
  for (const artwork of catalog.artworks) {
    artworksBySlug[artwork.slug] = artwork;
  }

  const isVisualEssay = post.format === "visual_essay";
  const isNote = post.format === "note";

  return (
    <SiteShell>
      <article className="py-10 sm:py-14 lg:py-16">
        <Container width={isVisualEssay ? "default" : "reading"}>
          {/* Retorno discreto ao feed */}
          <div className="mb-8 flex flex-wrap items-center justify-between gap-4">
            <Link
              href="/"
              className="inline-flex items-center gap-2 font-tech text-[11px] font-medium tracking-[0.15em] text-muted-foreground uppercase transition-colors hover:text-charcoal"
            >
              <ArrowLeft className="size-3.5" aria-hidden="true" />
              <span>Voltar ao feed</span>
            </Link>

            <ShareButton title={post.title} />
          </div>

          {/* Cabeçalho adaptado ao formato editorial */}
          <header
            className={
              isNote
                ? "border-l-2 border-charcoal bg-surface-elevated p-6 sm:p-8"
                : "space-y-5"
            }
          >
            <div className="flex flex-wrap items-center gap-3">
              <EditorialMeta
                format={POST_FORMAT_LABELS[post.format]}
                category={post.category.name}
                author={post.author.name}
                date={formatEditorialDate(post.published_at)}
                readingTime={`${post.reading_time_minutes} min`}
              />
              {post.is_demo ? (
                <Badge variant="default">Conteúdo demonstrativo</Badge>
              ) : null}
            </div>

            <h1 className="type-display mt-3 text-charcoal">{post.title}</h1>

            {post.subtitle ? (
              <p className="type-subtitle max-w-2xl text-muted-foreground">
                {post.subtitle}
              </p>
            ) : null}
          </header>

          {/* Capa editorial (quando não duplicada diretamente nos blocos de ensaio visual) */}
          {post.cover_media && !isVisualEssay ? (
            <div className="mt-10">
              <ArtworkFrame
                src={post.cover_media.src}
                alt={post.cover_media.alt}
                aspect={post.cover_aspect ?? "landscape"}
                fit="contain"
                priority
                caption={post.cover_media.caption}
                credit={post.cover_media.credit}
              />
            </div>
          ) : null}

          <Divider className="my-10" />

          {/* Corpo estruturado em blocos tipados */}
          <PostBlocksRenderer
            blocks={post.blocks}
            artworksBySlug={artworksBySlug}
          />

          {/* Tags e créditos */}
          <footer className="mt-12 space-y-6 border-t border-stone/55 pt-8">
            <div className="flex flex-wrap items-center justify-between gap-4">
              <div className="flex flex-wrap gap-2">
                {post.tags.map((tag) => (
                  <Link
                    key={tag.id}
                    href={`/explorar?tag=${tag.slug}`}
                    className="border border-stone/60 px-3 py-1 font-tech text-[10px] tracking-[0.14em] text-muted-foreground uppercase transition-colors hover:border-charcoal hover:text-charcoal"
                  >
                    #{tag.name}
                  </Link>
                ))}
              </div>

              <span className="font-tech text-[11px] tracking-[0.12em] text-muted-foreground uppercase">
                Por {post.author.name} · {post.author.role_title}
              </span>
            </div>

            {/* Interligações culturais (Artistas, Projetos, Obras) */}
            {relatedArtists.length > 0 ||
            relatedProjects.length > 0 ||
            relatedArtworks.length > 0 ? (
              <div className="grid gap-6 border-t border-stone/45 pt-8 sm:grid-cols-3">
                {relatedArtists.length > 0 ? (
                  <div className="space-y-2">
                    <p className="type-meta text-oxide">Artistas relacionados</p>
                    <ul className="space-y-2">
                      {relatedArtists.map((artist) => (
                        <li key={artist.id}>
                          <Link
                            href={`/artistas/${artist.slug}`}
                            className="font-serif text-xl text-charcoal underline-offset-4 hover:underline"
                          >
                            {artist.name}
                          </Link>
                        </li>
                      ))}
                    </ul>
                  </div>
                ) : null}

                {relatedProjects.length > 0 ? (
                  <div className="space-y-2">
                    <p className="type-meta text-oxide">Projetos relacionados</p>
                    <ul className="space-y-2">
                      {relatedProjects.map((project) => (
                        <li key={project.id}>
                          <Link
                            href={`/projetos/${project.slug}`}
                            className="font-serif text-xl text-charcoal underline-offset-4 hover:underline"
                          >
                            {project.title}
                          </Link>
                        </li>
                      ))}
                    </ul>
                  </div>
                ) : null}

                {relatedArtworks.length > 0 ? (
                  <div className="space-y-2">
                    <p className="type-meta text-oxide">Obras na galeria</p>
                    <ul className="space-y-2">
                      {relatedArtworks.map((artwork) => (
                        <li key={artwork.id}>
                          <Link
                            href={`/galeria/${artwork.slug}`}
                            className="font-serif text-xl text-charcoal underline-offset-4 hover:underline"
                          >
                            {artwork.title}
                          </Link>
                        </li>
                      ))}
                    </ul>
                  </div>
                ) : null}
              </div>
            ) : null}

            {/* Comentários — somente quando habilitados para esta publicação */}
            {post.comments_enabled ? (
              <section
                aria-labelledby="comments-section-heading"
                className="border border-stone/55 bg-surface-elevated p-6"
              >
                <h2
                  id="comments-section-heading"
                  className="font-serif text-2xl text-charcoal"
                >
                  Conversa &amp; Comentários
                </h2>
                <p className="mt-2 font-sans text-sm leading-relaxed text-muted-foreground">
                  Os comentários estão habilitados editorialmente para esta
                  publicação. O envio com validação e fila obrigatória de
                  moderação será ativado na Etapa 6.
                </p>
              </section>
            ) : null}
          </footer>
        </Container>

        {/* Publicações relacionadas */}
        {relatedPosts.length > 0 ? (
          <Container className="mt-16 border-t border-stone/55 pt-12">
            <Divider label="Continuar explorando" className="mb-8" />
            <div className="grid gap-8 md:grid-cols-2">
              {relatedPosts.map((related) => (
                <article
                  key={related.id}
                  className="space-y-3 border border-stone/50 bg-surface-elevated p-6"
                >
                  <EditorialMeta
                    format={POST_FORMAT_LABELS[related.format]}
                    date={formatEditorialDate(related.published_at)}
                  />
                  <h3 className="font-serif text-2xl leading-snug text-charcoal">
                    <Link
                      href={`/publicacoes/${related.slug}`}
                      className="underline-offset-4 hover:underline"
                    >
                      {related.title}
                    </Link>
                  </h3>
                  <p className="font-sans text-sm leading-relaxed text-muted-foreground">
                    {related.excerpt}
                  </p>
                  <Link
                    href={`/publicacoes/${related.slug}`}
                    className="inline-flex items-center gap-1 font-tech text-[11px] tracking-[0.14em] text-oxide uppercase"
                  >
                    <span>Ler publicação</span>
                    <ArrowUpRight className="size-3.5" aria-hidden="true" />
                  </Link>
                </article>
              ))}
            </div>
          </Container>
        ) : null}
      </article>
    </SiteShell>
  );
}
