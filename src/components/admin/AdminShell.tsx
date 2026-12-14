"use client";

import * as React from "react";
import Link from "next/link";
import { usePathname } from "next/navigation";
import {
  FileText,
  LayoutDashboard,
  LogOut,
  MessageSquare,
  Palette,
  StickyNote,
  Users,
  ExternalLink,
} from "lucide-react";
import { IskraLogo } from "@/components/brand";
import {
  canAccessAdminModule,
  type AdminModule,
  type StaffUser,
} from "@/domain/types/auth";
import { signOutAdminAction } from "@/actions/admin.actions";
import { cn } from "@/lib/utils";

interface AdminNavLink {
  readonly href: string;
  readonly label: string;
  readonly module: AdminModule;
  readonly icon: React.ComponentType<{ className?: string }>;
}

const ADMIN_NAV: readonly AdminNavLink[] = [
  { href: "/admin", label: "Dashboard", module: "dashboard", icon: LayoutDashboard },
  { href: "/admin/publicacoes", label: "Publicações", module: "editorial", icon: FileText },
  { href: "/admin/notas", label: "Notas Editoriais", module: "notes", icon: StickyNote },
  { href: "/admin/artistas", label: "Artistas & Projetos", module: "artists", icon: Users },
  { href: "/admin/moderacao", label: "Moderação", module: "moderation", icon: MessageSquare },
];

export interface AdminShellProps {
  user: StaffUser;
  children: React.ReactNode;
}

export function AdminShell({ user, children }: AdminShellProps) {
  const pathname = usePathname() ?? "/admin";
  const visibleNav = ADMIN_NAV.filter((item) =>
    canAccessAdminModule(user.role, item.module)
  );

  return (
    <div className="min-h-screen bg-paper text-charcoal lg:grid lg:grid-cols-[260px_1fr]">
      {/* Barra lateral administrativa em Carvão */}
      <aside className="flex flex-col justify-between border-b border-charcoal bg-charcoal px-6 py-6 text-paper lg:min-h-screen lg:border-r lg:border-b-0">
        <div className="space-y-8">
          <div className="flex items-center justify-between border-b border-paper/15 pb-5">
            <Link href="/admin" aria-label="Painel Administrativo ISKRA">
              <IskraLogo variant="horizontal" tone="dark" size="sm" />
            </Link>
            <span className="bg-spark px-2 py-0.5 font-tech text-[10px] font-medium tracking-[0.14em] text-charcoal uppercase">
              {user.role}
            </span>
          </div>

          <nav aria-label="Navegação administrativa" className="space-y-1.5">
            {visibleNav.map((item) => {
              const Icon = item.icon;
              const active =
                item.href === "/admin"
                  ? pathname === "/admin"
                  : pathname === item.href || pathname.startsWith(`${item.href}/`);

              return (
                <Link
                  key={item.href}
                  href={item.href}
                  aria-current={active ? "page" : undefined}
                  className={cn(
                    "flex items-center gap-3 px-3 py-2.5 font-sans text-sm transition-colors",
                    active
                      ? "bg-paper text-charcoal font-medium"
                      : "text-paper/80 hover:bg-paper/10 hover:text-paper"
                  )}
                >
                  <Icon className="size-4 shrink-0" aria-hidden="true" />
                  <span>{item.label}</span>
                </Link>
              );
            })}

            {canAccessAdminModule(user.role, "gallery") ? (
              <div className="pt-4">
                <p className="px-3 pb-1.5 font-tech text-[10px] tracking-[0.16em] text-paper/45 uppercase">
                  Etapa 5 · Comercial
                </p>
                <span className="flex items-center gap-3 px-3 py-2 font-sans text-sm text-paper/45">
                  <Palette className="size-4 shrink-0" aria-hidden="true" />
                  <span>Galeria &amp; Pedidos (Etapa 5)</span>
                </span>
              </div>
            ) : null}
          </nav>
        </div>

        <div className="mt-8 space-y-4 border-t border-paper/15 pt-5">
          <div className="text-xs">
            <p className="font-medium text-paper">{user.displayName}</p>
            <p className="truncate text-paper/60">{user.email}</p>
          </div>

          <div className="flex items-center justify-between gap-2">
            <Link
              href="/"
              className="inline-flex items-center gap-1.5 font-tech text-[10px] tracking-[0.14em] text-spark uppercase hover:underline"
            >
              <span>Ver site</span>
              <ExternalLink className="size-3" aria-hidden="true" />
            </Link>

            <form action={signOutAdminAction}>
              <button
                type="submit"
                className="inline-flex items-center gap-1.5 font-tech text-[10px] tracking-[0.14em] text-paper/75 uppercase hover:text-paper cursor-pointer"
              >
                <LogOut className="size-3" aria-hidden="true" />
                <span>Sair</span>
              </button>
            </form>
          </div>
        </div>
      </aside>

      {/* Área funcional principal */}
      <main className="min-w-0 px-5 py-8 sm:px-8 lg:px-12 lg:py-10">
        {children}
      </main>
    </div>
  );
}
