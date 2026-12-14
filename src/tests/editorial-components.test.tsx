import * as React from "react";
import { render, screen } from "@testing-library/react";
import { describe, expect, it, vi } from "vitest";
import {
  EditorialHeading,
  EditorialMeta,
  EditorialNoteItem,
  EditorialQuote,
} from "@/components/editorial";
import { ArtworkFrame } from "@/components/ui";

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

describe("ISKRA editorial components and artwork preservation", () => {
  it("renders editorial heading, metadata, quote and note item", () => {
    render(
      <div>
        <EditorialHeading
          as="h1"
          kicker="Ensaio"
          title="Caderno de pesquisa"
          subtitle="Subtítulo editorial"
        />
        <EditorialMeta
          format="Artigo"
          category="Artes Visuais"
          author="ISKRA"
          date="14 DEZ 2026"
        />
        <EditorialQuote
          quote="Toda criação começa com uma faísca."
          attribution="Manifesto ISKRA"
        />
        <EditorialNoteItem
          kind="Observação"
          date="14 DEZ"
          body="Registro breve de caderno."
          referenceLabel="Referência demo"
        />
      </div>
    );

    expect(
      screen.getByRole("heading", { level: 1, name: "Caderno de pesquisa" })
    ).toBeInTheDocument();
    expect(screen.getByText("Artigo")).toBeInTheDocument();
    expect(screen.getByText(/Toda criação começa com uma faísca/)).toBeInTheDocument();
    expect(screen.getByText("Registro breve de caderno.")).toBeInTheDocument();
  });

  it("preserves artwork integrity with alt text and no brand overlays", () => {
    const { container } = render(
      <ArtworkFrame
        src="/artworks/obra-01.jpg"
        alt="Obra de demonstração sem filtros"
        caption="Legenda editorial"
        credit="Acervo ISKRA"
      />
    );

    const img = screen.getByAltText("Obra de demonstração sem filtros");
    expect(img).toBeInTheDocument();
    expect(img).toHaveClass("artwork-surface");
    expect(
      container.querySelector('[data-artwork-preserved="true"]')
    ).toBeInTheDocument();
    expect(screen.getByText("Legenda editorial")).toBeInTheDocument();
    expect(screen.getByText("Acervo ISKRA")).toBeInTheDocument();
  });
});
