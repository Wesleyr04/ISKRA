"use client";

import * as React from "react";
import Link from "next/link";
import { Check, Download, MapPin, Share2 } from "lucide-react";
import type { PublicArtworkDTO } from "@/domain/types/circulation";
import type { PublicQrPromoTemplateDTO } from "@/domain/types/qr-templates";
import { resolveSafeVulgoSlug } from "@/lib/circulation/vulgo-slug";
import { ArtworkAudioPlayer } from "./ArtworkAudioPlayer";
import { ArtworkQrKitSection } from "./ArtworkQrKitSection";

export interface ArtworkDetailViewProps {
  artwork: PublicArtworkDTO;
  qrTemplates?: readonly PublicQrPromoTemplateDTO[];
}

const TECHNICAL_SHEET_LABELS: ReadonlyArray<{
  readonly key: "technique" | "dimensions" | "year" | "support" | "edition" | "notes";
  readonly label: string;
}> = [
  { key: "technique", label: "Técnica" },
  { key: "dimensions", label: "Dimensões" },
  { key: "year", label: "Ano" },
  { key: "support", label: "Suporte" },
  { key: "edition", label: "Edição" },
  { key: "notes", label: "Observações" },
];

function formatPriceBRL(cents: number | null): string {
  if (cents === null) return "Sob consulta";
  return new Intl.NumberFormat("pt-BR", {
    style: "currency",
    currency: "BRL",
  }).format(cents / 100);
}

/**
 * Visualização pública da obra (`/obra/[slug]` — Seção 5.1).
 * REGRA ABSOLUTA: esta página jamais gera pontuação para o DOMÍNIO.
 */
