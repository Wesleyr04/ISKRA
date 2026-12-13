export interface FeedPost {
  id: string;
  type: "video" | "aviso" | "bastidores";
  date: string;
  title: string;
  content: string;
  mediaUrl?: string;
  mediaType?: "video" | "image";
}

/**
 * Publicações do Diário / Feed do Ateliê Iskra.
 * Para adicionar novos comunicados ou vídeos de bastidores,
 * basta inserir um novo item no topo da lista abaixo.
 */
export const FEED_POSTS: FeedPost[] = [
  {
    id: "prova-pigmento-atelie",
    type: "video",
    date: "12 DEZ",
    title: "Estudo cromático e textura na bancada",
    content:
      "Calibração de pigmentos minerais e inspeção de densidade antes do corte manual e chancela seca do ateliê.",
    mediaUrl: "/feed/bastidores-atelie.mp4",
    mediaType: "video",
  },
  {
    id: "tiragem-inverno-lote-02",
    type: "aviso",
    date: "09 DEZ",
    title: "Nova tiragem numerada disponível",
    content:
      "Últimos exemplares da série Vigília Botânica e Fulgor Mineral em papel Hahnemühle 100% algodão, assinados à mão.",
  },
  {
    id: "comunicado-envios-certificado",
    type: "bastidores",
    date: "04 DEZ",
    title: "Embalagem arquivística e envios",
    content:
      "Pedidos enviados em tubo rígido com papel glassine neutro, certificado de autenticidade e rastreio nacional.",
  },
];
