"use client";

import * as React from "react";
import Link from "next/link";
import { IskraLogo } from "@/components/brand";
import { Button, Input } from "@/components/ui";
import {
  ISKRA_BRAND_RATIONALE,
  ISKRA_NAV_ITEMS,
  ISKRA_SECONDARY_NAV_ITEMS,
} from "@/lib/design-tokens";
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
        "border-t border-white/10 bg-[#0c0c0c] pb-20 text-[#f4f1ea] md:pb-0",
        className
      )}
    >
      <div className="mx-auto w-full max-w-6xl px-5 py-14 md:px-8 lg:py-16">
        <div className="grid gap-12 lg:grid-cols-12 lg:gap-10">
          <div className="lg:col-span-5">
            <IskraLogo variant="horizontal" tone="dark" size="md" />
            <p className="mt-5 max-w-md font-serif text-2xl leading-snug text-[#F5F5F7]">
              {ISKRA_BRAND_RATIONALE.tagline}
            </p>
            <p className="mt-3 max-w-md font-sans text-sm leading-relaxed text-[#8E8E93]">
              Galeria contemporânea independente — obras em arquivo fechado,
              áudio, vídeo, fotografia e caderno de texto.
            </p>
          </div>

          <div className="grid gap-8 sm:grid-cols-2 lg:col-span-3">
            <div>
              <h2 className="font-mono text-[11px] tracking-[0.16em] text-[#8E8E93] uppercase">
                Navegação
              </h2>
              <ul className="mt-4 space-y-2.5">
                {[...ISKRA_NAV_ITEMS, ...ISKRA_SECONDARY_NAV_ITEMS].map(
                  (item) => (
                    <li key={item.href}>
                      <Link
                        href={item.href}
                        className="font-sans text-sm text-[#f4f1ea]/75 transition-colors hover:text-[#ff4d2e]"
                      >
                        {item.label}
                      </Link>
                    </li>
                  )
                )}
              </ul>
            </div>

            <div>
              <h2 className="font-mono text-[11px] tracking-[0.16em] text-[#8E8E93] uppercase">
                Contato
              </h2>
              <ul className="mt-4 space-y-2.5 font-sans text-sm text-[#F5F5F7]/75">
                <li>
                  <a
                    href="mailto:atelie@iskra.art.br"
                    className="underline decoration-white/25 underline-offset-4 transition-colors hover:text-white hover:decoration-white"
                  >
                    atelie@iskra.art.br
                  </a>
                </li>
                <li className="text-[#8E8E93]">São Paulo · Brasil</li>
              </ul>
            </div>
          </div>

          <div className="lg:col-span-4">
            <h2 className="font-mono text-[11px] tracking-[0.16em] text-[#8E8E93] uppercase">
              Newsletter
            </h2>
            <p className="mt-4 font-sans text-sm leading-relaxed text-[#8E8E93]">
              Cartas esporádicas com novas pastas de obras, gravações de estúdio
              e notas.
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
                className="w-full rounded-xl border-white/20 text-[#F5F5F7] hover:border-white hover:bg-white hover:text-[#09090B]"
              >
                Inscrever-se na carta editorial
              </Button>

              {statusMessage ? (
                <p
                  role="status"
                  aria-live="polite"
                  className="font-sans text-xs leading-relaxed text-[#F5F5F7]"
                >
                  {statusMessage}
                </p>
              ) : null}
            </form>
          </div>
        </div>

        <div className="my-10 h-px w-full bg-white/[0.08]" />

        <div className="flex flex-col gap-3 font-mono text-[11px] tracking-[0.12em] text-[#8E8E93] uppercase sm:flex-row sm:items-center sm:justify-between">
          <p>© 2026 ISKRA · Galeria &amp; Arquivo Contemporâneo</p>
          <p>Acervo inicial em demonstração</p>
        </div>
      </div>
    </footer>
  );
}
