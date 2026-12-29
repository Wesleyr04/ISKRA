import * as React from "react";
import Link from "next/link";
import { ArrowUpRight } from "lucide-react";
import { IskraLogo } from "@/components/brand";
import { cn } from "@/lib/utils";

export interface SiteFooterProps {
  className?: string;
}

const FOOTER_NAV_ITEMS = [
  { label: "Início", href: "/" },
  { label: "Registros", href: "/feed" },
  { label: "Obras", href: "/obras" },
  { label: "Domínio", href: "/dominio" },
  { label: "Coleção", href: "/colecao" },
  { label: "Publicar", href: "/enviar" },
] as const;

const DEFAULT_CONTACT_HREF = "mailto:atelie@iskra.art.br";

function resolveSafeContactHref(): string {
  const raw = process.env.NEXT_PUBLIC_CONTACT_URL?.trim();
  if (!raw) return DEFAULT_CONTACT_HREF;
  if (raw.startsWith("mailto:") || raw.startsWith("https://")) {
    return raw;
  }
  return DEFAULT_CONTACT_HREF;
}

export function SiteFooter({ className }: SiteFooterProps) {
  const contactHref = resolveSafeContactHref();
  const isExternal = contactHref.startsWith("https://");

  return (
    <footer
      className={cn(
        "border-t border-white/10 bg-[#0c0c0c] pb-20 text-[#f4f1ea] md:pb-0",
        className
      )}
    >
      <div className="mx-auto w-full max-w-6xl px-5 py-10 md:px-8 md:py-12">
        <div className="flex flex-col justify-between gap-8 md:flex-row md:items-end">
          {/* Esquerda: Logo + ISKRA + frase curta */}
          <div className="space-y-3">
            <IskraLogo variant="horizontal" tone="dark" size="md" />
            <p className="max-w-xs font-serif text-lg leading-snug text-[#f4f1ea]/85">
              Um espaço para aquilo que desperta.
            </p>
          </div>

          {/* Direita: Links reais de navegação + opção discreta "Converse conosco" */}
          <div className="flex flex-col gap-5 md:items-end">
            <nav aria-label="Navegação do rodapé">
              <ul className="flex flex-wrap items-center gap-x-5 gap-y-2">
                {FOOTER_NAV_ITEMS.map((item) => (
                  <li key={item.href}>
                    <Link
                      href={item.href}
                      className="font-mono text-[11px] uppercase tracking-[0.14em] text-[#f4f1ea]/65 transition-colors hover:text-[#ff4d2e]"
                    >
                      {item.label}
                    </Link>
                  </li>
                ))}
              </ul>
            </nav>

            <a
              href={contactHref}
              target={isExternal ? "_blank" : undefined}
              rel={isExternal ? "noopener noreferrer" : undefined}
              className="inline-flex w-fit items-center gap-1.5 font-mono text-[11px] uppercase tracking-[0.14em] text-[#f4f1ea] underline decoration-white/25 underline-offset-4 transition-colors hover:text-[#ff4d2e] hover:decoration-[#ff4d2e]"
            >
              <span>Converse conosco</span>
              <ArrowUpRight className="size-3.5 shrink-0" aria-hidden="true" />
            </a>
          </div>
        </div>

        <div className="my-7 h-px w-full bg-white/[0.08]" />

        <p className="font-mono text-[11px] tracking-[0.12em] text-[#8E8E93] uppercase">
          © 2026 ISKRA
        </p>
      </div>
    </footer>
  );
}
