import * as React from "react";
import { fireEvent, render, screen } from "@testing-library/react";
import { describe, expect, it, vi } from "vitest";
import { IskraDarkFeed } from "@/components/feed/IskraDarkFeed";
import { getDarkFeedData } from "@/data/dark-feed";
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

describe("ISKRA dark redesign, isolated tabs, fluid layout and GlassFolder click", () => {
  it("renders exactly 5 exclusive tabs with Obras active by default and strict conditional rendering", () => {
    const { container } = render(<IskraDarkFeed data={getDarkFeedData()} />);

    const highlightsBar = screen.getByRole("tablist", {
      name: /Filtrar feed por formato de mídia/i,
    });
    expect(highlightsBar).toHaveClass("no-scrollbar");

    const tabs = screen.getAllByRole("tab");
    expect(tabs).toHaveLength(5);
    expect(screen.queryByRole("tab", { name: /^Tudo/i })).not.toBeInTheDocument();

    // Aba padrão: Obras (e nenhuma outra seção renderizada junto)
    const obrasTab = screen.getByRole("tab", { name: /^Obras/i });
    expect(obrasTab).toHaveAttribute("aria-selected", "true");
    expect(container.querySelector('[data-feed-section="works"]')).toBeInTheDocument();
    expect(container.querySelector('[data-feed-section="audio"]')).not.toBeInTheDocument();
    expect(container.querySelector('[data-feed-section="video"]')).not.toBeInTheDocument();
    expect(container.querySelector('[data-feed-section="photo"]')).not.toBeInTheDocument();
    expect(container.querySelector('[data-feed-section="text"]')).not.toBeInTheDocument();

    // Container fluido 1440px e grade responsiva sem caixa externa
    expect(container.querySelector(".max-w-\\[1440px\\]")).toBeInTheDocument();
    const worksGrid = container.querySelector('[data-feed-section="works"] .grid');
    expect(worksGrid).toHaveClass("xl:grid-cols-4", "lg:grid-cols-3");

    // Alternar para Áudio renderiza exclusivamente Áudio
    fireEvent.click(screen.getByRole("tab", { name: /^Áudio/i }));
    expect(container.querySelector('[data-feed-section="audio"]')).toBeInTheDocument();
    expect(container.querySelector('[data-feed-section="works"]')).not.toBeInTheDocument();
    expect(container.querySelector('[data-feed-section="text"]')).not.toBeInTheDocument();

    // Alternar para Texto renderiza exclusivamente Texto
    fireEvent.click(screen.getByRole("tab", { name: /^Texto/i }));
    expect(container.querySelector('[data-feed-section="text"]')).toBeInTheDocument();
    expect(container.querySelector('[data-feed-section="audio"]')).not.toBeInTheDocument();
  });

  it("opens fullscreen folio viewer when clicking anywhere on the GlassFolder wrapper or glass", () => {
    const { container } = render(<IskraDarkFeed data={getDarkFeedData()} />);

    const folders = container.querySelectorAll('.gf-root[data-tone="dark"]');
    expect(folders.length).toBeGreaterThanOrEqual(2);
    expect(container.querySelectorAll(".gf-key").length).toBe(0);

    // Clique no container clicável da coleção "Gabinete Noturno"
    const wrapperBtn = screen.getByRole("button", {
      name: /Abrir coleção Gabinete Noturno/i,
    });
    fireEvent.click(wrapperBtn);

    const dialog = screen.getByRole("dialog", {
      name: /Visualizador da pasta Gabinete Noturno/i,
    });
    expect(dialog).toBeInTheDocument();
    expect(screen.getByText("01 / 03")).toBeInTheDocument();

    fireEvent.keyDown(window, { key: "ArrowRight" });
    expect(screen.getByText("02 / 03")).toBeInTheDocument();

    fireEvent.keyDown(window, { key: "Escape" });
    expect(
      screen.queryByRole("dialog", {
        name: /Visualizador da pasta Gabinete Noturno/i,
      })
    ).not.toBeInTheDocument();

    // Também garante disparo pelo clique direto no botão interno da pasta (.gf-hit)
    const innerHit = screen.getByRole("button", {
      name: /Open Estudos de Campo/i,
    });
    fireEvent.click(innerHit);
    expect(
      screen.getByRole("dialog", {
        name: /Visualizador da pasta Estudos de Campo/i,
      })
    ).toBeInTheDocument();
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