export function ArtworkDetailView({
  artwork,
  qrTemplates = [],
}: ArtworkDetailViewProps) {
  const [activeIndex, setActiveIndex] = React.useState(0);
  const [copied, setCopied] = React.useState(false);

  const activeImage = artwork.images[activeIndex] ?? artwork.images[0];
  const safeVulgoSlug = resolveSafeVulgoSlug(
    artwork.participant.vulgo_slug,
    artwork.participant.vulgo
  );

  const materialsText = artwork.materials?.trim() || null;
  const technicalRows = TECHNICAL_SHEET_LABELS.flatMap(({ key, label }) => {
    const val = artwork.technical_sheet?.[key]?.trim();
    return val ? [{ key, label, value: val }] : [];
  });
  const hasTechnicalInfo = Boolean(materialsText || technicalRows.length > 0);

  const handleShare = async () => {
    const shareUrl =
      typeof window !== "undefined" ? window.location.href : artwork.slug;

    if (typeof navigator !== "undefined" && typeof navigator.share === "function") {
      try {
        await navigator.share({
          title: `${artwork.title} — ${artwork.participant.vulgo} · ISKRA`,
          url: shareUrl,
        });
        return;
      } catch {
        // Fallback para cópia de link se cancelado
      }
    }

    if (typeof navigator !== "undefined" && navigator.clipboard) {
      await navigator.clipboard.writeText(shareUrl).catch(() => {});
      setCopied(true);
      window.setTimeout(() => setCopied(false), 2000);
    }
  };

  return (
    <article className="mx-auto w-full max-w-[1280px] px-5 py-8 sm:px-8 lg:px-12 lg:py-12">
      <div className="mb-6 flex flex-wrap items-center justify-between gap-3">
        <Link
          href="/obras"
          className="font-mono text-xs tracking-[0.14em] text-[#8E8E93] uppercase transition-colors hover:text-[#F5F5F7]"
        >
          ← Voltar às obras
        </Link>

        <button
          type="button"
          onClick={handleShare}
          className="inline-flex items-center gap-2 rounded-full border border-white/15 bg-[#111113] px-3.5 py-1.5 font-mono text-[11px] tracking-[0.12em] text-[#F5F5F7] uppercase transition-colors hover:border-white/40 cursor-pointer"
        >
          {copied ? (
            <>
              <Check className="size-3.5" aria-hidden="true" />
              <span>Link copiado</span>
            </>
          ) : (
            <>
              <Share2 className="size-3.5" aria-hidden="true" />
              <span>Compartilhar</span>
            </>
          )}
        </button>
      </div>

      <div className="grid gap-8 lg:grid-cols-[1.35fr_1fr] lg:items-start">
        {/* Galeria de 1 a 3 imagens (fidelidade cromática preservada, zero filtros sobre a obra) */}
        <div className="space-y-4">
          {activeImage ? (
            <div className="overflow-hidden rounded-2xl border border-white/[0.08] bg-black">
              {/* eslint-disable-next-line @next/next/no-img-element */}
              <img
                src={activeImage.url}
                alt={`${artwork.title} — imagem ${activeImage.position + 1}`}
                className="mx-auto max-h-[76vh] w-full object-contain"
              />
            </div>
          ) : null}

          {artwork.images.length > 1 ? (
            <div
              role="tablist"
              aria-label="Imagens da obra"
              className="grid grid-cols-3 gap-3"
            >
              {artwork.images.map((img, idx) => (
                <button
                  key={img.id}
                  type="button"
                  role="tab"
                  aria-selected={idx === activeIndex}
                  onClick={() => setActiveIndex(idx)}
                  className={`overflow-hidden rounded-xl border transition-all cursor-pointer ${
                    idx === activeIndex
                      ? "border-white ring-1 ring-white"
                      : "border-white/10 opacity-70 hover:opacity-100"
                  }`}
                >
                  {/* eslint-disable-next-line @next/next/no-img-element */}
                  <img
                    src={img.url}
                    alt={`${artwork.title} — miniatura ${idx + 1}`}
                    className="aspect-[4/3] w-full object-cover"
                  />
                </button>
              ))}
            </div>
          ) : null}
        </div>

        {/* Informações editoriais, origem territorial, áudio opcional e print complementar */}
        <div className="space-y-6">
          <div className="space-y-3 border-b border-white/[0.08] pb-6">
            <div className="flex flex-wrap items-center gap-2">
              {safeVulgoSlug ? (
                <Link
                  href={`/vulgo/${safeVulgoSlug}`}
                  className="inline-flex items-center gap-2 rounded-full border border-white/15 bg-[#141414] px-3 py-1 font-mono text-xs text-[#f4f1ea] transition-colors hover:border-[#ff4d2e]/60 hover:text-white"
                >
                  <span
                    aria-hidden="true"
                    className="size-2 rounded-full"
                    style={{ backgroundColor: artwork.participant.accent_color }}
                  />
                  <span>{artwork.participant.vulgo}</span>
                </Link>
              ) : (
                <span className="inline-flex items-center gap-2 rounded-full border border-white/15 bg-[#141414] px-3 py-1 font-mono text-xs text-[#f4f1ea]">
                  <span
                    aria-hidden="true"
                    className="size-2 rounded-full"
                    style={{ backgroundColor: artwork.participant.accent_color }}
                  />
                  <span>{artwork.participant.vulgo}</span>
                </span>
              )}

              {artwork.print?.available ? (
                <Link
                  href="/prints"
                  className="inline-flex items-center rounded-sm border border-white/15 bg-white/[0.03] px-2.5 py-1 font-mono text-[10px] tracking-[0.14em] text-[#f4f1ea]/85 uppercase transition hover:border-[#ff4d2e] hover:text-[#ff4d2e]"
                >
                  Print disponível
                </Link>
              ) : null}
            </div>

            <h1 className="font-serif text-3xl leading-tight tracking-tight text-[#F5F5F7] sm:text-5xl">
              {artwork.title}
            </h1>

            <div className="flex flex-wrap items-center gap-2 font-mono text-xs text-[#8E8E93]">
              <MapPin className="size-3.5 text-[#8E8E93]" aria-hidden="true" />
              <span>
                {artwork.neighborhood.name} · {artwork.neighborhood.city_name} /{" "}
                {artwork.neighborhood.state_code}
              </span>
            </div>
          </div>

          {artwork.description ? (
            <p className="whitespace-pre-line text-sm leading-relaxed text-[#F5F5F7]/85 sm:text-base">
              {artwork.description}
            </p>
          ) : null}

          {hasTechnicalInfo ? (
            <section
              aria-label="Ficha técnica da obra"
              className="rounded-xl border border-white/[0.08] bg-[#111113] p-5 space-y-3"
            >
              <p className="font-mono text-[10px] tracking-[0.16em] text-[#8E8E93] uppercase">
                Ficha técnica
              </p>
              <dl className="space-y-2 text-xs">
                {materialsText ? (
                  <div className="flex flex-col gap-0.5 sm:flex-row sm:gap-3">
                    <dt className="shrink-0 font-mono text-[11px] text-[#8E8E93] sm:w-28">
                      Materiais
                    </dt>
                    <dd className="text-[#F5F5F7]/90">{materialsText}</dd>
                  </div>
                ) : null}
                {technicalRows.map((row) => (
                  <div
                    key={row.key}
                    className="flex flex-col gap-0.5 sm:flex-row sm:gap-3"
                  >
                    <dt className="shrink-0 font-mono text-[11px] text-[#8E8E93] sm:w-28">
                      {row.label}
                    </dt>
                    <dd className="text-[#F5F5F7]/90">{row.value}</dd>
                  </div>
                ))}
              </dl>
            </section>
          ) : null}

          {artwork.audio ? (
            <ArtworkAudioPlayer
              key={artwork.id}
              src={artwork.audio.url}
              title={artwork.audio.title}
            />
          ) : null}

          {/* QR Code da obra (PNG/SVG cru preservado) + Artes de divulgação quando houver >= 1 ativa */}
          <section
            aria-label="QR Code da obra"
            className="rounded-xl border border-white/[0.08] bg-[#111113] p-5 space-y-4"
          >
            <div className="space-y-1">
              <p className="font-mono text-[10px] tracking-[0.16em] text-[#8E8E93] uppercase">
                QR Code permanente
              </p>
              <p className="text-xs leading-relaxed text-[#8E8E93]">
                Baixe o QR Code cru desta obra para impressão ou adesivo.
              </p>
            </div>

            <div className="flex flex-wrap gap-2.5">
              <a
                href={`/api/artworks/${artwork.id}/qr?format=png`}
                download
                className="inline-flex items-center gap-2 rounded-lg bg-white px-3.5 py-2 font-mono text-[11px] font-medium text-[#09090B] uppercase hover:opacity-90"
              >
                <Download className="size-3.5" aria-hidden="true" />
                <span>Baixar PNG</span>
              </a>
              <a
                href={`/api/artworks/${artwork.id}/qr?format=svg`}
                download
                className="inline-flex items-center gap-2 rounded-lg border border-white/20 bg-[#16161A] px-3.5 py-2 font-mono text-[11px] text-[#F5F5F7] uppercase hover:border-white"
              >
                <Download className="size-3.5" aria-hidden="true" />
                <span>Baixar SVG</span>
              </a>
            </div>

            <ArtworkQrKitSection
              artworkId={artwork.id}
              artworkSlug={artwork.slug}
              artworkTitle={artwork.title}
              templates={qrTemplates}
              autoRefreshWhenEmpty
            />
          </section>

          {/* Dimensão comercial complementar: exibida SOMENTE quando print_available === true (Seção 10) */}
          {artwork.print?.available ? (
            <section
              aria-label="Disponibilidade de print"
              className="rounded-xl border border-white/15 bg-[#111113] p-5 space-y-3"
            >
              <p className="font-mono text-[10px] tracking-[0.16em] text-[#D0BD65] uppercase">
                Print disponível
              </p>
              <p className="font-serif text-2xl text-[#F5F5F7]">
                {formatPriceBRL(artwork.print.price_cents)}
              </p>
              {artwork.print.info ? (
                <p className="text-xs leading-relaxed text-[#8E8E93]">
                  {artwork.print.info}
                </p>
              ) : null}
              <Link
                href="/prints"
                className="inline-flex items-center font-mono text-[11px] tracking-[0.12em] text-[#f4f1ea] uppercase underline underline-offset-4 transition hover:text-[#ff4d2e]"
              >
                Ver prints à venda →
              </Link>
            </section>
          ) : null}
        </div>
      </div>
    </article>
  );
}
