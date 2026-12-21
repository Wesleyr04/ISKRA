"use client";

import * as React from "react";
import Link from "next/link";
import {
  ArrowRight,
  FileText,
  Frame,
  KeyRound,
  Layers,
  MapPin,
  QrCode,
  type LucideIcon,
} from "lucide-react";
import { cn } from "@/lib/utils";

export interface OrbitCardItem {
  readonly id: string;
  readonly title: string;
  readonly subtitle: string;
  readonly href: string;
  readonly icon: LucideIcon;
}

export interface OrbitHeroProps {
  /** Imagem editorial central em alto contraste integrada ao fundo #0c0c0c. */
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
    icon: Layers,
  },
  {
    id: "prints",
    title: "Prints",
    subtitle: "Edições impressas",
    href: "/prints",
    icon: Frame,
  },
  {
    id: "dominio",
    title: "Domínio",
    subtitle: "Mapa mensal",
    href: "/dominio",
    icon: MapPin,
  },
  {
    id: "diario",
    title: "Diário",
    subtitle: "Vídeos e notas",
    href: "/explorar",
    icon: FileText,
  },
  {
    id: "vulgo",
    title: "Vulgo",
    subtitle: "Sem login",
    href: "/enviar",
    icon: KeyRound,
  },
  {
    id: "qrcode",
    title: "QR Code",
    subtitle: "Rua + Digital",
    href: "/obras",
    icon: QrCode,
  },
] as const;

const STAGE_WIDTH = 1440;
const STAGE_HEIGHT = 860;
const EMPTY_SUBSCRIBE = () => () => {};

/**
 * Hero editorial com órbita 3D animada no desktop e layout editorial nativo em coluna única no mobile.
 * Adaptado integralmente à identidade dark do ISKRA (#0c0c0c, #f4f1ea, #ff4d2e),
 * sem duplicar a navegação global da AppShell.
 */
