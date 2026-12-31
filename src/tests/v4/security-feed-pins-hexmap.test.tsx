import fs from "node:fs";
import path from "node:path";
import * as React from "react";
import { render, screen, within } from "@testing-library/react";
import sharp from "sharp";
import { describe, expect, it, vi } from "vitest";
import { DominioClient } from "@/components/dominio/DominioClient";
import { FeedBenchClient } from "@/components/feed/FeedBenchClient";
import { HomeFeedShowcase } from "@/components/home/HomeFeedShowcase";
import { ArtworkPinOverlay } from "@/components/moral/ArtworkPinOverlay";
import type { PublicArtworkPinItem } from "@/domain/types/moral";
import {
  hexCellToCenterLatLng,
  hexCellToPolygonLatLngs,
  isValidHexCellId,
  isWithinSupportedTerritoryBounds,
  quantizePointToHexCell,
} from "@/lib/dominio/hex-grid";
import { computeDominioOverview } from "@/lib/dominio/ranking";
import { generateVisitorCookieValue } from "@/lib/dominio/session";
import {
  InMemoryCirculationRepository,
  InMemoryCirculationStorage,
  SEED_NEIGHBORHOODS,
} from "@/repositories/memory/in-memory-circulation.repository";
import {
  DEFAULT_CITY_MAPS,
  InMemoryDominioRepository,
} from "@/repositories/memory/in-memory-dominio.repository";
import { CirculationService } from "@/services/circulation.service";
import { DominioService } from "@/services/dominio.service";

const TEST_SESSION_SECRET =
  "iskra-security-test-session-secret-64chars-0123456789abcdefghij";
const TEST_NETWORK_SECRET =
  "iskra-security-test-network-secret-64chars-0123456789abcdefghij";

