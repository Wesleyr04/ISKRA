"use client";

import * as React from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { ChevronLeft, ChevronRight } from "lucide-react";
import { cn } from "@/lib/utils";

export interface OrbitFeaturedArtwork {
  readonly id: string;
  readonly title: string;
  readonly vulgo?: string;
  readonly imageUrl: string;
  /** Link direto para a página individual da obra (ex.: /obra/[slug]). */
  readonly href: string;
  /** Pontuação/moral acumulada (mantida para ordenação e evolução futura). */
  readonly moral?: number;
  readonly rank: 1 | 2 | 3;
}

export interface OrbitHeroProps {
  /** Top 3 obras com mais moral vindas do Supabase (preenchem os 3 slots de obra do anel). */
  featuredArtworks?: readonly OrbitFeaturedArtwork[];
  /** Compatibilidade opcional: URLs simples de capas usadas se `featuredArtworks` não for informado. */
  artworks?: readonly string[];
  /** Vídeo central em loop (.webm) exibido no eixo do anel 3D. */
  heroVideoWebmSrc?: string;
  /** Vídeo central em loop (.mp4) exibido no eixo do anel 3D. */
  heroVideoMp4Src?: string;
  /** Poster estático (.webp) exibido antes do primeiro frame do vídeo. */
  heroPosterSrc?: string;
  /** Compatibilidade opcional para overrides antigos de imagem central. */
  heroImageSrc?: string;
  heroImageAlt?: string;
  className?: string;
}

interface OrbitRouteCard {
  readonly kind: "route";
  readonly id: string;
  readonly title: string;
  readonly subtitle: string;
  readonly href: string;
  readonly iconSvgPath: string;
}

interface OrbitTileCard {
  readonly kind: "tile";
  readonly id: string;
  readonly title: string;
  readonly vulgo?: string;
  readonly imageUrl: string;
  readonly href: string;
  readonly moral?: number;
  readonly rank: 1 | 2 | 3;
  readonly isFallback: boolean;
}

type OrbitSlot = OrbitRouteCard | OrbitTileCard;

const HERO_COPY = {
  kicker: "CRIE. CIRCULE. INTERAJA.",
  titleLine1: "Só o movimento",
  titleLine2: "liberta a estátua.",
  subtitle: "Lance a pedra. Espalhe o sinal. Atravesse outras obras.",
} as const;

const ROUTE_CARDS: readonly OrbitRouteCard[] = [
  {
    kind: "route",
    id: "obras",
    title: "Obras",
    subtitle: "Em propagação",
    href: "/obras",
    iconSvgPath:
      '<polygon points="12 2 2 7 12 12 22 7 12 2"/><polyline points="2 17 12 22 22 17"/><polyline points="2 12 12 17 22 12"/>',
  },
  {
    kind: "route",
    id: "prints",
    title: "Prints disponíveis",
    subtitle: "Edições impressas",
    href: "/prints",
    iconSvgPath:
      '<rect x="3" y="3" width="18" height="18" rx="1"/><rect x="7" y="7" width="10" height="10"/>',
  },
  {
    kind: "route",
    id: "dominio",
    title: "Domínio",
    subtitle: "Mapa mensal",
    href: "/dominio",
    iconSvgPath:
      '<path d="M20 10c0 6-8 12-8 12s-8-6-8-12a8 8 0 0 1 16 0Z"/><circle cx="12" cy="10" r="3"/>',
  },
] as const;

const FALLBACK_ARTWORK_TILES: readonly string[] = [
  "/artworks/obra-02.jpg",
  "/artworks/obra-03.jpg",
  "/artworks/obra-04.jpg",
] as const;

// Parâmetros geométricos e físicos do cilindro 3D curvo em tiras verticais
const RING_SECONDS = 32;
const RING_RADIUS = 305;
const ROUTE_CARD_WIDTH = 204;
const ROUTE_CARD_HEIGHT = 86;
const TILE_CARD_WIDTH = 112;
const TILE_CARD_HEIGHT = 136;
const ROUTE_STRIPS = 12;
const TILE_STRIPS = 9;
const TILT_X_DEG = 15.7;
const TILT_Z_DEG = -2.8;
const DRAG_SENSITIVITY = 0.35;
const DRAG_THRESHOLD_PX = 6;
const INERTIA_FRICTION = 0.93;
const INERTIA_STOP_EPSILON = 0.02;
const STEP_IMPULSE = 4.5;

