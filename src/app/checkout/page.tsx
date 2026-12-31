import * as React from "react";
import type { Metadata } from "next";
import { connection } from "next/server";
import { SiteShell } from "@/components/layout";
import { Container } from "@/components/ui";
import { EditorialHeading } from "@/components/editorial";
import { CheckoutClient } from "@/components/gallery/CheckoutClient";
import { getCartFromServerCookie } from "@/actions/commerce.actions";
import { isSupabaseConfigured } from "@/lib/env";
import { isPaguezyConfigured } from "@/services/payment/paguezy.provider";

export const metadata: Metadata = {
  title: "Checkout",
  description: "Finalização segura de aquisição de prints autorais no RUÍDO.",
  robots: { index: false, follow: false },
};

async function CheckoutContent() {
  await connection();
  const cart = await getCartFromServerCookie();
  return (
    <CheckoutClient
      cart={cart}
      supabaseConfigured={isSupabaseConfigured()}
      paguezyConfigured={isPaguezyConfigured()}
    />
  );
}

export default function CheckoutPage() {
  return (
    <SiteShell>
      <section className="border-b border-stone py-12">
        <Container>
          <EditorialHeading
            as="h1"
            scale="display"
            kicker="Galeria · Checkout"
            title="Finalizar aquisição"
            subtitle="Sem criação obrigatória de conta. Validação financeira e controle atômico de estoque executados no servidor."
          />
        </Container>
      </section>

      <Container className="py-12 sm:py-16">
        <React.Suspense
          fallback={
            <p className="type-meta text-muted-foreground">
              Carregando checkout...
            </p>
          }
        >
          <CheckoutContent />
        </React.Suspense>
      </Container>
    </SiteShell>
  );
}
