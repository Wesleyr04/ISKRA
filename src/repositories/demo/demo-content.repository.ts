import type {
  Artist,
  Artwork,
  Category,
  Collection,
  CulturalProject,
  CulturalReference,
  EditorialNote,
  Exhibition,
  MacroHighlight,
  MediaAsset,
  Post,
  Tag,
} from "@/domain/types/iskra";
import type { ContentRepository } from "@/repositories/contracts/content.repository";

/**
 * Repositório demonstrativo estruturado do RUÍDO (`is_demo: true`).
 *
 * Regras de integridade aplicadas (Seção 11):
 * - Todo item está explicitamente identificado com `is_demo: true`.
 * - Nenhuma obra fictícia é atribuída a artistas reais.
 * - Nenhum depoimento ou entrevista real é inventado (a entrevista de exemplo
 *   é sinalizada como roteiro editorial demonstrativo).
 * - Utiliza exclusivamente os assets locais preservados no repositório.
 */

const MEDIA: Record<string, MediaAsset> = {
  obra01: {
    id: "media-obra-01",
    src: "/artworks/obra-01.jpg",
    alt: "Composição botânica sobre fundo noturno profundo com tulipas listradas, íris azul e papoulas vermelhas em vaso de bronze.",
    caption: "Vigília Botânica Nº I — prova em pigmento mineral sobre algodão 308g.",
    credit: "Acervo local RUÍDO · Demonstração",
    license_info: "Mídia local do repositório RUÍDO (provisória/demo)",
    kind: "image",
    is_demo: true,
  },
  obra02: {
    id: "media-obra-02",
    src: "/artworks/obra-02.jpg",
    alt: "Abstração vertical intensa com planos em amarelo indiano, laranja queimado e massa espessa verde-esmeralda.",
    caption: "Fulgor Mineral — detalhe de raspagem a espátula sobre superfície quente.",
    credit: "Acervo local RUÍDO · Demonstração",
    license_info: "Mídia local do repositório RUÍDO (provisória/demo)",
    kind: "image",
    is_demo: true,
  },
  obra03: {
    id: "media-obra-03",
    src: "/artworks/obra-03.jpg",
    alt: "Paisagem campestre sob luz quente com árvores altas, caminho de terra e rebanho em repouso.",
    caption: "Pastoral do Meio-Dia — estudo de temperatura luminosa em algodão sem alvejantes.",
    credit: "Acervo local RUÍDO · Demonstração",
    license_info: "Mídia local do repositório RUÍDO (provisória/demo)",
    kind: "image",
    is_demo: true,
  },
  obra04: {
    id: "media-obra-04",
    src: "/artworks/obra-04.jpg",
    alt: "Prancha naturalista sobre amplo fundo marfim apresentando três aves pousadas em ramo de folhas verdes.",
    caption: "Estudo Ornitológico III — setenta por cento da folha preservada em silêncio marfim.",
    credit: "Acervo local RUÍDO · Demonstração",
    license_info: "Mídia local do repositório RUÍDO (provisória/demo)",
    kind: "image",
    is_demo: true,
  },
  obra05: {
    id: "media-obra-05",
    src: "/artworks/obra-05.jpg",
    alt: "Cena figurativa alegórica em bosque denso com vestes drapeadas em azul-prússia, ocre e verde-musgo.",
    caption: "Vigília no Bosque — estudo de drapeado e camadas translúcidas em 350g.",
    credit: "Acervo local RUÍDO · Demonstração",
    license_info: "Mídia local do repositório RUÍDO (provisória/demo)",
    kind: "image",
    is_demo: true,
  },
  videoAtelie: {
    id: "media-video-atelie",
    src: "/feed/bastidores-atelie.mp4",
    alt: "Registro em vídeo silencioso da luz da manhã sobre a mesa de pigmentos e têmpera fresca no ateliê.",
    caption: "Luz da manhã sobre a bancada de pigmentos — registro contínuo de processo.",
    credit: "Caderno de ateliê RUÍDO · Demonstração",
    license_info: "Mídia local do repositório RUÍDO (provisória/demo)",
    kind: "video",
    is_demo: true,
  },
};

const AUTHORS = {
  redacao: {
    id: "author-iskra-editorial",
    slug: "redacao-iskra",
    name: "Caderno RUÍDO",
    role_title: "Curadoria & Direção Editorial",
    bio: "Registros editoriais, pesquisa visual, referências culturais e ensaios produzidos no espaço independente RUÍDO.",
    is_demo: true,
  },
  atelie: {
    id: "author-iskra-atelie",
    slug: "atelie-iskra",
    name: "Ateliê RUÍDO",
    role_title: "Pesquisa Pictórica & Edições",
    bio: "Caderno de bancada dedicado a pigmentos, papéis de algodão, processos de impressão e prints autorais.",
    is_demo: true,
  },
} as const;

const CATEGORIES: readonly Category[] = [
  {
    id: "cat-artes-visuais",
    slug: "artes-visuais",
    name: "Artes Visuais",
    description: "Pintura, gravura, desenho, cor e observação de superfície.",
  },
  {
    id: "cat-processos",
    slug: "processos-criativos",
    name: "Processos Criativos",
    description: "Bastidores de bancada, provas descartadas e experimentação.",
  },
  {
    id: "cat-publicacoes",
    slug: "publicacoes-independentes",
    name: "Publicações & Design",
    description: "Design gráfico, livros de artista, tipografia e arquivo impresso.",
  },
  {
    id: "cat-arquitetura-cinema",
    slug: "arquitetura-e-cinema",
    name: "Arquitetura & Cinema",
    description: "Espaço, luz, enquadramento e temporalidade em imagens.",
  },
  {
    id: "cat-musica-literatura",
    slug: "musica-e-literatura",
    name: "Música & Literatura",
    description: "Cadernos de escuta, ensaios literários e referências cruzadas.",
  },
  {
    id: "cat-galeria",
    slug: "galeria-edicoes",
    name: "Galeria & Edições",
    description: "Contexto e apresentação editorial de prints autorais.",
  },
];

