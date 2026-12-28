import type { Metadata } from "next";
import {
  Instrument_Serif,
  Newsreader,
  DM_Sans,
  IBM_Plex_Mono,
} from "next/font/google";
import { SupabaseRecoveryRedirect } from "@/components/admin/SupabaseRecoveryRedirect";
import "./globals.css";

const instrumentSerif = Instrument_Serif({
  variable: "--font-instrument-serif",
  subsets: ["latin"],
  weight: ["400"],
  style: ["normal", "italic"],
  display: "swap",
});

const newsreader = Newsreader({
  variable: "--font-newsreader",
  subsets: ["latin"],
  weight: ["400", "500"],
  style: ["normal", "italic"],
  display: "swap",
});

const dmSans = DM_Sans({
  variable: "--font-dm-sans",
  subsets: ["latin"],
  weight: ["400", "500", "600"],
  display: "swap",
});

const ibmPlexMono = IBM_Plex_Mono({
  variable: "--font-ibm-mono",
  subsets: ["latin"],
  weight: ["400", "500"],
  display: "swap",
});

export const metadata: Metadata = {
  title: {
    default: "ISKRA — Galeria Contemporânea & Arquivo de Mídia",
    template: "%s · ISKRA",
  },
  description:
    "Espaço cultural independente em estética dark minimalista: séries de obras em pastas interativas, áudios de ateliê, vídeo, fotografia e notas.",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html
      lang="pt-BR"
      className={`${instrumentSerif.variable} ${newsreader.variable} ${dmSans.variable} ${ibmPlexMono.variable} dark h-full`}
    >
      <body className="min-h-full bg-[#0c0c0c] text-[#f4f1ea] font-sans antialiased selection:bg-[#ff4d2e] selection:text-white">
        <SupabaseRecoveryRedirect />
        {children}
      </body>
    </html>
  );
}
