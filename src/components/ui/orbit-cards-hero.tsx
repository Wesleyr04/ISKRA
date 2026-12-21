"use client";

import * as React from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { ArrowRight, ChevronLeft, ChevronRight } from "lucide-react";
import { cn } from "@/lib/utils";

export interface OrbitHeroProps {
  /** URLs de capas reais das obras vindas do Supabase (preenchem os slots de miniatura do anel). */
  artworks?: readonly string[];
  /** Obra central exibida no eixo do anel 3D. */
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
  readonly imageUrl: string;
  readonly href: string;
}

type OrbitSlot = OrbitRouteCard | OrbitTileCard;

const HERO_COPY = {
  kicker: "Arquivo vivo · Edição atual",
  titleLine1: "Arte que circula",
  titleLine2: "na rua e na tela.",
  subtitle:
    "Obras físicas, digitais, registros em vídeo e artistas independentes —\nconectados por vulgo, PIN e QR Codes.",
  primaryCtaLabel: "Explorar obras",
  primaryCtaHref: "/obras",
  secondaryCtaLabel: "Abrir mapa",
  secondaryCtaHref: "/dominio",
} as const;

const ROUTE_CARDS: readonly OrbitRouteCard[] = [
  {
    kind: "route",
    id: "obras",
    title: "Obras",
    subtitle: "Acervo vivo",
    href: "/obras",
    iconSvgPath:
      '<polygon points="12 2 2 7 12 12 22 7 12 2"/><polyline points="2 17 12 22 22 17"/><polyline points="2 12 12 17 22 12"/>',
  },
  {
    kind: "route",
    id: "prints",
    title: "Prints",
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
  {
    kind: "route",
    id: "diario",
    title: "Diário",
    subtitle: "Vídeos e notas",
    href: "#diario",
    iconSvgPath:
      '<path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="8" y1="13" x2="16" y2="13"/><line x1="8" y1="17" x2="13" y2="17"/>',
  },
] as const;

const FALLBACK_ARTWORK_TILES: readonly string[] = [
  "/artworks/obra-02.jpg",
  "/artworks/obra-03.jpg",
  "/artworks/obra-04.jpg",
  "/artworks/obra-05.jpg",
] as const;

// Parâmetros geométricos e físicos do cilindro 3D curvo em tiras verticais
const RING_SECONDS = 32;
const RING_RADIUS = 305;
const ROUTE_CARD_WIDTH = 178;
const ROUTE_CARD_HEIGHT = 86;
const TILE_CARD_WIDTH = 112;
const TILE_CARD_HEIGHT = 136;
const ROUTE_STRIPS = 11;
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
  const svg = [
    `<svg xmlns="http://www.w3.org/2000/svg" width="${ROUTE_CARD_WIDTH}" height="${ROUTE_CARD_HEIGHT}" viewBox="0 0 ${ROUTE_CARD_WIDTH} ${ROUTE_CARD_HEIGHT}">`,
    `<rect x="0.5" y="0.5" width="${ROUTE_CARD_WIDTH - 1}" height="${ROUTE_CARD_HEIGHT - 1}" fill="rgba(20,20,20,0.9)" stroke="rgba(255,255,255,0.14)" stroke-width="1"/>`,
    `<rect x="14" y="25" width="36" height="36" fill="rgba(255,255,255,0.04)" stroke="rgba(255,255,255,0.1)" stroke-width="1"/>`,
    `<g transform="translate(22,33) scale(0.833)" fill="none" stroke="#ff4d2e" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">${card.iconSvgPath}</g>`,
    `<text x="62" y="40" fill="#f4f1ea" font-family="system-ui, -apple-system, BlinkMacSystemFont, sans-serif" font-size="15" font-weight="500" letter-spacing="-0.2">${title}</text>`,
    `<text x="62" y="59" fill="rgba(244,241,234,0.58)" font-family="ui-monospace, SFMono-Regular, Menlo, monospace" font-size="10.5" letter-spacing="0.3">${subtitle}</text>`,
    `</svg>`,
  ].join("");
  return `url("data:image/svg+xml;charset=utf-8,${encodeURIComponent(svg)}")`;
}

