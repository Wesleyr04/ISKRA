import fs from "node:fs";
import path from "node:path";
import * as React from "react";
import { fireEvent, render, screen, waitFor } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import { AcervoClient } from "@/components/acervo/AcervoClient";
import { AdminAcervoTab } from "@/components/admin/AdminAcervoTab";
import { ArtworkDetailView } from "@/components/circulation/ArtworkDetailView";
import { createAcervoItemSchema, isSafeHttpsUrl } from "@/domain/schemas/acervo.schema";
import type { AcervoItemDTO } from "@/domain/types/acervo";
import { PREVIEW_PUBLIC_ARTWORKS } from "@/repositories/memory/in-memory-circulation.repository";
import * as authServiceModule from "@/services/auth.service";
import { AuthGuardError } from "@/services/auth.service";

const SAMPLE_ITEMS: readonly AcervoItemDTO[] = [
  {
    id: "11111111-1111-4111-8111-111111111111",
    titulo: "Pack de Samples SP Vol. 1",
    categoria: "samples",
    descricao_curta: "Gravações de rua, metrô e texturas analógicas em WAV.",
    formato: "ZIP",
    tamanho: "85 MB",
    drive_url: "https://drive.google.com/drive/folders/sample-pack-01",
    obra_id: null,
    created_at: "2027-01-01T12:00:00.000Z",
  },
  {
    id: "22222222-2222-4222-8222-222222222222",
    titulo: "Zine Frequência Morta #02",
    categoria: "hqs_zines",
    descricao_curta: "Edição em preto e branco pronta para imprimir.",
    formato: "PDF",
    tamanho: "32 pág.",
    drive_url: "https://drive.google.com/file/d/zine-02/view",
    obra_id: PREVIEW_PUBLIC_ARTWORKS[0].id,
    created_at: "2027-01-01T10:00:00.000Z",
  },
];

