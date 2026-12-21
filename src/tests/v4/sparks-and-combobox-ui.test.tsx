import * as React from "react";
import { fireEvent, render, screen, waitFor } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import { IskraLogo } from "@/components/brand";
import { CirculationHomeClient } from "@/components/circulation/CirculationHomeClient";
import { IskraSparkControl } from "@/components/circulation/IskraSparkControl";
import { HomeDiarioCarousel } from "@/components/home/HomeDiarioCarousel";
import { CityCombobox } from "@/components/ui/CityCombobox";
import { OrbitHero } from "@/components/ui/orbit-cards-hero";
import {
  PREVIEW_PUBLIC_ARTWORKS,
  SEED_NEIGHBORHOODS,
} from "@/repositories/memory/in-memory-circulation.repository";

const routerPushMock = vi.fn();
const routerReplaceMock = vi.fn();

vi.mock("next/navigation", () => ({
  useRouter: () => ({ push: routerPushMock, replace: routerReplaceMock }),
}));

describe("ISKRA v4.4 — UI da Faísca ISKRA, CityCombobox pesquisável, ordenação e contraste mobile", () => {
  afterEach(() => {
    routerPushMock.mockReset();
    routerReplaceMock.mockReset();
    vi.restoreAllMocks();
  });

  it("renderiza IskraSparkControl somente leitura fora do QR Code com aviso discreto", () => {
    render(
      <IskraSparkControl
        artworkSlug="vigilia-na-barra-funda"
        canSpark={false}
        initialSummary={{
          total_sparks: 42,
          unique_visitors: 18,
          recent_sparks: 12,
          by_level: { 1: 4, 2: 8, 3: 6 },
        }}
      />
    );

    const btn = screen.getByRole("button", { name: /Faísca ISKRA/i });
    expect(btn).toBeDisabled();
    expect(screen.getByText(/42/)).toBeInTheDocument();
    expect(screen.getByText(/18/)).toBeInTheDocument();
    expect(
      screen.getByText("Reação aberta apenas no QR Code da obra.")
    ).toBeInTheDocument();
  });

  it("permite ciclar 0 -> 1 -> 2 -> 3 -> 0 via POST /api/obras/[slug]/faisca quando elegível pelo QR Code", async () => {
    const calls: number[] = [];
    vi.spyOn(globalThis, "fetch").mockImplementation(async (_url, init) => {
      const parsed = JSON.parse(String(init?.body ?? "{}")) as { level: 0 | 1 | 2 | 3 };
      calls.push(parsed.level);
      return new Response(
        JSON.stringify({
          artwork_id: "art-1",
          slug: "vigilia-na-barra-funda",
          can_spark: true,
          viewer_spark_level: parsed.level,
          summary: {
            total_sparks: parsed.level,
            unique_visitors: parsed.level > 0 ? 1 : 0,
            recent_sparks: parsed.level,
            by_level: {
              1: parsed.level === 1 ? 1 : 0,
              2: parsed.level === 2 ? 1 : 0,
              3: parsed.level === 3 ? 1 : 0,
            },
          },
        }),
        { status: 200, headers: { "Content-Type": "application/json" } }
      );
    });

    render(
      <IskraSparkControl
        artworkSlug="vigilia-na-barra-funda"
        canSpark={true}
        initialViewerLevel={0}
      />
    );

    expect(screen.getByText("Acender")).toBeInTheDocument();

    const btn = screen.getByRole("button", { name: /Faísca ISKRA/i });
    fireEvent.click(btn);
    await waitFor(() => expect(btn).toHaveAttribute("data-spark-level", "1"));

    fireEvent.click(btn);
    await waitFor(() => expect(btn).toHaveAttribute("data-spark-level", "2"));

    fireEvent.click(btn);
    await waitFor(() => expect(btn).toHaveAttribute("data-spark-level", "3"));

    fireEvent.click(btn);
    await waitFor(() => expect(btn).toHaveAttribute("data-spark-level", "0"));

    expect(calls).toEqual([1, 2, 3, 0]);
  });

  it("CityCombobox busca ignorando acentos/maiúsculas (ribeirao -> Ribeirão Preto, guaira -> Guaíra) e suporta teclado + scroll", () => {
    const onChange = vi.fn();
    render(
      <CityCombobox
        ariaLabel="Buscar cidade teste"
        value=""
        onChange={onChange}
        options={[
          { value: "SP:ribeirao-preto", label: "Ribeirão Preto (SP)", badge: "Mapa SVG" },
          { value: "SP:guaira", label: "Guaíra (SP)", badge: "Municipal" },
          { value: "SP:sao-paulo", label: "São Paulo (SP)", badge: "Mapa SVG" },
        ]}
      />
    );

    const input = screen.getByRole("combobox", { name: "Buscar cidade teste" });
    // Fonte >= 16px no mobile (`text-base`) para evitar auto-zoom no iOS
    expect(input).toHaveClass("text-base");

    fireEvent.focus(input);
    fireEvent.change(input, { target: { value: "ribeirao" } });

    const listbox = screen.getByRole("listbox", { name: "Buscar cidade teste" });
    expect(listbox).toHaveClass("overflow-y-auto");
    expect(screen.getByRole("option", { name: /Ribeirão Preto/i })).toBeInTheDocument();
    expect(screen.queryByRole("option", { name: /Guaíra/i })).not.toBeInTheDocument();

    fireEvent.keyDown(input, { key: "Enter" });
    expect(onChange).toHaveBeenCalledWith("SP:ribeirao-preto");

    // Testar busca por "guaira" sem acento
    fireEvent.focus(input);
    fireEvent.change(input, { target: { value: "GUAIRA" } });
    expect(screen.getByRole("option", { name: /Guaíra/i })).toBeInTheDocument();
  });

  it("ordena obras na homepage por Mais faíscas e Em alta exibindo total_sparks nos cards", () => {
    const artLow = {
      ...PREVIEW_PUBLIC_ARTWORKS[0],
      sparks: {
        total_sparks: 4,
        unique_visitors: 2,
        recent_sparks: 1,
        by_level: { 1: 0, 2: 2, 3: 0 },
      },
    };
    const artHighTotal = {
      ...PREVIEW_PUBLIC_ARTWORKS[1],
      sparks: {
        total_sparks: 35,
        unique_visitors: 14,
        recent_sparks: 5,
        by_level: { 1: 2, 2: 5, 3: 7 },
      },
    };
    const artTrending = {
      ...PREVIEW_PUBLIC_ARTWORKS[2],
      sparks: {
        total_sparks: 18,
        unique_visitors: 6,
        recent_sparks: 18,
        by_level: { 1: 0, 2: 0, 3: 6 },
      },
    };

    render(
      <CirculationHomeClient
        artworks={[artLow, artHighTotal, artTrending]}
        neighborhoods={SEED_NEIGHBORHOODS}
        source="preview"
      />
    );

    const sortSelect = screen.getByLabelText("Ordenar obras");
    fireEvent.change(sortSelect, { target: { value: "most_sparks" } });
    const headingsMost = screen.getAllByRole("heading", { level: 2 });
    expect(headingsMost[0]).toHaveTextContent(artHighTotal.title);

    fireEvent.change(sortSelect, { target: { value: "trending" } });
    const headingsTrending = screen.getAllByRole("heading", { level: 2 });
    expect(headingsTrending[0]).toHaveTextContent(artTrending.title);

    expect(screen.getByLabelText("35 faíscas")).toBeInTheDocument();
  });

  it("renderiza IskraLogo compact no tema escuro com alto contraste (#F5F5F7) para header mobile", () => {
    render(<IskraLogo variant="compact" tone="dark" size="sm" />);
    const word = screen.getByText("ISKRA");
    expect(word).toHaveClass("text-[#F5F5F7]");
    expect(word).not.toHaveClass("text-paper");
  });

  it("HomeDiarioCarousel renderiza slides 100% largura no mobile com setas clicáveis e micro-indicadores", () => {
    const scrollToMock = vi.fn();
    HTMLElement.prototype.scrollTo = scrollToMock;

    render(<HomeDiarioCarousel posts={[]} />);

    const printsCard = screen.getByRole("article", {
      name: "Prints disponíveis",
    });
    expect(printsCard).toHaveClass("w-full", "shrink-0", "snap-center");
    expect(
      screen.getByRole("link", { name: "Ver prints à venda →" })
    ).toHaveAttribute("href", "/prints");

    // No slide 0, seta esquerda não aparece e seta direita avança para o slide 1
    expect(
      screen.queryByRole("button", { name: "Bloco anterior do diário" })
    ).not.toBeInTheDocument();
    const nextBtn = screen.getByRole("button", {
      name: "Próximo bloco do diário",
    });
    fireEvent.click(nextBtn);
    expect(scrollToMock).toHaveBeenCalledTimes(1);
    expect(
      screen.getByRole("button", { name: "Bloco anterior do diário" })
    ).toBeInTheDocument();
  });

  it("OrbitHero renderiza intro contida sem CTAs redundantes, 4 rotas + Top 3 obras (7 slots), sem numeração e com fallback na fase de testes", () => {
    const featured = [
      {
        id: "obra-real-1",
        title: "Chama de Asfalto",
        vulgo: "KORA",
        imageUrl:
          "https://example.supabase.co/storage/v1/object/public/iskra-media-public/obra-a.webp",
        href: "/obra/chama-de-asfalto",
        moral: 18,
        rank: 1 as const,
      },
      {
        id: "obra-real-2",
        title: "Silêncio no Viaduto",
        vulgo: "NILO",
        imageUrl:
          "https://example.supabase.co/storage/v1/object/public/iskra-media-public/obra-b.webp",
        href: "/obra/silencio-no-viaduto",
        moral: 11,
        rank: 2 as const,
      },
    ];

    const { container } = render(<OrbitHero featuredArtworks={featured} />);

    // Sem navegação interna duplicada, sem SVG lateral, sem cards laterais fixos e sem CTAs redundantes
    expect(container.querySelector("nav")).toBeNull();
    expect(container.querySelector("svg.lines")).toBeNull();
    expect(screen.queryByText(/Do asfalto para o arquivo/i)).not.toBeInTheDocument();
    expect(screen.queryByText(/Prints disponíveis/i)).not.toBeInTheDocument();
    expect(screen.queryByText("QR Code")).not.toBeInTheDocument();
    expect(screen.queryByText("Vulgo")).not.toBeInTheDocument();
    expect(screen.queryByRole("link", { name: /Explorar obras/i })).not.toBeInTheDocument();
    expect(screen.queryByRole("link", { name: /Abrir mapa/i })).not.toBeInTheDocument();

    // Sem numeração visual #1 / #2 / #3 por enquanto
    expect(screen.queryByText("#1")).not.toBeInTheDocument();
    expect(screen.queryByText("#2")).not.toBeInTheDocument();
    expect(screen.queryByText("#3")).not.toBeInTheDocument();

    // Intro contida mantida no topo da seção protagonista
    expect(screen.getByText("Arte que circula")).toBeInTheDocument();
    expect(screen.getByText("na rua e na tela.")).toBeInTheDocument();
    expect(
      screen.getByText(/conectados por vulgo, PIN e QR Codes/i)
    ).toBeInTheDocument();

    // Apenas as 4 rotas reais no anel
    expect(screen.getByText("Acervo vivo")).toBeInTheDocument();
    expect(screen.getByText("Edições impressas")).toBeInTheDocument();
    expect(screen.getByText("Mapa mensal")).toBeInTheDocument();
    expect(screen.getByText("Vídeos e notas")).toBeInTheDocument();

    // Cena 3D monta 7 painéis curvos (4 rotas + 3 obras: 2 reais + 1 fallback local)
    const spinEl = container.querySelector(".iskra-spin") as HTMLElement;
    expect(spinEl).toBeInTheDocument();
    expect(spinEl.style.transform).toMatch(/rotateY\(/);
    expect(container.querySelectorAll(".iskra-pnl")).toHaveLength(7);
    const tilePanels = container.querySelectorAll(".iskra-pnl-tile");
    expect(tilePanels).toHaveLength(3);

    // 1º slot de obra usa capa real do Supabase e navega para /obra/[slug]; 3º slot completa com fallback local
    const firstTileImg = tilePanels[0].querySelector(
      ".iskra-tile-img"
    ) as HTMLImageElement;
    expect(firstTileImg?.src).toBe(featured[0].imageUrl);
    expect(tilePanels[0].getAttribute("data-href")).toBe("/obra/chama-de-asfalto");
    expect(tilePanels[2].getAttribute("data-fallback")).toBe("true");
    expect(tilePanels[2].getAttribute("data-href")).toBe("/obras");

    // Clique simples na obra #1 em destaque (visível na frente em 51.43°) navega para /obra/chama-de-asfalto
    fireEvent.click(tilePanels[0]);
    expect(routerPushMock).toHaveBeenCalledWith("/obra/chama-de-asfalto");

    // Cena 3D habilita ponteiro, touch-action: pan-y, select-none e cursor de arraste
    const scene = screen.getByTestId("orbit-hero-scene");
    expect(scene).toHaveClass(
      "pointer-events-auto",
      "touch-pan-y",
      "select-none",
      "cursor-grab"
    );

    // Controles discretos de impulso existem abaixo da cena
    expect(
      screen.getByRole("button", { name: "Girar órbita para trás" })
    ).toBeInTheDocument();
    expect(
      screen.getByRole("button", { name: "Girar órbita para frente" })
    ).toBeInTheDocument();
  });

  it("OrbitHero mantém 3 imagens de fallback locais quando ainda não há obras reais na fase de testes", () => {
    const { container } = render(<OrbitHero featuredArtworks={[]} />);
    const tilePanels = container.querySelectorAll(".iskra-pnl-tile");
    expect(tilePanels).toHaveLength(3);
    tilePanels.forEach((panel) => {
      expect(panel.getAttribute("data-fallback")).toBe("true");
      expect(panel.getAttribute("data-href")).toBe("/obras");
    });
  });

  it("OrbitHero suporta arraste com proteção contra clique acidental (> 6px), clique simples (< 6px), hover pause e botões de impulso", () => {
    const rafBox: { current: FrameRequestCallback | null } = { current: null };
    vi.spyOn(window, "requestAnimationFrame").mockImplementation((cb) => {
      rafBox.current = cb;
      return 1;
    });
    vi.spyOn(window, "cancelAnimationFrame").mockImplementation(() => {});

    const { container } = render(<OrbitHero />);
    const scene = screen.getByTestId("orbit-hero-scene");
    const spinEl = container.querySelector(".iskra-spin") as HTMLElement;
    const obrasPanel = container.querySelector(
      '[data-slot-id="obras"]'
    ) as HTMLElement;
    const dominioPanel = container.querySelector(
      '[data-slot-id="dominio"]'
    ) as HTMLElement;

    const parseRotateY = (transform: string): number =>
      Number(transform.match(/rotateY\(([-\d.]+)deg\)/)?.[1] ?? "NaN");

    // Ângulo inicial = 0deg: Obras está na frente (sem .bk) e Domínio (phi=180°) atrás (.bk)
    expect(parseRotateY(spinEl.style.transform)).toBe(0);
    expect(obrasPanel.classList.contains("bk")).toBe(false);
    expect(dominioPanel.classList.contains("bk")).toBe(true);

    // Clique em painel de trás (.bk) não navega
    fireEvent.click(dominioPanel);
    expect(routerPushMock).not.toHaveBeenCalled();

    // Toque/clique simples (deslocamento < 6px) navega normalmente para /obras
    fireEvent.pointerDown(scene, { clientX: 200, pointerType: "mouse", button: 0 });
    fireEvent.pointerMove(scene, { clientX: 203, pointerType: "mouse" });
    fireEvent.pointerUp(scene, { clientX: 203, pointerType: "mouse" });
    fireEvent.click(obrasPanel);
    expect(routerPushMock).toHaveBeenCalledTimes(1);
    expect(routerPushMock).toHaveBeenCalledWith("/obras");

    routerPushMock.mockClear();

    // Arraste (> 6px) gira a órbita (dx * 0.35) e bloqueia clique acidental no card
    fireEvent.pointerDown(scene, { clientX: 200, pointerType: "touch" });
    fireEvent.pointerMove(scene, { clientX: 240, pointerType: "touch" });
    fireEvent.pointerUp(scene, { clientX: 240, pointerType: "touch" });
    fireEvent.click(obrasPanel);
    expect(routerPushMock).not.toHaveBeenCalled();

    // Inércia continua girando ao soltar no próximo frame e desacelera (0.93)
    const angleAfterDrag = parseRotateY(spinEl.style.transform);
    expect(angleAfterDrag).toBeGreaterThan(10);
    rafBox.current?.(performance.now() + 16);
    const angleAfterInertia = parseRotateY(spinEl.style.transform);
    expect(angleAfterInertia).toBeGreaterThan(angleAfterDrag);

    // Hover com mouse pausa giro automático quando a velocidade zera
    fireEvent.pointerDown(scene, { clientX: 100, pointerType: "mouse", button: 0 });
    fireEvent.pointerUp(scene, { clientX: 100, pointerType: "mouse" });
    const enterEvent = new MouseEvent("pointerover", { bubbles: true });
    Object.defineProperty(enterEvent, "pointerType", { value: "mouse" });
    fireEvent(scene, enterEvent);
    const pausedAngle = parseRotateY(spinEl.style.transform);
    rafBox.current?.(performance.now() + 40);
    expect(parseRotateY(spinEl.style.transform)).toBe(pausedAngle);

    // Botão discreto de impulso para frente (+= 4.5) vence a pausa com inércia suave
    fireEvent.click(
      screen.getByRole("button", { name: "Girar órbita para frente" })
    );
    rafBox.current?.(performance.now() + 56);
    const angleAfterNextImpulse = parseRotateY(spinEl.style.transform);
    expect(angleAfterNextImpulse).toBeCloseTo(pausedAngle + 4.5, 1);

    // Botão discreto de impulso para trás (-= 4.5) inverte a direção
    fireEvent.click(
      screen.getByRole("button", { name: "Girar órbita para trás" })
    );
    fireEvent.click(
      screen.getByRole("button", { name: "Girar órbita para trás" })
    );
    rafBox.current?.(performance.now() + 72);
    const angleAfterPrevImpulse = parseRotateY(spinEl.style.transform);
    expect(angleAfterPrevImpulse).toBeLessThan(angleAfterNextImpulse);

    // Ao sair o mouse, giro automático retoma após zerar inércia
    const leaveEvent = new MouseEvent("pointerout", { bubbles: true });
    Object.defineProperty(leaveEvent, "pointerType", { value: "mouse" });
    fireEvent(scene, leaveEvent);
    fireEvent.pointerDown(scene, { clientX: 100, pointerType: "mouse", button: 0 });
    fireEvent.pointerUp(scene, { clientX: 100, pointerType: "mouse" });
    const beforeResume = parseRotateY(spinEl.style.transform);
    rafBox.current?.(performance.now() + 120);
    const afterResume = parseRotateY(spinEl.style.transform);
    expect(afterResume).toBeGreaterThan(beforeResume);
  });
});
