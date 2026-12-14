export type ArtworkStatus = "available" | "private_collection";

export interface Artwork {
  id: string;
  title: string;
  year: string;
  technique: string;
  dimensions: string;
  edition: string;
  status: ArtworkStatus;
  price?: number;
  imageSrc: string;
  imageAlt: string;
  editorialSummary: string;
  curatorialNote: string[];
  shippingSummary: string;
}

export type FeedBlockId = "noticias" | "quadros" | "arquivo";

export interface FeedBlock {
  id: FeedBlockId;
  label: string;
  description: string;
}

export interface FeedPost {
  id: string;
  blockId: FeedBlockId;
  date: string;
  readingTime: string;
  tag: string;
  title: string;
  excerpt: string;
  content: string[];
  imageSrc?: string;
  imageAlt?: string;
  imageCaption?: string;
  relatedArtworkId?: string;
  relatedArtworkPrompt?: string;
}

export interface StudioMeta {
  name: string;
  subtitle: string;
  intro: string;
  location: string;
  videoSrc: string;
  videoTitle: string;
  videoLabel: string;
  whatsappNumber: string;
  email: string;
  shippingDetails: string;
  pickupDetails: string;
}

/**
 * Metadados editoriais e canais de contato do espaço Iskra.
 */
export const STUDIO_META: StudioMeta = {
  name: "Iskra",
  subtitle: "Caderno de pesquisa & arquivo visual",
  intro:
    "Notas de pintura, estudos sobre papel, leituras de história natural e registros de ateliê.",
  location: "São Paulo",
  videoSrc: "/feed/bastidores-atelie.mp4",
  videoTitle: "Luz da manhã sobre a mesa de pigmentos e têmpera fresca.",
  videoLabel: "Registro de ateliê · Dezembro",
  whatsappNumber: "5511999999999",
  email: "atelie@iskra.art.br",
  shippingDetails:
    "Envio cuidadoso em cilindro arquivístico rígido com folha glassine de pH neutro e registro assinado da série.",
  pickupDetails:
    "Encontro presencial no ateliê em São Paulo mediante conversa prévia, permitindo ver o papel fora da moldura.",
};

export const FEED_BLOCKS: readonly FeedBlock[] = [
  {
    id: "noticias",
    label: "Acontecimentos",
    description: "Exposições, encontros de ateliê e acontecimentos recentes",
  },
  {
    id: "quadros",
    label: "Estudos & Processos",
    description: "Experimentações cromáticas, falhas férteis e conversas de pintura",
  },
  {
    id: "arquivo",
    label: "Referências & Arquivo",
    description: "Leituras históricas, papéis de trapo e anotações de pesquisa",
  },
];