describe("RUÍDO — Seção Acervo (Google Drive, RLS Admin-Only, Filtros e Vínculo com Obra)", () => {
  afterEach(() => {
    vi.restoreAllMocks();
  });

  it("1. Validação Zod exige drive_url https:// válida, categoria fechada e descricao_curta <= 120 chars", () => {
    expect(isSafeHttpsUrl("https://drive.google.com/drive/folders/abc")).toBe(
      true
    );
    expect(isSafeHttpsUrl("http://drive.google.com/file/d/abc")).toBe(false);
    expect(isSafeHttpsUrl("javascript:alert(1)")).toBe(false);
    expect(isSafeHttpsUrl("not-a-url")).toBe(false);

    expect(
      createAcervoItemSchema.safeParse({
        titulo: "Livro Aberto",
        categoria: "livros",
        descricao_curta: "a".repeat(121),
        drive_url: "https://drive.google.com/file/d/livro/view",
      }).success
    ).toBe(false);

    expect(
      createAcervoItemSchema.safeParse({
        titulo: "Livro Aberto",
        categoria: "invalida",
        drive_url: "https://drive.google.com/file/d/livro/view",
      }).success
    ).toBe(false);

    const ok = createAcervoItemSchema.safeParse({
      titulo: "Pack de Samples",
      categoria: "samples",
      descricao_curta: "Loops gravados na Paulista.",
      formato: "ZIP",
      tamanho: "85 MB",
      drive_url: "https://drive.google.com/drive/folders/pack01",
      obra_id: null,
    });
    expect(ok.success).toBe(true);
  });

  it("2. Migration SQL cria public.acervo_itens com RLS público em SELECT e admin-only em INSERT/UPDATE/DELETE", () => {
    const sql = fs.readFileSync(
      path.join(
        process.cwd(),
        "supabase/migrations/202701020001_ruido_acervo_itens.sql"
      ),
      "utf8"
    );

    expect(sql).toContain("CREATE TABLE IF NOT EXISTS public.acervo_itens");
    expect(sql).toContain(
      "categoria IN ('samples', 'hqs_zines', 'livros', 'outros')"
    );
    expect(sql).toContain("char_length(descricao_curta) <= 120");
    expect(sql).toContain("drive_url ~ '^https://'");
    expect(sql).toContain("REFERENCES public.artworks(id) ON DELETE SET NULL");
    expect(sql).toContain("ALTER TABLE public.acervo_itens ENABLE ROW LEVEL SECURITY;");
    expect(sql).toContain('CREATE POLICY "acervo_itens_public_read"');
    expect(sql).toContain('CREATE POLICY "acervo_itens_admin_insert"');
    expect(sql).toContain('CREATE POLICY "acervo_itens_admin_update"');
    expect(sql).toContain('CREATE POLICY "acervo_itens_admin_delete"');
    expect(sql).toContain("public.is_admin()");
  });

  it("3. APIs /api/acervo e /api/acervo/[id] bloqueiam POST/PATCH/DELETE sem admin (401/403)", async () => {
    const { POST: postAcervo } = await import("@/app/api/acervo/route");
    const { PATCH: patchAcervo, DELETE: deleteAcervo } = await import(
      "@/app/api/acervo/[id]/route"
    );

    vi.spyOn(authServiceModule, "requireStaffRole").mockRejectedValueOnce(
      new AuthGuardError("UNAUTHENTICATED", "Autenticação obrigatória.")
    );
    const unauthPost = await postAcervo(
      new Request("http://localhost:3000/api/acervo", {
        method: "POST",
        body: JSON.stringify({}),
      })
    );
    expect(unauthPost.status).toBe(401);

    vi.spyOn(authServiceModule, "requireStaffRole").mockRejectedValueOnce(
      new AuthGuardError("FORBIDDEN", "Permissão insuficiente.")
    );
    const forbiddenPatch = await patchAcervo(
      new Request(
        "http://localhost:3000/api/acervo/11111111-1111-4111-8111-111111111111",
        { method: "PATCH", body: JSON.stringify({ titulo: "Teste" }) }
      ),
      { params: Promise.resolve({ id: "11111111-1111-4111-8111-111111111111" }) }
    );
    expect(forbiddenPatch.status).toBe(403);

    vi.spyOn(authServiceModule, "requireStaffRole").mockRejectedValueOnce(
      new AuthGuardError("FORBIDDEN", "Permissão insuficiente.")
    );
    const forbiddenDelete = await deleteAcervo(
      new Request(
        "http://localhost:3000/api/acervo/11111111-1111-4111-8111-111111111111",
        { method: "DELETE" }
      ),
      { params: Promise.resolve({ id: "11111111-1111-4111-8111-111111111111" }) }
    );
    expect(forbiddenDelete.status).toBe(403);
  });

  it("4. /acervo exibe estado vazio limpo sem mocks, filtra por categoria e abre links externos seguros no Drive", () => {
    const { unmount } = render(<AcervoClient initialItems={[]} />);
    expect(screen.getByRole("heading", { name: "Acervo" })).toBeInTheDocument();
    expect(
      screen.getByText("Samples, HQs, livros e arquivos livres para baixar.")
    ).toBeInTheDocument();
    expect(screen.getByTestId("acervo-empty-state")).toHaveTextContent(
      "Nenhum arquivo disponível ainda"
    );
    unmount();

    render(<AcervoClient initialItems={SAMPLE_ITEMS} />);
    expect(screen.getByText("Pack de Samples SP Vol. 1")).toBeInTheDocument();
    expect(screen.getByText("ZIP · 85 MB")).toBeInTheDocument();
    expect(screen.getByText("Zine Frequência Morta #02")).toBeInTheDocument();
    expect(screen.getByText("PDF · 32 pág.")).toBeInTheDocument();

    const driveLinks = screen.getAllByRole("link", { name: /Abrir no Drive/i });
    expect(driveLinks).toHaveLength(2);
    expect(driveLinks[0]).toHaveAttribute(
      "href",
      "https://drive.google.com/drive/folders/sample-pack-01"
    );
    expect(driveLinks[0]).toHaveAttribute("target", "_blank");
    expect(driveLinks[0]).toHaveAttribute("rel", "noopener noreferrer");

    // Filtra por HQs & Zines
    fireEvent.click(screen.getByRole("tab", { name: "HQs & Zines" }));
    expect(
      screen.queryByText("Pack de Samples SP Vol. 1")
    ).not.toBeInTheDocument();
    expect(screen.getByText("Zine Frequência Morta #02")).toBeInTheDocument();

    // Filtra por Livros (sem itens nessa categoria)
    fireEvent.click(screen.getByRole("tab", { name: "Livros" }));
    expect(screen.getByTestId("acervo-empty-state")).toHaveTextContent(
      "Nenhum item nesta categoria"
    );
  });

  it("5. Página da obra exibe card discreto de download quando houver item do Acervo vinculado via obra_id", () => {
    const artwork = PREVIEW_PUBLIC_ARTWORKS[0];
    render(
      <ArtworkDetailView
        artwork={artwork}
        linkedAcervoItems={[SAMPLE_ITEMS[1]]}
      />
    );

    const card = screen.getByTestId("artwork-linked-acervo");
    expect(card).toHaveTextContent("Zine Frequência Morta #02");
    expect(card).toHaveTextContent("PDF · 32 pág.");
    const link = screen.getByRole("link", { name: /Abrir no Drive/i });
    expect(link).toHaveAttribute(
      "href",
      "https://drive.google.com/file/d/zine-02/view"
    );
    expect(link).toHaveAttribute("target", "_blank");
    expect(link).toHaveAttribute("rel", "noopener noreferrer");
  });

  it("6. Aba Acervo no /admin valida URL https://, cadastra novo item e permite excluir", async () => {
    const createdItem = SAMPLE_ITEMS[0];
    const fetchSpy = vi
      .spyOn(globalThis, "fetch")
      .mockResolvedValueOnce(
        new Response(JSON.stringify({ ok: true, items: [] }), {
          status: 200,
          headers: { "Content-Type": "application/json" },
        })
      )
      .mockResolvedValueOnce(
        new Response(JSON.stringify({ ok: true, item: createdItem }), {
          status: 201,
          headers: { "Content-Type": "application/json" },
        })
      )
      .mockResolvedValueOnce(
        new Response(JSON.stringify({ ok: true, id: createdItem.id }), {
          status: 200,
          headers: { "Content-Type": "application/json" },
        })
      );

    vi.spyOn(window, "confirm").mockReturnValue(true);

    render(<AdminAcervoTab artworks={[]} />);

    await waitFor(() => {
      expect(
        screen.getByText(/Nenhum item cadastrado no Acervo ainda/i)
      ).toBeInTheDocument();
    });

    // Tenta enviar URL http:// (insegura) -> validação client bloqueia antes do POST
    fireEvent.change(screen.getByLabelText(/Título \*/i), {
      target: { value: createdItem.titulo },
    });
    fireEvent.change(screen.getByLabelText(/Link público do Google Drive/i), {
      target: { value: "http://drive.google.com/inseguro" },
    });
    fireEvent.submit(screen.getByTestId("admin-acervo-form"));

    expect(
      screen.getByText(/Informe uma URL válida iniciada com https:\/\//i)
    ).toBeInTheDocument();
    expect(fetchSpy).toHaveBeenCalledTimes(1);

    // Envia URL https:// válida -> cria item e renderiza na lista
    fireEvent.change(screen.getByLabelText(/Link público do Google Drive/i), {
      target: { value: createdItem.drive_url },
    });
    fireEvent.submit(screen.getByTestId("admin-acervo-form"));

    await waitFor(() => {
      expect(
        screen.getByTestId(`admin-acervo-row-${createdItem.id}`)
      ).toBeInTheDocument();
    });

    // Exclui item da lista
    fireEvent.click(screen.getByRole("button", { name: /Excluir/i }));
    await waitFor(() => {
      expect(
        screen.queryByTestId(`admin-acervo-row-${createdItem.id}`)
      ).not.toBeInTheDocument();
    });
  });
});
