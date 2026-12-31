import * as React from "react";
import { act, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import {
  HERO_WATER_CYCLE_INTERVAL_MS,
  HERO_WATER_FIRST_IMPACT_MS,
  HeroWaterPortal,
} from "@/components/ui/HeroWaterPortal";

describe("RUÍDO v4.7.3 — HeroWaterPortal (vídeo real de impacto em ciclo 21s + fallback fotográfico)", () => {
  afterEach(() => {
    vi.useRealTimers();
    vi.restoreAllMocks();
    Object.defineProperty(document, "visibilityState", {
      configurable: true,
      value: "visible",
    });
  });

  it("sem fonte de vídeo renderiza apenas a fotografia limpa de água parada, sem <video>, sem anéis CSS e sem efeito ao clicar", () => {
    const { container } = render(<HeroWaterPortal />);

    expect(container.querySelector("video")).toBeNull();
    expect(container.querySelector("canvas")).toBeNull();
    expect(container.querySelector(".ruido-water-wave")).toBeNull();
    expect(container.querySelector(".ruido-water-plunge")).toBeNull();

    const baseImg = screen.getByTestId("ruido-hero-water-still");
    expect(baseImg).toHaveAttribute("src", "/images/ruido-hero-water-still.jpg");
    expect(baseImg).toHaveClass("object-cover", "object-center");

    fireEvent.click(screen.getByTestId("hero-water-portal"));
    expect(container.querySelector(".ruido-water-wave")).toBeNull();
  });

  it("com vídeo real usa muted/playsInline/preload='auto'/poster sem loop, dispara 1,2s após loadeddata, reseta currentTime=0 em cada ciclo de 21s, pausa no onEnded e faz console.warn em erro de play()", async () => {
    vi.useFakeTimers();
    const playSpy = vi
      .spyOn(HTMLMediaElement.prototype, "play")
      .mockImplementation(() => Promise.resolve());
    const pauseSpy = vi
      .spyOn(HTMLMediaElement.prototype, "pause")
      .mockImplementation(() => {});

    const { unmount } = render(
      <HeroWaterPortal
        videoMp4Src="/videos/ruido-hero-water.mp4"
        videoWebmSrc="/videos/ruido-hero-water.webm"
      />
    );

    const video = screen.getByTestId(
      "ruido-hero-water-video"
    ) as HTMLVideoElement;
    expect(video).toHaveAttribute("poster", "/images/ruido-hero-water-still.jpg");
    expect(video).toHaveAttribute("playsinline");
    expect(video).toHaveAttribute("preload", "auto");
    expect(video).not.toHaveAttribute("loop");
    expect(video.muted).toBe(true);

    // Dispara evento `loadeddata` inicial
    fireEvent.loadedData(video);

    // 1º disparo exatamente em 1,2s após `loadeddata`
    act(() => {
      vi.advanceTimersByTime(HERO_WATER_FIRST_IMPACT_MS - 100);
    });
    expect(playSpy).toHaveBeenCalledTimes(0);

    video.currentTime = 4.5;
    await act(async () => {
      vi.advanceTimersByTime(100);
    });
    expect(video.currentTime).toBe(0);
    expect(playSpy).toHaveBeenCalledTimes(1);

    // Ao terminar (`onEnded`), pausa e volta ao frame inicial (currentTime = 0)
    video.currentTime = 9.0;
    fireEvent.ended(video);
    expect(pauseSpy).toHaveBeenCalled();
    expect(video.currentTime).toBe(0);

    // 2º disparo exatamente 21000ms depois
    video.currentTime = 3.2;
    await act(async () => {
      vi.advanceTimersByTime(HERO_WATER_CYCLE_INTERVAL_MS);
    });
    expect(video.currentTime).toBe(0);
    expect(playSpy).toHaveBeenCalledTimes(2);

    // Em falha de play() em ambiente não-produção, registra console.warn sem quebrar
    const warnSpy = vi.spyOn(console, "warn").mockImplementation(() => {});
    playSpy.mockRejectedValueOnce(new Error("Autoplay blocked"));
    await act(async () => {
      vi.advanceTimersByTime(HERO_WATER_CYCLE_INTERVAL_MS);
    });
    expect(warnSpy).toHaveBeenCalledWith(
      "[RUÍDO:HeroWaterPortal] Falha ao reproduzir vídeo:",
      expect.any(Error)
    );

    // Aba oculta pausa e não dispara novo ciclo
    Object.defineProperty(document, "visibilityState", {
      configurable: true,
      value: "hidden",
    });
    fireEvent(document, new Event("visibilitychange"));
    await act(async () => {
      vi.advanceTimersByTime(HERO_WATER_CYCLE_INTERVAL_MS);
    });
    expect(playSpy).toHaveBeenCalledTimes(3);

    // Erro de rede no vídeo faz fallback limpo para fotografia estática
    fireEvent.error(video);
    expect(screen.getByTestId("ruido-hero-water-still")).toBeInTheDocument();
    expect(screen.queryByTestId("ruido-hero-water-video")).not.toBeInTheDocument();

    unmount();
    expect(vi.getTimerCount()).toBe(0);

    // prefers-reduced-motion: reduce bloqueia vídeo e renderiza apenas a foto limpa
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
