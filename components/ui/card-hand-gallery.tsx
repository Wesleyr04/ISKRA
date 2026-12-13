"use client";

import * as React from "react";
import Image from "next/image";
import {
  AnimatePresence,
  motion,
  useReducedMotion,
  type PanInfo,
} from "motion/react";
import { cn } from "@/lib/utils";

export interface FanCardItem {
  id: string;
  src: string;
  title: string;
  description: string;
}

export interface CardHandGalleryProps<T extends FanCardItem = FanCardItem> {
  items: T[];
  activeId?: string;
  defaultActiveId?: string;
  onSelect?: (item: T) => void;
  className?: string;
}

const FAN_SPRING = {
  type: "spring" as const,
  stiffness: 340,
  damping: 30,
  mass: 0.9,
};

type ViewportTier = "mobile" | "tablet" | "desktop";

function getCircularOffset(index: number, activeIndex: number, total: number): number {
  if (total <= 1) return 0;
  let diff = index - activeIndex;
  const half = total / 2;
  if (diff > half) diff -= total;
  if (diff <= -half) diff += total;
  return diff;
}

export function CardHandGallery<T extends FanCardItem>({
  items,
  activeId,
  defaultActiveId,
  onSelect,
  className,
}: CardHandGalleryProps<T>) {
  const shouldReduceMotion = useReducedMotion();

  const fallbackId = React.useMemo(() => {
    if (defaultActiveId && items.some((item) => item.id === defaultActiveId)) {
      return defaultActiveId;
    }
    return items[0]?.id ?? "";
  }, [defaultActiveId, items]);

  const [internalActiveId, setInternalActiveId] = React.useState<string>(fallbackId);
  const [hoveredId, setHoveredId] = React.useState<string | null>(null);
  const [tier, setTier] = React.useState<ViewportTier>("desktop");
  const [isFinePointer, setIsFinePointer] = React.useState<boolean>(false);
  const suppressNextClickRef = React.useRef<boolean>(false);

  React.useEffect(() => {
    const updateViewport = () => {
      const width = window.innerWidth;
      if (width < 640) {
        setTier("mobile");
      } else if (width < 1024) {
        setTier("tablet");
      } else {
        setTier("desktop");
      }
    };

    const pointerQuery = window.matchMedia("(pointer: fine)");
    const updatePointer = () => setIsFinePointer(pointerQuery.matches);

    updateViewport();
    updatePointer();

    window.addEventListener("resize", updateViewport, { passive: true });
    pointerQuery.addEventListener("change", updatePointer);

    return () => {
      window.removeEventListener("resize", updateViewport);
      pointerQuery.removeEventListener("change", updatePointer);
    };
  }, []);

  const resolvedActiveId = activeId !== undefined ? activeId : internalActiveId;

  const activeIndex = React.useMemo(() => {
    const found = items.findIndex((item) => item.id === resolvedActiveId);
    return found >= 0 ? found : 0;
  }, [items, resolvedActiveId]);

  const activeItem = items[activeIndex];

  const selectItem = React.useCallback(
    (item: T) => {
      if (activeId === undefined) {
        setInternalActiveId(item.id);
      }
      onSelect?.(item);
    },
    [activeId, onSelect]
  );

  const handleKeyNavigation = React.useCallback(
    (event: React.KeyboardEvent<HTMLDivElement>, item: T) => {
      if (items.length === 0) return;

      if (event.key === "Enter" || event.key === " ") {
        event.preventDefault();
        selectItem(item);
        return;
      }

      if (event.key === "ArrowRight") {
        event.preventDefault();
        const next = items[(activeIndex + 1) % items.length];
        if (next) selectItem(next);
      } else if (event.key === "ArrowLeft") {
        event.preventDefault();
        const prev = items[(activeIndex - 1 + items.length) % items.length];
        if (prev) selectItem(prev);
      }
    },
    [activeIndex, items, selectItem]
  );

  if (!activeItem || items.length === 0) {
    return null;
  }

  const totalFormatted = String(items.length).padStart(2, "0");
  const currentFormatted = String(activeIndex + 1).padStart(2, "0");

  const hoveredIndex = hoveredId
    ? items.findIndex((item) => item.id === hoveredId)
    : -1;
  const hoveredOffset =
    hoveredIndex >= 0
      ? getCircularOffset(hoveredIndex, activeIndex, items.length)
      : null;

  const geometry =
    tier === "mobile"
      ? {
          stepX: 36,
          outerCompression: 0.9,
          arcDropY: 10,
          activeLiftY: -28,
          rotateStep: 6.5,
          hoverLiftY: -12,
          neighborPush: 8,
        }
      : tier === "tablet"
        ? {
            stepX: 58,
            outerCompression: 0.92,
            arcDropY: 13,
            activeLiftY: -38,
            rotateStep: 7.2,
            hoverLiftY: -16,
            neighborPush: 13,
          }
        : {
            stepX: 64,
            outerCompression: 0.92,
            arcDropY: 14,
            activeLiftY: -44,
            rotateStep: 7.5,
            hoverLiftY: -18,
            neighborPush: 16,
          };

  const textTransition = shouldReduceMotion
    ? { duration: 0.08 }
    : { duration: 0.26, ease: [0.22, 1, 0.36, 1] as const };

  return (
    <div
      className={cn(
        "relative w-full select-none overflow-x-clip",
        className
      )}
    >
      <div className="grid grid-cols-1 items-center gap-6 lg:grid-cols-[minmax(0,1fr)_auto_minmax(0,1fr)] lg:gap-8">
        {/* Bloco editorial esquerdo (mobile: topo com contador, título e descrição empilhados; desktop: coluna à esquerda do leque) */}
        <div className="order-1 flex flex-col gap-2.5 text-center sm:text-left lg:pr-2">
          <div className="font-mono text-xs tracking-[0.22em] text-muted-foreground uppercase">
            <span className="text-foreground font-medium">{currentFormatted}</span>
            <span className="mx-1.5 text-muted-foreground/60">/</span>
            <span>{totalFormatted}</span>
          </div>

          <div className="min-h-[2.25rem] sm:min-h-[2.75rem] flex items-center justify-center sm:justify-start">
            <AnimatePresence mode="wait" initial={false}>
              <motion.h1
                key={activeItem.id}
                initial={
                  shouldReduceMotion ? { opacity: 0 } : { opacity: 0, y: 8 }
                }
                animate={{ opacity: 1, y: 0 }}
                exit={
                  shouldReduceMotion ? { opacity: 0 } : { opacity: 0, y: -8 }
                }
                transition={textTransition}
                className="text-2xl font-medium tracking-tight text-foreground sm:text-[1.7rem] leading-tight"
              >
                {activeItem.title}
              </motion.h1>
            </AnimatePresence>
          </div>

          {/* Em telas menores que lg, exibimos a descrição de forma integrada logo abaixo do título para preservar o respiro do leque */}
          <div className="lg:hidden min-h-[3.25rem] flex items-start justify-center sm:justify-start">
            <AnimatePresence mode="wait" initial={false}>
              <motion.p
                key={`${activeItem.id}-mobile-desc`}
                initial={
                  shouldReduceMotion ? { opacity: 0 } : { opacity: 0, y: 6 }
                }
                animate={{ opacity: 1, y: 0 }}
                exit={
                  shouldReduceMotion ? { opacity: 0 } : { opacity: 0, y: -6 }
                }
                transition={textTransition}
                className="max-w-md text-sm leading-relaxed text-muted-foreground"
              >
                {activeItem.description}
              </motion.p>
            </AnimatePresence>
          </div>
        </div>

        {/* Palco central inferior: Leque interativo */}
        <div
          role="region"
          aria-label="Galeria em leque de obras"
          className="order-2 relative mx-auto flex h-[270px] w-full max-w-[330px] items-end justify-center pb-3 sm:h-[340px] sm:max-w-[450px] sm:pb-4 lg:h-[380px] lg:w-[470px] lg:max-w-none"
          onMouseLeave={() => setHoveredId(null)}
        >
          {items.map((item, index) => {
            const offset = getCircularOffset(index, activeIndex, items.length);
            const absOffset = Math.abs(offset);
            const isActive = offset === 0;
            const isHovered = hoveredId === item.id;

            const compression =
              absOffset > 1 ? geometry.outerCompression : 1;
            let targetX = offset * geometry.stepX * compression;
            let targetY = isActive
              ? geometry.activeLiftY
              : absOffset * absOffset * (geometry.arcDropY * 0.55);
            let targetRotate = isActive ? 0 : offset * geometry.rotateStep;
            let targetScale = isActive ? 1.07 : 1 - absOffset * 0.035;

            if (hoveredOffset !== null && !shouldReduceMotion) {
              if (isHovered) {
                targetY += geometry.hoverLiftY;
                targetScale += isActive ? 0.015 : 0.035;
              } else {
                const distanceToHovered = offset - hoveredOffset;
                const absDist = Math.abs(distanceToHovered);
                const direction = Math.sign(distanceToHovered);

                if (absDist === 1) {
                  targetX += direction * geometry.neighborPush;
                  targetRotate += direction * 1.6;
                } else if (absDist === 2) {
                  targetX += direction * (geometry.neighborPush * 0.45);
                  targetRotate += direction * 0.8;
                }
              }
            }

            const baseZ = 30 - absOffset * 8 + (offset > 0 ? 1 : 0);
            const zIndex = isActive ? 40 : isHovered ? 34 : baseZ;

            const cardTransition = shouldReduceMotion
              ? { duration: 0.12 }
              : FAN_SPRING;

            return (
              <motion.div
                key={item.id}
                role="button"
                tabIndex={0}
                aria-pressed={isActive}
                aria-label={`${item.title}${isActive ? " (obra selecionada)" : ""}`}
                style={{
                  zIndex,
                  transformOrigin: "50% 110%",
                }}
                initial={false}
                animate={{
                  x: targetX,
                  y: targetY,
                  rotate: shouldReduceMotion ? 0 : targetRotate,
                  scale: targetScale,
                }}
                transition={cardTransition}
                drag={isFinePointer && !shouldReduceMotion ? "y" : false}
                dragConstraints={{ top: -44, bottom: 20 }}
                dragElastic={0.22}
                dragSnapToOrigin
                onDragStart={() => {
                  suppressNextClickRef.current = true;
                }}
                onDragEnd={(_event, info: PanInfo) => {
                  if (
                    Math.abs(info.offset.y) > 18 ||
                    Math.abs(info.velocity.y) > 160
                  ) {
                    selectItem(item);
                  }
                  window.setTimeout(() => {
                    suppressNextClickRef.current = false;
                  }, 60);
                }}
                onMouseEnter={() => {
                  if (isFinePointer) setHoveredId(item.id);
                }}
                onFocus={() => setHoveredId(item.id)}
                onBlur={() =>
                  setHoveredId((prev) => (prev === item.id ? null : prev))
                }
                onClick={() => {
                  if (suppressNextClickRef.current) return;
                  selectItem(item);
                }}
                onKeyDown={(event) => handleKeyNavigation(event, item)}
                className={cn(
                  "absolute bottom-3 w-[118px] sm:bottom-4 sm:w-[158px] lg:w-[178px]",
                  "aspect-[5/7] rounded-xl bg-card outline-none",
                  "cursor-grab active:cursor-grabbing",
                  "focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 focus-visible:ring-offset-background"
                )}
              >
                <div
                  className={cn(
                    "relative h-full w-full overflow-hidden rounded-xl border border-black/10 bg-card",
                    "shadow-[0_18px_40px_-15px_rgba(26,25,23,0.22)]",
                    "transition-shadow duration-300",
                    isActive &&
                      "ring-1 ring-black/15 shadow-[0_26px_52px_-16px_rgba(26,25,23,0.3)]"
                  )}
                >
                  <Image
                    src={item.src}
                    alt={item.title}
                    fill
                    sizes="(max-width: 640px) 130px, (max-width: 1024px) 170px, 200px"
                    draggable={false}
                    preload={index < 3}
                    className="aspect-[5/7] rounded-xl object-cover pointer-events-none select-none"
                  />
                  {/* Sutil véu de papel nas cartas secundárias para enfatizar profundidade física */}
                  <div
                    aria-hidden="true"
                    className={cn(
                      "pointer-events-none absolute inset-0 rounded-xl bg-background/15 transition-opacity duration-300",
                      isActive || isHovered ? "opacity-0" : "opacity-100"
                    )}
                  />
                </div>
              </motion.div>
            );
          })}
        </div>

        {/* Coluna direita (desktop): descrição curatorial da obra ativa com transição suave */}
        <div className="order-3 hidden lg:flex lg:flex-col lg:justify-center lg:pl-2">
          <span className="mb-2 font-mono text-[11px] tracking-[0.2em] text-muted-foreground/80 uppercase">
            Nota curatorial
          </span>
          <div className="min-h-[5.5rem]">
            <AnimatePresence mode="wait" initial={false}>
              <motion.p
                key={`${activeItem.id}-desktop-desc`}
                initial={
                  shouldReduceMotion ? { opacity: 0 } : { opacity: 0, y: 8 }
                }
                animate={{ opacity: 1, y: 0 }}
                exit={
                  shouldReduceMotion ? { opacity: 0 } : { opacity: 0, y: -8 }
                }
                transition={textTransition}
                className="text-sm leading-relaxed text-muted-foreground"
              >
                {activeItem.description}
              </motion.p>
            </AnimatePresence>
          </div>
        </div>
      </div>
    </div>
  );
}
