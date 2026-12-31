import type { MetadataRoute } from "next";

export default function manifest(): MetadataRoute.Manifest {
  return {
    name: "RUÍDO — Só o movimento liberta a estátua.",
    short_name: "RUÍDO",
    description:
      "Meio de circulação artística físico-digital: lance a pedra, espalhe o sinal e atravesse outras obras pela cidade.",
    start_url: "/",
    display: "standalone",
    background_color: "#0c0c0c",
    theme_color: "#0c0c0c",
    lang: "pt-BR",
    icons: [
      {
        src: "/icon.svg",
        sizes: "any",
        type: "image/svg+xml",
      },
    ],
  };
}
