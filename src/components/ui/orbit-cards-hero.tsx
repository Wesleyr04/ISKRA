"use client";

import * as React from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { ArrowRight } from "lucide-react";
import { cn } from "@/lib/utils";

export interface OrbitCardItem {
  readonly id: string;
  readonly title: string;
  readonly subtitle: string;
  readonly href: string;
  readonly iconSvgPath: string;
}

export interface OrbitHeroProps {
  /** Pintura/obra central em alto contraste integrada ao fundo #0c0c0c. */
  heroImageSrc?: string;
  heroImageAlt?: string;
  className?: string;
}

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
  leftCardTitle: "Do asfalto para o arquivo.",
  leftCardSubtitle: "Escaneie e registre presença.",
  rightCardTitle: "Prints disponíveis.",
  rightCardSubtitle: "Obras físicas e digitais em formato impresso.",
  rightCardHref: "/prints",
} as const;

const ORBIT_CARDS: readonly OrbitCardItem[] = [
  {
    id: "obras",
    title: "Obras",
    subtitle: "Acervo vivo",
    href: "/obras",
    iconSvgPath:
      '<polygon points="12 2 2 7 12 12 22 7 12 2"/><polyline points="2 17 12 22 22 17"/><polyline points="2 12 12 17 22 12"/>',
  },
  {
    id: "prints",
    title: "Prints",
    subtitle: "Edições impressas",
    href: "/prints",
    iconSvgPath:
      '<rect x="3" y="3" width="18" height="18" rx="1"/><rect x="7" y="7" width="10" height="10"/>',
  },
  {
    id: "dominio",
    title: "Domínio",
    subtitle: "Mapa mensal",
    href: "/dominio",
    iconSvgPath:
      '<path d="M20 10c0 6-8 12-8 12s-8-6-8-12a8 8 0 0 1 16 0Z"/><circle cx="12" cy="10" r="3"/>',
  },
  {
    id: "diario",
    title: "Diário",
    subtitle: "Vídeos e notas",
    href: "/explorar",
    iconSvgPath:
      '<path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="8" y1="13" x2="16" y2="13"/><line x1="8" y1="17" x2="13" y2="17"/>',
  },
  {
    id: "vulgo",
    title: "Vulgo",
    subtitle: "Sem login",
    href: "/enviar",
    iconSvgPath:
      '<circle cx="7.5" cy="15.5" r="5.5"/><path d="m21 2-9.6 9.6"/><path d="m15.5 7.5 3 3L22 7l-3-3"/>',
  },
  {
    id: "qrcode",
    title: "QR Code",
    subtitle: "Rua + Digital",
    href: "/obras",
    iconSvgPath:
      '<rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/><path d="M14 14h3v3h-3z"/><path d="M19 19h2v2h-2z"/><path d="M19 14h2v2h-2z"/>',
  },
] as const;

// Geometria original do palco 1440x981 + cilindro 3D curvo em tiras verticais
const STAGE_WIDTH = 1440;
const STAGE_HEIGHT = 981;
const RING_RADIUS = 335; // Raio R do cilindro 3D (folga segura com cardL e cardR)
const CARD_WIDTH = 216;
const CARD_HEIGHT = 96;
const STRIP_COUNT = 12; // Tiras verticais que curvam fisicamente cada painel no cilindro
const STRIP_WIDTH = CARD_WIDTH / STRIP_COUNT;
const STRIP_ANGLE_DEG = (STRIP_WIDTH / RING_RADIUS) * (180 / Math.PI);
const RING_TILT_X_DEG = 15.7;
const RING_TILT_Z_DEG = -2.8;
const ROTATION_SPEED_DEG_PER_SEC = 10.5;

const EMPTY_SUBSCRIBE = () => () => {};

function escapeSvgText(text: string): string {
  return text
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;");
}

/**
 * Gera uma textura SVG vetorial nítida para ser fatiada nas tiras verticais do cilindro 3D,
 * permitindo curvatura real de bordas, ícone e tipografia a 60 FPS sem duplicar texto no DOM.
 */
