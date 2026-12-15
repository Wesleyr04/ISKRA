"use client";

import * as React from "react";
import GlassFolder, { type FolderFile } from "@/components/ui/glass-folder-cards";
import { MediaHighlightsBar } from "@/components/feed/MediaHighlightsBar";
import { ArtworkFolioViewer } from "@/components/feed/ArtworkFolioViewer";
import { AudioFeedCard } from "@/components/feed/AudioFeedCard";
import { VideoFeedCard } from "@/components/feed/VideoFeedCard";
import { PhotoFeedCard } from "@/components/feed/PhotoFeedCard";
import { TextFeedCard } from "@/components/feed/TextFeedCard";
import type {
  DarkFeedData,
  MediaHighlightKey,
  WorkFolderSeries,
} from "@/data/dark-feed";

export interface IskraDarkFeedProps {
  data: DarkFeedData;
}

function useResponsiveFolderWidth(): number {
  const [width, setWidth] = React.useState(320);

  React.useEffect(() => {
    const update = () => {
      setWidth(window.innerWidth < 640 ? 296 : 340);
    };
    update();
    window.addEventListener("resize", update);
    return () => window.removeEventListener("resize", update);
  }, []);

  return width;
}

export function IskraDarkFeed({ data }: IskraDarkFeedProps) {
  const folderWidth = useResponsiveFolderWidth();

  const [abaAtiva, setAbaAtiva] = React.useState<MediaHighlightKey>("obras");
  const [activeAudioId, setActiveAudioId] = React.useState<string | null>(null);
  const [activeCollection, setActiveCollection] =
    React.useState<WorkFolderSeries | null>(null);
  const [activeIndex, setActiveIndex] = React.useState<number>(0);

  const openViewer = React.useCallback(
    (colecao: WorkFolderSeries, index = 0) => {
      setActiveCollection(colecao);
      setActiveIndex(index);
    },
    []
  );

  const closeViewer = React.useCallback(() => {
    setActiveCollection(null);
    setActiveIndex(0);
  }, []);

  const counts: Record<MediaHighlightKey, number> = {
    obras: data.folders.length,
    audio: data.audios.length,
    video: data.videos.length,
    foto: data.photos.length,
    texto: data.texts.length,
  };

  const handleSelectTab = (next: MediaHighlightKey) => {
    setAbaAtiva(next);
    if (next !== "audio") {
      setActiveAudioId(null);
    }
  };

  const handleActivateAudio = React.useCallback((id: string) => {
    setActiveAudioId(id);
  }, []);

  const handleDeactivateAudio = React.useCallback((id: string) => {
    setActiveAudioId((prev) => (prev === id ? null : prev));
  }, []);

  return (
    <div className="mx-auto w-full max-w-[1440px] px-6 pt-10 pb-16 md:px-12 sm:pt-12 sm:pb-20">
      {/* Cabeçalho minimalista + 5 Abas Exclusivas de Mídia */}
      <header className="space-y-8 border-b border-white/[0.08] pb-8">
        <div className="flex flex-col gap-3 sm:flex-row sm:items-end sm:justify-between">
          <div>
            <p className="font-mono text-[11px] tracking-[0.18em] text-[#8E8E93] uppercase">
              Galeria &amp; Arquivo Contemporâneo
            </p>
            <h1 className="mt-2 font-serif text-4xl leading-none tracking-tight text-[#F5F5F7] sm:text-5xl">
              ISKRA
            </h1>
          </div>

          <p className="max-w-md font-sans text-sm leading-relaxed text-[#8E8E93]">
            Séries fechadas em arquivo de vidro, registros de áudio, vídeo,
            fotografia de bastidores e notas de estúdio.
          </p>
        </div>

        <MediaHighlightsBar
          active={abaAtiva}
          onSelect={handleSelectTab}
          counts={counts}
        />
      </header>

      {/* Renderização condicional estrita: apenas a aba ativa é exibida */}
      <div className="mt-12">
        {abaAtiva === "obras" ? (
          <section
            aria-labelledby="works-folders-heading"
            data-feed-section="works"
            className="space-y-10"
          >
            <h2
              id="works-folders-heading"
              className="font-mono text-xs tracking-[0.18em] text-[#8E8E93] uppercase"
            >
              Obras · Pastas de Arquivo ({data.folders.length})
            </h2>

            <div className="grid grid-cols-1 items-end justify-items-center gap-10 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4">
              {data.folders.map((colecao, folderIdx) => {
                const files: FolderFile[] = colecao.items.map((item) => ({
                  name: item.title,
                  meta: item.meta,
                  image: item.image,
                }));

                return (
                  <div
                    key={colecao.id}
                    role="button"
                    tabIndex={0}
                    aria-label={`Abrir coleção ${colecao.label}`}
                    className="cursor-pointer focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-white"
                    onClick={(e) => {
                      if ((e.target as HTMLElement).closest(".gf-sheet")) {
                        return;
                      }
                      openViewer(colecao, 0);
                    }}
                    onKeyDown={(e) => {
                      if (e.key === "Enter" || e.key === " ") {
                        e.preventDefault();
                        openViewer(colecao, 0);
                      }
                    }}
                  >
                    <GlassFolder
                      label={colecao.label}
                      meta={colecao.meta}
                      tone="dark"
                      art={colecao.art}
                      seed={colecao.seed}
                      action="none"
                      open={false}
                      labelPlacement={colecao.labelPlacement ?? "bottom-left"}
                      width={folderWidth}
                      appear
                      appearDelay={folderIdx * 110}
                      files={files}
                      onOpenChange={() => openViewer(colecao, 0)}
                      onFileSelect={(_, index) => openViewer(colecao, index)}
                    />
                  </div>
                );
              })}
            </div>

            <p className="pt-2 text-center font-mono text-[11px] tracking-[0.16em] text-[#8E8E93] uppercase">
              Passe o cursor · Clique para abrir e folhear
            </p>
          </section>
        ) : null}

        {abaAtiva === "audio" ? (
          <section
            aria-labelledby="audio-feed-heading"
            data-feed-section="audio"
            className="space-y-5"
          >
            <h2
              id="audio-feed-heading"
              className="font-mono text-xs tracking-[0.18em] text-[#8E8E93] uppercase"
            >
              Áudio · Estúdio &amp; Escuta ({data.audios.length})
            </h2>

            <div className="grid gap-4 lg:grid-cols-2">
              {data.audios.map((audio) => (
                <AudioFeedCard
                  key={audio.id}
                  item={audio}
                  isActive={activeAudioId === audio.id}
                  onActivate={handleActivateAudio}
                  onDeactivate={handleDeactivateAudio}
                />
              ))}
            </div>
          </section>
        ) : null}

        {abaAtiva === "video" ? (
          <section
            aria-labelledby="video-feed-heading"
            data-feed-section="video"
            className="space-y-5"
          >
            <h2
              id="video-feed-heading"
              className="font-mono text-xs tracking-[0.18em] text-[#8E8E93] uppercase"
            >
              Vídeo · Registros em Movimento ({data.videos.length})
            </h2>

            <div className="grid gap-6 lg:grid-cols-2">
              {data.videos.map((video) => (
                <VideoFeedCard key={video.id} item={video} />
              ))}
            </div>
          </section>
        ) : null}

        {abaAtiva === "foto" ? (
          <section
            aria-labelledby="photo-feed-heading"
            data-feed-section="photo"
            className="space-y-5"
          >
            <h2
              id="photo-feed-heading"
              className="font-mono text-xs tracking-[0.18em] text-[#8E8E93] uppercase"
            >
              Foto · Bastidores &amp; Luz ({data.photos.length})
            </h2>

            <div className="grid gap-6 md:grid-cols-2">
              {data.photos.map((photo) => (
                <PhotoFeedCard key={photo.id} item={photo} />
              ))}
            </div>
          </section>
        ) : null}

        {abaAtiva === "texto" ? (
          <section
            aria-labelledby="text-feed-heading"
            data-feed-section="text"
            className="space-y-5"
          >
            <h2
              id="text-feed-heading"
              className="font-mono text-xs tracking-[0.18em] text-[#8E8E93] uppercase"
            >
              Texto · Notas &amp; Caderno ({data.texts.length})
            </h2>

            <div className="grid gap-5 lg:grid-cols-2">
              {data.texts.map((entry) => (
                <TextFeedCard key={entry.id} item={entry} />
              ))}
            </div>
          </section>
        ) : null}
      </div>

      {/* VISUALIZADOR FOLHEÁVEL EM TELA CHEIA */}
      {activeCollection !== null ? (
        <ArtworkFolioViewer
          key={`${activeCollection.id}-${activeIndex}`}
          seriesTitle={activeCollection.label}
          items={activeCollection.items}
          initialIndex={activeIndex}
          onClose={closeViewer}
        />
      ) : null}
    </div>
  );
}
