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
  relatedArtworkId?: string;
  relatedArtworkPrompt?: string;
}

export interface StudioMeta {
  name: string;
  subtitle: string;
  location: string;
  videoSrc: string;
  videoLabel: string;
  whatsappNumber: string;
  email: string;
  shippingDetails: string;
  pickupDetails: string;
}

/**
 * Metadados centrais do ateliê e canais de venda direta (zero cadastro).
 * Substitua `whatsappNumber`, `email` e `videoSrc` pelos dados finais de produção.
 */
export const STUDIO_META: StudioMeta = {
  name: "ISKRA",
  subtitle: "ATELIÊ & CADERNO EDITORIAL",
  location: "SÃO PAULO · BR",
  videoSrc: "/feed/bastidores-atelie.mp4",
  videoLabel: "REGISTRO DE BANCADA · PREPARO DE PIGMENTOS",
  whatsappNumber: "5511999999999",
  email: "atelie@iskra.art.br",
  shippingDetails:
    "Expedição nacional em até 4 dias úteis em tubo arquivístico rígido, protegido por folha glassine ácido-neutra e acompanhado de certificado numerado e assinado.",
  pickupDetails:
    "Retirada presencial no ateliê em São Paulo mediante horário combinado após a confirmação, com inspeção da tiragem em bancada.",
};

export const FEED_BLOCKS: readonly FeedBlock[] = [
  {
    id: "noticias",
    label: "NOTÍCIAS",
    description: "Tiragens abertas, mostras e avisos do ateliê",
  },
  {
    id: "quadros",
    label: "QUADROS",
    description: "Processo pictórico, conversas e referências visuais",
  },
  {
    id: "arquivo",
    label: "ARQUIVO / NOTAS",
    description: "Caderno de bordo, papéis, pigmentos e curadoria",
  },
];

export const ARTWORKS: readonly Artwork[] = [
  {
    id: "vigilia-botanica-i",
    title: "Vigília Botânica Nº I",
    year: "2026",
    technique: "Impressão giclée de pigmento mineral sobre Hahnemühle Photo Rag 308g",
    dimensions: "30 × 42 cm",
    edition: "Tiragem de 15 + 2 P.A.",
    status: "available",
    price: 680,
    imageSrc: "/artworks/obra-01.jpg",
    imageAlt:
      "Composição floral sobre fundo noturno profundo com tulipas listradas, íris azul e papoulas vermelhas em vaso de bronze.",
    curatorialNote: [
      "Comecei este estudo observando como os herbários flamengos do século XVII reuniam, num mesmo vaso, flores que jamais floresceriam na mesma estação. A escuridão do fundo não funciona como ausência, mas como câmara silenciosa para segurar o vermelho de cádmio e o branco calcário das pétalas.",
      "Na passagem para o papel 100% algodão fosco, trabalhei três provas de densidade preta até alcançar um aveludado que absorve a luz lateral da sala sem devolver reflexo.",
    ],
    shippingSummary: "Disponível para envio imediato em tubo arquivístico (sem moldura).",
  },
  {
    id: "fulgor-mineral",
    title: "Fulgor Mineral",
    year: "2026",
    technique: "Reprodução autoral a partir de acrílica e espátula sobre German Etching 310g",
    dimensions: "40 × 56 cm",
    edition: "Tiragem de 12 exemplares",
    status: "available",
    price: 820,
    imageSrc: "/artworks/obra-02.jpg",
    imageAlt:
      "Abstração vertical de alta saturação com planos em amarelo ocre, laranja queimado e massa espessa verde-esmeralda.",
    curatorialNote: [
      "Fulgor Mineral nasceu de sobras de tinta raspadas diretamente da paleta de vidro ao fim de duas semanas chuvosas. Quando o verde-ftalo invadiu a parede quente de amarelo indiano, decidi interromper o gesto antes que a superfície perdesse a tensão bruta da espátula.",
      "O papel German Etching foi escolhido pela trama felpuda perceptível ao tato, capaz de traduzir a memória física das cristas de tinta da tela original.",
    ],
    shippingSummary: "Acompanha certificado assinado à mão e instruções de emolduramento.",
  },
  {
    id: "pastoral-do-meio-dia",
    title: "Pastoral do Meio-Dia",
    year: "2025",
    technique: "Impressão pigmentada sobre Canson Rag Photographique 310g",
    dimensions: "30 × 42 cm",
    edition: "Tiragem de 20 exemplares",
    status: "available",
    price: 590,
    imageSrc: "/artworks/obra-03.jpg",
    imageAlt:
      "Paisagem campestre banhada por luz quente sob árvores altas, com caminho de terra e rebanho em repouso.",
    curatorialNote: [
      "Há um intervalo curto, pouco depois do meio-dia, em que a sombra das copas deixa de ser fria e assume um tom de chá preto e terra úmida. Esta prancha investiga essa suspensão acústica do campo, onde figuras e árvores compartilham a mesma temperatura.",
      "Impressa sem branqueadores ópticos para preservar o marfim natural das áreas de céu aberto ao longo das décadas.",
    ],
    shippingSummary: "Últimos exemplares numerados da tiragem de 2025.",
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
    curatorialNote: [
      "Terceira prancha de uma série dedicada aos cadernos de viagem de naturalistas que desenhavam aves a partir da memória recente do voo, antes da fotografia instantânea. O espaço vazio ao redor do ramo é parte ativa da composição: exige que o olhar desacelere.",
      "Esta matriz integra hoje acervo particular em Curitiba, permanecendo neste catálogo como registro permanente da pesquisa gráfica do ateliê.",
    ],
    shippingSummary: "Obra pertencente a acervo particular — exibida para consulta documental.",
  },
  {
    id: "vigilia-no-bosque",
    title: "Vigília no Bosque",
    year: "2026",
    technique: "Impressão fine art sobre Hahnemühle Museum Etching 350g",
    dimensions: "50 × 70 cm",
    edition: "Tiragem de 10 exemplares",
    status: "available",
    price: 940,
    imageSrc: "/artworks/obra-05.jpg",
    imageAlt:
      "Cena figurativa alegórica em bosque denso com vestes drapeadas em azul-prússia, ocre e verde-musgo.",
    curatorialNote: [
      "O maior formato da coleção atual. A narrativa visual retoma a tapeçaria pré-rafaelita e a têmpera antiga, onde cada dobra de tecido é tratada como arquitetura silenciosa dentro da mata fechada.",
      "Utilizamos gramatura pesada de 350g com borda de respiro de 3 cm em todo o perímetro para permitir montagem flutuante em caixa de madeira crua.",
    ],
    shippingSummary: "Formato 50 × 70 cm expedido em cilindro reforçado de parede dupla.",
  },
];

