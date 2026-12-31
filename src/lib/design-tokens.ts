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
    name: "Ardósia Fria",
    hex: "#6FA3B8",
    token: "--accent",
    usage: "Acento primário RUÍDO: kickers, item ativo, ícones e destaques",
  },
  spark: {
    name: "Crista Clara",
    hex: "#94C5D8",
    token: "--accent-hover",
    usage: "Foco, realce fino e brilho de crista sobre superfícies escuras",
  },
  mutedAccent: {
    name: "Ardósia Profunda",
    hex: "#3D6373",
    token: "--accent-muted",
    usage: "Bordas ativas, badges sutis e estados de suporte",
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
  symbolName: "Interferência de Ondas",
  summary:
    "Dois centros deslocados de anéis concêntricos se cruzam em traço fino: artistas lançam a pedra, obras se propagam pela superfície urbana e se atravessam sem destruir o sinal original.",
  tagline: "RUÍDO. Só o movimento liberta a estátua.",
} as const;
