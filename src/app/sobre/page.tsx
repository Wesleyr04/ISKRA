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
    "Manifesto, propósito editorial, conceito físico de interferência e identidade do RUÍDO — Só o movimento liberta a estátua.",
};

const EDITORIAL_PRINCIPLES = [
  {
    number: "01",
    title: "Primeiro a experiência e a descoberta",
    description:
      "A comercialização de prints autorais integra o universo do RUÍDO como extensão natural da expressão artística, nunca como protagonismo da interface.",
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
            kicker="Sobre o RUÍDO · Interferência"
            title="Só o movimento liberta a estátua."
            subtitle="O RUÍDO nasce do princípio físico da interferência de ondas: artistas lançam a pedra, obras se propagam pelo espaço urbano e se atravessam sem destruir o sinal original."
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
            Manifesto institucional RUÍDO
          </h2>

          <div className="space-y-6 font-serif text-2xl leading-[1.45] text-charcoal sm:text-[1.75rem]">
            <p>
              A rua é a superfície compartilhada. Cada artista lança uma pedra,
              e cada obra se propaga como onda — visual ou sonora — a partir do
              ponto de impacto.
            </p>
            <p>
              Quando duas ondas se encontram, elas interferem uma na outra: se
              sobrepõem, se reforçam ou se atenuam, sem destruir o sinal
              original, que segue se movendo depois do encontro.
            </p>
            <p>
              O RUÍDO não é o lugar onde as obras ficam paradas; é o meio pelo
              qual elas se movimentam, alcançam outros territórios e provocam
              consequências.
            </p>
            <p className="pt-2 text-oxide">
              <strong>RUÍDO. Só o movimento liberta a estátua.</strong>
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
            <IskraLogo variant="stacked" tone="dark" size="md" />
            <EditorialProse>
              <p>
                <strong>{ISKRA_BRAND_RATIONALE.symbolName}:</strong>{" "}
                {ISKRA_BRAND_RATIONALE.summary}
              </p>
              <p>
                Idealizado como projeto cultural independente, o RUÍDO conecta
                obras físicas e digitais, registros de rua, territórios e
                edições impressas.
              </p>
            </EditorialProse>
          </div>

          <div className="space-y-6 lg:col-span-6 lg:border-l lg:border-stone/45 lg:pl-10">
            <Divider label="Contato & Colaboração" />
            <EditorialProse>
              <p>
                O RUÍDO está aberto a indicações de artistas, sugestões de
                temas, intervenções, publicações independentes e propostas
                editoriais.
              </p>
              <p>
                Para conversar conosco, escreva para{" "}
                <a
                  href="mailto:contato@ruido.art.br"
                  className="text-oxide underline decoration-oxide/40 underline-offset-4 hover:text-charcoal"
                >
                  contato@ruido.art.br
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