function buildOrbitCardFaceDataUri(card: OrbitCardItem): string {
  const title = escapeSvgText(card.title);
  const subtitle = escapeSvgText(card.subtitle);
  const svg = [
    `<svg xmlns="http://www.w3.org/2000/svg" width="${CARD_WIDTH}" height="${CARD_HEIGHT}" viewBox="0 0 ${CARD_WIDTH} ${CARD_HEIGHT}">`,
    `<rect x="0.5" y="0.5" width="${CARD_WIDTH - 1}" height="${CARD_HEIGHT - 1}" fill="rgba(20,20,20,0.85)" stroke="rgba(255,255,255,0.12)" stroke-width="1"/>`,
    `<rect x="16" y="28" width="40" height="40" fill="rgba(255,255,255,0.04)" stroke="rgba(255,255,255,0.10)" stroke-width="1"/>`,
    `<g transform="translate(26,38) scale(0.833)" fill="none" stroke="#ff4d2e" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">${card.iconSvgPath}</g>`,
    `<text x="70" y="45" fill="#f4f1ea" font-family="system-ui, -apple-system, BlinkMacSystemFont, sans-serif" font-size="16" font-weight="500" letter-spacing="-0.2">${title}</text>`,
    `<text x="70" y="66" fill="rgba(244,241,234,0.58)" font-family="ui-monospace, SFMono-Regular, Menlo, monospace" font-size="11" letter-spacing="0.4">${subtitle}</text>`,
    `</svg>`,
  ].join("");
  return `url("data:image/svg+xml;charset=utf-8,${encodeURIComponent(svg)}")`;
}

const CARD_FACE_TEXTURES: readonly string[] = ORBIT_CARDS.map(
  buildOrbitCardFaceDataUri
);

const STRIP_INDICES = Array.from({ length: STRIP_COUNT }, (_, i) => i);

/**
 * OrbitHero — Anel cilíndrico 3D curvo inclinado (rotateX(15.7deg) rotateZ(-2.8deg))
 * com tiras verticais girando continuamente via requestAnimationFrame pela frente e por trás
 * da obra central no desktop, e hero editorial nativo em coluna única no mobile.
 */
