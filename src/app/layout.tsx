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

const RUIDO_DESCRIPTION =
  "Só o movimento liberta a estátua. Meio físico-digital de propagação artística: conecte obras, interferências e territórios pela cidade.";

export const metadata: Metadata = {
  applicationName: "RUÍDO",
  title: {
    default: "RUÍDO — Só o movimento liberta a estátua.",
    template: "%s · RUÍDO",
  },
  description: RUIDO_DESCRIPTION,
  icons: {
    icon: [{ url: "/icon.svg", type: "image/svg+xml" }],
    shortcut: "/icon.svg",
  },
  openGraph: {
    type: "website",
    locale: "pt_BR",
    siteName: "RUÍDO",
    title: "RUÍDO — Só o movimento liberta a estátua.",
    description: RUIDO_DESCRIPTION,
  },
  twitter: {
    card: "summary_large_image",
    title: "RUÍDO — Só o movimento liberta a estátua.",
    description: RUIDO_DESCRIPTION,
  },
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
      <body className="min-h-full bg-[#0c0c0c] text-[#f4f1ea] font-sans antialiased selection:bg-[#6FA3B8] selection:text-[#0c0c0c]">
        <SupabaseRecoveryRedirect />
        {children}
      </body>
    </html>
  );
}
