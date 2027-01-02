import * as React from "react";
import { act, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import {
  ArcoRuidoCRT,
  CRT_FRAME_INTERVAL_MS,
  CRT_INTERFERENCE_MIN_MS,
  CRT_PHASE_BRAND_END_MS,
  CRT_PHASE_BRAND_START_MS,
  CRT_PHASE_LOCK_END_MS,
  CRT_PHASE_SEARCH_END_MS,
  resolveCrtPhase,
} from "@/components/ui/ArcoRuidoCRT";

function mockCanvas2dContext() {
  const putImageData = vi.fn();
  const createImageData = vi.fn((width: number, height: number) => ({
    width,
    height,
    data: new Uint8ClampedArray(width * height * 4),
  }));

  const ctx = {
    createImageData,
    putImageData,
  } as unknown as CanvasRenderingContext2D;

  vi.spyOn(HTMLCanvasElement.prototype, "getContext").mockReturnValue(ctx);
  return { createImageData, putImageData };
}

describe("RUÍDO — ArcoRuidoCRT (Sintonização CRT em 4 fases, Canvas ~20fps e re-sintonização)", () => {
  afterEach(() => {
    vi.restoreAllMocks();
    Object.defineProperty(document, "visibilityState", {
      configurable: true,
      value: "visible",
    });
  });

  it("1. resolveCrtPhase segue exatamente as 4 janelas temporais da especificação", () => {
    expect(resolveCrtPhase(0)).toBe("search");
    expect(resolveCrtPhase(CRT_PHASE_SEARCH_END_MS - 1)).toBe("search");
    expect(resolveCrtPhase(CRT_PHASE_SEARCH_END_MS)).toBe("lock");
    expect(resolveCrtPhase(CRT_PHASE_BRAND_START_MS)).toBe("reveal");
    expect(resolveCrtPhase(CRT_PHASE_LOCK_END_MS)).toBe("reveal");
    expect(resolveCrtPhase(CRT_PHASE_BRAND_END_MS)).toBe("stable");
    expect(resolveCrtPhase(10_000)).toBe("stable");
  });

  it("2. Executa as 4 fases (estática -> tracking/lock -> surgimento de RUÍDO -> loop estável ~20fps) e re-sintoniza ao tocar", () => {
    const { putImageData } = mockCanvas2dContext();
    const rafCallbacks: FrameRequestCallback[] = [];
    vi.spyOn(window, "requestAnimationFrame").mockImplementation((cb) => {
      rafCallbacks.push(cb);
      return rafCallbacks.length;
    });
    vi.spyOn(window, "cancelAnimationFrame").mockImplementation(() => {});

    const runFrame = (timestampMs: number) => {
      const cb = rafCallbacks.shift();
      if (cb) {
        act(() => {
          cb(timestampMs);
        });
      }
    };

    const onRetune = vi.fn();
    const { unmount } = render(<ArcoRuidoCRT onRetune={onRetune} />);

    const portal = screen.getByTestId("arco-ruido-crt");
    const canvas = screen.getByTestId("arco-ruido-crt-canvas");
    const brand = screen.getByTestId("arco-ruido-crt-brand");
    const tracking = screen.getByTestId("arco-ruido-crt-tracking");
    const scanlines = screen.getByTestId("arco-ruido-crt-scanlines");

    expect(canvas.tagName.toLowerCase()).toBe("canvas");
    expect(scanlines).toBeInTheDocument();
    expect(brand).toHaveTextContent("RUÍDO");

    // Fase 1 (0ms): busca de sinal, texto oculto
    runFrame(1000);
    expect(portal).toHaveAttribute("data-crt-phase", "search");
    expect(brand.style.opacity).toBe("0");
    expect(putImageData).toHaveBeenCalledTimes(1);

    // Throttle mobile (~20fps): frame 16ms depois NÃO redesenha o canvas
    runFrame(1016);
    expect(putImageData).toHaveBeenCalledTimes(1);

    // Próximo frame >= 50ms depois redesenha
    runFrame(1000 + CRT_FRAME_INTERVAL_MS);
    expect(putImageData).toHaveBeenCalledTimes(2);

    // Fase 2 (900ms decorridos): tracking horizontal ativo, texto ainda oculto antes de 1.0s
    runFrame(1900);
    expect(portal).toHaveAttribute("data-crt-phase", "lock");
    expect(Number(tracking.style.opacity)).toBeGreaterThan(0);
    expect(brand.style.opacity).toBe("0");

    // Fase 3 (1250ms decorridos): surgimento da marca RUÍDO
    runFrame(2250);
    expect(portal).toHaveAttribute("data-crt-phase", "reveal");
    expect(Number(brand.style.opacity)).toBeGreaterThan(0);

    // Fase 4 (1600ms decorridos): estado estável com RUÍDO 100% legível
    runFrame(2600);
    expect(portal).toHaveAttribute("data-crt-phase", "stable");
    expect(brand.style.opacity).toBe("1");

    // Janela de micro-interferência (~6s–8s após estabilização)
    runFrame(2600 + CRT_INTERFERENCE_MIN_MS + 1000);
    expect(portal).toHaveAttribute("data-crt-phase", "stable");
    expect(brand.style.opacity).toBe("1");

    // Aba oculta pausa desenho no canvas
    const countBeforeHidden = putImageData.mock.calls.length;
    Object.defineProperty(document, "visibilityState", {
      configurable: true,
      value: "hidden",
    });
    runFrame(12000);
    expect(putImageData.mock.calls.length).toBe(countBeforeHidden);

    Object.defineProperty(document, "visibilityState", {
      configurable: true,
      value: "visible",
    });

    // Toque/clique no arco dispara re-sintonização (volta à Fase 1 e chama onRetune)
    fireEvent.click(portal);
    expect(onRetune).toHaveBeenCalledTimes(1);
    expect(portal).toHaveAttribute("data-crt-phase", "search");
    expect(portal).toHaveAttribute("data-retune-count", "1");

    // Atalho de teclado Enter também re-sintoniza
    fireEvent.keyDown(portal, { key: "Enter" });
    expect(onRetune).toHaveBeenCalledTimes(2);
    expect(portal).toHaveAttribute("data-retune-count", "2");

    unmount();
  });

  it("3. Respeita prefers-reduced-motion: reduce renderizando 1 quadro estático e RUÍDO estável sem loop rAF", () => {
    const { putImageData } = mockCanvas2dContext();
    const rafSpy = vi.spyOn(window, "requestAnimationFrame");
    const origMatchMedia = window.matchMedia;

    Object.defineProperty(window, "matchMedia", {
      configurable: true,
      value: (query: string) => ({
        matches: query === "(prefers-reduced-motion: reduce)",
        media: query,
        addEventListener: () => {},
        removeEventListener: () => {},
      }),
    });

    try {
      render(<ArcoRuidoCRT />);
      const portal = screen.getByTestId("arco-ruido-crt");
      const brand = screen.getByTestId("arco-ruido-crt-brand");

      expect(portal).toHaveAttribute("data-crt-phase", "stable");
      expect(brand.style.opacity).toBe("1");
      expect(putImageData).toHaveBeenCalledTimes(1);
      expect(rafSpy).not.toHaveBeenCalled();
    } finally {
      Object.defineProperty(window, "matchMedia", {
        configurable: true,
        value: origMatchMedia,
      });
    }
  });
});
