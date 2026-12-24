import fs from "node:fs";
import path from "node:path";
import * as React from "react";
import { render, screen } from "@testing-library/react";
import sharp from "sharp";
import { afterEach, describe, expect, it, vi } from "vitest";
import { AdminV4Console } from "@/components/admin/AdminV4Console";
import { ArtworkDetailView } from "@/components/circulation/ArtworkDetailView";
import type { AdminV4OverviewDTO } from "@/domain/types/admin-v4";
import type { StaffUser } from "@/domain/types/auth";
import type { PublicQrPromoTemplateDTO } from "@/domain/types/qr-templates";
import {
  InMemoryQrTemplatesRepository,
  InMemoryQrTemplatesStorage,
} from "@/repositories/memory/in-memory-qr-templates.repository";
import { PREVIEW_PUBLIC_ARTWORKS } from "@/repositories/memory/in-memory-circulation.repository";
import * as authServiceModule from "@/services/auth.service";
import { AuthGuardError } from "@/services/auth.service";
import * as qrTemplatesServiceModule from "@/services/qr-templates.service";
import { QrTemplatesService } from "@/services/qr-templates.service";

const revalidatePathMock = vi.fn();
vi.mock("next/cache", () => ({
  revalidatePath: (...args: unknown[]) => revalidatePathMock(...args),
}));

const ADMIN_STAFF: StaffUser = {
  id: "11111111-1111-4111-8111-111111111111",
  email: "admin@iskra.art.br",
  displayName: "Admin ISKRA",
  role: "admin",
};

const EMPTY_ADMIN_OVERVIEW: AdminV4OverviewDTO = {
  data_source: "memory",
  month: "2026-12",
  available_months: ["2026-12"],
  metrics: {
    month: "2026-12",
    artworks_by_status: { pending: 0, published: 1, hidden: 0, deleted: 0 },
    prints_available_count: 0,
    participants_active: 1,
    participants_restricted: 0,
    active_neighborhoods: 5,
    inactive_neighborhoods: 0,
    active_city_maps: 1,
    active_boundaries: 5,
    scans_total_events: 0,
    scans_counted_general: 0,
    scans_counted_territorial: 0,
    scans_non_localized_general: 0,
    scans_rejected_or_duplicate: 0,
    localization_rate_pct: 0,
  },
  artworks: [],
  participants: [],
  neighborhoods: [],
  city_maps: [],
  audit_logs: [],
};

async function makeTemplatePng(width = 1000, height = 1400): Promise<Buffer> {
  return sharp({
    create: {
      width,
      height,
      channels: 4,
      background: { r: 22, g: 22, b: 26, alpha: 1 },
    },
  })
    .png()
    .toBuffer();
}

function createQrTemplatesHarness() {
  const repository = new InMemoryQrTemplatesRepository([
    {
      id: "aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa",
      slug: "vigilia-na-barra-funda",
      qr_code: "AbCd1234EfGh",
      status: "published",
    },
    {
      id: "bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb",
      slug: "obra-pendente",
      qr_code: "XyZw9876MnOp",
      status: "pending",
    },
    {
      id: "cccccccc-cccc-4ccc-8ccc-cccccccccccc",
      slug: "obra-oculta",
      qr_code: "Hide11112222",
      status: "hidden",
    },
    {
      id: "dddddddd-dddd-4ddd-8ddd-dddddddddddd",
      slug: "obra-excluida",
      qr_code: "Dele33334444",
      status: "deleted",
    },
  ]);
  const storage = new InMemoryQrTemplatesStorage();
  const service = new QrTemplatesService({ repository, storage });
  return { repository, storage, service };
}