export const ARTWORKS: readonly Artwork[] = [
  {
    id: "vigilia-botanica-i",
    title: "Vigília Botânica Nº I",
    year: "2026",
    technique: "Pigmento mineral sobre algodão Hahnemühle Photo Rag 308g",
    dimensions: "30 × 42 cm",
    edition: "Série de 15 exemplares",
    status: "available",
    price: 680,
    imageSrc: "/artworks/obra-01.jpg",
    imageAlt:
      "Composição floral sobre fundo noturno profundo com tulipas listradas, íris azul e papoulas vermelhas em vaso de bronze.",
    editorialSummary:
      "Um arranjo impossível de estações distintas: flores de primavera e fim de verão reunidas sob a mesma câmara escura, à maneira dos gabinetes flamengos do século XVII.",
    curatorialNote: [
      "Comecei este estudo observando como os pintores botânicos de Antuérpia e Utrecht reuniam, num único vaso, espécies que jamais abririam na mesma semana do ano. Cada pintura funcionava menos como retrato fiel de uma mesa e mais como arquivo imaginário contra a passagem rápida das flores.",
      "Aqui, a escuridão profunda do fundo não opera como vazio dramático, mas como silêncio óptico necessário para sustentar o vermelho-cádmio das papoulas e o azul quase noturno da íris superior.",
      "Na transposição para a folha fosca de algodão, busquei um preto aveludado que absorve a claridade oblíqua da janela sem devolver brilho especular.",
    ],
    shippingSummary: "Série assinada no ateliê, conservada sem moldura.",
  },
  {
    id: "fulgor-mineral",
    title: "Fulgor Mineral",
    year: "2026",
    technique: "Estudo a partir de acrílica e espátula sobre German Etching 310g",
    dimensions: "40 × 56 cm",
    edition: "Série de 12 exemplares",
    status: "available",
    price: 820,
    imageSrc: "/artworks/obra-02.jpg",
    imageAlt:
      "Abstração vertical intensa com planos em amarelo indiano, laranja queimado e massa espessa verde-esmeralda.",
    editorialSummary:
      "Nascida da raspagem direta da paleta de vidro após duas semanas chuvosas: o instante exato em que o verde-ftalo interrompe o campo solar antes que o gesto se torne domesticado.",
    curatorialNote: [
      "Fulgor Mineral surgiu de sobras espessas acumuladas na lâmina ao fim de outros dois trabalhos descartados. Quando a massa fria de verde invadiu a parede quente de amarelo indiano e vermelhão, interrompi a sessão imediatamente — qualquer pincelada adicional tentaria apaziguar o atrito que mantém a imagem viva.",
      "A reprodução foi pensada sobre papel German Etching de trama longa para preservar, na superfície felpuda da fibra, a memória tátil das cristas deixadas pela espátula metálica.",
    ],
    shippingSummary: "Exemplar numerado a grafite no verso.",
  },
  {
    id: "pastoral-do-meio-dia",
    title: "Pastoral do Meio-Dia",
    year: "2025",
    technique: "Impressão pigmentada sobre Canson Rag Photographique 310g",
    dimensions: "30 × 42 cm",
    edition: "Série de 20 exemplares",
    status: "available",
    price: 590,
    imageSrc: "/artworks/obra-03.jpg",
    imageAlt:
      "Paisagem campestre banhada por luz quente sob árvores altas, com caminho de terra e rebanho em repouso.",
    editorialSummary:
      "Investigação sobre a suspensão acústica logo após o meio-dia, quando a sombra das copas perde o azul da manhã e adquire temperatura de terra úmida e chá preto.",
    curatorialNote: [
      "Nas gravuras inglesas e francesas de paisagem do início do Oitocentos, sempre me intrigou a maneira como figuras humanas, animais e troncos parecem feitos da mesma poeira luminosa. Não há protagonismo heroico; apenas coexistência sob o calor.",
      "Optamos por papel de algodão inteiramente livre de alvejantes ópticos para que as zonas claras do céu guardem o marfim natural do trapo ao longo das décadas.",
    ],
    shippingSummary: "Exemplares remanescentes da pasta de 2025.",
  },
  {
    id: "estudo-ornitologico-iii",
    title: "Estudo Ornitológico III",
    year: "2025",
    technique: "Gravura pigmentada sobre Hahnemühle William Turner 310g",
    dimensions: "25 × 35 cm",
    edition: "Prova única de arquivo",
    status: "private_collection",
    imageSrc: "/artworks/obra-04.jpg",
    imageAlt:
      "Prancha naturalista sobre fundo marfim amplo apresentando três aves pousadas em ramo de folhas verdes.",
    editorialSummary:
      "Terceira prancha dedicada aos cadernos de campo de viajantes naturalistas que desenhavam aves a partir da memória imediata do voo. O vazio marfim ocupa setenta por cento da composição.",
    curatorialNote: [
      "Antes da lente teleobjetiva, registrar um pássaro exigia horas de imobilidade seguidas por anotações rápidas de postura e proporção. O que resta nessas pranchas antigas é uma síntese entre rigor anatômico e lembrança afetiva do movimento.",
      "Deixar a maior parte do papel William Turner intocada foi uma decisão estrutural: o campo em branco desacelera o olho e dá gravidade a cada pequena folha do ramo.",
      "Esta prova pertence hoje a uma coleção particular em Curitiba e permanece aqui como parte indissociável do percurso da série.",
    ],
    shippingSummary: "Acervo particular — registro permanente do arquivo Iskra.",
  },
  {
    id: "vigilia-no-bosque",
    title: "Vigília no Bosque",
    year: "2026",
    technique: "Pigmento mineral sobre Hahnemühle Museum Etching 350g",
    dimensions: "50 × 70 cm",
    edition: "Série de 10 exemplares",
    status: "available",
    price: 940,
    imageSrc: "/artworks/obra-05.jpg",
    imageAlt:
      "Cena figurativa alegórica em bosque denso com vestes drapeadas em azul-prússia, ocre e verde-musgo.",
    editorialSummary:
      "Diálogo com a têmpera antiga e as tapeçarias pré-rafaelitas: o drapeado das vestes tratado como arquitetura silenciosa no interior de uma clareira fechada.",
    curatorialNote: [
      "Ao revisitar os estudos de Edward Burne-Jones e as tapeçarias de Morris & Co., percebi como o ritmo vertical das árvores e o peso das dobras de tecido constroem uma temporalidade própria, alheia à pressa narrativa moderna.",
      "Trabalhada em formato amplo sobre gramatura de 350g, esta peça pede observação próxima: nas áreas de musgo e azul-prússia há dezenas de microcamadas translúcidas que só se revelam fora das telas pequenas.",
    ],
    shippingSummary: "Formato maior do arquivo atual (50 × 70 cm).",
  },
];

