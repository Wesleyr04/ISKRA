import * as React from "react";
import type { Metadata } from "next";
import { connection } from "next/server";
import { SiteHeader } from "@/components/layout/SiteHeader";
import { FeedBenchClient } from "@/components/feed/FeedBenchClient";
import { getCurrentStaffSession } from "@/services/auth.service";
import { listFeedEntries } from "@/services/feed.service";

export const metadata: Metadata = {
  title: "Feed — Acervo em fluxo",
  description:
    "Bancada editorial do ISKRA com vídeos locais, indicações comentadas, processos e notas em visualização Índice + Leitor ou Prancha.",
};

async function FeedBenchLoader({
  searchParams,
}: {
  searchParams: Promise<{ id?: string; novo?: string }>;
}) {
  await connection();
  const [sp, { entries }, staffSession] = await Promise.all([
    searchParams,
    listFeedEntries(200),
    getCurrentStaffSession(),
  ]);

  return (
    <FeedBenchClient
      initialEntries={entries}
      initialSelectedId={sp?.id ?? null}
      initialOpenNewModal={sp?.novo === "1"}
      isStaff={staffSession.user?.role === "admin"}
    />
  );
}

export default function FeedPage({
  searchParams,
}: {
  searchParams: Promise<{ id?: string; novo?: string }>;
}) {
  return (
    <div className="flex min-h-screen flex-col bg-[#0b0b0b] text-[#f4f1ea] selection:bg-[#d9483b] selection:text-white md:h-screen md:overflow-hidden">
      <a
        href="#main-content"
        className="sr-only focus:not-sr-only focus:fixed focus:top-3 focus:left-3 focus:z-50 focus:rounded-none focus:bg-white focus:px-4 focus:py-2 focus:font-mono focus:text-xs focus:tracking-[0.14em] focus:text-[#0b0b0b] focus:uppercase"
      >
        Ir para o conteúdo principal
      </a>

      <React.Suspense
        fallback={
          <header className="sticky top-0 z-40 h-14 border-b border-[#222222] bg-[#0b0b0b]/90 backdrop-blur-md md:h-16" />
        }
      >
        <SiteHeader />
      </React.Suspense>

      <main
        id="main-content"
        className="flex-1 pb-16 md:min-h-0 md:overflow-hidden md:pb-0"
      >
        <React.Suspense
          fallback={
            <div className="h-[calc(100vh-4rem)] animate-pulse bg-[#0b0b0b] p-6">
              <div className="h-full w-full border border-[#222222] bg-[#111111]" />
            </div>
          }
        >
          <FeedBenchLoader searchParams={searchParams} />
        </React.Suspense>
      </main>
    </div>
  );
}