const TAGS: readonly Tag[] = [
  { id: "tag-papel", slug: "papel-algodao", name: "Papel de algodão" },
  { id: "tag-luz", slug: "luz-e-sombra", name: "Luz e sombra" },
  { id: "tag-arquivo", slug: "arquivo-visual", name: "Arquivo visual" },
  { id: "tag-processo", slug: "bastidores", name: "Bastidores" },
  { id: "tag-botanica", slug: "historia-natural", name: "História natural" },
  { id: "tag-editorial", slug: "design-editorial", name: "Design editorial" },
  { id: "tag-edicao", slug: "edicao-limitada", name: "Edição limitada" },
  { id: "tag-silencio", slug: "espaco-negativo", name: "Espaço negativo" },
];

const ARTISTS: readonly Artist[] = [
  {
    id: "artist-demo-atelier-iskra",
    slug: "atelie-iskra",
    name: "Ateliê RUÍDO (Núcleo Autoral)",
    discipline: "Pintura, Gravura Digital & Edições em Algodão",
    location: "São Paulo, Brasil",
    short_bio:
      "Núcleo de pesquisa visual e impressão autoral da plataforma RUÍDO, dedicado à relação entre pigmento, suporte de algodão e temporalidade lenta.",
    biography: [
      "O núcleo autoral do RUÍDO investiga como a imagem contemporânea pode recuperar peso material fora do ritmo acelerado das telas.",
      "Os trabalhos reúnem referências de gabinetes de curiosidades, pranchas naturalistas, pintura atmosférica e processos de prova em papéis de algodão sem alvejantes ópticos.",
      "Esta ficha integra o conjunto demonstrativo inicial da plataforma e será expandida com os artistas e projetos convidados na curadoria real.",
    ],
    portrait_media: MEDIA.obra05,
    external_links: [
      { label: "Explorar Galeria RUÍDO", url: "/galeria" },
    ],
    related_project_slugs: ["caderno-botanico-tiragem", "mapoteca-aberta"],
    is_demo: true,
  },
  {
    id: "artist-demo-coletivo-margem",
    slug: "oficina-margem-demo",
    name: "Oficina Margem (Perfil Demonstrativo)",
    discipline: "Publicações Independentes & Tipografia Experimental",
    location: "Belo Horizonte, Brasil",
    short_bio:
      "Exemplo fictício de perfil curatorial para demonstrar como artistas, oficinas gráficas e pesquisadores são apresentados no RUÍDO.",
    biography: [
      "Perfil demonstrativo criado exclusivamente para ilustrar a arquitetura de descoberta do RUÍDO — sem atribuição a artistas ou coletivos reais.",
      "Na versão em produção, este espaço reunirá artistas plásticos, fotógrafos, arquitetos, cineastas, músicos e editores independentes descobertos ou entrevistados pela curadoria.",
    ],
    portrait_media: MEDIA.obra04,
    external_links: [],
    related_project_slugs: ["caderno-botanico-tiragem"],
    is_demo: true,
  },
];

const PROJECTS: readonly CulturalProject[] = [
  {
    id: "proj-caderno-botanico",
    slug: "caderno-botanico-tiragem",
    title: "Caderno Botânico — Pequena Tiragem",
    subtitle: "Doze páginas costuradas à mão entre herbários antigos e câmara escura",
    year: "2026",
    discipline: "Publicação Independente & Pesquisa Visual",
    status_label: "Em desenvolvimento · Demo",
    summary:
      "Projeto editorial experimental que reúne recortes de história natural, testes de papel cru e notas de bancada ligadas à série Vigília Botânica.",
    description: [
      "Nascido paralelamente às provas da série Vigília Botânica, o projeto explora o livro de artista em pequena escala como extensão física do caderno digital.",
      "Cada caderno investiga o contraste entre fundos de silêncio óptico e tipografia seca em linha crua, testando formatos de leitura sem pressa.",
    ],
    cover_media: MEDIA.obra01,
    related_artist_slugs: ["atelie-iskra", "oficina-margem-demo"],
    related_post_slugs: [
      "o-papel-intocado-como-arquitetura",
      "camara-escura-cinco-tempos-de-luz",
    ],
    is_demo: true,
  },
  {
    id: "proj-mapoteca-aberta",
    slug: "mapoteca-aberta",
    title: "Mapoteca Aberta",
    subtitle: "Encontros presenciais de leitura de provas, papéis e processos",
    year: "2026",
    discipline: "Mediação Cultural & Processo Criativo",
    status_label: "Projeto contínuo · Demo",
    summary:
      "Série de encontros informais em torno da mesa de provas para examinar texturas de algodão, erros férteis de cor e obras fora do vidro.",
    description: [
      "Mais do que uma abertura comercial, a Mapoteca Aberta propõe um tempo de conversa sobre ofício: observar a gramatura de 350g, a barba do papel e os testes que precedem uma tiragem.",
      "Os registros e anotações colhidos nessas tardes alimentam diretamente os ensaios e notas do feed editorial do RUÍDO.",
    ],
    cover_media: MEDIA.obra03,
    related_artist_slugs: ["atelie-iskra"],
    related_post_slugs: [
      "quando-interromper-uma-pintura",
      "vigilia-no-bosque-edicao-350g",
    ],
    is_demo: true,
  },
];

const EXHIBITIONS: readonly Exhibition[] = [
  {
    id: "exh-silencio-do-algodao",
    slug: "silencio-do-algodao-demo",
    title: "O Silêncio do Algodão: Provas de Estúdio",
    venue: "Sala de Leitura & Mapoteca (Exemplo Demonstrativo)",
    city: "São Paulo",
    period_label: "JAN — MAR 2027",
    summary:
      "Mostra demonstrativa dedicada ao diálogo entre provas de pigmento mineral, cadernos preparatórios e pranchas naturalistas sem vidro.",
    cover_media: MEDIA.obra04,
    is_macro_featured: true,
    is_demo: true,
  },
];

