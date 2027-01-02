import * as React from "react";
import { render, screen, within } from "@testing-library/react";
import { describe, expect, it, vi } from "vitest";
import { SiteFooter, SiteHeader } from "@/components/layout";

vi.mock("next/navigation", () => ({
  usePathname: () => "/",
}));

describe("ISKRA navigation and layout shell", () => {
  it("renders desktop topbar, minimal mobile topbar and fixed bottom navigation with lean primary routes", () => {
    const { container } = render(<SiteHeader />);

    const headers = container.querySelectorAll("header");
    expect(headers).toHaveLength(2);
    expect(headers[0]).toHaveClass(
      "sticky",
      "top-0",
      "z-40",
      "bg-[#0c0c0c]/80",
      "backdrop-blur-md"
    );
    expect(headers[1]).toHaveClass("sticky", "top-0", "h-14", "md:hidden");

    const desktopNav = screen.getByRole("navigation", {
      name: "Navegação principal",
    });
    expect(
      within(desktopNav).getByRole("link", { name: "Início" })
    ).toHaveAttribute("aria-current", "page");
    expect(
      within(desktopNav).getByRole("link", { name: "Registros" })
    ).toHaveAttribute("href", "/feed");
    expect(
      within(desktopNav).getByRole("link", { name: "Obras" })
    ).toHaveAttribute("href", "/obras");
    expect(
      within(desktopNav).getByRole("link", { name: "Acervo" })
    ).toHaveAttribute("href", "/acervo");
    expect(
      within(desktopNav).getByRole("link", { name: "Prints" })
    ).toHaveAttribute("href", "/prints");
    expect(
      within(desktopNav).getByRole("link", { name: "Domínio" })
    ).toHaveAttribute("href", "/dominio");
    expect(
      within(desktopNav).getByRole("link", { name: "Coleção" })
    ).toHaveAttribute("href", "/colecao");

    // Topbar mobile expõe atalhos diretos e relativos para Acervo, Registros (/feed) e Coleção
    expect(
      within(headers[1]).getByRole("link", { name: /^Acervo$/i })
    ).toHaveAttribute("href", "/acervo");
    expect(
      within(headers[1]).getByRole("link", { name: /^Registros$/i })
    ).toHaveAttribute("href", "/feed");
    expect(
      within(headers[1]).getByRole("link", { name: /Coleção/i })
    ).toHaveAttribute("href", "/colecao");

    const mobileBottomNav = screen.getByRole("navigation", {
      name: "Navegação principal mobile",
    });
    expect(mobileBottomNav).toHaveClass("fixed", "bottom-0", "z-50", "md:hidden");
    expect(within(mobileBottomNav).getAllByRole("link")).toHaveLength(4);
    expect(
      within(mobileBottomNav).queryByRole("link", { name: "Prints" })
    ).not.toBeInTheDocument();
    expect(
      within(mobileBottomNav).getByRole("link", { name: "Início" })
    ).toHaveAttribute("href", "/");
    expect(
      within(mobileBottomNav).getByRole("link", { name: "Obras" })
    ).toHaveAttribute("href", "/obras");
    expect(
      within(mobileBottomNav).getByRole("link", { name: "Domínio" })
    ).toHaveAttribute("href", "/dominio");
    expect(
      within(mobileBottomNav).getByRole("link", { name: "Publicar" })
    ).toHaveAttribute("href", "/enviar");
  });

  it("renders minimalist footer with active routes, Converse conosco link, © 2026 RUÍDO and no newsletter or legacy links", () => {
    render(<SiteFooter />);

    expect(
      screen.getByText("Só o movimento liberta a estátua.")
    ).toBeInTheDocument();

    const footerNav = screen.getByRole("navigation", {
      name: "Navegação do rodapé",
    });
    expect(within(footerNav).getByRole("link", { name: "Início" })).toHaveAttribute("href", "/");
    expect(within(footerNav).getByRole("link", { name: "Registros" })).toHaveAttribute("href", "/feed");
    expect(within(footerNav).getByRole("link", { name: "Obras" })).toHaveAttribute("href", "/obras");
    expect(within(footerNav).getByRole("link", { name: "Domínio" })).toHaveAttribute("href", "/dominio");
    expect(within(footerNav).getByRole("link", { name: "Coleção" })).toHaveAttribute("href", "/colecao");
    expect(within(footerNav).getByRole("link", { name: "Publicar" })).toHaveAttribute("href", "/enviar");

    // Links redundantes / inexistentes removidos
    expect(screen.queryByRole("link", { name: "Prints" })).not.toBeInTheDocument();
    expect(screen.queryByRole("link", { name: "Explorar" })).not.toBeInTheDocument();
    expect(screen.queryByRole("link", { name: "Galeria" })).not.toBeInTheDocument();

    // Newsletter e textos burocráticos removidos
    expect(screen.queryByText(/Newsletter/i)).not.toBeInTheDocument();
    expect(
      screen.queryByRole("button", { name: /Inscrever-se/i })
    ).not.toBeInTheDocument();
    expect(
      screen.queryByText(/Acervo inicial em demonstração/i)
    ).not.toBeInTheDocument();
    expect(
      screen.queryByText(/Galeria contemporânea independente/i)
    ).not.toBeInTheDocument();

    // Contato direto discreto e rodapé limpo
    expect(
      screen.getByRole("link", { name: /Converse conosco/i })
    ).toHaveAttribute("href", "mailto:contato@ruido.art.br");
    expect(screen.getByText("© 2026 RUÍDO")).toBeInTheDocument();
  });
});
