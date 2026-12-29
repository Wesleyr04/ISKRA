import fs from "node:fs";
import path from "node:path";
import * as React from "react";
import { fireEvent, render, screen } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import { IskraLogo } from "@/components/brand";
import { CirculationHomeClient } from "@/components/circulation/CirculationHomeClient";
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

describe("ISKRA v4.6 — CityCombobox pesquisável, ordenação editorial, contraste mobile e OrbitHero", () => {
  afterEach(() => {
    routerPushMock.mockReset();
    routerReplaceMock.mockReset();
    vi.restoreAllMocks();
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

  it("ordena obras em /obras por Recentes e Mais antigas sem referenciar métricas removidas", () => {
    render(
      <CirculationHomeClient
        artworks={PREVIEW_PUBLIC_ARTWORKS}
        neighborhoods={SEED_NEIGHBORHOODS}
        source="preview"
      />
    );

    const sortSelect = screen.getByLabelText("Ordenar obras");
    const headingsRecent = screen.getAllByRole("heading", { level: 2 });
    expect(headingsRecent[0]).toHaveTextContent(PREVIEW_PUBLIC_ARTWORKS[2].title);

    fireEvent.change(sortSelect, { target: { value: "oldest" } });
    const headingsOldest = screen.getAllByRole("heading", { level: 2 });
    expect(headingsOldest[0]).toHaveTextContent(PREVIEW_PUBLIC_ARTWORKS[0].title);
  });

  it("renderiza IskraLogo compact no tema escuro com alto contraste (#F5F5F7) para header mobile", () => {
    render(<IskraLogo variant="compact" tone="dark" size="sm" />);
    const word = screen.getByText("ISKRA");
    expect(word).toHaveClass("text-[#F5F5F7]");
    expect(word).not.toHaveClass("text-paper");
  });

  it("OrbitHero renderiza intro contida sem CTAs redundantes, 3 rotas (Obras, Prints disponíveis, Domínio) + Top 3 obras (6 slots), sem Feed/Diário na órbita", () => {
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

    // Sem navegação interna duplicada, sem SVG lateral, sem cards laterais fixos e sem Feed/Diário na órbita
    expect(container.querySelector("nav")).toBeNull();
    expect(container.querySelector("svg.lines")).toBeNull();
    expect(screen.queryByText(/Do asfalto para o arquivo/i)).not.toBeInTheDocument();
    expect(screen.queryByText(/Diário/i)).not.toBeInTheDocument();
    expect(screen.queryByText(/^Feed$/i)).not.toBeInTheDocument();
    expect(screen.queryByText("QR Code")).not.toBeInTheDocument();
    expect(screen.queryByText("Vulgo")).not.toBeInTheDocument();
    expect(screen.queryByRole("link", { name: /Explorar obras/i })).not.toBeInTheDocument();
    expect(screen.queryByRole("link", { name: /Abrir mapa/i })).not.toBeInTheDocument();

    // Sem numeração visual #1 / #2 / #3 por enquanto
    expect(screen.queryByText("#1")).not.toBeInTheDocument();
    expect(screen.queryByText("#2")).not.toBeInTheDocument();
    expect(screen.queryByText("#3")).not.toBeInTheDocument();

    // Nova abertura editorial centralizada no topo da seção protagonista
    expect(screen.getByText("CRIE. CIRCULE. INTERAJA.")).toBeInTheDocument();
    expect(screen.getByText("Só o movimento")).toBeInTheDocument();
    expect(screen.getByText("liberta a estátua.")).toBeInTheDocument();
    expect(
      screen.getByText(
        "Publique sua arte. Descubra outras. Faça parte do movimento."
      )
    ).toBeInTheDocument();

    // Apenas as 3 rotas reais no anel (com rótulo corrigido "Prints disponíveis")
    expect(screen.getByText("Obras")).toBeInTheDocument();
    expect(screen.getByText("Acervo vivo")).toBeInTheDocument();
    expect(screen.getByText("Prints disponíveis")).toBeInTheDocument();
    expect(screen.getByText("Edições impressas")).toBeInTheDocument();
    expect(screen.getByText("Domínio")).toBeInTheDocument();
    expect(screen.getByText("Mapa mensal")).toBeInTheDocument();

    // Cena 3D monta 6 painéis curvos (3 rotas + 3 obras: 2 reais + 1 fallback local)
    const spinEl = container.querySelector(".iskra-spin") as HTMLElement;
    expect(spinEl).toBeInTheDocument();
    expect(spinEl.style.transform).toMatch(/rotateY\(/);
    expect(container.querySelectorAll(".iskra-pnl")).toHaveLength(6);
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

    // Clique simples na obra #1 em destaque (visível na frente em 60°) navega para /obra/chama-de-asfalto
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

    // Vídeo em loop 2:3 no centro da órbita com recorte em arco, poster WebP e fontes WebM + MP4 otimizadas
    const heroVideo = screen.getByTestId("orbit-hero-video") as HTMLVideoElement;
    expect(heroVideo).toHaveAttribute("poster", "/assets/hero-picho-poster.webp");
    expect(heroVideo).toHaveAttribute("autoplay");
    expect(heroVideo).toHaveAttribute("loop");
    expect(heroVideo).toHaveAttribute("playsinline");
    expect(heroVideo.muted).toBe(true);
    const sources = Array.from(heroVideo.querySelectorAll("source"));
    expect(sources.map((s) => [s.getAttribute("src"), s.getAttribute("type")])).toEqual([
      ["/assets/hero-picho-flicker.webm", "video/webm"],
      ["/assets/hero-picho-flicker.mp4", "video/mp4"],
    ]);

    const assetsDir = path.join(process.cwd(), "public", "assets");
    const mp4Size = fs.statSync(path.join(assetsDir, "hero-picho-flicker.mp4")).size;
    const webmSize = fs.statSync(path.join(assetsDir, "hero-picho-flicker.webm")).size;
    const posterSize = fs.statSync(path.join(assetsDir, "hero-picho-poster.webp")).size;
    expect(mp4Size).toBeGreaterThan(10_000);
    expect(mp4Size).toBeLessThanOrEqual(700 * 1024);
    expect(webmSize).toBeGreaterThan(10_000);
    expect(webmSize).toBeLessThanOrEqual(700 * 1024);
    expect(posterSize).toBeGreaterThan(5_000);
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