const REFERENCES: readonly CulturalReference[] = [
  {
    id: "ref-pranchas-oitocentistas",
    slug: "pranchas-historia-natural-sec-xix",
    title: "Pranchas de História Natural e o Uso do Vazio na Página",
    reference_type: "archive",
    creator_name: "Tradição de Ilustração Naturalista",
    year: "Séc. XVII–XIX",
    curatorial_note:
      "A proporção entre figura contida e campo marfim intocado permanece uma das lições mais rigorosas de composição editorial contemporânea.",
    category_slug: "artes-visuais",
    is_demo: true,
  },
  {
    id: "ref-publicacoes-independentes",
    slug: "revistas-impressas-independentes-arquitetura-editorial",
    title: "Cadernos Impressos de Arte e Grids Assimétricos",
    reference_type: "publication",
    creator_name: "Referência Editorial RUÍDO",
    year: "Contemporâneo",
    curatorial_note:
      "Publicações que tratam margem, ritmo de virada de página e silêncio visual como parte inseparável do texto.",
    category_slug: "publicacoes-independentes",
    is_demo: true,
  },
  {
    id: "ref-cinema-luz-natural",
    slug: "temporalidade-e-luz-obliqua-no-cinema",
    title: "Temporalidade Lenta e Luz Oblíqua de Interior",
    reference_type: "film",
    creator_name: "Caderno de Cinema & Espaço",
    year: "Arquivo de pesquisa",
    curatorial_note:
      "Planos longos em que a mudança da luz natural sobre paredes e tecidos substitui a aceleração narrativa convencional.",
    category_slug: "arquitetura-e-cinema",
    is_demo: true,
  },
  {
    id: "ref-musica-camara",
    slug: "pausa-acustica-e-musica-de-camara",
    title: "A Pausa como Estrutura na Música de Câmara",
    reference_type: "music",
    creator_name: "Caderno de Escuta",
    year: "Arquivo de pesquisa",
    curatorial_note:
      "O intervalo silencioso entre notas como equivalente sonoro das margens largas em um ensaio visual.",
    category_slug: "musica-e-literatura",
    is_demo: true,
  },
];

const COLLECTIONS: readonly Collection[] = [
  {
    id: "col-gabinete-noturno",
    slug: "gabinete-noturno",
    title: "Gabinete Noturno",
    subtitle: "Sombra profunda, cor mineral e presença silenciosa",
    description:
      "Conjunto de prints autorais que investigam fundos densos, drapeados e atritos cromáticos impressos sobre papéis de algodão de alta gramatura.",
    year: "2026",
    cover_media: MEDIA.obra01,
    is_macro_featured: true,
    is_demo: true,
  },
  {
    id: "col-estudos-de-campo",
    slug: "estudos-de-campo",
    title: "Estudos de Campo",
    subtitle: "Luz de meio-dia, pranchas naturalistas e espaço negativo",
    description:
      "Obras dedicadas à observação paciente da paisagem, da fauna e da temperatura natural do papel de trapo livre de alvejantes ópticos.",
    year: "2025–2026",
    cover_media: MEDIA.obra04,
    is_macro_featured: false,
    is_demo: true,
  },
];

