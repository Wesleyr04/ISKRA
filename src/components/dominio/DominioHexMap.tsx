"use client";

import * as React from "react";
import Link from "next/link";
import {
  Crosshair,
  Hexagon,
  Minus,
  Plus,
  ShieldCheck,
} from "lucide-react";
import "leaflet/dist/leaflet.css";
import type {
  DominioHexCellSummary,
  DominioNeighborhoodZone,
} from "@/domain/types/dominio";
import { computeDominioFillOpacity } from "@/lib/circulation/vulgo-palette";
import { resolveSafeVulgoSlug } from "@/lib/circulation/vulgo-slug";
import {
  hexCellToCenterLatLng,
  hexCellToPolygonLatLngs,
} from "@/lib/dominio/hex-grid";
import { BRAZIL_NATIONAL_SVG_MAP } from "@/lib/dominio/svg-maps";
import { cn } from "@/lib/utils";

export interface DominioHexMapProps {
  cityName: string;
  stateCode: string;
  cityCenter: { lat: number; lng: number };
  hexCells: readonly DominioHexCellSummary[];
  neighborhoodZones?: readonly DominioNeighborhoodZone[];
  month: string;
  onReturnNational?: () => void;
}

/**
 * Provedor público OpenStreetMap sem API key, estilizado em modo escuro
 * exclusivamente na camada `.leaflet-tile-pane` (preservando as cores reais
 * das zonas de bairros, hexágonos e pontos de atividade na camada superior).
 */
const DARK_MINIMAL_TILE_URL = "https://tile.openstreetmap.org/{z}/{x}/{y}.png";

function escapeHtml(value: string): string {
  return value
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;")
    .replaceAll("'", "&#39;");
}

interface UnifiedZoneView {
  readonly id: string;
  readonly kind: "neighborhood" | "hex";
  readonly label: string;
  readonly dominance_pct: number;
  readonly is_tied: boolean;
  readonly leader: {
    readonly vulgo: string;
    readonly vulgo_slug: string;
    readonly accent_color: string;
  } | null;
  readonly participants: readonly {
    readonly vulgo: string;
    readonly vulgo_slug: string;
    readonly accent_color: string;
    readonly pct: number;
  }[];
}

/**
 * Mapa ampliado `BAIRROS & RUAS` (Leaflet + OpenStreetMap em modo escuro minimalista):
 * - Zonas de território (bairros PostGIS + células hexagonais agregadas ~750 m)
 *   pintadas com a cor do Nome líder e opacidade proporcional à % de Moral;
 * - Pontos luminosos discretos na cor do participante líder sobre centros agregados;
 * - Controles customizados no canto inferior direito (`+`, `-`, GPS `⌖`), escala métrica sutil
 *   e mini-mapa discreto do Brasil no canto inferior esquerdo para retorno rápido a `NACIONAL`.
 */