function isSafeImageSrc(raw: string | undefined): raw is string {
  if (!raw) return false;
  const trimmed = raw.trim();
  if (trimmed.startsWith("/")) return !trimmed.startsWith("//");
  try {
    const parsed = new URL(trimmed);
    return parsed.protocol === "https:" || parsed.protocol === "http:";
  } catch {
    return false;
  }
}

function isSafeHref(raw: string | undefined): raw is string {
  if (!raw) return false;
  const trimmed = raw.trim();
  if (trimmed.startsWith("#")) return trimmed.length > 1;
  return trimmed.startsWith("/") && !trimmed.startsWith("//");
}

function escapeSvgText(text: string): string {
  return text
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;");
}

function buildRouteCardDataUri(card: OrbitRouteCard): string {
  const title = escapeSvgText(card.title);
  const subtitle = escapeSvgText(card.subtitle);
  const titleFontSize = card.title.length > 12 ? "13.5" : "15";
  const svg = [
    `<svg xmlns="http://www.w3.org/2000/svg" width="${ROUTE_CARD_WIDTH}" height="${ROUTE_CARD_HEIGHT}" viewBox="0 0 ${ROUTE_CARD_WIDTH} ${ROUTE_CARD_HEIGHT}">`,
    `<rect x="0.5" y="0.5" width="${ROUTE_CARD_WIDTH - 1}" height="${ROUTE_CARD_HEIGHT - 1}" fill="rgba(17,17,17,0.92)" stroke="#222222" stroke-width="1"/>`,
    `<rect x="14" y="25" width="36" height="36" fill="rgba(255,255,255,0.03)" stroke="#222222" stroke-width="1"/>`,
    `<g transform="translate(22,33) scale(0.833)" fill="none" stroke="#d9483b" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">${card.iconSvgPath}</g>`,
    `<text x="62" y="40" fill="#f4f1ea" font-family="system-ui, -apple-system, BlinkMacSystemFont, sans-serif" font-size="${titleFontSize}" font-weight="500" letter-spacing="-0.2">${title}</text>`,
    `<text x="62" y="59" fill="rgba(244,241,234,0.58)" font-family="ui-monospace, SFMono-Regular, Menlo, monospace" font-size="10.5" letter-spacing="0.3">${subtitle}</text>`,
    `</svg>`,
  ].join("");
  return `url("data:image/svg+xml;charset=utf-8,${encodeURIComponent(svg)}")`;
}

function resolveTopThreeTiles(
  featuredArtworks?: readonly OrbitFeaturedArtwork[],
  artworks?: readonly string[]
): OrbitTileCard[] {
  const validFeatured = (featuredArtworks ?? [])
    .filter((item) => isSafeImageSrc(item.imageUrl))
    .slice(0, 3);

  const validLegacyUrls =
    validFeatured.length === 0
      ? (artworks ?? []).filter(isSafeImageSrc).slice(0, 3)
      : [];

  const ranks: readonly (1 | 2 | 3)[] = [1, 2, 3];

  return ranks.map((rank, index) => {
    const featured = validFeatured[index];
    if (featured) {
      return {
        kind: "tile",
        id: `artwork-${featured.id}`,
        title: featured.title,
        vulgo: featured.vulgo,
        imageUrl: featured.imageUrl,
        href: isSafeHref(featured.href) ? featured.href : "/obras",
        moral: featured.moral,
        rank,
        isFallback: false,
      };
    }

    const legacyUrl = validLegacyUrls[index];
    if (legacyUrl) {
      return {
        kind: "tile",
        id: `tile-${index}`,
        title: "Obra em propagação no RUÍDO",
        imageUrl: legacyUrl,
        href: "/obras",
        rank,
        isFallback: false,
      };
    }

    return {
      kind: "tile",
      id: `tile-fallback-${index}`,
      title: "Obra em propagação no RUÍDO",
      imageUrl: FALLBACK_ARTWORK_TILES[index % FALLBACK_ARTWORK_TILES.length],
      href: "/obras",
      rank,
      isFallback: true,
    };
  });
}

