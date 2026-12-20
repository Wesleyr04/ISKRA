import fs from "node:fs";
import path from "node:path";
import { describe, expect, it, vi } from "vitest";
import { AdminV4Service, AdminV4ServiceError } from "@/services/admin-v4.service";
import { InMemoryAdminV4Repository } from "@/repositories/memory/in-memory-admin-v4.repository";
import { verifyPinScrypt } from "@/lib/circulation/pin";
import {
  BRAZIL_NATIONAL_SVG_MAP,
  buildShareableDominioCardSvg,
  isSafeMunicipalSvgAssetPath,
} from "@/lib/dominio/svg-maps";
import type { StaffUser } from "@/domain/types/auth";
import type {
  AdminArtworkRow,
  AdminParticipantRow,
  AdminTerritoryRow,
} from "@/domain/types/admin-v4";

const ADMIN_STAFF: StaffUser = {
  id: "00000000-0000-4000-8000-000000000001",
  email: "admin@iskra.art.br",
  displayName: "Admin ISKRA",
  role: "admin",
};

const EDITOR_STAFF: StaffUser = {
  id: "00000000-0000-4000-8000-000000000002",
  email: "editor@iskra.art.br",
  displayName: "Editor ISKRA",
  role: "editor",
};

function createFixture() {
  const nbId = "10000000-0000-4000-8000-000000000001";
  const participantId = "20000000-0000-4000-8000-000000000001";
  const artworkId = "30000000-0000-4000-8000-000000000001";

  const nb: AdminTerritoryRow = {
    id: nbId,
    state_code: "SP",
    city_name: "Santos",
    city_slug: "santos",
    name: "Gonzaga",
    slug: "gonzaga",
    svg_region_id: "sp-santos-gonzaga",
    active: true,
    display_order: 1,
    created_at: "2026-12-01T00:00:00.000Z",
    boundary_count: 1,
    artworks_count: 1,
  };

  const participant: AdminParticipantRow = {
    id: participantId,
    vulgo: "Faísca Urbana",
    vulgo_slug: "faisca-urbana",
    accent_color: "#D0BD65",
    status: "active",
    created_at: "2026-12-01T00:00:00.000Z",
    artworks_count: 1,
    published_artworks_count: 0,
    failed_attempts: 5,
    locked_until: new Date(Date.now() + 3600_000).toISOString(),
    recovery_contacts: [
      {
        artwork_id: artworkId,
        artwork_title: "Lambe de Esquina",
        contact_value: "@faisca.urbana",
        created_at: "2026-12-05T10:00:00.000Z",
      },
    ],
  };

  const artwork: AdminArtworkRow = {
    id: artworkId,
    slug: "lambe-de-esquina-abc123",
    qr_code: "AbCd1234EfGh",
    title: "Lambe de Esquina",
    description: "Intervenção em papel pólen",
    status: "pending",
    participant: {
      id: participantId,
      vulgo: participant.vulgo,
      vulgo_slug: participant.vulgo_slug,
      status: "active",
      accent_color: participant.accent_color,
    },
    neighborhood: {
      id: nbId,
      state_code: "SP",
      city_name: "Santos",
      city_slug: "santos",
      name: "Gonzaga",
      active: true,
    },
    images: [
      {
        id: "40000000-0000-4000-8000-000000000001",
        bucket: "iskra-media-private",
        path: "artworks/test/0.webp",
        position: 0,
        width: 1200,
        height: 900,
        preview_url: null,
      },
    ],
    has_private_media: true,
    audio_bucket: null,
    audio_path: null,
    audio_title: null,
    print_available: false,
    print_price_cents: null,
    print_info: null,
    contact_value: "@faisca.urbana",
    created_at: "2026-12-05T10:00:00.000Z",
    updated_at: "2026-12-05T10:00:00.000Z",
  };

  const repo = new InMemoryAdminV4Repository({
    artworks: [artwork],
    participants: [participant],
    neighborhoods: [nb],
    scansByMonth: {
      "2026-12": {
        total: 12,
        countedGeneral: 10,
        countedTerritorial: 7,
        nonLocalized: 3,
        rejectedOrDuplicate: 2,
      },
    },
  });

  const promoteArtworkMedia = vi.fn().mockResolvedValue({
    promoted_files: 1,
    already_published: false,
  });

  const service = new AdminV4Service(repo, { promoteArtworkMedia });
  return { repo, service, promoteArtworkMedia, artworkId, participantId, nbId };
}

