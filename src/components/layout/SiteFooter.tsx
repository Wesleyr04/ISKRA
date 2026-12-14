"use client";

import * as React from "react";
import Link from "next/link";
import { IskraLogo } from "@/components/brand";
import { Button, Container, Divider, Input } from "@/components/ui";
import { ISKRA_BRAND_RATIONALE, ISKRA_NAV_ITEMS } from "@/lib/design-tokens";
import { cn } from "@/lib/utils";

export interface SiteFooterProps {
  className?: string;
}

export function SiteFooter({ className }: SiteFooterProps) {
  const [email, setEmail] = React.useState("");
  const [statusMessage, setStatusMessage] = React.useState<string | null>(null);
  const [errorMessage, setErrorMessage] = React.useState<string | null>(null);

  const handleNewsletterSubmit = (event: React.FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    const normalized = email.trim();

    if (!normalized || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(normalized)) {
      setErrorMessage("Informe um endereço de e-mail válido.");
      setStatusMessage(null);
      return;
    }

    setErrorMessage(null);
    setStatusMessage(
      "Formato validado. A assinatura persistente da newsletter será conectada ao banco na Etapa 6."
    );
    setEmail("");
  };

  return (
    <footer
      className={cn(
        "border-t border-charcoal bg-charcoal text-paper",
        className
      )}
    >
      <Container className="py-14 lg:py-20">
        <div className="grid gap-12 lg:grid-cols-12 lg:gap-10">
          {/* Assinatura e manifesto curto */}
          <div className="lg:col-span-5">
            <IskraLogo variant="horizontal" tone="dark" size="md" />
            <p className="mt-5 max-w-md font-serif text-2xl leading-snug text-paper/95">
              {ISKRA_BRAND_RATIONALE.tagline}
            </p>
            <p className="mt-4 max-w-md font-sans text-sm leading-relaxed text-paper/70">
              Espaço digital independente dedicado à arte, descobertas,
              referências, processos criativos e prints autorais.
            </p>
          </div>

          {/* Navegação e Contato */}
          <div className="grid gap-8 sm:grid-cols-2 lg:col-span-3">
            <div>
              <h2 className="font-tech text-[11px] font-medium tracking-[0.18em] text-spark uppercase">
                Exploração
              </h2>
              <ul className="mt-4 space-y-2.5">
                {ISKRA_NAV_ITEMS.map((item) => (
                  <li key={item.href}>
                    <Link
                      href={item.href}
                      prefetch={item.implementedInStage2 ? undefined : false}
                      className="font-sans text-sm text-paper/80 transition-colors hover:text-paper"
                    >
                      {item.label}
                    </Link>
                  </li>
                ))}
              </ul>
            </div>

            <div>
              <h2 className="font-tech text-[11px] font-medium tracking-[0.18em] text-spark uppercase">
                Contato
              </h2>
              <ul className="mt-4 space-y-2.5 font-sans text-sm text-paper/80">
                <li>
                  <a
                    href="mailto:atelie@iskra.art.br"
                    className="underline decoration-paper/30 underline-offset-4 transition-colors hover:text-paper hover:decoration-spark"
                  >
                    atelie@iskra.art.br
                  </a>
                </li>
                <li className="text-paper/65">São Paulo · Brasil</li>
                <li className="text-paper/65">
                  Indicações de artistas, colaborações e conversas editoriais.
                </li>
              </ul>
            </div>
          </div>

          {/* Newsletter */}
          <div className="lg:col-span-4">
            <h2 className="font-tech text-[11px] font-medium tracking-[0.18em] text-spark uppercase">
              Newsletter
            </h2>
            <p className="mt-4 font-sans text-sm leading-relaxed text-paper/75">
              Receba cartas esporádicas com novas publicações, descobertas e
              aberturas de séries da galeria. Sem ritmo industrial.
            </p>

            <form
              onSubmit={handleNewsletterSubmit}
              noValidate
              className="mt-5 space-y-3"
              aria-label="Inscrição na newsletter ISKRA"
            >
              <Input
                type="email"
                tone="dark"
                label="Seu e-mail"
                placeholder="nome@exemplo.com"
                autoComplete="email"
                value={email}
                onChange={(event) => setEmail(event.target.value)}
                error={errorMessage ?? undefined}
              />

              <Button
                type="submit"
                variant="secondary"
                className="w-full border-paper/45 text-paper hover:border-spark hover:bg-spark hover:text-charcoal"
              >
                Inscrever-se na carta editorial
              </Button>

              {statusMessage ? (
                <p
                  role="status"
                  aria-live="polite"
                  className="font-sans text-xs leading-relaxed text-spark"
                >
                  {statusMessage}
                </p>
              ) : null}
            </form>
          </div>
        </div>

        <Divider tone="dark" className="my-10" />

        <div className="flex flex-col gap-3 font-tech text-[11px] tracking-[0.14em] text-paper/55 uppercase sm:flex-row sm:items-center sm:justify-between">
          <p>© 2026 ISKRA · Plataforma cultural independente</p>
          <p>Primeiro a experiência e a descoberta. Depois a comercialização.</p>
        </div>
      </Container>
    </footer>
  );
}
