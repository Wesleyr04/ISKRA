import fs from "node:fs";
import path from "node:path";
import * as React from "react";
import { fireEvent, render, screen, waitFor } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import { AcervoClient } from "@/components/acervo/AcervoClient";
import { AdminAcervoTab } from "@/components/admin/AdminAcervoTab";
import { ArtworkDetailView } from "@/components/circulation/ArtworkDetailView";
import {
  createAcervoItemSchema,
  createAcervoPastaSchema,
  isSafeHttpsUrl,
  slugifyAcervoPastaNome,
  updateAcervoPastaSchema,
} from "@/domain/schemas/acervo.schema";
import {
  buildAcervoPastasTree,
  formatAcervoPastaPath,
  wouldCreateAcervoPastaCycle,
} from "@/lib/acervo/pastas-tree";
import type { AcervoItemDTO, AcervoPastaDTO } from "@/domain/types/acervo";
import { PREVIEW_PUBLIC_ARTWORKS } from "@/repositories/memory/in-memory-circulation.repository";
import * as authServiceModule from "@/services/auth.service";
import { AuthGuardError } from "@/services/auth.service";

const PASTA_A: AcervoPastaDTO = {
  id: "aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa",
  nome: "Fitas & Ruídos",
  slug: "fitas-ruidos",
  parent_id: null,
  ordem: 0,
  created_at: "2027-01-01T10:00:00.000Z",
};

const PASTA_B: AcervoPastaDTO = {
  id: "bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb",
  nome: "Publicações de Rua",
  slug: "publicacoes-de-rua",
  parent_id: null,
  ordem: 1,
  created_at: "2027-01-01T10:05:00.000Z",
};

const PASTA_VAZIA: AcervoPastaDTO = {
  id: "cccccccc-cccc-4ccc-8ccc-cccccccccccc",
  nome: "Estudos Gráficos",
  slug: "estudos-graficos",
  parent_id: null,
  ordem: 2,
  created_at: "2027-01-01T10:10:00.000Z",
};

const SAMPLE_ITEMS: readonly AcervoItemDTO[] = [
  {
    id: "11111111-1111-4111-8111-111111111111",
    titulo: "Gravações de Metrô SP Vol. 1",
    pasta_id: PASTA_A.id,
    pasta_nome: PASTA_A.nome,
    pasta_slug: PASTA_A.slug,
    descricao_curta: "Captações em campo e texturas analógicas em WAV.",
    formato: "ZIP",
    tamanho: "85 MB",
    drive_url: "https://drive.google.com/drive/folders/fitas-01",
    obra_id: null,
    created_at: "2027-01-01T12:00:00.000Z",
  },
  {
    id: "22222222-2222-4222-8222-222222222222",
    titulo: "Caderno Frequência Morta #02",
    pasta_id: PASTA_B.id,
    pasta_nome: PASTA_B.nome,
    pasta_slug: PASTA_B.slug,
    descricao_curta: "Edição em preto e branco pronta para imprimir.",
    formato: "PDF",
    tamanho: "32 pág.",
    drive_url: "https://drive.google.com/file/d/caderno-02/view",
    obra_id: PREVIEW_PUBLIC_ARTWORKS[0].id,
    created_at: "2027-01-01T10:00:00.000Z",
  },
];

