"use client";

import * as React from "react";
import { AlertCircle, Download, RefreshCw } from "lucide-react";
import type { PublicQrPromoTemplateDTO } from "@/domain/types/qr-templates";
import {
  exportQrTemplateCanvasToJpeg,
  generateQrSourceCanvas,
  loadTemplateImageForCanvas,
  renderQrTemplateToCanvas,
} from "@/lib/circulation/qr-template-canvas";

export interface ArtworkQrKitSectionProps {
  readonly artworkId: string;
  readonly artworkSlug: string;
  readonly artworkTitle: string;
  /** URL pública oficial `/q/[qr_code]` da obra para renderização fiel no `<canvas>`. */
  readonly qrUrl?: string;
  readonly templates: readonly PublicQrPromoTemplateDTO[];
  /**
   * Se `true` (tela pós-publicação de `/enviar`), sempre executa
   * `fetch("/api/qr-templates", { cache: "no-store" })` ao montar,
   * exibe estado discreto de carregamento, oferece botão "Tentar novamente"
   * em caso de falha e só oculta a seção quando a API confirmar `200 OK` com `0` artes.
   */
  readonly forceLiveFetch?: boolean;
  /**
   * Se `true`, tenta buscar `/api/qr-templates` (`no-store`)
   * quando `templates` chega vazio (ex.: vindo do Router Cache).
   */
  readonly autoRefreshWhenEmpty?: boolean;
  /** Modo de disposição: `"lateral"` para a coluna ao lado do QR puro em `/enviar`. */
  readonly layout?: "default" | "lateral";
}

type FetchPhase = "idle" | "loading" | "loaded" | "error";
type CardStatus = "loading" | "ready" | "error";

const PREVIEW_MAX_CANVAS_PX = 1200;
const EXPORT_MAX_CANVAS_PX = 2048;

interface QrTemplateCardProps {
  readonly tpl: PublicQrPromoTemplateDTO;
  readonly artworkId: string;
  readonly artworkSlug: string;
  readonly artworkTitle: string;
  readonly qrUrl?: string;
}

/**
 * Card isolado de arte de divulgação (Fonte Única de Verdade):
 * - Nunca renderiza `<img>` concorrente sem `crossOrigin` (evita envenenamento de cache CORS no Chrome/Safari);
 * - Limita o `<canvas>` de preview a 1200px (evita estouro de RAM em templates 3543×3543 no iOS Safari);
 * - Isola loading, erro e botão "Tentar novamente" individualmente, sem nunca quebrar o QR puro nem os demais templates.
 */
