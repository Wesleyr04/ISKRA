import fs from "node:fs";
import path from "node:path";
import * as React from "react";
import sharp from "sharp";
import { act, fireEvent, render, screen, waitFor } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import { SendArtworkForm } from "@/components/circulation/SendArtworkForm";
import { StreetCoinsControl } from "@/components/circulation/StreetCoinsControl";
import {
  ARTIST_ARTWORK_LIMIT_MESSAGE,
  ARTIST_ARTWORK_LIMIT_REACHED_CODE,
  MAX_VISIBLE_ARTWORKS_PER_ARTIST,
} from "@/domain/schemas/circulation.schema";
import {
  STREET_COIN_VALUES,
  STREET_PASS_LOCKED_NOTICE,
} from "@/domain/types/coins";
import {
  ISKRA_STREET_PASS_COOKIE_NAME,
  ISKRA_VISITOR_COOKIE_NAME,
  signStreetPassToken,
  signVisitorIdCookie,
} from "@/lib/coins/street-pass";
import {
  InMemoryCirculationRepository,
  InMemoryCirculationStorage,
  SEED_NEIGHBORHOODS,
} from "@/repositories/memory/in-memory-circulation.repository";
import { InMemoryCoinsRepository } from "@/repositories/memory/in-memory-coins.repository";
import * as circulationServiceModule from "@/services/circulation.service";
import { CirculationService } from "@/services/circulation.service";
import * as coinsServiceModule from "@/services/coins.service";
import { CoinsService, CoinsServiceError } from "@/services/coins.service";

const revalidatePathMock = vi.fn();
const cookieStoreMap = new Map<string, string>();

vi.mock("next/cache", () => ({
  revalidatePath: (...args: unknown[]) => revalidatePathMock(...args),
}));

vi.mock("next/headers", () => ({
  cookies: async () => ({
    get: (name: string) => {
      const value = cookieStoreMap.get(name);
      return value ? { name, value } : undefined;
    },
  }),
}));

const HMAC_SECRET = "iskra-v4-coins-test-hmac-secret-32chars!!";
const NET_SECRET = "iskra-v4-quota-test-net-secret-32chars!!";

const ART_1_ID = "11111111-1111-4111-8111-111111111111";
const ART_2_ID = "22222222-2222-4222-8222-222222222222";
const ART_3_ID = "33333333-3333-4333-8333-333333333333";

function extractCookieValueFromHeaders(
  headers: Headers,
  cookieName: string
): string | null {
  const rawList =
    typeof (headers as Headers & { getSetCookie?: () => string[] })
      .getSetCookie === "function"
      ? (headers as Headers & { getSetCookie: () => string[] }).getSetCookie()
      : [headers.get("set-cookie") ?? ""];

  for (const entry of rawList) {
    const match = entry.match(new RegExp(`${cookieName}=([^;]+)`));
    if (match?.[1]) return match[1];
  }
  return null;
}

function createCoinsHarness() {
  const repository = new InMemoryCoinsRepository([
    {
      id: ART_1_ID,
      slug: "mural-da-lapa-abc123",
      qr_code: "QR1111111111",
      status: "published",
      moral: 10,
      vulgo_slug: "yura",
    },
    {
      id: ART_2_ID,
      slug: "cartaz-do-centro-def456",
      qr_code: "QR2222222222",
      status: "published",
      moral: 4,
      vulgo_slug: "yura", // Mesmo artista!
    },
    {
      id: ART_3_ID,
      slug: "estencil-da-barra-ghi789",
      qr_code: "QR3333333333",
      status: "published",
      moral: 0,
      vulgo_slug: "kora",
    },
  ]);

  const service = new CoinsService({
    repository,
    hmacSecret: HMAC_SECRET,
    networkDailyCap: 16,
  });

  return { repository, service };
}

async function createSampleJpegBuffer(): Promise<Buffer> {
  return sharp({
    create: {
      width: 240,
      height: 300,
      channels: 3,
      background: { r: 24, g: 24, b: 28 },
    },
  })
    .jpeg({ quality: 80 })
    .toBuffer();
}

