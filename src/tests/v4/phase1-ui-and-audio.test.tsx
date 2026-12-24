import * as React from "react";
import { fireEvent, render, screen } from "@testing-library/react";
import { describe, expect, it, vi } from "vitest";
import { ArtworkAudioPlayer } from "@/components/circulation/ArtworkAudioPlayer";
import { ArtworkDetailView } from "@/components/circulation/ArtworkDetailView";
import { CirculationHomeClient } from "@/components/circulation/CirculationHomeClient";
import { SendArtworkForm } from "@/components/circulation/SendArtworkForm";
import { SiteHeader } from "@/components/layout/SiteHeader";
import {
  PREVIEW_PUBLIC_ARTWORKS,
  SEED_NEIGHBORHOODS,
} from "@/repositories/memory/in-memory-circulation.repository";

const mockPathname = vi.hoisted(() => ({ current: "/" }));
vi.mock("next/navigation", () => ({
  usePathname: () => mockPathname.current,
}));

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
    expect(
      screen.getByRole("link", { name: "Print disponível" })
    ).toHaveAttribute("href", "/prints");

    rerender(<ArtworkDetailView artwork={withoutPrint} />);
    expect(screen.getByText(withoutPrint.title)).toBeInTheDocument();
    expect(
      screen.queryByRole("region", { name: "Disponibilidade de print" })
    ).not.toBeInTheDocument();
    expect(
      screen.queryByRole("link", { name: "Print disponível" })
    ).not.toBeInTheDocument();
    // Sem ficha técnica cadastrada -> o bloco "Ficha técnica da obra" é omitido (não inventa campos)
    expect(
      screen.queryByRole("region", { name: "Ficha técnica da obra" })
    ).not.toBeInTheDocument();

    // Com materials e technical_sheet parciais -> renderiza apenas os campos informados
    rerender(
      <ArtworkDetailView
        artwork={{
          ...withoutPrint,
          materials: "Pigmento mineral e spray",
          technical_sheet: {
            technique: "Estêncil manual",
            year: "2026",
          },
        }}
      />
    );
    const sheetRegion = screen.getByRole("region", {
      name: "Ficha técnica da obra",
    });
    expect(sheetRegion).toHaveTextContent("Pigmento mineral e spray");
    expect(sheetRegion).toHaveTextContent("Estêncil manual");
    expect(sheetRegion).toHaveTextContent("2026");
    expect(sheetRegion).not.toHaveTextContent("Dimensões");
  });

  it("permite seleção em cascata Estado -> Cidade -> Bairro com bairros homônimos e geração de PIN em /enviar", () => {
    render(
      <SendArtworkForm
        neighborhoods={SEED_NEIGHBORHOODS}
        storageSource="preview"
      />
    );

    const stateSelect = screen.getByLabelText("Estado da obra");
    const cityCombobox = screen.getByRole("combobox", { name: "Cidade da obra" });
    const nbSelect = screen.getByLabelText("Bairro da obra");

    // Seleciona SP -> Campinas (via combobox pesquisável) -> Centro (homônimo de SP/São Paulo/Centro)
    fireEvent.change(stateSelect, { target: { value: "SP" } });
    fireEvent.focus(cityCombobox);
    fireEvent.change(cityCombobox, { target: { value: "campinas" } });
    fireEvent.mouseDown(screen.getByRole("option", { name: "Campinas" }));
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
    expect(
      screen.getByRole("link", { name: "Prints à venda →" })
    ).toHaveAttribute("href", "/prints");
    expect(
      screen.getAllByRole("link", { name: "Print disponível" }).length
    ).toBeGreaterThanOrEqual(1);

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

    // Seleciona SP -> Guaíra (sem bairros cadastrados) via busca sem acento no combobox
    fireEvent.change(screen.getByLabelText("Estado da obra"), {
      target: { value: "SP" },
    });
    const cityCombobox = screen.getByRole("combobox", { name: "Cidade da obra" });
    fireEvent.focus(cityCombobox);
    fireEvent.change(cityCombobox, { target: { value: "guaira" } });
    fireEvent.mouseDown(screen.getByRole("option", { name: "Guaíra" }));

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

  it("valida fotos HEIC/maiores que 5 MB no client, exibe título do áudio apenas após selecionar arquivo e remove jargões em /enviar", () => {
    render(
      <SendArtworkForm
        neighborhoods={SEED_NEIGHBORHOODS}
        storageSource="preview"
      />
    );

    // Sem nomes internos de tabela nem jargão EXIF/GPS na interface
    expect(screen.queryByText(/artwork_contacts/i)).not.toBeInTheDocument();
    expect(screen.queryByText(/EXIF\/GPS/i)).not.toBeInTheDocument();
    expect(
      screen.getByText(/metadados de localização removidos ao enviar/i)
    ).toBeInTheDocument();
    expect(
      screen.getByPlaceholderText("Instagram, e-mail ou contato direto")
    ).toBeInTheDocument();

    // Título do áudio começa oculto antes de selecionar áudio
    expect(
      screen.queryByLabelText(/título do áudio/i)
    ).not.toBeInTheDocument();

    // Rejeita foto HEIC (câmera iOS) com mensagem orientativa clara
    const imageInput = screen.getByLabelText("Selecionar imagens da obra");
    const heicFile = new File(["fake-heic"], "IMG_0192.HEIC", {
      type: "image/heic",
    });
    fireEvent.change(imageInput, { target: { files: [heicFile] } });
    expect(screen.getByRole("alert")).toHaveTextContent(/HEIC\/HEIF/i);

    // Rejeita imagem acima de 20 MB com mensagem orientativa clara
    const bigJpeg = new File([new Uint8Array(21 * 1024 * 1024)], "mural.png", {
      type: "image/png",
    });
    fireEvent.change(imageInput, { target: { files: [bigJpeg] } });
    expect(screen.getByRole("alert")).toHaveTextContent(
      /ultrapassa o limite máximo de 20 MB/i
    );

    // Ao selecionar áudio válido, exibe o arquivo selecionado e o campo Título do áudio
    const audioInput = screen.getByLabelText("Selecionar arquivo de áudio opcional");
    expect(audioInput).toHaveAttribute(
      "accept",
      "audio/*,.mp3,.wav,.ogg,.m4a"
    );
    expect(screen.getByText(/MP3, WAV, OGG ou M4A · até 50 MB/i)).toBeInTheDocument();

    const validAudio = new File(["fake-wav"], "rua-noite.wav", {
      type: "audio/wav",
    });
    fireEvent.change(audioInput, { target: { files: [validAudio] } });
    expect(screen.getByText(/rua-noite\.wav/i)).toBeInTheDocument();
    expect(screen.getByLabelText(/título do áudio/i)).toBeInTheDocument();

    // Ao remover o áudio, o campo Título do áudio volta a ficar oculto
    fireEvent.click(
      screen.getByRole("button", { name: /remover áudio rua-noite\.wav/i })
    );
    expect(
      screen.queryByLabelText(/título do áudio/i)
    ).not.toBeInTheDocument();
  });

  it("oculta o botão Publicar na topbar desktop quando o usuário já está em /enviar", () => {
    mockPathname.current = "/";
    const { container, rerender } = render(<SiteHeader />);
    const desktopHeader = container.querySelector("header") as HTMLElement;
    expect(desktopHeader.querySelector('a[href="/enviar"]')).toBeInTheDocument();

    mockPathname.current = "/enviar";
    rerender(<SiteHeader />);
    expect(
      desktopHeader.querySelector('a[href="/enviar"]')
    ).not.toBeInTheDocument();

    mockPathname.current = "/";
  });
});