export function DominioHexMap({
  cityName,
  stateCode,
  cityCenter,
  hexCells,
  neighborhoodZones = [],
  month,
  onReturnNational,
}: DominioHexMapProps) {
  const containerRef = React.useRef<HTMLDivElement | null>(null);
  const mapRef = React.useRef<import("leaflet").Map | null>(null);
  const overlayLayerRef = React.useRef<import("leaflet").LayerGroup | null>(
    null
  );
  const gpsMarkerLayerRef = React.useRef<import("leaflet").LayerGroup | null>(
    null
  );
  const tileLayerRef = React.useRef<import("leaflet").TileLayer | null>(null);
  const polygonsByIdRef = React.useRef<
    Map<
      string,
      {
        layer: import("leaflet").Path | import("leaflet").GeoJSON;
        isTied: boolean;
      }
    >
  >(new Map());

  const [selectedZoneId, setSelectedZoneId] = React.useState<string | null>(
    null
  );
  const [hoveredZoneId, setHoveredZoneId] = React.useState<string | null>(null);
  const [mapReady, setMapReady] = React.useState(false);
  const [gpsStatus, setGpsStatus] = React.useState<{
    type: "loading" | "ok" | "error";
    text: string;
  } | null>(null);

  const activeNeighborhoodZones = React.useMemo(
    () => neighborhoodZones.filter((z) => z.total_force > 0 || z.geojson_text),
    [neighborhoodZones]
  );

  const unifiedZones = React.useMemo<UnifiedZoneView[]>(() => {
    const out: UnifiedZoneView[] = [];
    for (const z of activeNeighborhoodZones) {
      if (z.total_force <= 0) continue;
      out.push({
        id: `nb:${z.neighborhood_id}`,
        kind: "neighborhood",
        label: z.neighborhood_name,
        dominance_pct: z.dominance_pct,
        is_tied: z.is_tied,
        leader: z.leader
          ? {
              vulgo: z.leader.vulgo,
              vulgo_slug: z.leader.vulgo_slug,
              accent_color: z.leader.accent_color,
            }
          : null,
        participants: z.participants.map((p) => ({
          vulgo: p.vulgo,
          vulgo_slug: p.vulgo_slug,
          accent_color: p.accent_color,
          pct: p.pct,
        })),
      });
    }
    hexCells.forEach((cell, idx) => {
      out.push({
        id: `hex:${cell.cell_id}`,
        kind: "hex",
        label: `Zona ${String(idx + 1).padStart(2, "0")}`,
        dominance_pct: cell.dominance_pct,
        is_tied: cell.is_tied,
        leader: cell.leader
          ? {
              vulgo: cell.leader.vulgo,
              vulgo_slug: cell.leader.vulgo_slug,
              accent_color: cell.leader.accent_color,
            }
          : null,
        participants: cell.participants.map((p) => ({
          vulgo: p.vulgo,
          vulgo_slug: p.vulgo_slug,
          accent_color: p.accent_color,
          pct: p.pct,
        })),
      });
    });
    return out;
  }, [activeNeighborhoodZones, hexCells]);

  const activeZone = React.useMemo(() => {
    const targetId = hoveredZoneId ?? selectedZoneId;
    if (targetId) {
      return unifiedZones.find((z) => z.id === targetId) ?? null;
    }
    return unifiedZones[0] ?? null;
  }, [hoveredZoneId, selectedZoneId, unifiedZones]);

  // Inicializa instância Leaflet uma única vez no cliente
  React.useEffect(() => {
    let cancelled = false;
    const polygonsMap = polygonsByIdRef.current;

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
          maxZoom: 18,
          zoomControl: false,
          attributionControl: true,
        });

        const osmLayer = L.tileLayer(DARK_MINIMAL_TILE_URL, {
          maxZoom: 19,
          attribution: "&copy; OpenStreetMap contributors",
        }).addTo(map);

        tileLayerRef.current = osmLayer;

        // Escala métrica sutil
        L.control
          .scale({
            metric: true,
            imperial: false,
            position: "bottomright",
            maxWidth: 96,
          })
          .addTo(map);

        const overlayLayer = L.layerGroup().addTo(map);
        const gpsLayer = L.layerGroup().addTo(map);
        mapRef.current = map;
        overlayLayerRef.current = overlayLayer;
        gpsMarkerLayerRef.current = gpsLayer;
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
        overlayLayerRef.current = null;
        gpsMarkerLayerRef.current = null;
        tileLayerRef.current = null;
        polygonsMap.clear();
      }
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  // Sincroniza polígonos de bairros (PostGIS), células hexagonais e pontos luminosos de atividade
  React.useEffect(() => {
    let cancelled = false;

    async function syncZones() {
      const map = mapRef.current;
      const layer = overlayLayerRef.current;
      if (!map || !layer || !mapReady) return;

      try {
        const L = await import("leaflet");
        if (cancelled || !mapRef.current || !overlayLayerRef.current) return;

        layer.clearLayers();
        polygonsByIdRef.current.clear();
        const boundsPoints: Array<[number, number]> = [];

        // 1. Zonas de bairros vindas do PostGIS
        for (const zone of activeNeighborhoodZones) {
          const zoneKey = `nb:${zone.neighborhood_id}`;
          const hasActivity = zone.total_force > 0;
          const isTied = zone.is_tied;
          const leaderColor = zone.leader?.accent_color ?? "#6FA3B8";

          const fillColor = !hasActivity
            ? "#141418"
            : isTied
              ? "#1a1a22"
              : leaderColor;
          const fillOpacity = !hasActivity
            ? 0.16
            : isTied
              ? 0.72
              : computeDominioFillOpacity(zone.dominance_pct);
          const strokeColor = !hasActivity
            ? "rgba(255,255,255,0.18)"
            : isTied
              ? "#a3a3a3"
              : leaderColor;

          const tooltipHtml = hasActivity
            ? isTied
              ? `<div><strong>${escapeHtml(zone.neighborhood_name)}</strong><br/><span>Empate no 1.º · ${zone.dominance_pct}%</span></div>`
              : `<div><strong>${escapeHtml(zone.neighborhood_name)}</strong><br/><span style="color:${escapeHtml(leaderColor)}">${escapeHtml(zone.leader?.vulgo ?? "Líder")}</span> · ${zone.dominance_pct}%</div>`
            : `<div><strong>${escapeHtml(zone.neighborhood_name)}</strong><br/><span>Sem atividade no mês</span></div>`;

          if (zone.geojson_text) {
            try {
              const parsed = JSON.parse(zone.geojson_text) as GeoJSON.GeoJsonObject;
              const geoLayer = L.geoJSON(parsed, {
                style: {
                  color: strokeColor,
                  opacity: hasActivity ? 0.9 : 0.45,
                  weight: hasActivity ? (isTied ? 1.8 : 1.5) : 1,
                  fillColor,
                  fillOpacity,
                },
              });

              geoLayer.bindTooltip(tooltipHtml, {
                sticky: true,
                className: "ruido-map-zone-tooltip",
              });

              if (hasActivity) {
                geoLayer.on("mouseover", () => setHoveredZoneId(zoneKey));
                geoLayer.on("mouseout", () =>
                  setHoveredZoneId((prev) => (prev === zoneKey ? null : prev))
                );
                geoLayer.on("click", () => setSelectedZoneId(zoneKey));
                polygonsByIdRef.current.set(zoneKey, {
                  layer: geoLayer,
                  isTied,
                });
              }

              geoLayer.addTo(layer);
              const b = geoLayer.getBounds();
              if (b.isValid()) {
                boundsPoints.push(
                  [b.getSouthWest().lat, b.getSouthWest().lng],
                  [b.getNorthEast().lat, b.getNorthEast().lng]
                );
              }
            } catch {
              // Ignora GeoJSON malformado sem quebrar renderização
            }
          }

          // Ponto luminoso discreto de atividade no centróide agregado do bairro ativo
          if (hasActivity && Number.isFinite(zone.center_lat) && Number.isFinite(zone.center_lng)) {
            boundsPoints.push([zone.center_lat, zone.center_lng]);
            const dotColor = isTied ? "#a3a3a3" : leaderColor;

            // Halo luminoso externo
            L.circleMarker([zone.center_lat, zone.center_lng], {
              radius: 11,
              color: dotColor,
              weight: 1,
              opacity: 0.45,
              fillColor: dotColor,
              fillOpacity: 0.18,
              interactive: false,
            }).addTo(layer);

            // Núcleo luminoso clicável
            const coreDot = L.circleMarker([zone.center_lat, zone.center_lng], {
              radius: 4.5,
              color: "#f4f1ea",
              weight: 1.2,
              opacity: 0.9,
              fillColor: dotColor,
              fillOpacity: 0.95,
            });
            coreDot.bindTooltip(tooltipHtml, {
              direction: "top",
              offset: [0, -6],
              className: "ruido-map-zone-tooltip",
            });
            coreDot.on("click", () => setSelectedZoneId(zoneKey));
            coreDot.addTo(layer);
          }
        }

        // 2. Zonas hexagonais agregadas (~750 m) + pontos luminosos de concentração
        hexCells.forEach((cell, idx) => {
          const vertices = hexCellToPolygonLatLngs(cell.cell_id);
          if (!vertices || vertices.length < 3) return;

          for (const v of vertices) {
            boundsPoints.push(v);
          }

          const zoneKey = `hex:${cell.cell_id}`;
          const zoneLabel = `Zona ${String(idx + 1).padStart(2, "0")}`;
          const isTied = cell.is_tied;
          const leaderColor = cell.leader?.accent_color ?? "#6FA3B8";

          const fillColor = isTied ? "#1a1a22" : leaderColor;
          const fillOpacity = isTied
            ? 0.82
            : computeDominioFillOpacity(cell.dominance_pct);
          const strokeColor = isTied ? "#a3a3a3" : leaderColor;

          const tooltipHtml = isTied
            ? `<div><strong>${zoneLabel}</strong><br/><span>Empate no 1.º · ${cell.dominance_pct}%</span></div>`
            : `<div><strong>${zoneLabel}</strong><br/><span style="color:${escapeHtml(leaderColor)}">${escapeHtml(cell.leader?.vulgo ?? "Líder")}</span> · ${cell.dominance_pct}%</div>`;

          const polygon = L.polygon(vertices, {
            color: strokeColor,
            opacity: 0.9,
            weight: isTied ? 1.8 : 1.5,
            fillColor,
            fillOpacity,
          });

          polygon.bindTooltip(tooltipHtml, {
            sticky: true,
            className: "ruido-map-zone-tooltip",
          });
          polygon.on("mouseover", () => setHoveredZoneId(zoneKey));
          polygon.on("mouseout", () =>
            setHoveredZoneId((prev) => (prev === zoneKey ? null : prev))
          );
          polygon.on("click", () => setSelectedZoneId(zoneKey));
          polygon.addTo(layer);

          polygonsByIdRef.current.set(zoneKey, { layer: polygon, isTied });

          // Ponto luminoso discreto no centro da célula hexagonal
          const center = hexCellToCenterLatLng(cell.cell_id);
          if (center) {
            const dotColor = isTied ? "#a3a3a3" : leaderColor;
            L.circleMarker(center, {
              radius: 9,
              color: dotColor,
              weight: 1,
              opacity: 0.4,
              fillColor: dotColor,
              fillOpacity: 0.2,
              interactive: false,
            }).addTo(layer);
            L.circleMarker(center, {
              radius: 3.5,
              color: "#f4f1ea",
              weight: 1,
              opacity: 0.9,
              fillColor: dotColor,
              fillOpacity: 1,
              interactive: false,
            }).addTo(layer);
          }
        });

        if (boundsPoints.length > 0) {
          const bounds = L.latLngBounds(boundsPoints);
          if (bounds.isValid()) {
            map.fitBounds(bounds, { padding: [44, 44], maxZoom: 14 });
            return;
          }
        }

        map.setView([cityCenter.lat, cityCenter.lng], 12, { animate: false });
      } catch {
        // Ignora erro de geometria em ambientes sem layout real
      }
    }

    void syncZones();

    return () => {
      cancelled = true;
    };
  }, [
    activeNeighborhoodZones,
    cityCenter.lat,
    cityCenter.lng,
    hexCells,
    mapReady,
  ]);

  // Atualiza destaque de borda ao selecionar uma zona
  React.useEffect(() => {
    for (const [zoneId, entry] of polygonsByIdRef.current.entries()) {
      const isSelected = zoneId === selectedZoneId;
      entry.layer.setStyle({
        opacity: isSelected ? 1 : 0.9,
        weight: isSelected ? 2.4 : entry.isTied ? 1.8 : 1.5,
      });
    }
  }, [selectedZoneId, unifiedZones]);

  const handleZoomIn = () => {
    mapRef.current?.zoomIn();
  };

  const handleZoomOut = () => {
    mapRef.current?.zoomOut();
  };

  // Centralizar no GPS sob gesto explícito do usuário (sem disparo automático em useEffect)
  const handleCenterOnGps = async () => {
    if (typeof window === "undefined") return;

    if (!window.isSecureContext) {
      setGpsStatus({
        type: "error",
        text: "O GPS exige conexão segura (HTTPS).",
      });
      return;
    }

    if (!("geolocation" in navigator)) {
      setGpsStatus({
        type: "error",
        text: "Seu navegador não oferece suporte à geolocalização.",
      });
      return;
    }

    try {
      if (navigator.permissions?.query) {
        const perm = await navigator.permissions.query({
          name: "geolocation" as PermissionName,
        });
        if (perm.state === "denied") {
          setGpsStatus({
            type: "error",
            text: "Permissão de GPS bloqueada. Libere no ícone de cadeado ao lado da URL.",
          });
          return;
        }
      }
    } catch {
      // Alguns navegadores móveis não suportam permissions.query para geolocation
    }

    setGpsStatus({ type: "loading", text: "Localizando sua posição..." });

    const requestPosition = (highAccuracy: boolean) =>
      new Promise<GeolocationPosition>((resolve, reject) => {
        navigator.geolocation.getCurrentPosition(resolve, reject, {
          enableHighAccuracy: highAccuracy,
          timeout: 10000,
          maximumAge: 15000,
        });
      });

    try {
      let pos: GeolocationPosition;
      try {
        pos = await requestPosition(true);
      } catch (firstErr) {
        const code = (firstErr as GeolocationPositionError | null)?.code;
        if (code === 1) throw firstErr;
        pos = await requestPosition(false);
      }

      const lat = pos.coords.latitude;
      const lng = pos.coords.longitude;
      const map = mapRef.current;
      const gpsLayer = gpsMarkerLayerRef.current;

      if (map) {
        map.setView([lat, lng], Math.max(map.getZoom(), 14), { animate: true });
        if (gpsLayer) {
          const L = await import("leaflet");
          gpsLayer.clearLayers();
          L.circleMarker([lat, lng], {
            radius: 10,
            color: "#6FA3B8",
            weight: 1.5,
            fillColor: "#6FA3B8",
            fillOpacity: 0.22,
          }).addTo(gpsLayer);
          L.circleMarker([lat, lng], {
            radius: 4,
            color: "#ffffff",
            weight: 1.5,
            fillColor: "#94C5D8",
            fillOpacity: 1,
          }).addTo(gpsLayer);
        }
      }

      setGpsStatus({ type: "ok", text: "Mapa centralizado na sua posição." });
    } catch (err) {
      const code = (err as GeolocationPositionError | null)?.code;
      if (code === 1) {
        setGpsStatus({
          type: "error",
          text: "Permissão de localização negada. Libere no cadeado da URL para centralizar.",
        });
      } else {
        setGpsStatus({
          type: "error",
          text: "Sinal de GPS indisponível no momento. Tente novamente em área aberta.",
        });
      }
    }
  };

  const activeZonesCount = unifiedZones.length;

  return (
    <section
      aria-label={`Mapa ampliado Bairros e Ruas de ${cityName} (${stateCode})`}
      data-testid="dominio-hex-map-section"
      className="border border-[#222222] bg-[#111111] p-4 sm:p-5 space-y-4"
    >
      {/* Cabeçalho editorial */}
      <div className="flex flex-wrap items-start justify-between gap-3 border-b border-[#222222] pb-3">
        <div className="space-y-1">
          <p className="inline-flex items-center gap-1.5 font-mono text-[10px] tracking-[0.16em] text-[#6FA3B8] uppercase">
            <Hexagon className="size-3" aria-hidden="true" />
            <span>BAIRROS &amp; RUAS · MAPA AMPLIADO</span>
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
            <span>COR = NOME LÍDER · OPACIDADE = % MORAL</span>
          </span>
          <span className="inline-flex items-center gap-1.5">
            <span
              aria-hidden="true"
              className="size-2.5 border border-[#a3a3a3] bg-[#1a1a22]"
            />
            <span>Empate no 1.º</span>
          </span>
          <span className="border border-[#222222] bg-[#0b0b0b] px-2 py-0.5 text-[#f4f1ea]">
            {activeZonesCount}{" "}
            {activeZonesCount === 1 ? "zona ativa" : "zonas ativas"}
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
          className="iskra-leaflet-map relative z-0 h-[380px] w-full sm:h-[460px]"
        />

        {/* Mini-mapa discreto do Brasil no canto inferior esquerdo para retorno rápido à visão NACIONAL */}
        {onReturnNational ? (
          <button
            type="button"
            onClick={onReturnNational}
            data-testid="dominio-brazil-minimap"
            aria-label="Voltar para visão Nacional (Brasil)"
            title="Voltar para visão Nacional"
            className="group absolute bottom-7 left-3 z-[400] flex flex-col items-center gap-1 border border-white/15 bg-[#0b0b0b]/90 p-1.5 backdrop-blur-sm transition-colors hover:border-[#6FA3B8] cursor-pointer"
          >
            <svg
              viewBox={BRAZIL_NATIONAL_SVG_MAP.viewBox}
              className="h-12 w-12"
              aria-hidden="true"
            >
              {BRAZIL_NATIONAL_SVG_MAP.regions.map((uf) => {
                const isCurrentUf = uf.id === stateCode;
                return (
                  <path
                    key={uf.id}
                    d={uf.d}
                    fill={isCurrentUf ? "#6FA3B8" : "#1c1c22"}
                    stroke={
                      isCurrentUf ? "#94C5D8" : "rgba(255,255,255,0.22)"
                    }
                    strokeWidth={isCurrentUf ? 2.5 : 1}
                  />
                );
              })}
            </svg>
            <span className="font-mono text-[8px] tracking-[0.14em] text-[#8E8E93] uppercase group-hover:text-[#f4f1ea]">
              Brasil
            </span>
          </button>
        ) : null}

        {/* Controles customizados no canto inferior direito: Zoom (+, -) e Centralizar no GPS (⌖) */}
        <div
          data-testid="dominio-map-controls"
          className="absolute right-3 bottom-10 z-[400] flex flex-col border border-[#222222] bg-[#111111]/95 shadow-lg backdrop-blur-sm"
        >
          <button
            type="button"
            onClick={handleZoomIn}
            aria-label="Aproximar mapa"
            title="Aproximar (+)"
            className="flex size-8 items-center justify-center border-b border-[#222222] text-[#f4f1ea] transition-colors hover:bg-[#1e1e22] cursor-pointer"
          >
            <Plus className="size-3.5" aria-hidden="true" />
          </button>
          <button
            type="button"
            onClick={handleZoomOut}
            aria-label="Afastar mapa"
            title="Afastar (-)"
            className="flex size-8 items-center justify-center border-b border-[#222222] text-[#f4f1ea] transition-colors hover:bg-[#1e1e22] cursor-pointer"
          >
            <Minus className="size-3.5" aria-hidden="true" />
          </button>
          <button
            type="button"
            onClick={() => void handleCenterOnGps()}
            data-testid="dominio-map-gps-button"
            aria-label="Centralizar no GPS"
            title="Centralizar no GPS"
            className="flex size-8 items-center justify-center text-[#94C5D8] transition-colors hover:bg-[#1e1e22] hover:text-white cursor-pointer"
          >
            <Crosshair className="size-3.5" aria-hidden="true" />
          </button>
        </div>

        {activeZonesCount === 0 ? (
          <div className="pointer-events-none absolute inset-x-3 top-3 z-[400] border border-[#222222] bg-[#0b0b0b]/90 px-3.5 py-2.5 backdrop-blur-sm">
            <p className="font-mono text-[11px] leading-relaxed text-[#f4f1ea]/85">
              Nenhuma marca registrada em <strong>{cityName}</strong> ainda (
              {month}). Leituras de QR, obras ativas ou interações com GPS
              acendem bairros e zonas de ~750 m com a cor do nome líder.
            </p>
          </div>
        ) : null}
      </div>

      {gpsStatus ? (
        <p
          role={gpsStatus.type === "error" ? "alert" : "status"}
          data-testid="dominio-map-gps-status"
          className={cn(
            "font-mono text-[11px]",
            gpsStatus.type === "error"
              ? "text-amber-300"
              : gpsStatus.type === "ok"
                ? "text-[#94C5D8]"
                : "text-[#8E8E93]"
          )}
        >
          {gpsStatus.text}
        </p>
      ) : null}

      {/* Seletor rápido de zonas ativas + detalhamento completo por Nome (apenas % Moral) */}
      {unifiedZones.length > 0 ? (
        <div className="space-y-3">
          {unifiedZones.length > 1 ? (
            <div className="flex flex-wrap items-center gap-1.5">
              {unifiedZones.map((zone) => {
                const isSelected = activeZone?.id === zone.id;
                const dotColor = zone.is_tied
                  ? "#a3a3a3"
                  : (zone.leader?.accent_color ?? "#6FA3B8");
                return (
                  <button
                    key={zone.id}
                    type="button"
                    onClick={() => setSelectedZoneId(zone.id)}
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
                    <span>{zone.label}</span>
                  </button>
                );
              })}
            </div>
          ) : null}

          {activeZone ? (
            <div
              data-testid="dominio-hex-cell-detail"
              className="border border-[#222222] bg-[#0b0b0b] p-4 space-y-3"
            >
              <div className="flex flex-wrap items-center justify-between gap-2">
                <div className="flex flex-wrap items-center gap-2">
                  <p className="font-mono text-[10px] tracking-[0.14em] text-[#8E8E93] uppercase">
                    {activeZone.label} ·{" "}
                    {activeZone.kind === "neighborhood"
                      ? "Bairro"
                      : "Zona aproximada (~750 m)"}
                  </p>
                  {activeZone.is_tied ? (
                    <span className="border border-[#a3a3a3]/60 bg-white/5 px-2 py-0.5 font-mono text-[10px] uppercase text-[#a3a3a3]">
                      Empate no 1.º lugar
                    </span>
                  ) : null}
                </div>
                <span className="font-mono text-[10px] text-[#8E8E93] uppercase">
                  Moral (%)
                </span>
              </div>

              <ol className="divide-y divide-white/[0.06]">
                {activeZone.participants.map((part, idx) => {
                  const slug = resolveSafeVulgoSlug(part.vulgo_slug, part.vulgo);
                  return (
                    <li
                      key={`${activeZone.id}:${part.vulgo_slug}`}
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
                      <span className="shrink-0 font-mono text-xs font-medium text-[#f4f1ea] tabular-nums">
                        {part.pct}%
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
