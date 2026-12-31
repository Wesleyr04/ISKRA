import * as React from "react";
import { render, screen } from "@testing-library/react";
import { describe, expect, it } from "vitest";
import { IskraLogo, IskraMark, IskraWordmark } from "@/components/brand";
import { ISKRA_COLORS, ISKRA_TYPOGRAPHY } from "@/lib/design-tokens";

describe("ISKRA design tokens and SVG brand system", () => {
  it("defines the official ISKRA color palette and typography tokens", () => {
    expect(ISKRA_COLORS.charcoal.hex).toBe("#171717");
    expect(ISKRA_COLORS.paper.hex).toBe("#F1EEE7");
    expect(ISKRA_COLORS.stone.hex).toBe("#AAA69C");
    expect(ISKRA_COLORS.oxide.hex).toBe("#6FA3B8");
    expect(ISKRA_COLORS.spark.hex).toBe("#94C5D8");
    expect(ISKRA_COLORS.mutedAccent.hex).toBe("#3D6373");

    expect(ISKRA_TYPOGRAPHY.editorial.family).toBe("Instrument Serif");
    expect(ISKRA_TYPOGRAPHY.body.family).toBe("DM Sans");
    expect(ISKRA_TYPOGRAPHY.technical.family).toBe("Space Grotesk");
  });

  it("renders standalone geometric mark for light and dark backgrounds", () => {
    const { rerender } = render(<IskraMark tone="light" size={24} />);
    const lightMark = screen.getByRole("img", { name: "Símbolo RUÍDO" });
    expect(lightMark).toHaveAttribute("data-brand-tone", "light");
    expect(lightMark).toHaveAttribute("width", "24");

    rerender(<IskraMark tone="dark" size={32} />);
    const darkMark = screen.getByRole("img", { name: "Símbolo RUÍDO" });
    expect(darkMark).toHaveAttribute("data-brand-tone", "dark");
    expect(darkMark).toHaveAttribute("width", "32");
  });

  it("renders wordmark and all IskraLogo variants", () => {
    const variants = [
      "horizontal",
      "compact",
      "wordmark",
      "symbol",
      "stacked",
    ] as const;

    const { container } = render(
      <div>
        {variants.map((variant) => (
          <IskraLogo key={variant} variant={variant} tone="light" />
        ))}
        <IskraWordmark tone="dark" />
      </div>
    );

    for (const variant of variants) {
      expect(
        container.querySelector(`[data-brand-variant="${variant}"]`)
      ).toBeInTheDocument();
    }

    const darkWordmark = container.querySelector(
      '[data-brand-part="wordmark"][data-brand-tone="dark"]'
    );
    expect(darkWordmark).toBeInTheDocument();
    // Garante ausência de ponto solto decorativo ao lado de ISKRA
    expect(darkWordmark?.querySelector("circle")).toBeNull();
  });
});
