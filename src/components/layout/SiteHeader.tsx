"use client";

import * as React from "react";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { Menu, Plus, X } from "lucide-react";
import { IskraLogo } from "@/components/brand";
import {
  ISKRA_BRAND_RATIONALE,
  ISKRA_NAV_ITEMS,
  ISKRA_PRIMARY_ACTION,
} from "@/lib/design-tokens";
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
        "fixed top-0 inset-x-0 z-50 border-b border-white/[0.08] bg-black/80 backdrop-blur-md",
        className
      )}
    >
      <div className="mx-auto flex h-16 w-full max-w-[1440px] items-center justify-between px-6 md:px-12">
        <Link
          href="/"
          aria-label="ISKRA — Ir para a página inicial"
          className="inline-flex items-center focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-white"
        >
          <span className="hidden sm:inline-flex">
            <IskraLogo variant="horizontal" tone="dark" size="sm" />
          </span>
          <span className="inline-flex sm:hidden">
            <IskraLogo variant="compact" tone="dark" size="sm" />
          </span>
        </Link>

        <nav
          aria-label="Navegação principal"
          className="hidden items-center gap-7 md:flex"
        >
          {ISKRA_NAV_ITEMS.map((item) => {
            const active = isRouteActive(pathname, item.href);
            return (
              <Link
                key={item.href}
                href={item.href}
                aria-current={active ? "page" : undefined}
                className={cn(
                  "type-nav relative py-1.5 transition-colors",
                  active
                    ? "text-[#F5F5F7]"
                    : "text-[#8E8E93] hover:text-[#F5F5F7]"
                )}
              >
                <span>{item.label}</span>
                {active ? (
                  <span
                    aria-hidden="true"
                    className="absolute inset-x-0 -bottom-0.5 h-[1.5px] bg-white shadow-[0_0_8px_rgba(255,255,255,0.65)]"
                  />
                ) : null}
              </Link>
            );
          })}
        </nav>

        <div className="flex items-center gap-2.5">
          <Link
            href={ISKRA_PRIMARY_ACTION.href}
            aria-current={
              isRouteActive(pathname, ISKRA_PRIMARY_ACTION.href)
                ? "page"
                : undefined
            }
            className={cn(
              "inline-flex items-center gap-1.5 rounded-full px-3.5 py-1.5 font-mono text-[11px] font-medium tracking-[0.14em] uppercase transition-colors",
              isRouteActive(pathname, ISKRA_PRIMARY_ACTION.href)
                ? "bg-[#D0BD65] text-[#09090B]"
                : "border border-white/25 bg-white text-[#09090B] hover:opacity-90"
            )}
          >
            <Plus className="size-3" aria-hidden="true" />
            <span>{ISKRA_PRIMARY_ACTION.label}</span>
          </Link>

          <button
            type="button"
            onClick={() =>
              setOpenForPathname((prev) => (prev === pathname ? null : pathname))
            }
            aria-expanded={mobileOpen}
            aria-controls="iskra-mobile-navigation"
            aria-label={
              mobileOpen ? "Fechar menu de navegação" : "Abrir menu de navegação"
            }
            className="inline-flex items-center gap-2 rounded-full border border-white/15 bg-[#111113] px-3.5 py-1.5 font-mono text-[11px] tracking-[0.14em] text-[#F5F5F7] uppercase transition-colors hover:border-white/40 md:hidden cursor-pointer"
          >
            <span>{mobileOpen ? "Fechar" : "Menu"}</span>
            {mobileOpen ? (
              <X className="size-3.5" aria-hidden="true" />
            ) : (
              <Menu className="size-3.5" aria-hidden="true" />
            )}
          </button>
        </div>
      </div>

      {mobileOpen ? (
        <div
          id="iskra-mobile-navigation"
          role="dialog"
          aria-modal="true"
          aria-label="Menu principal ISKRA"
          className="fixed inset-x-0 top-16 bottom-0 z-50 flex flex-col justify-between overflow-y-auto bg-[#09090B] px-6 py-8 md:hidden"
        >
          <nav
            aria-label="Navegação principal mobile"
            className="divide-y divide-white/[0.08]"
          >
            {ISKRA_NAV_ITEMS.map((item, index) => {
              const active = isRouteActive(pathname, item.href);
              return (
                <Link
                  key={item.href}
                  href={item.href}
                  aria-current={active ? "page" : undefined}
                  onClick={() => setOpenForPathname(null)}
                  className="group flex items-baseline justify-between gap-4 py-5"
                >
                  <div>
                    <span className="block font-mono text-[10px] tracking-[0.18em] text-[#8E8E93] uppercase">
                      0{index + 1}
                    </span>
                    <span
                      className={cn(
                        "mt-1 block font-serif text-3xl leading-none",
                        active ? "text-white" : "text-[#F5F5F7]/85"
                      )}
                    >
                      {item.label}
                    </span>
                    <span className="mt-2 block font-sans text-sm text-[#8E8E93]">
                      {item.description}
                    </span>
                  </div>
                </Link>
              );
            })}
          </nav>

          <div className="mt-8 space-y-5 border-t border-white/[0.08] pt-5">
            <Link
              href={ISKRA_PRIMARY_ACTION.href}
              onClick={() => setOpenForPathname(null)}
              className="inline-flex w-full items-center justify-center gap-2 rounded-full bg-white px-5 py-3 font-mono text-xs font-medium tracking-[0.14em] text-[#09090B] uppercase"
            >
              <Plus className="size-3.5" aria-hidden="true" />
              <span>Enviar obra</span>
            </Link>
            <p className="font-serif text-lg italic text-[#8E8E93]">
              {ISKRA_BRAND_RATIONALE.tagline}
            </p>
          </div>
        </div>
      ) : null}
    </header>
  );
}
