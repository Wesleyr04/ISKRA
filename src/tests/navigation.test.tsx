import * as React from "react";
import { fireEvent, render, screen, within } from "@testing-library/react";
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
      within(desktopNav).getByRole("link", { name: "Prints" })
    ).toHaveAttribute("href", "/prints");
    expect(
      within(desktopNav).getByRole("link", { name: "Domínio" })
    ).toHaveAttribute("href", "/dominio");
    expect(
      within(desktopNav).getByRole("link", { name: "Coleção" })
    ).toHaveAttribute("href", "/colecao");

    // Topbar mobile expõe atalhos diretos e relativos para Registros (/feed) e Coleção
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

  it("renders footer secondary routes, contact section and validates newsletter input", () => {
    render(<SiteFooter />);

    expect(screen.getByRole("link", { name: "Prints" })).toHaveAttribute(
      "href",
      "/prints"
    );
    expect(screen.getByRole("link", { name: "Explorar" })).toHaveAttribute(
      "href",
      "/explorar"
    );
    expect(screen.getByRole("link", { name: "Galeria" })).toHaveAttribute(
      "href",
      "/galeria"
    );
    expect(screen.getByRole("link", { name: "Sobre" })).toHaveAttribute(
      "href",
      "/sobre"
    );

    expect(
      screen.getByRole("link", { name: "atelie@iskra.art.br" })
    ).toBeInTheDocument();

    const submit = screen.getByRole("button", {
      name: "Inscrever-se na carta editorial",
    });
    fireEvent.click(submit);

    expect(screen.getByRole("alert")).toHaveTextContent(
      "Informe um endereço de e-mail válido."
    );

    const emailInput = screen.getByLabelText("Seu e-mail");
    fireEvent.change(emailInput, { target: { value: "leitor@iskra.art.br" } });
    fireEvent.click(submit);

    expect(screen.getByRole("status")).toHaveTextContent(
      "Formato validado."
    );
  });
});