export function OrbitHero({
  heroImageSrc = "/artworks/obra-01.jpg",
  heroImageAlt = "Obra editorial em alto contraste do acervo ISKRA",
  className,
}: OrbitHeroProps) {
  const stageWrapperRef = React.useRef<HTMLDivElement | null>(null);
  const mounted = React.useSyncExternalStore(
    EMPTY_SUBSCRIBE,
    () => true,
    () => false
  );
  const [scale, setScale] = React.useState(1);
  const [angle, setAngle] = React.useState(0.45);
  const [paused, setPaused] = React.useState(false);

  // Escala fluida do palco 1440x860 no desktop sem overflow horizontal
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

  // Animação suave da órbita 3D respeitando prefers-reduced-motion e pausa no hover
  React.useEffect(() => {
    if (typeof window === "undefined") return;
    const reducedMotion =
      typeof window.matchMedia === "function" &&
      window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    if (reducedMotion || paused) return;

    let rafId = 0;
    let lastTime = performance.now();

    const tick = (now: number) => {
      const dt = Math.min(50, now - lastTime);
      lastTime = now;
      setAngle((prev) => (prev + dt * 0.00024) % (Math.PI * 2));
      rafId = window.requestAnimationFrame(tick);
    };

    rafId = window.requestAnimationFrame(tick);
    return () => window.cancelAnimationFrame(rafId);
  }, [paused]);

  const newsreaderStyle: React.CSSProperties = {
    fontFamily:
      'var(--font-newsreader), var(--font-instrument-serif), Georgia, "Times New Roman", serif',
  };

  const subtitleLines = HERO_COPY.subtitle.split("\n");

  return (
    <section
      aria-label="Apresentação ISKRA"
      className={cn("relative w-full bg-[#0c0c0c] text-[#f4f1ea]", className)}
    >
      {/* MOBILE: Hero editorial nativo e legível em coluna única (sem escalar o palco 1440px) */}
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

        {/* Cards empilhados em coluna única com respiro confortável */}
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

      {/* DESKTOP: Palco editorial 1440x860 com respiro superior e zero colisão entre órbita e cards laterais */}
      <div className="hidden pt-8 md:block lg:pt-10">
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
              className="pointer-events-none absolute top-[340px] left-1/2 h-[460px] w-[680px] -translate-x-1/2 rounded-full opacity-35 blur-3xl"
              style={{
                background:
                  "radial-gradient(circle, rgba(255,77,46,0.22) 0%, rgba(255,255,255,0.04) 45%, rgba(12,12,12,0) 72%)",
              }}
            />

            {/* Bloco Tipográfico Superior Central com respiro folgado abaixo da Topbar */}
            <div className="relative z-30 mx-auto flex max-w-[780px] flex-col items-center pt-[40px] text-center">
              <p className="mb-4 font-mono text-[11px] uppercase tracking-[0.26em] text-[#ff4d2e]">
                {HERO_COPY.kicker}
              </p>

              <h1
                style={newsreaderStyle}
                className="text-[72px] font-normal leading-[1.04] tracking-[-0.025em] text-[#f4f1ea]"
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

              <div className="mt-7 flex items-center gap-4">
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

            {/* Linhas curvas conectoras SVG (conectam cards laterais ao núcleo sem cruzar o texto) */}
            <svg
              aria-hidden="true"
              viewBox={`0 0 ${STAGE_WIDTH} ${STAGE_HEIGHT}`}
              className="pointer-events-none absolute inset-0 z-10 h-full w-full"
              fill="none"
            >
              {/* Elipse orbital de guia (rx=320, ry=92 centralizada em 720, 610) */}
              <ellipse
                cx="720"
                cy="610"
                rx="320"
                ry="92"
                stroke="rgba(255,255,255,0.12)"
                strokeWidth="1"
                strokeDasharray="4 6"
              />

              {/* Conector esquerdo (borda direita do cardL em x=252 -> elipse em x=400) */}
              <path
                d="M 252 590 C 308 590, 344 552, 408 588"
                stroke="rgba(255,255,255,0.14)"
                strokeWidth="1.25"
              />
              <path
                d="M 252 590 C 308 590, 344 552, 408 588"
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

              {/* Conector direito (elipse em x=1032 -> borda esquerda do cardR em x=1180) */}
              <path
                d="M 1032 588 C 1096 552, 1132 590, 1180 590"
                stroke="rgba(255,255,255,0.14)"
                strokeWidth="1.25"
              />
              <path
                d="M 1032 588 C 1096 552, 1132 590, 1180 590"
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

              {/* Nós de ancoragem */}
              <circle cx="252" cy="590" r="3.5" fill="#ff4d2e" />
              <circle cx="1180" cy="590" r="3.5" fill="#ff4d2e" />
            </svg>

            {/* Card Flutuante Esquerdo (left: 36px, width: 216px => termina em 252px; órbita começa em 308px => +56px livres) */}
            <div className="absolute top-[514px] left-[36px] z-30 w-[216px] border border-white/[0.12] bg-[#141414]/95 p-5 shadow-[0_12px_32px_rgba(0,0,0,0.45)] backdrop-blur-md">
              <div className="mb-2.5 flex items-center gap-2 font-mono text-[10px] uppercase tracking-[0.2em] text-[#ff4d2e]">
                <span className="h-1.5 w-1.5 rounded-full bg-[#ff4d2e]" />
                <span>Circulação QR</span>
              </div>
              <p
                style={newsreaderStyle}
                className="text-[22px] leading-[1.16] text-[#f4f1ea]"
              >
                {HERO_COPY.leftCardTitle}
              </p>
              <p className="mt-2 text-[12px] leading-relaxed text-[#f4f1ea]/55">
                {HERO_COPY.leftCardSubtitle}
              </p>
            </div>

            {/* Card Flutuante Direito — Clicável para /prints (right: 36px, width: 224px => começa em 1180px; órbita termina em 1132px => +48px livres) */}
            <Link
              href={HERO_COPY.rightCardHref}
              className="group absolute top-[510px] right-[36px] z-30 block w-[224px] border border-white/[0.12] bg-[#141414]/95 p-5 shadow-[0_12px_32px_rgba(0,0,0,0.45)] backdrop-blur-md transition hover:border-[#ff4d2e]/70"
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
                className="text-[22px] leading-[1.16] text-[#f4f1ea] group-hover:text-white"
              >
                {HERO_COPY.rightCardTitle}
              </p>
              <p className="mt-2 text-[12px] leading-relaxed text-[#f4f1ea]/55">
                {HERO_COPY.rightCardSubtitle}
              </p>
            </Link>

            {/* Imagem Editorial Central (reduzida proporcionalmente para dar respiro ao anel 3D) */}
            <div className="pointer-events-none absolute top-[434px] left-1/2 z-20 h-[332px] w-[240px] -translate-x-1/2 overflow-hidden rounded-t-[120px] border border-white/[0.12] bg-[#141414]">
              {/* eslint-disable-next-line @next/next/no-img-element */}
              <img
                src={heroImageSrc}
                alt={heroImageAlt}
                className="artwork-surface h-full w-full object-cover object-center"
              />
              <div
                aria-hidden="true"
                className="absolute inset-x-0 bottom-0 h-20"
                style={{
                  background:
                    "linear-gradient(to top, #0c0c0c 0%, rgba(12,12,12,0.55) 48%, rgba(12,12,12,0) 100%)",
                }}
              />
            </div>

            {/* Anel 3D Orbital com 6 Conceitos Curtos (rx=320, width=176px => zero colisão com cardL/cardR) */}
            <div
              onMouseEnter={() => setPaused(true)}
              onMouseLeave={() => setPaused(false)}
              className="absolute inset-0"
              style={{ perspective: "1200px" }}
            >
              {ORBIT_CARDS.map((card, index) => {
                const Icon = card.icon;
                let isFront = false;
                let cardStyle: React.CSSProperties;

                if (!mounted) {
                  // Estado inicial determinístico no SSR/hidratação: evita qualquer Hydration Mismatch de ponto flutuante
                  cardStyle = {
                    left: "720px",
                    top: "610px",
                    zIndex: 12,
                    opacity: 0,
                    transform:
                      "translate(-50%, -50%) translate3d(0px, 0px, 0) scale(0.9)",
                    pointerEvents: "none",
                  };
                } else {
                  const theta =
                    angle + (index * Math.PI * 2) / ORBIT_CARDS.length;
                  const rx = 320;
                  const ry = 92;
                  const x = Math.cos(theta) * rx;
                  const y = Math.sin(theta) * ry;
                  // depth varia de 0 (fundo, atrás da obra) até 1 (frente, 100% nítido)
                  const depth = (Math.sin(theta) + 1) / 2;
                  isFront = depth >= 0.45;
                  const cardScale = 0.84 + depth * 0.18;
                  const rawOpacity = isFront ? 1 : 0.48 + depth * 0.72;
                  const zIndex = isFront ? 35 : 12;

                  cardStyle = {
                    left: "720px",
                    top: "610px",
                    zIndex,
                    opacity: Number(rawOpacity.toFixed(2)),
                    transform: `translate(-50%, -50%) translate3d(${x.toFixed(1)}px, ${y.toFixed(1)}px, 0) scale(${cardScale.toFixed(3)})`,
                  };
                }

                return (
                  <Link
                    key={card.id}
                    href={card.href}
                    style={cardStyle}
                    className={cn(
                      "group absolute flex w-[176px] items-center gap-2.5 border px-3.5 py-2.5 backdrop-blur-md transition-[border-color,opacity] duration-300 hover:border-[#ff4d2e]/80",
                      isFront
                        ? "border-white/15 bg-[#141414] shadow-[0_14px_34px_rgba(0,0,0,0.68)]"
                        : "border-white/10 bg-[#141414]/90"
                    )}
                  >
                    <span className="flex h-7 w-7 shrink-0 items-center justify-center border border-white/10 bg-white/[0.05] text-[#ff4d2e] transition-colors group-hover:border-[#ff4d2e]/60">
                      <Icon className="h-3.5 w-3.5" aria-hidden="true" />
                    </span>
                    <span className="min-w-0 leading-tight">
                      <span className="block whitespace-nowrap text-[13px] font-medium text-white">
                        {card.title}
                      </span>
                      <span className="mt-0.5 block whitespace-nowrap font-mono text-[10px] text-[#f4f1ea]/65">
                        {card.subtitle}
                      </span>
                    </span>
                  </Link>
                );
              })}
            </div>
          </div>
        </div>
      </div>
    </section>
  );
}
