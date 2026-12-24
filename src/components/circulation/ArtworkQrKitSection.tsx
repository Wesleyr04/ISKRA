"use client";

import * as React from "react";
import { Download, RefreshCw } from "lucide-react";
import type { PublicQrPromoTemplateDTO } from "@/domain/types/qr-templates";

export interface ArtworkQrKitSectionProps {
  readonly artworkId: string;
  readonly artworkSlug: string;
  readonly artworkTitle: string;
  readonly templates: readonly PublicQrPromoTemplateDTO[];
  /**
   * Se `true` (tela pós-publicação de `/enviar`), sempre executa
   * `fetch("/api/qr-templates", { cache: "no-store" })` ao montar,
   * exibe estado discreto de carregamento, oferece botão "Tentar novamente"
   * em caso de falha e só oculta a seção quando a API confirmar `200 OK` com `0` artes.
   */
  readonly forceLiveFetch?: boolean;
  /**
   * Se `true` (`/obra/[slug]`), tenta buscar `/api/qr-templates` (`no-store`)
   * quando `templates` chega vazio (ex.: vindo do Router Cache).
   */
  readonly autoRefreshWhenEmpty?: boolean;
}

type FetchPhase = "idle" | "loading" | "loaded" | "error";

/**
 * Seção "Artes de divulgação" (Kit QR) exibida abaixo do QR Code cru (PNG/SVG)
 * na tela pós-publicação de `/enviar` e em `/obra/[slug]`.
 * - No modo `forceLiveFetch`, nunca some silenciosamente: mostra carregamento,
 *   oferece "Tentar novamente" em erro e só oculta após confirmação `200 OK` com 0 artes.
 * - Posicionamento CSS 100% proporcional e alinhado à composição `sharp` no backend.
 */
export function ArtworkQrKitSection({
  artworkId,
  artworkSlug,
  artworkTitle,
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
          className="space-y-2 border-t border-white/[0.08] pt-5"
        >
          <p className="font-mono text-[10px] tracking-[0.16em] text-[#D0BD65] uppercase">
            Artes de divulgação
          </p>
          <p
            role="status"
            className="font-mono text-xs text-[#8E8E93] animate-pulse"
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
          className="space-y-3 border-t border-white/[0.08] pt-5"
        >
          <div className="space-y-1">
            <p className="font-mono text-[10px] tracking-[0.16em] text-[#D0BD65] uppercase">
              Artes de divulgação
            </p>
            <p role="alert" className="text-xs leading-relaxed text-[#8E8E93]">
              Não foi possível carregar as artes de divulgação agora.
            </p>
          </div>
          <button
            type="button"
            onClick={handleRetry}
            className="inline-flex items-center gap-2 rounded-lg border border-white/20 bg-[#16161A] px-3.5 py-2 font-mono text-[11px] text-[#F5F5F7] uppercase transition-colors hover:border-white hover:bg-white hover:text-[#09090B] cursor-pointer"
          >
            <RefreshCw className="size-3.5" aria-hidden="true" />
            <span>Tentar novamente</span>
          </button>
        </section>
      );
    }

    // Oculta apenas quando não há fetch obrigatório pendente ou a API confirmou `200 OK` com `0` artes ativas
    return null;
  }

  const rawQrSvgSrc = `/api/artworks/${artworkId}/qr?format=svg`;

  return (
    <section
      aria-label="Artes de divulgação"
      className="space-y-4 border-t border-white/[0.08] pt-5"
    >
      <div className="space-y-1">
        <p className="font-mono text-[10px] tracking-[0.16em] text-[#D0BD65] uppercase">
          Artes de divulgação
        </p>
        <p className="text-xs leading-relaxed text-[#8E8E93]">
          Escolha um formato pronto com o QR Code oficial desta obra já
          encaixado para impressão ou redes.
        </p>
      </div>

      <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">
        {activeTemplates.map((tpl) => {
          const downloadHref = `/api/artworks/${artworkSlug}/qr-kit?template=${encodeURIComponent(tpl.slug)}`;
          return (
            <article
              key={tpl.id}
              className="flex flex-col justify-between gap-3 rounded-xl border border-white/10 bg-[#09090B] p-3.5"
            >
              <div className="space-y-2.5">
                <div
                  style={{
                    aspectRatio: `${tpl.imageWidth} / ${tpl.imageHeight}`,
                  }}
                  className="relative mx-auto w-full max-w-[260px] overflow-hidden rounded-lg border border-white/10 bg-black"
                >
                  {/* eslint-disable-next-line @next/next/no-img-element */}
                  <img
                    src={tpl.imageUrl}
                    alt={`${tpl.name} — prévia com QR Code de ${artworkTitle}`}
                    className="h-full w-full object-contain"
                  />
                  <div
                    style={{
                      left: `${tpl.qrXRatio * 100}%`,
                      top: `${tpl.qrYRatio * 100}%`,
                      width: `${tpl.qrSizeRatio * 100}%`,
                      aspectRatio: "1 / 1",
                    }}
                    className={
                      tpl.qrQuietZone
                        ? "absolute bg-white p-[1.5%]"
                        : "absolute"
                    }
                  >
                    {/* eslint-disable-next-line @next/next/no-img-element */}
                    <img
                      src={rawQrSvgSrc}
                      alt=""
                      aria-hidden="true"
                      className="h-full w-full object-contain"
                    />
                  </div>
                </div>

                <div>
                  <h3 className="font-serif text-base text-[#F5F5F7]">
                    {tpl.name}
                  </h3>
                  {tpl.description ? (
                    <p className="mt-0.5 text-[11px] leading-relaxed text-[#8E8E93]">
                      {tpl.description}
                    </p>
                  ) : null}
                </div>
              </div>

              <a
                href={downloadHref}
                download
                className="inline-flex w-full items-center justify-center gap-2 rounded-lg border border-white/20 bg-[#16161A] px-3 py-2 font-mono text-[11px] text-[#F5F5F7] uppercase transition-colors hover:border-white hover:bg-white hover:text-[#09090B]"
              >
                <Download className="size-3.5" aria-hidden="true" />
                <span>Baixar arte (PNG)</span>
              </a>
            </article>
          );
        })}
      </div>
    </section>
  );
}
