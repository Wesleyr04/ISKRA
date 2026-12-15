import * as React from "react";
import { SiteHeader } from "./SiteHeader";
import { SiteFooter } from "./SiteFooter";
import { cn } from "@/lib/utils";

export interface SiteShellProps {
  children: React.ReactNode;
  className?: string;
}

export function SiteShell({ children, className }: SiteShellProps) {
  return (
    <div className="flex min-h-screen flex-col bg-[#09090B] text-[#F5F5F7]">
      <a
        href="#main-content"
        className="sr-only focus:not-sr-only focus:fixed focus:top-3 focus:left-3 focus:z-50 focus:rounded-lg focus:bg-white focus:px-4 focus:py-2 focus:font-mono focus:text-xs focus:tracking-[0.14em] focus:text-[#09090B] focus:uppercase"
      >
        Ir para o conteúdo principal
      </a>

      <React.Suspense
        fallback={
          <header className="fixed top-0 inset-x-0 z-50 h-16 border-b border-white/[0.08] bg-black/80 backdrop-blur-md" />
        }
      >
        <SiteHeader />
      </React.Suspense>

      <main id="main-content" className={cn("flex-1 pt-16", className)}>
        {children}
      </main>

      <SiteFooter />
    </div>
  );
}
