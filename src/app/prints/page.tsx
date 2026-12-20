import * as React from "react";
import type { Metadata } from "next";
import { connection } from "next/server";
import { SiteShell } from "@/components/layout";
import { PrintsCatalogView } from "@/components/circulation/PrintsCatalogView";
import { getPublicPrintsCatalog } from "@/services/circulation.service";

export const metadata: Metadata = {
  title: "Prints",
  description:
    "Obras com tiragem de print habilitada na ISKRA, como extensão complementar da circulação artística.",
};

async function PrintsPageContent() {
  await connection();
  const { prints } = await getPublicPrintsCatalog();
  return <PrintsCatalogView prints={prints} />;
}

export default function PrintsPage() {
  return (
    <SiteShell>
      <React.Suspense
        fallback={
          <div className="mx-auto w-full max-w-[1440px] px-5 py-12 sm:px-8 lg:px-12">
            <div className="h-[50vh] animate-pulse rounded-2xl bg-[#111113]" />
          </div>
        }
      >
        <PrintsPageContent />
      </React.Suspense>
    </SiteShell>
  );
}