describe("ISKRA v4.4 Fase 3 — Administração, RBAC, Recuperação de PIN, Territórios e Prints", () => {
  it("approves pending artwork, triggers automatic media promotion, and records audit log", async () => {
    const { service, repo, promoteArtworkMedia, artworkId } = createFixture();

    const result = await service.updateArtworkStatus({
      staff: EDITOR_STAFF,
      artworkId,
      input: { status: "published", reason: "Vistoria editorial aprovada" },
    });

    expect(result.artwork.status).toBe("published");
    expect(result.mediaPromoted).toBe(true);
    expect(promoteArtworkMedia).toHaveBeenCalledTimes(1);
    expect(repo.auditLogs).toHaveLength(1);
    expect(repo.auditLogs[0].action).toBe("artwork_approved");
    expect(repo.auditLogs[0].admin_id).toBe(EDITOR_STAFF.id);
  });

  it("enforces RBAC: editor cannot soft-delete artwork, manage prints, reset PIN, or manage territories", async () => {
    const { service, artworkId, participantId, nbId } = createFixture();

    await expect(
      service.updateArtworkStatus({
        staff: EDITOR_STAFF,
        artworkId,
        input: { status: "deleted" },
      })
    ).rejects.toMatchObject({ code: "FORBIDDEN", status: 403 });

    await expect(
      service.updateArtworkPrint({
        staff: EDITOR_STAFF,
        artworkId,
        input: { print_available: true, print_price_cents: 18000 },
      })
    ).rejects.toMatchObject({ code: "FORBIDDEN", status: 403 });

    await expect(
      service.updateParticipantStatus({
        staff: EDITOR_STAFF,
        participantId,
        input: { status: "restricted", reason: "Abuso comprovado" },
      })
    ).rejects.toMatchObject({ code: "FORBIDDEN", status: 403 });

    await expect(
      service.resetParticipantPin({
        staff: EDITOR_STAFF,
        participantId,
        input: { generate_random: true, reason: "Recuperação solicitada" },
      })
    ).rejects.toMatchObject({ code: "FORBIDDEN", status: 403 });

    await expect(
      service.toggleNeighborhoodActive({
        staff: EDITOR_STAFF,
        neighborhoodId: nbId,
        input: { active: false },
      })
    ).rejects.toMatchObject({ code: "FORBIDDEN", status: 403 });
  });

  it("supports hide, restore and soft-delete without physical deletion of historical artwork", async () => {
    const { service, repo, artworkId } = createFixture();

    const hidden = await service.updateArtworkStatus({
      staff: ADMIN_STAFF,
      artworkId,
      input: { status: "hidden", reason: "Revisão temporária" },
    });
    expect(hidden.artwork.status).toBe("hidden");

    const restored = await service.updateArtworkStatus({
      staff: ADMIN_STAFF,
      artworkId,
      input: { status: "published", reason: "Restaurada após checagem" },
    });
    expect(restored.artwork.status).toBe("published");

    const softDeleted = await service.updateArtworkStatus({
      staff: ADMIN_STAFF,
      artworkId,
      input: { status: "deleted", reason: "Solicitação do autor" },
    });
    expect(softDeleted.artwork.status).toBe("deleted");
    // Registro permanece intacto no banco para integridade histórica
    expect(await repo.findAdminArtworkById(artworkId)).not.toBeNull();
    expect(repo.auditLogs.map((l) => l.action)).toEqual([
      "artwork_hidden",
      "artwork_restored",
      "artwork_soft_deleted",
    ]);
  });

  it("validates print price requirement and updates print metadata with audit trail", async () => {
    const { service, repo, artworkId } = createFixture();

    await expect(
      service.updateArtworkPrint({
        staff: ADMIN_STAFF,
        artworkId,
        input: { print_available: true, print_price_cents: null },
      })
    ).rejects.toBeInstanceOf(AdminV4ServiceError);

    const updated = await service.updateArtworkPrint({
      staff: ADMIN_STAFF,
      artworkId,
      input: {
        print_available: true,
        print_price_cents: 29000,
        print_info: "Papel algodão 310g · A3 · Edição numerada",
        reason: "Liberação da tiragem de dezembro",
      },
    });

    expect(updated.print_available).toBe(true);
    expect(updated.print_price_cents).toBe(29000);
    expect(repo.auditLogs[0].action).toBe("artwork_print_updated");
  });

  it("resets participant PIN securely (scrypt), clears brute-force lock, and NEVER logs PIN or hash", async () => {
    const { service, repo, participantId } = createFixture();

    const manualPin = "Ab92!xQ7";
    const res = await service.resetParticipantPin({
      staff: ADMIN_STAFF,
      participantId,
      input: {
        generate_random: false,
        new_pin: manualPin,
        reason: "Identidade confirmada pelo contato @faisca.urbana",
      },
    });

    expect(res.reset).toBe(true);
    expect(res.generated_pin).toBeNull();

    const storedHash = repo.pinHashes.get(participantId);
    expect(storedHash).toBeDefined();
    expect(await verifyPinScrypt(manualPin, storedHash!)).toBe(true);

    const participantAfter = await repo.findAdminParticipantById(participantId);
    expect(participantAfter?.failed_attempts).toBe(0);
    expect(participantAfter?.locked_until).toBeNull();

    // Auditoria jamais pode conter o PIN em texto puro ou o pin_hash (Regra 16.12)
    const serializedLogs = JSON.stringify(repo.auditLogs);
    expect(serializedLogs).not.toContain(manualPin);
    expect(serializedLogs).not.toContain(storedHash!);
    expect(repo.auditLogs[0].action).toBe("participant_pin_reset");

    // Geração automática server-side retorna PIN uma única vez e também não vaza nos logs
    const autoRes = await service.resetParticipantPin({
      staff: ADMIN_STAFF,
      participantId,
      input: {
        generate_random: true,
        reason: "Nova recuperação com PIN automático",
      },
    });
    expect(autoRes.generated_pin).toBeTruthy();
    expect(autoRes.generated_pin!.length).toBe(8);
    expect(JSON.stringify(repo.auditLogs)).not.toContain(autoRes.generated_pin!);
  });

  it("manages neighborhoods (homonyms across cities allowed, same-city duplicate blocked) and safe city_maps", async () => {
    const { service, repo } = createFixture();

    // Mesmo nome "Gonzaga" em outra cidade é válido
    const otherCity = await service.createNeighborhood({
      staff: ADMIN_STAFF,
      input: {
        state_code: "RJ",
        city_name: "Niterói",
        name: "Gonzaga",
      },
    });
    expect(otherCity.state_code).toBe("RJ");
    expect(otherCity.city_slug).toBe("niteroi");

    // Duplicado na mesma cidade (Santos/SP) bloqueado com 409
    await expect(
      service.createNeighborhood({
        staff: ADMIN_STAFF,
        input: {
          state_code: "SP",
          city_name: "Santos",
          name: "Gonzaga",
        },
      })
    ).rejects.toMatchObject({ code: "NEIGHBORHOOD_CONFLICT", status: 409 });

    // Caminho de asset malicioso rejeitado em city_maps
    await expect(
      service.upsertCityMap({
        staff: ADMIN_STAFF,
        input: {
          state_code: "SP",
          city_name: "Santos",
          city_slug: "santos",
          svg_asset_path: "https://evil.example/map.svg",
          map_active: true,
        },
      })
    ).rejects.toMatchObject({ code: "INVALID_PAYLOAD", status: 400 });

    await expect(
      service.upsertCityMap({
        staff: ADMIN_STAFF,
        input: {
          state_code: "SP",
          city_name: "Santos",
          city_slug: "santos",
          svg_asset_path: "/maps/../../etc/passwd.json",
          map_active: true,
        },
      })
    ).rejects.toMatchObject({ code: "INVALID_PAYLOAD", status: 400 });

    // Upsert válido de city_maps sincronizado com asset gerado de SP_bairros_CD2022
    const cm = await service.upsertCityMap({
      staff: ADMIN_STAFF,
      input: {
        state_code: "SP",
        city_name: "Santos",
        city_slug: "santos",
        svg_asset_path: "/maps/sp-santos.json",
        map_active: true,
      },
    });
    expect(cm.map_active).toBe(true);
    expect(cm.svg_asset_path).toBe("/maps/sp-santos.json");

    const overview = await service.getOverview("2026-12");
    expect(overview.metrics.localization_rate_pct).toBe(70);
    expect(overview.metrics.active_city_maps).toBe(1);
    expect(repo.auditLogs.some((l) => l.action === "city_map_activated")).toBe(
      true
    );
  });

  it("verifies optimized SP_bairros_CD2022 mobile SVG JSON assets and batched PostGIS seed SQL integrity", () => {
    const mapsDir = path.resolve(process.cwd(), "public", "maps");
    const jsonFiles = fs
      .readdirSync(mapsDir)
      .filter((f) => f.startsWith("sp-") && f.endsWith(".json"));

    expect(jsonFiles.length).toBe(58);

    let totalRegions = 0;
    for (const file of jsonFiles) {
      const fullPath = path.join(mapsDir, file);
      const stat = fs.statSync(fullPath);
      // Garante leveza mobile (< 40 KB por cidade)
      expect(stat.size).toBeLessThan(40 * 1024);
      expect(isSafeMunicipalSvgAssetPath(`/maps/${file}`)).toBe(true);

      const parsed = JSON.parse(fs.readFileSync(fullPath, "utf8")) as {
        key: string;
        viewBox: string;
        regions: { id: string; d: string; label: string }[];
      };
      expect(parsed.key).toMatch(/^SP:[a-z0-9-]+$/);
      expect(parsed.regions.length).toBeGreaterThan(0);
      totalRegions += parsed.regions.length;
      for (const r of parsed.regions) {
        expect(r.id).toMatch(/^[a-zA-Z0-9_-]{1,80}$/);
        expect(r.d.startsWith("M")).toBe(true);
      }
    }
    expect(totalRegions).toBe(2170);

    const cd2022Dir = path.resolve(
      process.cwd(),
      "supabase",
      "seed",
      "sp_cd2022_batches"
    );
    const cd2022Batches = fs
      .readdirSync(cd2022Dir)
      .filter((f) => f.endsWith(".sql"))
      .sort();
    expect(cd2022Batches.length).toBeGreaterThanOrEqual(8);

    for (const batchFile of cd2022Batches) {
      const content = fs.readFileSync(path.join(cd2022Dir, batchFile), "utf8");
      expect(content).toContain("extensions.ST_Multi(extensions.ST_MakeValid(");
      expect(content).toContain("ON CONFLICT");
      expect(content).not.toContain("MULTIPOLYGON()");
    }
  });

  it("exports a valid, XSS-safe standalone Dominio SVG Card", () => {
    const svg = buildShareableDominioCardSvg({
      mapDef: BRAZIL_NATIONAL_SVG_MAP,
      regions: [
        {
          region_key: "SP",
          svg_region_id: "SP",
          leader: { vulgo: "Vulgo <script>alert(1)</script>", accent_color: "#D0BD65" },
          intensity_level: "consolidated",
        },
      ],
      month: "2026-12",
      mode: "dominio",
      unlockedIds: new Set(["SP"]),
      topLeaderLabel: "Vulgo <script>alert(1)</script>",
      territorialTotal: 42,
    });

    expect(svg.startsWith("<svg")).toBe(true);
    expect(svg).toContain("TEMPORADA 2026-12");
    expect(svg).not.toContain("<script>");
    expect(svg).toContain("&lt;script&gt;");
  });
});
