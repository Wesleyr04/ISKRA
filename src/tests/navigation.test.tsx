import * as React from "react";
import { fireEvent, render, screen } from "@testing-library/react";
import { describe, expect, it, vi } from "vitest";
import { SiteFooter, SiteHeader } from "@/components/layout";

vi.mock("next/navigation", () => ({
  usePathname: () => "/",
}));

describe("ISKRA navigation and layout shell", () => {
  it("renders fixed dark glass navbar with z-50 and lean primary navigation", () => {
    const { container } = render(<SiteHeader />);

    const header = container.querySelector("header");
    expect(header).toHaveClass(
      "fixed",
      "top-0",
      "inset-x-0",
      "z-50",
      "bg-black/80",
      "backdrop-blur-md"
    );
    expect(header?.querySelector(".max-w-\\[1440px\\]")).toBeInTheDocument();

    const nav = screen.getByRole("navigation", { name: "Navegação principal" });
    expect(nav).toBeInTheDocument();

    expect(screen.getByRole("link", { name: "Início" })).toHaveAttribute(
      "aria-current",
      "page"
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
  });

  it("opens and closes the native mobile navigation drawer", () => {
    render(<SiteHeader />);

    const toggle = screen.getByRole("button", {
      name: "Abrir menu de navegação",
    });
    expect(toggle).toHaveAttribute("aria-expanded", "false");

    fireEvent.click(toggle);
    expect(
      screen.getByRole("dialog", { name: "Menu principal ISKRA" })
    ).toBeInTheDocument();

    fireEvent.keyDown(window, { key: "Escape" });
    expect(
      screen.queryByRole("dialog", { name: "Menu principal ISKRA" })
    ).not.toBeInTheDocument();
  });

  it("renders footer contact section and validates newsletter input", () => {
    render(<SiteFooter />);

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
