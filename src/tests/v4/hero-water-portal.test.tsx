import * as React from "react";
import { act, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import {
  HERO_WATER_CYCLE_INTERVAL_MS,
  HERO_WATER_FIRST_IMPACT_MS,
  HERO_WATER_IMPACT_PAIRS,
  HERO_WATER_MAX_CONCURRENT_STONES,
  HERO_WATER_SECOND_STONE_OFFSET_MS,
  HeroWaterPortal,
} from "@/components/ui/HeroWaterPortal";

describe("RUÍDO v4.7.2 — HeroWaterPortal (pedra na água a cada 21s em CSS puro)", () => {
  afterEach(() => {
    vi.useRealTimers();
    vi.restoreAllMocks();
    Object.defineProperty(document, "visibilityState", {
      configurable: true,
      value: "visible",
    });
  });

  it("dispara 1º impacto em 1,2s (Pedra 1 = 4 ondas 245%-280%, Pedra 2 = 3 ondas +1,6s), limpa DOM ao finalizar e repete a cada 21s alternando pares A/B/C", () => {
    vi.useFakeTimers();

    const { container, unmount } = render(<HeroWaterPortal />);

    // Base fotográfica de água parada sem Canvas 2D nem <video>
    expect(container.querySelector("canvas")).toBeNull();
    expect(container.querySelector("video")).toBeNull();
    const baseImg = screen.getByTestId("ruido-hero-water-still");
    expect(baseImg).toHaveAttribute("src", "/images/ruido-hero-water-still.jpg");
    expect(baseImg).toHaveClass("object-cover", "object-center");

    // Antes de 1,2s nenhuma onda está montada
    act(() => {
      vi.advanceTimersByTime(HERO_WATER_FIRST_IMPACT_MS - 100);
    });
    expect(screen.queryAllByTestId("hero-water-plunge")).toHaveLength(0);

    // Em t = 1,2s dispara a Pedra 1 do Ciclo A ([34%, 38%]) com 4 ondas largas (245%..280%)
    act(() => {
      vi.advanceTimersByTime(100);
    });
    const plungesAfterFirst = screen.getAllByTestId("hero-water-plunge");
    expect(plungesAfterFirst).toHaveLength(1);
    expect(plungesAfterFirst[0]).toHaveStyle({
      left: `${HERO_WATER_IMPACT_PAIRS[0][0].xPct}%`,
      top: `${HERO_WATER_IMPACT_PAIRS[0][0].yPct}%`,
    });

    const firstWaves = screen.getAllByTestId("hero-water-wave");
    expect(firstWaves).toHaveLength(4);
    for (const wave of firstWaves) {
      const widthPct = Number.parseFloat(wave.style.width);
      expect(widthPct).toBeGreaterThanOrEqual(240);
      expect(widthPct).toBeLessThanOrEqual(280);
    }

    // Camada de cristas usa mix-blend-mode: screen para interferência construtiva real
    expect(screen.getByTestId("hero-water-crests-layer")).toHaveClass(
      "mix-blend-screen"
    );

    // Em +1,6s dispara a Pedra 2 do Ciclo A ([66%, 62%]) com 3 ondas -> total 7 ondas simultâneas
    act(() => {
      vi.advanceTimersByTime(HERO_WATER_SECOND_STONE_OFFSET_MS);
    });
    const plungesAfterSecond = screen.getAllByTestId("hero-water-plunge");
    expect(plungesAfterSecond).toHaveLength(2);
    expect(plungesAfterSecond[1]).toHaveStyle({
      left: `${HERO_WATER_IMPACT_PAIRS[0][1].xPct}%`,
      top: `${HERO_WATER_IMPACT_PAIRS[0][1].yPct}%`,
    });
    expect(screen.getAllByTestId("hero-water-wave")).toHaveLength(7);

    // Após o término das animações (~8.5s depois da Pedra 2), todos os nós de ondas são removidos do DOM (água quieta)
    act(() => {
      vi.advanceTimersByTime(9000);
    });
    expect(screen.queryAllByTestId("hero-water-plunge")).toHaveLength(0);
    expect(screen.queryAllByTestId("hero-water-wave")).toHaveLength(0);

    // Avança até exatamente 21000ms após o 1º impacto (já avançamos 1.6s + 9.0s = 10.6s desde o 1º impacto; faltam 10.4s)
    act(() => {
      vi.advanceTimersByTime(
        HERO_WATER_CYCLE_INTERVAL_MS -
          HERO_WATER_SECOND_STONE_OFFSET_MS -
          9000
      );
    });
    // Ciclo B ([62%, 34%]) disparou
    const cycleBPlunges = screen.getAllByTestId("hero-water-plunge");
    expect(cycleBPlunges).toHaveLength(1);
    expect(cycleBPlunges[0]).toHaveStyle({
      left: `${HERO_WATER_IMPACT_PAIRS[1][0].xPct}%`,
      top: `${HERO_WATER_IMPACT_PAIRS[1][0].yPct}%`,
    });

    // Desmontagem limpa 100% dos timers sem vazamentos
    unmount();
    expect(vi.getTimerCount()).toBe(0);
  });

  it("pausa disparos quando document.visibilityState !== 'visible' e respeita prefers-reduced-motion: reduce", () => {
    vi.useFakeTimers();

    // Aba oculta: nenhum impacto acumula durante o ciclo
    Object.defineProperty(document, "visibilityState", {
      configurable: true,
      value: "hidden",
    });

    const { unmount } = render(<HeroWaterPortal />);
    act(() => {
      vi.advanceTimersByTime(HERO_WATER_CYCLE_INTERVAL_MS + 5000);
    });
    expect(screen.queryAllByTestId("hero-water-plunge")).toHaveLength(0);
    unmount();

    // prefers-reduced-motion: reduce -> exibe apenas anel estático e 0 timers ativos
    Object.defineProperty(document, "visibilityState", {
      configurable: true,
      value: "visible",
    });
    vi.spyOn(window, "matchMedia").mockImplementation(
      (query: string) =>
        ({
          matches: query === "(prefers-reduced-motion: reduce)",
          media: query,
          onchange: null,
          addEventListener: vi.fn(),
          removeEventListener: vi.fn(),
          addListener: vi.fn(),
          removeListener: vi.fn(),
          dispatchEvent: vi.fn(),
        }) as unknown as MediaQueryList
    );

    render(<HeroWaterPortal />);
    expect(screen.getByTestId("hero-water-reduced-ring")).toBeInTheDocument();
    act(() => {
      vi.advanceTimersByTime(HERO_WATER_CYCLE_INTERVAL_MS + 5000);
    });
    expect(screen.queryAllByTestId("hero-water-plunge")).toHaveLength(0);
  });

  it("suporta clique opcional no arco respeitando limite máximo de pedras simultâneas no DOM", () => {
    vi.useFakeTimers();

    render(<HeroWaterPortal />);
    const portal = screen.getByTestId("hero-water-portal");
    vi.spyOn(portal, "getBoundingClientRect").mockReturnValue({
      left: 0,
      top: 0,
      width: 244,
      height: 366,
      right: 244,
      bottom: 366,
      x: 0,
      y: 0,
      toJSON: () => ({}),
    });

    // Dispara 6 cliques seguidos -> nunca ultrapassa HERO_WATER_MAX_CONCURRENT_STONES (4)
    for (let i = 0; i < 6; i++) {
      fireEvent.click(portal, { clientX: 60 + i * 20, clientY: 120 + i * 15 });
    }
    expect(screen.getAllByTestId("hero-water-plunge")).toHaveLength(
      HERO_WATER_MAX_CONCURRENT_STONES
    );
  });
});
