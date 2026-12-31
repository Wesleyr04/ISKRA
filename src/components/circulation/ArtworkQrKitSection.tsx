"use client";

import * as React from "react";
import { Download, RefreshCw } from "lucide-react";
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
}

type FetchPhase = "idle" | "loading" | "loaded" | "error";

interface QrTemplateCardProps {
  readonly tpl: PublicQrPromoTemplateDTO;
  readonly artworkId: string;
  readonly artworkSlug: string;
  readonly artworkTitle: string;
  readonly qrUrl?: string;
}

/**
 * Card de arte de divulgação com Fonte Única de Verdade:
 * o próprio `<canvas>` renderizado por `renderQrTemplateToCanvas` exibe o preview
 * e gera o arquivo `.jpg` na exportação (identidade pixel-a-pixel garantida).
 */
function QrTemplateCard({
  tpl,
  artworkId,
  artworkSlug,
  artworkTitle,
  qrUrl,
}: QrTemplateCardProps) {
  const canvasRef = React.useRef<HTMLCanvasElement | null>(null);
  const [canvasReady, setCanvasReady] = React.useState(false);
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
    const targetQrPx = Math.max(256, Math.round(tpl.imageWidth * tpl.qrSizeRatio));

    Promise.all([
      loadTemplateImageForCanvas(tpl.imageUrl),
      generateQrSourceCanvas({
        qrUrl: effectiveQrUrl,
        qrQuietZone: tpl.qrQuietZone,
        targetSizePx: targetQrPx,
      }),
    ])
      .then(([templateImg, qrSource]) => {
        if (cancelled || !canvasRef.current) return;
        const drawn = renderQrTemplateToCanvas({
          canvas: canvasRef.current,
          templateImage: templateImg,
          qrSource,
          placement: {
            qrXRatio: tpl.qrXRatio,
            qrYRatio: tpl.qrYRatio,
            qrSizeRatio: tpl.qrSizeRatio,
          },
          showEditorGuide: false,
        });
        if (drawn) {
          setCanvasReady(true);
        }
      })
      .catch(() => {
        if (!cancelled) {
          setCanvasReady(false);
        }
      });

    return () => {
      cancelled = true;
    };
  }, [
    effectiveQrUrl,
    tpl.imageUrl,
    tpl.imageWidth,
    tpl.qrQuietZone,
    tpl.qrSizeRatio,
    tpl.qrXRatio,
    tpl.qrYRatio,
  ]);

  const triggerServerFallbackDownload = React.useCallback(() => {
    const link = document.createElement("a");
    link.href = serverFallbackHref;
    link.download = `ruido-${artworkSlug}-${tpl.slug}.png`;
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
  }, [artworkSlug, serverFallbackHref, tpl.slug]);

  const handleDownloadJpg = async () => {
    const canvas = canvasRef.current;
    if (!canvas || !canvasReady) {
      triggerServerFallbackDownload();
      return;
    }
    setExporting(true);
    try {
      await exportQrTemplateCanvasToJpeg(
        canvas,
        `ruido-${artworkSlug}-${tpl.slug}.jpg`,
        0.95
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
      className="flex flex-col justify-between gap-3 rounded-none border border-[#222222] bg-[#111111] p-3.5"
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
            className="block h-auto w-full"
          />
          {!canvasReady ? (
            // eslint-disable-next-line @next/next/no-img-element
            <img
              src={tpl.imageUrl}
              alt={`${tpl.name} — carregando prévia`}
              className="pointer-events-none absolute inset-0 h-full w-full object-contain opacity-65"
            />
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
          disabled={exporting}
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
 * Seção "Artes de divulgação" (Kit QR) exibida abaixo do QR Code cru (PNG/SVG)
 * na tela pós-publicação de `/enviar`.
 * - Preview e exportação `.jpg` compartilham o mesmo `<canvas>` via `renderQrTemplateToCanvas`.
 * - No modo `forceLiveFetch`, nunca some silenciosamente: mostra carregamento,
 *   oferece "Tentar novamente" em erro e só oculta após confirmação `200 OK` com `0` artes.
 */
export function ArtworkQrKitSection({
  artworkId,
  artworkSlug,
  artworkTitle,
  qrUrl,
  templates,
  forceLiveFetch = false,
  autoRefreshWhenEmpty = false,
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

  if (activeTemplates.length === 0) {
    if (forceLiveFetch && phase === "loading") {
      return (
        <section
          aria-label="Artes de divulgação"
          className="space-y-2 border-t border-[#222222] pt-5"
        >
          <p className="font-mono text-[10px] tracking-[0.16em] text-[#6FA3B8] uppercase">
            Artes de divulgação
          </p>
          <p
            role="status"
            className="font-mono text-xs text-[#f4f1ea]/55 animate-pulse"
          >
            Carregando artes de divulgação...
          </p>
        </section>
      );
    }

    if (forceLiveFetch && phase === "error") {
      return (
        <section
          aria-label="Artes de divulgação"
          className="space-y-3 border-t border-[#222222] pt-5"
        >
          <div className="space-y-1">
            <p className="font-mono text-[10px] tracking-[0.16em] text-[#6FA3B8] uppercase">
              Artes de divulgação
            </p>
            <p role="alert" className="text-xs leading-relaxed text-[#f4f1ea]/60">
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
    <section
      aria-label="Artes de divulgação"
      className="space-y-4 border-t border-[#222222] pt-5"
    >
      <div className="space-y-1">
        <p className="font-mono text-[10px] tracking-[0.16em] text-[#6FA3B8] uppercase">
          Artes de divulgação
        </p>
        <p className="text-xs leading-relaxed text-[#f4f1ea]/60">
          Escolha um formato pronto com o QR Code oficial desta obra já
          encaixado — o arquivo baixado é idêntico à prévia exibida abaixo.
        </p>
      </div>

      <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">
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
