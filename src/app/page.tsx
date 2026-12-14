import Link from "next/link";
import { SiteShell } from "@/components/layout";
import { Container } from "@/components/ui";
import { HomeFeedStream } from "@/components/editorial/HomeFeedStream";
import { MacroShowcaseWidget } from "@/components/editorial/MacroShowcaseWidget";
import { EditorialNotesRail } from "@/components/editorial/EditorialNotesRail";
import { editorialService } from "@/services/editorial.service";

export default function HomePage() {
  const { feedPosts, macroHighlights, editorialNotes } =
    editorialService.getHomepageData();

  return (
    <SiteShell>
      {/* Abertura editorial contida — situa o universo da ISKRA sem roubar protagonismo do feed */}
      <section className="border-b border-stone/45 py-8 sm:py-10">
        <Container className="flex flex-col gap-4 md:flex-row md:items-end md:justify-between">
          <div className="max-w-2xl space-y-2">
            <p className="type-meta text-oxide">
              Espaço cultural independente · Conteúdo demonstrativo
            </p>
            <p className="font-serif text-3xl leading-[1.15] text-charcoal sm:text-4xl">
              Arte, descobertas, referências, processos e prints autorais — em
              ritmo de observação.
            </p>
          </div>

          <div className="flex flex-wrap items-center gap-5 font-tech text-[11px] tracking-[0.14em] uppercase">
            <Link
              href="/sobre"
              className="text-muted-foreground transition-colors hover:text-charcoal"
            >
              Ler manifesto
            </Link>
            <Link
              href="/galeria"
              className="text-oxide underline decoration-oxide/40 underline-offset-4 transition-colors hover:text-charcoal"
            >
              Visitar galeria →
            </Link>
          </div>
        </Container>
      </section>

      {/*
        Hierarquia obrigatória da Homepage (Seção 4.2):
        1. Feed editorial — área protagonista em UMA ÚNICA COLUNA PRINCIPAL (8/12 no desktop)
        2. Exibição macro — área complementar subordinada (topo do trilho lateral)
        3. Notas editoriais (`editorial_notes`) — área complementar menor (base do trilho lateral)
        Sem grade de 3 colunas equivalentes.
      */}
      <Container className="py-10 sm:py-14 lg:py-16">
        <div className="grid gap-14 lg:grid-cols-12 lg:items-start lg:gap-12">
          {/* ÁREA A — FEED EDITORIAL PROTAGONISTA (Coluna única principal) */}
          <div className="lg:col-span-8">
            <HomeFeedStream posts={feedPosts} />
          </div>

          {/* ÁREAS COMPLEMENTARES B & C — SUBORDINADAS AO FEED */}
          <aside
            aria-label="Exibição macro e notas editoriais"
            className="space-y-12 lg:sticky lg:top-24 lg:col-span-4 lg:border-l lg:border-stone/45 lg:pl-8 xl:pl-10"
          >
            <MacroShowcaseWidget items={macroHighlights} />
            <EditorialNotesRail notes={editorialNotes} />
          </aside>
        </div>
      </Container>
    </SiteShell>
  );
}
