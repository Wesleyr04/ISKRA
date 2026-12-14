import type { Metadata } from "next";
import { Instrument_Serif, DM_Sans, Space_Grotesk } from "next/font/google";
import "./globals.css";

const instrumentSerif = Instrument_Serif({
  variable: "--font-instrument-serif",
  subsets: ["latin"],
  weight: ["400"],
  style: ["normal", "italic"],
  display: "swap",
});

const dmSans = DM_Sans({
  variable: "--font-dm-sans",
  subsets: ["latin"],
  weight: ["400", "500", "600"],
  display: "swap",
});

const spaceGrotesk = Space_Grotesk({
  variable: "--font-space-grotesk",
  subsets: ["latin"],
  weight: ["400", "500", "600"],
  display: "swap",
});

export const metadata: Metadata = {
  title: {
    default: "ISKRA — Um espaço para aquilo que desperta",
    template: "%s · ISKRA",
  },
  description:
    "Plataforma cultural independente dedicada à arte, descobertas, referências, processos criativos e prints autorais.",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html
      lang="pt-BR"
      className={`${instrumentSerif.variable} ${dmSans.variable} ${spaceGrotesk.variable} h-full`}
    >
      <body className="min-h-full bg-paper text-charcoal font-sans antialiased selection:bg-charcoal selection:text-paper">
        {children}
      </body>
    </html>
  );
}
