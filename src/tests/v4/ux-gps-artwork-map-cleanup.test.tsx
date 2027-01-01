import fs from "node:fs";
import path from "node:path";
import * as React from "react";
import { fireEvent, render, screen, waitFor } from "@testing-library/react";
import { describe, expect, it } from "vitest";
import { AdminV4Console } from "@/components/admin/AdminV4Console";
import { ArtworkDetailView } from "@/components/circulation/ArtworkDetailView";
import { DominioClient } from "@/components/dominio/DominioClient";
import { DominioHexMap } from "@/components/dominio/DominioHexMap";
import { FeedBenchClient } from "@/components/feed/FeedBenchClient";
import { CollectionClient } from "@/components/moral/CollectionClient";
import {
  DEFAULT_URBAN_GEO_MAX_AGE_MS,
  DEFAULT_URBAN_GEO_TIMEOUT_MS,
  inspectGeolocationPermissionState,
  requestDeviceGeolocation,
} from "@/lib/geo/client-geolocation";
import { computeDominioOverview } from "@/lib/dominio/ranking";
import {
  InMemoryCirculationRepository,
  InMemoryCirculationStorage,
  PREVIEW_PUBLIC_ARTWORKS,
  SEED_NEIGHBORHOODS,
} from "@/repositories/memory/in-memory-circulation.repository";
import {
  DEFAULT_CITY_MAPS,
  InMemoryDominioRepository,
} from "@/repositories/memory/in-memory-dominio.repository";

