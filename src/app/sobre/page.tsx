import type { Metadata } from "next";
import Link from "next/link";
import { SiteShell } from "@/components/layout";
import { IskraLogo } from "@/components/brand";
import { Container, Divider } from "@/components/ui";
import { EditorialHeading, EditorialProse } from "@/components/editorial";
import { ISKRA_BRAND_RATIONALE } from "@/lib/design-tokens";

export const metadata: Metadata = {
  title: "Sobre",
  description:
    "Manifesto, propósito editorial, conceito e identidade da ISKRA — um espaço para aquilo que desperta.",
};

const EDITORIAL_PRINCIPLES = [
  {
    number: "01",
    title: "Primeiro a experiência e a descoberta",
    description:
      "A comercialização de prints autorais integra o universo da ISKRA como extensão natural da expressão artística, nunca como protagonismo da interface.",
  },
  {
    number: "02",
    title: "Pluralidade de linguagens",
    description:
      "Artes visuais, fotografia, pintura, design gráfico, arquitetura, cinema, música, literatura e processos criativos convivem sem fronteiras rígidas.",
  },
  {
    number: "03",
    title: "Preservação das obras",
    description:
      "A identidade visual da plataforma permanece independente da paleta de cada obra: nenhum filtro ou tonalização é aplicado sobre imagens artísticas.",
  },
  {
    number: "04",
    title: "Ritmo humano de leitura",
    description:
      "Recusamos a pressa das vitrines e dos portais saturados. Cada publicação recebe a composição e o respiro adequados à sua natureza.",
  },
] as const;

export default function AboutPage() {
  return (
    <SiteShell>
      {/* Abertura */}
      <section className="border-b border-stone/45 py-14 sm:py-20">
        <Container width="reading">
          <EditorialHeading
            as="h1"
            scale="display"
            kicker="Sobre a ISKRA · Faísca"
            title="Um espaço para aquilo que desperta."
            subtitle="ISKRA significa faísca — o surgimento de uma ideia, uma inquietação, uma descoberta ou um impulso criativo que encontra lugar para existir."
          />
        </Container>
      </section>

      {/* Manifesto Institucional Integral (Seção 2.2) */}
      <section
        aria-labelledby="manifesto-heading"
        className="border-b border-stone/45 py-14 sm:py-20"
      >
        <Container width="reading" className="space-y-8">
          <Divider label="Manifesto" />
          <h2 id="manifesto-heading" className="sr-only">
            Manifesto institucional ISKRA
          </h2>

          <div className="space-y-6 font-serif text-2xl leading-[1.45] text-charcoal sm:text-[1.75rem]">
            <p>
              Toda criação começa com uma faísca. Uma ideia, uma imagem, uma
              inquietação. Algo que surge, provoca e encontra espaço para
              existir.
            </p>
            <p>
              Acreditamos na arte como linguagem, encontro e possibilidade. Na
              liberdade de experimentar, na força das perspectivas individuais e
              na potência das trocas coletivas.
            </p>
            <p>
              Somos interessados pelo que é criado, pelo que ainda está sendo
              descoberto e por tudo aquilo que desafia as fronteiras entre
              disciplinas, linguagens e ideias.
            </p>
            <p>
              Aqui, diferentes expressões convivem. Artistas encontram espaço,
              trabalhos encontram olhares e conversas encontram caminhos
              inesperados.
            </p>
            <p>
              Não pretendemos definir o que é arte, mas criar um espaço para
              observá-la, compartilhá-la, questioná-la e fazê-la circular.
            </p>
            <p className="pt-2 text-oxide">
              <strong>ISKRA. Um espaço para aquilo que desperta.</strong>
            </p>
          </div>
        </Container>
      </section>

      {/* Princípios Editoriais */}
      <section className="border-b border-stone/45 py-14 sm:py-20">
        <Container className="space-y-10">
          <Divider label="Princípios Editoriais" />

          <div className="grid gap-8 md:grid-cols-2">
            {EDITORIAL_PRINCIPLES.map((item) => (
              <div
                key={item.number}
                className="border-t border-stone/60 pt-5 space-y-2.5"
              >
                <span className="type-meta text-oxide">{item.number}</span>
                <h3 className="font-serif text-3xl text-charcoal">
                  {item.title}
                </h3>
                <p className="font-sans text-sm leading-relaxed text-muted-foreground">
                  {item.description}
                </p>
              </div>
            ))}
          </div>
        </Container>
      </section>

      {/* Identidade, Responsável e Convite à Colaboração */}
      <section className="py-14 sm:py-20">
        <Container className="grid gap-12 lg:grid-cols-12">
          <div className="space-y-6 lg:col-span-6">
            <Divider label="Identidade & Conceito" />
            <IskraLogo variant="stacked" tone="light" size="md" />
            <EditorialProse>
              <p>
                <strong>{ISKRA_BRAND_RATIONALE.symbolName}:</strong>{" "}
                {ISKRA_BRAND_RATIONALE.summary}
              </p>
              <p>
                Idealizada como projeto cultural independente, a ISKRA é
                mantida e curada em São Paulo, combinando pesquisa visual,
                arquivo aberto de referências e edições limitadas de prints
                autorais.
              </p>
            </EditorialProse>
          </div>

          <div className="space-y-6 lg:col-span-6 lg:border-l lg:border-stone/45 lg:pl-10">
            <Divider label="Contato & Colaboração" />
            <EditorialProse>
              <p>
                A ISKRA está aberta a indicações de artistas, sugestões de
                temas, exposições, publicações independentes, portfólios e
                propostas editoriais.
              </p>
              <p>
                Para conversar com a curadoria, escreva para{" "}
                <a
                  href="mailto:atelie@iskra.art.br"
                  className="text-oxide underline decoration-oxide/40 underline-offset-4 hover:text-charcoal"
                >
                  atelie@iskra.art.br
                </a>
                .
              </p>
            </EditorialProse>

            <div className="flex flex-wrap gap-4 pt-2">
              <Link
                href="/explorar"
                className="border border-charcoal bg-charcoal px-5 py-2.5 font-tech text-[11px] font-medium tracking-[0.15em] text-paper uppercase transition-colors hover:bg-charcoal/88"
              >
                Explorar publicações
              </Link>
              <Link
                href="/galeria"
                className="border border-charcoal/50 px-5 py-2.5 font-tech text-[11px] font-medium tracking-[0.15em] text-charcoal uppercase transition-colors hover:border-charcoal hover:bg-surface"
              >
                Conhecer a galeria
              </Link>
            </div>
          </div>
        </Container>
      </section>
    </SiteShell>
  );
}
