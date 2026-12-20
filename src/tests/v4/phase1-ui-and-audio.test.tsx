import * as React from "react";
import { fireEvent, render, screen } from "@testing-library/react";
import { describe, expect, it, vi } from "vitest";
import { ArtworkAudioPlayer } from "@/components/circulation/ArtworkAudioPlayer";
import { ArtworkDetailView } from "@/components/circulation/ArtworkDetailView";
import { CirculationHomeClient } from "@/components/circulation/CirculationHomeClient";
import { SendArtworkForm } from "@/components/circulation/SendArtworkForm";
import {
  PREVIEW_PUBLIC_ARTWORKS,
  SEED_NEIGHBORHOODS,
} from "@/repositories/memory/in-memory-circulation.repository";

describe("ISKRA v4.4 — Fase 1: Teste 13 (Áudio sem autoplay/pausa ao sair e visualização mobile)", () => {
  it("renderiza ArtworkAudioPlayer com preload='none', sem autoplay e interrompe áudio ao desmontar ou trocar obra", () => {
    const pauseSpy = vi
      .spyOn(HTMLMediaElement.prototype, "pause")
      .mockImplementation(() => {});

    const { container, rerender, unmount } = render(
      <ArtworkAudioPlayer src="/audio/estudo-acustico-01.wav" title="Faixa 1" />
    );

    const audioEl = container.querySelector("audio") as HTMLAudioElement;
    expect(audioEl).toBeInTheDocument();
    expect(audioEl.getAttribute("preload")).toBe("none");
    expect(audioEl.autoplay).toBe(false);

    // Trocar de obra (`src`) dispara limpeza pausando a faixa anterior
    rerender(
      <ArtworkAudioPlayer src="/audio/caderno-noturno-03.wav" title="Faixa 2" />
    );
    expect(pauseSpy).toHaveBeenCalledTimes(1);

    // Sair da página (unmount) pausa novamente
    unmount();
    expect(pauseSpy).toHaveBeenCalledTimes(2);
    pauseSpy.mockRestore();
  });

  it("exibe /obra/[slug] com vulgo, território e bloco comercial condicional apenas quando print_available=true", () => {
    const withPrint = PREVIEW_PUBLIC_ARTWORKS[0];
    const withoutPrint = PREVIEW_PUBLIC_ARTWORKS[1];

    const { rerender } = render(<ArtworkDetailView artwork={withPrint} />);
    expect(screen.getByText(withPrint.title)).toBeInTheDocument();
    expect(screen.getByText(withPrint.participant.vulgo)).toBeInTheDocument();
    expect(screen.getByText(/Barra Funda · São Paulo \/ SP/)).toBeInTheDocument();
    expect(
      screen.getByRole("region", { name: "Disponibilidade de print" })
    ).toBeInTheDocument();

    rerender(<ArtworkDetailView artwork={withoutPrint} />);
    expect(screen.getByText(withoutPrint.title)).toBeInTheDocument();
    expect(
      screen.queryByRole("region", { name: "Disponibilidade de print" })
    ).not.toBeInTheDocument();
  });

  it("permite seleção em cascata Estado -> Cidade -> Bairro com bairros homônimos e geração de PIN em /enviar", () => {
    render(
      <SendArtworkForm
        neighborhoods={SEED_NEIGHBORHOODS}
        storageSource="preview"
      />
    );

    const stateSelect = screen.getByLabelText("Estado da obra");
    const citySelect = screen.getByLabelText("Cidade da obra");
    const nbSelect = screen.getByLabelText("Bairro da obra");

    // Seleciona SP -> Campinas -> Centro (homônimo de SP/São Paulo/Centro)
    fireEvent.change(stateSelect, { target: { value: "SP" } });
    fireEvent.change(citySelect, { target: { value: "campinas" } });
    fireEvent.change(nbSelect, { target: { value: "nb-sp-campinas-centro" } });
    expect((nbSelect as HTMLSelectElement).value).toBe("nb-sp-campinas-centro");

    // Gera PIN automático forte no formulário
    const pinInput = screen.getByLabelText(/PIN/i) as HTMLInputElement;
    expect(pinInput.value).toBe("");
    fireEvent.click(screen.getByRole("button", { name: /gerar pin forte/i }));
    expect(pinInput.value.length).toBeGreaterThanOrEqual(8);
  });

  it("renderiza a homepage v4.4 mobile-first com filtros territoriais Estado -> Cidade -> Bairro", () => {
    render(
      <CirculationHomeClient
        artworks={PREVIEW_PUBLIC_ARTWORKS}
        neighborhoods={SEED_NEIGHBORHOODS}
        source="preview"
      />
    );

    expect(screen.getByText("Vigília na Barra Funda")).toBeInTheDocument();
    expect(screen.getByText("Ecos da Lapa")).toBeInTheDocument();

    fireEvent.change(screen.getByLabelText("Filtrar por estado"), {
      target: { value: "RJ" },
    });
    expect(screen.queryByText("Vigília na Barra Funda")).not.toBeInTheDocument();
    expect(screen.getByText("Ecos da Lapa")).toBeInTheDocument();
  });

  it("permite envio em nível municipal em /enviar quando a cidade não tem bairros (ex.: Guaíra/SP) e oferece mostrar/ocultar + copiar PIN", () => {
    render(
      <SendArtworkForm
        neighborhoods={SEED_NEIGHBORHOODS}
        municipalCities={[
          { state_code: "SP", city_slug: "guaira", city_name: "Guaíra" },
          { state_code: "SP", city_slug: "barretos", city_name: "Barretos" },
        ]}
        storageSource="preview"
      />
    );

    // Seleciona SP -> Guaíra (sem bairros cadastrados)
    fireEvent.change(screen.getByLabelText("Estado da obra"), {
      target: { value: "SP" },
    });
    fireEvent.change(screen.getByLabelText("Cidade da obra"), {
      target: { value: "guaira" },
    });

    const nbSelect = screen.getByLabelText("Bairro da obra") as HTMLSelectElement;
    expect(nbSelect.required).toBe(false);
    expect(screen.getByText(/Bairro \(opcional\)/i)).toBeInTheDocument();
    expect(screen.getByText(/cobertura municipal/i)).toBeInTheDocument();

    // PIN começa oculto (password), revela ao clicar em Gerar PIN forte e oferece Copiar PIN + Ocultar
    const pinInput = screen.getByLabelText(/PIN/i) as HTMLInputElement;
    expect(pinInput.type).toBe("password");
    fireEvent.click(screen.getByRole("button", { name: /gerar pin forte/i }));
    expect(pinInput.type).toBe("text");
    expect(pinInput.value.length).toBeGreaterThanOrEqual(8);
    expect(screen.getByRole("button", { name: /copiar pin/i })).toBeInTheDocument();
    fireEvent.click(screen.getByRole("button", { name: /^ocultar$/i }));
    expect(pinInput.type).toBe("password");
  });
});
