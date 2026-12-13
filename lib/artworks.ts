import type { FanCardItem } from "@/components/ui/card-hand-gallery";

export type { FanCardItem };

export interface ArtPiece extends FanCardItem {
  description: string;
  price: number;
  dimensions: string;
  paper: string;
  edition: string;
  available: number;
}

/**
 * Canal de atendimento/aquisição via WhatsApp (somente dígitos, DDI + DDD + número).
 * Para substituir pelo número oficial da galeria ou rota de checkout própria,
 * basta ajustar `GALLERY_WHATSAPP_NUMBER` ou `buildArtworkCheckoutUrl`.
 */
export const GALLERY_WHATSAPP_NUMBER = "5511999999999";

export function formatPriceBRL(price: number): string {
  return new Intl.NumberFormat("pt-BR", {
    style: "currency",
    currency: "BRL",
    minimumFractionDigits: 0,
    maximumFractionDigits: 0,
  }).format(price);
}

export function buildArtworkCheckoutUrl(artwork: ArtPiece): string {
  const message = `Olá, Iskra! Gostaria de adquirir a obra "${artwork.title}" — dimensão ${artwork.dimensions} (${formatPriceBRL(artwork.price)}).`;
  const params = new URLSearchParams({ text: message });
  return `https://wa.me/${GALLERY_WHATSAPP_NUMBER}?${params.toString()}`;
}

/**
 * Catálogo inicial (5 obras verticais em proporção 5:7).
 * Para substituir as obras, troque os arquivos em `/public/artworks/`
 * ou aponte `src` para novas imagens locais/remotas autorizadas em `next.config.ts`.
 */
export const ARTWORKS: ArtPiece[] = [
  {
    id: "vigilia-botanica-no-01",
    src: "/artworks/obra-01.jpg",
    title: "Vigília Botânica Nº I",
    description:
      "Estudo de claro-escuro floral inspirado nos gabinetes flamengos, impresso com pigmentos minerais de alta densidade.",
    price: 680,
    dimensions: "30 × 42 cm (A3)",
    paper: "Hahnemühle Photo Rag 308g",
    edition: "Edição limitada de 15",
    available: 6,
  },
  {
    id: "fulgor-mineral",
    src: "/artworks/obra-02.jpg",
    title: "Fulgor Mineral",
    description:
      "Camadas espessas de cádmio, ocre e verde-esmeralda capturadas em reprodução giclée que preserva o relevo visual da espátula.",
    price: 820,
    dimensions: "40 × 56 cm",
    paper: "Hahnemühle German Etching 310g",
    edition: "Edição limitada de 12",
    available: 4,
  },
  {
    id: "pastoral-do-meio-dia",
    src: "/artworks/obra-03.jpg",
    title: "Pastoral do Meio-Dia",
    description:
      "Paisagem silenciosa de folhagens quentes e luz filtrada, reproduzida sobre algodão texturizado sem branqueadores ópticos.",
    price: 590,
    dimensions: "30 × 42 cm (A3)",
    paper: "Canson Infinity Rag Photographique 310g",
    edition: "Edição limitada de 20",
    available: 9,
  },
  {
    id: "estudo-ornitologico-iii",
    src: "/artworks/obra-04.jpg",
    title: "Estudo Ornitológico III",
    description:
      "Prancha naturalista sobre fundo marfim quente, celebrando o traço preciso das ilustrações científicas clássicas.",
    price: 540,
    dimensions: "25 × 35 cm",
    paper: "Hahnemühle William Turner 310g",
    edition: "Edição limitada de 25",
    available: 11,
  },
  {
    id: "anunciacao-no-bosque",
    src: "/artworks/obra-05.jpg",
    title: "Vigília no Bosque",
    description:
      "Composição narrativa de atmosfera pré-rafaelita em tons musgo, azul-prússia e ouro velho sobre fibra 100% algodão.",
    price: 940,
    dimensions: "50 × 70 cm",
    paper: "Hahnemühle Museum Etching 350g",
    edition: "Edição limitada de 10",
    available: 3,
  },
];
