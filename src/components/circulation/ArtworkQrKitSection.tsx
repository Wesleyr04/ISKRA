"use client";

import * as React from "react";
import { Download } from "lucide-react";
import type { PublicQrPromoTemplateDTO } from "@/domain/types/qr-templates";

export interface ArtworkQrKitSectionProps {
  readonly artworkId: string;
  readonly artworkSlug: string;
  readonly artworkTitle: string;
  readonly templates: readonly PublicQrPromoTemplateDTO[];
  /** Se true, tenta buscar `/api/qr-templates` (`no-store`) quando `templates` chega vazio. */
  readonly autoRefreshWhenEmpty?: boolean;
}

/**
 * Seção "Artes de divulgação" (Kit QR) exibida abaixo do QR Code cru (PNG/SVG)
 * na tela pós-publicação de `/enviar` e em `/obra/[slug]`.
 * - Quando há 0 templates ativos, retorna `null` sem erros nem placeholders.
 * - Posicionamento CSS 100% proporcional e alinhado à composição `sharp` no backend.
 */
export function ArtworkQrKitSection({
  artworkId,
  artworkSlug,
  artworkTitle,
  templates,
  autoRefreshWhenEmpty = false,
}: ArtworkQrKitSectionProps) {
  const [fetchedTemplates, setFetchedTemplates] = React.useState<
    PublicQrPromoTemplateDTO[] | null
  >(null);

  React.useEffect(() => {
    if (!autoRefreshWhenEmpty || templates.length > 0) return;
    let cancelled = false;
    fetch("/api/qr-templates", { cache: "no-store" })
      .then((res) => (res.ok ? res.json() : null))
      .then(
        (
          data: { ok?: boolean; templates?: PublicQrPromoTemplateDTO[] } | null
        ) => {
          if (!cancelled && data?.ok && Array.isArray(data.templates)) {
            setFetchedTemplates(data.templates);
          }
        }
      )
      .catch(() => {});
    return () => {
      cancelled = true;
    };
  }, [autoRefreshWhenEmpty, templates.length]);

  const activeTemplates =
    templates.length > 0 ? templates : (fetchedTemplates ?? []);

  if (activeTemplates.length === 0) {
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