describe("ISKRA — Segurança do Feed (admin-only), Alfinetes Vermelhos/Proporcionais e Mapa Universal Hexagonal (LGPD)", () => {
  it("1. Feed: HomeFeedShowcase e FeedBenchClient ocultam + PUBLICAR NO FEED para visitantes e rotas /api/feed exigem estritamente role admin (403)", () => {
    render(<HomeFeedShowcase entries={[]} total={0} />);
    expect(screen.queryByText(/\+ PUBLICAR NO FEED/i)).not.toBeInTheDocument();
    expect(
      screen.getByRole("link", { name: /ABRIR BANCADA DO FEED/i })
    ).toBeInTheDocument();

    const { rerender } = render(
      <FeedBenchClient initialEntries={[]} isStaff={false} />
    );
    expect(screen.queryByText(/\+ PUBLICAR NO FEED/i)).not.toBeInTheDocument();

    rerender(<FeedBenchClient initialEntries={[]} isStaff={true} />);
    expect(
      screen.getByRole("button", { name: /PUBLICAR NO FEED/i })
    ).toBeInTheDocument();

    // Auditoria estática Zero-Trust das 3 rotas de mutação do Feed
    const feedRoutes = [
      "src/app/api/feed/route.ts",
      "src/app/api/feed/[id]/route.ts",
      "src/app/api/feed/upload-url/route.ts",
    ];
    for (const rel of feedRoutes) {
      const code = fs.readFileSync(path.join(process.cwd(), rel), "utf8");
      expect(code).toContain('requireStaffRole(["admin"])');
      expect(code).not.toContain('requireStaffRole(["admin", "editor"])');
      expect(code).toContain("403");
    }

    // Página /feed só libera isStaff se role === "admin"
    const feedPageCode = fs.readFileSync(
      path.join(process.cwd(), "src/app/feed/page.tsx"),
      "utf8"
    );
    expect(feedPageCode).toContain('staffSession.user?.role === "admin"');
  });

  it("2. Alfinetes: SVG vetorial minimalista (mira + ponto central na cor do vulgo, alto contraste e ancoragem translate(-50%, -100%))", () => {
    const pins: PublicArtworkPinItem[] = [
      {
        id: "pin-own",
        participant_vulgo: "Dcontra",
        participant_vulgo_slug: "dcontra",
        participant_accent_color: "#22c55e",
        placement: { x: 0.42, y: 0.68, scale: 1, rotation: 0, style: "tag" },
        created_at: "2026-12-28T10:00:00.000Z",
        is_mine: true,
      },
      {
        id: "pin-other",
        participant_vulgo: "Yura",
        participant_vulgo_slug: "yura",
        participant_accent_color: "#a855f7",
        placement: { x: 0.7, y: 0.3, scale: 1, rotation: 0, style: "tag" },
        created_at: "2026-12-28T11:00:00.000Z",
        is_mine: false,
      },
    ];

    render(
      <div className="relative h-80 w-80">
        <ArtworkPinOverlay
          pins={pins}
          draftCoords={{ x: 0.5, y: 0.5 }}
          pickingPosition={true}
          onPickPosition={vi.fn()}
        />
      </div>
    );

    const pinOwn = screen.getByTestId("pin-marker-pin-own");
    const pinOther = screen.getByTestId("pin-marker-pin-other");

    expect(pinOwn.style.transform).toBe("translate(-50%, -100%)");
    expect(pinOther.style.transform).toBe("translate(-50%, -100%)");

    const svgOwn = pinOwn.querySelector("svg");
    const svgOther = pinOther.querySelector("svg");
    // Alfinete sempre em vermelho sólido (#DC2626), desacoplado da paleta Ardósia e sem animate-ping
    expect(svgOwn).toHaveAttribute("data-pin-color", "#DC2626");
    expect(svgOther).toHaveAttribute("data-pin-color", "#DC2626");
    expect(pinOwn.innerHTML).toContain("#0b0b0b");
    expect(pinOther.innerHTML).toContain("#0b0b0b");
    expect(pinOwn.innerHTML).not.toContain("animate-ping");
    expect(pinOther.innerHTML).not.toContain("animate-ping");

    // Alfinete em posicionamento (draft) também usa vermelho sólido e ponta ancorada
    const draft = screen.getByTestId("draft-pin-marker");
    expect(draft.style.transform).toBe("translate(-50%, -100%)");
    expect(draft.querySelector("svg")).toHaveAttribute("data-pin-color", "#DC2626");
    expect(draft.innerHTML).not.toContain("animate-ping");
  });

  it("3. Privacy-by-Design (LGPD): quantização hexagonal (~750 m), rejeição de (0,0)/NaN/fora do Brasil e zero lat/lng persistido ou exposto", async () => {
    // Validação de bounds
    expect(isWithinSupportedTerritoryBounds(0, 0)).toBe(false);
    expect(isWithinSupportedTerritoryBounds(Number.NaN, -46.63)).toBe(false);
    expect(isWithinSupportedTerritoryBounds(40.7128, -74.006)).toBe(false); // Nova York
    expect(isWithinSupportedTerritoryBounds(-23.5505, -46.6333)).toBe(true); // São Paulo

    expect(quantizePointToHexCell(0, 0)).toBeNull();
    expect(quantizePointToHexCell(48.8566, 2.3522)).toBeNull();

    const spCell = quantizePointToHexCell(-23.5505, -46.6333);
    expect(spCell).toBeTruthy();
    expect(isValidHexCellId(spCell)).toBe(true);

    // Dois pontos muito próximos (~80 m) caem na mesma célula hexagonal
    const spCellNearby = quantizePointToHexCell(-23.5509, -46.6336);
    expect(spCellNearby).toBe(spCell);

    // Polígono reconstruído tem 6 vértices válidos
    const poly = hexCellToPolygonLatLngs(spCell!);
    expect(poly).toHaveLength(6);
    const center = hexCellToCenterLatLng(spCell!);
    expect(center).toHaveLength(2);

    // Fluxo completo via DominioService: garante que lat/lng nunca ficam no banco nem no payload de /api/dominio
    const storage = new InMemoryCirculationStorage();
    const coreRepo = new InMemoryCirculationRepository(
      storage,
      "https://iskra.art.br"
    );
    const dominioRepo = new InMemoryDominioRepository(coreRepo);
    const circulationService = new CirculationService({
      repository: coreRepo,
      storage,
      siteUrl: "https://iskra.art.br",
      networkSaltSecret: TEST_NETWORK_SECRET,
      autoPublish: true,
      maxArtworksPerDay: 5,
    });
    const dominioService = new DominioService({
      repository: dominioRepo,
      sessionHmacSecret: TEST_SESSION_SECRET,
      networkSaltSecret: TEST_NETWORK_SECRET,
      maxForcePerArtworkPerMonth: 50,
      geolocationMaxAccuracyMeters: 500,
      source: "preview",
    });

    const img = await sharp({
      create: { width: 32, height: 32, channels: 3, background: { r: 20, g: 20, b: 20 } },
    })
      .jpeg()
      .toBuffer();

    const auth = await circulationService.authorizeUpload(
      {
        vulgo: "YuraHex",
        pin: "Yur@2026",
        is_new_participant: true,
        accent_color: "#22c55e",
        files: [{ slot: "image", position: 0, mime_type: "image/jpeg", size_bytes: img.length }],
      },
      "203.0.113.10"
    );
    await storage.uploadBuffer("iskra-media-quarantine", auth.uploads[0].quarantine_path, img, "image/jpeg");
    const art = await circulationService.finalizeArtworkSubmission(
      {
        upload_session_id: auth.upload_session_id,
        vulgo: "YuraHex",
        pin: "Yur@2026",
        is_new_participant: true,
        accent_color: "#22c55e",
        neighborhood_id: "nb-sp-sao-paulo-centro",
        title: "Obra Hex",
        description: "Teste hexagonal LGPD",
      },
      "203.0.113.10",
      true
    );

    const headers = new Headers({ "user-agent": "Mozilla/5.0 (iPhone)" });

    // 3a. Coordenada (0, 0) é rejeitada como territorial (vira influência geral sem hex_cell_id)
    const zeroRes = await dominioService.processQrInteraction({
      qrCode: art.qr_code,
      method: "POST",
      headers,
      clientIp: "198.51.100.1",
      visitorCookieValue: generateVisitorCookieValue(),
      rawBody: { mode: "with_location", latitude: 0, longitude: 0, accuracy_meters: 15 },
    });
    expect(zeroRes.counted_for_dominio).toBe(false);
    expect(zeroRes.location_scope).toBe("general");

    // 3b. Coordenada válida no Centro de SP é quantizada em hex_cell_id e descartada
    const okRes = await dominioService.processQrInteraction({
      qrCode: art.qr_code,
      method: "POST",
      headers,
      clientIp: "198.51.100.2",
      visitorCookieValue: generateVisitorCookieValue(),
      rawBody: { mode: "with_location", latitude: -23.548, longitude: -46.638, accuracy_meters: 20 },
    });
    expect(okRes.counted_for_dominio).toBe(true);

    // Registro salvo contém hex_cell_id opaco e ZERO latitude/longitude
    const savedScan = dominioRepo.scans.find((s) => s.counted_for_dominio);
    expect(savedScan).toBeDefined();
    expect(isValidHexCellId(savedScan?.hex_cell_id)).toBe(true);
    expect(Object.keys(savedScan!)).not.toContain("latitude");
    expect(Object.keys(savedScan!)).not.toContain("longitude");

    // Overview público (/api/dominio) retorna hex_cells agregados sem lat/lng de usuário, sem session_hash e sem timestamps
    const overview = await dominioService.getDominioOverview({
      month: okRes.season_month,
      scope: "city",
      state: "SP",
      city: "sao-paulo",
    });
    expect(overview.hex_cells).toHaveLength(1);
    const cell = overview.hex_cells![0];
    expect(cell.cell_id).toBe(savedScan?.hex_cell_id);
    expect(cell.leader?.vulgo).toBe("YuraHex");
    expect(cell.leader?.accent_color).toBe("#22c55e");
    const serializedCell = JSON.stringify(cell);
    expect(serializedCell).not.toContain("session_hash");
    expect(serializedCell).not.toContain("-23.548");
    expect(serializedCell).not.toContain("-46.638");
    expect(serializedCell).not.toContain("created_at");
  });

  it("4. DominioClient troca efetivamente para o Mapa Urbano Hexagonal em qualquer cidade (ex.: Guaíra/SP) e exibe disputa por vulgo com cores + empate", () => {
    const guairaCell = quantizePointToHexCell(-20.3186, -48.3114)!;
    const overview = computeDominioOverview({
      month: "2026-12",
      scope: "city",
      state: "SP",
      city: "guaira",
      scans: [
        {
          id: "s-1",
          artwork_id: "art-1",
          participant_id: "p-1",
          origin_neighborhood_id: SEED_NEIGHBORHOODS[0].id,
          detected_neighborhood_id: null,
          detected_city_slug: "guaira",
          detected_state_code: "SP",
          hex_cell_id: guairaCell,
          location_scope: "city",
          location_status: "verified",
          accuracy_meters: 15,
          season_month: "2026-12",
          session_hash: "1".repeat(64),
          counted_for_general_influence: true,
          counted_for_dominio: true,
          rejection_reason: null,
          created_at: "2026-12-28T10:00:00.000Z",
        },
        {
          id: "s-2",
          artwork_id: "art-2",
          participant_id: "p-2",
          origin_neighborhood_id: SEED_NEIGHBORHOODS[0].id,
          detected_neighborhood_id: null,
          detected_city_slug: "guaira",
          detected_state_code: "SP",
          hex_cell_id: guairaCell,
          location_scope: "city",
          location_status: "verified",
          accuracy_meters: 15,
          season_month: "2026-12",
          session_hash: "2".repeat(64),
          counted_for_general_influence: true,
          counted_for_dominio: true,
          rejection_reason: null,
          created_at: "2026-12-28T10:05:00.000Z",
        },
      ],
      participants: [
        {
          id: "p-1",
          vulgo: "Yura",
          vulgo_slug: "yura",
          accent_color: "#22c55e",
          status: "active",
          created_at: "2026-12-01T00:00:00.000Z",
        },
        {
          id: "p-2",
          vulgo: "Dcontra",
          vulgo_slug: "dcontra",
          accent_color: "#a855f7",
          status: "active",
          created_at: "2026-12-01T00:00:00.000Z",
        },
      ],
      neighborhoods: [...SEED_NEIGHBORHOODS],
      cityMaps: [...DEFAULT_CITY_MAPS],
      source: "preview",
    });

    render(
      <DominioClient
        initialOverview={overview}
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

    expect(screen.getByTestId("dominio-hex-map-section")).toBeInTheDocument();
    expect(screen.getByTestId("dominio-hex-map")).toHaveAttribute(
      "data-city",
      "SP:Guaíra"
    );

    const detail = screen.getByTestId("dominio-hex-cell-detail");
    expect(within(detail).getByText(/Empate no 1\.º lugar/i)).toBeInTheDocument();
    expect(within(detail).getByRole("link", { name: "Yura" })).toHaveStyle({
      color: "#22c55e",
    });
    expect(within(detail).getByRole("link", { name: "Dcontra" })).toHaveStyle({
      color: "#a855f7",
    });

    // Verifica integridade da migration SQL Privacy-by-Design
    const sqlPath = path.join(
      process.cwd(),
      "supabase",
      "migrations",
      "202612280003_iskra_v46_hex_cells_privacy.sql"
    );
    const sql = fs.readFileSync(sqlPath, "utf8");
    expect(sql).toMatch(/ADD COLUMN IF NOT EXISTS hex_cell_id\s+text/i);
    expect(sql).toContain("qr_scans_hex_cell_id_chk");
    expect(sql).toContain("SECURITY DEFINER");
    expect(sql).toContain("SET search_path = ''");
    expect(sql).toContain("GRANT EXECUTE ON FUNCTION public.register_qr_scan");
    expect(sql).toContain("NOTIFY pgrst, 'reload schema'");
  });
});
