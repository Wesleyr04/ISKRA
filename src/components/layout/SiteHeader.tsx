"use client";

import * as React from "react";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { Menu, X } from "lucide-react";
import { IskraLogo } from "@/components/brand";
import { Container } from "@/components/ui";
import { ISKRA_BRAND_RATIONALE, ISKRA_NAV_ITEMS } from "@/lib/design-tokens";
import { cn } from "@/lib/utils";

export interface SiteHeaderProps {
  className?: string;
}

function isRouteActive(pathname: string, href: string): boolean {
  if (href === "/") return pathname === "/";
  return pathname === href || pathname.startsWith(`${href}/`);
}

export function SiteHeader({ className }: SiteHeaderProps) {
  const pathname = usePathname() ?? "/";
  const [openForPathname, setOpenForPathname] = React.useState<string | null>(
    null
  );
  const mobileOpen = openForPathname === pathname;

  React.useEffect(() => {
    if (!mobileOpen) return;

    const previousOverflow = document.body.style.overflow;
    document.body.style.overflow = "hidden";

    const handleKeyDown = (event: KeyboardEvent) => {
      if (event.key === "Escape") {
        setOpenForPathname(null);
      }
    };

    window.addEventListener("keydown", handleKeyDown);
    return () => {
      document.body.style.overflow = previousOverflow;
      window.removeEventListener("keydown", handleKeyDown);
    };
  }, [mobileOpen]);

  return (
    <header
      className={cn(
        "sticky top-0 z-40 border-b border-stone/55 bg-paper/95 backdrop-blur-sm",
        className
      )}
    >
      <Container className="flex h-16 items-center justify-between lg:h-[4.5rem]">
        {/* Identidade adaptada ao viewport */}
        <Link
          href="/"
          aria-label="ISKRA — Ir para a página inicial"
          className="inline-flex items-center focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-charcoal"
        >
          <span className="hidden sm:inline-flex">
            <IskraLogo variant="horizontal" tone="light" size="sm" />
          </span>
          <span className="inline-flex sm:hidden">
            <IskraLogo variant="compact" tone="light" size="sm" />
          </span>
        </Link>

        {/* Navegação principal desktop — enxuta por diretriz */}
        <nav
          aria-label="Navegação principal"
          className="hidden items-center gap-9 md:flex"
        >
          {ISKRA_NAV_ITEMS.map((item) => {
            const active = isRouteActive(pathname, item.href);
            return (
              <Link
                key={item.href}
                href={item.href}
                prefetch={item.implementedInStage2 ? undefined : false}
                aria-current={active ? "page" : undefined}
                className={cn(
                  "type-nav relative py-1 transition-colors",
                  active
                    ? "text-charcoal"
                    : "text-muted-foreground hover:text-charcoal"
                )}
              >
                <span>{item.label}</span>
                {active ? (
                  <span
                    aria-hidden="true"
                    className="absolute inset-x-0 -bottom-1 h-[1.5px] bg-oxide"
                  />
                ) : null}
              </Link>
            );
          })}
        </nav>

        {/* Acionador nativo mobile */}
        <button
          type="button"
          onClick={() =>
            setOpenForPathname((prev) => (prev === pathname ? null : pathname))
          }
          aria-expanded={mobileOpen}
          aria-controls="iskra-mobile-navigation"
          aria-label={mobileOpen ? "Fechar menu de navegação" : "Abrir menu de navegação"}
          className="inline-flex items-center gap-2 border border-stone/70 px-3 py-2 font-tech text-[11px] font-medium tracking-[0.16em] text-charcoal uppercase transition-colors hover:border-charcoal md:hidden cursor-pointer"
        >
          <span>{mobileOpen ? "Fechar" : "Menu"}</span>
          {mobileOpen ? (
            <X className="size-3.5" aria-hidden="true" />
          ) : (
            <Menu className="size-3.5" aria-hidden="true" />
          )}
        </button>
      </Container>

      {/* Folha editorial mobile pensada nativamente para telas menores */}
      {mobileOpen ? (
        <div
          id="iskra-mobile-navigation"
          role="dialog"
          aria-modal="true"
          aria-label="Menu principal ISKRA"
          className="fixed inset-x-0 top-16 bottom-0 z-50 flex flex-col justify-between overflow-y-auto bg-paper px-6 py-8 md:hidden"
        >
          <nav aria-label="Navegação principal mobile" className="divide-y divide-stone/45">
            {ISKRA_NAV_ITEMS.map((item, index) => {
              const active = isRouteActive(pathname, item.href);
              return (
                <Link
                  key={item.href}
                  href={item.href}
                  prefetch={item.implementedInStage2 ? undefined : false}
                  aria-current={active ? "page" : undefined}
                  onClick={() => setOpenForPathname(null)}
                  className="group flex items-baseline justify-between gap-4 py-5"
                >
                  <div>
                    <span className="block font-tech text-[10px] tracking-[0.18em] text-muted-foreground uppercase">
                      0{index + 1}
                    </span>
                    <span
                      className={cn(
                        "mt-1 block font-serif text-3xl leading-none",
                        active ? "text-oxide" : "text-charcoal"
                      )}
                    >
                      {item.label}
                    </span>
                    <span className="mt-2 block font-sans text-sm text-muted-foreground">
                      {item.description}
                    </span>
                  </div>
                </Link>
              );
            })}
          </nav>

          <div className="mt-8 border-t border-stone/50 pt-5">
            <p className="font-serif text-lg italic text-charcoal">
              {ISKRA_BRAND_RATIONALE.tagline}
            </p>
          </div>
        </div>
      ) : null}
    </header>
  );
}