describe("ISKRA v4.6 — Artes de Divulgação do QR Code (/admin + Kit QR sharp)", () => {
  afterEach(() => {
    vi.restoreAllMocks();
  });

  it("1. Validação geométrica e de imagem no cadastro/edição: rejeita QR fora dos limites, tamanho < 120px, SVG e payload malformado", async () => {
    const { service, storage, repository } = createQrTemplatesHarness();
    const basePng = await makeTemplatePng(1000, 1400);

    // Rejeita SVG
    await expect(
      service.createTemplate({
        staff: ADMIN_STAFF,
        imageBuffer: Buffer.from('<svg xmlns="http://www.w3.org/2000/svg"></svg>'),
        declaredMime: "image/png",
        rawFields: {
          name: "Arte SVG Maliciosa",
          qr_x_ratio: 0.2,
          qr_y_ratio: 0.2,
          qr_size_ratio: 0.3,
        },
      })
    ).rejects.toMatchObject({ status: 422, code: "BLOCKED_PAYLOAD" });

    // Rejeita arquivo malformado
    await expect(
      service.createTemplate({
        staff: ADMIN_STAFF,
        imageBuffer: Buffer.from("NOT_A_PNG_BYTES_1234567890"),
        declaredMime: "image/png",
        rawFields: {
          name: "Arte Corrompida",
          qr_x_ratio: 0.2,
          qr_y_ratio: 0.2,
          qr_size_ratio: 0.3,
        },
      })
    ).rejects.toMatchObject({ status: 422, code: "INVALID_MAGIC_BYTES" });

    // Rejeita QR menor que 120px (0.10 * 1000 = 100px < 120px)
    await expect(
      service.createTemplate({
        staff: ADMIN_STAFF,
        imageBuffer: basePng,
        declaredMime: "image/png",
        rawFields: {
          name: "QR Pequeno Demais",
          qr_x_ratio: 0.2,
          qr_y_ratio: 0.2,
          qr_size_ratio: 0.1,
        },
      })
    ).rejects.toMatchObject({ status: 422, code: "QR_SIZE_TOO_SMALL" });

    // Rejeita QR saindo pela direita (left = 800 + size = 300 = 1100 > 1000)
    await expect(
      service.createTemplate({
        staff: ADMIN_STAFF,
        imageBuffer: basePng,
        declaredMime: "image/png",
        rawFields: {
          name: "QR Fora da Borda",
          qr_x_ratio: 0.8,
          qr_y_ratio: 0.2,
          qr_size_ratio: 0.3,
        },
      })
    ).rejects.toMatchObject({ status: 422, code: "QR_OUT_OF_BOUNDS" });

    // Cadastro válido persiste no Storage, banco e grava auditoria
    const created = await service.createTemplate({
      staff: ADMIN_STAFF,
      imageBuffer: basePng,
      declaredMime: "image/png",
      rawFields: {
        name: "Lambe Urbano",
        description: "Impressão A4 para poste e muro",
        qr_x_ratio: 0.3,
        qr_y_ratio: 0.6,
        qr_size_ratio: 0.4,
        qr_quiet_zone: true,
        active: true,
        display_order: 1,
      },
    });
    expect(created.slug).toBe("lambe-urbano");
    expect(created.imageWidth).toBe(1000);
    expect(created.imageHeight).toBe(1400);
    expect(storage.files.size).toBe(1);
    expect(repository.auditLogs).toHaveLength(1);
    expect(repository.auditLogs[0]?.action).toBe("qr_template.create");

    // Rejeita PATCH que joga o QR para fora da borda inferior (top = 0.85 * 1400 = 1190 + size 400 = 1590 > 1400)
    await expect(
      service.updateTemplate({
        staff: ADMIN_STAFF,
        templateId: created.id,
        rawPatch: { qr_y_ratio: 0.85 },
      })
    ).rejects.toMatchObject({ status: 422, code: "QR_OUT_OF_BOUNDS" });

    // PATCH válido atualiza e registra auditoria
    const updated = await service.updateTemplate({
      staff: ADMIN_STAFF,
      templateId: created.id,
      rawPatch: { qr_y_ratio: 0.55, display_order: 2 },
    });
    expect(updated.qrYRatio).toBe(0.55);
    expect(updated.displayOrder).toBe(2);
    expect(repository.auditLogs).toHaveLength(2);
    expect(repository.auditLogs[1]?.action).toBe("qr_template.update");

    // DELETE remove do banco, limpa Storage e registra auditoria
    await service.deleteTemplate({ staff: ADMIN_STAFF, templateId: created.id });
    expect(repository.templates.size).toBe(0);
    expect(storage.files.size).toBe(0);
    expect(repository.auditLogs).toHaveLength(3);
    expect(repository.auditLogs[2]?.action).toBe("qr_template.delete");
  });

  it("2. Autorização administrativa: chamadas sem sessão staff retornam 401/403 e POST/PATCH/DELETE autenticados gravam admin_audit_logs", async () => {
    const { service, repository } = createQrTemplatesHarness();
    vi.spyOn(
      qrTemplatesServiceModule,
      "createProductionQrTemplatesService"
    ).mockReturnValue(service);

    const { GET: adminGet, POST: adminPost } = await import(
      "@/app/api/admin/qr-templates/route"
    );
    const { PATCH: adminPatch, DELETE: adminDelete } = await import(
      "@/app/api/admin/qr-templates/[id]/route"
    );

    // Sem sessão -> 401
    vi.spyOn(authServiceModule, "requireStaffRole").mockRejectedValueOnce(
      new AuthGuardError("UNAUTHENTICATED", "Autenticação obrigatória.")
    );
    const unauthRes = await adminGet();
    expect(unauthRes.status).toBe(401);

    // Papel insuficiente (editor tentando criar) -> 403
    vi.spyOn(authServiceModule, "requireStaffRole").mockRejectedValueOnce(
      new AuthGuardError("FORBIDDEN", "Permissão insuficiente.")
    );
    const forbiddenRes = await adminPost(
      new Request("http://localhost:3000/api/admin/qr-templates", {
        method: "POST",
      })
    );
    expect(forbiddenRes.status).toBe(403);

    // PATCH e DELETE sem sessão -> 401
    vi.spyOn(authServiceModule, "requireStaffRole").mockRejectedValueOnce(
      new AuthGuardError("UNAUTHENTICATED", "Autenticação obrigatória.")
    );
    const patchUnauth = await adminPatch(
      new Request("http://localhost:3000/api/admin/qr-templates/id-1", {
        method: "PATCH",
        body: JSON.stringify({ active: false }),
      }),
      { params: Promise.resolve({ id: "id-1" }) }
    );
    expect(patchUnauth.status).toBe(401);

    vi.spyOn(authServiceModule, "requireStaffRole").mockRejectedValueOnce(
      new AuthGuardError("UNAUTHENTICATED", "Autenticação obrigatória.")
    );
    const deleteUnauth = await adminDelete(
      new Request("http://localhost:3000/api/admin/qr-templates/id-1", {
        method: "DELETE",
      }),
      { params: Promise.resolve({ id: "id-1" }) }
    );
    expect(deleteUnauth.status).toBe(401);

    // Admin autenticado consegue criar via multipart e gravar trilha em admin_audit_logs
    vi.spyOn(authServiceModule, "requireStaffRole").mockResolvedValue(
      ADMIN_STAFF
    );
    const basePng = await makeTemplatePng(1080, 1920);
    const fileBytes = new Uint8Array(basePng);
    const file = new File([fileBytes], "story.png", { type: "image/png" });
    // Compatibilidade jsdom File.arrayBuffer() no Vitest
    Object.defineProperty(file, "arrayBuffer", {
      value: async () =>
        fileBytes.buffer.slice(
          fileBytes.byteOffset,
          fileBytes.byteOffset + fileBytes.byteLength
        ),
    });

    const fd = new FormData();
    fd.set("image", file);
    fd.set("name", "Story Vertical");
    fd.set("qr_x_ratio", "0.3");
    fd.set("qr_y_ratio", "0.55");
    fd.set("qr_size_ratio", "0.4");
    fd.set("qr_quiet_zone", "true");
    fd.set("active", "true");
    fd.set("display_order", "0");

    const postRes = await adminPost({
      formData: async () => fd,
    } as unknown as Request);
    expect(postRes.status).toBe(201);
    expect(repository.auditLogs).toHaveLength(1);
    expect(repository.auditLogs[0]).toMatchObject({
      adminId: ADMIN_STAFF.id,
      action: "qr_template.create",
      entityType: "qr_promo_template",
    });
  });

  it("3. Composição sharp em GET /api/artworks/[id]/qr-kit: retorna PNG com dimensões idênticas à arte-base, rejeita template inativo/inexistente (404) e obra hidden/deleted (404)", async () => {
    const { service } = createQrTemplatesHarness();
    const basePng = await makeTemplatePng(900, 1200);

    const activeTpl = await service.createTemplate({
      staff: ADMIN_STAFF,
      imageBuffer: basePng,
      declaredMime: "image/png",
      rawFields: {
        name: "Cartaz Rua",
        qr_x_ratio: 0.25,
        qr_y_ratio: 0.5,
        qr_size_ratio: 0.5,
        qr_quiet_zone: true,
        active: true,
      },
    });

    const inactiveTpl = await service.createTemplate({
      staff: ADMIN_STAFF,
      imageBuffer: basePng,
      declaredMime: "image/png",
      rawFields: {
        name: "Cartaz Inativo",
        qr_x_ratio: 0.25,
        qr_y_ratio: 0.5,
        qr_size_ratio: 0.5,
        qr_quiet_zone: true,
        active: false,
      },
    });

    vi.spyOn(
      qrTemplatesServiceModule,
      "createProductionQrTemplatesService"
    ).mockReturnValue(service);

    const { GET: getQrKit } = await import(
      "@/app/api/artworks/[id]/qr-kit/route"
    );

    // Obra published + template ativo -> PNG válido com exatamente 900x1200px
    const okRes = await getQrKit(
      new Request(
        `http://localhost:3000/api/artworks/vigilia-na-barra-funda/qr-kit?template=${activeTpl.slug}`
      ),
      { params: Promise.resolve({ id: "vigilia-na-barra-funda" }) }
    );
    expect(okRes.status).toBe(200);
    expect(okRes.headers.get("content-type")).toBe("image/png");
    expect(okRes.headers.get("content-disposition")).toContain(
      `filename="iskra-qr-vigilia-na-barra-funda-${activeTpl.slug}.png"`
    );
    const pngBytes = Buffer.from(await okRes.arrayBuffer());
    const outMeta = await sharp(pngBytes).metadata();
    expect(outMeta.format).toBe("png");
    expect(outMeta.width).toBe(900);
    expect(outMeta.height).toBe(1200);

    // Obra pending também pode baixar seu kit QR imediatamente
    const pendingRes = await getQrKit(
      new Request(
        `http://localhost:3000/api/artworks/obra-pendente/qr-kit?template=${activeTpl.slug}`
      ),
      { params: Promise.resolve({ id: "obra-pendente" }) }
    );
    expect(pendingRes.status).toBe(200);

    // Template inativo -> 404
    const inactiveRes = await getQrKit(
      new Request(
        `http://localhost:3000/api/artworks/vigilia-na-barra-funda/qr-kit?template=${inactiveTpl.slug}`
      ),
      { params: Promise.resolve({ id: "vigilia-na-barra-funda" }) }
    );
    expect(inactiveRes.status).toBe(404);

    // Template inexistente -> 404
    const missingTplRes = await getQrKit(
      new Request(
        "http://localhost:3000/api/artworks/vigilia-na-barra-funda/qr-kit?template=nao-existe"
      ),
      { params: Promise.resolve({ id: "vigilia-na-barra-funda" }) }
    );
    expect(missingTplRes.status).toBe(404);

    // Obra hidden -> 404
    const hiddenRes = await getQrKit(
      new Request(
        `http://localhost:3000/api/artworks/obra-oculta/qr-kit?template=${activeTpl.slug}`
      ),
      { params: Promise.resolve({ id: "obra-oculta" }) }
    );
    expect(hiddenRes.status).toBe(404);

    // Obra deleted -> 404
    const deletedRes = await getQrKit(
      new Request(
        `http://localhost:3000/api/artworks/obra-excluida/qr-kit?template=${activeTpl.slug}`
      ),
      { params: Promise.resolve({ id: "obra-excluida" }) }
    );
    expect(deletedRes.status).toBe(404);
  });

  it("4. UI do artista e /admin: mantém QR cru (PNG/SVG), oculta Artes de divulgação quando 0 templates e renderiza botões de download quando >= 1", () => {
    const sampleArtwork = PREVIEW_PUBLIC_ARTWORKS[0];
    const sampleTemplates: PublicQrPromoTemplateDTO[] = [
      {
        id: "tpl-1",
        slug: "lambe-urbano",
        name: "Lambe Urbano",
        description: "Pronto para colagem na rua",
        imageUrl: "/artworks/obra-01.jpg",
        imageWidth: 1000,
        imageHeight: 1400,
        qrXRatio: 0.3,
        qrYRatio: 0.55,
        qrSizeRatio: 0.4,
        qrQuietZone: true,
        displayOrder: 0,
      },
    ];

    // Com 0 templates ativos: QR cru visível e bloco "Artes de divulgação" ausente
    const { rerender } = render(
      <ArtworkDetailView artwork={sampleArtwork} qrTemplates={[]} />
    );
    expect(
      screen.getByRole("link", { name: /Baixar PNG/i })
    ).toHaveAttribute("href", `/api/artworks/${sampleArtwork.id}/qr?format=png`);
    expect(
      screen.getByRole("link", { name: /Baixar SVG/i })
    ).toHaveAttribute("href", `/api/artworks/${sampleArtwork.id}/qr?format=svg`);
    expect(
      screen.queryByRole("region", { name: "Artes de divulgação" })
    ).not.toBeInTheDocument();

    // Com >= 1 template ativo: exibe a seção e o link direto para /api/artworks/[slug]/qr-kit?template=...
    rerender(
      <ArtworkDetailView artwork={sampleArtwork} qrTemplates={sampleTemplates} />
    );
    expect(
      screen.getByRole("region", { name: "Artes de divulgação" })
    ).toBeInTheDocument();
    expect(screen.getByText("Lambe Urbano")).toBeInTheDocument();
    expect(
      screen.getByRole("link", { name: /Baixar arte \(PNG\)/i })
    ).toHaveAttribute(
      "href",
      `/api/artworks/${sampleArtwork.slug}/qr-kit?template=lambe-urbano`
    );

    // Painel /admin exibe a nova aba "Artes QR" para admin
    render(
      <AdminV4Console
        initialOverview={EMPTY_ADMIN_OVERVIEW}
        staff={ADMIN_STAFF}
      />
    );
    expect(screen.getByRole("tab", { name: /Artes QR/i })).toBeInTheDocument();
  });

  it("5. Verifica integridade RLS Zero Trust e NOTIFY pgrst da migration 202612240003_iskra_v46_qr_promo_templates.sql", () => {
    const sqlPath = path.resolve(
      import.meta.dirname,
      "../../../supabase/migrations/202612240003_iskra_v46_qr_promo_templates.sql"
    );
    const sql = fs.readFileSync(sqlPath, "utf8");

    expect(sql).toContain("CREATE TABLE IF NOT EXISTS public.qr_promo_templates");
    expect(sql).toContain("ALTER TABLE public.qr_promo_templates ENABLE ROW LEVEL SECURITY;");
    expect(sql).toContain("USING (active = true)");
    expect(sql).toContain(
      "REVOKE INSERT, UPDATE, DELETE ON TABLE public.qr_promo_templates FROM PUBLIC, anon, authenticated;"
    );
    expect(sql).toContain("NOTIFY pgrst, 'reload schema';");
  });
});
