"use client";

import * as React from "react";
import Link from "next/link";
import { ExternalLink, MapPin } from "lucide-react";
import {
  ACERVO_CATEGORIA_LABELS,
  type AcervoItemDTO,
} from "@/domain/types/acervo";
import type { PublicArtworkDTO } from "@/domain/types/circulation";
import type { ArtworkPinsStateDTO } from "@/domain/types/moral";
import { formatArtworkLocation } from "@/lib/circulation/location-format";
import { resolveSafeVulgoSlug } from "@/lib/circulation/vulgo-slug";
import {
  ArtworkPinOverlay,
  type PinPointCoords,
} from "@/components/moral/ArtworkPinOverlay";
import { ArtworkPinsPanel } from "@/components/moral/ArtworkPinsPanel";
import { ArtworkAudioPlayer } from "./ArtworkAudioPlayer";

export interface ArtworkDetailViewProps {
  artwork: PublicArtworkDTO;
  initialPinsState?: ArtworkPinsStateDTO;
  linkedAcervoItems?: readonly AcervoItemDTO[];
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
 * Visualização pública da obra (`/obra/[slug]`):
 * Ordem visual editorial:
 * 1. Imagem da obra (adaptada ao aspect-ratio natural sobre fundo escuro, sem sobras verticais);
 * 2. Player de áudio compacto de uma linha logo abaixo da imagem (quando a obra tiver som);
 * 3. Cabeçalho (Título, vulgo e localização alinhada em linha única com shrink-0);
 * 4. Barra de ações (Alfinetar + Salvar na coleção + Ver salves, com formulário recolhido por padrão);
 * 5. Descrição, ficha técnica e disponibilidade de print.
 */
export function ArtworkDetailView({
  artwork,
  initialPinsState,
  linkedAcervoItems = [],
}: ArtworkDetailViewProps) {
  const [activeIndex, setActiveIndex] = React.useState(0);
  const [pinsState, setPinsState] = React.useState<ArtworkPinsStateDTO>(
    initialPinsState ?? {
      artwork_id: artwork.id,
      hype: 0,
      viewer_authenticated: false,
      viewer_vulgo: null,
      viewer_is_author: false,
      viewer_has_unlocked: true,
      viewer_has_active_pin: false,
      viewer_active_pin_id: null,
      viewer_in_collection: false,
      pins: [],
    }
  );
  // Obra sempre 100% limpa por padrão (alfinetes ocultos até clicar em "Ver salves")
  const [showPinsLayer, setShowPinsLayer] = React.useState(false);
  // Formulário de alfinete sempre recolhido por padrão até clicar em "Alfinetar"
  const [isComposingPin, setIsComposingPin] = React.useState(false);
  const [draftCoords, setDraftCoords] = React.useState<PinPointCoords>({
    x: 0.5,
    y: 0.5,
  });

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

  return (
    <article className="mx-auto w-full max-w-[1280px] px-5 py-6 sm:px-8 lg:px-12 lg:py-10">
      <div className="mb-5 flex flex-wrap items-center justify-between gap-3">
        <Link
          href="/obras"
          className="font-mono text-xs tracking-[0.14em] text-[#8E8E93] uppercase transition-colors hover:text-[#F5F5F7]"
        >
          ← Voltar às obras
        </Link>
      </div>

      <div className="grid gap-6 lg:grid-cols-[1.35fr_1fr] lg:items-start lg:gap-10">
        {/* 1. Imagem da obra (aspect-ratio natural sobre fundo escuro) + 2. Player de áudio logo abaixo */}
        <div className="space-y-3">
          {activeImage ? (
            <div
              data-testid="artwork-media-frame"
              className="relative mx-auto w-fit max-w-full overflow-hidden bg-[#0c0c0c]"
            >
              {/* eslint-disable-next-line @next/next/no-img-element */}
              <img
                src={activeImage.url}
                alt={`${artwork.title} — imagem ${activeImage.position + 1}`}
                width={activeImage.width || undefined}
                height={activeImage.height || undefined}
                className={
                  isComposingPin
                    ? "artwork-surface block h-auto max-h-[52vh] w-auto max-w-full object-contain sm:max-h-[72vh]"
                    : "artwork-surface block h-auto max-h-[76vh] w-auto max-w-full object-contain"
                }
              />
              {activeIndex === 0 ? (
                <ArtworkPinOverlay
                  pins={showPinsLayer ? pinsState.pins : []}
                  draftCoords={isComposingPin ? draftCoords : null}
                  pickingPosition={isComposingPin}
                  onPickPosition={(coords) => setDraftCoords(coords)}
                />
              ) : null}
            </div>
          ) : null}

          {/* 2. Player de Áudio compacto logo abaixo da imagem */}
          {artwork.audio ? (
            <ArtworkAudioPlayer
              key={artwork.id}
              src={artwork.audio.url}
              title={artwork.audio.title}
            />
          ) : null}

          {artwork.images.length > 1 ? (
            <div
              role="tablist"
              aria-label="Imagens da obra"
              className="grid grid-cols-3 gap-2.5"
            >
              {artwork.images.map((img, idx) => (
                <button
                  key={img.id}
                  type="button"
                  role="tab"
                  aria-selected={idx === activeIndex}
                  onClick={() => setActiveIndex(idx)}
                  className={`overflow-hidden border transition-all cursor-pointer ${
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

        {/* 3. Cabeçalho -> 4. Barra de ações (Alfinetar + Coleção) -> 5. Descrição / Ficha técnica */}
        <div className="space-y-5">
          {/* 3. Cabeçalho da obra: Título, vulgo e localização */}
          <header className="space-y-3 border-b border-white/[0.08] pb-5">
            <h1 className="font-serif text-3xl leading-tight tracking-tight text-[#F5F5F7] sm:text-5xl">
              {artwork.title}
            </h1>

            <div className="flex flex-wrap items-center gap-2.5">
              {safeVulgoSlug ? (
                <Link
                  href={`/vulgo/${safeVulgoSlug}`}
                  className="inline-flex items-center gap-2 rounded-full border border-white/15 bg-[#141414] px-3 py-1 font-mono text-xs text-[#f4f1ea] transition-colors hover:border-[#6FA3B8]/60 hover:text-white"
                >
                  <span
                    aria-hidden="true"
                    className="size-2 shrink-0 rounded-full"
                    style={{ backgroundColor: artwork.participant.accent_color }}
                  />
                  <span>{artwork.participant.vulgo}</span>
                </Link>
              ) : (
                <span className="inline-flex items-center gap-2 rounded-full border border-white/15 bg-[#141414] px-3 py-1 font-mono text-xs text-[#f4f1ea]">
                  <span
                    aria-hidden="true"
                    className="size-2 shrink-0 rounded-full"
                    style={{ backgroundColor: artwork.participant.accent_color }}
                  />
                  <span>{artwork.participant.vulgo}</span>
                </span>
              )}

              {artwork.print?.available ? (
                <Link
                  href="/prints"
                  className="inline-flex items-center rounded-sm border border-white/15 bg-white/[0.03] px-2.5 py-1 font-mono text-[10px] tracking-[0.14em] text-[#f4f1ea]/85 uppercase transition hover:border-[#6FA3B8] hover:text-[#94C5D8]"
                >
                  Print disponível
                </Link>
              ) : null}
            </div>

            <div
              data-testid="artwork-location-line"
              className="flex items-center gap-1.5 font-mono text-xs text-[#8E8E93]"
            >
              <MapPin
                className="size-3.5 shrink-0 text-[#8E8E93]"
                aria-hidden="true"
              />
              <span>
                {formatArtworkLocation({
                  neighborhoodName: artwork.neighborhood.name,
                  neighborhoodSlug: artwork.neighborhood.slug,
                  cityName: artwork.neighborhood.city_name,
                  stateCode: artwork.neighborhood.state_code,
                  includeState: true,
                })}
              </span>
            </div>
          </header>

          {/* 4. Barra de ações: Alfinetar + Salvar na coleção + Ver salves (formulário recolhido por padrão) */}
          <ArtworkPinsPanel
            artworkId={artwork.id}
            state={pinsState}
            showPinsLayer={showPinsLayer}
            onTogglePinsLayer={() => setShowPinsLayer((prev) => !prev)}
            isComposing={isComposingPin}
            draftCoords={draftCoords}
            onOpenComposer={() => {
              setActiveIndex(0);
              setIsComposingPin(true);
            }}
            onCloseComposer={() => setIsComposingPin(false)}
            onStateUpdated={(next, options) => {
              setPinsState(next);
              if (options?.revealPins) {
                setShowPinsLayer(true);
              }
            }}
          />

          {/* 5. Descrição, Ficha técnica e Print */}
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

          {/* Arquivo(s) do Acervo vinculados a esta obra (quando `obra_id` estiver preenchido) */}
          {linkedAcervoItems.length > 0 ? (
            <section
              aria-label="Arquivos do acervo vinculados à obra"
              data-testid="artwork-linked-acervo"
              className="rounded-xl border border-[#6FA3B8]/25 bg-[#111113] p-5 space-y-3"
            >
              <p className="font-mono text-[10px] tracking-[0.16em] text-[#6FA3B8] uppercase">
                Download livre · Acervo
              </p>
              <ul className="space-y-3">
                {linkedAcervoItems.map((item) => {
                  const meta = [item.formato, item.tamanho]
                    .filter(Boolean)
                    .join(" · ");
                  return (
                    <li
                      key={item.id}
                      className="flex flex-col gap-2.5 border-t border-white/[0.06] pt-3 first:border-t-0 first:pt-0 sm:flex-row sm:items-center sm:justify-between"
                    >
                      <div className="min-w-0 space-y-0.5">
                        <p className="font-mono text-[10px] tracking-[0.12em] text-[#8E8E93] uppercase">
                          {ACERVO_CATEGORIA_LABELS[item.categoria]}
                          {meta ? ` · ${meta}` : ""}
                        </p>
                        <p className="font-serif text-lg text-[#F5F5F7]">
                          {item.titulo}
                        </p>
                        {item.descricao_curta ? (
                          <p className="line-clamp-1 text-xs text-[#8E8E93]">
                            {item.descricao_curta}
                          </p>
                        ) : null}
                      </div>
                      <a
                        href={item.drive_url}
                        target="_blank"
                        rel="noopener noreferrer"
                        className="inline-flex shrink-0 items-center justify-center gap-1.5 border border-white/15 bg-[#0b0b0b] px-3.5 py-2 font-mono text-[11px] tracking-[0.1em] text-[#f4f1ea] uppercase transition-colors hover:border-[#6FA3B8] hover:bg-[#6FA3B8] hover:text-[#0c0c0c]"
                      >
                        <span>Abrir no Drive</span>
                        <ExternalLink
                          className="size-3.5 shrink-0"
                          aria-hidden="true"
                        />
                      </a>
                    </li>
                  );
                })}
              </ul>
            </section>
          ) : null}

          {/* Dimensão comercial complementar: exibida SOMENTE quando print_available === true */}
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
                className="inline-flex items-center font-mono text-[11px] tracking-[0.12em] text-[#f4f1ea] uppercase underline underline-offset-4 transition hover:text-[#94C5D8]"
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
