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
    <div className="flex min-h-screen flex-col overflow-x-clip bg-[#0c0c0c] text-[#f4f1ea] selection:bg-[#6FA3B8] selection:text-[#0c0c0c]">
      <a
        href="#main-content"
        className="sr-only focus:not-sr-only focus:fixed focus:top-3 focus:left-3 focus:z-50 focus:rounded-lg focus:bg-white focus:px-4 focus:py-2 focus:font-mono focus:text-xs focus:tracking-[0.14em] focus:text-[#0c0c0c] focus:uppercase"
      >
        Ir para o conteúdo principal
      </a>

      <React.Suspense
        fallback={
          <header className="sticky top-0 z-40 h-14 border-b border-white/10 bg-[#0c0c0c]/85 backdrop-blur-md md:h-16" />
        }
      >
        <SiteHeader />
      </React.Suspense>

      <main id="main-content" className={cn("flex-1 pb-24 md:pb-16", className)}>
        {children}
      </main>

      <SiteFooter />
    </div>
  );
}

export { SiteShell as AppShell };
