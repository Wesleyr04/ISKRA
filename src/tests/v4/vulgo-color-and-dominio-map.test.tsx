import fs from "node:fs";
import path from "node:path";
import * as React from "react";
import { fireEvent, render, screen, within } from "@testing-library/react";
import { describe, expect, it, vi } from "vitest";
import { VulgoColorPicker } from "@/components/circulation/VulgoColorPicker";
import { DominioClient } from "@/components/dominio/DominioClient";
import { DominioMapSvg } from "@/components/dominio/DominioMapSvg";
import {
  accentColorInputSchema,
  updateParticipantColorSchema,
} from "@/domain/schemas/circulation.schema";
import type { Participant } from "@/domain/types/circulation";
import type { QrScanRecord } from "@/domain/types/dominio";
import {
  computeDominioFillOpacity,
  VULGO_COLOR_PALETTE,
} from "@/lib/circulation/vulgo-palette";
import {
  computeMoralPercentage,
  computeMoralPoints,
  MORAL_WEIGHT_ACTIVE_ARTWORK,
  MORAL_WEIGHT_INTERACTION,
  MORAL_WEIGHT_QR_ACCESS,
} from "@/lib/dominio/moral-formula";
import { computeDominioOverview } from "@/lib/dominio/ranking";
import {
  BRAZIL_NATIONAL_SVG_MAP,
  buildShareableDominioCardSvg,
} from "@/lib/dominio/svg-maps";
import { SEED_NEIGHBORHOODS } from "@/repositories/memory/in-memory-circulation.repository";
import { DEFAULT_CITY_MAPS } from "@/repositories/memory/in-memory-dominio.repository";

const PARTICIPANTS: Participant[] = [
  {
    id: "p-yura",
    vulgo: "Yura",
    vulgo_slug: "yura",
    accent_color: "#22c55e",
    status: "active",
    created_at: "2026-12-01T10:00:00.000Z",
  },
  {
    id: "p-dcontra",
    vulgo: "Dcontra",
    vulgo_slug: "dcontra",
    accent_color: "#a855f7",
    status: "active",
    created_at: "2026-12-01T11:00:00.000Z",
  },
  {
    id: "p-kora",
    vulgo: "Kora",
    vulgo_slug: "kora",
    accent_color: "#eab308",
    status: "active",
    created_at: "2026-12-01T12:00:00.000Z",
  },
];

function makeScan(params: {
  id: string;
  participant_id: string;
  artwork_id: string;
  state: string;
  city?: string | null;
  nb?: string | null;
}): QrScanRecord {
  return {
    id: params.id,
    artwork_id: params.artwork_id,
    participant_id: params.participant_id,
    origin_neighborhood_id: "nb-sp-sao-paulo-centro",
    detected_neighborhood_id: params.nb ?? null,
    detected_city_slug: params.city ?? null,
    detected_state_code: params.state,
    location_scope: params.nb ? "neighborhood" : params.city ? "city" : "state",
    location_status: "verified",
    accuracy_meters: 25,
    season_month: "2026-12",
    session_hash: `sess-${params.id}`,
    counted_for_general_influence: true,
    counted_for_dominio: true,
    rejection_reason: null,
    created_at: "2026-12-20T15:00:00.000Z",
  };
}