describe("RUÍDO — Acervo com Pastas Dinâmicas (Migration, RLS, CRUD Admin e Filtros Públicos)", () => {
  afterEach(() => {
    vi.restoreAllMocks();
  });

  it("1. Validação Zod de pastas e itens (slug, pasta_id UUID, drive_url https://, descricao_curta <= 120 chars)", () => {
    expect(slugifyAcervoPastaNome("Fitas & Ruídos #01")).toBe("fitas-ruidos-01");
    expect(isSafeHttpsUrl("https://drive.google.com/drive/folders/abc")).toBe(
      true
    );
    expect(isSafeHttpsUrl("http://drive.google.com/file/d/abc")).toBe(false);
    expect(isSafeHttpsUrl("javascript:alert(1)")).toBe(false);

    expect(createAcervoPastaSchema.safeParse({ nome: "   " }).success).toBe(
      false
    );
    expect(createAcervoPastaSchema.safeParse({ nome: "!!!" }).success).toBe(
      false
    );
    expect(
      createAcervoPastaSchema.safeParse({ nome: "Fitas & Ruídos" }).success
    ).toBe(true);

    expect(
      createAcervoItemSchema.safeParse({
        titulo: "Arquivo sem pasta",
        pasta_id: "nao-e-uuid",
        drive_url: "https://drive.google.com/file/d/1/view",
      }).success
    ).toBe(false);

    expect(
      createAcervoItemSchema.safeParse({
        titulo: "Arquivo longo",
        pasta_id: PASTA_A.id,
        descricao_curta: "a".repeat(121),
        drive_url: "https://drive.google.com/file/d/1/view",
      }).success
    ).toBe(false);

    expect(
      createAcervoItemSchema.safeParse({
        titulo: "Arquivo válido",
        pasta_id: PASTA_A.id,
        descricao_curta: "Resumo curto.",
        formato: "ZIP",
        tamanho: "40 MB",
        drive_url: "https://drive.google.com/drive/folders/pack01",
        obra_id: null,
      }).success
    ).toBe(true);
  });

  it("2. Migration SQL 202701020002 cria acervo_pastas com RLS admin-only, vincula pasta_id ON DELETE SET NULL e remove categoria fixa", () => {
    const sql = fs.readFileSync(
      path.join(
        process.cwd(),
        "supabase/migrations/202701020002_ruido_acervo_pastas.sql"
      ),
      "utf8"
    );

    expect(sql).toContain("CREATE TABLE IF NOT EXISTS public.acervo_pastas");
    expect(sql).toContain("ALTER TABLE public.acervo_pastas ENABLE ROW LEVEL SECURITY;");
    expect(sql).toContain('CREATE POLICY "acervo_pastas_public_read"');
    expect(sql).toContain('CREATE POLICY "acervo_pastas_admin_insert"');
    expect(sql).toContain('CREATE POLICY "acervo_pastas_admin_update"');
    expect(sql).toContain('CREATE POLICY "acervo_pastas_admin_delete"');
    expect(sql).toContain("public.is_admin()");
    expect(sql).toContain(
      "REFERENCES public.acervo_pastas(id) ON DELETE SET NULL"
    );
    expect(sql).toContain("DROP COLUMN IF EXISTS categoria;");

    // Confirma que nenhuma categoria hardcoded antiga permaneceu nos arquivos do Acervo
    const typesCode = fs.readFileSync(
      path.join(process.cwd(), "src/domain/types/acervo.ts"),
      "utf8"
    );
    expect(typesCode).not.toMatch(/hqs_zines|ACERVO_CATEGORIAS/i);
  });

  it("3. APIs /api/acervo, /api/acervo/[id], /api/acervo/pastas e /api/acervo/pastas/[id] bloqueiam escrita sem admin (401/403)", async () => {
    const { POST: postItem } = await import("@/app/api/acervo/route");
    const { DELETE: deleteItem } = await import("@/app/api/acervo/[id]/route");
    const { POST: postPasta } = await import("@/app/api/acervo/pastas/route");
    const { PATCH: patchPasta, DELETE: deletePasta } = await import(
      "@/app/api/acervo/pastas/[id]/route"
    );

    vi.spyOn(authServiceModule, "requireStaffRole").mockRejectedValueOnce(
      new AuthGuardError("UNAUTHENTICATED", "Autenticação obrigatória.")
    );
    expect(
      (
        await postItem(
          new Request("http://localhost:3000/api/acervo", {
            method: "POST",
            body: JSON.stringify({}),
          })
        )
      ).status
    ).toBe(401);

    vi.spyOn(authServiceModule, "requireStaffRole").mockRejectedValueOnce(
      new AuthGuardError("FORBIDDEN", "Permissão insuficiente.")
    );
    expect(
      (
        await postPasta(
          new Request("http://localhost:3000/api/acervo/pastas", {
            method: "POST",
            body: JSON.stringify({ nome: "Teste" }),
          })
        )
      ).status
    ).toBe(403);

    vi.spyOn(authServiceModule, "requireStaffRole").mockRejectedValueOnce(
      new AuthGuardError("FORBIDDEN", "Permissão insuficiente.")
    );
    expect(
      (
        await patchPasta(
          new Request(`http://localhost:3000/api/acervo/pastas/${PASTA_A.id}`, {
            method: "PATCH",
            body: JSON.stringify({ nome: "Outro" }),
          }),
          { params: Promise.resolve({ id: PASTA_A.id }) }
        )
      ).status
    ).toBe(403);

    vi.spyOn(authServiceModule, "requireStaffRole").mockRejectedValueOnce(
      new AuthGuardError("FORBIDDEN", "Permissão insuficiente.")
    );
    expect(
      (
        await deletePasta(
          new Request(`http://localhost:3000/api/acervo/pastas/${PASTA_A.id}`, {
            method: "DELETE",
          }),
          { params: Promise.resolve({ id: PASTA_A.id }) }
        )
      ).status
    ).toBe(403);

    vi.spyOn(authServiceModule, "requireStaffRole").mockRejectedValueOnce(
      new AuthGuardError("FORBIDDEN", "Permissão insuficiente.")
    );
    expect(
      (
        await deleteItem(
          new Request(
            "http://localhost:3000/api/acervo/11111111-1111-4111-8111-111111111111",
            { method: "DELETE" }
          ),
          {
            params: Promise.resolve({
              id: "11111111-1111-4111-8111-111111111111",
            }),
          }
        )
      ).status
    ).toBe(403);
  });

  it("4. /acervo renderiza estado vazio sem categorias fixas e filtra dinamicamente pelas pastas criadas pelo admin", () => {
    const { unmount } = render(
      <AcervoClient initialItems={[]} initialPastas={[]} />
    );
    expect(screen.getByRole("heading", { name: "Acervo" })).toBeInTheDocument();
    expect(
      screen.queryByTestId("acervo-pastas-filter")
    ).not.toBeInTheDocument();
    expect(screen.queryByText(/HQs & Zines/i)).not.toBeInTheDocument();
    expect(screen.getByTestId("acervo-empty-state")).toHaveTextContent(
      "Nenhum arquivo disponível ainda"
    );
    unmount();

    render(
      <AcervoClient
        initialItems={SAMPLE_ITEMS}
        initialPastas={[PASTA_A, PASTA_B, PASTA_VAZIA]}
      />
    );

    // Filtros dinâmicos refletem exatamente as pastas do admin (+ Todos)
    expect(screen.getByRole("tab", { name: "Todos" })).toBeInTheDocument();
    expect(
      screen.getByRole("tab", { name: PASTA_A.nome })
    ).toBeInTheDocument();
    expect(
      screen.getByRole("tab", { name: PASTA_B.nome })
    ).toBeInTheDocument();
    expect(
      screen.getByRole("tab", { name: PASTA_VAZIA.nome })
    ).toBeInTheDocument();

    // Cards mostram nome da pasta correspondente + formato · tamanho + botão externo seguro
    expect(
      screen.getByText("Gravações de Metrô SP Vol. 1")
    ).toBeInTheDocument();
    expect(screen.getByText("ZIP · 85 MB")).toBeInTheDocument();
    const driveLinks = screen.getAllByRole("link", { name: /Abrir no Drive/i });
    expect(driveLinks[0]).toHaveAttribute("target", "_blank");
    expect(driveLinks[0]).toHaveAttribute("rel", "noopener noreferrer");

    // Filtra por pasta B
    fireEvent.click(screen.getByRole("tab", { name: PASTA_B.nome }));
    expect(
      screen.queryByText("Gravações de Metrô SP Vol. 1")
    ).not.toBeInTheDocument();
    expect(
      screen.getByText("Caderno Frequência Morta #02")
    ).toBeInTheDocument();

    // Filtra por pasta vazia
    fireEvent.click(screen.getByRole("tab", { name: PASTA_VAZIA.nome }));
    expect(screen.getByTestId("acervo-empty-state")).toHaveTextContent(
      "Nenhum item nesta pasta"
    );
  });

  it("5. Página da obra exibe card discreto com nome dinâmico da pasta quando item vinculado via obra_id", () => {
    const artwork = PREVIEW_PUBLIC_ARTWORKS[0];
    render(
      <ArtworkDetailView
        artwork={artwork}
        linkedAcervoItems={[SAMPLE_ITEMS[1]]}
      />
    );

    const card = screen.getByTestId("artwork-linked-acervo");
    expect(card).toHaveTextContent(PASTA_B.nome);
    expect(card).toHaveTextContent("PDF · 32 pág.");
    expect(card).toHaveTextContent("Caderno Frequência Morta #02");
  });

  it("6. Aba Acervo no /admin gerencia pastas (criar, renomear, excluir), mostra aviso sem pastas e cadastra item na pasta selecionada", async () => {
    const renamedPasta: AcervoPastaDTO = {
      ...PASTA_A,
      nome: "Fitas Urbanas",
      slug: "fitas-urbanas",
    };
    const createdItem: AcervoItemDTO = {
      ...SAMPLE_ITEMS[0],
      pasta_nome: renamedPasta.nome,
      pasta_slug: renamedPasta.slug,
    };

    const fetchSpy = vi
      .spyOn(globalThis, "fetch")
      // 1. Load inicial vazio (0 pastas, 0 itens)
      .mockResolvedValueOnce(
        new Response(JSON.stringify({ ok: true, items: [], pastas: [] }), {
          status: 200,
          headers: { "Content-Type": "application/json" },
        })
      )
      // 2. POST /api/acervo/pastas
      .mockResolvedValueOnce(
        new Response(JSON.stringify({ ok: true, pasta: PASTA_A }), {
          status: 201,
          headers: { "Content-Type": "application/json" },
        })
      )
      // 3. PATCH /api/acervo/pastas/[id] (Renomear)
      .mockResolvedValueOnce(
        new Response(JSON.stringify({ ok: true, pasta: renamedPasta }), {
          status: 200,
          headers: { "Content-Type": "application/json" },
        })
      )
      // 4. POST /api/acervo (Novo item vinculado à pasta dinâmica)
      .mockResolvedValueOnce(
        new Response(JSON.stringify({ ok: true, item: createdItem }), {
          status: 201,
          headers: { "Content-Type": "application/json" },
        })
      )
      // 5. DELETE /api/acervo/pastas/[id] (Exclui pasta mantendo item sem pasta)
      .mockResolvedValueOnce(
        new Response(JSON.stringify({ ok: true, id: renamedPasta.id }), {
          status: 200,
          headers: { "Content-Type": "application/json" },
        })
      );

    vi.spyOn(window, "confirm").mockReturnValue(true);

    render(<AdminAcervoTab artworks={[]} />);

    // Sem pastas -> exibe aviso curto orientando criar a primeira pasta acima
    await waitFor(() => {
      expect(
        screen.getByTestId("admin-acervo-no-pastas-notice")
      ).toBeInTheDocument();
    });
    expect(screen.getByLabelText(/Pasta \*/i)).toBeDisabled();

    // Cria primeira pasta
    fireEvent.change(screen.getByLabelText(/Nome da nova pasta/i), {
      target: { value: PASTA_A.nome },
    });
    fireEvent.submit(screen.getByTestId("admin-acervo-pasta-form"));

    await waitFor(() => {
      expect(
        screen.getByTestId(`admin-acervo-pasta-row-${PASTA_A.id}`)
      ).toBeInTheDocument();
    });
    expect(
      screen.queryByTestId("admin-acervo-no-pastas-notice")
    ).not.toBeInTheDocument();

    // Renomeia a pasta inline
    fireEvent.click(screen.getByRole("button", { name: /Renomear/i }));
    fireEvent.change(screen.getByLabelText(`Novo nome para ${PASTA_A.nome}`), {
      target: { value: renamedPasta.nome },
    });
    fireEvent.click(screen.getByRole("button", { name: /Salvar/i }));

    await waitFor(() => {
      expect(
        screen.getByTestId(`admin-acervo-pasta-row-${PASTA_A.id}`)
      ).toHaveTextContent(renamedPasta.nome);
    });

    // Cadastra item na pasta renomeada
    fireEvent.change(screen.getByLabelText(/Título \*/i), {
      target: { value: createdItem.titulo },
    });
    fireEvent.change(screen.getByLabelText(/Link público do Google Drive/i), {
      target: { value: createdItem.drive_url },
    });
    fireEvent.submit(screen.getByTestId("admin-acervo-form"));

    await waitFor(() => {
      expect(
        screen.getByTestId(`admin-acervo-row-${createdItem.id}`)
      ).toBeInTheDocument();
    });

    // Exclui pasta (com confirmação) -> pasta some e item permanece visível como "Sem pasta"
    const pastaRow = screen.getByTestId(`admin-acervo-pasta-row-${PASTA_A.id}`);
    fireEvent.click(
      pastaRow.querySelector("button:last-child") as HTMLButtonElement
    );

    await waitFor(() => {
      expect(
        screen.queryByTestId(`admin-acervo-pasta-row-${PASTA_A.id}`)
      ).not.toBeInTheDocument();
    });
    expect(
      screen.getByTestId(`admin-acervo-row-${createdItem.id}`)
    ).toHaveTextContent("Sem pasta");
    expect(fetchSpy).toHaveBeenCalledTimes(5);
  });

  it("7. Subpastas no Acervo: migration SQL anti-ciclo, árvore no admin (criar subpasta + mover), caminho completo e breadcrumb em /acervo", async () => {
    const sql = fs.readFileSync(
      path.join(
        process.cwd(),
        "supabase/migrations/202701020005_ruido_acervo_subpastas.sql"
      ),
      "utf8"
    );
    expect(sql).toContain("ADD COLUMN IF NOT EXISTS parent_id UUID NULL");
    expect(sql).toContain(
      "COALESCE(parent_id, '00000000-0000-0000-0000-000000000000'::uuid)"
    );
    expect(sql).toContain("lower(trim(nome))");
    expect(sql).toContain("prevent_acervo_pastas_cycle");
    expect(sql).toContain("PASTA_CYCLE_FORBIDDEN");

    const pastaLivros: AcervoPastaDTO = {
      id: "dddddddd-dddd-4ddd-8ddd-dddddddddddd",
      nome: "Livros",
      slug: "livros",
      parent_id: null,
      ordem: 0,
      created_at: "2027-01-02T10:00:00.000Z",
    };
    const pastaRomance: AcervoPastaDTO = {
      id: "eeeeeeee-eeee-4eee-8eee-eeeeeeeeeeee",
      nome: "Romance",
      slug: "romance",
      parent_id: pastaLivros.id,
      ordem: 1,
      created_at: "2027-01-02T10:05:00.000Z",
    };
    const pastaClassicos: AcervoPastaDTO = {
      id: "ffffffff-ffff-4fff-8fff-ffffffffffff",
      nome: "Clássicos",
      slug: "classicos",
      parent_id: pastaRomance.id,
      ordem: 2,
      created_at: "2027-01-02T10:10:00.000Z",
    };

    const allPastas = [pastaLivros, pastaRomance, pastaClassicos];
    expect(formatAcervoPastaPath(pastaRomance.id, allPastas)).toBe(
      "Livros / Romance"
    );
    expect(formatAcervoPastaPath(pastaClassicos.id, allPastas)).toBe(
      "Livros / Romance / Clássicos"
    );
    expect(
      wouldCreateAcervoPastaCycle(pastaLivros.id, pastaLivros.id, allPastas)
    ).toBe(true);
    expect(
      wouldCreateAcervoPastaCycle(pastaLivros.id, pastaClassicos.id, allPastas)
    ).toBe(true);
    expect(
      wouldCreateAcervoPastaCycle(pastaClassicos.id, pastaLivros.id, allPastas)
    ).toBe(false);
    expect(
      updateAcervoPastaSchema.safeParse({ parent_id: null }).success
    ).toBe(true);
    expect(buildAcervoPastasTree(allPastas).map((n) => n.depth)).toEqual([
      0, 1, 2,
    ]);

    // 7a. Página pública /acervo: raiz + pílulas secundárias de subpasta + breadcrumb clicável
    const itemRomance: AcervoItemDTO = {
      id: "33333333-3333-4333-8333-333333333333",
      titulo: "Dom Casmurro (Edição Livre)",
      pasta_id: pastaRomance.id,
      pasta_nome: pastaRomance.nome,
      pasta_slug: pastaRomance.slug,
      descricao_curta: "Texto integral revisado.",
      formato: "PDF",
      tamanho: "4 MB",
      drive_url: "https://drive.google.com/file/d/dom-casmurro/view",
      obra_id: null,
      created_at: "2027-01-02T11:00:00.000Z",
    };

    const { unmount } = render(
      <AcervoClient
        initialItems={[itemRomance]}
        initialPastas={[pastaLivros, pastaRomance]}
      />
    );

    const rootFilter = screen.getByTestId("acervo-pastas-filter");
    expect(rootFilter).toHaveTextContent("Todos");
    expect(rootFilter).toHaveTextContent("Livros");
    // Subpasta não polui a barra de raiz
    expect(rootFilter).not.toHaveTextContent("Romance");

    // Clica em Livros -> exibe breadcrumb e pílula secundária de Romance
    fireEvent.click(screen.getByRole("tab", { name: "Livros" }));
    expect(screen.getByTestId("acervo-breadcrumb")).toHaveTextContent(
      /Acervo.*Livros/
    );
    const subFilter = screen.getByTestId("acervo-subpastas-filter");
    expect(subFilter).toHaveTextContent("Romance");
    expect(screen.getByText("Dom Casmurro (Edição Livre)")).toBeInTheDocument();

    // Clica na subpasta Romance -> breadcrumb atualiza para Acervo / Livros / Romance
    fireEvent.click(screen.getByRole("tab", { name: /Romance/i }));
    expect(screen.getByTestId("acervo-breadcrumb")).toHaveTextContent(
      /Acervo.*Livros.*Romance/
    );
    expect(
      screen.getByTestId(`acervo-card-${itemRomance.id}`)
    ).toHaveTextContent("Livros / Romance");
    unmount();

    // 7b. AdminAcervoTab: criar subpasta, árvore indentada, select PASTA * com caminho completo e ação Mover
    const movedRomance: AcervoPastaDTO = {
      ...pastaRomance,
      parent_id: null,
    };

    vi.spyOn(globalThis, "fetch")
      .mockResolvedValueOnce(
        new Response(
          JSON.stringify({ ok: true, items: [], pastas: [pastaLivros] }),
          { status: 200, headers: { "Content-Type": "application/json" } }
        )
      )
      .mockResolvedValueOnce(
        new Response(JSON.stringify({ ok: true, pasta: pastaRomance }), {
          status: 201,
          headers: { "Content-Type": "application/json" },
        })
      )
      .mockResolvedValueOnce(
        new Response(JSON.stringify({ ok: true, pasta: movedRomance }), {
          status: 200,
          headers: { "Content-Type": "application/json" },
        })
      );

    render(<AdminAcervoTab artworks={[]} />);

    await waitFor(() => {
      expect(
        screen.getByTestId(`admin-acervo-pasta-row-${pastaLivros.id}`)
      ).toBeInTheDocument();
    });

    // Seleciona Livros como Pasta pai e cria subpasta Romance
    fireEvent.change(screen.getByTestId("admin-acervo-parent-select"), {
      target: { value: pastaLivros.id },
    });
    fireEvent.change(screen.getByLabelText(/Nome da nova pasta/i), {
      target: { value: "Romance" },
    });
    fireEvent.submit(screen.getByTestId("admin-acervo-pasta-form"));

    await waitFor(() => {
      const subRow = screen.getByTestId(
        `admin-acervo-pasta-row-${pastaRomance.id}`
      );
      expect(subRow).toHaveAttribute("data-depth", "1");
      expect(subRow).toHaveTextContent("↳");
      expect(subRow).toHaveTextContent("Romance");
    });

    // Select PASTA * no formulário de novo item exibe caminho completo "Livros / Romance"
    expect(screen.getByLabelText(/Pasta \*/i)).toHaveTextContent(
      "Livros / Romance"
    );

    // Move Romance de volta para Raiz
    const subRow = screen.getByTestId(
      `admin-acervo-pasta-row-${pastaRomance.id}`
    );
    const moveBtn = Array.from(subRow.querySelectorAll("button")).find((b) =>
      /Mover/i.test(b.textContent ?? "")
    );
    fireEvent.click(moveBtn!);
    fireEvent.change(screen.getByLabelText(/Destino para mover Romance/i), {
      target: { value: "" },
    });
    fireEvent.click(screen.getByRole("button", { name: /Salvar/i }));

    await waitFor(() => {
      expect(
        screen.getByTestId(`admin-acervo-pasta-row-${pastaRomance.id}`)
      ).toHaveAttribute("data-depth", "0");
    });
  });
});
