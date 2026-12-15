import type { Metadata } from "next";
import { SiteShell } from "@/components/layout";
import { IskraLogo, IskraMark } from "@/components/brand";
import {
  ArtworkFrame,
  Badge,
  Button,
  Container,
  Divider,
  Input,
} from "@/components/ui";
import {
  EditorialHeading,
  EditorialMeta,
  EditorialNoteItem,
  EditorialProse,
  EditorialQuote,
  MacroShowcaseFrame,
} from "@/components/editorial";
import {
  ISKRA_BRAND_RATIONALE,
  ISKRA_COLORS,
  ISKRA_TYPOGRAPHY,
} from "@/lib/design-tokens";

export const metadata: Metadata = {
  title: "Fundação Visual & Design System",
  description:
    "Referência viva da identidade visual, paleta, tipografia, logotipo SVG e componentes editoriais da ISKRA.",
};

export default function DesignSystemPage() {
  return (
    <SiteShell>
      {/* Abertura */}
      <section className="border-b border-stone/50 py-14 sm:py-20">
        <Container>
          <EditorialHeading
            as="h1"
            scale="display"
            kicker="Etapa 2 · Fundação Visual & Design System"
            title="A linguagem editorial da ISKRA."
            subtitle="Sistema de cores neutras e naturais, hierarquia tipográfica calibrada, identidade SVG autoral e componentes reutilizáveis construídos para sustentar exploração cultural sem ruído."
          />
        </Container>
      </section>

      {/* 1. Identidade e Logotipo SVG */}
      <section className="border-b border-stone/50 py-14 sm:py-16">
        <Container className="space-y-10">
          <Divider label="01 · Identidade & Símbolo SVG" />

          <div className="grid gap-8 lg:grid-cols-12">
            <div className="space-y-4 lg:col-span-5">
              <h2 className="font-serif text-3xl text-charcoal">
                {ISKRA_BRAND_RATIONALE.symbolName}
              </h2>
              <p className="type-editorial-body text-muted-foreground">
                {ISKRA_BRAND_RATIONALE.summary}
              </p>
              <p className="type-meta text-charcoal">
                Escala mínima testada: 16px, 24px, 32px e aplicações editoriais
                amplas.
              </p>
              <div className="flex items-end gap-5 pt-2">
                <IskraMark size={16} tone="dark" label="Símbolo ISKRA 16px" />
                <IskraMark size={24} tone="dark" label="Símbolo ISKRA 24px" />
                <IskraMark size={32} tone="dark" label="Símbolo ISKRA 32px" />
                <IskraMark size={48} tone="dark" label="Símbolo ISKRA 48px" />
              </div>
            </div>

            <div className="grid gap-4 sm:grid-cols-2 lg:col-span-7">
              {/* Superfície elevada dark */}
              <div className="flex flex-col justify-between gap-6 rounded-2xl border border-white/[0.08] bg-[#111113] p-6 text-[#F5F5F7]">
                <span className="type-meta text-[#8E8E93]">
                  Horizontal · Superfície #111113
                </span>
                <IskraLogo variant="horizontal" tone="dark" size="md" />
                <div className="flex items-center justify-between border-t border-white/[0.08] pt-4">
                  <IskraLogo variant="compact" tone="dark" size="sm" />
                  <IskraLogo variant="wordmark" tone="dark" size="sm" />
                </div>
              </div>

              {/* Fundo preto absoluto */}
              <div className="flex flex-col justify-between gap-6 rounded-2xl border border-white/[0.12] bg-black p-6 text-[#F5F5F7]">
                <span className="type-meta text-white">
                  Horizontal · Canvas #000000
                </span>
                <IskraLogo variant="horizontal" tone="dark" size="md" />
                <div className="flex items-center justify-between border-t border-white/[0.08] pt-4">
                  <IskraLogo variant="compact" tone="dark" size="sm" />
                  <IskraLogo variant="wordmark" tone="dark" size="sm" />
                </div>
              </div>
            </div>
          </div>
        </Container>
      </section>

      {/* 2. Paleta Oficial */}
      <section className="border-b border-stone/50 py-14 sm:py-16">
        <Container className="space-y-8">
          <Divider label="02 · Paleta Oficial & Preservação Cromática" />

          <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-5">
            {Object.values(ISKRA_COLORS).map((swatch) => (
              <div
                key={swatch.token}
                className="flex flex-col border border-stone/60 bg-surface-elevated"
              >
                <div
                  className="h-24 w-full border-b border-stone/40"
                  style={{ backgroundColor: swatch.hex }}
                />
                <div className="space-y-1 p-4">
                  <div className="flex items-baseline justify-between gap-2">
                    <span className="font-serif text-xl text-charcoal">
                      {swatch.name}
                    </span>
                    <span className="font-tech text-xs text-muted-foreground">
                      {swatch.hex}
                    </span>
                  </div>
                  <p className="font-sans text-xs leading-relaxed text-muted-foreground">
                    {swatch.usage}
                  </p>
                </div>
              </div>
            ))}
          </div>
        </Container>
      </section>

      {/* 3. Hierarquia Tipográfica */}
      <section className="border-b border-stone/50 py-14 sm:py-16">
        <Container className="space-y-10">
          <Divider label="03 · Tipografia" />

          <div className="grid gap-6 md:grid-cols-3">
            {Object.values(ISKRA_TYPOGRAPHY).map((font) => (
              <div
                key={font.cssVar}
                className="border border-stone/55 bg-surface-elevated p-5"
              >
                <p className="type-meta text-oxide">{font.family}</p>
                <p className="mt-2 font-sans text-sm text-muted-foreground">
                  {font.role}
                </p>
              </div>
            ))}
          </div>

          <div className="space-y-6 border border-stone/55 bg-surface-elevated p-6 sm:p-10">
            <div>
              <span className="type-meta text-muted-foreground">
                01 · Título principal (Instrument Serif)
              </span>
              <p className="type-display mt-2">
                Toda criação começa com uma faísca.
              </p>
            </div>
            <Divider />
            <div>
              <span className="type-meta text-muted-foreground">
                02 · Título de publicação (Instrument Serif)
              </span>
              <p className="type-post-title mt-2">
                O papel intocado como arquitetura nas pranchas de história
                natural
              </p>
            </div>
            <Divider />
            <div>
              <span className="type-meta text-muted-foreground">
                03 · Subtítulo (DM Sans)
              </span>
              <p className="type-subtitle mt-2 text-muted-foreground">
                Como o vazio silencioso desacelera o olhar e sustenta a presença
                das imagens em publicações independentes.
              </p>
            </div>
            <Divider />
            <div>
              <span className="type-meta text-muted-foreground">
                04 · Corpo editorial (DM Sans)
              </span>
              <EditorialProse className="mt-2">
                <p>
                  A ISKRA nasce como um espaço pessoal cuidadosamente organizado,
                  no qual diferentes manifestações culturais convivem sem a
                  urgência das vitrines comerciais ou dos portais convencionais.
                </p>
              </EditorialProse>
            </div>
            <Divider />
            <div className="grid gap-4 sm:grid-cols-3">
              <div>
                <span className="type-meta text-muted-foreground">
                  05 · Legenda
                </span>
                <p className="type-caption mt-1.5">
                  Detalhe de prova em algodão sem alvejantes ópticos.
                </p>
              </div>
              <div>
                <span className="type-meta text-muted-foreground">
                  06 · Metadados técnicos
                </span>
                <p className="type-meta mt-1.5 text-charcoal">
                  ENSAIO VISUAL · 14 DEZ 2026 · 4 MIN
                </p>
              </div>
              <div>
                <span className="type-meta text-muted-foreground">
                  07 · Navegação
                </span>
                <p className="type-nav mt-1.5 text-charcoal">
                  Início · Explorar · Galeria · Sobre
                </p>
              </div>
            </div>
          </div>
        </Container>
      </section>

      {/* 4. Componentes Base e Primitivos Editoriais */}
      <section className="py-14 sm:py-16">
        <Container className="space-y-12">
          <Divider label="04 · Componentes Base & Hierarquia Assimétrica" />

          {/* Controles e Badges */}
          <div className="grid gap-8 lg:grid-cols-2">
            <div className="space-y-5 border border-stone/55 bg-surface-elevated p-6">
              <p className="type-meta text-muted-foreground">Botões & Badges</p>
              <div className="flex flex-wrap gap-3">
                <Button variant="primary">Ação principal</Button>
                <Button variant="secondary">Secundária</Button>
                <Button variant="oxide">Destaque óxido</Button>
                <Button variant="ghost">Sutil</Button>
                <Button variant="link">Link editorial</Button>
              </div>
              <div className="flex flex-wrap gap-2 pt-2">
                <Badge variant="default">Artigo</Badge>
                <Badge variant="oxide">Ensaio visual</Badge>
                <Badge variant="spark">Edição limitada</Badge>
                <Badge variant="dark">Arquivo</Badge>
                <Badge variant="subtle">Processo</Badge>
              </div>
            </div>

            <div className="space-y-4 border border-stone/55 bg-surface-elevated p-6">
              <p className="type-meta text-muted-foreground">
                Campos & Estados Acessíveis
              </p>
              <Input
                label="Indicação de artista ou tema"
                placeholder="Nome, referência ou link"
                hint="Exemplo de campo acessível com foco visível."
              />
              <Input
                label="Estado de erro"
                defaultValue="entrada-invalida"
                error="Verifique o formato antes de continuar."
              />
            </div>
          </div>

          {/* Preview estrutural da hierarquia: Feed 1 coluna + Notas na lateral + Exibição Macro panorâmica */}
          <div className="space-y-12">
            <div className="grid gap-12 lg:grid-cols-12 lg:items-start">
              {/* Área protagonista (Feed — 1 coluna principal) */}
              <div className="space-y-8 lg:col-span-8">
                <Divider label="Área Protagonista · Feed Editorial (1 Coluna)" />

                <article className="space-y-6">
                  <EditorialMeta
                    format="Processo"
                    category="Artes Visuais"
                    author="Caderno ISKRA"
                    date="14 DEZ 2026"
                    readingTime="3 min"
                  />

                  <EditorialHeading
                    as="h3"
                    scale="post"
                    title="Preservação cromática: a obra intacta diante da interface"
                    subtitle="Nenhum filtro, overlay ou cor da marca é aplicado sobre imagens artísticas."
                  />

                  <ArtworkFrame
                    src="/artworks/obra-01.jpg"
                    alt="Estudo floral sobre fundo noturno com tulipas listradas, íris azul e papoulas vermelhas."
                    aspect="landscape"
                    fit="contain"
                    caption="Moldura editorial sem tonalização ou filtros sobre a obra."
                  />

                  <EditorialQuote
                    quote="Não pretendemos definir o que é arte, mas criar um espaço para observá-la, compartilhá-la, questioná-la e fazê-la circular."
                    attribution="Manifesto ISKRA"
                  />
                </article>
              </div>

              {/* Notas Editoriais respirando livremente na lateral */}
              <aside className="space-y-6 lg:col-span-4 lg:border-l lg:border-stone/80 lg:pl-8">
                <Divider label="Notas Editoriais" />
                <EditorialNoteItem
                  kind="Observação"
                  date="14 DEZ"
                  body="Releitura das pranchas botânicas seiscentistas: o vazio da folha opera como tempo de respiro."
                  referenceLabel="Caderno de pesquisa"
                />
                <EditorialNoteItem
                  kind="Referência"
                  date="11 DEZ"
                  body="Anotação breve de exemplo para a estrutura separada de editorial_notes, sem estética promocional."
                />
              </aside>
            </div>

            {/* Exibição Macro em escala panorâmica real (Carvão + Faísca) */}
            <MacroShowcaseFrame
              kicker="Exibição Macro · Escala Panorâmica"
              meta="Janela visual"
              title="Fulgor Mineral"
              summary="Espaço panorâmico complementar com presença real em Carvão e Faísca, preservando 100% da cor original da obra."
              imageSrc="/artworks/obra-02.jpg"
              imageAlt="Abstração vertical com planos em amarelo indiano, laranja queimado e verde-esmeralda."
              aspect="landscape"
            />
          </div>
        </Container>
      </section>
    </SiteShell>
  );
}