export const FEED_POSTS: readonly FeedPost[] = [
  {
    id: "abertura-tiragem-dezembro",
    blockId: "noticias",
    date: "14 DEZ 2026",
    readingTime: "2 MIN",
    tag: "TIRAGEM ABERTA",
    title: "Lote de inverno liberado na bancada e envios antes do recesso",
    excerpt:
      "Cinco pranchas revisadas individualmente sob luz natural, numeradas a grafite 2B e prontas para expedição direta pelo ateliê.",
    content: [
      "Depois de três semanas ajustando perfis de cor junto ao laboratório de impressão, concluímos a secagem e a assinatura do novo lote de dezembro. Cada folha descansou quarenta e oito horas aberta sobre mapoteca antes de receber a numeração a lápis no verso inferior.",
      "Optamos por manter a venda inteiramente direta por aqui — sem carrinho automatizado, sem criação de senha e sem intermediários. Quem escolhe uma obra conversa direto com o ateliê, recebe foto da tiragem específica separada na mesa e acompanha o envio.",
      "Os pedidos confirmados até o dia 20 seguem no último despacho do ano com embalagem ácido-neutra reforçada.",
    ],
    relatedArtworkId: "vigilia-botanica-i",
    relatedArtworkPrompt: "Inspecionar Vigília Botânica Nº I no palco",
  },
  {
    id: "gabinete-aberto-janeiro",
    blockId: "noticias",
    date: "08 DEZ 2026",
    readingTime: "1 MIN",
    tag: "AGENDA",
    title: "Sábado de mapoteca aberta para consulta de provas de artista",
    excerpt:
      "Em janeiro abriremos a mesa de trabalho para quem quiser ver de perto a textura dos papéis de algodão fora do vidro.",
    content: [
      "Ver uma impressão fine art apenas através do vidro retroiluminado do celular esconde metade do trabalho: o peso da folha de 350 gramas, o corte da guilhotina manual e a maneira como o pigmento mineral senta na fibra sem formar película plástica.",
      "No segundo sábado de janeiro abriremos o ateliê para pequenos grupos, sem formalidade de vernissage. Trarei para a mesa as provas de estado descartadas e os estudos preparatórios da série Vigília no Bosque.",
    ],
    relatedArtworkId: "vigilia-no-bosque",
    relatedArtworkPrompt: "Ver formato 50 × 70 cm: Vigília no Bosque",
  },
  {
    id: "sobre-a-espatula-e-o-acaso",
    blockId: "quadros",
    date: "03 DEZ 2026",
    readingTime: "3 MIN",
    tag: "PROCESSO",
    title: "Quando parar um quadro antes que ele fique educado demais",
    excerpt:
      "Notas sobre a raspagem de cádmio e verde-esmeralda que deu origem a Fulgor Mineral após duas telas abandonadas.",
    content: [
      "Existe um momento perigoso no meio de toda pintura abstrata em que a mão tenta corrigir o desequilíbrio inicial com soluções aprendidas. O quadro começa a ficar harmonioso, previsível — e morre ali mesmo.",
      "Em Fulgor Mineral, a massa verde entrou como tentativa brusca de apagar uma área inferior que parecia doce demais. Quando a lâmina da espátula arrastou o amarelo ainda úmido sobre o vermelho seco, surgiram falhas que nenhum pincel fino conseguiria planejar.",
      "Fotografamos a matriz com luz rasante cruzada para que a reprodução sobre German Etching guardasse exatamente essa topografia áspera.",
    ],
    relatedArtworkId: "fulgor-mineral",
    relatedArtworkPrompt: "Observar Fulgor Mineral ao lado",
  },
  {
    id: "cadernos-de-historia-natural",
    blockId: "quadros",
    date: "26 NOV 2026",
    readingTime: "3 MIN",
    tag: "REFERÊNCIAS",
    title: "O silêncio do papel em branco nas pranchas naturalistas",
    excerpt:
      "O que os desenhistas científicos do século XIX sabiam sobre margem, escala e respiração visual.",
    content: [
      "Folheando arquivos digitalizados de ornitologia antiga, o que mais impressiona não é apenas a precisão das penas, mas a coragem de deixar setenta por cento da folha completamente intocada.",
      "Aquele marfim vazio ao redor do pássaro funciona como silêncio acústico numa sala de concerto. Foi essa proporção entre figura contida e campo calmo que guiou o Estudo Ornitológico III, hoje em coleção particular, e que segue orientando a diagramação deste próprio site.",
    ],
    relatedArtworkId: "estudo-ornitologico-iii",
    relatedArtworkPrompt: "Consultar registro de Estudo Ornitológico III",
  },
  {
    id: "papel-sem-branqueador-optico",
    blockId: "arquivo",
    date: "19 NOV 2026",
    readingTime: "2 MIN",
    tag: "MATERIAIS",
    title: "Por que recusamos papéis com alvejante óptico nas tiragens",
    excerpt:
      "A diferença entre o branco azulado artificial de escritório e o tom quente da fibra de algodão crua ao envelhecer.",
    content: [
      "Muitos papéis comerciais usam alvejantes ópticos (OBAs) para parecerem intensamente brancos sob luz fria. O problema aparece cinco ou dez anos depois: o aditivo degrada de forma irregular e amarela as altas-luzes da imagem.",
      "Em trabalhos como Pastoral do Meio-Dia, usamos exclusivamente trapos de algodão de pH neutro sem alvejantes. O branco já nasce levemente quente — próximo da casca de ovo — e permanece íntegro por décadas quando emoldurado com passe-partout livre de ácido.",
    ],
    relatedArtworkId: "pastoral-do-meio-dia",
    relatedArtworkPrompt: "Ver Pastoral do Meio-Dia na vitrine",
  },
  {
    id: "por-que-um-caderno-junto-da-galeria",
    blockId: "arquivo",
    date: "11 NOV 2026",
    readingTime: "2 MIN",
    tag: "MANIFESTO",
    title: "Um fanzine de bancada no lugar de uma loja com vitrine gritante",
    excerpt:
      "A escolha de dividir a tela entre o texto lento e uma única obra por vez.",
    content: [
      "Grades infinitas de miniaturas com botões piscando treinam o olho a passar por uma pintura na mesma velocidade com que se escolhe um utensílio doméstico. Uma obra pede outra cadência.",
      "Reunir o caderno de notas na metade esquerda e isolar uma única peça na direita foi a maneira mais honesta de aproximar este endereço da rotina real do ateliê: de um lado a mesa com recortes, rascunhos e avisos; do outro, o cavalete com o trabalho em observação.",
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
      ? "Retirada agendada no ateliê (SP)"
      : "Envio nacional em tubo arquivístico";
  const cleanNote = note?.trim() ? `\nObservação: ${note.trim()}` : "";

  const text = `Olá, Iskra. Tenho interesse em adquirir a obra "${artwork.title}" (${artwork.year}, ${artwork.dimensions} — ${priceText}).\nModalidade: ${methodText}.${cleanNote}`;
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
      ? "Retirada agendada no ateliê (SP)"
      : "Envio nacional em tubo arquivístico";
  const cleanNote = note?.trim() ? `\nObservação: ${note.trim()}` : "";

  const subject = `Aquisição de obra — ${artwork.title} (${artwork.dimensions})`;
  const body = `Olá, Iskra,\n\nGostaria de reservar e combinar o pagamento da obra abaixo:\n\n• Obra: ${artwork.title} (${artwork.year})\n• Técnica: ${artwork.technique}\n• Dimensões: ${artwork.dimensions}\n• Valor: ${priceText}\n• Modalidade: ${methodText}${cleanNote}\n\nAguardo retorno com os dados para fechamento.`;

  const params = new URLSearchParams({ subject, body });
  return `mailto:${STUDIO_META.email}?${params.toString().replace(/\+/g, "%20")}`;
}
