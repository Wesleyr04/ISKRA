export const ISKRA_COLORS = {
  charcoal: {
    name: "Carvão",
    hex: "#171717",
    token: "--iskra-charcoal",
    usage: "Textos principais e elementos escuros",
  },
  paper: {
    name: "Papel",
    hex: "#F1EEE7",
    token: "--iskra-paper",
    usage: "Fundo principal editorial",
  },
  stone: {
    name: "Cinza",
    hex: "#AAA69C",
    token: "--iskra-stone",
    usage: "Bordas, fios e separadores gráficos",
  },
  oxide: {
    name: "Óxido",
    hex: "#A64D36",
    token: "--iskra-oxide",
    usage: "Destaques pontuais e sinalizações editoriais",
  },
  spark: {
    name: "Faísca",
    hex: "#D0BD65",
    token: "--iskra-spark",
    usage: "Acentos pontuais sobre superfícies escuras e marcadores",
  },
} as const;

export const ISKRA_TYPOGRAPHY = {
  editorial: {
    family: "Instrument Serif",
    cssVar: "--font-instrument-serif",
    role: "Títulos editoriais, chamadas e intervenções tipográficas",
  },
  body: {
    family: "DM Sans",
    cssVar: "--font-dm-sans",
    role: "Corpo de texto, navegação, botões e interface",
  },
  technical: {
    family: "Space Grotesk",
    cssVar: "--font-space-grotesk",
    role: "Metadados técnicos, informações auxiliares e intervenções gráficas",
  },
} as const;

export interface IskraNavItem {
  readonly label: string;
  readonly href: string;
  readonly description: string;
}

export const ISKRA_NAV_ITEMS: readonly IskraNavItem[] = [
  {
    label: "Início",
    href: "/",
    description: "Editorial, processos e obras em circulação",
  },
  {
    label: "Obras",
    href: "/obras",
    description: "Grade completa de obras em circulação com filtros territoriais",
  },
  {
    label: "Domínio",
    href: "/dominio",
    description: "Mapa territorial em 2 camadas, moral e expansão",
  },
] as const;

export const ISKRA_SECONDARY_NAV_ITEMS: readonly IskraNavItem[] = [
  {
    label: "Prints",
    href: "/prints",
    description: "Obras com tiragem de print habilitada pela curadoria",
  },
  {
    label: "Explorar",
    href: "/explorar",
    description: "Busca, formatos, artistas, projetos e referências",
  },
  {
    label: "Galeria",
    href: "/galeria",
    description: "Prints autorais, coleções e contexto das obras",
  },
  {
    label: "Sobre",
    href: "/sobre",
    description: "Manifesto, propósito editorial e contato",
  },
] as const;

export const ISKRA_PRIMARY_ACTION: IskraNavItem = {
  label: "Publicar",
  href: "/enviar",
  description: "Publicar obra com vulgo, PIN e QR Code permanente",
};

export const ISKRA_BRAND_RATIONALE = {
  symbolName: "A Fenda e o Ponto",
  summary:
    "Dois planos arquitetônicos deslocados se aproximam sem se fundir, abrindo uma diagonal de espaço livre. No centro exato dessa tensão surge um ponto geométrico — a faísca como ideia, encontro e abertura para aquilo que desperta.",
  tagline: "ISKRA. Um espaço para aquilo que desperta.",
} as const;
