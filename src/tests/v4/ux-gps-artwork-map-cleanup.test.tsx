import fs from "node:fs";
import path from "node:path";
import * as React from "react";
import { fireEvent, render, screen, waitFor } from "@testing-library/react";
import { describe, expect, it } from "vitest";
import { ArtworkDetailView } from "@/components/circulation/ArtworkDetailView";
import { DominioClient } from "@/components/dominio/DominioClient";
import { DominioHexMap } from "@/components/dominio/DominioHexMap";
import { requestDeviceGeolocation } from "@/lib/geo/client-geolocation";
import { computeDominioOverview } from "@/lib/dominio/ranking";
import {
  PREVIEW_PUBLIC_ARTWORKS,
  SEED_NEIGHBORHOODS,
} from "@/repositories/memory/in-memory-circulation.repository";
import { DEFAULT_CITY_MAPS } from "@/repositories/memory/in-memory-dominio.repository";

describe("ISKRA — UX/UI, Fluxo de GPS, Ordem da Obra, Z-Index Leaflet e Tom de Voz", () => {
  it("1. requestDeviceGeolocation invoca getCurrentPosition sincronamente (maximumAge: 0), valida HTTPS/Permissions-Policy e diferencia code 1/2/3", async () => {
    // Confirma que next.config.ts libera geolocation=(self) (nunca geolocation=())
    const nextConfigCode = fs.readFileSync(
      path.join(process.cwd(), "next.config.ts"),
      "utf8"
    );
    expect(nextConfigCode).toContain("geolocation=(self)");
    expect(nextConfigCode).not.toContain("geolocation=()");

    const origGeo = navigator.geolocation;
    const origSecure = window.isSecureContext;
    const calls: PositionOptions[] = [];

    // Caso 0: contexto HTTP não seguro -> aviso honesto de HTTPS sem acusar bloqueio do usuário
    Object.defineProperty(window, "isSecureContext", {
      configurable: true,
      value: false,
    });
    const insecureOutcome = await requestDeviceGeolocation({ timeoutMs: 12000 });
    expect(insecureOutcome.ok).toBe(false);
    if (!insecureOutcome.ok) {
      expect(insecureOutcome.kind).toBe("insecure_context");
      expect(insecureOutcome.serverReason).toBe("unavailable");
      expect(insecureOutcome.message).toMatch(/HTTPS/i);
      expect(insecureOutcome.message).not.toMatch(/bloqueada/i);
    }

    Object.defineProperty(window, "isSecureContext", {
      configurable: true,
      value: true,
    });

    // Caso A: code === 1 por recusa real + verificação de invocação estritamente síncrona no tick atual
    let calledSynchronously = false;
    Object.defineProperty(navigator, "geolocation", {
      configurable: true,
      value: {
        getCurrentPosition: (
          _ok: PositionCallback,
          err?: PositionErrorCallback,
          opts?: PositionOptions
        ) => {
          calledSynchronously = true;
          if (opts) calls.push(opts);
          err?.({ code: 1, message: "User denied Geolocation" } as GeolocationPositionError);
        },
      },
    });

    try {
      const deniedPromise = requestDeviceGeolocation({ timeoutMs: 12000 });
      expect(calledSynchronously).toBe(true);
      const denied = await deniedPromise;
      expect(denied.ok).toBe(false);
      if (!denied.ok) {
        expect(denied.kind).toBe("permission_denied");
        expect(denied.serverReason).toBe("denied");
        expect(denied.message).toMatch(/ícone de cadeado/i);
        expect(denied.message).toMatch(/Chrome ou Safari/i);
      }
      expect(calls).toHaveLength(1);
      expect(calls[0]).toMatchObject({
        enableHighAccuracy: true,
        timeout: 12000,
        maximumAge: 0,
      });

      // Caso A2: erro de Permissions-Policy -> indisponibilidade técnica (nunca recusa do usuário)
      Object.defineProperty(navigator, "geolocation", {
        configurable: true,
        value: {
          getCurrentPosition: (
            _ok: PositionCallback,
            err?: PositionErrorCallback
          ) => {
            err?.({
              code: 1,
              message:
                "Geolocation has been disabled in this document by permissions policy.",
            } as GeolocationPositionError);
          },
        },
      });
      const policyErr = await requestDeviceGeolocation({ timeoutMs: 12000 });
      expect(policyErr.ok).toBe(false);
      if (!policyErr.ok) {
        expect(policyErr.kind).toBe("policy_blocked");
        expect(policyErr.serverReason).toBe("unavailable");
      }

      // Caso B: 1ª tentativa (highAccuracy) dá timeout (code 3) -> 2ª tentativa (enableHighAccuracy: false) consegue posição!
      calls.length = 0;
      Object.defineProperty(navigator, "geolocation", {
        configurable: true,
        value: {
          getCurrentPosition: (
            ok: PositionCallback,
            err?: PositionErrorCallback,
            opts?: PositionOptions
          ) => {
            if (opts) calls.push(opts);
            if (opts?.enableHighAccuracy) {
              err?.({ code: 3, message: "Timeout" } as GeolocationPositionError);
            } else {
              ok({
                coords: { latitude: -23.55, longitude: -46.63, accuracy: 45 },
              } as GeolocationPosition);
            }
          },
        },
      });

      const recovered = await requestDeviceGeolocation({ timeoutMs: 12000 });
      expect(recovered.ok).toBe(true);
      expect(calls).toHaveLength(2);
      expect(calls[0]?.enableHighAccuracy).toBe(true);
      expect(calls[1]?.enableHighAccuracy).toBe(false);

      // Caso C: ambas falham com sinal fraco -> erro canRetry=true
      calls.length = 0;
      Object.defineProperty(navigator, "geolocation", {
        configurable: true,
        value: {
          getCurrentPosition: (
            _ok: PositionCallback,
            err?: PositionErrorCallback,
            opts?: PositionOptions
          ) => {
            if (opts) calls.push(opts);
            err?.({ code: 2, message: "Unavailable" } as GeolocationPositionError);
          },
        },
      });

      const signalErr = await requestDeviceGeolocation({ timeoutMs: 12000 });
      expect(signalErr.ok).toBe(false);
      if (!signalErr.ok) {
        expect(signalErr.kind).toBe("signal_unavailable");
        expect(signalErr.serverReason).toBe("unavailable");
        expect(signalErr.canRetry).toBe(true);
        expect(signalErr.message).toMatch(/Sinal de GPS indisponível/i);
      }
      expect(calls).toHaveLength(2);
    } finally {
      Object.defineProperty(navigator, "geolocation", {
        configurable: true,
        value: origGeo,
      });
      Object.defineProperty(window, "isSecureContext", {
        configurable: true,
        value: origSecure,
      });
    }
  });

  it("2. Página da obra segue ordem Imagem -> Áudio compacto -> Cabeçalho (pin inline shrink-0) -> Barra de ações com formulário recolhido por padrão", () => {
    const artworkWithAudio = {
      ...PREVIEW_PUBLIC_ARTWORKS[0],
      audio: { url: "/audio/faixa.mp3", title: "Ambiente da Rua" },
    };

    const { container } = render(<ArtworkDetailView artwork={artworkWithAudio} />);

    const media = screen.getByTestId("artwork-media-frame");
    const audio = screen.getByTestId("artwork-audio-player");
    const heading = screen.getByRole("heading", { name: artworkWithAudio.title });
    const locationLine = screen.getByTestId("artwork-location-line");
    const pinBtn = screen.getByRole("button", { name: /^Alfinetar$/i });

    // Ordem no DOM: Imagem -> Áudio -> Título -> Localização -> Botão Alfinetar
    expect(
      media.compareDocumentPosition(audio) & Node.DOCUMENT_POSITION_FOLLOWING
    ).toBeTruthy();
    expect(
      audio.compareDocumentPosition(heading) & Node.DOCUMENT_POSITION_FOLLOWING
    ).toBeTruthy();
    expect(
      heading.compareDocumentPosition(pinBtn) & Node.DOCUMENT_POSITION_FOLLOWING
    ).toBeTruthy();

    // Pin de localização alinhado horizontalmente com shrink-0 no ícone
    expect(locationLine).toHaveClass("flex", "items-center", "gap-1.5");
    const mapPinSvg = locationLine.querySelector("svg");
    expect(mapPinSvg).toHaveClass("shrink-0");

    // Formulário de alfinete recolhido por padrão; só abre ao clicar em "Alfinetar"
    expect(screen.queryByTestId("pin-composer-form")).not.toBeInTheDocument();
    fireEvent.click(pinBtn);
    expect(screen.getByTestId("pin-composer-form")).toBeInTheDocument();
    expect(
      screen.getByPlaceholderText(
        "Deixe um rastro ou um recado pro próximo que passar por aqui..."
      )
    ).toBeInTheDocument();
    expect(
      screen.getByText(
        "Sua localização exata nunca é salva — apenas a região aproximada (~750 m)."
      )
    ).toBeInTheDocument();

    // Imagem não usa moldura cinza claro
    expect(container.querySelector(".bg-zinc-200")).toBeNull();
  });

  it("3. Mapa Leaflet isola z-index (isolate z-0), remove botões longos 'Explorar [Cidade]' e aplica linguagem direta + perfil Vulgo sem redundância", async () => {
    render(
      <DominioHexMap
        cityName="Guaíra"
        stateCode="SP"
        cityCenter={{ lat: -20.3186, lng: -48.3114 }}
        hexCells={[]}
        month="2026-12"
      />
    );

    const mapWrapper = screen.getByTestId("dominio-hex-map-wrapper");
    expect(mapWrapper).toHaveClass("isolate", "z-0");
    expect(
      screen.getByText(
        "Sua localização exata nunca é salva — apenas a região aproximada (~750 m)."
      )
    ).toBeInTheDocument();

    // Em DominioClient, selecionar estado sem marca exibe texto direto e busca compacta (sem lista de botões "Explorar ...")
    const emptyOverview = computeDominioOverview({
      month: "2026-12",
      scope: "br",
      scans: [],
      participants: [],
      neighborhoods: [...SEED_NEIGHBORHOODS],
      cityMaps: [...DEFAULT_CITY_MAPS],
      source: "preview",
    });

    const { container } = render(
      <DominioClient
        initialOverview={emptyOverview}
        initialPassport={{
          month: "2026-12",
          unlocked_state_codes: [],
          unlocked_neighborhood_ids: [],
          states_unlocked_count: 0,
          total_states: 27,
          neighborhoods_unlocked_count: 0,
          source: "preview",
        }}
        availableMonths={["2026-12"]}
        neighborhoods={SEED_NEIGHBORHOODS}
      />
    );

    const spGroup = container.querySelector('path[data-region-id="SP"]')?.parentElement;
    fireEvent.click(spGroup!);

    await waitFor(() => {
      expect(
        screen.getAllByText(/Nenhuma marca registrada aqui ainda\./i).length
      ).toBeGreaterThanOrEqual(1);
    });
    expect(
      screen.queryByRole("button", { name: /^Explorar São Paulo$/i })
    ).not.toBeInTheDocument();
    expect(
      screen.getByRole("combobox", { name: /Buscar cidade em São Paulo/i })
    ).toBeInTheDocument();

    // Bloco discreto "NA RUA" abaixo do mapa com sugestões abertas (sem "regras" nem "modos de disputa")
    const naRuaBlock = screen.getByTestId("dominio-na-rua-block");
    expect(naRuaBlock).toHaveTextContent("NA RUA");
    expect(naRuaBlock).toHaveTextContent(
      "O mapa só registra. O que você faz com ele é por sua conta."
    );
    expect(naRuaBlock).toHaveTextContent("Sozinho:");
    expect(naRuaBlock).toHaveTextContent("X1:");
    expect(naRuaBlock).toHaveTextContent("Em grupo:");
    expect(naRuaBlock).toHaveTextContent("Mesmo ponto:");

    // Perfil /vulgo/[vulgo_slug] unifica Artista/Vulgo sem "ARTISTA · VULGO" nem @slug duplicado
    const vulgoPageCode = fs.readFileSync(
      path.join(process.cwd(), "src/app/vulgo/[vulgo_slug]/page.tsx"),
      "utf8"
    );
    expect(vulgoPageCode).not.toContain("ARTISTA · VULGO");
    expect(vulgoPageCode).not.toContain("@{profile.vulgoSlug}");
    expect(vulgoPageCode).toContain("<span>VULGO</span>");

    // globals.css isola .iskra-leaflet-map com z-index: 0
    const css = fs.readFileSync(
      path.join(process.cwd(), "src/app/globals.css"),
      "utf8"
    );
    expect(css).toContain("isolation: isolate;");
    expect(css).toContain("z-index: 0 !important;");
  });
});
