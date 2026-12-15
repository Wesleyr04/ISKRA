import * as React from "react";
import type { Metadata } from "next";
import { connection } from "next/server";
import { SiteShell } from "@/components/layout";
import { Container } from "@/components/ui";
import { EditorialHeading } from "@/components/editorial";
import { CartPageClient } from "@/components/gallery/CartPageClient";
import { getCartFromServerCookie } from "@/actions/commerce.actions";

export const metadata: Metadata = {
  title: "Sacola",
  description: "Itens selecionados na Galeria ISKRA.",
  robots: { index: false, follow: false },
};

async function CartContent() {
  await connection();
  const cart = await getCartFromServerCookie();
  return <CartPageClient initialCart={cart} />;
}

export default function CartPage() {
  return (
    <SiteShell>
      <section className="border-b border-stone py-12">
        <Container>
          <EditorialHeading
            as="h1"
            scale="display"
            kicker="Galeria · Sacola"
            title="Prints selecionados"
            subtitle="Preços, tiragem e disponibilidade verificados no servidor."
          />
        </Container>
      </section>

      <Container className="py-12 sm:py-16">
        <React.Suspense
          fallback={
            <p className="type-meta text-muted-foreground">
              Carregando sacola...
            </p>
          }
        >
          <CartContent />
        </React.Suspense>
      </Container>
    </SiteShell>
  );
}
