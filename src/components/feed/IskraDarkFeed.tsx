"use client";

import * as React from "react";
import { useRouter } from "next/navigation";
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
  const router = useRouter();
  const folderWidth = useResponsiveFolderWidth();

  const [activeHighlight, setActiveHighlight] =
    React.useState<MediaHighlightKey>("all");
  const [activeAudioId, setActiveAudioId] = React.useState<string | null>(null);
  const [copiedSeriesId, setCopiedSeriesId] = React.useState<string | null>(
    null
  );
  const [activeFolio, setActiveFolio] = React.useState<{
    series: WorkFolderSeries;
    index: number;
  } | null>(null);

  const counts: Record<MediaHighlightKey, number> = {
    all:
      data.folders.length +
      data.audios.length +
      data.videos.length +
      data.photos.length +
      data.texts.length,
    audio: data.audios.length,
    video: data.videos.length,
    photo: data.photos.length,
    text: data.texts.length,
    works: data.folders.length,
  };

  const handleSelectHighlight = (next: MediaHighlightKey) => {
    setActiveHighlight(next);
    if (next !== "all" && next !== "audio") {
      setActiveAudioId(null);
    }
  };

  const handleActivateAudio = React.useCallback((id: string) => {
    setActiveAudioId(id);
  }, []);

  const handleDeactivateAudio = React.useCallback((id: string) => {
    setActiveAudioId((prev) => (prev === id ? null : prev));
  }, []);

  const handleCopySeriesLink = (series: WorkFolderSeries) => {
    if (typeof window === "undefined" || !navigator.clipboard) return;
    const url = `${window.location.origin}${series.catalogHref}`;
    navigator.clipboard.writeText(url).catch(() => {});
    setCopiedSeriesId(series.id);
    window.setTimeout(() => {
      setCopiedSeriesId((prev) => (prev === series.id ? null : prev));
    }, 2200);
  };

  const showWorks = activeHighlight === "all" || activeHighlight === "works";
  const showAudio = activeHighlight === "all" || activeHighlight === "audio";
  const showVideo = activeHighlight === "all" || activeHighlight === "video";
  const showPhoto = activeHighlight === "all" || activeHighlight === "photo";
  const showText = activeHighlight === "all" || activeHighlight === "text";

  return (
    <div className="mx-auto w-full max-w-5xl px-5 py-10 sm:px-8 sm:py-14">
      {/* Cabeçalho minimalista + Destaques estilo Instagram */}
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

          <p className="max-w-sm font-sans text-sm leading-relaxed text-[#8E8E93]">
            Séries fechadas em arquivo de vidro, registros de áudio, vídeo,
            fotografia de bastidores e notas de estúdio.
          </p>
        </div>

        <MediaHighlightsBar
          active={activeHighlight}
          onSelect={handleSelectHighlight}
          counts={counts}
        />
      </header>

      {/* Fluxo centralizado — sem barra lateral fixa */}
      <div className="mt-12 space-y-16">
        {/* OBRAS — EXCLUSIVAMENTE EM PASTAS INTERATIVAS FECHADAS (GlassFolder) */}
        {showWorks ? (
          <section
            aria-labelledby="works-folders-heading"
            data-feed-section="works"
            className="space-y-8"
          >
            <div className="flex items-baseline justify-between gap-4">
              <h2
                id="works-folders-heading"
                className="font-mono text-xs tracking-[0.18em] text-[#8E8E93] uppercase"
              >
                Obras · Pastas de Arquivo ({data.folders.length})
              </h2>
              {copiedSeriesId ? (
                <span
                  role="status"
                  className="font-mono text-[11px] text-white"
                >
                  Link da série copiado
                </span>
              ) : null}
            </div>

            <div className="rounded-3xl border border-white/[0.08] bg-[#0B0B0D] px-4 py-12 sm:px-8 sm:py-14">
              <div className="grid grid-cols-1 items-end justify-items-center gap-x-10 gap-y-12 md:grid-cols-2">
                {data.folders.map((folder, folderIdx) => {
                  const files: FolderFile[] = folder.items.map((item) => ({
                    name: item.title,
                    meta: item.meta,
                    image: item.image,
                  }));

                  return (
                    <div
                      key={folder.id}
                      className={
                        data.folders.length === 3 && folderIdx === 2
                          ? "md:col-span-2"
                          : undefined
                      }
                    >
                      <GlassFolder
                        label={folder.label}
                        meta={folder.meta}
                        tone="dark"
                        art={folder.art}
                        seed={folder.seed}
                        action={folder.action}
                        labelPlacement={folder.labelPlacement ?? "bottom-left"}
                        width={folderWidth}
                        appear
                        appearDelay={folderIdx * 110}
                        files={files}
                        menu={
                          folder.action === "more"
                            ? [
                                {
                                  label: "Abrir catálogo",
                                  onSelect: () =>
                                    router.push(folder.catalogHref),
                                },
                                {
                                  label: "Copiar link",
                                  onSelect: () => handleCopySeriesLink(folder),
                                },
                              ]
                            : []
                        }
                        onFileSelect={(_file, index) => {
                          setActiveFolio({ series: folder, index });
                        }}
                      />
                    </div>
                  );
                })}
              </div>

              <p className="mt-10 text-center font-mono text-[11px] tracking-[0.16em] text-[#8E8E93] uppercase">
                Passe o cursor · Clique para abrir e folhear
              </p>
            </div>
          </section>
        ) : null}

        {/* ÁUDIO — PLAYER DARK MINIMALISTA (UM ÁUDIO POR VEZ) */}
        {showAudio ? (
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

            <div className="space-y-3.5">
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

        {/* VÍDEO — CONTAINER 16:9 DARK COM CONTROLES LIMPOS */}
        {showVideo ? (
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

            <div className="space-y-6">
              {data.videos.map((video) => (
                <VideoFeedCard key={video.id} item={video} />
              ))}
            </div>
          </section>
        ) : null}

        {/* FOTO — ENSAIOS E BASTIDORES EM TELA ESCURA (SEM EXPOR OBRAS ABERTAS) */}
        {showPhoto ? (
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

        {/* TEXTO — NOTAS EDITORIAIS INTEGRADAS, CRÔNICAS E REFERÊNCIAS */}
        {showText ? (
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

            <div className="space-y-4">
              {data.texts.map((entry) => (
                <TextFeedCard key={entry.id} item={entry} />
              ))}
            </div>
          </section>
        ) : null}
      </div>

      {/* VISUALIZADOR FOLHEÁVEL EM TELA CHEIA */}
      {activeFolio ? (
        <ArtworkFolioViewer
          seriesTitle={activeFolio.series.label}
          items={activeFolio.series.items}
          initialIndex={activeFolio.index}
          onClose={() => setActiveFolio(null)}
        />
      ) : null}
    </div>
  );
}