function QrTemplateCard({
  tpl,
  artworkId,
  artworkSlug,
  artworkTitle,
  qrUrl,
}: QrTemplateCardProps) {
  const canvasRef = React.useRef<HTMLCanvasElement | null>(null);
  const loadedImageRef = React.useRef<HTMLImageElement | null>(null);
  const [status, setStatus] = React.useState<CardStatus>("loading");
  const [retryToken, setRetryToken] = React.useState(0);
  const [exporting, setExporting] = React.useState(false);

  const serverFallbackHref = `/api/artworks/${artworkSlug}/qr-kit?template=${encodeURIComponent(tpl.slug)}`;
  const effectiveQrUrl = React.useMemo(() => {
    if (qrUrl && qrUrl.trim().length > 0) return qrUrl.trim();
    if (typeof window !== "undefined" && window.location?.origin) {
      return `${window.location.origin}/q/${artworkSlug}`;
    }
    return `https://iskra-kappa.vercel.app/q/${artworkSlug}`;
  }, [artworkSlug, qrUrl]);

  React.useEffect(() => {
    let cancelled = false;
    loadedImageRef.current = null;

    const previewWidth = Math.min(tpl.imageWidth, PREVIEW_MAX_CANVAS_PX);
    const targetQrPx = Math.max(
      256,
      Math.round(previewWidth * tpl.qrSizeRatio)
    );

    Promise.all([
      loadTemplateImageForCanvas(tpl.imageUrl),
      generateQrSourceCanvas({
        qrUrl: effectiveQrUrl,
        qrQuietZone: tpl.qrQuietZone,
        targetSizePx: targetQrPx,
      }),
    ])
      .then(([templateImg, qrSource]) => {
        if (cancelled) return;
        loadedImageRef.current = templateImg;
        const canvas = canvasRef.current;
        if (!canvas) {
          setStatus("error");
          return;
        }
        const drawn = renderQrTemplateToCanvas({
          canvas,
          templateImage: templateImg,
          qrSource,
          placement: {
            qrXRatio: tpl.qrXRatio,
            qrYRatio: tpl.qrYRatio,
            qrSizeRatio: tpl.qrSizeRatio,
          },
          showEditorGuide: false,
          maxCanvasDimension: PREVIEW_MAX_CANVAS_PX,
        });
        setStatus(drawn ? "ready" : "error");
      })
      .catch(() => {
        if (!cancelled) {
          setStatus("error");
        }
      });

    return () => {
      cancelled = true;
    };
  }, [
    effectiveQrUrl,
    retryToken,
    tpl.imageUrl,
    tpl.imageWidth,
    tpl.qrQuietZone,
    tpl.qrSizeRatio,
    tpl.qrXRatio,
    tpl.qrYRatio,
  ]);

  const handleRetryCard = () => {
    setStatus("loading");
    setRetryToken((c) => c + 1);
  };

  const triggerServerFallbackDownload = React.useCallback(() => {
    const link = document.createElement("a");
    link.href = serverFallbackHref;
    link.download = `ruido-${artworkSlug}-${tpl.slug}.png`;
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
  }, [artworkSlug, serverFallbackHref, tpl.slug]);

  const handleDownloadJpg = async () => {
    const previewCanvas = canvasRef.current;
    if (status !== "ready" || !previewCanvas) {
      triggerServerFallbackDownload();
      return;
    }

    setExporting(true);
    try {
      const templateImg = loadedImageRef.current;
      if (templateImg) {
        const exportCanvas = document.createElement("canvas");
        const exportBaseW = Math.min(tpl.imageWidth, EXPORT_MAX_CANVAS_PX);
        const qrPx = Math.max(256, Math.round(exportBaseW * tpl.qrSizeRatio));
        const qrSource = await generateQrSourceCanvas({
          qrUrl: effectiveQrUrl,
          qrQuietZone: tpl.qrQuietZone,
          targetSizePx: qrPx,
        });
        const drawn = renderQrTemplateToCanvas({
          canvas: exportCanvas,
          templateImage: templateImg,
          qrSource,
          placement: {
            qrXRatio: tpl.qrXRatio,
            qrYRatio: tpl.qrYRatio,
            qrSizeRatio: tpl.qrSizeRatio,
          },
          showEditorGuide: false,
          maxCanvasDimension: EXPORT_MAX_CANVAS_PX,
        });
        if (drawn) {
          await exportQrTemplateCanvasToJpeg(
            exportCanvas,
            `ruido-${artworkSlug}-${tpl.slug}.jpg`,
            0.94
          );
          return;
        }
      }

      await exportQrTemplateCanvasToJpeg(
        previewCanvas,
        `ruido-${artworkSlug}-${tpl.slug}.jpg`,
        0.94
      );
    } catch {
      triggerServerFallbackDownload();
    } finally {
      setExporting(false);
    }
  };

  return (
    <article
      key={tpl.id}
      data-artwork-id={artworkId}
      data-testid={`qr-kit-card-${tpl.slug}`}
      className="flex min-w-[230px] snap-start flex-col justify-between gap-3 rounded-none border border-[#222222] bg-[#111111] p-3.5 sm:min-w-0"
    >
      <div className="space-y-2.5">
        <div
          style={{
            aspectRatio: `${tpl.imageWidth} / ${tpl.imageHeight}`,
          }}
          className="relative mx-auto w-full max-w-[260px] overflow-hidden border border-[#222222] bg-[#0b0b0b]"
        >
          <canvas
            ref={canvasRef}
            aria-label={`${tpl.name} — prévia com QR Code de ${artworkTitle}`}
            data-testid={`qr-kit-canvas-${tpl.slug}`}
            className={`block h-auto w-full transition-opacity duration-200 ${
              status === "ready" ? "opacity-100" : "opacity-0"
            }`}
          />

          {status === "loading" ? (
            <div
              role="status"
              data-testid={`qr-kit-loading-${tpl.slug}`}
              className="absolute inset-0 flex flex-col items-center justify-center gap-2 bg-[#0b0b0b] p-4 text-center"
            >
              <span className="font-mono text-[10px] tracking-[0.14em] text-[#6FA3B8] uppercase">
                Montando arte...
              </span>
            </div>
          ) : null}

          {status === "error" ? (
            <div
              role="alert"
              data-testid={`qr-kit-error-${tpl.slug}`}
              className="absolute inset-0 flex flex-col items-center justify-center gap-2.5 bg-[#0b0b0b] p-4 text-center"
            >
              <AlertCircle
                className="size-4 text-red-400"
                aria-hidden="true"
              />
              <p className="font-mono text-[10px] leading-relaxed text-[#f4f1ea]/75">
                Não foi possível renderizar a prévia desta arte.
              </p>
              <button
                type="button"
                onClick={handleRetryCard}
                className="inline-flex items-center gap-1.5 border border-[#222222] bg-[#111111] px-2.5 py-1.5 font-mono text-[10px] tracking-[0.12em] text-[#f4f1ea] uppercase transition-colors hover:border-[#6FA3B8] hover:text-[#94C5D8] cursor-pointer"
              >
                <RefreshCw className="size-3" aria-hidden="true" />
                <span>Tentar novamente</span>
              </button>
            </div>
          ) : null}
        </div>

        <div>
          <h3 className="font-serif text-base text-[#f4f1ea]">{tpl.name}</h3>
          {tpl.description ? (
            <p className="mt-0.5 text-[11px] leading-relaxed text-[#f4f1ea]/60">
              {tpl.description}
            </p>
          ) : null}
        </div>
      </div>

      <div className="space-y-1.5">
        <button
          type="button"
          onClick={() => void handleDownloadJpg()}
          disabled={exporting || status === "loading"}
          className="inline-flex w-full items-center justify-center gap-2 rounded-none border border-[#222222] bg-[#0b0b0b] px-3 py-2 font-mono text-[11px] text-[#f4f1ea] uppercase transition-colors hover:border-[#6FA3B8] hover:bg-[#6FA3B8] hover:text-[#0c0c0c] disabled:opacity-50 cursor-pointer"
        >
          <Download className="size-3.5" aria-hidden="true" />
          <span>{exporting ? "Exportando JPG..." : "Baixar arte (JPG)"}</span>
        </button>

        <a
          href={serverFallbackHref}
          download
          className="block text-center font-mono text-[10px] tracking-[0.12em] text-[#f4f1ea]/45 uppercase transition hover:text-[#f4f1ea]/80"
        >
          Versão servidor (PNG)
        </a>
      </div>
    </article>
  );
}