const ARTWORKS: readonly Artwork[] = [
  {
    id: "art-vigilia-botanica-i",
    slug: "vigilia-botanica-i",
    collection_slug: "gabinete-noturno",
    title: "Vigília Botânica Nº I",
    subtitle: "Estudo floral de estações impossíveis sob câmara escura",
    year: "2026",
    technique: "Pigmento mineral sobre algodão Hahnemühle Photo Rag 308g",
    edition_type: "limited",
    edition_total: 15,
    is_available: true,
    is_macro_featured: true,
    primary_media: MEDIA.obra01,
    gallery_media: [MEDIA.obra01],
    variants: [
      {
        id: "var-vb1-a3",
        sku: "ISK-VB1-3042",
        label: "30 × 42 cm · Algodão 308g",
        dimensions_cm: "30 × 42 cm",
        paper_material: "Hahnemühle Photo Rag 308g (100% algodão)",
        finish: "Fosco aveludado sem moldura, assinado e numerado a grafite",
        price_cents: 68000,
        currency: "BRL",
        stock_quantity: 6,
        edition_limit: 15,
        is_active: true,
      },
      {
        id: "var-vb1-a2",
        sku: "ISK-VB1-4259",
        label: "42 × 59,4 cm · Algodão 308g",
        dimensions_cm: "42 × 59,4 cm",
        paper_material: "Hahnemühle Photo Rag 308g (100% algodão)",
        finish: "Fosco aveludado sem moldura, assinado e numerado a grafite",
        price_cents: 96000,
        currency: "BRL",
        stock_quantity: 3,
        edition_limit: 10,
        is_active: true,
      },
    ],
    context: {
      story:
        "Nascida da observação de como pintores botânicos do século XVII reuniam em um único vaso espécies de estações distintas, criando arquivos imaginários contra a brevidade das flores.",
      inspiration:
        "Gabinetes flamengos de história natural, herbários antigos e o silêncio óptico da luz lateral em ambientes escuros.",
      creative_process:
        "Construída em múltiplas provas de densidade de preto sobre folha fosca para absorver a claridade da janela sem devolver brilho especular.",
      artistic_intention:
        "Sustentar o vermelho-cádmio das papoulas e o azul profundo da íris sem teatralidade excessiva — um exercício de presença calma.",
      references_note:
        "Dialoga diretamente com o projeto editorial Caderno Botânico e com o ensaio visual Câmara Escura.",
      personal_notes:
        "Cada exemplar sai da mapoteca acompanhado de ficha técnica impressa e proteção em papel glassine de pH neutro.",
    },
    related_artwork_slugs: ["vigilia-no-bosque", "fulgor-mineral"],
    related_post_slugs: [
      "camara-escura-cinco-tempos-de-luz",
      "vigilia-no-bosque-edicao-350g",
    ],
    is_demo: true,
  },
  {
    id: "art-fulgor-mineral",
    slug: "fulgor-mineral",
    collection_slug: "gabinete-noturno",
    title: "Fulgor Mineral",
    subtitle: "Atrito cromático entre verde-ftalo e campo solar quente",
    year: "2026",
    technique: "Estudo a partir de acrílica e espátula sobre German Etching 310g",
    edition_type: "limited",
    edition_total: 12,
    is_available: true,
    is_macro_featured: true,
    primary_media: MEDIA.obra02,
    gallery_media: [MEDIA.obra02],
    variants: [
      {
        id: "var-fm-4056",
        sku: "ISK-FM-4056",
        label: "40 × 56 cm · German Etching 310g",
        dimensions_cm: "40 × 56 cm",
        paper_material: "Hahnemühle German Etching 310g",
        finish: "Trama longa texturizada, numerado a grafite no verso",
        price_cents: 82000,
        currency: "BRL",
        stock_quantity: 5,
        edition_limit: 12,
        is_active: true,
      },
    ],
    context: {
      story:
        "Surgiu da raspagem direta da paleta de vidro após duas semanas de chuva: o instante em que a massa fria de verde interrompeu o plano quente antes que o gesto ficasse previsível.",
      inspiration:
        "O acidente controlado na pintura matérica e a tensão entre cor luminosa e peso mineral.",
      creative_process:
        "A matriz original foi fotografada sob luz rasante lateral para preservar, na fibra do German Etching, a memória tátil das cristas da espátula metálica.",
      artistic_intention:
        "Interromper o trabalho no exato momento do atrito — recusar o acabamento domesticado em favor da energia bruta do encontro entre pigmentos.",
      references_note:
        "Documentada em detalhes no relato de processo 'Quando interromper uma pintura antes que ela fique educada demais'.",
    },
    related_artwork_slugs: ["vigilia-botanica-i", "vigilia-no-bosque"],
    related_post_slugs: ["quando-interromper-uma-pintura"],
    is_demo: true,
  },
  {
    id: "art-pastoral-do-meio-dia",
    slug: "pastoral-do-meio-dia",
    collection_slug: "estudos-de-campo",
    title: "Pastoral do Meio-Dia",
    subtitle: "Suspensão acústica e luz morna sob copas altas",
    year: "2025",
    technique: "Impressão pigmentada sobre Canson Rag Photographique 310g",
    edition_type: "limited",
    edition_total: 20,
    is_available: true,
    is_macro_featured: false,
    primary_media: MEDIA.obra03,
    gallery_media: [MEDIA.obra03],
    variants: [
      {
        id: "var-pm-3042",
        sku: "ISK-PM-3042",
        label: "30 × 42 cm · Canson Rag 310g",
        dimensions_cm: "30 × 42 cm",
        paper_material: "Canson Rag Photographique 310g (sem alvejantes ópticos)",
        finish: "Fosco mineral de tom marfim natural",
        price_cents: 59000,
        currency: "BRL",
        stock_quantity: 8,
        edition_limit: 20,
        is_active: true,
      },
    ],
    context: {
      story:
        "Investigação sobre a hora quieta logo após o meio-dia, quando a sombra das árvores perde o frescor azulado da manhã e ganha temperatura de terra úmida.",
      inspiration:
        "Gravuras de paisagem do início do século XIX onde figuras, animais e árvores compartilham a mesma poeira luminosa.",
      creative_process:
        "Impressa sobre papel de trapo inteiramente livre de branqueadores ópticos para que o céu guarde o tom quente natural da fibra ao longo das décadas.",
      artistic_intention:
        "Evitar protagonismo heroico na paisagem, enfatizando apenas a coexistência silenciosa sob o calor.",
      references_note:
        "Conectada à referência sobre papéis de algodão sem alvejantes ópticos.",
    },
    related_artwork_slugs: ["estudo-ornitologico-iii"],
    related_post_slugs: ["temperatura-do-algodao-cru"],
    is_demo: true,
  },
  {
    id: "art-estudo-ornitologico-iii",
    slug: "estudo-ornitologico-iii",
    collection_slug: "estudos-de-campo",
    title: "Estudo Ornitológico III",
    subtitle: "Três aves em ramo sob amplo campo marfim intocado",
    year: "2025",
    technique: "Gravura pigmentada sobre Hahnemühle William Turner 310g",
    edition_type: "unique",
    edition_total: 1,
    is_available: false,
    is_macro_featured: false,
    primary_media: MEDIA.obra04,
    gallery_media: [MEDIA.obra04],
    variants: [
      {
        id: "var-eo3-unique",
        sku: "ISK-EO3-2535",
        label: "25 × 35 cm · Prova única de arquivo",
        dimensions_cm: "25 × 35 cm",
        paper_material: "Hahnemühle William Turner 310g",
        finish: "Prova única · Acervo particular",
        price_cents: 120000,
        currency: "BRL",
        stock_quantity: 0,
        edition_limit: 1,
        is_active: true,
      },
    ],
    context: {
      story:
        "Terceira prancha inspirada nos cadernos de campo de viajantes naturalistas que registravam aves a partir da observação paciente e da memória do voo.",
      inspiration:
        "Ilustração científica oitocentista e o uso radical do espaço negativo como elemento arquitetônico da folha.",
      creative_process:
        "Setenta por cento do papel William Turner permanece intocado, desacelerando o olhar até o menor gesto do ramo.",
      artistic_intention:
        "Provar que o vazio não é ausência de conteúdo, mas a estrutura que confere gravidade à forma.",
      references_note:
        "Tema central do artigo 'O papel intocado como arquitetura nas pranchas de história natural'.",
      personal_notes:
        "Pertence a acervo particular e permanece na galeria como registro de percurso.",
    },
    related_artwork_slugs: ["pastoral-do-meio-dia"],
    related_post_slugs: ["o-papel-intocado-como-arquitetura"],
    is_demo: true,
  },
  {
    id: "art-vigilia-no-bosque",
    slug: "vigilia-no-bosque",
    collection_slug: "gabinete-noturno",
    title: "Vigília no Bosque",
    subtitle: "Drapeados em azul-prússia e musgo em formato amplo de 350g",
    year: "2026",
    technique: "Pigmento mineral sobre Hahnemühle Museum Etching 350g",
    edition_type: "limited",
    edition_total: 10,
    is_available: true,
    is_macro_featured: true,
    primary_media: MEDIA.obra05,
    gallery_media: [MEDIA.obra05],
    variants: [
      {
        id: "var-vbosque-5070",
        sku: "ISK-VBQ-5070",
        label: "50 × 70 cm · Museum Etching 350g",
        dimensions_cm: "50 × 70 cm",
        paper_material: "Hahnemühle Museum Etching 350g",
        finish: "Formato amplo arquivístico, série numerada de 10",
        price_cents: 94000,
        currency: "BRL",
        stock_quantity: 4,
        edition_limit: 10,
        is_active: true,
      },
    ],
    context: {
      story:
        "Diálogo com a têmpera antiga e as tapeçarias europeias: o peso vertical das árvores e das dobras de tecido constrói uma temporalidade alheia à pressa moderna.",
      inspiration:
        "Tapeçarias de tear manual, pintura figurativa alegórica e arquitetura de interiores sombreados.",
      creative_process:
        "Desenvolvida para grande formato em gramatura 350g, permitindo revelar dezenas de microcamadas translúcidas de musgo e azul-prússia.",
      artistic_intention:
        "Convidar à aproximação física — uma imagem que recompensa quem diminui o passo.",
      references_note:
        "Apresentada em profundidade na publicação contextualizada 'Vigília no Bosque: sobre a tiragem em 350g'.",
    },
    related_artwork_slugs: ["vigilia-botanica-i", "fulgor-mineral"],
    related_post_slugs: ["vigilia-no-bosque-edicao-350g"],
    is_demo: true,
  },
];