function resolveOrbitSlots(tiles: readonly OrbitTileCard[]): OrbitSlot[] {
  // 6 slots intercalados em 360°: 3 rotas reais + Top 3 obras (sem Feed na órbita)
  // Ordem: Obras -> Obra 1 -> Prints disponíveis -> Obra 2 -> Domínio -> Obra 3
  const slots: OrbitSlot[] = [];
  for (let i = 0; i < ROUTE_CARDS.length; i++) {
    slots.push(ROUTE_CARDS[i]);
    if (i < tiles.length) {
      slots.push(tiles[i]);
    }
  }
  return slots;
}

/**
 * OrbitHero — Hero editorial do RUÍDO com portal central de interferência de ondas (SVG + CSS)
 * e cena orbital 3D protagonista:
 * - 6 painéis curvos (3 rotas clicáveis + Top 3 obras ou fallback na fase de testes);
 * - arraste horizontal por Pointer Events com inércia (`touch-action: pan-y` preservando scroll vertical);
 * - pausa suave ao passar o mouse no desktop e controles discretos abaixo da cena;
 * - proteção contra clique acidental durante arraste e montagem em `useEffect` (zero Hydration Mismatch).
 */
export function OrbitHero({
  featuredArtworks,
  artworks,
  heroImageAlt = "Padrão de interferência de ondas concêntricas do RUÍDO",
  className,
}: OrbitHeroProps) {
  const router = useRouter();
  const sceneContainerRef = React.useRef<HTMLDivElement | null>(null);
  const worldRef = React.useRef<HTMLDivElement | null>(null);
  const spinRef = React.useRef<HTMLDivElement | null>(null);
  const applyTransformRef = React.useRef<(() => void) | null>(null);

  // Refs mutáveis de física para 60fps+ sem re-render do React a cada frame
  const angleRef = React.useRef(0);
  const velocityRef = React.useRef(0);
  const isDraggingRef = React.useRef(false);
  const isHoveringRef = React.useRef(false);
  const hasDraggedRef = React.useRef(false);
  const startXRef = React.useRef(0);
  const lastXRef = React.useRef(0);
  const capturedPointerIdRef = React.useRef<number | null>(null);

  const rawResolvedTiles = resolveTopThreeTiles(featuredArtworks, artworks);
  const tilesSignature = JSON.stringify(rawResolvedTiles);
  const resolvedTiles = React.useMemo(
    () => JSON.parse(tilesSignature) as OrbitTileCard[],
    [tilesSignature]
  );

  // Escala proporcional do `.iskra-world` via scale3d (preserva 100% do preserve-3d no desktop e no mobile)
  React.useEffect(() => {
    const container = sceneContainerRef.current;
    const world = worldRef.current;
    if (!container || !world) return;

    const updateScale = () => {
      const width = container.clientWidth;
      if (width <= 0) return;
      const isMobile = width < 768;
      const targetScale = isMobile
        ? Math.max(0.44, Math.min(0.64, (width - 16) / 700))
        : Math.max(0.7, Math.min(0.96, (width - 32) / 880));

      world.style.transform = `scale3d(${targetScale.toFixed(3)}, ${targetScale.toFixed(3)}, ${targetScale.toFixed(3)})`;
    };

    updateScale();
    if (typeof ResizeObserver !== "undefined") {
      const observer = new ResizeObserver(updateScale);
      observer.observe(container);
      return () => observer.disconnect();
    }

    window.addEventListener("resize", updateScale);
    return () => window.removeEventListener("resize", updateScale);
  }, []);

  // Monta os 7 painéis curvos dentro de `spinRef` (vazio no SSR) e executa física via rAF
  React.useEffect(() => {
    const spinEl = spinRef.current;
    if (!spinEl) return;

    const slots = resolveOrbitSlots(resolvedTiles);
    const stepDeg = 360 / slots.length;

    spinEl.replaceChildren();

    const handleNavigate = (href: string) => {
      if (href.startsWith("#")) {
        const target = document.querySelector(href);
        if (target) {
          target.scrollIntoView({ behavior: "smooth" });
        } else {
          window.location.hash = href;
        }
        return;
      }
      router.push(href);
    };

    const panelEntries: Array<{ el: HTMLDivElement; phi: number }> = [];

    slots.forEach((slot, idx) => {
      const phi = idx * stepDeg;
      const pnl = document.createElement("div");
      pnl.className =
        slot.kind === "tile" ? "iskra-pnl iskra-pnl-tile" : "iskra-pnl";
      pnl.dataset.slotId = slot.id;
      pnl.dataset.kind = slot.kind;
      pnl.dataset.href = slot.href;
      if (slot.kind === "tile") {
        pnl.dataset.fallback = String(slot.isFallback);
        if (typeof slot.moral === "number") {
          pnl.dataset.moral = String(slot.moral);
        }
      }
      pnl.setAttribute("role", "button");
      pnl.setAttribute("tabindex", "-1");
      pnl.setAttribute(
        "aria-label",
        slot.kind === "route"
          ? `${slot.title} — ${slot.subtitle}`
          : slot.vulgo
            ? `${slot.title} — ${slot.vulgo}`
            : slot.title
      );

      pnl.addEventListener("click", (e) => {
        if (hasDraggedRef.current) {
          e.preventDefault();
          e.stopPropagation();
          return;
        }
        if (pnl.classList.contains("bk")) {
          e.preventDefault();
          e.stopPropagation();
          return;
        }
        handleNavigate(slot.href);
      });

      const isTile = slot.kind === "tile";
      const cardW = isTile ? TILE_CARD_WIDTH : ROUTE_CARD_WIDTH;
      const cardH = isTile ? TILE_CARD_HEIGHT : ROUTE_CARD_HEIGHT;
      const strips = isTile ? TILE_STRIPS : ROUTE_STRIPS;
      const stripW = cardW / strips;
      const stripAngleDeg = (stripW / RING_RADIUS) * (180 / Math.PI);
      const routeTexture =
        slot.kind === "route" ? buildRouteCardDataUri(slot) : null;

      for (let s = 0; s < strips; s++) {
        const st = document.createElement("div");
        st.className = isTile ? "iskra-st iskra-st-tile" : "iskra-st";
        if (s === 0) st.dataset.edge = "start";
        if (s === strips - 1) st.dataset.edge = "end";

        const stripPhi = phi + (s - (strips - 1) / 2) * stripAngleDeg;
        st.style.left = `${(-stripW / 2).toFixed(2)}px`;
        st.style.top = `${(-cardH / 2).toFixed(2)}px`;
        st.style.width = `${(stripW + 1.1).toFixed(2)}px`;
        st.style.height = `${cardH}px`;
        st.style.transform = `rotateY(${stripPhi.toFixed(2)}deg) translateZ(${RING_RADIUS}px)`;

        if (isTile) {
          const img = document.createElement("img");
          img.src = slot.imageUrl;
          img.alt = "";
          img.decoding = "async";
          img.draggable = false;
          img.className = "iskra-tile-img";
          img.style.width = `${cardW}px`;
          img.style.height = `${cardH}px`;
          img.style.transform = `translateX(${(-s * stripW).toFixed(2)}px)`;
          st.appendChild(img);
        } else if (routeTexture) {
          st.style.backgroundImage = routeTexture;
          st.style.backgroundSize = `${cardW}px ${cardH}px`;
          st.style.backgroundPosition = `${(-s * stripW).toFixed(2)}px 0px`;
        }

        pnl.appendChild(st);
      }

      spinEl.appendChild(pnl);
      panelEntries.push({ el: pnl, phi });
    });

    const applyTransform = () => {
      const currentAngle = angleRef.current;
      spinEl.style.transform = `rotateY(${currentAngle.toFixed(2)}deg)`;
      for (let i = 0; i < panelEntries.length; i++) {
        const entry = panelEntries[i];
        const isBack =
          Math.cos(((entry.phi + currentAngle) * Math.PI) / 180) < 0.02;
        entry.el.classList.toggle("bk", isBack);
      }
    };

    applyTransformRef.current = applyTransform;
    applyTransform();

    let lastTime = performance.now();
    let rafId = 0;

    const tick = (now: number) => {
      const dt = Math.min(Math.max(0, (now - lastTime) / 1000), 0.05);
      lastTime = now;

      if (!isDraggingRef.current) {
        if (Math.abs(velocityRef.current) > INERTIA_STOP_EPSILON) {
          angleRef.current += velocityRef.current;
          velocityRef.current *= INERTIA_FRICTION;
        } else {
          velocityRef.current = 0;
          if (!isHoveringRef.current) {
            angleRef.current += (360 / RING_SECONDS) * dt;
          }
        }
      }

      applyTransform();
      rafId = window.requestAnimationFrame(tick);
    };

    rafId = window.requestAnimationFrame(tick);

    const handleWindowPointerEnd = () => {
      isDraggingRef.current = false;
      capturedPointerIdRef.current = null;
    };

    window.addEventListener("pointerup", handleWindowPointerEnd);
    window.addEventListener("pointercancel", handleWindowPointerEnd);

    return () => {
      window.cancelAnimationFrame(rafId);
      window.removeEventListener("pointerup", handleWindowPointerEnd);
      window.removeEventListener("pointercancel", handleWindowPointerEnd);
      applyTransformRef.current = null;
      spinEl.replaceChildren();
    };
  }, [resolvedTiles, router]);

  const handlePointerDown = React.useCallback(
    (e: React.PointerEvent<HTMLDivElement>) => {
      if (e.pointerType === "mouse" && e.button !== 0) return;
      startXRef.current = e.clientX;
      lastXRef.current = e.clientX;
      isDraggingRef.current = true;
      hasDraggedRef.current = false;
      velocityRef.current = 0;
      capturedPointerIdRef.current = null;
    },
    []
  );

  const handlePointerMove = React.useCallback(
    (e: React.PointerEvent<HTMLDivElement>) => {
      if (!isDraggingRef.current) return;

      const dx = e.clientX - lastXRef.current;
      lastXRef.current = e.clientX;

      if (Math.abs(e.clientX - startXRef.current) > DRAG_THRESHOLD_PX) {
        if (!hasDraggedRef.current) {
          hasDraggedRef.current = true;
          if (
            capturedPointerIdRef.current === null &&
            typeof e.currentTarget.setPointerCapture === "function"
          ) {
            try {
              e.currentTarget.setPointerCapture(e.pointerId);
              capturedPointerIdRef.current = e.pointerId;
            } catch {
              // Ignora em eventos sintéticos sem pointerId ativo
            }
          }
        }
      }

      const delta = dx * DRAG_SENSITIVITY;
      angleRef.current += delta;
      velocityRef.current = delta;
      applyTransformRef.current?.();
    },
    []
  );

  const handlePointerEnd = React.useCallback(
    (e: React.PointerEvent<HTMLDivElement>) => {
      if (
        capturedPointerIdRef.current !== null &&
        typeof e.currentTarget.releasePointerCapture === "function"
      ) {
        try {
          e.currentTarget.releasePointerCapture(capturedPointerIdRef.current);
        } catch {
          // Ignora se o ponteiro já foi liberado
        }
      }
      capturedPointerIdRef.current = null;
      isDraggingRef.current = false;
    },
    []
  );

  const handlePointerEnter = React.useCallback(
    (e: React.PointerEvent<HTMLDivElement>) => {
      if (e.pointerType === "mouse") {
        isHoveringRef.current = true;
      }
    },
    []
  );

  const handlePointerLeave = React.useCallback(
    (e: React.PointerEvent<HTMLDivElement>) => {
      if (e.pointerType === "mouse") {
        isHoveringRef.current = false;
      }
    },
    []
  );

  const handleSceneClickCapture = React.useCallback(
    (e: React.MouseEvent<HTMLDivElement>) => {
      if (hasDraggedRef.current) {
        e.preventDefault();
        e.stopPropagation();
      }
    },
    []
  );

  const handleImpulsePrev = React.useCallback(() => {
    velocityRef.current -= STEP_IMPULSE;
  }, []);

  const handleImpulseNext = React.useCallback(() => {
    velocityRef.current += STEP_IMPULSE;
  }, []);

  const newsreaderStyle: React.CSSProperties = {
    fontFamily:
      'var(--font-newsreader), var(--font-instrument-serif), Georgia, "Times New Roman", serif',
  };

  return (
    <section
      aria-label="Apresentação RUÍDO"
      className={cn(
        "relative w-full overflow-x-clip border-b border-white/10 bg-[#0c0c0c] pt-7 pb-8 text-[#f4f1ea] md:pt-12 md:pb-12",
        className
      )}
    >
      {/* CSS dedicado preservando transform-style: preserve-3d em toda a hierarquia da cena */}
      <style>{`
        .iskra-scene {
          position: relative;
          width: 100%;
          perspective: 1150px;
          perspective-origin: 50% 48%;
          transform-style: preserve-3d;
          pointer-events: auto;
          touch-action: pan-y;
          user-select: none;
          -webkit-user-select: none;
        }
        .iskra-world {
          position: absolute;
          left: 50%;
          top: 50%;
          width: 0;
          height: 0;
          transform-style: preserve-3d;
          will-change: transform;
        }
        .iskra-center-art {
          position: absolute;
          left: 0;
          top: 0;
          width: 244px;
          height: 366px;
          transform: translate(-50%, -50%) translateZ(0px);
          border-radius: 9999px 9999px 0 0;
          border: 1px solid #222222;
          background: #0b0b0b;
          overflow: hidden;
          pointer-events: none;
        }
        .iskra-ringwrap {
          position: absolute;
          left: 0;
          top: 14px;
          width: 0;
          height: 0;
          transform-style: preserve-3d;
        }
        .iskra-orb {
          position: absolute;
          left: 0;
          top: 0;
          width: 0;
          height: 0;
          transform-style: preserve-3d;
          transform: rotateX(${TILT_X_DEG}deg) rotateZ(${TILT_Z_DEG}deg);
        }
        .iskra-spin {
          position: absolute;
          left: 0;
          top: 0;
          width: 0;
          height: 0;
          transform-style: preserve-3d;
          will-change: transform;
        }
        .iskra-pnl {
          position: absolute;
          left: 0;
          top: 0;
          width: 0;
          height: 0;
          transform-style: preserve-3d;
          cursor: pointer;
        }
        .iskra-pnl.bk,
        .iskra-pnl.bk .iskra-st {
          pointer-events: none;
          cursor: default;
        }
        .iskra-st {
          position: absolute;
          backface-visibility: visible;
          background-repeat: no-repeat;
          overflow: hidden;
          transition: opacity 200ms linear, filter 200ms linear;
        }
        .iskra-st-tile {
          background-color: #141414;
          border-top: 1px solid rgba(255, 255, 255, 0.14);
          border-bottom: 1px solid rgba(255, 255, 255, 0.14);
        }
        .iskra-st-tile[data-edge="start"] {
          border-left: 1px solid rgba(255, 255, 255, 0.14);
        }
        .iskra-st-tile[data-edge="end"] {
          border-right: 1px solid rgba(255, 255, 255, 0.14);
        }
        .iskra-tile-img {
          display: block;
          max-width: none;
          object-fit: cover;
          pointer-events: none;
          user-select: none;
        }
        .iskra-pnl.bk .iskra-st {
          background-image: none !important;
          background-color: rgba(14, 14, 14, 0.78);
          border-top: 1px solid rgba(255, 255, 255, 0.08);
          border-bottom: 1px solid rgba(255, 255, 255, 0.08);
          opacity: 0.45;
        }
        .iskra-pnl.bk .iskra-st[data-edge="start"] {
          border-left: 1px solid rgba(255, 255, 255, 0.08);
        }
        .iskra-pnl.bk .iskra-st[data-edge="end"] {
          border-right: 1px solid rgba(255, 255, 255, 0.08);
        }
        .iskra-pnl.bk .iskra-tile-img {
          opacity: 0.22;
          filter: brightness(0.45);
        }
        @keyframes ruidoWaveDriftA {
          0%, 100% {
            transform: translate3d(0px, 0px, 0px) scale(1);
          }
          50% {
            transform: translate3d(3px, -4px, 0px) scale(1.03);
          }
        }
        @keyframes ruidoWaveDriftB {
          0%, 100% {
            transform: translate3d(0px, 0px, 0px) scale(1);
          }
          50% {
            transform: translate3d(-4px, 3px, 0px) scale(1.035);
          }
        }
        .ruido-wave-group-a {
          transform-origin: 96px 146px;
          animation: ruidoWaveDriftA 18s ease-in-out infinite;
        }
        .ruido-wave-group-b {
          transform-origin: 152px 218px;
          animation: ruidoWaveDriftB 22s ease-in-out infinite;
        }
        @media (prefers-reduced-motion: reduce) {
          .ruido-wave-group-a,
          .ruido-wave-group-b {
            animation: none;
          }
        }
      `}</style>

      {/* Abertura editorial centralizada mantendo a órbita protagonista na primeira dobra */}
      <div className="relative z-20 mx-auto flex max-w-2xl flex-col items-center px-5 text-center md:px-8">
        <p className="mb-2.5 font-mono text-[10px] uppercase tracking-[0.24em] text-[#ff4d2e] md:text-[11px]">
          {HERO_COPY.kicker}
        </p>

        <h1
          style={newsreaderStyle}
          className="text-[32px] font-normal leading-[1.06] tracking-[-0.025em] text-[#f4f1ea] sm:text-[46px] md:text-[62px]"
        >
          <span className="block">{HERO_COPY.titleLine1}</span>
          <span className="block italic text-white">{HERO_COPY.titleLine2}</span>
        </h1>

        <p className="mt-3 max-w-lg text-xs leading-relaxed text-[#f4f1ea]/85 sm:text-sm md:text-[15px]">
          {HERO_COPY.subtitle}
        </p>
      </div>

      {/* Links acessíveis / SEO das rotas e das obras reais destacadas na órbita */}
      <ul className="sr-only" aria-label="Atalhos da órbita RUÍDO">
        {ROUTE_CARDS.map((card) => (
          <li key={card.id}>
            <Link href={card.href}>
              <span>{card.title}</span> — <span>{card.subtitle}</span>
            </Link>
          </li>
        ))}
        {resolvedTiles
          .filter((tile) => !tile.isFallback)
          .map((tile) => (
            <li key={tile.id}>
              <Link href={tile.href}>
                <span>{tile.title}</span>
                {tile.vulgo ? ` — ${tile.vulgo}` : ""}
              </Link>
            </li>
          ))}
      </ul>

      {/* Cena 3D protagonista (Desktop + Mobile): arraste com inércia + pausa no hover */}
      <div
        ref={sceneContainerRef}
        data-testid="orbit-hero-scene"
        onPointerDown={handlePointerDown}
        onPointerMove={handlePointerMove}
        onPointerUp={handlePointerEnd}
        onPointerCancel={handlePointerEnd}
        onPointerEnter={handlePointerEnter}
        onPointerLeave={handlePointerLeave}
        onClickCapture={handleSceneClickCapture}
        onDragStart={(e) => e.preventDefault()}
        className="iskra-scene pointer-events-auto mx-auto mt-3 h-[310px] max-w-6xl cursor-grab touch-pan-y select-none active:cursor-grabbing sm:h-[360px] md:mt-5 md:h-[450px]"
      >
        {/* Halo sutil de fundo */}
        <div
          aria-hidden="true"
          className="pointer-events-none absolute top-1/2 left-1/2 h-[280px] w-[300px] -translate-x-1/2 -translate-y-1/2 rounded-full opacity-35 blur-3xl md:h-[400px] md:w-[540px]"
          style={{
            background:
              "radial-gradient(circle, rgba(255,77,46,0.22) 0%, rgba(255,255,255,0.04) 48%, rgba(12,12,12,0) 74%)",
          }}
        />

        <div ref={worldRef} className="iskra-world">
          {/* Portal central 2:3 em arco vertical — Interferência de ondas (SVG puro + CSS) */}
          <div className="iskra-center-art relative overflow-hidden rounded-t-full border border-[#222222] bg-[#0b0b0b]">
            <svg
              viewBox="0 0 244 366"
              fill="none"
              xmlns="http://www.w3.org/2000/svg"
              role="img"
              aria-label={heroImageAlt}
              data-testid="ruido-hero-interference-portal"
              className="block h-full w-full"
            >
              <defs>
                <radialGradient
                  id="ruidoPortalAtmosphere"
                  cx="50%"
                  cy="44%"
                  r="64%"
                >
                  <stop offset="0%" stopColor="#19191d" stopOpacity="0.92" />
                  <stop offset="52%" stopColor="#101013" stopOpacity="0.96" />
                  <stop offset="100%" stopColor="#09090b" stopOpacity="1" />
                </radialGradient>
                <radialGradient
                  id="ruidoFocalGlow"
                  cx="50%"
                  cy="50%"
                  r="50%"
                >
                  <stop offset="0%" stopColor="#ff4d2e" stopOpacity="0.22" />
                  <stop offset="100%" stopColor="#ff4d2e" stopOpacity="0" />
                </radialGradient>
              </defs>

              <rect width="244" height="366" fill="url(#ruidoPortalAtmosphere)" />

              {/* Brilho focal muito discreto no ponto de interferência */}
              <circle cx="124" cy="182" r="96" fill="url(#ruidoFocalGlow)" />

              {/* Conjunto de ondas A — centro deslocado superior esquerdo */}
              <g className="ruido-wave-group-a">
                {[14, 28, 42, 56, 70, 84, 98, 112, 126, 140, 154, 168, 182, 196, 210, 224].map(
                  (r, idx) => (
                    <circle
                      key={`wave-a-${r}`}
                      cx="96"
                      cy="146"
                      r={r}
                      stroke="#f4f1ea"
                      strokeWidth={idx < 3 ? "0.95" : "0.75"}
                      strokeOpacity={Math.max(0.06, 0.24 - idx * 0.011)}
                    />
                  )
                )}
                <circle cx="96" cy="146" r="2.2" fill="#f4f1ea" fillOpacity="0.55" />
              </g>

              {/* Conjunto de ondas B — centro deslocado inferior direito (padrão moiré) */}
              <g className="ruido-wave-group-b">
                {[14, 28, 42, 56, 70, 84, 98, 112, 126, 140, 154, 168, 182, 196, 210, 224].map(
                  (r, idx) => (
                    <circle
                      key={`wave-b-${r}`}
                      cx="152"
                      cy="218"
                      r={r}
                      stroke={idx < 2 ? "#ff4d2e" : "#d4d4d8"}
                      strokeWidth={idx < 2 ? "1" : "0.75"}
                      strokeOpacity={
                        idx < 2
                          ? 0.42 - idx * 0.12
                          : Math.max(0.055, 0.22 - idx * 0.01)
                      }
                    />
                  )
                )}
                <circle cx="152" cy="218" r="2.6" fill="#ff4d2e" fillOpacity="0.88" />
              </g>

              {/* Assinatura extremamente sutil integrada ao padrão de ondas */}
              <text
                x="122"
                y="334"
                textAnchor="middle"
                fill="#f4f1ea"
                fillOpacity="0.16"
                style={{
                  fontFamily: "var(--font-ibm-mono), ui-monospace, monospace",
                  fontSize: "10px",
                  letterSpacing: "0.42em",
                }}
              >
                RUÍDO
              </text>
            </svg>
            <div
              aria-hidden="true"
              className="pointer-events-none absolute inset-0 bg-gradient-to-t from-[#0b0b0b]/70 via-transparent to-transparent"
            />
          </div>

          {/* Anel 3D inclinado em perspectiva com 3 rotas + Top 3 obras */}
          <div className="iskra-ringwrap">
            <div className="iskra-orb">
              <div ref={spinRef} className="iskra-spin" />
            </div>
          </div>
        </div>
      </div>

      {/* Controles discretos para impulsionar a órbita para trás ou para frente */}
      <div
        className="relative z-20 mt-1 flex items-center justify-center gap-3 md:mt-2"
        aria-label="Controles da órbita"
      >
        <button
          type="button"
          onClick={handleImpulsePrev}
          aria-label="Girar órbita para trás"
          className="inline-flex h-9 w-9 items-center justify-center rounded-full border border-white/10 bg-white/[0.02] text-white/35 transition hover:border-white/25 hover:text-white focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-[#ff4d2e]"
        >
          <ChevronLeft className="h-4 w-4" aria-hidden="true" />
        </button>
        <button
          type="button"
          onClick={handleImpulseNext}
          aria-label="Girar órbita para frente"
          className="inline-flex h-9 w-9 items-center justify-center rounded-full border border-white/10 bg-white/[0.02] text-white/35 transition hover:border-white/25 hover:text-white focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-[#ff4d2e]"
        >
          <ChevronRight className="h-4 w-4" aria-hidden="true" />
        </button>
      </div>
    </section>
  );
}