/**
 * Seção "Artes de divulgação" (Kit QR) exibida lateralmente ao QR Code puro
 * na tela pós-publicação de `/enviar`.
 * - Cada template tem estado isolado de carregamento, erro e "Tentar novamente";
 * - No modo `forceLiveFetch`, busca `/api/qr-templates` (`no-store`) sem desaparecer silenciosamente.
 */
export function ArtworkQrKitSection({
  artworkId,
  artworkSlug,
  artworkTitle,
  qrUrl,
  templates,
  forceLiveFetch = false,
  autoRefreshWhenEmpty = false,
  layout = "default",
}: ArtworkQrKitSectionProps) {
  const [fetchedTemplates, setFetchedTemplates] = React.useState<
    PublicQrPromoTemplateDTO[] | null
  >(null);
  const [phase, setPhase] = React.useState<FetchPhase>(
    forceLiveFetch ? "loading" : "idle"
  );
  const [attemptCounter, setAttemptCounter] = React.useState(0);

  const shouldFetch =
    forceLiveFetch || (autoRefreshWhenEmpty && templates.length === 0);

  React.useEffect(() => {
    if (!shouldFetch) return;
    let cancelled = false;

    fetch("/api/qr-templates", { cache: "no-store" })
      .then(async (res) => {
        if (!res.ok) {
          throw new Error(`HTTP ${res.status}`);
        }
        const data = (await res.json()) as {
          ok?: boolean;
          templates?: PublicQrPromoTemplateDTO[];
        } | null;
        if (!data?.ok || !Array.isArray(data.templates)) {
          throw new Error("INVALID_QR_TEMPLATES_PAYLOAD");
        }
        if (!cancelled) {
          setFetchedTemplates(data.templates);
          setPhase("loaded");
        }
      })
      .catch(() => {
        if (!cancelled) {
          setPhase("error");
        }
      });

    return () => {
      cancelled = true;
    };
  }, [shouldFetch, attemptCounter]);

  const handleRetry = () => {
    setPhase("loading");
    setAttemptCounter((c) => c + 1);
  };

  const activeTemplates =
    fetchedTemplates !== null ? fetchedTemplates : templates;

  const wrapperClass =
    layout === "lateral"
      ? "space-y-4"
      : "space-y-4 border-t border-[#222222] pt-5";

  if (activeTemplates.length === 0) {
    if (forceLiveFetch && phase === "loading") {
      return (
        <section aria-label="Artes de divulgação" className={wrapperClass}>
          <p className="font-mono text-[10px] tracking-[0.16em] text-[#6FA3B8] uppercase">
            Artes de divulgação
          </p>
          <p role="status" className="font-mono text-xs text-[#f4f1ea]/55">
            Carregando artes de divulgação...
          </p>
        </section>
      );
    }

    if (forceLiveFetch && phase === "error") {
      return (
        <section aria-label="Artes de divulgação" className={wrapperClass}>
          <div className="space-y-1">
            <p className="font-mono text-[10px] tracking-[0.16em] text-[#6FA3B8] uppercase">
              Artes de divulgação
            </p>
            <p
              role="alert"
              className="text-xs leading-relaxed text-[#f4f1ea]/60"
            >
              Não foi possível carregar as artes de divulgação agora.
            </p>
          </div>
          <button
            type="button"
            onClick={handleRetry}
            className="inline-flex items-center gap-2 rounded-none border border-[#222222] bg-[#111111] px-3.5 py-2 font-mono text-[11px] text-[#f4f1ea] uppercase transition-colors hover:border-[#6FA3B8] hover:bg-[#6FA3B8] hover:text-[#0c0c0c] cursor-pointer"
          >
            <RefreshCw className="size-3.5" aria-hidden="true" />
            <span>Tentar novamente</span>
          </button>
        </section>
      );
    }

    return null;
  }

  return (
    <section aria-label="Artes de divulgação" className={wrapperClass}>
      <div className="space-y-1">
        <p className="font-mono text-[10px] tracking-[0.16em] text-[#6FA3B8] uppercase">
          Artes de divulgação (opcionais)
        </p>
        <p className="text-xs leading-relaxed text-[#f4f1ea]/65">
          Se quiser apoio para divulgar ou colar na rua, escolha abaixo uma arte
          pronta já com o QR Code oficial desta obra encaixado.
        </p>
      </div>

      <div
        className={
          layout === "lateral"
            ? "flex gap-4 overflow-x-auto pb-2 snap-x snap-mandatory sm:grid sm:grid-cols-2 sm:overflow-visible sm:pb-0"
            : "grid grid-cols-1 gap-4 sm:grid-cols-2"
        }
      >
        {activeTemplates.map((tpl) => (
          <QrTemplateCard
            key={tpl.id}
            tpl={tpl}
            artworkId={artworkId}
            artworkSlug={artworkSlug}
            artworkTitle={artworkTitle}
            qrUrl={qrUrl}
          />
        ))}
      </div>
    </section>
  );
}
