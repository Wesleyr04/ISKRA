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
  readonly implementedInStage2?: boolean;
}

export const ISKRA_NAV_ITEMS: readonly IskraNavItem[] = [
  {
    label: "Início",
    href: "/",
    description: "Feed editorial, exibição macro e notas",
    implementedInStage2: true,
  },
  {
    label: "Explorar",
    href: "/explorar",
    description: "Busca, formatos, artistas, projetos e referências",
    implementedInStage2: false,
  },
  {
    label: "Galeria",
    href: "/galeria",
    description: "Prints autorais, coleções e contexto das obras",
    implementedInStage2: false,
  },
  {
    label: "Sobre",
    href: "/sobre",
    description: "Manifesto, propósito editorial e contato",
    implementedInStage2: false,
  },
] as const;

export const ISKRA_BRAND_RATIONALE = {
  symbolName: "A Fenda e o Ponto",
  summary:
    "Dois planos arquitetônicos deslocados se aproximam sem se fundir, abrindo uma diagonal de espaço livre. No centro exato dessa tensão surge um ponto geométrico — a faísca como ideia, encontro e abertura para aquilo que desperta.",
  tagline: "ISKRA. Um espaço para aquilo que desperta.",
} as const;
