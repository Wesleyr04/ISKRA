"use client";

import * as React from "react";
import Link from "next/link";
import { Hexagon, ShieldCheck } from "lucide-react";
import "leaflet/dist/leaflet.css";
import type { DominioHexCellSummary } from "@/domain/types/dominio";
import { computeDominioFillOpacity } from "@/lib/circulation/vulgo-palette";
import { resolveSafeVulgoSlug } from "@/lib/circulation/vulgo-slug";
import { hexCellToPolygonLatLngs } from "@/lib/dominio/hex-grid";
import { cn } from "@/lib/utils";

export interface DominioHexMapProps {
  cityName: string;
  stateCode: string;
  cityCenter: { lat: number; lng: number };
  hexCells: readonly DominioHexCellSummary[];
  month: string;
}

/**
 * Provedor público OpenStreetMap sem API key, estilizado em modo escuro
 * exclusivamente na camada `.leaflet-tile-pane` (preservando as cores reais
 * dos hexágonos na camada superior `.leaflet-overlay-pane`).
 */
const DARK_MINIMAL_TILE_URL = "https://tile.openstreetmap.org/{z}/{x}/{y}.png";

/**
 * Mapa urbano escuro minimalista universal (Leaflet + CARTO Dark No-Labels)
 * com grade espacial hexagonal agregada (~750 m · Privacy-by-Design).
 *
 * - Zero poluição de estabelecimentos comerciais (POI-free);
 * - Zero pontos exatos de GPS de usuários: renderiza somente células hexagonais
 *   agregadas por vulgo (cor do líder + opacidade 0.20..0.85, ou neutro + borda `#a3a3a3` em empate).
 */
