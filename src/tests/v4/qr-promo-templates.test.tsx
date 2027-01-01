import fs from "node:fs";
import path from "node:path";
import * as React from "react";
import { fireEvent, render, screen, waitFor } from "@testing-library/react";
import sharp from "sharp";
import { afterEach, describe, expect, it, vi } from "vitest";
import { AdminQrTemplatesTab } from "@/components/admin/AdminQrTemplatesTab";
import { AdminV4Console } from "@/components/admin/AdminV4Console";
import { ArtworkDetailView } from "@/components/circulation/ArtworkDetailView";
import { ArtworkQrKitSection } from "@/components/circulation/ArtworkQrKitSection";
import { SendArtworkForm } from "@/components/circulation/SendArtworkForm";
import type { AdminV4OverviewDTO } from "@/domain/types/admin-v4";
import type { StaffUser } from "@/domain/types/auth";
import type { PublicQrPromoTemplateDTO } from "@/domain/types/qr-templates";
import * as imageOptimizerModule from "@/lib/circulation/client-image-optimizer";
import {
  computeQrCanvasRect,
  getCalibratedQrPreset,
  pointerEventToNormalizedQrPosition,
  renderQrTemplateToCanvas,
} from "@/lib/circulation/qr-template-canvas";
import { computeAndValidateQrPlacement } from "@/domain/schemas/qr-templates.schema";
import {
  normalizeQuarantineContentType,
  uploadFileToQuarantineSignedUrl,
} from "@/lib/circulation/quarantine-upload";
import {
  InMemoryQrTemplatesRepository,
  InMemoryQrTemplatesStorage,
} from "@/repositories/memory/in-memory-qr-templates.repository";
import {
  PREVIEW_PUBLIC_ARTWORKS,
  SEED_NEIGHBORHOODS,
} from "@/repositories/memory/in-memory-circulation.repository";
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
      `filename="ruido-qr-vigilia-na-barra-funda-${activeTpl.slug}.png"`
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

  it("4. Página pública /obra/[slug] NÃO expõe QR Code permanente, Artes de divulgação nem Compartilhar; ArtworkQrKitSection (usado em /enviar) e /admin continuam funcionais", () => {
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

    // Página pública da obra (/obra/[slug]): limpa de ferramentas de divulgação e botão Compartilhar
    const { unmount: unmountDetail } = render(
      <ArtworkDetailView artwork={sampleArtwork} />
    );
    expect(
      screen.getByRole("link", { name: /Voltar às obras/i })
    ).toHaveAttribute("href", "/obras");
    expect(screen.getByRole("heading", { name: sampleArtwork.title })).toBeInTheDocument();
    expect(
      screen.queryByText(/QR Code permanente/i)
    ).not.toBeInTheDocument();
    expect(
      screen.queryByRole("link", { name: /Baixar PNG/i })
    ).not.toBeInTheDocument();
    expect(
      screen.queryByRole("link", { name: /Baixar SVG/i })
    ).not.toBeInTheDocument();
    expect(
      screen.queryByRole("region", { name: "Artes de divulgação" })
    ).not.toBeInTheDocument();
    expect(
      screen.queryByRole("button", { name: /Compartilhar/i })
    ).not.toBeInTheDocument();
    unmountDetail();

    // ArtworkQrKitSection (fluxo exclusivo do artista em /enviar): oculta com 0 templates e renderiza com >= 1
    const { rerender, unmount: unmountKit } = render(
      <ArtworkQrKitSection
        artworkId={sampleArtwork.id}
        artworkSlug={sampleArtwork.slug}
        artworkTitle={sampleArtwork.title}
        templates={[]}
      />
    );
    expect(
      screen.queryByRole("region", { name: "Artes de divulgação" })
    ).not.toBeInTheDocument();

    rerender(
      <ArtworkQrKitSection
        artworkId={sampleArtwork.id}
        artworkSlug={sampleArtwork.slug}
        artworkTitle={sampleArtwork.title}
        templates={sampleTemplates}
      />
    );
    expect(
      screen.getByRole("region", { name: "Artes de divulgação" })
    ).toBeInTheDocument();
    expect(screen.getByText("Lambe Urbano")).toBeInTheDocument();
    expect(
      screen.getByTestId("qr-kit-canvas-lambe-urbano")
    ).toHaveClass("block", "h-auto", "w-full");
    expect(
      screen.getByRole("button", { name: /Baixar arte \(JPG\)/i })
    ).toBeInTheDocument();
    expect(
      screen.getByRole("link", { name: /Versão servidor \(PNG\)/i })
    ).toHaveAttribute(
      "href",
      `/api/artworks/${sampleArtwork.slug}/qr-kit?template=lambe-urbano`
    );
    unmountKit();

    // Painel /admin exibe a aba "Artes QR" para admin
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

    const grantsPath = path.resolve(
      import.meta.dirname,
      "../../../supabase/migrations/202612240005_iskra_v46_qr_templates_grants.sql"
    );
    const grantsSql = fs.readFileSync(grantsPath, "utf8");
    expect(grantsSql).toContain(
      "GRANT ALL ON TABLE public.qr_promo_templates TO service_role;"
    );
    expect(grantsSql).toContain("NOTIFY pgrst, 'reload schema';");
  });

  it("6. AdminQrTemplatesTab aceita coordenadas com 4 casas decimais (0.3236 / 0.3219) com checkValidity() === true na criação e na edição inline e executa upload em 2 etapas", async () => {
    const existingTemplate = {
      id: "tpl-edit-1",
      slug: "lambe-base",
      name: "Lambe Base",
      description: "Teste",
      imageUrl: "/artworks/obra-01.jpg",
      imagePath: "qr-templates/tpl-edit-1.png",
      imageWidth: 1000,
      imageHeight: 1400,
      qrXRatio: 0.3236,
      qrYRatio: 0.3219,
      qrSizeRatio: 0.3512,
      qrQuietZone: true,
      active: true,
      displayOrder: 0,
      createdAt: "2026-12-24T12:00:00.000Z",
      updatedAt: "2026-12-24T12:00:00.000Z",
    };

    const fetchSpy = vi
      .spyOn(globalThis, "fetch")
      // 1. GET inicial da lista
      .mockResolvedValueOnce(
        new Response(
          JSON.stringify({ ok: true, templates: [existingTemplate] }),
          { status: 200, headers: { "Content-Type": "application/json" } }
        )
      )
      // 2. POST /api/admin/qr-templates/upload-url
      .mockResolvedValueOnce(
        new Response(
          JSON.stringify({
            ok: true,
            uploadUrl: "https://storage.local/signed-put",
            token: "tok-1",
            path: "qr-templates-staging/11111111-1111-4111-8111-111111111111.png",
            bucket: "iskra-media-quarantine",
          }),
          { status: 201, headers: { "Content-Type": "application/json" } }
        )
      )
      // 3. PUT direto ao Supabase Storage
      .mockResolvedValueOnce(new Response(null, { status: 200 }))
      // 4. POST /api/admin/qr-templates (JSON)
      .mockResolvedValueOnce(
        new Response(
          JSON.stringify({ ok: true, template: existingTemplate }),
          { status: 201, headers: { "Content-Type": "application/json" } }
        )
      )
      // 5. GET refresh após criação
      .mockResolvedValueOnce(
        new Response(
          JSON.stringify({ ok: true, templates: [existingTemplate] }),
          { status: 200, headers: { "Content-Type": "application/json" } }
        )
      );

    // Mock de URL.createObjectURL / Image para disparar dimensões reais (3543×3543px)
    const origCreateObjectUrl = URL.createObjectURL;
    const origRevokeObjectUrl = URL.revokeObjectURL;
    URL.createObjectURL = vi.fn(() => "blob:mock-template");
    URL.revokeObjectURL = vi.fn();

    const OrigImage = globalThis.Image;
    class MockImage {
      naturalWidth = 3543;
      naturalHeight = 3543;
      onload: (() => void) | null = null;
      onerror: (() => void) | null = null;
      set src(_v: string) {
        queueMicrotask(() => this.onload?.());
      }
    }
    globalThis.Image = MockImage as unknown as typeof Image;

    try {
      const { container } = render(<AdminQrTemplatesTab />);
      await waitFor(() => {
        expect(screen.getByText("Lambe Base")).toBeInTheDocument();
      });

      // Seleciona arquivo de 6,4 MB (3543×3543px)
      const fileInput = screen.getByLabelText(
        "Selecionar imagem-base da arte QR"
      );
      const fakeBigPng = new File(["png"], "template1.png", {
        type: "image/png",
      });
      Object.defineProperty(fakeBigPng, "size", {
        value: Math.round(6.4 * 1024 * 1024),
      });
      fireEvent.change(fileInput, { target: { files: [fakeBigPng] } });

      await waitFor(() => {
        expect(
          screen.getByText(/template1\.png — 3543×3543px · 6,4 MB/i)
        ).toBeInTheDocument();
      });

      // Preenche nome e coordenadas com 4 casas decimais
      fireEvent.change(screen.getByPlaceholderText(/Lambe Urbano/i), {
        target: { value: "Template Alta Res" },
      });
      const xNumInput = screen.getByLabelText(
        "Valor numérico Posição X do QR"
      ) as HTMLInputElement;
      const yNumInput = screen.getByLabelText(
        "Valor numérico Posição Y do QR"
      ) as HTMLInputElement;
      const sizeNumInput = screen.getByLabelText(
        "Valor numérico Tamanho do QR"
      ) as HTMLInputElement;

      expect(xNumInput.step).toBe("0.0001");
      expect(yNumInput.step).toBe("0.0001");
      expect(sizeNumInput.step).toBe("0.0001");

      fireEvent.change(xNumInput, { target: { value: "0.3236" } });
      fireEvent.change(yNumInput, { target: { value: "0.3219" } });
      fireEvent.change(sizeNumInput, { target: { value: "0.3512" } });

      const createForm = container.querySelector("form") as HTMLFormElement;
      expect(createForm.checkValidity()).toBe(true);

      fireEvent.submit(createForm);

      await waitFor(() => {
        expect(fetchSpy).toHaveBeenCalledTimes(5);
      });

      expect(fetchSpy.mock.calls[1]?.[0]).toBe(
        "/api/admin/qr-templates/upload-url"
      );
      expect(fetchSpy.mock.calls[2]?.[0]).toBe(
        "https://storage.local/signed-put"
      );
      expect(fetchSpy.mock.calls[2]?.[1]?.method).toBe("PUT");
      expect(fetchSpy.mock.calls[3]?.[0]).toBe("/api/admin/qr-templates");
      const finalPayload = JSON.parse(
        String(fetchSpy.mock.calls[3]?.[1]?.body)
      );
      expect(finalPayload).toMatchObject({
        quarantinePath:
          "qr-templates-staging/11111111-1111-4111-8111-111111111111.png",
        name: "Template Alta Res",
        qrXRatio: 0.3236,
        qrYRatio: 0.3219,
        qrSizeRatio: 0.3512,
      });

      // Abre edição inline e valida 4 casas decimais + checkValidity() === true
      fireEvent.click(screen.getByRole("button", { name: "Editar arte Lambe Base" }));
      const editForm = screen.getByRole("form", {
        name: "Formulário de edição de Lambe Base",
      }) as HTMLFormElement;
      const editX = screen.getByLabelText(
        "Editar Posição X de Lambe Base"
      ) as HTMLInputElement;
      const editY = screen.getByLabelText(
        "Editar Posição Y de Lambe Base"
      ) as HTMLInputElement;
      expect(editX.step).toBe("0.0001");
      expect(editY.step).toBe("0.0001");
      expect(editForm.checkValidity()).toBe(true);
    } finally {
      globalThis.Image = OrigImage;
      URL.createObjectURL = origCreateObjectUrl;
      URL.revokeObjectURL = origRevokeObjectUrl;
    }
  });

  it("7. Upload em 2 etapas (POST upload-url + POST qr-templates JSON): valida auth, anti-path-traversal, >10MB, cleanup obrigatório em sucesso/falha e sanitização 5xx", async () => {
    const { service, storage, repository } = createQrTemplatesHarness();
    vi.spyOn(
      qrTemplatesServiceModule,
      "createProductionQrTemplatesService"
    ).mockReturnValue(service);

    const { POST: postUploadUrl } = await import(
      "@/app/api/admin/qr-templates/upload-url/route"
    );
    const { POST: postTemplate } = await import(
      "@/app/api/admin/qr-templates/route"
    );

    // 7a. Sem sessão -> 401; papel insuficiente -> 403
    vi.spyOn(authServiceModule, "requireStaffRole").mockRejectedValueOnce(
      new AuthGuardError("UNAUTHENTICATED", "Autenticação obrigatória.")
    );
    const unauthUrlRes = await postUploadUrl(
      new Request("http://localhost:3000/api/admin/qr-templates/upload-url", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          fileName: "a.png",
          mimeType: "image/png",
          fileSize: 1024,
        }),
      })
    );
    expect(unauthUrlRes.status).toBe(401);

    vi.spyOn(authServiceModule, "requireStaffRole").mockRejectedValueOnce(
      new AuthGuardError("FORBIDDEN", "Permissão insuficiente.")
    );
    const forbiddenUrlRes = await postUploadUrl(
      new Request("http://localhost:3000/api/admin/qr-templates/upload-url", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          fileName: "a.png",
          mimeType: "image/png",
          fileSize: 1024,
        }),
      })
    );
    expect(forbiddenUrlRes.status).toBe(403);

    // Autenticado como admin
    vi.spyOn(authServiceModule, "requireStaffRole").mockResolvedValue(
      ADMIN_STAFF
    );

    // 7b. Rejeita > 10 MB e formato inválido na Etapa 1
    const tooBigRes = await postUploadUrl(
      new Request("http://localhost:3000/api/admin/qr-templates/upload-url", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          fileName: "enorme.png",
          mimeType: "image/png",
          fileSize: 11 * 1024 * 1024,
        }),
      })
    );
    expect(tooBigRes.status).toBe(400);

    const badMimeRes = await postUploadUrl(
      new Request("http://localhost:3000/api/admin/qr-templates/upload-url", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          fileName: "vetor.svg",
          mimeType: "image/svg+xml",
          fileSize: 1024,
        }),
      })
    );
    expect(badMimeRes.status).toBe(400);

    // 7c. Anti-path-traversal em quarantinePath -> 400 INVALID_QUARANTINE_PATH
    for (const maliciousPath of [
      "artworks/outra-pasta/img.png",
      "qr-templates-staging/../secret.png",
      "qr-templates-staging/..\\secret.png",
      "qr-templates/arquivo-publico.png",
    ]) {
      const travRes = await postTemplate(
        new Request("http://localhost:3000/api/admin/qr-templates", {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({
            quarantinePath: maliciousPath,
            name: "Tentativa Path Traversal",
            qrXRatio: 0.3,
            qrYRatio: 0.3,
            qrSizeRatio: 0.3,
          }),
        })
      );
      expect(travRes.status).toBe(400);
    }

    // 7d. Fluxo completo de sucesso (Etapa 1 -> Staging -> Etapa 2 JSON -> sharp + cleanup + audit log)
    const validPng = await makeTemplatePng(1200, 1200);
    const signedRes = await postUploadUrl(
      new Request("http://localhost:3000/api/admin/qr-templates/upload-url", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          fileName: "template1.png",
          mimeType: "image/png",
          fileSize: validPng.byteLength,
        }),
      })
    );
    expect(signedRes.status).toBe(201);
    const signedJson = (await signedRes.json()) as {
      ok: boolean;
      path: string;
      bucket: string;
    };
    expect(signedJson.bucket).toBe("iskra-media-quarantine");
    expect(signedJson.path).toMatch(/^qr-templates-staging\/.*\.png$/);

    // Simula PUT direto do navegador na quarentena
    storage.stagingFiles.set(signedJson.path, {
      buffer: validPng,
      contentType: "image/png",
    });

    const createdRes = await postTemplate(
      new Request("http://localhost:3000/api/admin/qr-templates", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          quarantinePath: signedJson.path,
          name: "Quadrado 1:1",
          description: "Feed e adesivo",
          qrXRatio: 0.3236,
          qrYRatio: 0.3219,
          qrSizeRatio: 0.3512,
          qrQuietZone: true,
          active: true,
          displayOrder: 0,
        }),
      })
    );
    expect(createdRes.status).toBe(201);
    // Quarentena limpa, arquivo final salvo e auditoria gravada
    expect(storage.stagingFiles.size).toBe(0);
    expect(storage.files.size).toBe(1);
    expect(repository.auditLogs).toHaveLength(1);

    // 7e. Cleanup obrigatório na quarentena mesmo quando falha a validação geométrica
    const failPath =
      "qr-templates-staging/22222222-2222-4222-8222-222222222222.png";
    storage.stagingFiles.set(failPath, {
      buffer: validPng,
      contentType: "image/png",
    });
    const outOfBoundsRes = await postTemplate(
      new Request("http://localhost:3000/api/admin/qr-templates", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          quarantinePath: failPath,
          name: "Fora dos Limites",
          qrXRatio: 0.85,
          qrYRatio: 0.3,
          qrSizeRatio: 0.35,
        }),
      })
    );
    expect(outOfBoundsRes.status).toBe(422);
    expect(storage.stagingFiles.size).toBe(0);

    // 7f. Erro interno do PostgreSQL/PostgREST (42501) nunca vaza detalhes ao cliente
    const consoleErrSpy = vi
      .spyOn(console, "error")
      .mockImplementation(() => {});
    const errPath =
      "qr-templates-staging/33333333-3333-4333-8333-333333333333.png";
    storage.stagingFiles.set(errPath, {
      buffer: validPng,
      contentType: "image/png",
    });
    vi.spyOn(repository, "insertTemplate").mockRejectedValueOnce(
      new Error("permission denied for table qr_promo_templates (42501)")
    );

    const dbErrRes = await postTemplate(
      new Request("http://localhost:3000/api/admin/qr-templates", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          quarantinePath: errPath,
          name: "Erro Banco",
          qrXRatio: 0.3,
          qrYRatio: 0.3,
          qrSizeRatio: 0.35,
        }),
      })
    );
    expect(dbErrRes.status).toBe(500);
    const rawErr = await dbErrRes.text();
    expect(rawErr).not.toContain("permission denied");
    expect(rawErr).not.toContain("qr_promo_templates");
    expect(rawErr).not.toContain("42501");
    expect(storage.stagingFiles.size).toBe(0);
    expect(consoleErrSpy).toHaveBeenCalled();
  });

  it("8. GET /api/qr-templates retorna Cache-Control: no-store e somente templates ativos", async () => {
    const { service } = createQrTemplatesHarness();
    const basePng = await makeTemplatePng(1000, 1000);

    await service.createTemplate({
      staff: ADMIN_STAFF,
      imageBuffer: basePng,
      declaredMime: "image/png",
      rawFields: {
        name: "Lambe Ativo",
        qr_x_ratio: 0.3,
        qr_y_ratio: 0.3,
        qr_size_ratio: 0.35,
        active: true,
      },
    });
    await service.createTemplate({
      staff: ADMIN_STAFF,
      imageBuffer: basePng,
      declaredMime: "image/png",
      rawFields: {
        name: "Lambe Inativo",
        qr_x_ratio: 0.3,
        qr_y_ratio: 0.3,
        qr_size_ratio: 0.35,
        active: false,
      },
    });

    vi.spyOn(
      qrTemplatesServiceModule,
      "createProductionQrTemplatesService"
    ).mockReturnValue(service);

    const { GET: getPublicTemplates } = await import(
      "@/app/api/qr-templates/route"
    );
    const res = await getPublicTemplates();
    expect(res.status).toBe(200);
    expect(res.headers.get("cache-control")).toBe("no-store");

    const body = (await res.json()) as {
      ok: boolean;
      templates: PublicQrPromoTemplateDTO[];
    };
    expect(body.ok).toBe(true);
    expect(body.templates).toHaveLength(1);
    expect(body.templates[0]?.slug).toBe("lambe-ativo");
  });

  it("9. SendArtworkForm com qrTemplates=[] atualiza /api/qr-templates (no-store) após publicar e exibe Artes de divulgação imediatamente", async () => {
    vi.spyOn(imageOptimizerModule, "optimizeImageForUpload").mockImplementation(
      async (file) => file
    );

    const activeTemplate: PublicQrPromoTemplateDTO = {
      id: "tpl-live-1",
      slug: "lambe1",
      name: "lambe1",
      description: "Arte pronta para impressão",
      imageUrl: "/artworks/obra-01.jpg",
      imageWidth: 3543,
      imageHeight: 3543,
      qrXRatio: 0.3236,
      qrYRatio: 0.3219,
      qrSizeRatio: 0.3512,
      qrQuietZone: true,
      displayOrder: 0,
    };

    const fetchSpy = vi
      .spyOn(globalThis, "fetch")
      .mockImplementation(async (input) => {
        const url = typeof input === "string" ? input : input.toString();
        if (url === "/api/uploads/authorize") {
          return new Response(
            JSON.stringify({
              ok: true,
              upload_session_id: "sess-live-1",
              uploads: [
                {
                  slot: "image",
                  position: 0,
                  signed_url: "https://storage.local/quarantine-put-1",
                  mime_type: "image/jpeg",
                },
              ],
            }),
            { status: 201, headers: { "Content-Type": "application/json" } }
          );
        }
        if (url === "https://storage.local/quarantine-put-1") {
          return new Response(null, { status: 200 });
        }
        if (url === "/api/artworks") {
          return new Response(
            JSON.stringify({
              ok: true,
              artwork_id: "art-live-1",
              slug: "obra-teste-qr",
              qr_code: "QrCodeLive123",
              qr_url: "https://iskra.art.br/q/QrCodeLive123",
              status: "published",
              participant: {
                vulgo: "KORA",
                vulgo_slug: "kora",
                accent_color: "#FF4D2E",
              },
              qr_downloads: {
                png: "/api/artworks/art-live-1/qr?format=png",
                svg: "/api/artworks/art-live-1/qr?format=svg",
              },
              review_notice: null,
            }),
            { status: 201, headers: { "Content-Type": "application/json" } }
          );
        }
        if (url === "/api/qr-templates") {
          return new Response(
            JSON.stringify({ ok: true, templates: [activeTemplate] }),
            { status: 200, headers: { "Content-Type": "application/json" } }
          );
        }
        return new Response(JSON.stringify({ ok: false }), { status: 404 });
      });

    const { container } = render(
      <SendArtworkForm
        neighborhoods={SEED_NEIGHBORHOODS}
        qrTemplates={[]}
        storageSource="supabase"
      />
    );

    fireEvent.change(screen.getByLabelText(/Seu vulgo artístico/i), {
      target: { value: "KORA" },
    });
    fireEvent.change(screen.getByLabelText(/Defina ou gere um PIN/i), {
      target: { value: "AbCd1234" },
    });

    // Seleciona Estado -> Cidade -> Bairro
    const firstNeighborhood = SEED_NEIGHBORHOODS[0];
    fireEvent.change(screen.getByLabelText("Estado da obra"), {
      target: { value: firstNeighborhood.state_code },
    });
    const cityCombobox = screen.getByLabelText("Cidade da obra");
    fireEvent.focus(cityCombobox);
    fireEvent.change(cityCombobox, {
      target: { value: firstNeighborhood.city_name },
    });
    fireEvent.mouseDown(
      screen.getByRole("option", { name: firstNeighborhood.city_name })
    );
    fireEvent.change(screen.getByLabelText("Bairro da obra"), {
      target: { value: firstNeighborhood.id },
    });

    fireEvent.change(screen.getByLabelText(/Título da obra/i), {
      target: { value: "Obra Teste QR" },
    });
    fireEvent.change(screen.getByLabelText(/^Descrição$/i), {
      target: { value: "Registro urbano em circulação para validação de kit QR." },
    });

    const imgInput = container.querySelector(
      'input[type="file"][accept*="image"]'
    ) as HTMLInputElement;
    const sampleJpg = new File([new Uint8Array([0xff, 0xd8, 0xff, 0xd9])], "foto.jpg", {
      type: "image/jpeg",
    });
    fireEvent.change(imgInput, { target: { files: [sampleJpg] } });

    const form = container.querySelector("form") as HTMLFormElement;
    fireEvent.submit(form);

    await waitFor(() => {
      expect(
        screen.getByText(/QR Code pronto para circular/i)
      ).toBeInTheDocument();
    });

    // QR cru (PNG/SVG) permanece intacto
    expect(
      screen.getByRole("link", { name: /Baixar PNG/i })
    ).toHaveAttribute("href", "/api/artworks/art-live-1/qr?format=png");
    expect(
      screen.getByRole("link", { name: /Baixar SVG/i })
    ).toHaveAttribute("href", "/api/artworks/art-live-1/qr?format=svg");

    // E o refresh ao vivo exibe imediatamente o bloco unificado (QR puro + Artes de divulgação) com lambe1
    await waitFor(() => {
      expect(
        screen.getByRole("region", { name: /artes de divulgação/i })
      ).toBeInTheDocument();
      expect(screen.getByText("lambe1")).toBeInTheDocument();
    });
    expect(
      screen.getByRole("button", { name: /Baixar arte \(JPG\)/i })
    ).toBeInTheDocument();
    expect(
      screen.getByRole("link", { name: /Versão servidor \(PNG\)/i })
    ).toHaveAttribute(
      "href",
      "/api/artworks/obra-teste-qr/qr-kit?template=lambe1"
    );

    const qrTemplatesCall = fetchSpy.mock.calls.find(
      (call) => call[0] === "/api/qr-templates"
    );
    expect(qrTemplatesCall?.[1]).toMatchObject({ cache: "no-store" });
  });

  it("10. Helper de upload para quarentena normaliza MIME mobile, faz 1 retry em falha transitória e sanitiza erros definitivos", async () => {
    expect(
      normalizeQuarantineContentType({
        file: { name: "IMG_001.JPG", type: "image/jpg" },
        slot: "image",
      })
    ).toBe("image/jpeg");

    expect(
      normalizeQuarantineContentType({
        file: { name: "foto-mobile.png", type: "" },
        slot: "image",
      })
    ).toBe("image/png");

    expect(
      normalizeQuarantineContentType({
        file: { name: "trilha.wav", type: "audio/wav; codecs=1" },
        slot: "audio",
      })
    ).toBe("audio/wav");

    expect(
      normalizeQuarantineContentType({
        file: { name: "gravacao-estranha.bin", type: "audio/x-custom-mobile" },
        slot: "audio",
      })
    ).toBe("application/octet-stream");

    // Retry automático em erro de rede (1ª falha -> 2ª sucesso)
    const retryNetworkSpy = vi
      .spyOn(globalThis, "fetch")
      .mockRejectedValueOnce(new TypeError("Failed to fetch"))
      .mockResolvedValueOnce(new Response(null, { status: 200 }));

    await expect(
      uploadFileToQuarantineSignedUrl({
        signedUrl: "https://storage.local/put-retry",
        file: new Blob(["abc"], { type: "image/jpeg" }),
        contentType: "image/jpeg",
        retryDelayMs: 0,
      })
    ).resolves.toBeUndefined();
    expect(retryNetworkSpy).toHaveBeenCalledTimes(2);
    expect(retryNetworkSpy.mock.calls[0]?.[1]).toMatchObject({
      method: "PUT",
      headers: { "Content-Type": "image/jpeg", "x-upsert": "true" },
    });

    // Retry onde a 1ª tentativa perdeu resposta de rede mas já subiu no servidor -> 2ª volta 400/409 KeyAlreadyExists (idempotente)
    vi.restoreAllMocks();
    const retry409Spy = vi
      .spyOn(globalThis, "fetch")
      .mockRejectedValueOnce(new TypeError("Failed to fetch"))
      .mockResolvedValueOnce(
        new Response(
          '{"statusCode":"409","error":"Duplicate","message":"The resource already exists","code":"KeyAlreadyExists"}',
          { status: 400 }
        )
      );

    await expect(
      uploadFileToQuarantineSignedUrl({
        signedUrl: "https://storage.local/put-409-retry",
        file: new Blob(["abc"], { type: "image/jpeg" }),
        contentType: "image/jpeg",
        retryDelayMs: 0,
      })
    ).resolves.toBeUndefined();
    expect(retry409Spy).toHaveBeenCalledTimes(2);

    // Retry automático em HTTP 503 -> sucesso na 2ª tentativa
    vi.restoreAllMocks();
    const retry503Spy = vi
      .spyOn(globalThis, "fetch")
      .mockResolvedValueOnce(new Response("upstream timeout", { status: 503 }))
      .mockResolvedValueOnce(new Response(null, { status: 200 }));

    await expect(
      uploadFileToQuarantineSignedUrl({
        signedUrl: "https://storage.local/put-503",
        file: new Blob(["abc"]),
        contentType: "image/png",
        retryDelayMs: 0,
      })
    ).resolves.toBeUndefined();
    expect(retry503Spy).toHaveBeenCalledTimes(2);

    // Erro 415 definitivo não faz retry e nunca vaza texto técnico interno do Storage
    vi.restoreAllMocks();
    const err415Spy = vi
      .spyOn(globalThis, "fetch")
      .mockResolvedValueOnce(
        new Response('{"statusCode":"415","error":"InvalidMimeType","message":"mime type image/heic is not supported"}', {
          status: 415,
        })
      );

    await expect(
      uploadFileToQuarantineSignedUrl({
        signedUrl: "https://storage.local/put-415",
        file: new Blob(["abc"]),
        contentType: "application/octet-stream",
        retryDelayMs: 0,
      })
    ).rejects.toThrow(/Formato de arquivo não aceito pela quarentena/i);
    expect(err415Spy).toHaveBeenCalledTimes(1);
  });

  it("11. ArtworkQrKitSection (forceLiveFetch): mostra carregamento, oferece 'Tentar novamente' em falha e só oculta após 200 OK com 0 artes", async () => {
    const activeTemplate: PublicQrPromoTemplateDTO = {
      id: "tpl-retry-1",
      slug: "lambe1",
      name: "lambe1",
      description: "Pronto para rua",
      imageUrl: "/artworks/obra-01.jpg",
      imageWidth: 3543,
      imageHeight: 3543,
      qrXRatio: 0.3213,
      qrYRatio: 0.3196,
      qrSizeRatio: 0.36,
      qrQuietZone: true,
      displayOrder: 0,
    };

    // 1ª tentativa falha (HTTP 500) -> 2ª tentativa (após clique em "Tentar novamente") retorna lambe1
    const fetchSpy = vi
      .spyOn(globalThis, "fetch")
      .mockResolvedValueOnce(
        new Response(JSON.stringify({ ok: false }), { status: 500 })
      )
      .mockResolvedValueOnce(
        new Response(
          JSON.stringify({ ok: true, templates: [activeTemplate] }),
          { status: 200, headers: { "Content-Type": "application/json" } }
        )
      );

    const { unmount } = render(
      <ArtworkQrKitSection
        artworkId="art-1"
        artworkSlug="obra-1"
        artworkTitle="Obra 1"
        templates={[]}
        forceLiveFetch
      />
    );

    // Estado de carregamento inicial visível (não retorna null silencioso)
    expect(
      screen.getByText(/Carregando artes de divulgação/i)
    ).toBeInTheDocument();

    // Após erro 500, exibe alerta + botão "Tentar novamente"
    await waitFor(() => {
      expect(
        screen.getByRole("button", { name: /Tentar novamente/i })
      ).toBeInTheDocument();
    });

    // Clique em "Tentar novamente" busca novamente com no-store e renderiza lambe1
    fireEvent.click(screen.getByRole("button", { name: /Tentar novamente/i }));

    await waitFor(() => {
      expect(screen.getByText("lambe1")).toBeInTheDocument();
    });
    expect(
      screen.getByRole("button", { name: /Baixar arte \(JPG\)/i })
    ).toBeInTheDocument();
    expect(
      screen.getByRole("link", { name: /Versão servidor \(PNG\)/i })
    ).toHaveAttribute("href", "/api/artworks/obra-1/qr-kit?template=lambe1");
    expect(fetchSpy).toHaveBeenCalledTimes(2);
    expect(fetchSpy.mock.calls[0]?.[1]).toMatchObject({ cache: "no-store" });
    unmount();

    // Quando a API responde 200 OK com 0 artes, a seção é ocultada normalmente
    vi.restoreAllMocks();
    vi.spyOn(globalThis, "fetch").mockResolvedValueOnce(
      new Response(JSON.stringify({ ok: true, templates: [] }), {
        status: 200,
        headers: { "Content-Type": "application/json" },
      })
    );

    render(
      <ArtworkQrKitSection
        artworkId="art-2"
        artworkSlug="obra-2"
        artworkTitle="Obra 2"
        templates={[]}
        forceLiveFetch
      />
    );

    await waitFor(() => {
      expect(
        screen.queryByRole("region", { name: "Artes de divulgação" })
      ).not.toBeInTheDocument();
    });
  });

  it("12. Fonte única de verdade (renderQrTemplateToCanvas): preview = exportação nas dimensões reais sem fillRect extra e presets template2/lambe1 calibrados", () => {
    const drawImage = vi.fn();
    const clearRect = vi.fn();
    const fillRect = vi.fn();
    const strokeRect = vi.fn();
    const save = vi.fn();
    const restore = vi.fn();

    const fakeCtx = {
      drawImage,
      clearRect,
      fillRect,
      strokeRect,
      save,
      restore,
      imageSmoothingEnabled: true,
      strokeStyle: "",
      lineWidth: 1,
    };

    const canvas = document.createElement("canvas");
    vi.spyOn(canvas, "getContext").mockReturnValue(fakeCtx as never);

    const templateImage = {
      naturalWidth: 3543,
      naturalHeight: 3543,
      width: 3543,
      height: 3543,
    } as HTMLImageElement;
    const qrSource = document.createElement("canvas");

    const preset2 = getCalibratedQrPreset("template2");
    const preset1 = getCalibratedQrPreset("lambe1");
    expect(preset2).not.toBeNull();
    expect(preset1).not.toBeNull();

    // Verifica que ambos os presets passam pela validação estrita de limites em 3543×3543
    const px2 = computeAndValidateQrPlacement({
      imageWidth: 3543,
      imageHeight: 3543,
      qrXRatio: preset2!.qrXRatio,
      qrYRatio: preset2!.qrYRatio,
      qrSizeRatio: preset2!.qrSizeRatio,
    });
    const px1 = computeAndValidateQrPlacement({
      imageWidth: 3543,
      imageHeight: 3543,
      qrXRatio: preset1!.qrXRatio,
      qrYRatio: preset1!.qrYRatio,
      qrSizeRatio: preset1!.qrSizeRatio,
    });
    // template2 encaixa estritamente dentro de [1638..3199] x [1556..3022]
    expect(px2.left).toBeGreaterThan(1638);
    expect(px2.left + px2.size).toBeLessThan(3199);
    expect(px2.top).toBeGreaterThan(1556);
    expect(px2.top + px2.size).toBeLessThan(3022);
    // lambe1 encaixa estritamente dentro de [1103..2438] x [1149..2392]
    expect(px1.left).toBeGreaterThan(1103);
    expect(px1.left + px1.size).toBeLessThan(2438);
    expect(px1.top).toBeGreaterThan(1149);
    expect(px1.top + px1.size).toBeLessThan(2392);

    // renderQrTemplateToCanvas usa naturalWidth/naturalHeight e desenha exatamente nas mesmas coordenadas
    const drawn = renderQrTemplateToCanvas({
      canvas,
      templateImage,
      qrSource,
      placement: {
        qrXRatio: preset2!.qrXRatio,
        qrYRatio: preset2!.qrYRatio,
        qrSizeRatio: preset2!.qrSizeRatio,
      },
      showEditorGuide: false,
    });

    expect(canvas.width).toBe(3543);
    expect(canvas.height).toBe(3543);
    expect(drawn).toEqual(
      computeQrCanvasRect(3543, 3543, {
        qrXRatio: preset2!.qrXRatio,
        qrYRatio: preset2!.qrYRatio,
        qrSizeRatio: preset2!.qrSizeRatio,
      })
    );
    expect(drawImage).toHaveBeenNthCalledWith(1, templateImage, 0, 0, 3543, 3543);
    expect(drawImage).toHaveBeenNthCalledWith(
      2,
      qrSource,
      px2.left,
      px2.top,
      px2.size,
      px2.size
    );
    expect(fillRect).not.toHaveBeenCalled();
    expect(strokeRect).not.toHaveBeenCalled();

    // Conversão de ponteiro para coordenadas normalizadas [0..1)
    const dragged = pointerEventToNormalizedQrPosition({
      clientX: 200,
      clientY: 200,
      rect: { left: 0, top: 0, width: 400, height: 400 },
      qrSizeRatio: 0.4,
    });
    expect(dragged).toEqual({ qrXRatio: 0.3, qrYRatio: 0.3 });
  });

  it("13. Pós-publicação: oculta introdução, unifica QR puro + Artes em carrossel horizontal com indicadores, recupera após reload e limpa estado ao clicar em 'Publicar outra obra'", async () => {
    const scrollToSpy = vi
      .spyOn(window, "scrollTo")
      .mockImplementation(() => {});
    const templateFixture = {
      id: "tpl-carousel-1",
      name: "Lambe Rua",
      slug: "lambe-rua",
      description: "Pronto para impressão",
      imageUrl: "https://example.supabase.co/storage/v1/object/public/iskra-media-public/qr-templates/lambe.png",
      imageWidth: 1080,
      imageHeight: 1350,
      qrXRatio: 0.3,
      qrYRatio: 0.5,
      qrSizeRatio: 0.4,
      qrQuietZone: true,
      displayOrder: 0,
    };
    const fetchSpy = vi
      .spyOn(globalThis, "fetch")
      .mockResolvedValue(
        new Response(
          JSON.stringify({ ok: true, templates: [templateFixture] }),
          {
            status: 200,
            headers: { "Content-Type": "application/json" },
          }
        )
      );

    const initialReceipt = {
      artwork_id: "art-reload-1",
      slug: "mural-na-paulista",
      title: "Mural na Paulista",
      qr_code: "QrReload1234",
      qr_url: "https://iskra-kappa.vercel.app/q/QrReload1234",
      status: "published",
      participant: {
        vulgo: "KORA",
        vulgo_slug: "kora",
        accent_color: "#6FA3B8",
      },
      qr_downloads: {
        png: "/api/artworks/art-reload-1/qr?format=png",
        svg: "/api/artworks/art-reload-1/qr?format=svg",
      },
      review_notice: null,
    };

    render(
      <SendArtworkForm
        neighborhoods={SEED_NEIGHBORHOODS}
        qrTemplates={[templateFixture]}
        storageSource="supabase"
        initialSubmitted={initialReceipt}
        initialSubmittedSlug="mural-na-paulista"
      />
    );

    // Introdução de publicação fica 100% oculta no estado de sucesso
    expect(
      screen.queryByTestId("send-artwork-intro-header")
    ).not.toBeInTheDocument();
    expect(
      screen.queryByText(/Colocar obra em circulação/i)
    ).not.toBeInTheDocument();

    // Carrossel único horizontal com Slide 1 (QR Puro) + Slides seguintes (Templates) e indicadores
    expect(screen.getByTestId("post-publish-result")).toBeInTheDocument();
    expect(
      screen.getByTestId("post-publish-unified-carousel")
    ).toBeInTheDocument();
    expect(screen.getByTestId("post-publish-carousel-hint")).toHaveTextContent(
      "Baixe o QR puro ou arraste para o lado para usar artes prontas para colar e divulgar."
    );
    expect(screen.getByTestId("post-publish-carousel-track")).toHaveClass(
      "overflow-x-auto",
      "snap-x",
      "snap-mandatory"
    );
    expect(screen.getByTestId("pure-qr-panel")).toBeInTheDocument();
    expect(screen.getByTestId("qr-kit-card-lambe-rua")).toBeInTheDocument();
    expect(
      screen.getByTestId("post-publish-carousel-controls")
    ).toHaveTextContent("1 / 2");
    expect(
      screen.getByTestId("post-publish-carousel-dots")
    ).toBeInTheDocument();
    expect(scrollToSpy).toHaveBeenCalledWith({ top: 0, behavior: "smooth" });

    // Botão explícito "Publicar outra obra" limpa o estado e volta a exibir introdução + formulário
    fireEvent.click(
      screen.getByRole("button", { name: /Publicar outra obra/i })
    );
    expect(screen.queryByTestId("post-publish-result")).not.toBeInTheDocument();
    expect(screen.getByTestId("send-artwork-intro-header")).toBeInTheDocument();
    expect(screen.getByLabelText(/Seu vulgo artístico/i)).toBeInTheDocument();
    expect(window.sessionStorage.getItem("ruido:last-published-artwork")).toBeNull();
    expect(fetchSpy).toHaveBeenCalled();
  });
});