describe("ISKRA — Cor do Vulgo e Preenchimento Territorial por Moral nos Mapas SVG (DOMÍNIO)", () => {
  it("1. Valida paleta curada de 12 cores no backend (rejeita cores escuras/fora da lista) e renderiza VulgoColorPicker", () => {
    expect(VULGO_COLOR_PALETTE).toHaveLength(12);

    // Rejeita cores escuras e arbitrárias
    expect(accentColorInputSchema.safeParse("#000000").success).toBe(false);
    expect(accentColorInputSchema.safeParse("#111111").success).toBe(false);
    expect(accentColorInputSchema.safeParse("#123456").success).toBe(false);
    expect(
      updateParticipantColorSchema.safeParse({ accent_color: "#0b0b0b" }).success
    ).toBe(false);

    // Aceita cores válidas da paleta (normalizando para lowercase)
    const parsedOk = updateParticipantColorSchema.safeParse({
      accent_color: "#22C55E",
      vulgo: "Yura",
      pin: "1234",
    });
    expect(parsedOk.success).toBe(true);
    if (parsedOk.success) {
      expect(parsedOk.data.accent_color).toBe("#22c55e");
    }

    // Seletor compacto de bolinhas
    const onChange = vi.fn();
    render(<VulgoColorPicker value="#d9483b" onChange={onChange} />);
    const buttons = screen.getAllByRole("button");
    expect(buttons).toHaveLength(12);
    fireEvent.click(screen.getByRole("button", { name: /Cor Verde/i }));
    expect(onChange).toHaveBeenCalledWith("#22c55e");
  });

  it("2. Pinta territórios com cor do líder, opacidade 0.20..0.85, stroke 0.9, empate exato neutro (#a3a3a3) e tooltip detalhado", () => {
    // SP: Yura 3 (75%) vs Dcontra 1 (25%) -> líder claro Yura (#22c55e)
    // RJ: Dcontra 2 (50%) vs Kora 2 (50%) -> empate exato no 1º lugar (neutro + borda #a3a3a3)
    const scans: QrScanRecord[] = [
      makeScan({ id: "s1", participant_id: "p-yura", artwork_id: "a1", state: "SP" }),
      makeScan({ id: "s2", participant_id: "p-yura", artwork_id: "a1", state: "SP" }),
      makeScan({ id: "s3", participant_id: "p-yura", artwork_id: "a1", state: "SP" }),
      makeScan({ id: "s4", participant_id: "p-dcontra", artwork_id: "a2", state: "SP" }),
      makeScan({ id: "s5", participant_id: "p-dcontra", artwork_id: "a2", state: "RJ" }),
      makeScan({ id: "s6", participant_id: "p-dcontra", artwork_id: "a2", state: "RJ" }),
      makeScan({ id: "s7", participant_id: "p-kora", artwork_id: "a3", state: "RJ" }),
      makeScan({ id: "s8", participant_id: "p-kora", artwork_id: "a3", state: "RJ" }),
    ];

    const overview = computeDominioOverview({
      month: "2026-12",
      scope: "br",
      state: null,
      city: null,
      scans,
      participants: PARTICIPANTS,
      neighborhoods: SEED_NEIGHBORHOODS,
      cityMaps: DEFAULT_CITY_MAPS,
      source: "preview",
    });

    const spRegion = overview.regions.find((r) => r.region_key === "SP");
    const rjRegion = overview.regions.find((r) => r.region_key === "RJ");
    const mgRegion = overview.regions.find((r) => r.region_key === "MG");

    expect(spRegion?.is_tied).toBe(false);
    expect(spRegion?.dominance_pct).toBe(75);
    expect(spRegion?.participants).toHaveLength(2);
    expect(rjRegion?.is_tied).toBe(true);
    expect(rjRegion?.participants).toHaveLength(2);
    expect(mgRegion?.total_force).toBe(0);

    const { container } = render(
      <DominioMapSvg
        mapDef={BRAZIL_NATIONAL_SVG_MAP}
        regions={overview.regions}
        mode="dominio"
        unlockedIds={new Set()}
        selectedRegionId={null}
        onSelectRegion={vi.fn()}
        month="2026-12"
      />
    );

    const spPath = container.querySelector('path[data-region-id="SP"]');
    const rjPath = container.querySelector('path[data-region-id="RJ"]');
    const mgPath = container.querySelector('path[data-region-id="MG"]');

    // SP: fill = #22c55e, fill-opacity = 0.20 + 0.75 * 0.65 = 0.688, stroke = #22c55e (stroke-opacity 0.9)
    expect(spPath).toHaveAttribute("fill", "#22c55e");
    expect(spPath).toHaveAttribute(
      "fill-opacity",
      String(computeDominioFillOpacity(75))
    );
    expect(spPath).toHaveAttribute("stroke", "#22c55e");
    expect(spPath).toHaveAttribute("stroke-opacity", "0.9");

    // RJ (empate exato): neutro escuro (#1A1A22) com borda #a3a3a3 (sem listras/mistura)
    expect(rjPath).toHaveAttribute("data-tied", "true");
    expect(rjPath).toHaveAttribute("fill", "#1A1A22");
    expect(rjPath).toHaveAttribute("stroke", "#a3a3a3");

    // MG (sem moral): neutro escuro
    expect(mgPath).toHaveAttribute("fill", "#1A1A22");

    // Legenda exata: COR = NOME LÍDER · OPACIDADE = % MORAL
    expect(screen.getByTestId("dominio-map-legend")).toHaveTextContent(
      "COR = NOME LÍDER · OPACIDADE = % MORAL"
    );

    // Hover sobre SP exibe apenas Nome líder + % Moral (sem força total nem lista paralela)
    fireEvent.mouseEnter(spPath!.parentElement!);
    const tooltip = screen.getByTestId("dominio-map-hover-tooltip");
    expect(within(tooltip).getByText("São Paulo")).toBeInTheDocument();
    expect(within(tooltip).getByText("Yura")).toHaveStyle({ color: "#22c55e" });
    expect(tooltip).toHaveTextContent("75%");
    expect(tooltip).not.toHaveTextContent(/força/i);
    expect(within(tooltip).queryByText("Dcontra")).not.toBeInTheDocument();

    // Exportação Card SVG preserva exatamente fill, fill-opacity, stroke e empate (#a3a3a3)
    const exportedSvg = buildShareableDominioCardSvg({
      mapDef: BRAZIL_NATIONAL_SVG_MAP,
      regions: overview.regions,
      month: "2026-12",
      mode: "dominio",
      unlockedIds: new Set(),
      territorialTotal: overview.influence_summary.territorial_influence,
    });
    expect(exportedSvg).toContain(
      `fill="#22c55e" fill-opacity="${computeDominioFillOpacity(75)}" stroke="#22c55e" stroke-opacity="0.9"`
    );
    expect(exportedSvg).toContain(
      `fill="#16161B" fill-opacity="1" stroke="#a3a3a3" stroke-opacity="0.9"`
    );
  });

  it("3. DominioClient exibe Ranking com cores de cada vulgo, detalhes da disputa ao clicar na região e painel 'Cor do vulgo'", () => {
    const scans: QrScanRecord[] = [
      makeScan({ id: "c1", participant_id: "p-yura", artwork_id: "a1", state: "SP" }),
      makeScan({ id: "c2", participant_id: "p-yura", artwork_id: "a1", state: "SP" }),
      makeScan({ id: "c3", participant_id: "p-dcontra", artwork_id: "a2", state: "SP" }),
    ];
    const overview = computeDominioOverview({
      month: "2026-12",
      scope: "br",
      state: null,
      city: null,
      scans,
      participants: PARTICIPANTS,
      neighborhoods: SEED_NEIGHBORHOODS,
      cityMaps: DEFAULT_CITY_MAPS,
      source: "preview",
    });

    const { container } = render(
      <DominioClient
        initialOverview={overview}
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

    // Ranking exibe apenas posição, cor, Nome e % Moral com rótulo "Moral em circulação (%)" (zero "força" ou "obras")
    const rankingAside = screen.getByLabelText("Classificação mensal do DOMÍNIO");
    expect(rankingAside).toHaveTextContent("Moral em circulação (%)");
    expect(rankingAside).toHaveTextContent("01");
    expect(rankingAside).toHaveTextContent("02");
    expect(rankingAside).toHaveTextContent("66.7%");
    expect(rankingAside).toHaveTextContent("33.3%");
    expect(rankingAside).not.toHaveTextContent(/força/i);
    expect(rankingAside).not.toHaveTextContent(/\bobras?\b/i);
    expect(within(rankingAside).getByRole("link", { name: "Yura" })).toHaveStyle({
      color: "#22c55e",
    });
    expect(
      within(rankingAside).getByRole("link", { name: "Dcontra" })
    ).toHaveStyle({ color: "#a855f7" });

    // Confirma que SupabaseDominioRepository usa as RPCs de CTEs e pesos oficiais (10, 3, 0.5)
    const repoCode = fs.readFileSync(
      path.join(
        process.cwd(),
        "src/repositories/supabase/supabase-dominio.repository.ts"
      ),
      "utf8"
    );
    expect(repoCode).toContain("get_dominio_moral_rankings");
    expect(repoCode).toContain("get_dominio_moral_by_region");
    expect(repoCode).toContain("MORAL_WEIGHT_QR_ACCESS");
    expect(repoCode).toContain("MORAL_WEIGHT_ACTIVE_ARTWORK");
    expect(repoCode).toContain("MORAL_WEIGHT_INTERACTION");
    expect(repoCode).toContain('.eq("status", "published")');
    expect(repoCode).toContain('.eq("status", "active")');

    // Valida fórmula definitiva: (qr * 10) + (obras * 3) + (interacoes * 0.5) e divisão por zero = 0
    expect(MORAL_WEIGHT_QR_ACCESS).toBe(10);
    expect(MORAL_WEIGHT_ACTIVE_ARTWORK).toBe(3);
    expect(MORAL_WEIGHT_INTERACTION).toBe(0.5);
    expect(
      computeMoralPoints({ qrAccesses: 1, activeArtworks: 1, interactions: 2 })
    ).toBe(14);
    expect(
      computeMoralPoints({ qrAccesses: 0, activeArtworks: 2, interactions: 4 })
    ).toBe(8);
    expect(computeMoralPercentage(10, 16)).toBe(62.5);
    expect(computeMoralPercentage(0, 0)).toBe(0);

    // Valida agregação ponderada no computeDominioOverview (QR +10 vs Obra +3 vs Interação +0.5)
    const weightedOverview = computeDominioOverview({
      month: "2026-12",
      scope: "br",
      state: null,
      city: null,
      scans: [
        {
          ...makeScan({ id: "w-qr", participant_id: "p-yura", artwork_id: "a1", state: "SP" }),
          moral_weight: MORAL_WEIGHT_QR_ACCESS, // +10
        },
        {
          ...makeScan({ id: "w-art", participant_id: "p-dcontra", artwork_id: "a2", state: "SP" }),
          moral_weight: MORAL_WEIGHT_ACTIVE_ARTWORK, // +3
        },
        {
          ...makeScan({ id: "w-art2", participant_id: "p-dcontra", artwork_id: "a3", state: "SP" }),
          moral_weight: MORAL_WEIGHT_ACTIVE_ARTWORK, // +3 -> total 6
        },
      ],
      participants: PARTICIPANTS,
      neighborhoods: SEED_NEIGHBORHOODS,
      cityMaps: DEFAULT_CITY_MAPS,
      source: "preview",
    });
    // Yura: 10/16 = 62.5% | Dcontra: 6/16 = 37.5%
    expect(weightedOverview.rankings[0]?.vulgo).toBe("Yura");
    expect(weightedOverview.rankings[0]?.dominance_pct).toBe(62.5);
    expect(weightedOverview.rankings[1]?.vulgo).toBe("Dcontra");
    expect(weightedOverview.rankings[1]?.dominance_pct).toBe(37.5);

    // Confirma migration SQL 202701020003 com CTEs separadas e pesos exatos
    const moralRpcSql = fs.readFileSync(
      path.join(
        process.cwd(),
        "supabase/migrations/202701020003_ruido_moral_formula_rpc.sql"
      ),
      "utf8"
    );
    expect(moralRpcSql).toContain("CREATE OR REPLACE FUNCTION public.get_dominio_moral_rankings");
    expect(moralRpcSql).toContain("CREATE OR REPLACE FUNCTION public.get_dominio_moral_by_region");
    expect(moralRpcSql).toContain("qr_agg AS (");
    expect(moralRpcSql).toContain("artworks_agg AS (");
    expect(moralRpcSql).toContain("pins_agg AS (");
    expect(moralRpcSql).toContain("collections_agg AS (");
    expect(moralRpcSql).toContain("* 10.0");
    expect(moralRpcSql).toContain("* 3.0");
    expect(moralRpcSql).toContain("* 0.5");
    expect(moralRpcSql).toContain("a.status = 'published'");
    expect(moralRpcSql).toContain("p.status = 'active'");

    // Clique em SP abre painel de detalhes com disputa completa dos vulgos presentes
    const spGroup = container.querySelector('path[data-region-id="SP"]')?.parentElement;
    fireEvent.click(spGroup!);
    const detailPanel = screen.getByTestId("dominio-selected-region-detail");
    expect(within(detailPanel).getByText("São Paulo")).toBeInTheDocument();
    expect(within(detailPanel).getByText(/Disputa por espaço nesta região/i)).toBeInTheDocument();
    expect(within(detailPanel).getAllByText("Yura").length).toBeGreaterThan(0);
    expect(within(detailPanel).getByText("Dcontra")).toHaveStyle({ color: "#a855f7" });

    // Abre painel "Cor do vulgo" para alteração via vulgo + PIN
    fireEvent.click(screen.getByRole("button", { name: /Cor do vulgo/i }));
    expect(screen.getByText("Alterar cor do meu vulgo")).toBeInTheDocument();
    expect(screen.getByLabelText("Vulgo para alterar cor")).toBeInTheDocument();
    expect(screen.getByLabelText("PIN para alterar cor")).toBeInTheDocument();

    // Verifica integridade da migration SQL da paleta curada
    const sqlPath = path.join(
      process.cwd(),
      "supabase",
      "migrations",
      "202612280002_iskra_v46_vulgo_color_palette.sql"
    );
    const sql = fs.readFileSync(sqlPath, "utf8");
    expect(sql).toContain("SET DEFAULT '#d9483b'");
    expect(sql).toContain("participants_accent_color_palette_chk");
    expect(sql).toContain("NOTIFY pgrst, 'reload schema'");
  });
});
