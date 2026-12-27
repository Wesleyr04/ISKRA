import fs from "node:fs";
import path from "node:path";
import * as React from "react";
import { fireEvent, render, screen, within } from "@testing-library/react";
import { describe, expect, it } from "vitest";
import { HomeFeedShowcase } from "@/components/home/HomeFeedShowcase";
import { FeedBenchClient } from "@/components/feed/FeedBenchClient";
import {
  createFeedEntrySchema,
  feedUploadUrlSchema,
} from "@/domain/schemas/feed.schema";
import type { FeedEntryDTO } from "@/domain/types/feed";

const SAMPLE_ENTRIES: FeedEntryDTO[] = [
  {
    id: "11111111-1111-4111-8111-111111111111",
    category: "video_local",
    media_type: "video",
    title: "Gravação noturna na prensa manual",
    note: "Registro direto em 60 segundos do teste de tinta preta sobre papel algodão.",
    external_url: null,
    source_name: "Ateliê ISKRA",
    thumbnail_url: null,
    media_storage_path: "videos/prensa-noturna.mp4",
    media_url:
      "https://example.supabase.co/storage/v1/object/public/feed-media/videos/prensa-noturna.mp4",
    duration_seconds: 95,
    file_size_bytes: 12_582_912,
    highlight_timestamp: null,
    created_at: "2026-12-27T18:00:00.000Z",
  },
  {
    id: "22222222-2222-4222-8222-222222222222",
    category: "indicacao",
    media_type: "video",
    title: "Entrevista sobre gravura e circulação urbana",
    note: "Trecho essencial sobre como cartazes independentes criam memória territorial.",
    external_url: "https://archive.org/details/gravura-urbana",
    source_name: "Arquivo Sonoro",
    thumbnail_url: null,
    media_storage_path: null,
    media_url: null,
    duration_seconds: 1420,
    file_size_bytes: null,
    highlight_timestamp: "14:20",
    created_at: "2026-12-26T15:00:00.000Z",
  },
  {
    id: "33333333-3333-4333-8333-333333333333",
    category: "processo",
    media_type: "imagem",
    title: "Matriz de linóleo antes do corte final",
    note: "Estudo de contraste duro sem meios-tons para colagem em parede externa.",
    external_url: null,
    source_name: "Estúdio Leste",
    thumbnail_url: null,
    media_storage_path: "images/linoleo.webp",
    media_url:
      "https://example.supabase.co/storage/v1/object/public/feed-media/images/linoleo.webp",
    duration_seconds: null,
    file_size_bytes: 640_000,
    highlight_timestamp: null,
    created_at: "2026-12-25T12:00:00.000Z",
  },
  {
    id: "44444444-4444-4444-8444-444444444444",
    category: "nota",
    media_type: "texto",
    title: "Caderno de campo: papel que aguenta chuva",
    note: "Comparação prática de gramatura e cola vegetal em muros de concreto bruto.",
    external_url: null,
    source_name: "Notas do Acervo",
    thumbnail_url: null,
    media_storage_path: null,
    media_url: null,
    duration_seconds: null,
    file_size_bytes: null,
    highlight_timestamp: null,
    created_at: "2026-12-24T10:00:00.000Z",
  },
  {
    id: "55555555-5555-4555-8555-555555555555",
    category: "nota",
    media_type: "texto",
    title: "Quinto registro (não aparece na coluna direita da Home)",
    note: "Fica acessível apenas na bancada dedicada /feed.",
    external_url: null,
    source_name: "Arquivo",
    thumbnail_url: null,
    media_storage_path: null,
    media_url: null,
    duration_seconds: null,
    file_size_bytes: null,
    highlight_timestamp: null,
    created_at: "2026-12-23T09:00:00.000Z",
  },
];

