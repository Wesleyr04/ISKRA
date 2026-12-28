import * as React from "react";
import { fireEvent, render, screen, waitFor } from "@testing-library/react";
import { describe, expect, it, vi } from "vitest";
import { DominioClient } from "@/components/dominio/DominioClient";
import { QrInteractionClient } from "@/components/dominio/QrInteractionClient";
import { computeDominioOverview } from "@/lib/dominio/ranking";
import { BRAZIL_NATIONAL_SVG_MAP } from "@/lib/dominio/svg-maps";
import {
  PREVIEW_PUBLIC_ARTWORKS,
  SEED_NEIGHBORHOODS,
} from "@/repositories/memory/in-memory-circulation.repository";
import { DEFAULT_CITY_MAPS } from "@/repositories/memory/in-memory-dominio.repository";

const replaceMock = vi.fn();
vi.mock("next/navigation", () => ({
  useRouter: () => ({ replace: replaceMock, push: vi.fn() }),
}));

describe("ISKRA v4.4 — Fase 2: Teste 31 (Mapa SVG 2 Camadas, Névoa de Guerra, Fallback Lista e /q/[code])", () => {
  it("renderiza Mapa Nacional SVG com todas as 27 UFs e alterna para Modo Meu Mapa (Névoa de Guerra)", () => {
    expect(BRAZIL_NATIONAL_SVG_MAP.regions).toHaveLength(27);

    const overview = computeDominioOverview({
      month: "2026-12",
      scope: "br",
      scans: [],
      participants: [],
      neighborhoods: [...SEED_NEIGHBORHOODS],
      cityMaps: [...DEFAULT_CITY_MAPS],
      source: "preview",
    });

    render(
      <DominioClient
        initialOverview={overview}
        initialPassport={{
          month: "2026-12",
          unlocked_state_codes: ["SP", "RJ"],
          unlocked_neighborhood_ids: ["nb-sp-sao-paulo-centro"],
          states_unlocked_count: 2,
          total_states: 27,
          neighborhoods_unlocked_count: 1,
          source: "preview",
        }}
        availableMonths={["2026-12", "2026-11"]}
        neighborhoods={SEED_NEIGHBORHOODS}
      />
    );

    expect(
      screen.getByRole("img", { name: /Brasil — 27 Unidades Federativas/i })
    ).toBeInTheDocument();
    expect(screen.getByText(/2 de 27 estados/i)).toBeInTheDocument();

    const myMapBtn = screen.getByRole("button", { name: /Meu Mapa/i });
    fireEvent.click(myMapBtn);
    expect(myMapBtn).toHaveAttribute("aria-pressed", "true");
    expect(screen.getByText(/Modo Meu Mapa \(Névoa de Guerra\)/i)).toBeInTheDocument();
  });

  it("31. Exibe fallback em lista para cidades sem mapa SVG ativo (ex.: Rio de Janeiro/RJ)", () => {
    const cityWithoutSvgOverview = computeDominioOverview({
      month: "2026-12",
      scope: "city",
      state: "RJ",
      city: "rio-de-janeiro",
      scans: [],
      participants: [],
      neighborhoods: [...SEED_NEIGHBORHOODS],
      cityMaps: [...DEFAULT_CITY_MAPS], // Apenas SP/sao-paulo está ativo
      source: "preview",
    });

    expect(cityWithoutSvgOverview.has_active_svg_map).toBe(false);

    render(
      <DominioClient
        initialOverview={cityWithoutSvgOverview}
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

    expect(
      screen.getByRole("region", { name: /Ranking territorial em lista da cidade/i })
    ).toBeInTheDocument();
    expect(screen.getByText(/Mapa SVG ainda não ativado/i)).toBeInTheDocument();
    expect(screen.getByText("Lapa")).toBeInTheDocument();
  });

  it("apresenta /q/[code] diferenciando permissão negada sem pular automaticamente e navega sem GPS somente ao clicar explicitamente em Continuar sem localização", async () => {
    replaceMock.mockClear();
    const fetchSpy = vi
      .spyOn(globalThis, "fetch")
      .mockResolvedValueOnce(
        new Response(
          JSON.stringify({
            operation_status: "counted",
            artwork_slug: PREVIEW_PUBLIC_ARTWORKS[0].slug,
            counted_for_general_influence: true,
            counted_for_dominio: false,
            rejection_reason: null,
            location_scope: "general",
            season_month: "2026-12",
          }),
          { status: 200, headers: { "Content-Type": "application/json" } }
        )
      );

    // Simula navegador onde usuário recusa permissão de GPS (code = 1)
    const origGeo = navigator.geolocation;
    Object.defineProperty(navigator, "geolocation", {
      configurable: true,
      value: {
        getCurrentPosition: (
          _ok: PositionCallback,
          err?: PositionErrorCallback
        ) => {
          err?.({ code: 1, message: "Permission denied" } as GeolocationPositionError);
        },
      },
    });

    try {
      render(
        <QrInteractionClient
          qrCode={PREVIEW_PUBLIC_ARTWORKS[0].qr_code}
          artwork={PREVIEW_PUBLIC_ARTWORKS[0]}
          geolocationTimeoutMs={10000}
        />
      );

      expect(
        screen.getByRole("button", { name: /Compartilhar localização/i })
      ).toBeInTheDocument();
      expect(
        screen.getByRole("button", { name: /Continuar sem localização/i })
      ).toBeInTheDocument();
      expect(
        screen.getByRole("link", { name: /Abrir página da obra diretamente/i })
      ).toHaveAttribute("href", `/obra/${PREVIEW_PUBLIC_ARTWORKS[0].slug}`);

      // Ao clicar em Compartilhar localização com permissão negada, NÃO avança automaticamente
      fireEvent.click(
        screen.getByRole("button", { name: /Compartilhar localização/i })
      );

      await waitFor(() => {
        expect(screen.getByRole("alert")).toHaveTextContent(/ícone de cadeado/i);
      });
      expect(screen.getByRole("button", { name: /Tentar novamente/i })).toBeInTheDocument();
      expect(fetchSpy).not.toHaveBeenCalled();
      expect(replaceMock).not.toHaveBeenCalled();

      // Somente ao clicar explicitamente em Continuar sem localização envia without_location e navega
      fireEvent.click(
        screen.getByRole("button", { name: /Continuar sem localização/i })
      );

      await waitFor(() => {
        expect(replaceMock).toHaveBeenCalledWith(
          `/obra/${PREVIEW_PUBLIC_ARTWORKS[0].slug}`
        );
      });

      expect(fetchSpy).toHaveBeenCalledWith(
        `/api/qr/${encodeURIComponent(PREVIEW_PUBLIC_ARTWORKS[0].qr_code)}/interaction`,
        expect.objectContaining({
          method: "POST",
          cache: "no-store",
          body: JSON.stringify({
            mode: "without_location",
            reason: "not_requested",
          }),
        })
      );
    } finally {
      Object.defineProperty(navigator, "geolocation", {
        configurable: true,
        value: origGeo,
      });
      fetchSpy.mockRestore();
    }
  });

  it("exibe cidades em cobertura municipal (location_scope = 'city', ex.: Guaíra/SP) no seletor da Camada 2 e em modo municipal sem SVG", () => {
    const fetchSpy = vi.spyOn(globalThis, "fetch");

    const municipalOnlyOverview = computeDominioOverview({
      month: "2026-12",
      scope: "city",
      state: "SP",
      city: "guaira",
      scans: [
        {
          id: "scan-guaira-1",
          artwork_id: "art-1",
          participant_id: "p-guaira",
          origin_neighborhood_id: SEED_NEIGHBORHOODS[0].id,
          detected_neighborhood_id: null,
          detected_city_slug: "guaira",
          detected_state_code: "SP",
          location_scope: "city",
          location_status: "verified",
          accuracy_meters: 20,
          season_month: "2026-12",
          session_hash: "a".repeat(64),
          counted_for_general_influence: true,
          counted_for_dominio: true,
          rejection_reason: null,
          created_at: "2026-12-18T12:00:00.000Z",
        },
      ],
      participants: [
        {
          id: "p-guaira",
          vulgo: "Brisa do Interior",
          vulgo_slug: "brisa-do-interior",
          accent_color: "#D0BD65",
          status: "active",
          created_at: "2026-12-01T00:00:00.000Z",
        },
      ],
      neighborhoods: [...SEED_NEIGHBORHOODS],
      cityMaps: [...DEFAULT_CITY_MAPS],
      cityBoundaries: [
        { state_code: "SP", city_slug: "guaira" },
        { state_code: "SP", city_slug: "barretos" },
        { state_code: "SP", city_slug: "colina" },
        { state_code: "SP", city_slug: "franca" },
      ],
      source: "preview",
    });

    expect(municipalOnlyOverview.has_active_svg_map).toBe(false);
    expect(municipalOnlyOverview.regions).toHaveLength(0);
    expect(municipalOnlyOverview.rankings).toHaveLength(1);
    expect(
      municipalOnlyOverview.municipal_cities?.some(
        (c) => c.city_slug === "guaira" && c.coverage === "city_only"
      )
    ).toBe(true);

    render(
      <DominioClient
        initialOverview={municipalOnlyOverview}
        initialPassport={{
          month: "2026-12",
          unlocked_state_codes: ["SP"],
          unlocked_neighborhood_ids: [],
          states_unlocked_count: 1,
          total_states: 27,
          neighborhoods_unlocked_count: 0,
          source: "preview",
        }}
        availableMonths={["2026-12"]}
        neighborhoods={SEED_NEIGHBORHOODS}
      />
    );

    const cityCombobox = screen.getByRole("combobox", {
      name: "Selecionar cidade na Camada 2",
    });
    expect(cityCombobox).toHaveValue("Guaíra (SP) · Municipal");
    fireEvent.focus(cityCombobox);
    expect(screen.getByRole("option", { name: /Guaíra \(SP\).*Municipal/i })).toBeInTheDocument();
    expect(screen.getByRole("option", { name: /Barretos \(SP\).*Municipal/i })).toBeInTheDocument();
    expect(screen.getByRole("option", { name: /Colina \(SP\).*Municipal/i })).toBeInTheDocument();
    expect(screen.getByRole("option", { name: /Franca \(SP\).*Municipal/i })).toBeInTheDocument();

    expect(screen.getByText(/Cobertura municipal \(Guaíra \/ SP\)/i)).toBeInTheDocument();
    expect(screen.getByText(/Modo Municipal · Sem SVG/i)).toBeInTheDocument();
    expect(screen.getAllByText("Brisa do Interior").length).toBeGreaterThanOrEqual(1);
    // Não deve tentar buscar nenhum SVG inexistente
    expect(fetchSpy).not.toHaveBeenCalled();

    fetchSpy.mockRestore();
  });

  it("exibe temporada legível (Dez 2026), EXPANSÃO sem abreviação 'br' e atalho para SP no estado zerado", () => {
    const emptyOverview = computeDominioOverview({
      month: "2026-12",
      scope: "br",
      scans: [],
      participants: [],
      neighborhoods: [...SEED_NEIGHBORHOODS],
      cityMaps: [...DEFAULT_CITY_MAPS],
      source: "preview",
    });

    render(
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

    expect(screen.getAllByText(/Dezembro de 2026/i).length).toBeGreaterThanOrEqual(1);
    expect(screen.getByText("Força Territorial")).toBeInTheDocument();
    expect(screen.getByText("Influência Geral")).toBeInTheDocument();
    expect(screen.getByText(/Influência geral não localizada/i)).toBeInTheDocument();
    expect(screen.queryByText(/Moral/i)).not.toBeInTheDocument();
    expect(screen.getByText("0 estados · 0 cidades · 0 bairros")).toBeInTheDocument();
    expect(screen.getByText(/Como funciona/i)).toBeInTheDocument();
    expect(screen.getByText(/Nenhuma marca registrada aqui ainda/i)).toBeInTheDocument();
  });
});
