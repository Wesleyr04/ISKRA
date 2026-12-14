"use client";

import * as React from "react";
import {
  ARTWORKS,
  FEED_BLOCKS,
  FEED_POSTS,
  STUDIO_META,
  type Artwork,
} from "@/data/iskra";
import { EditorialFeed } from "@/components/EditorialFeed";
import { ArtworkStage } from "@/components/ArtworkStage";
import { PurchaseDrawer } from "@/components/PurchaseDrawer";
import { cn } from "@/lib/utils";

type MobileSection = "obras" | "feed";

export default function IskraHomePage() {
  const [currentArtworkIndex, setCurrentArtworkIndex] =
    React.useState<number>(0);
  const [selectedPostId, setSelectedPostId] = React.useState<string | null>(
    null
  );
  const [mobileSection, setMobileSection] =
    React.useState<MobileSection>("obras");
  const [drawerArtwork, setDrawerArtwork] = React.useState<Artwork | null>(
    null
  );

  const isDrawerOpen = drawerArtwork !== null;

  const goPrevArtwork = React.useCallback(() => {
    setCurrentArtworkIndex(
      (prev) => (prev - 1 + ARTWORKS.length) % ARTWORKS.length
    );
  }, []);

  const goNextArtwork = React.useCallback(() => {
    setCurrentArtworkIndex((prev) => (prev + 1) % ARTWORKS.length);
  }, []);

  const handleNavigateToArtwork = React.useCallback((artworkId: string) => {
    const targetIndex = ARTWORKS.findIndex((item) => item.id === artworkId);
    if (targetIndex >= 0) {
      setCurrentArtworkIndex(targetIndex);
      setMobileSection("obras");
      if (typeof window !== "undefined") {
        window.scrollTo({ top: 0, behavior: "smooth" });
      }
    }
  }, []);

  React.useEffect(() => {
    const handleKeyDown = (event: KeyboardEvent) => {
      if (isDrawerOpen) {
        if (event.key === "Escape") {
          event.preventDefault();
          setDrawerArtwork(null);
        }
        return;
      }

      const target = event.target as HTMLElement | null;
      if (
        target &&
        (target.tagName === "INPUT" ||
          target.tagName === "TEXTAREA" ||
          target.tagName === "SELECT" ||
          target.isContentEditable)
      ) {
        return;
      }

      if (event.key === "ArrowLeft") {
        event.preventDefault();
        goPrevArtwork();
      } else if (event.key === "ArrowRight") {
        event.preventDefault();
        goNextArtwork();
      }
    };

    window.addEventListener("keydown", handleKeyDown);
    return () => window.removeEventListener("keydown", handleKeyDown);
  }, [goNextArtwork, goPrevArtwork, isDrawerOpen]);

  return (
    <div className="min-h-screen w-full bg-background text-foreground lg:grid lg:h-screen lg:grid-cols-[minmax(320px,30%)_1fr] xl:grid-cols-[minmax(350px,29%)_1fr] lg:overflow-hidden">
      {/* CABEÇALHO EDITORIAL LEVE NO MOBILE (< lg) */}
      <header className="sticky top-0 z-30 flex h-13 w-full items-center justify-between border-b border-border/80 bg-background/95 px-6 backdrop-blur-[2px] lg:hidden">
        <span className="font-serif text-[22px] leading-none font-normal tracking-tight text-foreground">
          {STUDIO_META.name}
        </span>

        <nav
          aria-label="Seções do espaço Iskra"
          className="flex items-center gap-6"
        >
          <button
            type="button"
            aria-current={mobileSection === "obras" ? "page" : undefined}
            onClick={() => {
              setMobileSection("obras");
              window.scrollTo({ top: 0, behavior: "smooth" });
            }}
            className={cn(
              "py-1 font-mono text-[10px] tracking-[0.2em] uppercase transition-colors cursor-pointer focus-visible:outline-none",
              mobileSection === "obras"
                ? "text-foreground border-b border-foreground font-medium"
                : "text-muted-foreground hover:text-foreground"
            )}
          >
            Arquivo ({String(ARTWORKS.length).padStart(2, "0")})
          </button>

          <button
            type="button"
            aria-current={mobileSection === "feed" ? "page" : undefined}
            onClick={() => {
              setMobileSection("feed");
              window.scrollTo({ top: 0, behavior: "smooth" });
            }}
            className={cn(
              "py-1 font-mono text-[10px] tracking-[0.2em] uppercase transition-colors cursor-pointer focus-visible:outline-none",
              mobileSection === "feed"
                ? "text-foreground border-b border-foreground font-medium"
                : "text-muted-foreground hover:text-foreground"
            )}
          >
            Caderno
          </button>
        </nav>
      </header>

      {/* ÁREA 01 — FEED LATERAL (Única coluna vertical com rolagem independente) */}
      <aside
        aria-label="Caderno e publicações do ateliê"
        className={cn(
          "bg-background lg:block lg:h-screen lg:overflow-hidden lg:border-r lg:border-border/80",
          mobileSection === "feed" ? "block" : "hidden"
        )}
      >
        <EditorialFeed
          blocks={FEED_BLOCKS}
          posts={FEED_POSTS}
          artworks={ARTWORKS}
          selectedPostId={selectedPostId}
          onSelectPost={setSelectedPostId}
          onSelectArtwork={handleNavigateToArtwork}
        />
      </aside>

      {/* ÁREA 02 — EXIBIÇÃO PRINCIPAL (Obra dominante + Nota editorial secundária, sem 3ª coluna) */}
      <main
        className={cn(
          "bg-background lg:block lg:h-screen lg:overflow-hidden",
          mobileSection === "obras" ? "block" : "hidden"
        )}
      >
        <ArtworkStage
          artworks={ARTWORKS}
          currentIndex={currentArtworkIndex}
          onPrev={goPrevArtwork}
          onNext={goNextArtwork}
          onSelectIndex={setCurrentArtworkIndex}
          onOpenPurchase={(artwork) => setDrawerArtwork(artwork)}
        />
      </main>

      {/* CAMADA CONTEXTUAL DE CONSULTA / AQUISIÇÃO (acionada apenas sob interesse explícito) */}
      <PurchaseDrawer
        key={drawerArtwork?.id ?? "closed"}
        artwork={drawerArtwork}
        isOpen={isDrawerOpen}
        onClose={() => setDrawerArtwork(null)}
      />
    </div>
  );
}