const POSTS: readonly Post[] = [
  {
    id: "post-01",
    slug: "o-papel-intocado-como-arquitetura",
    format: "article",
    status: "published",
    title: "O papel intocado como arquitetura nas pranchas de história natural",
    subtitle:
      "O que os desenhistas naturalistas ensinavam ao deixar setenta por cento da folha em silêncio — e como essa lição ecoa no design editorial contemporâneo.",
    excerpt:
      "Ao folhear arquivos de história natural, o que prende o olhar não é apenas o rigor do traço, mas a coragem de sustentar o vazio como estrutura ativa da página.",
    author: AUTHORS.redacao,
    category: CATEGORIES[0],
    tags: [TAGS[4], TAGS[7], TAGS[5]],
    cover_media: MEDIA.obra04,
    cover_aspect: "landscape",
    is_macro_featured: false,
    macro_priority: 0,
    comments_enabled: true,
    reading_time_minutes: 5,
    published_at: "2026-12-14",
    blocks: [
      {
        id: "b-01-1",
        position: 1,
        block_type: "paragraph",
        layout_variant: "default",
        content_text:
          "Antes das lentes teleobjetivas e do fluxo incessante de imagens em alta definição, desenhar uma ave ou uma planta exigia horas de imobilidade seguidas por anotações rápidas de postura, proporção e temperatura de cor. O resultado dessas expedições não era apenas documento científico: era uma lição silenciosa de composição.",
      },
      {
        id: "b-01-2",
        position: 2,
        block_type: "heading",
        layout_variant: "default",
        content_text: "O vazio como tempo de leitura",
      },
      {
        id: "b-01-3",
        position: 3,
        block_type: "paragraph",
        layout_variant: "default",
        content_text:
          "Quando setenta por cento de uma folha permanece marfim, o olho desacelera involuntariamente. O espaço negativo deixa de ser sobra de margem e passa a operar como a pausa em uma peça de câmara: é ele quem dá peso ao menor graveto e dignidade à linha desenhada.",
      },
      {
        id: "b-01-4",
        position: 4,
        block_type: "quote",
        layout_variant: "wide",
        content_text:
          "A margem generosa não separa o leitor da imagem — ela cria a distância exata para que a imagem possa respirar e existir sem competir por atenção.",
        secondary_text: "Caderno editorial RUÍDO",
      },
      {
        id: "b-01-5",
        position: 5,
        block_type: "artwork_callout",
        layout_variant: "default",
        artwork_slug: "estudo-ornitologico-iii",
        content_text:
          "Esta investigação estrutural deu origem diretamente à prancha Estudo Ornitológico III, preservada no arquivo da galeria.",
      },
      {
        id: "b-01-6",
        position: 6,
        block_type: "paragraph",
        layout_variant: "default",
        content_text:
          "Trazer essa lógica para o ambiente digital significa recusar grades saturadas e cards equivalentes disputando o mesmo pixel. Organizar um espaço cultural na rede também é decidir o que fica em silêncio ao redor das ideias.",
      },
    ],
    related_artist_slugs: ["atelie-iskra"],
    related_project_slugs: ["caderno-botanico-tiragem"],
    related_artwork_slugs: ["estudo-ornitologico-iii"],
    related_post_slugs: [
      "camara-escura-cinco-tempos-de-luz",
      "contra-a-pressa-das-vitrines",
    ],
    is_demo: true,
  },
  {
    id: "post-02",
    slug: "camara-escura-cinco-tempos-de-luz",
    format: "visual_essay",
    status: "published",
    title: "Câmara escura: cinco tempos de luz sobre pigmento mineral",
    subtitle:
      "Uma sequência visual sobre como a mudança de luz natural transforma a leitura de superfícies foscas ao longo do dia.",
    excerpt:
      "Ensaio conduzido por imagens em proporções variadas — do preto aveludado das flores noturnas à poeira dourada do meio-dia.",
    author: AUTHORS.atelie,
    category: CATEGORIES[0],
    tags: [TAGS[1], TAGS[2], TAGS[0]],
    cover_media: MEDIA.obra01,
    cover_aspect: "wide",
    is_macro_featured: true,
    macro_priority: 1,
    comments_enabled: false,
    reading_time_minutes: 3,
    published_at: "2026-12-11",
    blocks: [
      {
        id: "b-02-1",
        position: 1,
        block_type: "paragraph",
        layout_variant: "default",
        content_text:
          "Nenhuma impressão sobre algodão possui uma única aparência definitiva. Ela responde à hora da manhã, à inclinação da janela e à temperatura das paredes ao redor.",
      },
      {
        id: "b-02-2",
        position: 2,
        block_type: "image",
        layout_variant: "wide",
        media: MEDIA.obra01,
        caption: "01 · Sombra densa — absorção de claridade oblíqua sem reflexo especular.",
        credit: "Acervo RUÍDO · Demonstração",
      },
      {
        id: "b-02-3",
        position: 3,
        block_type: "gallery",
        layout_variant: "pair",
        gallery_media: [MEDIA.obra03, MEDIA.obra05],
        caption: "02 e 03 · Do calor suspenso do campo aberto ao interior sombreado do bosque.",
      },
      {
        id: "b-02-4",
        position: 4,
        block_type: "paragraph",
        layout_variant: "default",
        content_text:
          "Observar as obras lado a lado sem filtros digitais revela a continuidade silenciosa entre temas aparentemente opostos: todos partem da mesma busca por matéria e quietude.",
      },
    ],
    related_artist_slugs: ["atelie-iskra"],
    related_project_slugs: ["caderno-botanico-tiragem"],
    related_artwork_slugs: ["vigilia-botanica-i", "pastoral-do-meio-dia", "vigilia-no-bosque"],
    related_post_slugs: ["o-papel-intocado-como-arquitetura"],
    is_demo: true,
  },
  {
    id: "post-03",
    slug: "quando-interromper-uma-pintura",
    format: "process",
    status: "published",
    title: "Quando interromper uma pintura antes que ela fique educada demais",
    subtitle:
      "Bastidores de bancada: a raspagem brusca de verde-ftalo sobre amarelo indiano e a dificuldade de preservar o acaso.",
    excerpt:
      "Existe um instante traiçoeiro no meio de quase todo estudo abstrato em que a mão tenta apaziguar o atrito inicial — e apaga exatamente o que mantinha a imagem viva.",
    author: AUTHORS.atelie,
    category: CATEGORIES[1],
    tags: [TAGS[3], TAGS[1]],
    cover_media: MEDIA.obra02,
    cover_aspect: "editorial",
    is_macro_featured: false,
    macro_priority: 0,
    comments_enabled: true,
    reading_time_minutes: 4,
    published_at: "2026-12-08",
    blocks: [
      {
        id: "b-03-1",
        position: 1,
        block_type: "video_embed",
        layout_variant: "wide",
        media: MEDIA.videoAtelie,
        caption: "Registro silencioso de bancada: luz da manhã sobre a mesa de pigmentos e têmpera fresca.",
      },
      {
        id: "b-03-2",
        position: 2,
        block_type: "paragraph",
        layout_variant: "default",
        content_text:
          "Em Fulgor Mineral, a faixa esmeralda entrou como gesto quase destrutivo para cobrir uma passagem inferior que parecia doce demais. Quando o metal da espátula arrastou o amarelo ainda fresco sobre o vermelhão seco, abriram-se falhas de respiração que nenhum pincel fino conseguiria simular.",
      },
      {
        id: "b-03-3",
        position: 3,
        block_type: "image",
        layout_variant: "default",
        media: MEDIA.obra02,
        caption: "Recorte da superfície registrada sob luz rasante lateral antes das provas em papel.",
      },
      {
        id: "b-03-4",
        position: 4,
        block_type: "artwork_callout",
        layout_variant: "default",
        artwork_slug: "fulgor-mineral",
        content_text: "Ver a edição limitada de Fulgor Mineral e seu contexto completo na galeria.",
      },
    ],
    related_artist_slugs: ["atelie-iskra"],
    related_project_slugs: ["mapoteca-aberta"],
    related_artwork_slugs: ["fulgor-mineral"],
    related_post_slugs: ["conversa-de-bancada-papel-e-ritmo"],
    is_demo: true,
  },
  {
    id: "post-04",
    slug: "contra-a-pressa-das-vitrines",
    format: "note",
    status: "published",
    title: "Contra a pressa das vitrines: notas para quem só veio olhar",
    subtitle: "Nota editorial de publicação própria no feed principal",
    excerpt:
      "Quase tudo na rede empurra o visitante para uma decisão em dois segundos. O RUÍDO propõe exatamente o metabolismo oposto: habitar um parágrafo e uma imagem sem urgência.",
    author: AUTHORS.redacao,
    category: CATEGORIES[2],
    tags: [TAGS[5], TAGS[7]],
    is_macro_featured: false,
    macro_priority: 0,
    comments_enabled: false,
    reading_time_minutes: 2,
    published_at: "2026-12-05",
    blocks: [
      {
        id: "b-04-1",
        position: 1,
        block_type: "paragraph",
        layout_variant: "default",
        content_text:
          "Quase toda interface contemporânea disputa atenção com urgência artificial: banners insistentes, contadores regressivos, janelas que interrompem a leitura antes mesmo da primeira frase terminar.",
      },
      {
        id: "b-04-2",
        position: 2,
        block_type: "paragraph",
        layout_variant: "default",
        content_text:
          "Aqui, algumas obras podem eventualmente mudar de parede e encontrar outra casa; muitas outras existem no arquivo apenas porque fazem parte da pesquisa. Nos dois casos, o convite principal é o mesmo: demorar o olhar.",
      },
    ],
    related_artist_slugs: [],
    related_project_slugs: ["mapoteca-aberta"],
    related_artwork_slugs: [],
    related_post_slugs: ["o-papel-intocado-como-arquitetura"],
    is_demo: true,
  },
  {
    id: "post-05",
    slug: "conversa-de-bancada-papel-e-ritmo",
    format: "interview",
    status: "published",
    title: "Conversa de bancada: sobre cadernos costurados, margem e erro fértil",
    subtitle:
      "Roteiro demonstrativo de formato Entrevista — ilustrando a diagramação de perguntas, respostas e citações no RUÍDO.",
    excerpt:
      "Como o formato de entrevista convive no feed com ensaios e processos: ritmo dialógico, respiro tipográfico e links diretos para projetos relacionados.",
    author: AUTHORS.redacao,
    category: CATEGORIES[2],
    tags: [TAGS[5], TAGS[3]],
    is_macro_featured: false,
    macro_priority: 0,
    comments_enabled: false,
    reading_time_minutes: 4,
    published_at: "2026-12-01",
    blocks: [
      {
        id: "b-05-1",
        position: 1,
        block_type: "paragraph",
        layout_variant: "default",
        content_text:
          "Nota de transparência (conteúdo demonstrativo): este diálogo é um roteiro ilustrativo criado para demonstrar o formato Entrevista da plataforma, sem atribuir declarações fictícias a pessoas reais.",
      },
      {
        id: "b-05-2",
        position: 2,
        block_type: "interview_qa",
        layout_variant: "default",
        content_text:
          "Por que insistir em pequenas tiragens impressas e arquivos lentos quando tudo circula instantaneamente?",
        secondary_text:
          "Porque a velocidade nivela todas as imagens ao mesmo peso. Quando você segura um papel de 300 gramas ou percorre uma página com margem real, o corpo inteiro participa da leitura. A lentidão não é nostalgia — é método de atenção.",
      },
      {
        id: "b-05-3",
        position: 3,
        block_type: "quote",
        layout_variant: "wide",
        content_text:
          "O erro de prova que parecia descartável muitas vezes revela a verdadeira direção de uma série.",
        secondary_text: "Trecho demonstrativo · Formato Entrevista",
      },
      {
        id: "b-05-4",
        position: 4,
        block_type: "interview_qa",
        layout_variant: "default",
        content_text:
          "Como um caderno editorial pode abrigar fotografia, música, arquitetura e pintura sem virar uma colagem desconexa?",
        secondary_text:
          "Pelo olhar de quem organiza a mesa. Disciplinas diferentes conversam quando a pergunta por trás delas é comum: como a luz, a forma e o tempo constroem presença.",
      },
    ],
    related_artist_slugs: ["oficina-margem-demo"],
    related_project_slugs: ["caderno-botanico-tiragem"],
    related_artwork_slugs: [],
    related_post_slugs: ["quando-interromper-uma-pintura"],
    is_demo: true,
  },
  {
    id: "post-06",
    slug: "descoberta-cadernos-vernaculares-e-edicoes-independentes",
    format: "discovery",
    status: "published",
    title: "Descoberta: pequenas editoras independentes e a estética da margem viva",
    subtitle:
      "Um recorte curatorial sobre projetos gráficos que devolvem tato, imperfeição e autoria às publicações culturais.",
    excerpt:
      "Entre a risografia, a costura aparente e o papel sem branqueadores, pequenas oficinas reinventam o modo como ideias circulam fora dos circuitos corporativos.",
    author: AUTHORS.redacao,
    category: CATEGORIES[3],
    tags: [TAGS[5], TAGS[2]],
    is_macro_featured: false,
    macro_priority: 0,
    comments_enabled: false,
    reading_time_minutes: 3,
    published_at: "2026-11-26",
    blocks: [
      {
        id: "b-06-1",
        position: 1,
        block_type: "paragraph",
        layout_variant: "default",
        content_text:
          "Publicações independentes raramente tentam parecer neutras ou industriais. Sua força está justamente nas decisões visíveis: a escolha de uma tipografia expressiva, a proporção incomum do caderno, o intervalo inesperado entre uma imagem e um parágrafo.",
      },
      {
        id: "b-06-2",
        position: 2,
        block_type: "reference_link",
        layout_variant: "default",
        content_text: "Explorar o projeto Caderno Botânico no RUÍDO",
        secondary_text: "Exemplo de interligação entre Descoberta e Projeto Cultural.",
        external_url: "/projetos/caderno-botanico-tiragem",
      },
    ],
    related_artist_slugs: ["oficina-margem-demo"],
    related_project_slugs: ["caderno-botanico-tiragem"],
    related_artwork_slugs: [],
    related_post_slugs: ["temperatura-do-algodao-cru"],
    is_demo: true,
  },
  {
    id: "post-07",
    slug: "temperatura-do-algodao-cru",
    format: "reference",
    status: "published",
    title: "A temperatura do algodão cru contra o branco artificial",
    subtitle:
      "Referência técnica e material sobre papéis de trapo, envelhecimento orgânico e fidelidade cromática.",
    excerpt:
      "Por que papéis livres de alvejantes ópticos preservam a harmonia das meias-tintas e conversam com a luz natural ao longo das décadas.",
    author: AUTHORS.atelie,
    category: CATEGORIES[4],
    tags: [TAGS[0], TAGS[2]],
    cover_media: MEDIA.obra03,
    cover_aspect: "landscape",
    is_macro_featured: false,
    macro_priority: 0,
    comments_enabled: false,
    reading_time_minutes: 3,
    published_at: "2026-11-18",
    blocks: [
      {
        id: "b-07-1",
        position: 1,
        block_type: "paragraph",
        layout_variant: "default",
        content_text:
          "Papéis industriais frequentemente recebem alvejantes ópticos para parecerem intensamente frios sob luz fluorescente. Com o tempo, esse aditivo se degrada de modo desigual e rompe o equilíbrio das zonas claras.",
      },
      {
        id: "b-07-2",
        position: 2,
        block_type: "paragraph",
        layout_variant: "default",
        content_text:
          "Trabalhar sobre 100% algodão sem branqueadores significa partir de um marfim honesto que acompanha a luz da tarde em vez de lutar contra ela.",
      },
      {
        id: "b-07-3",
        position: 3,
        block_type: "artwork_callout",
        layout_variant: "default",
        artwork_slug: "pastoral-do-meio-dia",
        content_text:
          "Pastoral do Meio-Dia foi impressa em Canson Rag Photographique 310g seguindo exatamente esse critério material.",
      },
    ],
    related_artist_slugs: ["atelie-iskra"],
    related_project_slugs: ["mapoteca-aberta"],
    related_artwork_slugs: ["pastoral-do-meio-dia"],
    related_post_slugs: ["descoberta-cadernos-vernaculares-e-edicoes-independentes"],
    is_demo: true,
  },
  {
    id: "post-08",
    slug: "vigilia-no-bosque-edicao-350g",
    format: "commercial",
    status: "published",
    title: "Vigília no Bosque: sobre a tiragem em 350g e a lentidão da observação",
    subtitle:
      "Apresentação contextualizada de edição limitada em formato 50 × 70 cm disponível na Galeria RUÍDO.",
    excerpt:
      "Como o formato amplo em Museum Etching 350g revela microcamadas de azul-prússia e musgo que permanecem invisíveis em telas pequenas.",
    author: AUTHORS.atelie,
    category: CATEGORIES[5],
    tags: [TAGS[6], TAGS[0], TAGS[1]],
    cover_media: MEDIA.obra05,
    cover_aspect: "editorial",
    is_macro_featured: false,
    macro_priority: 0,
    comments_enabled: false,
    reading_time_minutes: 3,
    published_at: "2026-11-12",
    blocks: [
      {
        id: "b-08-1",
        position: 1,
        block_type: "paragraph",
        layout_variant: "default",
        content_text:
          "No RUÍDO, uma edição só entra na galeria depois de habitar o caderno de pesquisa. Vigília no Bosque nasceu do estudo de drapeados tratados como arquitetura silenciosa no interior de uma clareira fechada.",
      },
      {
        id: "b-08-2",
        position: 2,
        block_type: "image",
        layout_variant: "wide",
        media: MEDIA.obra05,
        caption: "Vigília no Bosque — formato 50 × 70 cm, série numerada de 10 exemplares.",
      },
      {
        id: "b-08-3",
        position: 3,
        block_type: "artwork_callout",
        layout_variant: "default",
        artwork_slug: "vigilia-no-bosque",
        content_text:
          "Consulte ficha técnica completa, contexto artístico e disponibilidade da edição na Galeria RUÍDO.",
      },
    ],
    related_artist_slugs: ["atelie-iskra"],
    related_project_slugs: ["mapoteca-aberta"],
    related_artwork_slugs: ["vigilia-no-bosque", "vigilia-botanica-i"],
    related_post_slugs: ["camara-escura-cinco-tempos-de-luz"],
    is_demo: true,
  },
];

