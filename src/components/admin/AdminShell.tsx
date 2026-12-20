"use client";

import * as React from "react";
import Link from "next/link";
import { usePathname } from "next/navigation";
import {
  Activity,
  FileText,
  Layers,
  LogOut,
  MapPin,
  MessageSquare,
  Package,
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

const ADMIN_V4_NAV: readonly AdminNavLink[] = [
  { href: "/admin?tab=obras", label: "Obras & Prints", module: "artworks_v4", icon: Layers },
  { href: "/admin?tab=participantes", label: "Participantes & PIN", module: "participants_v4", icon: Users },
  { href: "/admin?tab=territorios", label: "Territórios & Mapas", module: "territories_v4", icon: MapPin },
  { href: "/admin?tab=metricas", label: "Métricas & Logs", module: "metrics_v4", icon: Activity },
];

const ADMIN_EDITORIAL_NAV: readonly AdminNavLink[] = [
  { href: "/admin/publicacoes", label: "Publicações", module: "editorial", icon: FileText },
  { href: "/admin/notas", label: "Notas Editoriais", module: "notes", icon: StickyNote },
  { href: "/admin/artistas", label: "Artistas & Projetos", module: "artists", icon: Users },
  { href: "/admin/moderacao", label: "Moderação", module: "moderation", icon: MessageSquare },
  { href: "/admin/galeria", label: "Galeria & Estoque", module: "gallery", icon: Palette },
  { href: "/admin/pedidos", label: "Pedidos & Expedição", module: "orders", icon: Package },
];

export interface AdminShellProps {
  user: StaffUser;
  children: React.ReactNode;
}

export function AdminShell({ user, children }: AdminShellProps) {
  const pathname = usePathname() ?? "/admin";
  const visibleV4Nav = ADMIN_V4_NAV.filter((item) =>
    canAccessAdminModule(user.role, item.module)
  );
  const visibleEditorialNav = ADMIN_EDITORIAL_NAV.filter((item) =>
    canAccessAdminModule(user.role, item.module)
  );

  return (
    <div className="min-h-screen bg-[#09090B] text-[#F5F5F7] lg:grid lg:grid-cols-[260px_1fr]">
      {/* Barra lateral administrativa em Dark Mode */}
      <aside className="flex flex-col justify-between border-b border-white/[0.08] bg-[#0D0D10] px-6 py-6 text-[#F5F5F7] lg:min-h-screen lg:border-r lg:border-b-0">
        <div className="space-y-8">
          <div className="flex items-center justify-between border-b border-white/[0.08] pb-5">
            <Link href="/admin" aria-label="Painel Administrativo ISKRA">
              <IskraLogo variant="horizontal" tone="dark" size="sm" />
            </Link>
            <span className="rounded bg-[#D0BD65] px-2 py-0.5 font-mono text-[10px] font-medium tracking-[0.14em] text-[#09090B] uppercase">
              {user.role}
            </span>
          </div>

          <nav aria-label="Navegação administrativa ISKRA v4" className="space-y-1.5">
            <p className="px-3 pb-1 font-mono text-[10px] tracking-[0.14em] text-[#8E8E93] uppercase">
              Circulação v4.4
            </p>
            {visibleV4Nav.map((item) => {
              const Icon = item.icon;
              const active = pathname === "/admin" && item.href === "/admin?tab=obras";
              return (
                <Link
                  key={item.href}
                  href={item.href}
                  className={cn(
                    "flex items-center gap-3 rounded-lg px-3 py-2 font-sans text-sm transition-colors",
                    active
                      ? "bg-white text-[#09090B] font-medium"
                      : "text-[#F5F5F7]/80 hover:bg-white/10 hover:text-white"
                  )}
                >
                  <Icon className="size-4 shrink-0" aria-hidden="true" />
                  <span>{item.label}</span>
                </Link>
              );
            })}
          </nav>

          {visibleEditorialNav.length > 0 ? (
            <nav aria-label="Navegação editorial" className="space-y-1 border-t border-white/[0.08] pt-5">
              <p className="px-3 pb-1 font-mono text-[10px] tracking-[0.14em] text-[#8E8E93] uppercase">
                Acervo Editorial
              </p>
              {visibleEditorialNav.map((item) => {
                const Icon = item.icon;
                const active =
                  pathname === item.href || pathname.startsWith(`${item.href}/`);

                return (
                  <Link
                    key={item.href}
                    href={item.href}
                    aria-current={active ? "page" : undefined}
                    className={cn(
                      "flex items-center gap-3 rounded-lg px-3 py-2 font-sans text-xs transition-colors",
                      active
                        ? "bg-white/15 text-white font-medium"
                        : "text-[#8E8E93] hover:bg-white/5 hover:text-[#F5F5F7]"
                    )}
                  >
                    <Icon className="size-3.5 shrink-0" aria-hidden="true" />
                    <span>{item.label}</span>
                  </Link>
                );
              })}
            </nav>
          ) : null}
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
