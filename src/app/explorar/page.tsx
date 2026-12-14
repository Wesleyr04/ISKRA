import * as React from "react";
import type { Metadata } from "next";
import { SiteShell } from "@/components/layout";
import { Container } from "@/components/ui";
import { EditorialHeading } from "@/components/editorial";
import { ExploreClient } from "@/components/editorial/ExploreClient";
import { editorialService } from "@/services/editorial.service";

export const metadata: Metadata = {
  title: "Explorar",
  description:
    "Descubra publicações, artistas, projetos, exposições, coleções, referências e categorias culturais da ISKRA.",
};

export default function ExplorePage() {
  const result = editorialService.explore({});
  const allPosts = editorialService.getHomepageData().feedPosts;

  return (
    <SiteShell>
      <section className="border-b border-stone/45 py-12 sm:py-16">
        <Container>
          <EditorialHeading
            as="h1"
            scale="display"
            kicker="Ambiente de descoberta"
            title="Explorar o universo ISKRA."
            subtitle="Publicações em múltiplos formatos, artistas, projetos culturais, exposições, coleções e referências reunidos por afinidade."
          />
        </Container>
      </section>

      <Container className="py-12 sm:py-16">
        <React.Suspense
          fallback={
            <p className="type-meta text-muted-foreground">
              Carregando índice cultural...
            </p>
          }
        >
          <ExploreClient
            posts={allPosts}
            artists={result.artists}
            projects={result.projects}
            exhibitions={result.exhibitions}
            collections={result.collections}
            references={result.references}
            categories={result.categories}
            tags={result.tags}
          />
        </React.Suspense>
      </Container>
    </SiteShell>
  );
}