describe("ISKRA — UX/UI, Fluxo de GPS, Ordem da Obra, Z-Index Leaflet e Tom de Voz", () => {
  it("1. requestDeviceGeolocation invoca getCurrentPosition sincronamente (timeout: 10000, maximumAge: 15000), valida HTTPS/Permissions-Policy e diferencia code 1/2/3 e permissions.query", async () => {
    // Confirma que next.config.ts libera geolocation=(self) (nunca geolocation=())
    const nextConfigCode = fs.readFileSync(
      path.join(process.cwd(), "next.config.ts"),
      "utf8"
    );
    expect(nextConfigCode).toContain("geolocation=(self)");
    expect(nextConfigCode).not.toContain("geolocation=()");

    const origGeo = navigator.geolocation;
    const origSecure = window.isSecureContext;
    const origPermissions = navigator.permissions;
    const calls: PositionOptions[] = [];

    // Caso 0: contexto HTTP não seguro -> aviso honesto de HTTPS sem acusar bloqueio do usuário
    Object.defineProperty(window, "isSecureContext", {
      configurable: true,
      value: false,
    });
    const insecureOutcome = await requestDeviceGeolocation();
    expect(insecureOutcome.ok).toBe(false);
    if (!insecureOutcome.ok) {
      expect(insecureOutcome.kind).toBe("insecure_context");
      expect(insecureOutcome.serverReason).toBe("unavailable");
      expect(insecureOutcome.message).toMatch(/HTTPS/i);
      expect(insecureOutcome.message).not.toMatch(/bloqueada/i);
    }

    Object.defineProperty(window, "isSecureContext", {
      configurable: true,
      value: true,
    });

    // Simula navigator.permissions.query retornando 'denied'
    Object.defineProperty(navigator, "permissions", {
      configurable: true,
      value: {
        query: async () => ({ state: "denied" as PermissionState }),
      },
    });
    expect(await inspectGeolocationPermissionState()).toBe("denied");

    // Caso A: code === 1 por recusa real + verificação de invocação estritamente síncrona no tick atual
    let calledSynchronously = false;
    Object.defineProperty(navigator, "geolocation", {
      configurable: true,
      value: {
        getCurrentPosition: (
          _ok: PositionCallback,
          err?: PositionErrorCallback,
          opts?: PositionOptions
        ) => {
          calledSynchronously = true;
          if (opts) calls.push(opts);
          err?.({ code: 1, message: "User denied Geolocation" } as GeolocationPositionError);
        },
      },
    });

    try {
      const deniedPromise = requestDeviceGeolocation();
      expect(calledSynchronously).toBe(true);
      const denied = await deniedPromise;
      expect(denied.ok).toBe(false);
      if (!denied.ok) {
        expect(denied.kind).toBe("permission_denied");
        expect(denied.serverReason).toBe("denied");
        expect(denied.permissionState).toBe("denied");
        expect(denied.message).toMatch(/ícone de cadeado/i);
        expect(denied.message).toMatch(/Chrome ou Safari/i);
      }
      expect(calls).toHaveLength(1);
      expect(calls[0]).toMatchObject({
        enableHighAccuracy: true,
        timeout: DEFAULT_URBAN_GEO_TIMEOUT_MS,
        maximumAge: DEFAULT_URBAN_GEO_MAX_AGE_MS,
      });

      // Caso A1: permissions.query === 'granted' mas code === 1 (GPS do sistema operacional desligado)
      Object.defineProperty(navigator, "permissions", {
        configurable: true,
        value: {
          query: async () => ({ state: "granted" as PermissionState }),
        },
      });
      const osBlocked = await requestDeviceGeolocation();
      expect(osBlocked.ok).toBe(false);
      if (!osBlocked.ok) {
        expect(osBlocked.kind).toBe("permission_denied");
        expect(osBlocked.permissionState).toBe("granted");
        expect(osBlocked.message).toMatch(/Localização do dispositivo/i);
      }

      // Caso A2: erro de Permissions-Policy -> indisponibilidade técnica (nunca recusa do usuário)
      Object.defineProperty(navigator, "geolocation", {
        configurable: true,
        value: {
          getCurrentPosition: (
            _ok: PositionCallback,
            err?: PositionErrorCallback
          ) => {
            err?.({
              code: 1,
              message:
                "Geolocation has been disabled in this document by permissions policy.",
            } as GeolocationPositionError);
          },
        },
      });
      const policyErr = await requestDeviceGeolocation();
      expect(policyErr.ok).toBe(false);
      if (!policyErr.ok) {
        expect(policyErr.kind).toBe("policy_blocked");
        expect(policyErr.serverReason).toBe("unavailable");
      }

      // Caso B: 1ª tentativa (highAccuracy) dá timeout (code 3) -> 2ª tentativa (enableHighAccuracy: false) consegue posição!
      calls.length = 0;
      Object.defineProperty(navigator, "geolocation", {
        configurable: true,
        value: {
          getCurrentPosition: (
            ok: PositionCallback,
            err?: PositionErrorCallback,
            opts?: PositionOptions
          ) => {
            if (opts) calls.push(opts);
            if (opts?.enableHighAccuracy) {
              err?.({ code: 3, message: "Timeout" } as GeolocationPositionError);
            } else {
              ok({
                coords: { latitude: -23.55, longitude: -46.63, accuracy: 45 },
              } as GeolocationPosition);
            }
          },
        },
      });

      const recovered = await requestDeviceGeolocation();
      expect(recovered.ok).toBe(true);
      expect(calls).toHaveLength(2);
      expect(calls[0]?.enableHighAccuracy).toBe(true);
      expect(calls[1]?.enableHighAccuracy).toBe(false);

      // Caso C: ambas falham com sinal fraco -> erro canRetry=true
      calls.length = 0;
      Object.defineProperty(navigator, "geolocation", {
        configurable: true,
        value: {
          getCurrentPosition: (
            _ok: PositionCallback,
            err?: PositionErrorCallback,
            opts?: PositionOptions
          ) => {
            if (opts) calls.push(opts);
            err?.({ code: 2, message: "Unavailable" } as GeolocationPositionError);
          },
        },
      });

      const signalErr = await requestDeviceGeolocation();
      expect(signalErr.ok).toBe(false);
      if (!signalErr.ok) {
        expect(signalErr.kind).toBe("signal_unavailable");
        expect(signalErr.serverReason).toBe("unavailable");
        expect(signalErr.canRetry).toBe(true);
        expect(signalErr.message).toMatch(/Sinal de GPS indisponível/i);
      }
      expect(calls).toHaveLength(2);
    } finally {
      Object.defineProperty(navigator, "geolocation", {
        configurable: true,
        value: origGeo,
      });
      Object.defineProperty(window, "isSecureContext", {
        configurable: true,
        value: origSecure,
      });
      Object.defineProperty(navigator, "permissions", {
        configurable: true,
        value: origPermissions,
      });
    }
  });

  it("2. Página da obra segue ordem Imagem -> Áudio compacto -> Cabeçalho (pin inline shrink-0) -> Barra de ações com formulário recolhido por padrão", () => {
    const artworkWithAudio = {
      ...PREVIEW_PUBLIC_ARTWORKS[0],
      audio: { url: "/audio/faixa.mp3", title: "Ambiente da Rua" },
    };

    const { container } = render(<ArtworkDetailView artwork={artworkWithAudio} />);

    const media = screen.getByTestId("artwork-media-frame");
    const audio = screen.getByTestId("artwork-audio-player");
    const heading = screen.getByRole("heading", { name: artworkWithAudio.title });
    const locationLine = screen.getByTestId("artwork-location-line");
    const pinBtn = screen.getByRole("button", { name: /^Alfinetar$/i });

    // Ordem no DOM: Imagem -> Áudio -> Título -> Localização -> Botão Alfinetar
    expect(
      media.compareDocumentPosition(audio) & Node.DOCUMENT_POSITION_FOLLOWING
    ).toBeTruthy();
    expect(
      audio.compareDocumentPosition(heading) & Node.DOCUMENT_POSITION_FOLLOWING
    ).toBeTruthy();
    expect(
      heading.compareDocumentPosition(pinBtn) & Node.DOCUMENT_POSITION_FOLLOWING
    ).toBeTruthy();

    // Pin de localização alinhado horizontalmente com shrink-0 no ícone
    expect(locationLine).toHaveClass("flex", "items-center", "gap-1.5");
    const mapPinSvg = locationLine.querySelector("svg");
    expect(mapPinSvg).toHaveClass("shrink-0");

    // Formulário de alfinete recolhido por padrão; só abre ao clicar em "Alfinetar"
    expect(screen.queryByTestId("pin-composer-form")).not.toBeInTheDocument();
    fireEvent.click(pinBtn);
    expect(screen.getByTestId("pin-composer-form")).toBeInTheDocument();
    expect(
      screen.getByPlaceholderText(
        "Deixe um rastro ou um recado pro próximo que passar por aqui..."
      )
    ).toBeInTheDocument();
    expect(
      screen.getByText(
        "Sua localização exata nunca é salva — apenas a região aproximada (~750 m)."
      )
    ).toBeInTheDocument();

    // Imagem não usa moldura cinza claro
    expect(container.querySelector(".bg-zinc-200")).toBeNull();
  });

  it("3. Mapa Leaflet isola z-index (isolate z-0), remove botões longos 'Explorar [Cidade]' e aplica linguagem direta + perfil Vulgo sem redundância", async () => {
    render(
      <DominioHexMap
        cityName="Guaíra"
        stateCode="SP"
        cityCenter={{ lat: -20.3186, lng: -48.3114 }}
        hexCells={[]}
        month="2026-12"
      />
    );

    const mapWrapper = screen.getByTestId("dominio-hex-map-wrapper");
    expect(mapWrapper).toHaveClass("isolate", "z-0");
    expect(
      screen.getByText(
        "Sua localização exata nunca é salva — apenas a região aproximada (~750 m)."
      )
    ).toBeInTheDocument();

    // Em DominioClient, selecionar estado sem marca exibe texto direto e busca compacta (sem lista de botões "Explorar ...")
    const emptyOverview = computeDominioOverview({
      month: "2026-12",
      scope: "br",
      scans: [],
      participants: [],
      neighborhoods: [...SEED_NEIGHBORHOODS],
      cityMaps: [...DEFAULT_CITY_MAPS],
      source: "preview",
    });

    const { container } = render(
      <DominioClient
        initialOverview={emptyOverview}
        initialPassport={{
          month: "2026-12",
          unlocked_state_codes: [],
          unlocked_neighborhood_ids: [],
          states_unlocked_count: 0,
          total_states: 27,
          neighborhoods_unlocked_count: 0,
          source: "preview",
        }}
        availableMonths={["2026-12"]}
        neighborhoods={SEED_NEIGHBORHOODS}
      />
    );

    const spGroup = container.querySelector('path[data-region-id="SP"]')?.parentElement;
    fireEvent.click(spGroup!);

    await waitFor(() => {
      expect(
        screen.getAllByText(/Nenhuma marca registrada aqui ainda\./i).length
      ).toBeGreaterThanOrEqual(1);
    });
    expect(
      screen.queryByRole("button", { name: /^Explorar São Paulo$/i })
    ).not.toBeInTheDocument();
    expect(
      screen.getByRole("combobox", { name: /Buscar cidade em São Paulo/i })
    ).toBeInTheDocument();

    // Bloco discreto "NA RUA" abaixo do mapa com sugestões abertas (sem "regras" nem "modos de disputa")
    const naRuaBlock = screen.getByTestId("dominio-na-rua-block");
    expect(naRuaBlock).toHaveTextContent("NA RUA");
    expect(naRuaBlock).toHaveTextContent(
      "O mapa só registra. O que você faz com ele é por sua conta."
    );
    expect(naRuaBlock).toHaveTextContent("Sozinho:");
    expect(naRuaBlock).toHaveTextContent("X1:");
    expect(naRuaBlock).toHaveTextContent("Em grupo:");
    expect(naRuaBlock).toHaveTextContent("Mesmo ponto:");

    // Perfil /vulgo/[vulgo_slug] unifica Artista/Vulgo sem "ARTISTA · VULGO" nem @slug duplicado
    const vulgoPageCode = fs.readFileSync(
      path.join(process.cwd(), "src/app/vulgo/[vulgo_slug]/page.tsx"),
      "utf8"
    );
    expect(vulgoPageCode).not.toContain("ARTISTA · VULGO");
    expect(vulgoPageCode).not.toContain("@{profile.vulgoSlug}");
    expect(vulgoPageCode).toContain("<span>VULGO</span>");

    // globals.css isola .iskra-leaflet-map com z-index: 0
    const css = fs.readFileSync(
      path.join(process.cwd(), "src/app/globals.css"),
      "utf8"
    );
    expect(css).toContain("isolation: isolate;");
    expect(css).toContain("z-index: 0 !important;");
  });

  it("4. Tolerância urbana PostGIS (75 m), RLS admin-only no Feed e operação de QR Code na aba Obras do /admin", async () => {
    // Tolerância urbana no repositório em memória: ponto a ~45m fora da borda do Centro (bbox maxLat -23.535) ainda resolve bairro com toleranceMeters=75
    const coreRepo = new InMemoryCirculationRepository(
      new InMemoryCirculationStorage()
    );
    const dominioRepo = new InMemoryDominioRepository(coreRepo);

    const nearBorderWithTolerance =
      await dominioRepo.resolveTerritoryFromCoordinates(-23.5346, -46.635, 75);
    expect(nearBorderWithTolerance?.location_scope).toBe("neighborhood");
    expect(nearBorderWithTolerance?.detected_neighborhood_id).toBe(
      "nb-sp-sao-paulo-centro"
    );

    // Com tolerância 0 m, o mesmo ponto fora do bairro cai para o estado SP (sem aproximação)
    const nearBorderStrict = await dominioRepo.resolveTerritoryFromCoordinates(
      -23.5346,
      -46.635,
      0
    );
    expect(nearBorderStrict?.location_scope).toBe("state");

    // Confirma migration SQL de tolerância PostGIS + RLS admin-only em feed_entries e feed-media
    const migrationSql = fs.readFileSync(
      path.join(
        process.cwd(),
        "supabase/migrations/202701010001_ruido_postgis_gps_tolerance_and_feed_rls.sql"
      ),
      "utf8"
    );
    expect(migrationSql).toContain(
      "DROP FUNCTION IF EXISTS public.resolve_territory_from_point(double precision, double precision);"
    );
    expect(migrationSql).toContain("p_tolerance_meters INTEGER DEFAULT 75");
    expect(migrationSql).toContain("extensions.ST_DWithin");
    expect(migrationSql).toContain('CREATE POLICY "feed_entries_admin_insert"');
    expect(migrationSql).toContain('CREATE POLICY "feed_media_admin_insert"');
    expect(migrationSql).toContain("public.is_admin()");

    // Confirma controles operacionais de QR Code na aba Obras do /admin
    const sampleArtwork = PREVIEW_PUBLIC_ARTWORKS[0];
    render(
      <AdminV4Console
        staff={{
          id: "admin-1",
          email: "admin@ruido.art",
          displayName: "Admin",
          role: "admin",
        }}
        initialOverview={{
          data_source: "memory",
          month: "2027-01",
          available_months: ["2027-01"],
          metrics: {
            month: "2027-01",
            artworks_by_status: {
              pending: 0,
              published: 1,
              hidden: 0,
              deleted: 0,
            },
            prints_available_count: 0,
            participants_active: 1,
            participants_restricted: 0,
            active_neighborhoods: 1,
            inactive_neighborhoods: 0,
            active_city_maps: 1,
            active_boundaries: 1,
            scans_total_events: 0,
            scans_counted_general: 0,
            scans_counted_territorial: 0,
            scans_non_localized_general: 0,
            scans_rejected_or_duplicate: 0,
            localization_rate_pct: 0,
          },
          artworks: [
            {
              id: sampleArtwork.id,
              slug: sampleArtwork.slug,
              qr_code: sampleArtwork.qr_code,
              title: sampleArtwork.title,
              description: sampleArtwork.description,
              status: "published",
              print_available: false,
              print_price_cents: null,
              print_info: null,
              contact_value: null,
              audio_bucket: null,
              audio_path: null,
              audio_title: null,
              created_at: sampleArtwork.created_at,
              updated_at: sampleArtwork.created_at,
              participant: {
                id: "part-1",
                vulgo: sampleArtwork.participant.vulgo,
                vulgo_slug: sampleArtwork.participant.vulgo_slug,
                status: "active",
                accent_color: sampleArtwork.participant.accent_color,
              },
              neighborhood: {
                id: sampleArtwork.neighborhood.id,
                name: sampleArtwork.neighborhood.name,
                city_name: sampleArtwork.neighborhood.city_name,
                city_slug: sampleArtwork.neighborhood.city_slug,
                state_code: sampleArtwork.neighborhood.state_code,
                active: true,
              },
              has_private_media: false,
              images: [],
            },
          ],
          participants: [],
          neighborhoods: [],
          city_maps: [],
          audit_logs: [],
        }}
      />
    );

    expect(
      screen.getByRole("button", { name: /Copiar link QR/i })
    ).toBeInTheDocument();
    const qrToggle = screen.getByRole("button", { name: /QR Rua/i });
    fireEvent.click(qrToggle);

    const panel = screen.getByTestId(`admin-qr-panel-${sampleArtwork.id}`);
    expect(panel).toHaveTextContent(`/q/${sampleArtwork.qr_code}`);
    expect(screen.getByRole("link", { name: /Baixar PNG/i })).toHaveAttribute(
      "href",
      `/api/artworks/${encodeURIComponent(sampleArtwork.id)}/qr?format=png`
    );
    expect(screen.getByRole("link", { name: /Baixar SVG/i })).toHaveAttribute(
      "href",
      `/api/artworks/${encodeURIComponent(sampleArtwork.id)}/qr?format=svg`
    );
  });

  it("5. Mobile UX e micro-guias: ações da obra em 2 linhas alinhadas (w-full interferências) + subtítulos de 1 linha em Domínio, Registros e Coleção", () => {
    const artwork = PREVIEW_PUBLIC_ARTWORKS[0];
    render(
      <ArtworkDetailView
        artwork={artwork}
        initialPinsState={{
          artwork_id: artwork.id,
          hype: 3,
          viewer_authenticated: false,
          viewer_vulgo: null,
          viewer_is_author: false,
          viewer_has_unlocked: true,
          viewer_has_active_pin: false,
          viewer_active_pin_id: null,
          viewer_in_collection: false,
          pins: [],
        }}
      />
    );

    // Linha 1: grid equilibrado dividindo Alfinetar + Salvar na coleção sem truncar em mobile 360-390px
    expect(screen.getByTestId("artwork-primary-actions-row")).toHaveClass(
      "grid",
      "sm:grid-cols-2"
    );
    // Linha 2: botão de interferências ocupa largura total centralizada
    const interferenceBtn = screen.getByTestId("toggle-salves-button");
    expect(interferenceBtn).toHaveClass("w-full", "justify-center");
    // Micro-explicações curtas (1 frase)
    expect(screen.getByTestId("artwork-actions-hint")).toHaveTextContent(
      "Alfinetar marca sua presença na obra. Salvar guarda na sua coleção."
    );
    expect(
      screen.getByText("Marcas deixadas por quem passou por aqui.")
    ).toBeInTheDocument();

    // Subtítulo de 1 linha em Registros (/feed)
    render(<FeedBenchClient initialEntries={[]} />);
    expect(
      screen.getByText("Obras que você encontrou e interagiu.")
    ).toBeInTheDocument();

    // Subtítulo de 1 linha em Coleção (/colecao)
    render(<CollectionClient initialCollection={null} />);
    expect(screen.getByText("Obras salvas por você.")).toBeInTheDocument();

    // Subtítulo de 1 linha em Domínio (/dominio)
    const emptyOverview = computeDominioOverview({
      month: "2027-01",
      scope: "br",
      scans: [],
      participants: [],
      neighborhoods: [...SEED_NEIGHBORHOODS],
      cityMaps: [...DEFAULT_CITY_MAPS],
      source: "preview",
    });
    render(
      <DominioClient
        initialOverview={emptyOverview}
        initialPassport={{
          month: "2027-01",
          unlocked_state_codes: [],
          unlocked_neighborhood_ids: [],
          states_unlocked_count: 0,
          total_states: 27,
          neighborhoods_unlocked_count: 0,
          source: "preview",
        }}
        availableMonths={["2027-01"]}
        neighborhoods={SEED_NEIGHBORHOODS}
      />
    );
    expect(
      screen.getByText("Mapa das obras e territórios ativos na rua.")
    ).toBeInTheDocument();
  });
});
