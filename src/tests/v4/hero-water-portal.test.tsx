import * as React from "react";
import { act, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import {
  HERO_WATER_CYCLE_INTERVAL_MS,
  HERO_WATER_FIRST_IMPACT_MS,
  HeroWaterPortal,
} from "@/components/ui/HeroWaterPortal";

describe("RUÍDO v4.7.3 — HeroWaterPortal (fotografia limpa + suporte opcional a vídeo 21s, sem ondas CSS nem ripple no clique)", () => {
  afterEach(() => {
    vi.useRealTimers();
    vi.restoreAllMocks();
    Object.defineProperty(document, "visibilityState", {
      configurable: true,
      value: "visible",
    });
  });

  it("sem arquivo de vídeo renderiza apenas a fotografia limpa de água parada, sem <video>, sem anéis CSS e sem efeito ao clicar", () => {
    const { container } = render(<HeroWaterPortal />);

    expect(container.querySelector("video")).toBeNull();
    expect(container.querySelector("canvas")).toBeNull();
    expect(container.querySelector(".ruido-water-wave")).toBeNull();
    expect(container.querySelector(".ruido-water-plunge")).toBeNull();

    const baseImg = screen.getByTestId("ruido-hero-water-still");
    expect(baseImg).toHaveAttribute("src", "/images/ruido-hero-water-still.jpg");
    expect(baseImg).toHaveClass("object-cover", "object-center");

    // Clicar no portal não dispara nenhum ripple/onda
    fireEvent.click(screen.getByTestId("hero-water-portal"));
    expect(container.querySelector(".ruido-water-wave")).toBeNull();
    expect(container.querySelector(".ruido-water-plunge")).toBeNull();
  });

  it("com vídeo real opcional reproduz após 1,2s e repete a cada 21s, pausando em aba oculta e fazendo fallback em erro ou reduced-motion", () => {
    vi.useFakeTimers();
    const playSpy = vi
      .spyOn(HTMLMediaElement.prototype, "play")
      .mockImplementation(() => Promise.resolve());
    const pauseSpy = vi
      .spyOn(HTMLMediaElement.prototype, "pause")
      .mockImplementation(() => {});

    const { unmount } = render(
      <HeroWaterPortal videoMp4Src="/videos/ruido-hero-water.mp4" />
    );

    const video = screen.getByTestId(
      "ruido-hero-water-video"
    ) as HTMLVideoElement;
    expect(video).toHaveAttribute("poster", "/images/ruido-hero-water-still.jpg");
    expect(video).toHaveAttribute("playsinline");
    expect(video).toHaveAttribute("preload", "metadata");
    expect(video.muted).toBe(true);

    // Sinaliza carregamento pronto
    fireEvent.canPlay(video);

    // 1º disparo exatamente em 1,2s
    act(() => {
      vi.advanceTimersByTime(HERO_WATER_FIRST_IMPACT_MS - 100);
    });
    expect(playSpy).toHaveBeenCalledTimes(0);

    act(() => {
      vi.advanceTimersByTime(100);
    });
    expect(playSpy).toHaveBeenCalledTimes(1);

    // 2º disparo exatamente 21s depois
    act(() => {
      vi.advanceTimersByTime(HERO_WATER_CYCLE_INTERVAL_MS);
    });
    expect(playSpy).toHaveBeenCalledTimes(2);

    // Aba oculta não dispara novo ciclo
    Object.defineProperty(document, "visibilityState", {
      configurable: true,
      value: "hidden",
    });
    fireEvent(document, new Event("visibilitychange"));
    act(() => {
      vi.advanceTimersByTime(HERO_WATER_CYCLE_INTERVAL_MS);
    });
    expect(playSpy).toHaveBeenCalledTimes(2);

    // Erro de vídeo faz fallback limpo para fotografia estática
    fireEvent.error(video);
    expect(screen.getByTestId("ruido-hero-water-still")).toBeInTheDocument();
    expect(screen.queryByTestId("ruido-hero-water-video")).not.toBeInTheDocument();

    unmount();
    expect(vi.getTimerCount()).toBe(0);
    expect(pauseSpy).toHaveBeenCalled();

    // prefers-reduced-motion: reduce renderiza apenas a foto limpa mesmo com vídeo configurado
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

    render(<HeroWaterPortal videoMp4Src="/videos/ruido-hero-water.mp4" />);
    expect(screen.getByTestId("ruido-hero-water-still")).toBeInTheDocument();
    expect(screen.queryByTestId("ruido-hero-water-video")).not.toBeInTheDocument();
  });
});