async function submitValidArtwork(params: {
  service: CirculationService;
  storage: InMemoryCirculationStorage;
  vulgo: string;
  pin: string;
  isNewParticipant: boolean;
  title: string;
  jpegBuf: Buffer;
  clientIp?: string;
}) {
  const ip = params.clientIp ?? "198.51.100.42";
  const auth = await params.service.authorizeUpload(
    {
      vulgo: params.vulgo,
      pin: params.pin,
      is_new_participant: params.isNewParticipant,
      files: [
        {
          slot: "image",
          position: 0,
          mime_type: "image/jpeg",
          size_bytes: params.jpegBuf.byteLength,
          filename: "obra.jpg",
        },
      ],
    },
    ip
  );

  for (const target of auth.uploads) {
    await params.storage.uploadBuffer(
      "iskra-media-quarantine",
      target.quarantine_path,
      params.jpegBuf,
      "image/jpeg"
    );
  }

  return params.service.finalizeArtworkSubmission(
    {
      upload_session_id: auth.upload_session_id,
      vulgo: params.vulgo,
      pin: params.pin,
      is_new_participant: params.isNewParticipant,
      neighborhood_id: SEED_NEIGHBORHOODS[0].id,
      title: params.title,
      description: "Teste de cota de 10 obras visíveis.",
    },
    ip
  );
}