export const FEED_POSTS: readonly FeedPost[] = [
  {
    id: "sabado-de-mapoteca-aberta",
    blockId: "noticias",
    date: "14 DEZ 2026",
    readingTime: "2 min",
    tag: "Ateliê aberto",
    title: "Tarde de mapoteca aberta: ver o peso do papel fora do vidro",
    excerpt:
      "Em janeiro abriremos as gavetas de estudo para uma conversa calma sobre provas descartadas, papéis de trapo e processos em curso.",
    content: [
      "Observar uma imagem apenas pelo vidro retroiluminado de uma tela esconde metade da sua existência física: o relevo seco da fibra de 350 gramas, a barba irregular da folha rasgada à régua e a forma como o pigmento mineral penetra no algodão sem criar película plástica.",
      "No segundo sábado de janeiro abriremos a mesa grande do ateliê para quem quiser folhear cadernos preparatórios, provas de cor que deram errado e matrizes da série Vigília no Bosque. Não é vernissage nem evento comercial — apenas café passado e conversa de ofício.",
    ],
    relatedArtworkId: "vigilia-no-bosque",
    relatedArtworkPrompt: "Observar Vigília no Bosque na área principal",
  },
  {
    id: "publicacao-caderno-inverno",
    blockId: "noticias",
    date: "06 DEZ 2026",
    readingTime: "2 min",
    tag: "Publicação",
    title: "Notas sobre a pequena tiragem impressa do caderno botânico",
    excerpt:
      "Reunimos doze páginas costuradas à mão documentando referências de herbários seiscentistas e anotações de luz noturna.",
    content: [
      "Durante a preparação de Vigília Botânica Nº I, acumulei dezenas de recortes sobre a chamada tulipomania holandesa e os catálogos pintados em guache para colecionadores que nunca chegavam a possuir os bulbos reais.",
      "Essas anotações acabaram virando um pequeno livreto costurado em linha crua na bancada. Algumas páginas desse estudo seguem transcritas aqui no arquivo digital à medida que avançamos para a segunda prancha da série.",
    ],
    relatedArtworkId: "vigilia-botanica-i",
    relatedArtworkPrompt: "Ver Vigília Botânica Nº I ao lado",
  },
  {
    id: "sobre-a-espatula-e-o-acaso",
    blockId: "quadros",
    date: "29 NOV 2026",
    readingTime: "3 min",
    tag: "Processo",
    title: "Quando interromper uma pintura antes que ela fique educada demais",
    excerpt:
      "A raspagem brusca de verde-ftalo sobre amarelo indiano e a dificuldade de preservar o acidente na superfície.",
    imageSrc: "/artworks/obra-02.jpg",
    imageAlt: "Detalhe cromático do estudo Fulgor Mineral",
    imageCaption: "Registro de superfície · raspagem a espátula sobre fundo quente.",
    content: [
      "Existe um instante traiçoeiro no meio de quase toda pintura abstrata em que a mão tenta resolver a tensão inicial usando truques já conhecidos. O quadro começa a ficar equilibrado, bem-comportado — e perde toda a necessidade de existir.",
      "Em Fulgor Mineral, a faixa esmeralda entrou como gesto quase destrutivo para cobrir uma passagem inferior que parecia doce demais. Quando o metal arrastou o amarelo ainda fresco sobre o vermelhão seco, abriram-se falhas de respiração que nenhum pincel fino conseguiria simular.",
      "Guardar essa aspereza exigiu fotografar a pintura sob luz rasante lateral antes de iniciar qualquer prova sobre papel.",
    ],
    relatedArtworkId: "fulgor-mineral",
    relatedArtworkPrompt: "Contemplar Fulgor Mineral na exibição principal",
  },
  {
    id: "silencio-nas-pranchas-naturalistas",
    blockId: "quadros",
    date: "21 NOV 2026",
    readingTime: "3 min",
    tag: "Composição",
    title: "O papel intocado como arquitetura nas pranchas de história natural",
    excerpt:
      "O que os desenhistas científicos do século XIX ensinavam ao deixar setenta por cento da folha em silêncio.",
    content: [
      "Folheando arquivos de ornitologia oitocentista, o que mais prende o olhar não é apenas o rigor das penas, mas a coragem de manter quase toda a extensão da folha completamente vazia.",
      "Aquele marfim silencioso ao redor das aves funciona como a pausa numa partitura de câmara: dá escala ao menor graveto. Foi essa relação entre figura contida e campo aberto que estruturou o Estudo Ornitológico III e que orienta o próprio respiro desta página.",
    ],
    relatedArtworkId: "estudo-ornitologico-iii",
    relatedArtworkPrompt: "Revisitar Estudo Ornitológico III",
  },
  {
    id: "papeis-de-trapo-e-envelhecimento",
    blockId: "arquivo",
    date: "12 NOV 2026",
    readingTime: "2 min",
    tag: "Materiais",
    title: "A temperatura do algodão cru contra o branco artificial",
    excerpt:
      "Por que evitamos alvejantes ópticos e preferimos papéis que envelhecem junto com a luz da casa.",
    content: [
      "Papéis industriais costumam receber alvejantes ópticos para parecerem intensamente frios e brilhantes sob lâmpadas fluorescentes. Com o passar dos anos, esse aditivo recua de maneira desigual e quebra a harmonia das meias-tintas.",
      "Nos estudos de paisagem como Pastoral do Meio-Dia, trabalhamos exclusivamente sobre trapo de algodão sem branqueadores. O suporte já parte de um tom morno de casca de ovo e conversa com a luz natural da tarde em vez de lutar contra ela.",
    ],
    relatedArtworkId: "pastoral-do-meio-dia",
    relatedArtworkPrompt: "Abrir Pastoral do Meio-Dia na área principal",
  },
  {
    id: "por-que-manter-um-arquivo-pessoal",
    blockId: "arquivo",
    date: "02 NOV 2026",
    readingTime: "2 min",
    tag: "Caderno",
    title: "Contra a pressa das vitrines: notas para quem só veio olhar",
    excerpt:
      "Sobre construir um lugar na rede onde um quadro e um parágrafo possam ser habitados sem urgência.",
    content: [
      "Quase tudo na internet contemporânea empurra o visitante para uma decisão imediata: clicar, assinar, adicionar a uma sacola, passar para o próximo item em dois segundos. A pintura pede exatamente o metabolismo oposto.",
      "A Iskra foi pensada como extensão aberta da mesa do ateliê. Algumas obras reunidas aqui podem, eventualmente, mudar de parede e encontrar outra casa; muitas outras estão aqui apenas porque fazem parte da pesquisa. Nos dois casos, o convite principal é o mesmo: demorar o olhar.",
    ],
  },
];

