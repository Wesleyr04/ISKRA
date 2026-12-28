import * as React from "react";
import type { Metadata } from "next";
import { cookies } from "next/headers";
import { connection } from "next/server";
import { SiteShell } from "@/components/layout";
import { CollectionClient } from "@/components/moral/CollectionClient";
import { ISKRA_PARTICIPANT_COOKIE_NAME } from "@/lib/moral/participant-session";
import { createProductionMoralService } from "@/services/moral.service";

export const metadata: Metadata = {
  title: "Minha Coleção",
  description:
    "Espaço privado com as obras salvas na sua Coleção pessoal da ISKRA.",
  robots: { index: false, follow: false },
};

async function CollectionPageContent() {
  await connection();
  const service = createProductionMoralService();
  if (!service) {
    return <CollectionClient initialCollection={null} />;
  }

  const cookieStore = await cookies();
  const token = cookieStore.get(ISKRA_PARTICIPANT_COOKIE_NAME)?.value ?? null;
  if (!token) {
    return <CollectionClient initialCollection={null} />;
  }

  let initialCollection = null;
  try {
    initialCollection = await service.getMyCollection(token);
  } catch {
    initialCollection = null;
  }

  return <CollectionClient initialCollection={initialCollection} />;
}

export default function ColecaoPage() {
  return (
    <SiteShell>
      <div className="mx-auto w-full max-w-6xl px-5 py-8 sm:px-8 lg:py-12">
        <React.Suspense
          fallback={
            <div className="mx-auto h-80 max-w-md animate-pulse rounded-2xl bg-[#111113]" />
          }
        >
          <CollectionPageContent />
        </React.Suspense>
      </div>
    </SiteShell>
  );
}
