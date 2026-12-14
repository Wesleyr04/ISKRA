import * as React from "react";
import { fireEvent, render, screen } from "@testing-library/react";
import { describe, expect, it, vi } from "vitest";
import HomePage from "@/app/page";
import AboutPage from "@/app/sobre/page";
import { ArtworkDetailClient } from "@/components/gallery/ArtworkDetailClient";
import { galleryService } from "@/services/gallery.service";

vi.mock("next/navigation", () => ({
  usePathname: () => "/",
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

describe("Stage 3 editorial frontend experience", () => {
  it("renders Homepage with the three hierarchical zones (feed, macro showcase, editorial notes)", () => {
    const { container } = render(<HomePage />);

    expect(
      container.querySelector('[data-home-zone="editorial-feed"]')
    ).toBeInTheDocument();
    expect(
      container.querySelector('[data-home-zone="macro-showcase"]')
    ).toBeInTheDocument();
    expect(
      container.querySelector('[data-home-zone="editorial-notes"]')
    ).toBeInTheDocument();

    expect(
      screen.getByRole("heading", { name: /Feed Editorial/i })
    ).toBeInTheDocument();

    const filterTablist = screen.getByRole("tablist", {
      name: /Filtrar publicações por formato/i,
    });
    expect(filterTablist).toHaveClass("flex-wrap");
    expect(filterTablist).not.toHaveClass("overflow-x-auto");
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

  it("switches print variants, opens zoom modal and displays honest Stage 5 Paguezy notice", () => {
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

    const buyButton = screen.getByRole("button", { name: /Adquirir print/i });
    fireEvent.click(buyButton);
    expect(screen.getByRole("status")).toHaveTextContent(/Paguezy/i);

    const zoomButton = screen.getByRole("button", { name: /Ampliar imagem/i });
    fireEvent.click(zoomButton);
    expect(
      screen.getByRole("dialog", { name: /Ampliação de Vigília Botânica/i })
    ).toBeInTheDocument();
  });
});