export function formatCurrencyBRL(value: number): string {
  return new Intl.NumberFormat("pt-BR", {
    style: "currency",
    currency: "BRL",
    minimumFractionDigits: 0,
    maximumFractionDigits: 0,
  }).format(value);
}

export function buildDirectWhatsAppUrl(
  artwork: Artwork,
  fulfillment: "shipping" | "pickup",
  note?: string
): string {
  const priceText =
    artwork.price !== undefined ? formatCurrencyBRL(artwork.price) : "sob consulta";
  const methodText =
    fulfillment === "pickup"
      ? "Encontro / retirada no ateliê (SP)"
      : "Envio em cilindro arquivístico";
  const cleanNote = note?.trim() ? `\nNota: ${note.trim()}` : "";

  const text = `Olá, Iskra. Escrevo a partir do arquivo online sobre a obra "${artwork.title}" (${artwork.year}, ${artwork.dimensions} — ${priceText}).\nPreferência: ${methodText}.${cleanNote}`;
  const params = new URLSearchParams({ text });
  return `https://wa.me/${STUDIO_META.whatsappNumber}?${params.toString()}`;
}

export function buildDirectMailtoUrl(
  artwork: Artwork,
  fulfillment: "shipping" | "pickup",
  note?: string
): string {
  const priceText =
    artwork.price !== undefined ? formatCurrencyBRL(artwork.price) : "sob consulta";
  const methodText =
    fulfillment === "pickup"
      ? "Encontro / retirada no ateliê (SP)"
      : "Envio em cilindro arquivístico";
  const cleanNote = note?.trim() ? `\nNota: ${note.trim()}` : "";

  const subject = `Consulta sobre obra — ${artwork.title} (${artwork.year})`;
  const body = `Olá, Iskra,\n\nGostaria de conversar sobre a disponibilidade da obra:\n\n• Obra: ${artwork.title} (${artwork.year})\n• Técnica: ${artwork.technique}\n• Dimensões: ${artwork.dimensions}\n• Referência: ${priceText}\n• Preferência: ${methodText}${cleanNote}\n\nUm abraço,`;

  const params = new URLSearchParams({ subject, body });
  return `mailto:${STUDIO_META.email}?${params.toString().replace(/\+/g, "%20")}`;
}