describe("ISKRA — Arquitetura do Feed, HomeFeedShowcase e Bancada /feed", () => {
  it("HomeFeedShowcase exibe destaque mais recente + exatamente 3 registros anteriores com links /feed?id= e rodapé com total real (sem Diário nem Prints estático)", () => {
    render(
      <HomeFeedShowcase entries={SAMPLE_ENTRIES} total={12} isStaff={false} />
    );

    // Zero terminologia proibida e zero card estático de Prints
    expect(screen.queryByText(/Diário/i)).not.toBeInTheDocument();
    expect(screen.queryByText(/Prints disponíveis/i)).not.toBeInTheDocument();
    expect(screen.queryByText(/PUBLICAR OBRA/i)).not.toBeInTheDocument();

    // Destaque mais recente (esquerda)
    expect(
      screen.getByText("Gravação noturna na prensa manual")
    ).toBeInTheDocument();
    expect(screen.getByText("01:35")).toBeInTheDocument();

    // Exatamente os 3 registros anteriores na coluna direita (e não o 5.º)
    const prevRegion = screen.getByLabelText("Registros anteriores do feed");
    const prevLinks = within(prevRegion).getAllByRole("link");
    expect(prevLinks).toHaveLength(3);
    expect(prevLinks[0]).toHaveAttribute(
      "href",
      `/feed?id=${SAMPLE_ENTRIES[1].id}`
    );
    expect(prevLinks[1]).toHaveAttribute(
      "href",
      `/feed?id=${SAMPLE_ENTRIES[2].id}`
    );
    expect(prevLinks[2]).toHaveAttribute(
      "href",
      `/feed?id=${SAMPLE_ENTRIES[3].id}`
    );
    expect(
      screen.queryByText(
        "Quinto registro (não aparece na coluna direita da Home)"
      )
    ).not.toBeInTheDocument();

    // Rodapé fixo com total real apontando para /feed
    const allLink = screen.getByTestId("home-feed-all-link");
    expect(allLink).toHaveTextContent("VER TODOS OS 12 REGISTROS NO FEED →");
    expect(allLink).toHaveAttribute("href", "/feed");
  });

  it("HomeFeedShowcase em estado vazio nunca usa Diário nem PUBLICAR OBRA e mostra + PUBLICAR NO FEED apenas para staff", () => {
    const { rerender } = render(
      <HomeFeedShowcase entries={[]} total={0} isStaff={false} />
    );

    expect(screen.queryByText(/Diário/i)).not.toBeInTheDocument();
    expect(screen.queryByText(/PUBLICAR OBRA/i)).not.toBeInTheDocument();
    expect(screen.queryByText(/\+ PUBLICAR NO FEED/i)).not.toBeInTheDocument();
    expect(
      screen.getByText("VER TODOS OS 0 REGISTROS NO FEED →")
    ).toBeInTheDocument();

    rerender(<HomeFeedShowcase entries={[]} total={0} isStaff={true} />);
    expect(
      screen.getByRole("link", { name: "+ PUBLICAR NO FEED" })
    ).toHaveAttribute("href", "/feed?novo=1");
  });

  it("FeedBenchClient suporta busca instantânea, filtros com contadores dinâmicos, setas ↑/↓ no modo ÍNDICE + LEITOR e troca para PRANCHA", () => {
    render(
      <FeedBenchClient
        initialEntries={SAMPLE_ENTRIES.slice(0, 4)}
        isStaff={true}
      />
    );

    // Sem termo Diário
    expect(screen.queryByText(/Diário/i)).not.toBeInTheDocument();

    // Filtros com contadores dinâmicos iniciais
    const tablist = screen.getByRole("tablist", {
      name: "Filtrar feed por categoria",
    });
    expect(within(tablist).getByRole("tab", { name: /Tudo 4/i })).toBeInTheDocument();
    expect(within(tablist).getByRole("tab", { name: /Vídeos 1/i })).toBeInTheDocument();
    expect(
      within(tablist).getByRole("tab", { name: /Indicações 1/i })
    ).toBeInTheDocument();
    expect(
      within(tablist).getByRole("tab", { name: /Processos 1/i })
    ).toBeInTheDocument();
    expect(within(tablist).getByRole("tab", { name: /Notas 1/i })).toBeInTheDocument();

    // Leitor exibe vídeo local do item 1 inicialmente
    const reader = screen.getByTestId("feed-reader-panel");
    expect(within(reader).getByTestId("feed-local-video-player")).toHaveAttribute(
      "src",
      SAMPLE_ENTRIES[0].media_url
    );

    // Navegação por tecla ↓ seleciona o 2.º item (Indicação com link externo e trecho 14:20)
    fireEvent.keyDown(window, { key: "ArrowDown" });
    expect(
      within(reader).getByRole("heading", {
        name: "Entrevista sobre gravura e circulação urbana",
      })
    ).toBeInTheDocument();
    expect(within(reader).getByText("Trecho 14:20")).toBeInTheDocument();
    expect(
      within(reader).getByRole("link", { name: /Abrir referência/i })
    ).toHaveAttribute("href", "https://archive.org/details/gravura-urbana");

    // Tecla ↑ volta ao 1.º item
    fireEvent.keyDown(window, { key: "ArrowUp" });
    expect(
      within(reader).getByRole("heading", {
        name: "Gravação noturna na prensa manual",
      })
    ).toBeInTheDocument();

    // Alternar para modo PRANCHA exibe grade de cards; clicar no 3.º abre direto em ÍNDICE + LEITOR
    fireEvent.click(screen.getByRole("button", { name: /PRANCHA/i }));
    const board = screen.getByTestId("feed-board-grid");
    fireEvent.click(
      within(board).getByText("Matriz de linóleo antes do corte final")
    );
    expect(
      within(screen.getByTestId("feed-reader-panel")).getByRole("heading", {
        name: "Matriz de linóleo antes do corte final",
      })
    ).toBeInTheDocument();

    // Busca instantânea (ignorando acentos) filtra e atualiza contadores dinamicamente
    const searchInput = screen.getByRole("searchbox", {
      name: "Buscar registros no feed",
    });
    fireEvent.change(searchInput, { target: { value: "linoleo" } });
    expect(within(tablist).getByRole("tab", { name: /Tudo 1/i })).toBeInTheDocument();
    expect(
      within(tablist).getByRole("tab", { name: /Processos 1/i })
    ).toBeInTheDocument();
    expect(within(tablist).getByRole("tab", { name: /Vídeos 0/i })).toBeInTheDocument();

    // Botão staff abre modal "+ PUBLICAR NO FEED"
    fireEvent.click(screen.getByRole("button", { name: /PUBLICAR NO FEED/i }));
    expect(screen.getByRole("dialog")).toBeInTheDocument();
  });

  it("Validação Zod bloqueia URLs javascript:, path traversal e vídeos > 50 MB, e migration SQL define feed_entries + bucket feed-media + RLS", () => {
    const badUrl = createFeedEntrySchema.safeParse({
      category: "indicacao",
      title: "Link malicioso",
      note: "Tentativa de XSS via URL externa.",
      external_url: "javascript:alert(1)",
    });
    expect(badUrl.success).toBe(false);

    const badPath = createFeedEntrySchema.safeParse({
      category: "video_local",
      title: "Path traversal",
      note: "Tentativa de escapar do diretório.",
      media_storage_path: "../secrets/file.mp4",
    });
    expect(badPath.success).toBe(false);

    const tooBigVideo = feedUploadUrlSchema.safeParse({
      slot: "video",
      filename: "grande.mp4",
      mime_type: "video/mp4",
      size_bytes: 55 * 1024 * 1024,
    });
    expect(tooBigVideo.success).toBe(false);

    const validVideo = createFeedEntrySchema.safeParse({
      category: "video_local",
      media_type: "video",
      title: "Teste válido",
      note: "Registro editorial completo com vídeo hospedado localmente.",
      media_storage_path: "videos/teste-01.mp4",
      duration_seconds: 120,
      file_size_bytes: 10_000_000,
    });
    expect(validVideo.success).toBe(true);

    const migrationPath = path.join(
      process.cwd(),
      "supabase",
      "migrations",
      "202612270001_iskra_v46_feed_entries_and_storage.sql"
    );
    const sql = fs.readFileSync(migrationPath, "utf8");
    expect(sql).toContain("CREATE TABLE IF NOT EXISTS public.feed_entries");
    expect(sql).toContain("'feed-media'");
    expect(sql).toContain("ENABLE ROW LEVEL SECURITY");
    expect(sql).toContain("NOTIFY pgrst, 'reload schema'");
  });
});
