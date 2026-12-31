import fs from "node:fs";
import path from "node:path";
import * as React from "react";
import { fireEvent, render, screen, waitFor, within } from "@testing-library/react";
import sharp from "sharp";
import { describe, expect, it, vi } from "vitest";
import { ArtworkDetailView } from "@/components/circulation/ArtworkDetailView";
import { CollectionClient } from "@/components/moral/CollectionClient";
import { createArtworkPinRequestSchema } from "@/domain/schemas/moral.schema";
import { isValidHexCellId } from "@/lib/dominio/hex-grid";
import {
  InMemoryCirculationRepository,
  InMemoryCirculationStorage,
  PREVIEW_PUBLIC_ARTWORKS,
} from "@/repositories/memory/in-memory-circulation.repository";
import { InMemoryMoralRepository } from "@/repositories/memory/in-memory-moral.repository";
import { CirculationService } from "@/services/circulation.service";
import { MoralService } from "@/services/moral.service";

const TEST_SESSION_SECRET =
  "iskra-salve-collection-session-secret-64chars-0123456789abcdefg";
const TEST_NETWORK_SECRET =
  "iskra-salve-collection-network-secret-64chars-0123456789abcdefg";

describe("ISKRA — Tiles OSM Dark sem API Key, Obra Limpa + Um Salve (GPS) e Separação da Coleção", () => {
  it("1. Mapa urbano usa OpenStreetMap público sem API key e aplica filtro escuro somente na camada .leaflet-tile-pane", () => {
    const mapCode = fs.readFileSync(
      path.join(process.cwd(), "src/components/dominio/DominioHexMap.tsx"),
      "utf8"
    );
    expect(mapCode).toContain("https://tile.openstreetmap.org/{z}/{x}/{y}.png");
    expect(mapCode).not.toContain("cartocdn.com");

    const css = fs.readFileSync(
      path.join(process.cwd(), "src/app/globals.css"),
      "utf8"
    );
    expect(css).toContain(".iskra-leaflet-map .leaflet-tile-pane");
    expect(css).toContain("invert(100%) hue-rotate(180deg)");
  });

  it("2. Obra abre 100% limpa por padrão; clicar em 'Ver salves' revela alfinetes vermelhos públicos e clicar no alfinete exibe vulgo colorido + 'Um salve'", () => {
    const artwork = PREVIEW_PUBLIC_ARTWORKS[0];
    render(
      <ArtworkDetailView
        artwork={artwork}
        initialPinsState={{
          artwork_id: artwork.id,
          hype: 2,
          viewer_authenticated: false,
          viewer_vulgo: null,
          viewer_is_author: false,
          viewer_has_unlocked: true,
          viewer_has_active_pin: false,
          viewer_active_pin_id: null,
          viewer_in_collection: false,
          pins: [
            {
              id: "pin-salve-1",
              participant_vulgo: "Kora",
              participant_vulgo_slug: "kora",
              participant_accent_color: "#a855f7",
              placement: { x: 0.35, y: 0.45, scale: 1, rotation: 0, style: "stamp", note: "Pesado demais na parede!" },
              salve: "Pesado demais na parede!",
              created_at: "2026-12-28T10:00:00.000Z",
              is_mine: false,
            },
            {
              id: "pin-salve-2",
              participant_vulgo: "Yura",
              participant_vulgo_slug: "yura",
              participant_accent_color: "#22c55e",
              placement: { x: 0.65, y: 0.6, scale: 1, rotation: 0, style: "stamp", note: null },
              salve: null,
              created_at: "2026-12-28T10:05:00.000Z",
              is_mine: false,
            },
          ],
        }}
      />
    );

    // Obra 100% limpa por padrão: nenhum alfinete nem salve sobre a imagem inicialmente
    expect(screen.queryByTestId("pin-marker-pin-salve-1")).not.toBeInTheDocument();
    expect(screen.queryByText("Pesado demais na parede!")).not.toBeInTheDocument();

    // Botão discreto com contador e "Ver salves"
    const toggleBtn = screen.getByTestId("toggle-salves-button");
    expect(toggleBtn).toHaveTextContent("2 interferências · Ver salves");

    // Ativa camada de alfinetes públicos
    fireEvent.click(toggleBtn);
    expect(toggleBtn).toHaveTextContent("Ocultar interferências (2)");
    expect(screen.getByTestId("pin-marker-pin-salve-1")).toBeInTheDocument();
    expect(screen.getByTestId("pin-marker-pin-salve-2")).toBeInTheDocument();

    // Texto do salve ainda não fica exposto direto sobre a obra antes de clicar no alfinete
    expect(screen.queryByText("Pesado demais na parede!")).not.toBeInTheDocument();

    // Clicar no alfinete específico revela popover com vulgo na sua accent_color + "Um salve"
    fireEvent.click(screen.getByRole("button", { name: "Alfinete de Kora" }));
    const popover = screen.getByTestId("pin-popover-pin-salve-1");
    expect(within(popover).getByRole("link", { name: "Kora" })).toHaveStyle({
      color: "#a855f7",
    });
    expect(within(popover).getByText("Pesado demais na parede!")).toBeInTheDocument();

    // Clicar em Ocultar alfinetes devolve a obra 100% limpa
    fireEvent.click(toggleBtn);
    expect(screen.queryByTestId("pin-marker-pin-salve-1")).not.toBeInTheDocument();
  });

  it("3. Cravar alfinete exige GPS (quantizado em hex ~750 m, sem lat/lng), sanitiza salve <= 140 chars, cria vulgo sob demanda e contabiliza Moral sem poluir Coleção", async () => {
    // XSS e >140 caracteres rejeitados no schema
    expect(
      createArtworkPinRequestSchema.safeParse({
        salve: "<script>alert(1)</script>",
        location: { latitude: -23.55, longitude: -46.63, accuracy_meters: 15 },
      }).success
    ).toBe(false);
    expect(
      createArtworkPinRequestSchema.safeParse({
        salve: "a".repeat(141),
        location: { latitude: -23.55, longitude: -46.63, accuracy_meters: 15 },
      }).success
    ).toBe(false);

    const storage = new InMemoryCirculationStorage();
    const coreRepo = new InMemoryCirculationRepository(storage, "https://iskra.art.br");
    const moralRepo = new InMemoryMoralRepository(coreRepo);
    const circulationService = new CirculationService({
      repository: coreRepo,
      storage,
      siteUrl: "https://iskra.art.br",
      networkSaltSecret: TEST_NETWORK_SECRET,
      autoPublish: true,
      maxArtworksPerDay: 5,
    });
    const moralService = new MoralService({
      repository: moralRepo,
      sessionHmacSecret: TEST_SESSION_SECRET,
      networkSaltSecret: TEST_NETWORK_SECRET,
      maxNewPinsPerParticipantPerDay: 30,
    });

    const img = await sharp({
      create: { width: 32, height: 32, channels: 3, background: { r: 30, g: 30, b: 30 } },
    })
      .jpeg()
      .toBuffer();
    const auth = await circulationService.authorizeUpload(
      {
        vulgo: "ArtistaRua",
        pin: "Art12345",
        is_new_participant: true,
        files: [{ slot: "image", position: 0, mime_type: "image/jpeg", size_bytes: img.length }],
      },
      "203.0.113.10"
    );
    await storage.uploadBuffer("iskra-media-quarantine", auth.uploads[0].quarantine_path, img, "image/jpeg");
    const obra = await circulationService.finalizeArtworkSubmission(
      {
        upload_session_id: auth.upload_session_id,
        vulgo: "ArtistaRua",
        pin: "Art12345",
        is_new_participant: true,
        neighborhood_id: "nb-sp-sao-paulo-centro",
        title: "Lambe Vivo",
        description: "Obra de rua",
      },
      "203.0.113.10",
      true
    );
    moralRepo.syncProductionEventsFromCore();

    const headers = new Headers({ "user-agent": "Mozilla/5.0 (iPhone)" });

    // Sem GPS -> bloqueado (400 LOCATION_REQUIRED)
    await expect(
      moralService.createPin({
        artworkIdentifier: obra.artwork_id,
        rawBody: {
          vulgo: "NovoVulgoRua",
          pin: "Novo1234",
          salve: "Salve da zona leste",
          placement: { x: 0.4, y: 0.5 },
        },
        headers,
        clientIp: "198.51.100.1",
      })
    ).rejects.toMatchObject({ status: 400, code: "LOCATION_REQUIRED" });

    // Coordenada (0, 0) -> bloqueada (400 INVALID_LOCATION)
    await expect(
      moralService.createPin({
        artworkIdentifier: obra.artwork_id,
        rawBody: {
          vulgo: "NovoVulgoRua",
          pin: "Novo1234",
          location: { latitude: 0, longitude: 0, accuracy_meters: 15 },
          placement: { x: 0.4, y: 0.5 },
        },
        headers,
        clientIp: "198.51.100.1",
      })
    ).rejects.toMatchObject({ status: 400, code: "INVALID_LOCATION" });

    // GPS válido + vulgo inexistente -> cria vulgo sob demanda com cor + salva hex_cell_id (sem lat/lng) + soma Moral
    const created = await moralService.createPin({
      artworkIdentifier: obra.artwork_id,
      rawBody: {
        vulgo: "NovoVulgoRua",
        pin: "Novo1234",
        accent_color: "#06b6d4",
        salve: "Salve forte direto da rua!",
        location: { latitude: -23.548, longitude: -46.638, accuracy_meters: 12 },
        placement: { x: 0.4, y: 0.5 },
      },
      headers,
      clientIp: "198.51.100.2",
    });

    expect(created.issuedSessionToken).toBeTruthy();
    const newParticipant = await moralRepo.findParticipantByVulgoSlug("novovulgorua");
    expect(newParticipant?.accent_color).toBe("#06b6d4");

    // Registro salvo tem hex_cell_id e salve, e ZERO latitude/longitude
    const savedPin = moralRepo.pins[0];
    expect(savedPin?.salve).toBe("Salve forte direto da rua!");
    expect(isValidHexCellId(savedPin?.hex_cell_id)).toBe(true);
    expect(Object.keys(savedPin!)).not.toContain("latitude");
    expect(Object.keys(savedPin!)).not.toContain("longitude");

    // Moral do novo vulgo foi contabilizada (+2 Circulação), mas Coleção continua vazia!
    const moralAfterPin = await moralService.getInternalMoralBreakdown(newParticipant!.id);
    expect(moralAfterPin.moral).toBe(2);
    const colBeforeAdd = await moralService.getMyCollection(created.issuedSessionToken);
    expect(colBeforeAdd.total_items).toBe(0);

    // 4. Coleção independente: salvar e remover NÃO alteram a Moral e removem imediatamente sem resíduos
    await moralService.addToCollection({
      rawBody: { artwork_id: obra.artwork_id },
      sessionCookieToken: created.issuedSessionToken,
      headers,
      clientIp: "198.51.100.2",
    });
    expect((await moralService.getMyCollection(created.issuedSessionToken)).total_items).toBe(1);
    expect((await moralService.getInternalMoralBreakdown(newParticipant!.id)).moral).toBe(2);

    await moralService.removeFromCollection({
      artworkIdentifier: obra.artwork_id,
      sessionCookieToken: created.issuedSessionToken,
      headers,
    });
    expect((await moralService.getMyCollection(created.issuedSessionToken)).total_items).toBe(0);
    expect((await moralService.getInternalMoralBreakdown(newParticipant!.id)).moral).toBe(2);
  });

  it("4. Botão Remover na página /colecao remove imediatamente a obra da UI e migration SQL 202612280004 define collection_items + RLS", async () => {
    const fetchSpy = vi.spyOn(globalThis, "fetch").mockResolvedValueOnce(
      new Response(JSON.stringify({ ok: true, in_collection: false }), {
        status: 200,
        headers: { "Content-Type": "application/json" },
      })
    );

    const art = PREVIEW_PUBLIC_ARTWORKS[0];
    render(
      <CollectionClient
        initialCollection={{
          participant: { vulgo: "Kora", vulgo_slug: "kora", accent_color: "#a855f7" },
          total_items: 1,
          items: [
            {
              entry_id: "col-1",
              acquired_at: "2026-12-28T10:00:00.000Z",
              artwork_id: art.id,
              slug: art.slug,
              title: art.title,
              description: art.description,
              materials: null,
              technical_sheet: null,
              original_image_url: art.images[0]?.url ?? null,
              artist: {
                vulgo: art.participant.vulgo,
                vulgo_slug: art.participant.vulgo_slug,
                accent_color: art.participant.accent_color,
              },
              territory: {
                neighborhood_name: art.neighborhood.name,
                city_name: art.neighborhood.city_name,
                state_code: art.neighborhood.state_code,
              },
              has_active_pin: false,
            },
          ],
        }}
      />
    );

    expect(screen.getByText(art.title)).toBeInTheDocument();
    fireEvent.click(screen.getByRole("button", { name: /Remover/i }));

    await waitFor(() => {
      expect(screen.queryByText(art.title)).not.toBeInTheDocument();
      expect(screen.getByText(/Sua Coleção ainda está vazia/i)).toBeInTheDocument();
    });

    expect(fetchSpy).toHaveBeenCalledWith(
      `/api/collection?artwork_id=${encodeURIComponent(art.id)}`,
      expect.objectContaining({ method: "DELETE" })
    );
    fetchSpy.mockRestore();

    // Auditoria da migration SQL 202612280004
    const sqlPath = path.join(
      process.cwd(),
      "supabase",
      "migrations",
      "202612280004_iskra_v46_salve_gps_and_collection_items.sql"
    );
    const sql = fs.readFileSync(sqlPath, "utf8");
    expect(sql).toContain("CREATE TABLE IF NOT EXISTS public.collection_items");
    expect(sql).toContain("uq_collection_items_participant_artwork");
    expect(sql).toContain("ALTER TABLE public.collection_items ENABLE ROW LEVEL SECURITY;");
    expect(sql).toContain("ADD COLUMN IF NOT EXISTS salve text");
    expect(sql).toContain("ADD COLUMN IF NOT EXISTS hex_cell_id text");
    expect(sql).not.toContain("INSERT INTO public.artwork_collection_entries");
    expect(sql).toContain("NOTIFY pgrst, 'reload schema';");
  });
});