export function OrbitHero({
  heroImageSrc = "/artworks/obra-01.jpg",
  heroImageAlt = "Obra editorial em alto contraste do acervo ISKRA",
  className,
}: OrbitHeroProps) {
  const router = useRouter();
  const stageWrapperRef = React.useRef<HTMLDivElement | null>(null);
  const backRingRef = React.useRef<HTMLDivElement | null>(null);
  const frontRingRef = React.useRef<HTMLDivElement | null>(null);
  const backCardRefs = React.useRef<Array<HTMLDivElement | null>>([]);
  const frontCardRefs = React.useRef<Array<HTMLDivElement | null>>([]);
  const pausedRef = React.useRef(false);
  const angleRef = React.useRef(18);

  // Evita Hydration Mismatch no Next.js: órbita 3D monta apenas após hidratação no cliente
  const mounted = React.useSyncExternalStore(
    EMPTY_SUBSCRIBE,
    () => true,
    () => false
  );
  const [scale, setScale] = React.useState(1);

  React.useEffect(() => {
    const el = stageWrapperRef.current;
    if (!el) return;

    const updateScale = () => {
      const width = el.clientWidth;
      if (width > 0) {
        setScale(Math.min(1, width / STAGE_WIDTH));
      }
    };

    updateScale();
    if (typeof ResizeObserver !== "undefined") {
      const observer = new ResizeObserver(updateScale);
      observer.observe(el);
      return () => observer.disconnect();
    }

    window.addEventListener("resize", updateScale);
    return () => window.removeEventListener("resize", updateScale);
  }, []);

  // Loop 3D a 60 FPS atualizando diretamente as matrizes de transformação do cilindro e alternando `.bk`
  React.useEffect(() => {
    if (!mounted || typeof window === "undefined") return;

    const reducedMotion =
      typeof window.matchMedia === "function" &&
      window.matchMedia("(prefers-reduced-motion: reduce)").matches;

    const applyFrame = (deg: number) => {
      const ringTransform = `rotateX(${RING_TILT_X_DEG}deg) rotateZ(${RING_TILT_Z_DEG}deg) rotateY(${deg.toFixed(2)}deg)`;
      if (backRingRef.current) {
        backRingRef.current.style.transform = ringTransform;
      }
      if (frontRingRef.current) {
        frontRingRef.current.style.transform = ringTransform;
      }

      const step = 360 / ORBIT_CARDS.length;
      for (let i = 0; i < ORBIT_CARDS.length; i++) {
        const worldDeg = (((i * step + deg) % 360) + 360) % 360;
        const rad = (worldDeg * Math.PI) / 180;
        // cos(rad) >= 0 => metade frontal (passa NA FRENTE da pintura); < 0 => metade traseira `.bk` (atrás da pintura)
        const zFactor = Math.cos(rad);
        const isBack = zFactor < 0;

        const frontEl = frontCardRefs.current[i];
        const backEl = backCardRefs.current[i];

        if (frontEl) {
          if (isBack) {
            frontEl.style.opacity = "0";
            frontEl.style.pointerEvents = "none";
          } else {
            // Suaviza entrada/saída nas bordas laterais do cilindro mantendo nitidez máxima no centro frontal
            const frontOpacity = Math.min(1, 0.45 + zFactor * 0.85);
            frontEl.style.opacity = frontOpacity.toFixed(2);
            frontEl.style.pointerEvents = "auto";
          }
        }

        if (backEl) {
          if (isBack) {
            const backOpacity = Math.max(0.22, 0.52 + zFactor * 0.28);
            backEl.style.opacity = backOpacity.toFixed(2);
          } else {
            backEl.style.opacity = "0";
          }
        }
      }
    };

    applyFrame(angleRef.current);
    if (reducedMotion) return;

    let rafId = 0;
    let lastTime = performance.now();

    const tick = (now: number) => {
      const dt = Math.min(50, now - lastTime);
      lastTime = now;
      if (!pausedRef.current) {
        angleRef.current =
          (angleRef.current + (dt / 1000) * ROTATION_SPEED_DEG_PER_SEC) % 360;
        applyFrame(angleRef.current);
      }
      rafId = window.requestAnimationFrame(tick);
    };

    rafId = window.requestAnimationFrame(tick);
    return () => window.cancelAnimationFrame(rafId);
  }, [mounted]);

  const newsreaderStyle: React.CSSProperties = {
    fontFamily:
      'var(--font-newsreader), var(--font-instrument-serif), Georgia, "Times New Roman", serif',
  };

  const subtitleLines = HERO_COPY.subtitle.split("\n");
  const cardStepDeg = 360 / ORBIT_CARDS.length;

  return (
    <section
      aria-label="Apresentação ISKRA"
      className={cn("relative w-full bg-[#0c0c0c] text-[#f4f1ea]", className)}
    >
      {/* CSS escopado para preservar a física 3D do cilindro e o estado traseiro `.bk` */}
      <style>{`
        .iskra-orbit-scene {
          perspective: 1100px;
          perspective-origin: 50% 50%;
        }
        .iskra-orbit-ring {
          position: absolute;
          left: 50%;
          top: 50%;
          width: 0;
          height: 0;
          transform-style: preserve-3d;
          will-change: transform;
        }
        .iskra-orbit-card {
          position: absolute;
          left: 0;
          top: 0;
          transform-style: preserve-3d;
          transition: opacity 120ms linear;
        }
        .iskra-orbit-strip {
          position: absolute;
          left: ${(-STRIP_WIDTH / 2).toFixed(2)}px;
          top: ${(-CARD_HEIGHT / 2).toFixed(2)}px;
          width: ${(STRIP_WIDTH + 0.9).toFixed(2)}px;
          height: ${CARD_HEIGHT}px;
          backface-visibility: visible;
          background-repeat: no-repeat;
          background-size: ${CARD_WIDTH}px ${CARD_HEIGHT}px;
          backdrop-filter: blur(12px);
          -webkit-backdrop-filter: blur(12px);
          cursor: pointer;
        }
        .iskra-orbit-card.bk .iskra-orbit-strip {
          background-image: none !important;
          background-color: rgba(14, 14, 14, 0.72);
          border-top: 1px solid rgba(255, 255, 255, 0.08);
          border-bottom: 1px solid rgba(255, 255, 255, 0.08);
          cursor: default;
        }
        .iskra-orbit-card.bk .iskra-orbit-strip[data-edge="start"] {
          border-left: 1px solid rgba(255, 255, 255, 0.08);
        }
        .iskra-orbit-card.bk .iskra-orbit-strip[data-edge="end"] {
          border-right: 1px solid rgba(255, 255, 255, 0.08);
        }
      `}</style>

      {/* MOBILE: Versão editorial nativa em coluna única (sem escalar o palco 1440px) */}
      <div className="block px-5 pt-10 pb-12 md:hidden">
        <p className="mb-3.5 font-mono text-[11px] uppercase tracking-[0.25em] text-[#ff4d2e]">
          {HERO_COPY.kicker}
        </p>

        <h1
          style={newsreaderStyle}
          className="text-[42px] font-normal leading-[1.06] tracking-[-0.02em] text-[#f4f1ea]"
        >
          <span className="block">{HERO_COPY.titleLine1}</span>
          <span className="block italic text-white">{HERO_COPY.titleLine2}</span>
        </h1>

        <p className="mt-5 max-w-md text-base leading-relaxed text-[#f4f1ea]/55">
          {subtitleLines.join(" ")}
        </p>

        <div className="mt-7 flex flex-wrap gap-3">
          <Link
            href={HERO_COPY.primaryCtaHref}
            className="inline-flex items-center gap-2 bg-white px-5 py-3 text-xs font-medium uppercase tracking-widest text-[#0c0c0c] transition hover:bg-[#ff4d2e] hover:text-white"
          >
            <span>{HERO_COPY.primaryCtaLabel}</span>
            <ArrowRight className="h-3.5 w-3.5" aria-hidden="true" />
          </Link>
          <Link
            href={HERO_COPY.secondaryCtaHref}
            className="inline-flex items-center gap-2 border border-white/20 px-5 py-3 text-xs font-medium uppercase tracking-widest text-[#f4f1ea] transition hover:border-white"
          >
            <span>{HERO_COPY.secondaryCtaLabel}</span>
          </Link>
        </div>

        {/* Cards empilhados em coluna única com bom respiro */}
        <div
          data-testid="orbit-hero-mobile-cards"
          className="mt-9 grid grid-cols-1 gap-3"
        >
          <div className="border border-white/[0.12] bg-[#141414] p-5">
            <p className="font-mono text-[10px] uppercase tracking-[0.2em] text-[#ff4d2e]">
              Circulação QR
            </p>
            <p
              style={newsreaderStyle}
              className="mt-2 text-2xl font-normal leading-snug text-[#f4f1ea]"
            >
              {HERO_COPY.leftCardTitle}
            </p>
            <p className="mt-1.5 text-sm leading-relaxed text-[#f4f1ea]/55">
              {HERO_COPY.leftCardSubtitle}
            </p>
          </div>

          <Link
            href={HERO_COPY.rightCardHref}
            className="group block border border-white/[0.12] bg-[#141414] p-5 transition hover:border-[#ff4d2e]/60"
          >
            <div className="flex items-center justify-between gap-2">
              <p className="font-mono text-[10px] uppercase tracking-[0.2em] text-[#ff4d2e]">
                Acervo impresso
              </p>
              <span
                aria-hidden="true"
                className="font-mono text-sm text-[#f4f1ea]/70 transition-transform group-hover:translate-x-0.5 group-hover:text-[#ff4d2e]"
              >
                →
              </span>
            </div>
            <p
              style={newsreaderStyle}
              className="mt-2 text-2xl font-normal leading-snug text-[#f4f1ea] group-hover:text-white"
            >
              {HERO_COPY.rightCardTitle}
            </p>
            <p className="mt-1.5 text-sm leading-relaxed text-[#f4f1ea]/55">
              {HERO_COPY.rightCardSubtitle}
            </p>
          </Link>
        </div>
      </div>

      {/* DESKTOP: Palco 1440x981 intacto com pt-16 externo e anel cilíndrico 3D curvo em tiras verticais */}
      <div className="hidden pt-16 md:block">
        <div
          ref={stageWrapperRef}
          className="relative mx-auto w-full max-w-[1440px] overflow-hidden"
          style={{ height: `${Math.round(STAGE_HEIGHT * scale)}px` }}
        >
          <div
            className="relative origin-top-left"
            style={{
              width: `${STAGE_WIDTH}px`,
              height: `${STAGE_HEIGHT}px`,
              transform: `scale(${scale})`,
            }}
          >
            {/* Halo radial sutil atrás da composição central */}
            <div
              aria-hidden="true"
              className="pointer-events-none absolute top-[390px] left-1/2 h-[500px] w-[720px] -translate-x-1/2 rounded-full opacity-35 blur-3xl"
              style={{
                background:
                  "radial-gradient(circle, rgba(255,77,46,0.22) 0%, rgba(255,255,255,0.04) 45%, rgba(12,12,12,0) 72%)",
              }}
            />

            {/* Bloco Tipográfico Superior Central (sem nav interna duplicada) */}
            <div className="relative z-40 mx-auto flex max-w-[820px] flex-col items-center pt-[24px] text-center">
              <p className="mb-4 font-mono text-[11px] uppercase tracking-[0.26em] text-[#ff4d2e]">
                {HERO_COPY.kicker}
              </p>

              <h1
                style={newsreaderStyle}
                className="text-[76px] font-normal leading-[1.03] tracking-[-0.025em] text-[#f4f1ea]"
              >
                <span className="block">{HERO_COPY.titleLine1}</span>
                <span className="block italic text-white">
                  {HERO_COPY.titleLine2}
                </span>
              </h1>

              <p className="mt-5 text-[16px] leading-[1.6] text-[#f4f1ea]/55">
                {subtitleLines.map((line, i) => (
                  <React.Fragment key={i}>
                    {i > 0 ? <br /> : null}
                    {line}
                  </React.Fragment>
                ))}
              </p>

              <div className="mt-8 flex items-center gap-4">
                <Link
                  href={HERO_COPY.primaryCtaHref}
                  className="inline-flex items-center gap-2 bg-white px-6 py-3 text-xs font-medium uppercase tracking-[0.18em] text-[#0c0c0c] transition hover:bg-[#ff4d2e] hover:text-white"
                >
                  <span>{HERO_COPY.primaryCtaLabel}</span>
                  <ArrowRight className="h-3.5 w-3.5" aria-hidden="true" />
                </Link>
                <Link
                  href={HERO_COPY.secondaryCtaHref}
                  className="inline-flex items-center gap-2 border border-white/20 bg-white/[0.02] px-6 py-3 text-xs font-medium uppercase tracking-[0.18em] text-[#f4f1ea] transition hover:border-white"
                >
                  <span>{HERO_COPY.secondaryCtaLabel}</span>
                </Link>
              </div>
            </div>

            {/* Linhas curvas conectoras SVG com pulso em #ff4d2e */}
            <svg
              aria-hidden="true"
              viewBox={`0 0 ${STAGE_WIDTH} ${STAGE_HEIGHT}`}
              className="pointer-events-none absolute inset-0 z-10 h-full w-full"
              fill="none"
            >
              {/* Curva esquerda: cardL -> órbita */}
              <path
                d="M 264 662 C 324 662, 358 618, 418 648"
                stroke="rgba(255,255,255,0.14)"
                strokeWidth="1.25"
              />
              <path
                d="M 264 662 C 324 662, 358 618, 418 648"
                stroke="#ff4d2e"
                strokeWidth="1.6"
                strokeLinecap="round"
                strokeDasharray="24 220"
                className="motion-reduce:hidden"
              >
                <animate
                  attributeName="stroke-dashoffset"
                  from="244"
                  to="0"
                  dur="4.4s"
                  repeatCount="indefinite"
                />
              </path>

              {/* Curva direita: órbita -> cardR (Prints) */}
              <path
                d="M 1022 648 C 1082 618, 1116 662, 1176 662"
                stroke="rgba(255,255,255,0.14)"
                strokeWidth="1.25"
              />
              <path
                d="M 1022 648 C 1082 618, 1116 662, 1176 662"
                stroke="#ff4d2e"
                strokeWidth="1.6"
                strokeLinecap="round"
                strokeDasharray="24 220"
                className="motion-reduce:hidden"
              >
                <animate
                  attributeName="stroke-dashoffset"
                  from="0"
                  to="244"
                  dur="5.0s"
                  repeatCount="indefinite"
                />
              </path>

              <circle cx="264" cy="662" r="3.5" fill="#ff4d2e" />
              <circle cx="1176" cy="662" r="3.5" fill="#ff4d2e" />
            </svg>

            {/* Card Flutuante Esquerdo */}
            <div className="absolute top-[586px] left-[40px] z-40 w-[224px] border border-white/[0.12] bg-[#141414]/90 p-5 shadow-[0_14px_34px_rgba(0,0,0,0.5)] backdrop-blur-md">
              <div className="mb-2.5 flex items-center gap-2 font-mono text-[10px] uppercase tracking-[0.2em] text-[#ff4d2e]">
                <span className="h-1.5 w-1.5 rounded-full bg-[#ff4d2e]" />
                <span>Circulação QR</span>
              </div>
              <p
                style={newsreaderStyle}
                className="text-[23px] leading-[1.16] text-[#f4f1ea]"
              >
                {HERO_COPY.leftCardTitle}
              </p>
              <p className="mt-2 text-[12px] leading-relaxed text-[#f4f1ea]/55">
                {HERO_COPY.leftCardSubtitle}
              </p>
            </div>

            {/* Card Flutuante Direito — Clicável para /prints */}
            <Link
              href={HERO_COPY.rightCardHref}
              className="group absolute top-[582px] right-[40px] z-40 block w-[224px] border border-white/[0.12] bg-[#141414]/90 p-5 shadow-[0_14px_34px_rgba(0,0,0,0.5)] backdrop-blur-md transition hover:border-[#ff4d2e]/70"
            >
              <div className="mb-2.5 flex items-center justify-between font-mono text-[10px] uppercase tracking-[0.2em] text-[#ff4d2e]">
                <span>Acervo impresso</span>
                <span
                  aria-hidden="true"
                  className="text-xs transition-transform group-hover:translate-x-0.5"
                >
                  →
                </span>
              </div>
              <p
                style={newsreaderStyle}
                className="text-[23px] leading-[1.16] text-[#f4f1ea] group-hover:text-white"
              >
                {HERO_COPY.rightCardTitle}
              </p>
              <p className="mt-2 text-[12px] leading-relaxed text-[#f4f1ea]/55">
                {HERO_COPY.rightCardSubtitle}
              </p>
            </Link>

            {/* Links acessíveis / SEO dos 6 itens da órbita (único nó textual por item no DOM) */}
            <ul className="sr-only" aria-label="Conceitos em órbita ISKRA">
              {ORBIT_CARDS.map((card) => (
                <li key={card.id}>
                  <Link href={card.href}>
                    <span>{card.title}</span> — <span>{card.subtitle}</span>
                  </Link>
                </li>
              ))}
            </ul>

            {/* CAMADA 1 (z-10): Metade TRASEIRA da órbita 3D (classe `.bk` passando POR TRÁS da pintura central) */}
            {mounted ? (
              <div
                aria-hidden="true"
                className="iskra-orbit-scene pointer-events-none absolute top-[430px] left-0 z-10 h-[440px] w-full"
              >
                <div ref={backRingRef} className="iskra-orbit-ring">
                  {ORBIT_CARDS.map((card, cardIdx) => {
                    const baseAngle = cardIdx * cardStepDeg;
                    return (
                      <div
                        key={`back-${card.id}`}
                        ref={(el) => {
                          backCardRefs.current[cardIdx] = el;
                        }}
                        className="iskra-orbit-card bk"
                        style={{ opacity: 0 }}
                      >
                        {STRIP_INDICES.map((s) => {
                          const stripAngle =
                            baseAngle +
                            (s - (STRIP_COUNT - 1) / 2) * STRIP_ANGLE_DEG;
                          return (
                            <div
                              key={s}
                              data-edge={
                                s === 0
                                  ? "start"
                                  : s === STRIP_COUNT - 1
                                    ? "end"
                                    : undefined
                              }
                              className="iskra-orbit-strip"
                              style={{
                                transform: `rotateY(${stripAngle.toFixed(2)}deg) translateZ(${RING_RADIUS}px)`,
                              }}
                            />
                          );
                        })}
                      </div>
                    );
                  })}
                </div>
              </div>
            ) : null}

            {/* CAMADA 2 (z-20): Obra Editorial Central (eixo do cilindro 3D) */}
            <div className="pointer-events-none absolute top-[452px] left-1/2 z-20 h-[438px] w-[306px] -translate-x-1/2 overflow-hidden rounded-t-[153px] border border-white/[0.12] bg-[#141414]">
              {/* eslint-disable-next-line @next/next/no-img-element */}
              <img
                src={heroImageSrc}
                alt={heroImageAlt}
                className="artwork-surface h-full w-full object-cover object-center"
              />
              <div
                aria-hidden="true"
                className="absolute inset-x-0 bottom-0 h-28"
                style={{
                  background:
                    "linear-gradient(to top, #0c0c0c 0%, rgba(12,12,12,0.6) 50%, rgba(12,12,12,0) 100%)",
                }}
              />
            </div>

            {/* CAMADA 3 (z-30): Metade FRONTAL da órbita 3D (painéis curvados em tiras passando NA FRENTE da pintura) */}
            {mounted ? (
              <div
                aria-hidden="true"
                onMouseEnter={() => {
                  pausedRef.current = true;
                }}
                onMouseLeave={() => {
                  pausedRef.current = false;
                }}
                className="iskra-orbit-scene pointer-events-none absolute top-[430px] left-0 z-30 h-[440px] w-full"
              >
                <div ref={frontRingRef} className="iskra-orbit-ring">
                  {ORBIT_CARDS.map((card, cardIdx) => {
                    const baseAngle = cardIdx * cardStepDeg;
                    const faceTexture = CARD_FACE_TEXTURES[cardIdx];
                    return (
                      <div
                        key={`front-${card.id}`}
                        ref={(el) => {
                          frontCardRefs.current[cardIdx] = el;
                        }}
                        className="iskra-orbit-card"
                        style={{ opacity: 0 }}
                        onClick={() => router.push(card.href)}
                      >
                        {STRIP_INDICES.map((s) => {
                          const stripAngle =
                            baseAngle +
                            (s - (STRIP_COUNT - 1) / 2) * STRIP_ANGLE_DEG;
                          return (
                            <div
                              key={s}
                              className="iskra-orbit-strip"
                              style={{
                                transform: `rotateY(${stripAngle.toFixed(2)}deg) translateZ(${RING_RADIUS}px)`,
                                backgroundImage: faceTexture,
                                backgroundPosition: `${(-s * STRIP_WIDTH).toFixed(2)}px 0px`,
                              }}
                            />
                          );
                        })}
                      </div>
                    );
                  })}
                </div>
              </div>
            ) : null}
          </div>
        </div>
      </div>
    </section>
  );
}
