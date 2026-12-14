import * as React from "react";
import type { Metadata } from "next";
import { SiteShell } from "@/components/layout";
import { Container } from "@/components/ui";
import { EditorialHeading } from "@/components/editorial";
import { GalleryCatalogClient } from "@/components/gallery/GalleryCatalogClient";
import { galleryService } from "@/services/gallery.service";

export const metadata: Metadata = {
  title: "Galeria",
  description:
    "Catálogo de prints autorais da ISKRA organizados por coleções, com contexto artístico, técnica e informações de edição limitada.",
};

export default function GalleryPage() {
  const { collections, artworks } = galleryService.getCatalog();

  return (
    <SiteShell>
      <section className="border-b border-stone/45 py-12 sm:py-16">
        <Container>
          <EditorialHeading
            as="h1"
            scale="display"
            kicker="Galeria · Prints Autorais"
            title="Obras para observar com calma — e eventualmente levar para casa."
            subtitle="Extensão editorial dedicada exclusivamente a prints autorais da ISKRA. Cada obra apresenta primeiro sua técnica, tiragem e contexto criativo."
          />
        </Container>
      </section>

      <Container className="py-12 sm:py-16">
        <React.Suspense
          fallback={
            <p className="type-meta text-muted-foreground">
              Carregando catálogo da galeria...
            </p>
          }
        >
          <GalleryCatalogClient
            collections={collections}
            artworks={artworks}
          />
        </React.Suspense>
      </Container>
    </SiteShell>
  );
}
