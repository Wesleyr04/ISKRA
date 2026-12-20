import * as React from "react";
import { fireEvent, render, screen } from "@testing-library/react";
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

vi.mock("next/navigation", () => ({
  useRouter: () => ({ replace: vi.fn(), push: vi.fn() }),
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

  it("apresenta /q/[code] com escolha clara e não bloqueante de localização opcional", () => {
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
  });
});