function resolveOrbitSlots(artworks?: readonly string[]): OrbitSlot[] {
  const validRemote = (artworks ?? []).filter(isSafeImageSrc);
  const tilePool: string[] = [];

  for (let i = 0; i < 4; i++) {
    const candidate =
      validRemote[i] ??
      validRemote[i % Math.max(1, validRemote.length)] ??
      FALLBACK_ARTWORK_TILES[i % FALLBACK_ARTWORK_TILES.length];
    tilePool.push(candidate);
  }

  // Intercala 4 rotas clicáveis e 4 miniaturas de obras reais (8 painéis a cada 45°)
  const slots: OrbitSlot[] = [];
  for (let i = 0; i < ROUTE_CARDS.length; i++) {
    slots.push(ROUTE_CARDS[i]);
    slots.push({
      kind: "tile",
      id: `tile-${i}`,
      imageUrl: tilePool[i],
      href: "/obras",
    });
  }
  return slots;
}

/**
 * OrbitHero — Hero editorial do ISKRA com cena 3D cilíndrica interativa no desktop e no mobile:
 * - arraste horizontal por Pointer Events com inércia (`touch-action: pan-y` preservando scroll vertical);
 * - pausa suave ao passar o mouse no desktop;
 * - controles discretos de avançar/voltar;
 * - proteção contra clique acidental durante arraste;
 * - montagem em `useEffect` com zero Hydration Mismatch.
 */
