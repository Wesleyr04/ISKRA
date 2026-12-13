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
    id: "tiragem-inverno-lote-02",
    type: "aviso",
    date: "12 DEZ",
    title: "Nova tiragem numerada disponível",
    content:
      "Últimos exemplares da série Vigília Botânica e Fulgor Mineral liberados em papel Hahnemühle 100% algodão, assinados e numerados à mão.",
  },
  {
    id: "prova-pigmento-atelie",
    type: "video",
    date: "09 DEZ",
    title: "Estudo cromático e textura na bancada",
    content:
      "Registro do processo de calibração de pigmentos minerais e inspeção de densidade antes do corte e chancela seca do ateliê.",
    mediaUrl: "/feed/bastidores-atelie.mp4",
    mediaType: "video",
  },
  {
    id: "comunicado-envios-certificado",
    type: "bastidores",
    date: "04 DEZ",
    title: "Embalagem arquivística e envios",
    content:
      "Todos os pedidos seguem em tubo rígido de proteção com papel glassine neutro, certificado de autenticidade e código de rastreio para todo o Brasil.",
  },
];