describe("ISKRA v4 — Parte A: Moedas de Rua (4·3·2·1 via QR) + Parte B: Limite de 10 Obras Visíveis", () => {
  afterEach(() => {
    cookieStoreMap.clear();
    revalidatePathMock.mockReset();
    vi.restoreAllMocks();
  });

  it("1. Passe de rua (QR): bloqueia sem cookie (403); GET /q/[code] grava HttpOnly, redireciona 302 limpo e libera apenas aquela obra", async () => {
    const { service } = createCoinsHarness();
    vi.spyOn(
      coinsServiceModule,
      "createProductionCoinsService"
    ).mockReturnValue(service);

    const { POST: postCoin } = await import(
      "@/app/api/obras/[slug]/coins/route"
    );
    const { GET: getQrEntry, HEAD: headQrEntry } = await import(
      "@/app/q/[code]/route"
    );

    // HEAD /q/[code] nunca emite passe
    const headRes = await headQrEntry();
    expect(headRes.status).toBe(204);
    expect(headRes.headers.get("set-cookie")).toBeNull();

    // Tentativa de jogar moeda sem cookie de passe de rua -> 403 STREET_PASS_REQUIRED
    const blockedRes = await postCoin(
      new Request(`http://localhost:3000/api/obras/${ART_1_ID}/coins`, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          "x-forwarded-for": "203.0.113.50",
          "user-agent": "IskraMobile/1.0",
        },
        body: JSON.stringify({ coinValue: 4 }),
      }),
      { params: Promise.resolve({ slug: ART_1_ID }) }
    );
    expect(blockedRes.status).toBe(403);
    const blockedJson = await blockedRes.json();
    expect(blockedJson).toMatchObject({
      ok: false,
      code: "STREET_PASS_REQUIRED",
      error: STREET_PASS_LOCKED_NOTICE,
    });

    // Acesso físico via GET /q/QR1111111111 -> 302 para /obra/mural-da-lapa-abc123 sem ?qr=
    const qrRes = await getQrEntry(
      new Request("http://localhost:3000/q/QR1111111111"),
      { params: Promise.resolve({ code: "QR1111111111" }) }
    );
    expect(qrRes.status).toBe(302);
    const location = qrRes.headers.get("location") ?? "";
    expect(location).toMatch(/\/obra\/mural-da-lapa-abc123$/);
    expect(location).not.toContain("?qr=");

    const vidCookie = extractCookieValueFromHeaders(
      qrRes.headers,
      ISKRA_VISITOR_COOKIE_NAME
    );
    const streetPassCookie = extractCookieValueFromHeaders(
      qrRes.headers,
      ISKRA_STREET_PASS_COOKIE_NAME
    );
    expect(vidCookie).toBeTruthy();
    expect(streetPassCookie).toBeTruthy();

    cookieStoreMap.set(ISKRA_VISITOR_COOKIE_NAME, vidCookie!);
    cookieStoreMap.set(ISKRA_STREET_PASS_COOKIE_NAME, streetPassCookie!);

    // Passe da obra 1 NÃO autoriza jogar na obra 2 -> 403
    const wrongArtworkRes = await postCoin(
      new Request(`http://localhost:3000/api/obras/${ART_2_ID}/coins`, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          "x-forwarded-for": "203.0.113.50",
          "user-agent": "IskraMobile/1.0",
        },
        body: JSON.stringify({ coinValue: 4 }),
      }),
      { params: Promise.resolve({ slug: ART_2_ID }) }
    );
    expect(wrongArtworkRes.status).toBe(403);

    // Passe da obra 1 libera arremesso na obra 1 -> 200, soma +4 na Moral e revalida rotas
    const okRes = await postCoin(
      new Request(`http://localhost:3000/api/obras/${ART_1_ID}/coins`, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          "x-forwarded-for": "203.0.113.50",
          "user-agent": "IskraMobile/1.0",
        },
        body: JSON.stringify({ coinValue: 4 }),
      }),
      { params: Promise.resolve({ slug: ART_1_ID }) }
    );
    expect(okRes.status).toBe(200);
    const okJson = await okRes.json();
    expect(okJson).toMatchObject({
      ok: true,
      coinValue: 4,
      moral: 14,
      remainingCoins: [3, 2, 1],
      usedCoins: [4],
    });
    expect(revalidatePathMock).toHaveBeenCalledWith("/obras");
    expect(revalidatePathMock).toHaveBeenCalledWith("/obra/mural-da-lapa-abc123");
    expect(revalidatePathMock).toHaveBeenCalledWith("/dominio");
    expect(revalidatePathMock).toHaveBeenCalledWith("/vulgo/yura");
  });

  it("2. Carteira 4·3·2·1: reutilizar peso 4 no dia (inclusive aba anônima) falha, 2ª moeda na mesma obra falha, jogar 3 em outra obra do mesmo artista funciona e vira à meia-noite BRT", async () => {
    const { service } = createCoinsHarness();
    const visitorUuid = "aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa";
    const visitorCookie = signVisitorIdCookie(visitorUuid, HMAC_SECRET);
    const day1 = new Date("2026-12-22T23:50:00-03:00"); // 2026-12-22 BRT
    const day2 = new Date("2026-12-23T00:05:00-03:00"); // 2026-12-23 BRT (meia-noite virou!)

    const pass1 = signStreetPassToken(
      { artwork_id: ART_1_ID, slug: "mural-da-lapa-abc123", visitor_id: visitorUuid },
      HMAC_SECRET,
      day1.getTime()
    );
    const pass2 = signStreetPassToken(
      { artwork_id: ART_2_ID, slug: "cartaz-do-centro-def456", visitor_id: visitorUuid },
      HMAC_SECRET,
      day1.getTime()
    );

    // Gasta moeda 4 na obra 1 (artista yura)
    const t1 = await service.throwCoin({
      identifier: ART_1_ID,
      rawBody: { coinValue: 4 },
      visitorCookieValue: visitorCookie,
      streetPassToken: pass1,
      clientIp: "203.0.113.60",
      userAgent: "Chrome/131",
      now: day1,
    });
    expect(t1.result.moral).toBe(14);
    expect(t1.result.remainingCoins).toEqual([3, 2, 1]);

    // Tentar jogar 2ª moeda (3) na MESMA obra 1 falha com 409 ARTWORK_ALREADY_COINED
    await expect(
      service.throwCoin({
        identifier: ART_1_ID,
        rawBody: { coinValue: 3 },
        visitorCookieValue: visitorCookie,
        streetPassToken: pass1,
        clientIp: "203.0.113.60",
        userAgent: "Chrome/131",
        now: day1,
      })
    ).rejects.toMatchObject({ status: 409, code: "ARTWORK_ALREADY_COINED" });

    // Tentar reutilizar moeda 4 na obra 2 no MESMO dia (inclusive com novo cookie simulando aba anônima no mesmo IP+UA!) falha com 409 COIN_ALREADY_USED_TODAY
    const incognitoUuid = "bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb";
    const incognitoPass2 = signStreetPassToken(
      { artwork_id: ART_2_ID, slug: "cartaz-do-centro-def456", visitor_id: incognitoUuid },
      HMAC_SECRET,
      day1.getTime()
    );
    await expect(
      service.throwCoin({
        identifier: ART_2_ID,
        rawBody: { coinValue: 4 },
        visitorCookieValue: signVisitorIdCookie(incognitoUuid, HMAC_SECRET),
        streetPassToken: incognitoPass2,
        clientIp: "203.0.113.60",
        userAgent: "Chrome/131",
        now: day1,
      })
    ).rejects.toMatchObject({ status: 409, code: "COIN_ALREADY_USED_TODAY" });

    // Jogar moeda 3 em OUTRA obra do MESMO artista (yura) funciona!
    const t2 = await service.throwCoin({
      identifier: ART_2_ID,
      rawBody: { coinValue: 3 },
      visitorCookieValue: visitorCookie,
      streetPassToken: pass2,
      clientIp: "203.0.113.60",
      userAgent: "Chrome/131",
      now: day1,
    });
    expect(t2.result.moral).toBe(7);
    expect(t2.result.remainingCoins).toEqual([2, 1]);

    // Após meia-noite BRT (day2), a carteira zera e moeda 4 volta a ficar disponível na obra 3
    const pass3Day2 = signStreetPassToken(
      { artwork_id: ART_3_ID, slug: "estencil-da-barra-ghi789", visitor_id: visitorUuid },
      HMAC_SECRET,
      day2.getTime()
    );
    const t3 = await service.throwCoin({
      identifier: ART_3_ID,
      rawBody: { coinValue: 4 },
      visitorCookieValue: visitorCookie,
      streetPassToken: pass3Day2,
      clientIp: "203.0.113.60",
      userAgent: "Chrome/131",
      now: day2,
    });
    expect(t3.result.moral).toBe(4);
    expect(t3.result.dayBrt).toBe("2026-12-23");
    expect(t3.result.remainingCoins).toEqual([3, 2, 1]);
  });

  it("3. Concorrência nas moedas: Promise.all tentando gastar a mesma moeda 4 em obras diferentes aprova apenas 1", async () => {
    const { service, repository } = createCoinsHarness();
    const visitorUuid = "cccccccc-cccc-4ccc-8ccc-cccccccccccc";
    const visitorCookie = signVisitorIdCookie(visitorUuid, HMAC_SECRET);
    const now = new Date("2026-12-22T15:00:00-03:00");

    const pass1 = signStreetPassToken(
      { artwork_id: ART_1_ID, slug: "mural-da-lapa-abc123", visitor_id: visitorUuid },
      HMAC_SECRET,
      now.getTime()
    );
    const pass2 = signStreetPassToken(
      { artwork_id: ART_2_ID, slug: "cartaz-do-centro-def456", visitor_id: visitorUuid },
      HMAC_SECRET,
      now.getTime()
    );

    const outcomes = await Promise.allSettled([
      service.throwCoin({
        identifier: ART_1_ID,
        rawBody: { coinValue: 4 },
        visitorCookieValue: visitorCookie,
        streetPassToken: pass1,
        clientIp: "203.0.113.70",
        userAgent: "Safari/18",
        now,
      }),
      service.throwCoin({
        identifier: ART_2_ID,
        rawBody: { coinValue: 4 },
        visitorCookieValue: visitorCookie,
        streetPassToken: pass2,
        clientIp: "203.0.113.70",
        userAgent: "Safari/18",
        now,
      }),
    ]);

    const fulfilled = outcomes.filter((o) => o.status === "fulfilled");
    const rejected = outcomes.filter((o) => o.status === "rejected");
    expect(fulfilled).toHaveLength(1);
    expect(rejected).toHaveLength(1);
    expect((rejected[0] as PromiseRejectedResult).reason).toBeInstanceOf(
      CoinsServiceError
    );
    expect((rejected[0] as PromiseRejectedResult).reason).toMatchObject({
      status: 409,
      code: "COIN_ALREADY_USED_TODAY",
    });
    expect(repository.throws).toHaveLength(1);
  });

  it("4. Limite de 10 obras visíveis: 10ª passa, 11ª retorna 409, concorrência respeita teto sem órfãos no storage e remover 1 obra libera vaga limpando arquivos", async () => {
    const storage = new InMemoryCirculationStorage();
    const repository = new InMemoryCirculationRepository(storage);
    const service = new CirculationService({
      repository,
      storage,
      siteUrl: "https://iskra.art.br",
      networkSaltSecret: NET_SECRET,
      autoPublish: false, // Usa `iskra-media-private` para validar limpeza de órfãos no bucket privado também
    });

    const jpegBuf = await createSampleJpegBuffer();
    const createdIds: string[] = [];

    // Publica 9 obras sequencialmente
    for (let i = 1; i <= 9; i++) {
      const res = await submitValidArtwork({
        service,
        storage,
        vulgo: "Yura",
        pin: "778899",
        isNewParticipant: i === 1,
        title: `Obra de Rua ${i}`,
        jpegBuf,
        clientIp: `198.51.100.${i}`,
      });
      createdIds.push(res.artwork_id);
    }

    expect(storage.buckets["iskra-media-private"].size).toBe(9);
    expect(storage.buckets["iskra-media-quarantine"].size).toBe(0);

    // Prepara 2 sessões simultâneas disputando a 10ª vaga (concorrência)
    const authA = await service.authorizeUpload(
      {
        vulgo: "Yura",
        pin: "778899",
        is_new_participant: false,
        files: [
          {
            slot: "image",
            position: 0,
            mime_type: "image/jpeg",
            size_bytes: jpegBuf.byteLength,
            filename: "obra-10a.jpg",
          },
        ],
      },
      "198.51.100.10"
    );
    const authB = await service.authorizeUpload(
      {
        vulgo: "Yura",
        pin: "778899",
        is_new_participant: false,
        files: [
          {
            slot: "image",
            position: 0,
            mime_type: "image/jpeg",
            size_bytes: jpegBuf.byteLength,
            filename: "obra-10b.jpg",
          },
        ],
      },
      "198.51.100.11"
    );

    await storage.uploadBuffer(
      "iskra-media-quarantine",
      authA.uploads[0].quarantine_path,
      jpegBuf,
      "image/jpeg"
    );
    await storage.uploadBuffer(
      "iskra-media-quarantine",
      authB.uploads[0].quarantine_path,
      jpegBuf,
      "image/jpeg"
    );

    const raceResults = await Promise.allSettled([
      service.finalizeArtworkSubmission(
        {
          upload_session_id: authA.upload_session_id,
          vulgo: "Yura",
          pin: "778899",
          is_new_participant: false,
          neighborhood_id: SEED_NEIGHBORHOODS[0].id,
          title: "Obra Concorrente A",
          description: "Disputa da 10ª vaga.",
        },
        "198.51.100.10"
      ),
      service.finalizeArtworkSubmission(
        {
          upload_session_id: authB.upload_session_id,
          vulgo: "Yura",
          pin: "778899",
          is_new_participant: false,
          neighborhood_id: SEED_NEIGHBORHOODS[0].id,
          title: "Obra Concorrente B",
          description: "Disputa da 10ª vaga.",
        },
        "198.51.100.11"
      ),
    ]);

    const raceOk = raceResults.filter((r) => r.status === "fulfilled");
    const raceFail = raceResults.filter((r) => r.status === "rejected");
    expect(raceOk).toHaveLength(1);
    expect(raceFail).toHaveLength(1);
    expect((raceFail[0] as PromiseRejectedResult).reason).toMatchObject({
      status: 409,
      code: ARTIST_ARTWORK_LIMIT_REACHED_CODE,
    });

    // Zero arquivos órfãos! Exatamente 10 arquivos no bucket privado e 0 na quarentena
    expect(storage.buckets["iskra-media-private"].size).toBe(
      MAX_VISIBLE_ARTWORKS_PER_ARTIST
    );
    expect(storage.buckets["iskra-media-quarantine"].size).toBe(0);

    // 11ª tentativa via HTTP POST /api/uploads/authorize falha imediatamente (fail-fast 409)
    vi.spyOn(
      circulationServiceModule,
      "createProductionCirculationService"
    ).mockReturnValue(service);
    const { POST: postAuthorize } = await import(
      "@/app/api/uploads/authorize/route"
    );
    const eleventhRes = await postAuthorize(
      new Request("http://localhost:3000/api/uploads/authorize", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          "x-forwarded-for": "198.51.100.12",
        },
        body: JSON.stringify({
          vulgo: "Yura",
          pin: "778899",
          is_new_participant: false,
          files: [
            {
              slot: "image",
              position: 0,
              mime_type: "image/jpeg",
              size_bytes: jpegBuf.byteLength,
              filename: "obra-11.jpg",
            },
          ],
        }),
      })
    );
    expect(eleventhRes.status).toBe(409);
    const eleventhJson = await eleventhRes.json();
    expect(eleventhJson).toMatchObject({
      ok: false,
      code: ARTIST_ARTWORK_LIMIT_REACHED_CODE,
      error: ARTIST_ARTWORK_LIMIT_MESSAGE,
      limit: 10,
    });

    // Remover 1 obra via DELETE /api/artworks/[id] apaga fisicamente seus arquivos no Storage e libera vaga
    const { DELETE: deleteArtwork } = await import(
      "@/app/api/artworks/[id]/route"
    );
    const delRes = await deleteArtwork(
      new Request(`http://localhost:3000/api/artworks/${createdIds[0]}`, {
        method: "DELETE",
        headers: {
          "Content-Type": "application/json",
          "x-forwarded-for": "198.51.100.13",
        },
        body: JSON.stringify({ vulgo: "Yura", pin: "778899" }),
      }),
      { params: Promise.resolve({ id: createdIds[0] }) }
    );
    expect(delRes.status).toBe(200);
    const delJson = await delRes.json();
    expect(delJson).toMatchObject({
      ok: true,
      removed_files_count: 1,
      visible_artworks_count: 9,
      max_visible_artworks: 10,
    });
    expect(storage.buckets["iskra-media-private"].size).toBe(9);
    expect(revalidatePathMock).toHaveBeenCalledWith("/vulgo/yura");

    // Agora uma nova 10ª obra volta a ser aceita!
    const replacement = await submitValidArtwork({
      service,
      storage,
      vulgo: "Yura",
      pin: "778899",
      isNewParticipant: false,
      title: "Nova Obra Após Liberação",
      jpegBuf,
      clientIp: "198.51.100.14",
    });
    expect(replacement.artwork_id).toBeTruthy();
    expect(storage.buckets["iskra-media-private"].size).toBe(10);

    // Valida segurança da migration SQL 202612220001
    const sqlPath = path.resolve(
      import.meta.dirname,
      "../../../supabase/migrations/202612220001_iskra_v4_street_coins_and_artist_quota.sql"
    );
    const sql = fs.readFileSync(sqlPath, "utf8");
    expect(sql).toContain("CREATE TABLE IF NOT EXISTS public.street_coin_throws");
    expect(sql).toContain("CHECK (coin_value IN (1, 2, 3, 4))");
    expect(sql).toContain("ENABLE ROW LEVEL SECURITY");
    expect(sql).toContain("CREATE OR REPLACE FUNCTION public.throw_street_coin");
    expect(sql).toContain("pg_advisory_xact_lock");
    expect(sql).toContain("ARTIST_ARTWORK_LIMIT_REACHED");
    expect(sql).toContain("TO service_role;");
  });

  it("5. UI: StreetCoinsControl (bloqueado sem QR, 4 moedas, arremesso + pós-ato) e SendArtworkForm (cota X/10 obras visíveis)", async () => {
    // 5A. Bloqueado sem QR
    const { unmount } = render(
      <StreetCoinsControl
        artworkId={ART_1_ID}
        artworkSlug="mural-da-lapa-abc123"
        initialWallet={{
          dayBrt: "2026-12-22",
          availableCoins: [...STREET_COIN_VALUES],
          usedCoins: [],
          thrownOnArtwork: null,
          hasStreetPass: false,
          moral: 10,
        }}
      />
    );

    expect(screen.getByTestId("street-pass-locked-notice")).toHaveTextContent(
      STREET_PASS_LOCKED_NOTICE
    );
    for (const val of STREET_COIN_VALUES) {
      expect(
        screen.getByRole("button", { name: new RegExp(`Moeda \\+${val} bloqueada`) })
      ).toBeDisabled();
    }
    unmount();

    // 5B. Com passe de rua ativo -> seleciona +4 e clica em Jogar +4 -> pós-ato calmo
    vi.useFakeTimers();
    const fetchSpy = vi.spyOn(globalThis, "fetch").mockResolvedValueOnce(
      new Response(
        JSON.stringify({
          ok: true,
          artworkId: ART_1_ID,
          slug: "mural-da-lapa-abc123",
          coinValue: 4,
          moral: 14,
          remainingCoins: [3, 2, 1],
          usedCoins: [4],
          dayBrt: "2026-12-22",
        }),
        { status: 200, headers: { "Content-Type": "application/json" } }
      )
    );

    try {
      const { container } = render(
        <StreetCoinsControl
          artworkId={ART_1_ID}
          artworkSlug="mural-da-lapa-abc123"
          initialWallet={{
            dayBrt: "2026-12-22",
            availableCoins: [...STREET_COIN_VALUES],
            usedCoins: [],
            thrownOnArtwork: null,
            hasStreetPass: true,
            moral: 10,
          }}
        />
      );

      const coin4Btn = screen.getByRole("button", {
        name: /Selecionar moeda \+4/i,
      });
      fireEvent.click(coin4Btn);
      expect(coin4Btn).toHaveAttribute("aria-pressed", "true");

      const confirmBtn = screen.getByRole("button", { name: "Jogar +4" });
      fireEvent.click(confirmBtn);

      await act(async () => {
        await vi.advanceTimersByTimeAsync(400);
      });

      expect(fetchSpy).toHaveBeenCalledTimes(1);
      expect(fetchSpy.mock.calls[0]?.[0]).toBe(
        `/api/obras/${ART_1_ID}/coins`
      );
      expect(screen.getByTestId("artwork-moral-value")).toHaveTextContent("14");
      expect(screen.getByTestId("street-coin-thrown-notice")).toHaveTextContent(
        "Você jogou +4 nesta obra"
      );
      // Slot +4 agora vazio (spent)
      const spentSlot = container.querySelector('[data-coin-slot="4"]');
      expect(spentSlot).toHaveAttribute("data-coin-state", "spent");
    } finally {
      vi.useRealTimers();
    }

    // 5C. SendArtworkForm exibe indicador X/10 obras visíveis e trava envio em 10/10
    vi.restoreAllMocks();
    vi.spyOn(globalThis, "fetch").mockResolvedValueOnce(
      new Response(
        JSON.stringify({
          display_vulgo: "Yura",
          vulgo_slug: "yura",
          available: false,
          restricted: false,
          visible_artworks_count: 10,
          max_visible_artworks: 10,
          suggested_accent_color: "#ff4d2e",
        }),
        { status: 200, headers: { "Content-Type": "application/json" } }
      )
    );

    render(
      <SendArtworkForm
        neighborhoods={SEED_NEIGHBORHOODS}
        storageSource="supabase"
      />
    );

    const vulgoInput = screen.getByLabelText(/Seu vulgo artístico/i);
    fireEvent.change(vulgoInput, { target: { value: "Yura" } });
    fireEvent.click(screen.getByRole("button", { name: "Verificar" }));

    await waitFor(() =>
      expect(screen.getByTestId("artist-artwork-quota")).toHaveTextContent(
        "10/10 obras visíveis"
      )
    );
    expect(screen.getByRole("alert")).toHaveTextContent(
      ARTIST_ARTWORK_LIMIT_MESSAGE
    );
    expect(
      screen.getByRole("button", { name: /Limite de 10 obras visíveis atingido/i })
    ).toBeDisabled();
  });
});
