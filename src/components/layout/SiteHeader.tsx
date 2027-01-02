"use client";

import * as React from "react";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { Bookmark, Home, Layers, Map, Plus } from "lucide-react";
import { ISKRA_PRIMARY_ACTION } from "@/lib/design-tokens";
import { cn } from "@/lib/utils";

export interface SiteHeaderProps {
  className?: string;
}

const DESKTOP_NAV_ITEMS = [
  { href: "/", label: "Início" },
  { href: "/feed", label: "Registros" },
  { href: "/obras", label: "Obras" },
  { href: "/acervo", label: "Acervo" },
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
            aria-label="RUÍDO — Ir para a página inicial"
            className="font-mono text-sm tracking-[0.25em] uppercase text-white"
          >
            RUÍDO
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
                      ? "text-[#6FA3B8]"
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
              className="flex items-center gap-2 border border-white/20 px-4 py-2 text-xs uppercase tracking-widest text-white transition hover:border-[#6FA3B8] hover:text-[#94C5D8]"
            >
              <Plus className="h-3.5 w-3.5" aria-hidden="true" />
              <span>{ISKRA_PRIMARY_ACTION.label}</span>
            </Link>
          ) : (
            <span className="w-[108px]" aria-hidden="true" />
          )}
        </div>
      </header>

      {/* Mobile Topbar mínima (marca + atalhos discretos Acervo, Registros e Coleção) */}
      <header className="sticky top-0 z-40 flex h-14 items-center justify-between gap-2 border-b border-white/10 bg-[#0c0c0c]/85 px-4 backdrop-blur-md md:hidden">
        <Link
          href="/"
          aria-label="RUÍDO — Página inicial"
          className="shrink-0 font-mono text-xs tracking-[0.22em] uppercase text-white"
        >
          RUÍDO
        </Link>
        <div className="flex items-center gap-1.5">
          <Link
            href="/acervo"
            aria-current={isRouteActive(pathname, "/acervo") ? "page" : undefined}
            className={cn(
              "inline-flex items-center border px-2 py-1 font-mono text-[10px] tracking-[0.12em] uppercase transition-colors rounded-none",
              isRouteActive(pathname, "/acervo")
                ? "border-[#6FA3B8] bg-[rgba(111,163,184,0.14)] text-[#94C5D8]"
                : "border-[#222222] bg-[#111111] text-white/80 hover:border-white/40 hover:text-white"
            )}
          >
            <span>Acervo</span>
          </Link>
          <Link
            href="/feed"
            aria-current={isRouteActive(pathname, "/feed") ? "page" : undefined}
            className={cn(
              "inline-flex items-center border px-2 py-1 font-mono text-[10px] tracking-[0.12em] uppercase transition-colors rounded-none",
              isRouteActive(pathname, "/feed")
                ? "border-[#6FA3B8] bg-[rgba(111,163,184,0.14)] text-[#94C5D8]"
                : "border-[#222222] bg-[#111111] text-white/80 hover:border-white/40 hover:text-white"
            )}
          >
            <span>Registros</span>
          </Link>
          <Link
            href="/colecao"
            aria-current={isRouteActive(pathname, "/colecao") ? "page" : undefined}
            className={cn(
              "inline-flex items-center gap-1 border px-2 py-1 font-mono text-[10px] tracking-[0.12em] uppercase transition-colors rounded-none",
              isRouteActive(pathname, "/colecao")
                ? "border-[#6FA3B8] bg-[rgba(111,163,184,0.14)] text-[#94C5D8]"
                : "border-[#222222] bg-[#111111] text-white/80 hover:border-white/40 hover:text-white"
            )}
          >
            <Bookmark className="h-3 w-3 shrink-0" aria-hidden="true" />
            <span>Coleção</span>
          </Link>
        </div>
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
                  active ? "text-[#6FA3B8]" : "text-white/50"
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
            <span className="flex h-6 w-6 items-center justify-center rounded-full bg-[#6FA3B8] text-[#0c0c0c]">
              <Plus className="h-3.5 w-3.5" aria-hidden="true" />
            </span>
            <span>{ISKRA_PRIMARY_ACTION.label}</span>
          </Link>
        </div>
      </nav>
    </>
  );
}
