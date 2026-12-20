import * as React from "react";
import { fireEvent, render, screen } from "@testing-library/react";
import { describe, expect, it, vi } from "vitest";
import { PrintsCatalogView } from "@/components/circulation/PrintsCatalogView";
import { AdminV4Console } from "@/components/admin/AdminV4Console";
import { DominioMapSvg } from "@/components/dominio/DominioMapSvg";
import { BRAZIL_NATIONAL_SVG_MAP } from "@/lib/dominio/svg-maps";
import type { PublicArtworkDTO } from "@/domain/types/circulation";
import type { AdminV4OverviewDTO } from "@/domain/types/admin-v4";
import type { StaffUser } from "@/domain/types/auth";

const SAMPLE_PRINT_ARTWORK: PublicArtworkDTO = {
  id: "art-print-1",
  slug: "serigrafia-noturna-01",
  qr_code: "AbCd1234EfGh",
  qr_url: "https://iskra.art.br/q/AbCd1234EfGh",
  status: "published",
  title: "Serigrafia Noturna",
  description: "Tiragem em duas cores.",
  created_at: "2026-12-10T12:00:00.000Z",
  participant: {
    vulgo: "Kroma",
    vulgo_slug: "kroma",
    accent_color: "#D0BD65",
  },
  neighborhood: {
    id: "nb-1",
    state_code: "SP",
    city_name: "Santos",
    city_slug: "santos",
    name: "Gonzaga",
    slug: "gonzaga",
  },
  images: [
    {
      id: "img-1",
      url: "/artworks/obra-01.jpg",
      position: 0,
      width: 1200,
      height: 900,
    },
  ],
  audio: null,
  print: {
    available: true,
    price_cents: 24500,
    info: "Papel algodão 310g · Edição limitada de 20 cópias",
  },
};

const EMPTY_ADMIN_OVERVIEW: AdminV4OverviewDTO = {
  data_source: "memory",
  month: "2026-12",
  available_months: ["2026-12", "2026-11"],
  metrics: {
    month: "2026-12",
    artworks_by_status: { pending: 1, published: 2, hidden: 0, deleted: 0 },
    prints_available_count: 1,
    participants_active: 2,
    participants_restricted: 0,
    active_neighborhoods: 18,
    inactive_neighborhoods: 0,
    active_city_maps: 1,
    active_boundaries: 9,
    scans_total_events: 10,
    scans_counted_general: 8,
    scans_counted_territorial: 6,
    scans_non_localized_general: 2,
    scans_rejected_or_duplicate: 2,
    localization_rate_pct: 75,
  },
  artworks: [],
  participants: [],
  neighborhoods: [],
  city_maps: [],
  audit_logs: [],
};

describe("ISKRA v4.4 Fase 3 — UI (/prints, /admin 4 abas e Exportação Card SVG)", () => {
  it("renders /prints catalog cleanly without checkout or payment gateway buttons", () => {
    render(<PrintsCatalogView prints={[SAMPLE_PRINT_ARTWORK]} />);

    expect(screen.getByText("Tiragens disponíveis")).toBeInTheDocument();
    expect(screen.getByText("Serigrafia Noturna")).toBeInTheDocument();
    expect(screen.getByText(/245,00/)).toBeInTheDocument();
    expect(
      screen.queryByText(/paguezy|checkout|finalizar compra/i)
    ).not.toBeInTheDocument();
  });

  it("renders empty state on /prints when no artwork has print_available", () => {
    render(<PrintsCatalogView prints={[]} />);
    expect(
      screen.getByText("Nenhum print habilitado no momento")
    ).toBeInTheDocument();
  });

  it("shows all 4 official tabs to admin and restricts sensitive tabs for editor", () => {
    const admin: StaffUser = {
      id: "1",
      email: "admin@iskra.art.br",
      displayName: "Admin",
      role: "admin",
    };
    const editor: StaffUser = {
      id: "2",
      email: "editor@iskra.art.br",
      displayName: "Editor",
      role: "editor",
    };

    const { unmount } = render(
      <AdminV4Console initialOverview={EMPTY_ADMIN_OVERVIEW} staff={admin} />
    );
    expect(screen.getByRole("tab", { name: /Obras/i })).toBeInTheDocument();
    expect(
      screen.getByRole("tab", { name: /Participantes/i })
    ).toBeInTheDocument();
    expect(
      screen.getByRole("tab", { name: /Territórios/i })
    ).toBeInTheDocument();
    expect(
      screen.getByRole("tab", { name: /Métricas & Logs/i })
    ).toBeInTheDocument();

    fireEvent.click(screen.getByRole("tab", { name: /Métricas & Logs/i }));
    expect(screen.getByText("Métricas da Temporada 2026-12")).toBeInTheDocument();
    unmount();

    render(
      <AdminV4Console initialOverview={EMPTY_ADMIN_OVERVIEW} staff={editor} />
    );
    expect(screen.getByRole("tab", { name: /Obras/i })).toBeInTheDocument();
    expect(
      screen.getByRole("tab", { name: /Métricas & Logs/i })
    ).toBeInTheDocument();
    expect(
      screen.queryByRole("tab", { name: /Participantes/i })
    ).not.toBeInTheDocument();
    expect(
      screen.queryByRole("tab", { name: /Territórios/i })
    ).not.toBeInTheDocument();
  });

  it("renders Exportar Card SVG control in DominioMapSvg", () => {
    const onSelect = vi.fn();
    render(
      <DominioMapSvg
        mapDef={BRAZIL_NATIONAL_SVG_MAP}
        regions={[]}
        mode="dominio"
        unlockedIds={new Set()}
        selectedRegionId={null}
        onSelectRegion={onSelect}
        month="2026-12"
      />
    );
    expect(
      screen.getByRole("button", { name: /Exportar Card SVG/i })
    ).toBeInTheDocument();
  });
});
