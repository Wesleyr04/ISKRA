import * as React from "react";
import { act, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import { ArtworkDetailView } from "@/components/circulation/ArtworkDetailView";
import { CirculationHomeClient } from "@/components/circulation/CirculationHomeClient";
import { VulgoSearchBar } from "@/components/circulation/VulgoSearchBar";
import { DominioClient } from "@/components/dominio/DominioClient";
import type { PublicArtworkDTO } from "@/domain/types/circulation";
import type { DominioOverviewResponse } from "@/domain/types/dominio";
import {
  PREVIEW_PUBLIC_ARTWORKS,
  SEED_NEIGHBORHOODS,
} from "@/repositories/memory/in-memory-circulation.repository";
import { InMemoryVulgoRepository } from "@/repositories/memory/in-memory-vulgo.repository";
import * as vulgoServiceModule from "@/services/vulgo.service";
import { VulgoService } from "@/services/vulgo.service";

const YURA_ARTWORKS: PublicArtworkDTO[] = [
  {
    ...PREVIEW_PUBLIC_ARTWORKS[0],
    id: "art-yura-1",
    slug: "brasa-no-viaduto-1",
    title: "Brasa no Viaduto",
    moral: 14,
    sparks: { total_sparks: 10, unique_visitors: 2, recent_sparks: 10 },
    participant: {
      vulgo: "Yura",
      vulgo_slug: "yura",
      accent_color: "#ff4d2e",
    },
  },
  {
    ...PREVIEW_PUBLIC_ARTWORKS[1],
    id: "art-yura-2",
    slug: "sinal-de-concreto-2",
    title: "Sinal de Concreto",
    moral: 9,
    sparks: { total_sparks: 7, unique_visitors: 1, recent_sparks: 7 },
    participant: {
      vulgo: "Yura",
      vulgo_slug: "yura",
      accent_color: "#ff4d2e",
    },
  },
  {
    ...PREVIEW_PUBLIC_ARTWORKS[2],
    id: "art-kora-1",
    slug: "muro-aberto-3",
    title: "Muro Aberto",
    moral: 4,
    sparks: { total_sparks: 4, unique_visitors: 1, recent_sparks: 4 },
    participant: {
      vulgo: "Kora",
      // Simula registro legado sem vulgo_slug preenchido para validar fallback seguro
      vulgo_slug: "",
      accent_color: "#D0BD65",
    },
  },
];

function createVulgoHarness() {
  const repository = new InMemoryVulgoRepository(
    [
      {
        id: "part-yura",
        vulgo: "Yura",
        vulgo_slug: "yura",
        accent_color: "#ff4d2e",
        status: "active",
        created_at: "2026-12-01T10:00:00.000Z",
        pin_hash: "SUPER_SECRET_SCRYPT_HASH_MUST_NEVER_LEAK",
      },
      {
        id: "part-kora",
        vulgo: "Kora",
        vulgo_slug: "kora",
        accent_color: "#D0BD65",
        status: "active",
        created_at: "2026-12-02T10:00:00.000Z",
        pin_hash: "ANOTHER_SECRET_PIN_HASH_MUST_NEVER_LEAK",
      },
      {
        id: "part-sem-obras",
        vulgo: "Nilo",
        vulgo_slug: "nilo",
        accent_color: "#38BDF8",
        status: "active",
        created_at: "2026-12-03T10:00:00.000Z",
        pin_hash: "THIRD_SECRET_HASH",
      },
    ],
    YURA_ARTWORKS,
    new Map([
      [
        "part-yura",
        [
          {
            id: "nb-barra-funda",
            name: "Barra Funda",
            cityName: "São Paulo",
            citySlug: "sao-paulo",
            stateCode: "SP",
          },
          {
            id: "nb-lapa",
            name: "Lapa",
            cityName: "São Paulo",
            citySlug: "sao-paulo",
            stateCode: "SP",
          },
        ],
      ],
    ])
  );

  return new VulgoService(repository);
}

describe("ISKRA — Descoberta por Vulgo (/api/vulgos, /vulgo/[vulgo_slug] e selos clicáveis)", () => {
  afterEach(() => {
    vi.restoreAllMocks();
  });

  it("GET /api/vulgos?q=... encontra artista pelo vulgo, devolve artworksCount/totalMoral e NUNCA expõe pin_hash", async () => {
    const service = createVulgoHarness();
    vi.spyOn(
      vulgoServiceModule,
      "createProductionVulgoService"
    ).mockReturnValue(service);

    const { GET } = await import("@/app/api/vulgos/route");
    const req = new Request("http://localhost:3000/api/vulgos?q=Yur");
    const res = await GET(req);
    expect(res.status).toBe(200);

    const rawText = await res.text();
    expect(rawText).not.toContain("pin_hash");
    expect(rawText).not.toContain("SUPER_SECRET_SCRYPT_HASH");

    const json = JSON.parse(rawText) as {
      ok: boolean;
      artists: Array<Record<string, unknown>>;
    };
    expect(json.ok).toBe(true);
    expect(json.artists).toHaveLength(1);
    expect(json.artists[0]).toMatchObject({
      vulgo: "Yura",
      vulgoSlug: "yura",
      artworksCount: 2,
      totalMoral: 23,
    });
    expect("pin_hash" in json.artists[0]).toBe(false);

    // Query vazia é rejeitada com HTTP 400
    const badRes = await GET(new Request("http://localhost:3000/api/vulgos?q="));
    expect(badRes.status).toBe(400);
  });

  it("serviço de /vulgo/[vulgo_slug] agrega obras, moral total e bairros dominados, e retorna null para slug inexistente", async () => {
    const service = createVulgoHarness();

    // Resolução case-insensitive e normalizada
    const profile = await service.getPublicProfileBySlug("YURA");
    expect(profile).not.toBeNull();
    expect(profile).toMatchObject({
      vulgo: "Yura",
      vulgoSlug: "yura",
      artworksCount: 2,
      totalMoral: 23,
      dominatedNeighborhoodsCount: 2,
    });
    expect(profile?.dominatedNeighborhoods.map((n) => n.name)).toEqual([
      "Barra Funda",
      "Lapa",
    ]);
    expect(profile?.artworks[0]?.title).toBe("Brasa no Viaduto");
    expect(JSON.stringify(profile)).not.toContain("pin_hash");

    // Perfil existente sem obras publicadas
    const emptyProfile = await service.getPublicProfileBySlug("nilo");
    expect(emptyProfile).not.toBeNull();
    expect(emptyProfile?.artworksCount).toBe(0);
    expect(emptyProfile?.totalMoral).toBe(0);
    expect(emptyProfile?.dominatedNeighborhoodsCount).toBe(0);

    // Slug inexistente retorna null (acionando notFound() na página)
    const missing = await service.getPublicProfileBySlug("vulgo-que-nao-existe");
    expect(missing).toBeNull();
  });

  it("VulgoSearchBar pesquisa com debounce de 250ms, exibe sugestões com contagem de obras, estado vazio e fecha com Escape", async () => {
    vi.useFakeTimers();
    const fetchSpy = vi
      .spyOn(globalThis, "fetch")
      .mockResolvedValueOnce(
        new Response(
          JSON.stringify({
            ok: true,
            artists: [
              {
                id: "part-yura",
                vulgo: "Yura",
                vulgoSlug: "yura",
                accentColor: "#ff4d2e",
                artworksCount: 3,
                totalMoral: 27,
              },
            ],
          }),
          { status: 200, headers: { "Content-Type": "application/json" } }
        )
      )
      .mockResolvedValueOnce(
        new Response(JSON.stringify({ ok: true, artists: [] }), {
          status: 200,
          headers: { "Content-Type": "application/json" },
        })
      );

    try {
      render(<VulgoSearchBar />);
      const input = screen.getByRole("searchbox", {
        name: "Pesquisar artista pelo vulgo",
      });
      // Fonte >= 16px no mobile para evitar auto-zoom no iOS
      expect(input).toHaveClass("text-base");

      fireEvent.change(input, { target: { value: "Yura" } });
      expect(fetchSpy).not.toHaveBeenCalled();

      await act(async () => {
        await vi.advanceTimersByTimeAsync(260);
      });

      expect(fetchSpy).toHaveBeenCalledTimes(1);
      expect(fetchSpy.mock.calls[0]?.[0]).toBe("/api/vulgos?q=Yura");

      const suggestionLink = screen.getByRole("link", { name: /Yura/i });
      expect(suggestionLink).toHaveAttribute("href", "/vulgo/yura");
      expect(suggestionLink).toHaveTextContent("3 obras");

      // Escape fecha o painel
      fireEvent.keyDown(input, { key: "Escape" });
      expect(screen.queryByRole("link", { name: /Yura/i })).not.toBeInTheDocument();

      // Busca sem resultados exibe estado vazio discreto
      fireEvent.change(input, { target: { value: "desconhecido" } });
      await act(async () => {
        await vi.advanceTimersByTimeAsync(260);
      });
      expect(screen.getByText("Nenhum vulgo encontrado.")).toBeInTheDocument();
    } finally {
      vi.useRealTimers();
    }
  });

  it("selos de vulgo na página da obra, nos cartões de /obras e em /dominio apontam para /vulgo/[slug] sem links <a> aninhados", () => {
    // 1. Página individual da obra (`ArtworkDetailView`)
    const { container: detailContainer } = render(
      <ArtworkDetailView artwork={YURA_ARTWORKS[0]} />
    );
    const detailVulgoLink = screen.getByRole("link", { name: "Yura" });
    expect(detailVulgoLink).toHaveAttribute("href", "/vulgo/yura");
    expect(detailContainer.querySelectorAll("a a")).toHaveLength(0);

    // 2. Cartões de obra em `/obras` (`CirculationHomeClient`) — incluindo fallback de slug legado vazio ("Kora" -> "/vulgo/kora")
    const { container: obrasContainer } = render(
      <CirculationHomeClient
        artworks={YURA_ARTWORKS}
        neighborhoods={SEED_NEIGHBORHOODS}
        source="preview"
      />
    );
    expect(obrasContainer.querySelectorAll("a a")).toHaveLength(0);
    const yuraCardLinks = obrasContainer.querySelectorAll('a[href="/vulgo/yura"]');
    expect(yuraCardLinks.length).toBeGreaterThanOrEqual(2);
    const koraFallbackLink = obrasContainer.querySelector('a[href="/vulgo/kora"]');
    expect(koraFallbackLink).toBeInTheDocument();
    expect(obrasContainer.querySelector('a[href*="undefined"]')).toBeNull();

    // 3. `/dominio` (`DominioClient`) — lista fallback de bairros + ranking lateral com links clicáveis
    const mockOverview: DominioOverviewResponse = {
      month: "2026-12",
      scope: "city",
      state: "SP",
      city: "ribeirao-preto",
      has_active_svg_map: false,
      city_map: null,
      active_city_maps: [],
      municipal_cities: [
        {
          state_code: "SP",
          city_slug: "ribeirao-preto",
          city_name: "Ribeirão Preto",
          coverage: "neighborhoods",
        },
      ],
      influence_summary: {
        territorial_influence: 12,
        total_general_influence: 15,
        non_localized_general_influence: 3,
      },
      expansion_summary: {
        distinct_states: 1,
        distinct_cities: 1,
        distinct_neighborhoods: 1,
        by_level: {
          neighborhood: 1,
          city: 1,
          state: 1,
        },
      },
      regions: [
        {
          region_key: "nb-1",
          region_label: "Centro",
          svg_region_id: null,
          total_force: 12,
          dominance_pct: 100,
          intensity_level: "consolidated",
          leader: {
            participant_id: "part-yura",
            vulgo: "Yura",
            vulgo_slug: "yura",
            accent_color: "#ff4d2e",
            force: 12,
          },
        },
      ],
      rankings: [
        {
          participant_id: "part-yura",
          vulgo: "Yura",
          vulgo_slug: "yura",
          accent_color: "#ff4d2e",
          territorial_force: 12,
          dominance_pct: 100,
          distinct_artworks: 2,
          capillarity: 1,
          last_valid_scan_at: "2026-12-21T18:00:00.000Z",
        },
      ],
      source: "preview",
    };

    const { container: dominioContainer } = render(
      <DominioClient
        initialOverview={mockOverview}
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

    const dominioVulgoLinks = dominioContainer.querySelectorAll(
      'a[href="/vulgo/yura"]'
    );
    // Deve aparecer clicável tanto na lista fallback de bairros quanto no ranking lateral
    expect(dominioVulgoLinks.length).toBeGreaterThanOrEqual(2);
    expect(dominioContainer.querySelectorAll("a a")).toHaveLength(0);
  });
});