/**
 * `editorial_notes` — estrutura independente destinada exclusivamente à área
 * complementar menor da homepage. Não duplica as publicações de `posts`.
 */
const EDITORIAL_NOTES: readonly EditorialNote[] = [
  {
    id: "en-01",
    note_kind: "observation",
    published_at: "2026-12-14",
    body: "Luz de fim de tarde sobre papel 310g sem vidro: o preto mineral absorve a claridade da janela e cria profundidade quase escultórica.",
    related_artwork_slug: "vigilia-botanica-i",
    is_demo: true,
  },
  {
    id: "en-02",
    note_kind: "recommendation",
    published_at: "2026-12-12",
    body: "Vale revisitar pranchas naturalistas do século XIX observando não o desenho central, mas a proporção de vazio deixada ao redor.",
    related_post_slug: "o-papel-intocado-como-arquitetura",
    is_demo: true,
  },
  {
    id: "en-03",
    note_kind: "curatorial",
    published_at: "2026-12-09",
    body: "A galeria do RUÍDO segue o princípio inverso das lojas convencionais: cada print carrega primeiro sua história e seu processo.",
    related_artwork_slug: "vigilia-no-bosque",
    is_demo: true,
  },
  {
    id: "en-04",
    note_kind: "event",
    published_at: "2026-12-06",
    body: "Mapoteca aberta em preparação para janeiro: tarde calma para folhear provas de cor e cadernos preparatórios fora da tela.",
    is_demo: true,
  },
  {
    id: "en-05",
    note_kind: "reflection",
    published_at: "2026-12-03",
    body: "Toda criação começa com um gesto que rompe a superfície — às vezes é uma linha de livro, outras vezes um erro inesperado na espátula.",
    related_post_slug: "quando-interromper-uma-pintura",
    is_demo: true,
  },
];

