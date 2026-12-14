"use client";

import * as React from "react";
import {
  ARTWORKS,
  FEED_BLOCKS,
  FEED_POSTS,
  STUDIO_META,
  type Artwork,
} from "@/data/iskra";
import { VideoHeader } from "@/components/VideoHeader";
import { EditorialFeed } from "@/components/EditorialFeed";
import { ArtworkStage } from "@/components/ArtworkStage";
import { PurchaseDrawer } from "@/components/PurchaseDrawer";
import { cn } from "@/lib/utils";

type MobileTab = "obras" | "feed";

export default function IskraHomePage() {
  const [currentArtworkIndex, setCurrentArtworkIndex] =
    React.useState<number>(0);
  const [selectedPostId, setSelectedPostId] = React.useState<string | null>(
    null
  );
  const [mobileTab, setMobileTab] = React.useState<MobileTab>("obras");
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
      setMobileTab("obras");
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
    <div className="min-h-screen w-full bg-background text-foreground lg:grid lg:h-screen lg:grid-cols-[34%_66%] lg:overflow-hidden">
      {/* BARRA SUPERIOR FIXA NO MOBILE (< lg): Alternador OBRAS | FEED */}
      <nav
        aria-label="Alternar visualização mobile"
        className="sticky top-0 z-30 flex h-12 w-full items-stretch justify-between border-b border-border bg-background lg:hidden"
      >
        <div className="flex items-center px-5">
          <span className="font-mono text-xs font-medium tracking-[0.28em] text-foreground uppercase">
            {STUDIO_META.name}
          </span>
        </div>

        <div role="tablist" className="grid grid-cols-2 border-l border-border">
          <button
            type="button"
            role="tab"
            aria-selected={mobileTab === "obras"}
            onClick={() => {
              setMobileTab("obras");
              window.scrollTo({ top: 0, behavior: "smooth" });
            }}
            className={cn(
              "px-6 font-mono text-[11px] tracking-[0.2em] uppercase transition-colors cursor-pointer focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-inset focus-visible:ring-foreground",
              mobileTab === "obras"
                ? "bg-foreground text-background font-medium"
                : "bg-background text-muted-foreground hover:text-foreground"
            )}
          >
            OBRAS
          </button>

          <button
            type="button"
            role="tab"
            aria-selected={mobileTab === "feed"}
            onClick={() => {
              setMobileTab("feed");
              window.scrollTo({ top: 0, behavior: "smooth" });
            }}
            className={cn(
              "border-l border-border px-6 font-mono text-[11px] tracking-[0.2em] uppercase transition-colors cursor-pointer focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-inset focus-visible:ring-foreground",
              mobileTab === "feed"
                ? "bg-foreground text-background font-medium"
                : "bg-background text-muted-foreground hover:text-foreground"
            )}
          >
            FEED
          </button>
        </div>
      </nav>

      {/* COLUNA ESQUERDA (34% no desktop): Vídeo fixo no topo + Feed com scroll independente */}
      <div
        className={cn(
          "flex-col bg-background lg:flex lg:h-screen lg:overflow-hidden lg:border-r lg:border-border",
          mobileTab === "feed" ? "flex" : "hidden"
        )}
      >
        <VideoHeader />

        <EditorialFeed
          blocks={FEED_BLOCKS}
          posts={FEED_POSTS}
          artworks={ARTWORKS}
          selectedPostId={selectedPostId}
          onSelectPost={setSelectedPostId}
          onSelectArtwork={handleNavigateToArtwork}
        />
      </div>

      {/* COLUNA DIREITA (66% no desktop): Palco de Obras fixo + Nota Curatorial */}
      <main
        className={cn(
          "bg-background lg:block lg:h-screen lg:overflow-hidden",
          mobileTab === "obras" ? "block" : "hidden"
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

      {/* GAVETA LATERAL DE COMPRA DIRETA (ZERO CADASTRO) */}
      <PurchaseDrawer
        key={drawerArtwork?.id ?? "closed"}
        artwork={drawerArtwork}
        isOpen={isDrawerOpen}
        onClose={() => setDrawerArtwork(null)}
      />
    </div>
  );
}
