import * as React from "react";
import type { Metadata } from "next";
import { connection } from "next/server";
import { SiteShell } from "@/components/layout";
import { AcervoClient } from "@/components/acervo/AcervoClient";
import { listAcervoItems } from "@/services/acervo.service";

export const metadata: Metadata = {
  title: "Acervo",
  description:
    "Arquivos e materiais livres para baixar gratuitamente no RUÍDO.",
};

async function AcervoPageContent() {
  await connection();
  const { items, pastas } = await listAcervoItems({ limit: 200 });
  return <AcervoClient initialItems={items} initialPastas={pastas} />;
}

export default function AcervoPage() {
  return (
    <SiteShell>
      <React.Suspense
        fallback={
          <div className="mx-auto w-full max-w-5xl px-5 py-8 sm:px-8 lg:py-12">
            <div className="h-72 animate-pulse border border-[#222222] bg-[#111111]" />
          </div>
        }
      >
        <AcervoPageContent />
      </React.Suspense>
    </SiteShell>
  );
}