export function OrbitHero({
  artworks,
  heroImageSrc = "/artworks/obra-01.jpg",
  heroImageAlt = "Obra editorial em alto contraste do acervo ISKRA",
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

  // Chave estável de URLs para remontar os tiles apenas se a lista mudar
  const artworksKey = (artworks ?? []).join("|");
  const safeHeroSrc = isSafeImageSrc(heroImageSrc)
    ? heroImageSrc
    : "/artworks/obra-01.jpg";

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
        ? Math.max(0.46, Math.min(0.68, (width - 16) / 700))
        : Math.max(0.72, Math.min(1, (width - 32) / 860));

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

  // Monta os painéis curvos em tiras dentro de `spinRef` (vazio no SSR) e executa física via rAF
  React.useEffect(() => {
    const spinEl = spinRef.current;
    if (!spinEl) return;

    const slots = resolveOrbitSlots(
      artworksKey ? artworksKey.split("|") : undefined
    );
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
      pnl.setAttribute("role", "button");
      pnl.setAttribute("tabindex", "-1");
      pnl.setAttribute(
        "aria-label",
        slot.kind === "route"
          ? `${slot.title} — ${slot.subtitle}`
          : "Obra do acervo ISKRA"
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
  }, [artworksKey, router]);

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

  const subtitleLines = HERO_COPY.subtitle.split("\n");

  return (
    <section
      aria-label="Apresentação ISKRA"
      className={cn(
        "relative w-full bg-[#0c0c0c] pt-10 pb-6 text-[#f4f1ea] md:pt-16 md:pb-10",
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
          height: 348px;
          transform: translate(-50%, -50%) translateZ(0px);
          border-radius: 122px 122px 2px 2px;
          border: 1px solid rgba(255, 255, 255, 0.14);
          background: #141414;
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
      `}</style>

      {/* Bloco tipográfico editorial nativo e legível em mobile e desktop */}
      <div className="relative z-20 mx-auto flex max-w-3xl flex-col items-start px-5 text-left md:items-center md:px-8 md:text-center">
        <p className="mb-3.5 font-mono text-[11px] uppercase tracking-[0.25em] text-[#ff4d2e]">
          {HERO_COPY.kicker}
        </p>

        <h1
          style={newsreaderStyle}
          className="text-[42px] font-normal leading-[1.05] tracking-[-0.025em] text-[#f4f1ea] sm:text-[56px] md:text-[74px]"
        >
          <span className="block">{HERO_COPY.titleLine1}</span>
          <span className="block italic text-white">{HERO_COPY.titleLine2}</span>
        </h1>

        <p className="mt-4 max-w-xl text-base leading-relaxed text-[#f4f1ea]/55 md:mt-5 md:text-[16px]">
          <span className="md:hidden">{subtitleLines.join(" ")}</span>
          <span className="hidden md:inline">
            {subtitleLines.map((line, i) => (
              <React.Fragment key={i}>
                {i > 0 ? <br /> : null}
                {line}
              </React.Fragment>
            ))}
          </span>
        </p>

        <div className="mt-7 flex flex-wrap items-center gap-3 md:mt-8 md:justify-center md:gap-4">
          <Link
            href={HERO_COPY.primaryCtaHref}
            className="inline-flex items-center gap-2 bg-white px-5 py-3 text-xs font-medium uppercase tracking-widest text-[#0c0c0c] transition hover:bg-[#ff4d2e] hover:text-white md:px-6"
          >
            <span>{HERO_COPY.primaryCtaLabel}</span>
            <ArrowRight className="h-3.5 w-3.5" aria-hidden="true" />
          </Link>
          <Link
            href={HERO_COPY.secondaryCtaHref}
            className="inline-flex items-center gap-2 border border-white/20 bg-white/[0.02] px-5 py-3 text-xs font-medium uppercase tracking-widest text-[#f4f1ea] transition hover:border-white md:px-6"
          >
            <span>{HERO_COPY.secondaryCtaLabel}</span>
          </Link>
        </div>
      </div>

      {/* Links acessíveis / SEO das 4 rotas reais da órbita */}
      <ul className="sr-only" aria-label="Atalhos da órbita ISKRA">
        {ROUTE_CARDS.map((card) => (
          <li key={card.id}>
            <Link href={card.href}>
              <span>{card.title}</span> — <span>{card.subtitle}</span>
            </Link>
          </li>
        ))}
      </ul>

      {/* Cena 3D interativa (Desktop + Mobile): arraste com inércia + pausa no hover */}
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
        className="iskra-scene pointer-events-auto mx-auto mt-6 h-[350px] max-w-6xl cursor-grab touch-pan-y select-none active:cursor-grabbing sm:h-[380px] md:mt-8 md:h-[470px]"
      >
        {/* Halo sutil de fundo */}
        <div
          aria-hidden="true"
          className="pointer-events-none absolute top-1/2 left-1/2 h-[300px] w-[320px] -translate-x-1/2 -translate-y-1/2 rounded-full opacity-35 blur-3xl md:h-[420px] md:w-[560px]"
          style={{
            background:
              "radial-gradient(circle, rgba(255,77,46,0.22) 0%, rgba(255,255,255,0.04) 48%, rgba(12,12,12,0) 74%)",
          }}
        />

        <div ref={worldRef} className="iskra-world">
          {/* Obra central no eixo Z = 0 */}
          <div className="iskra-center-art">
            {/* eslint-disable-next-line @next/next/no-img-element */}
            <img
              src={safeHeroSrc}
              alt={heroImageAlt}
              draggable={false}
              className="artwork-surface h-full w-full object-cover object-center"
            />
            <div
              aria-hidden="true"
              className="absolute inset-x-0 bottom-0 h-24"
              style={{
                background:
                  "linear-gradient(to top, #0c0c0c 0%, rgba(12,12,12,0.58) 52%, rgba(12,12,12,0) 100%)",
              }}
            />
          </div>

          {/* Anel 3D inclinado em perspectiva com física de arraste e inércia */}
          <div className="iskra-ringwrap">
            <div className="iskra-orb">
              <div ref={spinRef} className="iskra-spin" />
            </div>
          </div>
        </div>
      </div>

      {/* Controles discretos para impulsionar a órbita para trás ou para frente */}
      <div
        className="relative z-20 mt-2 flex items-center justify-center gap-3"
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
