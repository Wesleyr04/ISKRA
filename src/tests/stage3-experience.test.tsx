import * as React from "react";
import { fireEvent, render, screen } from "@testing-library/react";
import { describe, expect, it, vi } from "vitest";
import HomePage from "@/app/page";
import AboutPage from "@/app/sobre/page";
import { ArtworkDetailClient } from "@/components/gallery/ArtworkDetailClient";
import { galleryService } from "@/services/gallery.service";

vi.mock("next/navigation", () => ({
  usePathname: () => "/",
  useRouter: () => ({ push: vi.fn(), refresh: vi.fn() }),
}));

vi.mock("@/actions/commerce.actions", () => ({
  addToCartAction: vi.fn(async () => ({
    ok: true,
    message: "Print adicionado à sua sacola editorial.",
    totalItems: 1,
  })),
}));

vi.mock("next/image", () => ({
  default: function MockNextImage(
    props: React.ImgHTMLAttributes<HTMLImageElement> & {
      fill?: boolean;
      priority?: boolean;
    }
  ) {
    const { fill, priority, alt, ...imgProps } = props;
    void fill;
    void priority;
    // eslint-disable-next-line @next/next/no-img-element
    return <img alt={alt ?? ""} {...imgProps} />;
  },
}));

describe("ISKRA dark redesign, highlights, GlassFolder and folio viewer", () => {
  it("renders Instagram-style highlights and filters feed sections cleanly", () => {
    const { container } = render(<HomePage />);

    const highlightsBar = screen.getByRole("tablist", {
      name: /Filtrar feed por formato de mídia/i,
    });
    expect(highlightsBar).toHaveClass("no-scrollbar");

    // Todos os blocos presentes inicialmente em "Tudo"
    expect(container.querySelector('[data-feed-section="works"]')).toBeInTheDocument();
    expect(container.querySelector('[data-feed-section="audio"]')).toBeInTheDocument();
    expect(container.querySelector('[data-feed-section="video"]')).toBeInTheDocument();
    expect(container.querySelector('[data-feed-section="photo"]')).toBeInTheDocument();
    expect(container.querySelector('[data-feed-section="text"]')).toBeInTheDocument();

    // Filtrar para "Obras" exibe apenas as pastas GlassFolder
    const worksTab = screen.getByRole("tab", { name: /^Obras/i });
    fireEvent.click(worksTab);

    expect(container.querySelector('[data-feed-section="works"]')).toBeInTheDocument();
    expect(container.querySelector('[data-feed-section="audio"]')).not.toBeInTheDocument();
    expect(container.querySelector('[data-feed-section="text"]')).not.toBeInTheDocument();

    // Clicar novamente no destaque ativo limpa o filtro e retorna ao feed completo
    fireEvent.click(worksTab);
    expect(container.querySelector('[data-feed-section="audio"]')).toBeInTheDocument();
    expect(container.querySelector('[data-feed-section="text"]')).toBeInTheDocument();
  });

  it("opens GlassFolder in dark smoked tone and launches the fullscreen folio viewer", () => {
    const { container } = render(<HomePage />);

    const folders = container.querySelectorAll('.gf-root[data-tone="dark"]');
    expect(folders.length).toBeGreaterThanOrEqual(2);

    // Abrir pasta "Gabinete Noturno"
    const openFolderBtn = screen.getByRole("button", {
      name: /Open Gabinete Noturno/i,
    });
    fireEvent.click(openFolderBtn);

    // Clicar em uma obra da pasta abre o visualizador folheável em tela cheia
    const artworkCardBtn = screen.getByRole("button", {
      name: /Vigília Botânica Nº I/i,
    });
    fireEvent.click(artworkCardBtn);

    const dialog = screen.getByRole("dialog", {
      name: /Visualizador da pasta Gabinete Noturno/i,
    });
    expect(dialog).toBeInTheDocument();
    expect(screen.getByText("01 / 03")).toBeInTheDocument();

    // Folhear com seta do teclado (ArrowRight) e fechar com Escape
    fireEvent.keyDown(window, { key: "ArrowRight" });
    expect(screen.getByText("02 / 03")).toBeInTheDocument();

    fireEvent.keyDown(window, { key: "Escape" });
    expect(
      screen.queryByRole("dialog", {
        name: /Visualizador da pasta Gabinete Noturno/i,
      })
    ).not.toBeInTheDocument();
  });

  it("renders About page with the complete ISKRA institutional manifesto", () => {
    render(<AboutPage />);

    expect(
      screen.getByText(/Toda criação começa com uma faísca/i)
    ).toBeInTheDocument();
    expect(
      screen.getAllByText(/ISKRA\. Um espaço para aquilo que desperta\./i).length
    ).toBeGreaterThanOrEqual(2);
  });

  it("switches print variants and opens zoom modal on artwork detail", () => {
    const detail = galleryService.getArtworkDetail("vigilia-botanica-i");
    expect(detail).not.toBeNull();

    render(
      <ArtworkDetailClient
        artwork={detail!.artwork}
        collection={detail!.collection}
      />
    );

    const secondVariantButton = screen.getByRole("button", {
      name: /42 × 59,4 cm/i,
    });
    fireEvent.click(secondVariantButton);
    expect(secondVariantButton).toHaveAttribute("aria-pressed", "true");

    const zoomButton = screen.getByRole("button", { name: /Ampliar imagem/i });
    fireEvent.click(zoomButton);
    expect(
      screen.getByRole("dialog", { name: /Ampliação de Vigília Botânica/i })
    ).toBeInTheDocument();
  });
});