const MACRO_HIGHLIGHTS: readonly MacroHighlight[] = [
  {
    id: "macro-01",
    kind: "artwork",
    kicker: "Exibição Macro · Obra",
    meta: "Edição limitada · 2026",
    title: "Vigília Botânica Nº I",
    summary:
      "Flores de estações distintas reunidas sob câmara escura — pigmento mineral sobre algodão 308g.",
    href: "/galeria/vigilia-botanica-i",
    media: MEDIA.obra01,
    aspect: "portrait",
    is_demo: true,
  },
  {
    id: "macro-02",
    kind: "collection",
    kicker: "Exibição Macro · Coleção",
    meta: "Gabinete Noturno",
    title: "Fulgor Mineral & Vigília no Bosque",
    summary:
      "Recorte visual da coleção Gabinete Noturno: matéria, drapeado e fidelidade cromática absoluta.",
    href: "/galeria",
    media: MEDIA.obra02,
    aspect: "portrait",
    is_demo: true,
  },
  {
    id: "macro-03",
    kind: "exhibition",
    kicker: "Exibição Macro · Arquivo",
    meta: "JAN — MAR 2027",
    title: "O Silêncio do Algodão",
    summary:
      "Mostra demonstrativa em preparação reunindo pranchas naturalistas, cadernos de bancada e provas sem vidro.",
    href: "/explorar?section=exhibitions",
    media: MEDIA.obra04,
    aspect: "portrait",
    is_demo: true,
  },
];

export const demoContentRepository: ContentRepository = {
  getPublishedPosts: () => POSTS.filter((p) => p.status === "published"),
  getPostBySlug: (slug) =>
    POSTS.find((p) => p.slug === slug && p.status === "published") ?? null,
  getEditorialNotes: () => EDITORIAL_NOTES,
  getMacroHighlights: () => MACRO_HIGHLIGHTS,
  getCategories: () => CATEGORIES,
  getTags: () => TAGS,
  getArtists: () => ARTISTS,
  getArtistBySlug: (slug) => ARTISTS.find((a) => a.slug === slug) ?? null,
  getProjects: () => PROJECTS,
  getProjectBySlug: (slug) => PROJECTS.find((p) => p.slug === slug) ?? null,
  getExhibitions: () => EXHIBITIONS,
  getReferences: () => REFERENCES,
  getCollections: () => COLLECTIONS,
  getCollectionBySlug: (slug) =>
    COLLECTIONS.find((c) => c.slug === slug) ?? null,
  getArtworks: () => ARTWORKS,
  getArtworkBySlug: (slug) => ARTWORKS.find((a) => a.slug === slug) ?? null,
};
