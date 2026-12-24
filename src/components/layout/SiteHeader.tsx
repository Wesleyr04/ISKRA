"use client";

import * as React from "react";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { Home, Layers, Map, Plus } from "lucide-react";
import { ISKRA_PRIMARY_ACTION } from "@/lib/design-tokens";
import { cn } from "@/lib/utils";

export interface SiteHeaderProps {
  className?: string;
}

const DESKTOP_NAV_ITEMS = [
  { href: "/", label: "Início" },
  { href: "/obras", label: "Obras" },
  { href: "/prints", label: "Prints" },
  { href: "/dominio", label: "Domínio" },
  { href: "/colecao", label: "Coleção" },
] as const;

const MOBILE_NAV_ITEMS = [
  { href: "/", label: "Início", icon: Home },
  { href: "/obras", label: "Obras", icon: Layers },
  { href: "/dominio", label: "Domínio", icon: Map },
] as const;

function isRouteActive(pathname: string, href: string): boolean {
  if (href === "/") return pathname === "/";
  if (href === "/obras") {
    return pathname === "/obras" || pathname.startsWith("/obra/");
  }
  return pathname === href || pathname.startsWith(`${href}/`);
}

export function SiteHeader({ className }: SiteHeaderProps) {
  const pathname = usePathname() ?? "/";
  const isOnPublishRoute = isRouteActive(pathname, ISKRA_PRIMARY_ACTION.href);

  return (
    <>
      {/* Desktop Topbar */}
      <header
        className={cn(
          "sticky top-0 z-40 hidden border-b border-white/10 bg-[#0c0c0c]/80 backdrop-blur-md md:block",
          className
        )}
      >
        <div className="mx-auto flex h-16 max-w-6xl items-center justify-between px-8">
          <Link
            href="/"
            aria-label="ISKRA — Ir para a página inicial"
            className="font-mono text-sm tracking-[0.25em] uppercase text-white"
          >
            ISKRA
          </Link>

          <nav
            aria-label="Navegação principal"
            className="flex items-center gap-8"
          >
            {DESKTOP_NAV_ITEMS.map(({ href, label }) => {
              const active = isRouteActive(pathname, href);
              return (
                <Link
                  key={href}
                  href={href}
                  aria-current={active ? "page" : undefined}
                  className={cn(
                    "text-xs uppercase tracking-widest transition-colors",
                    active
                      ? "text-[#ff4d2e]"
                      : "text-white/60 hover:text-white"
                  )}
                >
                  {label}
                </Link>
              );
            })}
          </nav>

          {!isOnPublishRoute ? (
            <Link
              href={ISKRA_PRIMARY_ACTION.href}
              className="flex items-center gap-2 border border-white/20 px-4 py-2 text-xs uppercase tracking-widest text-white transition hover:border-[#ff4d2e] hover:text-[#ff4d2e]"
            >
              <Plus className="h-3.5 w-3.5" aria-hidden="true" />
              <span>{ISKRA_PRIMARY_ACTION.label}</span>
            </Link>
          ) : (
            <span className="w-[108px]" aria-hidden="true" />
          )}
        </div>
      </header>

      {/* Mobile Topbar mínima (apenas marca) */}
      <header className="sticky top-0 z-40 flex h-14 items-center justify-between border-b border-white/10 bg-[#0c0c0c]/85 px-5 backdrop-blur-md md:hidden">
        <Link
          href="/"
          aria-label="ISKRA — Página inicial"
          className="font-mono text-xs tracking-[0.25em] uppercase text-white"
        >
          ISKRA
        </Link>
        <span className="font-mono text-[10px] uppercase tracking-widest text-white/40">
          circulação urbano-digital
        </span>
      </header>

      {/* Mobile Bottom Navigation */}
      <nav
        aria-label="Navegação principal mobile"
        className="fixed bottom-0 left-0 right-0 z-50 border-t border-white/10 bg-[#0c0c0c]/95 backdrop-blur-md md:hidden"
      >
        <div className="grid h-16 grid-cols-4 items-center px-2">
          {MOBILE_NAV_ITEMS.map(({ href, label, icon: Icon }) => {
            const active = isRouteActive(pathname, href);
            return (
              <Link
                key={href}
                href={href}
                aria-current={active ? "page" : undefined}
                className={cn(
                  "flex flex-col items-center justify-center gap-1 py-1 text-[10px] uppercase tracking-wider transition-colors",
                  active ? "text-[#ff4d2e]" : "text-white/50"
                )}
              >
                <Icon
                  className="h-4 w-4"
                  strokeWidth={active ? 2 : 1.5}
                  aria-hidden="true"
                />
                <span>{label}</span>
              </Link>
            );
          })}

          <Link
            href={ISKRA_PRIMARY_ACTION.href}
            aria-current={isOnPublishRoute ? "page" : undefined}
            className="flex flex-col items-center justify-center gap-1 py-1 text-[10px] uppercase tracking-wider text-white"
          >
            <span className="flex h-6 w-6 items-center justify-center rounded-full bg-[#ff4d2e] text-white">
              <Plus className="h-3.5 w-3.5" aria-hidden="true" />
            </span>
            <span>{ISKRA_PRIMARY_ACTION.label}</span>
          </Link>
        </div>
      </nav>
    </>
  );
}
