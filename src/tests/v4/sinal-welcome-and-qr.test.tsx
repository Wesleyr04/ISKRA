import * as React from "react";
import { render, screen, within } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import SinalPage from "@/app/sinal/page";
import { AdminQrTemplatesTab } from "@/components/admin/AdminQrTemplatesTab";
import * as authServiceModule from "@/services/auth.service";
import { AuthGuardError } from "@/services/auth.service";

describe("RUÍDO — Rota de Boas-Vindas /sinal + QR Code Institucional no /admin", () => {
  afterEach(() => {
    vi.restoreAllMocks();
  });

  it("1. Página /sinal renderiza ArcoRuidoCRT compacto, copy exata de chegada e os 3 destinos sem barra inferior nem bloqueios", () => {
    const { container } = render(<SinalPage />);

    expect(screen.getByTestId("sinal-welcome-page")).toBeInTheDocument();
    expect(screen.getByTestId("arco-ruido-crt")).toBeInTheDocument();
    expect(screen.getByTestId("arco-ruido-crt-brand")).toHaveTextContent(
      "RUÍDO"
    );

    expect(
      screen.getByRole("heading", { name: "Salve. Você sintonizou a Ruído." })
    ).toBeInTheDocument();
    expect(
      screen.getByText(
        /A gente conecta a parede da rua ao digital — sem cadastro, sem algoritmo e sem pressa\./i
      )
    ).toBeInTheDocument();
    expect(
      screen.getByText(
        /Se quiser deixar sua marca, escolha um vulgo e entre no mapa\./i
      )
    ).toBeInTheDocument();

    expect(
      screen.getByRole("link", { name: /Explorar obras/i })
    ).toHaveAttribute("href", "/obras");
    expect(
      screen.getByRole("link", { name: /Abrir acervo livre/i })
    ).toHaveAttribute("href", "/acervo");
    expect(
      screen.getByRole("link", { name: /Ver o mapa \(Domínio\)/i })
    ).toHaveAttribute("href", "/dominio");

    // Chegada limpa: sem barra inferior mobile poluindo a tela
    expect(
      container.querySelector('nav[aria-label="Navegação principal mobile"]')
    ).toBeNull();
  });

  it("2. GET /api/admin/sinal-qr exige staff autenticado (401/403) e gera PNG/SVG válidos apontando para /sinal", async () => {
    const { GET: getSinalQr } = await import(
      "@/app/api/admin/sinal-qr/route"
    );

    // Sem sessão -> 401
    vi.spyOn(authServiceModule, "requireStaffRole").mockRejectedValueOnce(
      new AuthGuardError("UNAUTHENTICATED", "Autenticação obrigatória.")
    );
    const unauth = await getSinalQr(
      new Request("https://iskra-kappa.vercel.app/api/admin/sinal-qr?format=svg")
    );
    expect(unauth.status).toBe(401);

    // Staff autenticado -> SVG válido com attachment
    vi.spyOn(authServiceModule, "requireStaffRole").mockResolvedValue({
      id: "admin-1",
      email: "admin@ruido.art",
      displayName: "Admin",
      role: "admin",
    });

    const svgRes = await getSinalQr(
      new Request("https://iskra-kappa.vercel.app/api/admin/sinal-qr?format=svg")
    );
    expect(svgRes.status).toBe(200);
    expect(svgRes.headers.get("content-type")).toContain("image/svg+xml");
    expect(svgRes.headers.get("content-disposition")).toContain(
      'filename="ruido-qr-sinal.svg"'
    );
    const svgText = await svgRes.text();
    expect(svgText).toContain("<svg");

    // Staff autenticado -> PNG binário válido com magic bytes PNG
    const pngRes = await getSinalQr(
      new Request("https://iskra-kappa.vercel.app/api/admin/sinal-qr?format=png")
    );
    expect(pngRes.status).toBe(200);
    expect(pngRes.headers.get("content-type")).toBe("image/png");
    expect(pngRes.headers.get("content-disposition")).toContain(
      'filename="ruido-qr-sinal.png"'
    );
    const pngBytes = new Uint8Array(await pngRes.arrayBuffer());
    expect(pngBytes[0]).toBe(0x89);
    expect(pngBytes[1]).toBe(0x50); // 'P'
    expect(pngBytes[2]).toBe(0x4e); // 'N'
    expect(pngBytes[3]).toBe(0x47); // 'G'
  });

  it("3. Aba Artes QR no /admin exibe o card de QR Code Institucional /sinal com Baixar PNG e Baixar SVG", async () => {
    vi.spyOn(globalThis, "fetch").mockResolvedValue(
      new Response(JSON.stringify({ ok: true, templates: [] }), {
        status: 200,
        headers: { "Content-Type": "application/json" },
      })
    );

    render(<AdminQrTemplatesTab />);

    const card = screen.getByTestId("admin-sinal-qr-card");
    expect(card).toHaveTextContent("QR Code Institucional · /sinal");
    expect(
      within(card).getByRole("link", { name: /Baixar PNG/i })
    ).toHaveAttribute("href", "/api/admin/sinal-qr?format=png");
    expect(
      within(card).getByRole("link", { name: /Baixar SVG/i })
    ).toHaveAttribute("href", "/api/admin/sinal-qr?format=svg");
    expect(
      within(card).getByRole("link", { name: /Abrir \/sinal/i })
    ).toHaveAttribute("href", "/sinal");
  });
});
