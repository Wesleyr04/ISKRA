import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowLeft, ArrowUpRight } from "lucide-react";
import { SiteShell } from "@/components/layout";
import { ArtworkFrame, Badge, Container, Divider } from "@/components/ui";
import { EditorialMeta, EditorialProse } from "@/components/editorial";
import { POST_FORMAT_LABELS } from "@/domain/types/iskra";
import { formatEditorialDate } from "@/lib/formatters";
import { editorialService } from "@/services/editorial.service";

interface ArtistPageProps {
  params: Promise<{ slug: string }>;
}

export function generateStaticParams() {
  return editorialService.getAllArtistSlugs().map((slug) => ({ slug }));
}

export async function generateMetadata({
  params,
}: ArtistPageProps): Promise<Metadata> {
  const { slug } = await params;
  const profile = editorialService.getArtistProfile(slug);
  if (!profile) return { title: "Artista não encontrado" };

  return {
    title: profile.artist.name,
    description: profile.artist.short_bio,
  };
}

export default async function ArtistProfilePage({ params }: ArtistPageProps) {
  const { slug } = await params;
  const profile = editorialService.getArtistProfile(slug);
  if (!profile) notFound();

  const { artist, relatedPosts, relatedProjects } = profile;

  return (
    <SiteShell>
      <section className="py-12 sm:py-16">
        <Container>
          <Link
            href="/explorar?section=artists"
            className="mb-8 inline-flex items-center gap-2 font-tech text-[11px] font-medium tracking-[0.15em] text-muted-foreground uppercase transition-colors hover:text-charcoal"
          >
            <ArrowLeft className="size-3.5" aria-hidden="true" />
            <span>Voltar para Explorar</span>
          </Link>

          <div className="grid gap-10 lg:grid-cols-12 lg:items-start">
            {artist.portrait_media ? (
              <div className="lg:col-span-5">
                <ArtworkFrame
                  src={artist.portrait_media.src}
                  alt={artist.portrait_media.alt}
                  aspect="portrait"
                  fit="contain"
                  credit={artist.portrait_media.credit}
                />
              </div>
            ) : null}

            <div className="space-y-6 lg:col-span-7">
              <div className="flex flex-wrap items-center gap-3">
                <Badge variant="oxide">Artista</Badge>
                <span className="type-meta text-muted-foreground">
                  {artist.location}
                </span>
                {artist.is_demo ? (
                  <Badge variant="default">Perfil demonstrativo</Badge>
                ) : null}
              </div>

              <h1 className="type-display text-charcoal">{artist.name}</h1>

              <p className="type-meta text-charcoal">{artist.discipline}</p>

              <EditorialProse>
                {artist.biography.map((paragraph, idx) => (
                  <p key={idx}>{paragraph}</p>
                ))}
              </EditorialProse>

              {artist.external_links.length > 0 ? (
                <div className="flex flex-wrap gap-4 pt-2">
                  {artist.external_links.map((link) => (
                    <Link
                      key={link.url}
                      href={link.url}
                      className="inline-flex items-center gap-1.5 border border-charcoal px-4 py-2 font-tech text-[11px] tracking-[0.14em] text-charcoal uppercase transition-colors hover:bg-charcoal hover:text-paper"
                    >
                      <span>{link.label}</span>
                      <ArrowUpRight className="size-3.5" aria-hidden="true" />
                    </Link>
                  ))}
                </div>
              ) : null}
            </div>
          </div>

          {relatedProjects.length > 0 ? (
            <section className="mt-16 space-y-6">
              <Divider label="Projetos relacionados" />
              <div className="grid gap-6 md:grid-cols-2">
                {relatedProjects.map((project) => (
                  <article
                    key={project.id}
                    className="border border-stone/50 bg-surface-elevated p-6 space-y-2.5"
                  >
                    <p className="type-meta text-muted-foreground">
                      {project.year} · {project.discipline}
                    </p>
                    <h2 className="font-serif text-2xl text-charcoal">
                      <Link
                        href={`/projetos/${project.slug}`}
                        className="underline-offset-4 hover:underline"
                      >
                        {project.title}
                      </Link>
                    </h2>
                    <p className="font-sans text-sm text-muted-foreground">
                      {project.summary}
                    </p>
                  </article>
                ))}
              </div>
            </section>
          ) : null}

          {relatedPosts.length > 0 ? (
            <section className="mt-16 space-y-6">
              <Divider label="Publicações relacionadas" />
              <div className="grid gap-6 md:grid-cols-2">
                {relatedPosts.map((post) => (
                  <article
                    key={post.id}
                    className="border-t border-stone/55 pt-5 space-y-2.5"
                  >
                    <EditorialMeta
                      format={POST_FORMAT_LABELS[post.format]}
                      date={formatEditorialDate(post.published_at)}
                    />
                    <h2 className="font-serif text-2xl text-charcoal">
                      <Link
                        href={`/publicacoes/${post.slug}`}
                        className="underline-offset-4 hover:underline"
                      >
                        {post.title}
                      </Link>
                    </h2>
                    <p className="font-sans text-sm text-muted-foreground">
                      {post.excerpt}
                    </p>
                  </article>
                ))}
              </div>
            </section>
          ) : null}
        </Container>
      </section>
    </SiteShell>
  );
}