export function DominioHexMap({
  cityName,
  stateCode,
  cityCenter,
  hexCells,
  month,
}: DominioHexMapProps) {
  const containerRef = React.useRef<HTMLDivElement | null>(null);
  const mapRef = React.useRef<import("leaflet").Map | null>(null);
  const hexLayerRef = React.useRef<import("leaflet").LayerGroup | null>(null);
  const polygonsByCellRef = React.useRef<
    Map<
      string,
      {
        polygon: import("leaflet").Polygon;
        isTied: boolean;
      }
    >
  >(new Map());

  const [selectedCellId, setSelectedCellId] = React.useState<string | null>(
    null
  );
  const [hoveredCellId, setHoveredCellId] = React.useState<string | null>(null);
  const [mapReady, setMapReady] = React.useState(false);

  const activeCell = React.useMemo(() => {
    const targetId = hoveredCellId ?? selectedCellId;
    if (targetId) {
      return hexCells.find((c) => c.cell_id === targetId) ?? null;
    }
    return hexCells[0] ?? null;
  }, [hexCells, hoveredCellId, selectedCellId]);

  // Inicializa instância Leaflet uma única vez no cliente
  React.useEffect(() => {
    let cancelled = false;
    const polygonsMap = polygonsByCellRef.current;

    async function initMap() {
      if (typeof window === "undefined" || !containerRef.current) return;
      if (mapRef.current) return;

      try {
        const L = await import("leaflet");
        if (cancelled || !containerRef.current) return;

        const map = L.map(containerRef.current, {
          center: [cityCenter.lat, cityCenter.lng],
          zoom: 12,
          minZoom: 4,
          maxZoom: 17,
          zoomControl: true,
          attributionControl: true,
        });

        L.tileLayer(DARK_MINIMAL_TILE_URL, {
          maxZoom: 19,
          attribution: "&copy; OpenStreetMap contributors",
        }).addTo(map);

        const hexLayer = L.layerGroup().addTo(map);
        mapRef.current = map;
        hexLayerRef.current = hexLayer;
        setMapReady(true);
      } catch {
        // Ambiente sem canvas/layout completo (ex.: testes headless JSDOM)
      }
    }

    void initMap();

    return () => {
      cancelled = true;
      if (mapRef.current) {
        mapRef.current.remove();
        mapRef.current = null;
        hexLayerRef.current = null;
        polygonsMap.clear();
      }
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  // Sincroniza centro da cidade e polígonos hexagonais somente quando a cidade ou células mudarem
  // (evita destruir camadas e resetar o zoom ao tocar/selecionar uma célula no mobile)
  React.useEffect(() => {
    let cancelled = false;

    async function syncHexPolygons() {
      const map = mapRef.current;
      const layer = hexLayerRef.current;
      if (!map || !layer || !mapReady) return;

      try {
        const L = await import("leaflet");
        if (cancelled || !mapRef.current || !hexLayerRef.current) return;

        layer.clearLayers();
        polygonsByCellRef.current.clear();
        const allLatLngs: Array<[number, number]> = [];

        for (const cell of hexCells) {
          const vertices = hexCellToPolygonLatLngs(cell.cell_id);
          if (!vertices || vertices.length < 3) continue;

          for (const v of vertices) {
            allLatLngs.push(v);
          }

          const isTied = cell.is_tied;
          const leaderColor = cell.leader?.accent_color ?? "#6FA3B8";

          const fillColor = isTied ? "#1a1a22" : leaderColor;
          const fillOpacity = isTied
            ? 0.82
            : computeDominioFillOpacity(cell.dominance_pct);
          const strokeColor = isTied ? "#a3a3a3" : leaderColor;

          const polygon = L.polygon(vertices, {
            color: strokeColor,
            opacity: 0.9,
            weight: isTied ? 1.8 : 1.5,
            fillColor,
            fillOpacity,
          });

          polygon.on("mouseover", () => {
            setHoveredCellId(cell.cell_id);
          });
          polygon.on("mouseout", () => {
            setHoveredCellId((prev) => (prev === cell.cell_id ? null : prev));
          });
          polygon.on("click", () => {
            setSelectedCellId(cell.cell_id);
          });

          polygon.addTo(layer);
          polygonsByCellRef.current.set(cell.cell_id, { polygon, isTied });
        }

        if (allLatLngs.length > 0) {
          const bounds = L.latLngBounds(allLatLngs);
          if (bounds.isValid()) {
            map.fitBounds(bounds, { padding: [40, 40], maxZoom: 14 });
            return;
          }
        }

        map.setView([cityCenter.lat, cityCenter.lng], 12, { animate: false });
      } catch {
        // Ignora erro de geometria em ambientes sem layout real
      }
    }

    void syncHexPolygons();

    return () => {
      cancelled = true;
    };
  }, [cityCenter.lat, cityCenter.lng, hexCells, mapReady]);

  // Atualiza apenas a espessura/opacidade da borda do polígono selecionado (zero reconstrução de camadas)
  React.useEffect(() => {
    for (const [cellId, entry] of polygonsByCellRef.current.entries()) {
      const isSelected = cellId === selectedCellId;
      entry.polygon.setStyle({
        opacity: isSelected ? 1 : 0.9,
        weight: isSelected ? 2.4 : entry.isTied ? 1.8 : 1.5,
      });
    }
  }, [selectedCellId, hexCells]);

  return (
    <section
      aria-label={`Mapa urbano hexagonal de ${cityName} (${stateCode})`}
      data-testid="dominio-hex-map-section"
      className="border border-[#222222] bg-[#111111] p-4 sm:p-5 space-y-4"
    >
      {/* Cabeçalho editorial */}
      <div className="flex flex-wrap items-start justify-between gap-3 border-b border-[#222222] pb-3">
        <div className="space-y-1">
          <p className="inline-flex items-center gap-1.5 font-mono text-[10px] tracking-[0.16em] text-[#6FA3B8] uppercase">
            <Hexagon className="size-3" aria-hidden="true" />
            <span>MAPA URBANO · GRADE HEXAGONAL (~750 M)</span>
          </p>
          <h2 className="font-serif text-2xl text-[#f4f1ea]">
            {cityName}{" "}
            <span className="font-mono text-xs text-[#8E8E93]">
              / {stateCode}
            </span>
          </h2>
        </div>

        <div className="flex flex-wrap items-center gap-3 font-mono text-[10px] text-[#8E8E93]">
          <span className="inline-flex items-center gap-1.5">
            <span
              aria-hidden="true"
              className="size-2.5 border border-[#6FA3B8] bg-[#6FA3B8]/60"
            />
            <span>Líder (20%–85%)</span>
          </span>
          <span className="inline-flex items-center gap-1.5">
            <span
              aria-hidden="true"
              className="size-2.5 border border-[#a3a3a3] bg-[#1a1a22]"
            />
            <span>Empate no 1.º</span>
          </span>
          <span className="border border-[#222222] bg-[#0b0b0b] px-2 py-0.5 text-[#f4f1ea]">
            {hexCells.length}{" "}
            {hexCells.length === 1 ? "zona ativa" : "zonas ativas"}
          </span>
        </div>
      </div>

      {/* Container isolado do mapa escuro minimalista (z-0 + isolate impede vazar na bottom bar z-50) */}
      <div
        data-testid="dominio-hex-map-wrapper"
        className="relative isolate z-0 overflow-hidden border border-[#222222] bg-[#0b0b0b]"
      >
        <div
          ref={containerRef}
          data-testid="dominio-hex-map"
          data-city={`${stateCode}:${cityName}`}
          className="iskra-leaflet-map relative z-0 h-[340px] w-full sm:h-[420px]"
        />

        {hexCells.length === 0 ? (
          <div className="pointer-events-none absolute inset-x-3 bottom-3 z-10 border border-[#222222] bg-[#0b0b0b]/90 px-3.5 py-2.5 backdrop-blur-sm">
            <p className="font-mono text-[11px] leading-relaxed text-[#f4f1ea]/85">
              Nenhuma marca registrada em <strong>{cityName}</strong> ainda (
              {month}). Leituras de QR ou alfinetes com GPS acendem regiões de
              ~750 m com a cor do vulgo líder.
            </p>
          </div>
        ) : null}
      </div>

      {/* Seletor rápido de zonas hexagonais ativas + detalhamento completo por vulgo */}
      {hexCells.length > 0 ? (
        <div className="space-y-3">
          {hexCells.length > 1 ? (
            <div className="flex flex-wrap items-center gap-1.5">
              {hexCells.map((cell, idx) => {
                const isSelected = activeCell?.cell_id === cell.cell_id;
                const dotColor = cell.is_tied
                  ? "#a3a3a3"
                  : (cell.leader?.accent_color ?? "#6FA3B8");
                return (
                  <button
                    key={cell.cell_id}
                    type="button"
                    onClick={() => setSelectedCellId(cell.cell_id)}
                    className={cn(
                      "inline-flex items-center gap-1.5 border px-2.5 py-1 font-mono text-[10px] uppercase transition-colors cursor-pointer",
                      isSelected
                        ? "border-white bg-white/10 text-[#f4f1ea]"
                        : "border-[#222222] bg-[#0b0b0b] text-[#8E8E93] hover:border-white/40 hover:text-[#f4f1ea]"
                    )}
                  >
                    <span
                      aria-hidden="true"
                      className="size-2 rounded-full"
                      style={{ backgroundColor: dotColor }}
                    />
                    <span>Zona {String(idx + 1).padStart(2, "0")}</span>
                    <span className="text-[#8E8E93]">({cell.total_force})</span>
                  </button>
                );
              })}
            </div>
          ) : null}

          {activeCell ? (
            <div
              data-testid="dominio-hex-cell-detail"
              className="border border-[#222222] bg-[#0b0b0b] p-4 space-y-3"
            >
              <div className="flex flex-wrap items-center justify-between gap-2">
                <div className="flex flex-wrap items-center gap-2">
                  <p className="font-mono text-[10px] tracking-[0.14em] text-[#8E8E93] uppercase">
                    Detalhe da zona hexagonal (~750 m)
                  </p>
                  {activeCell.is_tied ? (
                    <span className="border border-[#a3a3a3]/60 bg-white/5 px-2 py-0.5 font-mono text-[10px] uppercase text-[#a3a3a3]">
                      Empate no 1.º lugar
                    </span>
                  ) : null}
                </div>
                <span className="font-mono text-[11px] text-[#8E8E93] tabular-nums">
                  Força na zona:{" "}
                  <strong className="text-[#f4f1ea]">
                    {activeCell.total_force}
                  </strong>
                </span>
              </div>

              <ol className="divide-y divide-white/[0.06]">
                {activeCell.participants.map((part, idx) => {
                  const slug = resolveSafeVulgoSlug(part.vulgo_slug, part.vulgo);
                  return (
                    <li
                      key={`${activeCell.cell_id}:${part.vulgo_slug}`}
                      className="flex items-center justify-between gap-3 py-2 text-xs"
                    >
                      <div className="flex min-w-0 items-center gap-2.5">
                        <span className="w-5 shrink-0 font-mono text-[10px] text-[#8E8E93]">
                          #{idx + 1}
                        </span>
                        <span
                          aria-hidden="true"
                          className="size-2.5 shrink-0 rounded-full"
                          style={{ backgroundColor: part.accent_color }}
                        />
                        {slug ? (
                          <Link
                            href={`/vulgo/${slug}`}
                            style={{ color: part.accent_color }}
                            className="truncate font-medium underline-offset-4 hover:underline"
                          >
                            {part.vulgo}
                          </Link>
                        ) : (
                          <span
                            style={{ color: part.accent_color }}
                            className="truncate font-medium"
                          >
                            {part.vulgo}
                          </span>
                        )}
                      </div>
                      <span className="shrink-0 font-mono text-[11px] text-[#8E8E93] tabular-nums">
                        <strong className="text-[#f4f1ea]">{part.force}</strong>{" "}
                        · {part.pct}%
                      </span>
                    </li>
                  );
                })}
              </ol>
            </div>
          ) : null}
        </div>
      ) : null}

      {/* Selo direto de privacidade */}
      <p className="inline-flex items-center gap-1.5 font-mono text-[10px] text-[#8E8E93]">
        <ShieldCheck
          className="size-3.5 shrink-0 text-[#4ADE80]"
          aria-hidden="true"
        />
        <span>
          Sua localização exata nunca é salva — apenas a região aproximada (~750
          m).
        </span>
      </p>
    </section>
  );
}
