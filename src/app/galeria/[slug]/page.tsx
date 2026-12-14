import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowLeft, ArrowUpRight } from "lucide-react";
import { SiteShell } from "@/components/layout";
import { ArtworkFrame, Badge, Container, Divider } from "@/components/ui";
import { EditorialMeta } from "@/components/editorial";
import { ArtworkDetailClient } from "@/components/gallery/ArtworkDetailClient";
import { POST_FORMAT_LABELS } from "@/domain/types/iskra";
import { formatEditorialDate } from "@/lib/formatters";
import { galleryService } from "@/services/gallery.service";

interface ArtworkPageProps {
  params: Promise<{ slug: string }>;
}

export function generateStaticParams() {
  return galleryService.getAllArtworkSlugs().map((slug) => ({ slug }));
}

export async function generateMetadata({
  params,
}: ArtworkPageProps): Promise<Metadata> {
  const { slug } = await params;
  const detail = galleryService.getArtworkDetail(slug);
  if (!detail) return { title: "Obra não encontrada" };

  return {
    title: `${detail.artwork.title} — Galeria`,
    description: detail.artwork.subtitle,
  };
}

export default async function ArtworkDetailPage({ params }: ArtworkPageProps) {
  const { slug } = await params;
  const detail = galleryService.getArtworkDetail(slug);
  if (!detail) notFound();

  const { artwork, collection, relatedArtworks, relatedPosts } = detail;

  return (
    <SiteShell>
      <div className="py-10 sm:py-14 lg:py-16">
        <Container className="space-y-16">
          <div>
            <Link
              href="/galeria"
              className="inline-flex items-center gap-2 font-tech text-[11px] font-medium tracking-[0.15em] text-muted-foreground uppercase transition-colors hover:text-charcoal"
            >
              <ArrowLeft className="size-3.5" aria-hidden="true" />
              <span>Voltar à galeria</span>
            </Link>
          </div>

          {/* DIMENSÃO A — A OBRA (Apresentação técnica, variantes, ampliação e disponibilidade) */}
          <ArtworkDetailClient artwork={artwork} collection={collection} />

          {/* DIMENSÃO B — O CONTEXTO (Apresentação editorial completa da obra) */}
          <section
            aria-labelledby="artwork-context-heading"
            data-artwork-dimension="the-context"
            className="border-t border-stone/60 pt-14 space-y-10"
          >
            <div className="space-y-3">
              <Badge variant="default">Dimensão B · O Contexto</Badge>
              <h2
                id="artwork-context-heading"
                className="type-post-title text-charcoal"
              >
                História, processo e intenção artística
              </h2>
            </div>

            <div className="grid gap-10 lg:grid-cols-12">
              <div className="space-y-8 lg:col-span-7">
                <div className="space-y-2">
                  <h3 className="type-meta text-oxide">História da obra</h3>
                  <p className="type-editorial-body text-charcoal/92">
                    {artwork.context.story}
                  </p>
                </div>

                <div className="space-y-2">
                  <h3 className="type-meta text-oxide">Processo criativo</h3>
                  <p className="type-editorial-body text-charcoal/92">
                    {artwork.context.creative_process}
                  </p>
                </div>

                <div className="space-y-2">
                  <h3 className="type-meta text-oxide">Intenção artística</h3>
                  <p className="type-editorial-body text-charcoal/92">
                    {artwork.context.artistic_intention}
                  </p>
                </div>
              </div>

              <div className="space-y-6 border-t border-stone/45 pt-6 lg:col-span-5 lg:border-t-0 lg:border-l lg:pt-0 lg:pl-8">
                <div className="space-y-2">
                  <h3 className="type-meta text-muted-foreground">Inspiração</h3>
                  <p className="font-sans text-sm leading-relaxed text-charcoal/88">
                    {artwork.context.inspiration}
                  </p>
                </div>

                <Divider />

                <div className="space-y-2">
                  <h3 className="type-meta text-muted-foreground">
                    Referências e diálogo
                  </h3>
                  <p className="font-sans text-sm leading-relaxed text-charcoal/88">
                    {artwork.context.references_note}
                  </p>
                </div>

                {artwork.context.personal_notes ? (
                  <>
                    <Divider />
                    <div className="space-y-2">
                      <h3 className="type-meta text-muted-foreground">
                        Observações pessoais
                      </h3>
                      <p className="font-serif text-lg italic leading-relaxed text-charcoal/90">
                        {artwork.context.personal_notes}
                      </p>
                    </div>
                  </>
                ) : null}
              </div>
            </div>
          </section>

          {/* Publicações relacionadas a esta obra */}
          {relatedPosts.length > 0 ? (
            <section className="space-y-6">
              <Divider label="Publicações em diálogo com esta obra" />
              <div className="grid gap-6 md:grid-cols-2">
                {relatedPosts.map((post) => (
                  <article
                    key={post.id}
                    className="border border-stone/50 bg-surface-elevated p-6 space-y-2.5"
                  >
                    <EditorialMeta
                      format={POST_FORMAT_LABELS[post.format]}
                      date={formatEditorialDate(post.published_at)}
                    />
                    <h3 className="font-serif text-2xl text-charcoal">
                      <Link
                        href={`/publicacoes/${post.slug}`}
                        className="underline-offset-4 hover:underline"
                      >
                        {post.title}
                      </Link>
                    </h3>
                    <p className="font-sans text-sm text-muted-foreground">
                      {post.excerpt}
                    </p>
                    <Link
                      href={`/publicacoes/${post.slug}`}
                      className="inline-flex items-center gap-1 font-tech text-[11px] tracking-[0.14em] text-oxide uppercase"
                    >
                      <span>Ler publicação</span>
                      <ArrowUpRight className="size-3.5" aria-hidden="true" />
                    </Link>
                  </article>
                ))}
              </div>
            </section>
          ) : null}

          {/* Outras obras relacionadas */}
          {relatedArtworks.length > 0 ? (
            <section className="space-y-6">
              <Divider label="Outras obras relacionadas" />
              <div className="grid gap-8 sm:grid-cols-2">
                {relatedArtworks.map((related) => (
                  <article key={related.id} className="space-y-3">
                    <Link href={`/galeria/${related.slug}`} className="block">
                      <ArtworkFrame
                        src={related.primary_media.src}
                        alt={related.primary_media.alt}
                        aspect="landscape"
                        fit="contain"
                      />
                    </Link>
                    <h3 className="font-serif text-2xl text-charcoal">
                      <Link
                        href={`/galeria/${related.slug}`}
                        className="underline-offset-4 hover:underline"
                      >
                        {related.title}
                      </Link>
                    </h3>
                    <p className="font-sans text-sm text-muted-foreground">
                      {related.subtitle}
                    </p>
                  </article>
                ))}
              </div>
            </section>
          ) : null}
        </Container>
      </div>
    </SiteShell>
  );
}
