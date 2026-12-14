import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowLeft } from "lucide-react";
import { SiteShell } from "@/components/layout";
import { ArtworkFrame, Badge, Container, Divider } from "@/components/ui";
import { EditorialMeta, EditorialProse } from "@/components/editorial";
import { POST_FORMAT_LABELS } from "@/domain/types/iskra";
import { formatEditorialDate } from "@/lib/formatters";
import { editorialService } from "@/services/editorial.service";

interface ProjectPageProps {
  params: Promise<{ slug: string }>;
}

export function generateStaticParams() {
  return editorialService.getAllProjectSlugs().map((slug) => ({ slug }));
}

export async function generateMetadata({
  params,
}: ProjectPageProps): Promise<Metadata> {
  const { slug } = await params;
  const detail = editorialService.getProjectDetail(slug);
  if (!detail) return { title: "Projeto não encontrado" };

  return {
    title: detail.project.title,
    description: detail.project.summary,
  };
}

export default async function ProjectDetailPage({ params }: ProjectPageProps) {
  const { slug } = await params;
  const detail = editorialService.getProjectDetail(slug);
  if (!detail) notFound();

  const { project, relatedArtists, relatedPosts } = detail;

  return (
    <SiteShell>
      <section className="py-12 sm:py-16">
        <Container width="reading">
          <Link
            href="/explorar?section=projects"
            className="mb-8 inline-flex items-center gap-2 font-tech text-[11px] font-medium tracking-[0.15em] text-muted-foreground uppercase transition-colors hover:text-charcoal"
          >
            <ArrowLeft className="size-3.5" aria-hidden="true" />
            <span>Voltar para Explorar</span>
          </Link>

          <header className="space-y-4">
            <div className="flex flex-wrap items-center gap-3">
              <Badge variant="oxide">Projeto Cultural</Badge>
              <span className="type-meta text-muted-foreground">
                {project.year} · {project.discipline}
              </span>
              <Badge variant="default">{project.status_label}</Badge>
            </div>

            <h1 className="type-display text-charcoal">{project.title}</h1>
            <p className="type-subtitle text-muted-foreground">
              {project.subtitle}
            </p>
          </header>

          {project.cover_media ? (
            <div className="mt-10">
              <ArtworkFrame
                src={project.cover_media.src}
                alt={project.cover_media.alt}
                aspect="landscape"
                fit="contain"
                caption={project.cover_media.caption}
              />
            </div>
          ) : null}

          <Divider className="my-10" />

          <EditorialProse>
            {project.description.map((paragraph, idx) => (
              <p key={idx}>{paragraph}</p>
            ))}
          </EditorialProse>

          {relatedArtists.length > 0 ? (
            <section className="mt-12 space-y-4 border-t border-stone/50 pt-8">
              <p className="type-meta text-oxide">Artistas envolvidos</p>
              <div className="flex flex-wrap gap-4">
                {relatedArtists.map((artist) => (
                  <Link
                    key={artist.id}
                    href={`/artistas/${artist.slug}`}
                    className="border border-stone/60 bg-surface-elevated px-4 py-2 font-serif text-xl text-charcoal transition-colors hover:border-charcoal"
                  >
                    {artist.name}
                  </Link>
                ))}
              </div>
            </section>
          ) : null}

          {relatedPosts.length > 0 ? (
            <section className="mt-12 space-y-6 border-t border-stone/50 pt-8">
              <Divider label="Publicações conectadas" />
              <div className="space-y-5">
                {relatedPosts.map((post) => (
                  <article key={post.id} className="space-y-2">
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
