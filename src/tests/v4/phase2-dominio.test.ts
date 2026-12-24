import fs from "node:fs";
import path from "node:path";
import sharp from "sharp";
import { describe, expect, it } from "vitest";
import { HEAD as qrInteractionHead } from "@/app/api/qr/[code]/interaction/route";
import { getSaoPauloSeasonMonth } from "@/lib/dominio/season";
import { generateVisitorCookieValue } from "@/lib/dominio/session";
import {
  InMemoryCirculationRepository,
  InMemoryCirculationStorage,
} from "@/repositories/memory/in-memory-circulation.repository";
import { InMemoryDominioRepository } from "@/repositories/memory/in-memory-dominio.repository";
import { CirculationService } from "@/services/circulation.service";
import { DominioService } from "@/services/dominio.service";

const TEST_SESSION_SECRET = "iskra-v4-session-hmac-secret-test-64chars-0123456789abcdef";
const TEST_NETWORK_SECRET = "iskra-v4-network-salt-secret-test-64chars-0123456789abcdef";

let sampleImageSeed = 0;

async function createSampleImage() {
  sampleImageSeed += 1;
  const r = (sampleImageSeed * 53) % 256;
  const g = (sampleImageSeed * 97) % 256;
  const b = (sampleImageSeed * 151) % 256;
  return sharp({
    create: { width: 32, height: 32, channels: 3, background: { r, g, b } },
  })
    .jpeg()
    .toBuffer();
}

async function createPhase2Harness(maxForcePerArtworkPerMonth = 50) {
  const storage = new InMemoryCirculationStorage();
  const coreRepo = new InMemoryCirculationRepository(storage, "https://iskra.art.br");
  const dominioRepo = new InMemoryDominioRepository(coreRepo);

  const circulationService = new CirculationService({
    repository: coreRepo,
    storage,
    siteUrl: "https://iskra.art.br",
    networkSaltSecret: TEST_NETWORK_SECRET,
    autoPublish: true,
  });

  const dominioService = new DominioService({
    repository: dominioRepo,
    sessionHmacSecret: TEST_SESSION_SECRET,
    networkSaltSecret: TEST_NETWORK_SECRET,
    maxForcePerArtworkPerMonth,
    geolocationMaxAccuracyMeters: 500,
    source: "preview",
  });

  const publishArtwork = async (params: {
    vulgo: string;
    pin: string;
    isNew: boolean;
    neighborhoodId?: string;
    title: string;
    autoPublish?: boolean;
  }) => {
    const img = await createSampleImage();
    const auth = await circulationService.authorizeUpload(
      {
        vulgo: params.vulgo,
        pin: params.pin,
        is_new_participant: params.isNew,
        files: [{ slot: "image", position: 0, mime_type: "image/jpeg", size_bytes: img.length }],
      },
      "203.0.113.1"
    );
    await storage.uploadBuffer(
      "iskra-media-quarantine",
      auth.uploads[0].quarantine_path,
      img,
      "image/jpeg"
    );
    return circulationService.finalizeArtworkSubmission(
      {
        upload_session_id: auth.upload_session_id,
        vulgo: params.vulgo,
        pin: params.pin,
        is_new_participant: params.isNew,
        neighborhood_id: params.neighborhoodId ?? "nb-sp-sao-paulo-centro",
        title: params.title,
        description: "Obra de teste Fase 2",
      },
      "203.0.113.1",
      params.autoPublish ?? true
    );
  };

  return { storage, coreRepo, dominioRepo, circulationService, dominioService, publishArtwork };
}

function humanHeaders(ua = "Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X)"): Headers {
  return new Headers({ "user-agent": ua });
}

describe("ISKRA v4.6 — Fase 2: Testes Obrigatórios 1 a 31 (QR, GPS Opcional, DOMÍNIO, Concorrência e Segurança)", () => {
  it("1, 2, 3, 4 e 5. Influência geral, força territorial GPS, recusa/imprecisão, não-persistência de coordenadas e sem atribuição por aproximação", async () => {
    const { dominioRepo, dominioService, publishArtwork } = await createPhase2Harness();
    const art = await publishArtwork({
      vulgo: "Sombra",
      pin: "Pin12345",
      isNew: true,
      neighborhoodId: "nb-rj-rio-de-janeiro-lapa", // Origem RJ
      title: "Obra Circulante",
    });

    // 1 e 2: GPS válido dentro do bairro Centro de São Paulo (-23.550, -46.635) -> +1 geral e +1 DOMÍNIO em SP/Centro (NÃO na origem RJ)
    const v1 = generateVisitorCookieValue();
    const resGps = await dominioService.processQrInteraction({
      qrCode: art.qr_code,
      method: "POST",
      headers: humanHeaders(),
      clientIp: "198.51.100.1",
      visitorCookieValue: v1,
      rawBody: { mode: "with_location", latitude: -23.55, longitude: -46.635, accuracy_meters: 35 },
      now: new Date("2026-12-20T15:00:00Z"),
    });
    expect(resGps.counted_for_general_influence).toBe(true);
    expect(resGps.counted_for_dominio).toBe(true);
    expect(resGps.location_scope).toBe("neighborhood");

    // 3A: GPS negado -> +1 influência geral, 0 DOMÍNIO, sem atribuir ao bairro de origem
    const v2 = generateVisitorCookieValue();
    const resDenied = await dominioService.processQrInteraction({
      qrCode: art.qr_code,
      method: "POST",
      headers: humanHeaders(),
      clientIp: "198.51.100.2",
      visitorCookieValue: v2,
      rawBody: { mode: "without_location", reason: "denied" },
      now: new Date("2026-12-20T15:01:00Z"),
    });
    expect(resDenied.counted_for_general_influence).toBe(true);
    expect(resDenied.counted_for_dominio).toBe(false);
    expect(resDenied.location_scope).toBe("general");

    // 3B: GPS impreciso (> 500m) -> +1 influência geral, 0 DOMÍNIO
    const v3 = generateVisitorCookieValue();
    const resInaccurate = await dominioService.processQrInteraction({
      qrCode: art.qr_code,
      method: "POST",
      headers: humanHeaders(),
      clientIp: "198.51.100.3",
      visitorCookieValue: v3,
      rawBody: { mode: "with_location", latitude: -23.55, longitude: -46.635, accuracy_meters: 1200 },
      now: new Date("2026-12-20T15:02:00Z"),
    });
    expect(resInaccurate.counted_for_general_influence).toBe(true);
    expect(resInaccurate.counted_for_dominio).toBe(false);
    expect(resInaccurate.location_scope).toBe("general");

    // 5: Coordenadas fora de qualquer geometria conhecida (oceano Atlântico) -> NÃO atribuir por aproximação
    const v4 = generateVisitorCookieValue();
    const resOcean = await dominioService.processQrInteraction({
      qrCode: art.qr_code,
      method: "POST",
      headers: humanHeaders(),
      clientIp: "198.51.100.4",
      visitorCookieValue: v4,
      rawBody: { mode: "with_location", latitude: -25.0, longitude: -30.0, accuracy_meters: 20 },
      now: new Date("2026-12-20T15:03:00Z"),
    });
    expect(resOcean.counted_for_general_influence).toBe(true);
    expect(resOcean.counted_for_dominio).toBe(false);
    expect(resOcean.location_scope).toBe("general");

    // 4: Nenhuma coordenada latitude/longitude foi persistida em qr_scans
    for (const scan of dominioRepo.scans) {
      expect("latitude" in scan).toBe(false);
      expect("longitude" in scan).toBe(false);
      if (scan.location_scope === "general") {
        expect(scan.detected_neighborhood_id).toBeNull();
        expect(scan.detected_city_slug).toBeNull();
        expect(scan.detected_state_code).toBeNull();
      }
    }

    // Sem soma dupla: total geral = 4 (1 territorial + 3 não localizadas)
    const overview = await dominioService.getDominioOverview({ month: "2026-12", scope: "br" });
    expect(overview.influence_summary.total_general_influence).toBe(4);
    expect(overview.influence_summary.territorial_influence).toBe(1);
    expect(overview.influence_summary.non_localized_general_influence).toBe(3);
  });

  it("6, 7 e 8. Deduplicação móvel 24h (inclusive cruzando meia-noite e troca sem/com GPS) e novo scan após 24h", async () => {
    const { dominioService, publishArtwork } = await createPhase2Harness();
    const art = await publishArtwork({ vulgo: "Kroma", pin: "Krom4123", isNew: true, title: "Mural Vivo" });
    const visitor = generateVisitorCookieValue();

    // 23:30 America/Sao_Paulo = 02:30 UTC do dia seguinte (mas vamos usar 2026-12-20T02:30Z = 23:30 SP do dia 19)
    const t1 = new Date("2026-12-20T02:30:00Z"); // 23:30 SP (19/12)
    const r1 = await dominioService.processQrInteraction({
      qrCode: art.qr_code,
      method: "POST",
      headers: humanHeaders(),
      clientIp: "198.51.100.10",
      visitorCookieValue: visitor,
      rawBody: { mode: "without_location", reason: "not_requested" },
      now: t1,
    });
    expect(r1.counted_for_general_influence).toBe(true);

    // 8: 1 hora depois, já após a meia-noite em SP (00:30 SP de 20/12), mesmo tentando com GPS -> duplicata 24h!
    const t2 = new Date("2026-12-20T03:30:00Z");
    const r2 = await dominioService.processQrInteraction({
      qrCode: art.qr_code,
      method: "POST",
      headers: humanHeaders(),
      clientIp: "198.51.100.10",
      visitorCookieValue: visitor,
      rawBody: { mode: "with_location", latitude: -23.55, longitude: -46.635, accuracy_meters: 20 },
      now: t2,
    });
    expect(r2.operation_status).toBe("duplicate");
    expect(r2.counted_for_general_influence).toBe(false);
    expect(r2.counted_for_dominio).toBe(false);

    // 7: 24h e 1 minuto depois -> novo scan válido contabiliza!
    const t3 = new Date(t1.getTime() + 24 * 60 * 60 * 1000 + 60_000);
    const r3 = await dominioService.processQrInteraction({
      qrCode: art.qr_code,
      method: "POST",
      headers: humanHeaders(),
      clientIp: "198.51.100.10",
      visitorCookieValue: visitor,
      rawBody: { mode: "with_location", latitude: -23.55, longitude: -46.635, accuracy_meters: 20 },
      now: t3,
    });
    expect(r3.operation_status).toBe("counted");
    expect(r3.counted_for_dominio).toBe(true);
  });

  it("9 e 10. Teto mensal por obra e concorrência simultânea no limite exato", async () => {
    const { dominioService, publishArtwork } = await createPhase2Harness(5);
    const art = await publishArtwork({ vulgo: "Pulso", pin: "Puls0999", isNew: true, title: "Teto 5" });

    // 10 visitantes simultâneos tentando pontuar quando o teto é 5
    const concurrentResults = await Promise.all(
      Array.from({ length: 10 }, (_, idx) =>
        dominioService.processQrInteraction({
          qrCode: art.qr_code,
          method: "POST",
          headers: humanHeaders(),
          clientIp: `198.51.100.${50 + idx}`,
          visitorCookieValue: generateVisitorCookieValue(),
          rawBody: { mode: "with_location", latitude: -23.55, longitude: -46.635, accuracy_meters: 30 },
          now: new Date("2026-12-20T16:00:00Z"),
        })
      )
    );

    const counted = concurrentResults.filter((r) => r.counted_for_general_influence);
    const capped = concurrentResults.filter((r) => r.rejection_reason === "artwork_cap_reached");
    expect(counted).toHaveLength(5);
    expect(capped).toHaveLength(5);
  });

  it("11, 12, 13, 14, 15, 16 e 17. Código inválido, obra pending/hidden/deleted, HEAD, prefetch e bots conhecidos nunca pontuam", async () => {
    const { coreRepo, dominioService, publishArtwork } = await createPhase2Harness();
    const publishedArt = await publishArtwork({ vulgo: "Vulto", pin: "Vult0123", isNew: true, title: "Publicada" });
    const pendingArt = await publishArtwork({
      vulgo: "Vulto",
      pin: "Vult0123",
      isNew: false,
      title: "Pendente",
      autoPublish: false,
    });

    // 11: Código inexistente
    const notFound = await dominioService.processQrInteraction({
      qrCode: "Z9y8X7w6V5u4",
      method: "POST",
      headers: humanHeaders(),
      clientIp: "198.51.100.1",
      visitorCookieValue: generateVisitorCookieValue(),
      rawBody: { mode: "without_location", reason: "not_requested" },
    });
    expect(notFound.operation_status).toBe("not_found");

    // 12: Obra pending
    const rPending = await dominioService.processQrInteraction({
      qrCode: pendingArt.qr_code,
      method: "POST",
      headers: humanHeaders(),
      clientIp: "198.51.100.1",
      visitorCookieValue: generateVisitorCookieValue(),
      rawBody: { mode: "without_location", reason: "not_requested" },
    });
    expect(rPending.operation_status).toBe("artwork_unavailable");
    expect(rPending.counted_for_general_influence).toBe(false);

    // 13 e 14: Obra hidden e deleted
    const rec = coreRepo.artworks.get(publishedArt.artwork_id)!;
    coreRepo.artworks.set(publishedArt.artwork_id, { ...rec, status: "hidden" });
    const rHidden = await dominioService.processQrInteraction({
      qrCode: publishedArt.qr_code,
      method: "POST",
      headers: humanHeaders(),
      clientIp: "198.51.100.2",
      visitorCookieValue: generateVisitorCookieValue(),
      rawBody: { mode: "without_location", reason: "not_requested" },
    });
    expect(rHidden.counted_for_general_influence).toBe(false);

    coreRepo.artworks.set(publishedArt.artwork_id, { ...rec, status: "deleted" });
    const rDeleted = await dominioService.processQrInteraction({
      qrCode: publishedArt.qr_code,
      method: "POST",
      headers: humanHeaders(),
      clientIp: "198.51.100.3",
      visitorCookieValue: generateVisitorCookieValue(),
      rawBody: { mode: "without_location", reason: "not_requested" },
    });
    expect(rDeleted.counted_for_general_influence).toBe(false);

    // Restaura para published para testar HEAD, Prefetch e Bots
    coreRepo.artworks.set(publishedArt.artwork_id, { ...rec, status: "published" });

    // 15: HEAD explícito (Route Handler e Serviço)
    const headResp = await qrInteractionHead();
    expect(headResp.status).toBe(204);
    const rHead = await dominioService.processQrInteraction({
      qrCode: publishedArt.qr_code,
      method: "HEAD",
      headers: humanHeaders(),
      clientIp: "198.51.100.4",
      visitorCookieValue: generateVisitorCookieValue(),
      rawBody: {},
    });
    expect(rHead.counted_for_general_influence).toBe(false);
    expect(rHead.rejection_reason).toBe("head_request");

    // 16: Prefetch
    const rPrefetch = await dominioService.processQrInteraction({
      qrCode: publishedArt.qr_code,
      method: "POST",
      headers: new Headers({ "user-agent": "Mozilla/5.0", "sec-purpose": "prefetch" }),
      clientIp: "198.51.100.5",
      visitorCookieValue: generateVisitorCookieValue(),
      rawBody: { mode: "without_location", reason: "not_requested" },
    });
    expect(rPrefetch.counted_for_general_influence).toBe(false);
    expect(rPrefetch.rejection_reason).toBe("prefetch_or_preview");

    // 17: Bot conhecido (WhatsApp, Telegram, Googlebot)
    for (const botUa of ["WhatsApp/2.24", "TelegramBot (like TwitterBot)", "Googlebot/2.1"]) {
      const rBot = await dominioService.processQrInteraction({
        qrCode: publishedArt.qr_code,
        method: "POST",
        headers: new Headers({ "user-agent": botUa }),
        clientIp: "198.51.100.6",
        visitorCookieValue: generateVisitorCookieValue(),
        rawBody: { mode: "without_location", reason: "not_requested" },
      });
      expect(rBot.counted_for_general_influence).toBe(false);
      expect(rBot.rejection_reason).toBe("known_bot");
    }
  });

  it("18, 19, 20, 21, 22 e 28. Congelamento histórico, mudança de bairro/participante, participante restrito, bairro inativo e concorrência admin", async () => {
    const { coreRepo, dominioRepo, dominioService, publishArtwork } = await createPhase2Harness();
    const art1 = await publishArtwork({
      vulgo: "Bruma",
      pin: "Brum4123",
      isNew: true,
      neighborhoodId: "nb-sp-sao-paulo-centro",
      title: "Registro 1",
    });
    const art2 = await publishArtwork({
      vulgo: "Faixa",
      pin: "Faix4123",
      isNew: true,
      neighborhoodId: "nb-sp-sao-paulo-pinheiros",
      title: "Registro 2",
    });

    const participantBrumaId = coreRepo.artworks.get(art1.artwork_id)!.participant_id;
    const participantFaixaId = coreRepo.artworks.get(art2.artwork_id)!.participant_id;

    // Gera 1 scan válido para Bruma em SP/Centro
    await dominioService.processQrInteraction({
      qrCode: art1.qr_code,
      method: "POST",
      headers: humanHeaders(),
      clientIp: "198.51.100.20",
      visitorCookieValue: generateVisitorCookieValue(),
      rawBody: { mode: "with_location", latitude: -23.55, longitude: -46.635, accuracy_meters: 25 },
      now: new Date("2026-12-20T14:00:00Z"),
    });

    const firstScan = dominioRepo.scans[0];
    expect(firstScan.participant_id).toBe(participantBrumaId);
    expect(firstScan.origin_neighborhood_id).toBe("nb-sp-sao-paulo-centro");

    // 18, 19, 20 e 28: Alteração administrativa concorrente (troca bairro e participante da obra) + scan simultâneo
    await Promise.all([
      dominioRepo.adminUpdateArtworkWithLock(art1.artwork_id, {
        neighborhood_id: "nb-rj-rio-de-janeiro-lapa",
        participant_id: participantFaixaId,
      }),
      dominioService.processQrInteraction({
        qrCode: art1.qr_code,
        method: "POST",
        headers: humanHeaders(),
        clientIp: "198.51.100.21",
        visitorCookieValue: generateVisitorCookieValue(),
        rawBody: { mode: "with_location", latitude: -23.55, longitude: -46.635, accuracy_meters: 25 },
        now: new Date("2026-12-20T14:05:00Z"),
      }),
    ]);

    // O 1º scan permanece congelado com Bruma e origem SP/Centro!
    expect(dominioRepo.scans[0].participant_id).toBe(participantBrumaId);
    expect(dominioRepo.scans[0].origin_neighborhood_id).toBe("nb-sp-sao-paulo-centro");
    // O 2º scan é íntegro (ou Bruma+SP ou Faixa+RJ, jamais híbrido inconsistente)
    const secondScan = dominioRepo.scans[1];
    expect(
      (secondScan.participant_id === participantBrumaId &&
        secondScan.origin_neighborhood_id === "nb-sp-sao-paulo-centro") ||
        (secondScan.participant_id === participantFaixaId &&
          secondScan.origin_neighborhood_id === "nb-rj-rio-de-janeiro-lapa")
    ).toBe(true);

    // Tentativa de alterar state_code/city_slug de bairro com scans históricos é bloqueada
    expect(() =>
      dominioRepo.updateNeighborhoodGeography("nb-sp-sao-paulo-centro", { state_code: "RJ" })
    ).toThrow(/immutable/);

    // 21: Participante restrito não gera novos pontos, mas preserva histórico
    const pFaixa = coreRepo.participants.get(participantFaixaId)!;
    coreRepo.participants.set(participantFaixaId, { ...pFaixa, status: "restricted" });
    const rRestricted = await dominioService.processQrInteraction({
      qrCode: art2.qr_code,
      method: "POST",
      headers: humanHeaders(),
      clientIp: "198.51.100.22",
      visitorCookieValue: generateVisitorCookieValue(),
      rawBody: { mode: "without_location", reason: "not_requested" },
    });
    expect(rRestricted.counted_for_general_influence).toBe(false);
    expect(rRestricted.rejection_reason).toBe("participant_restricted");

    // 22: Bairro inativo não gera novos pontos, mas preserva histórico
    coreRepo.participants.set(participantFaixaId, { ...pFaixa, status: "active" });
    dominioRepo.updateNeighborhoodGeography("nb-sp-sao-paulo-pinheiros", { active: false });
    const rInactiveNb = await dominioService.processQrInteraction({
      qrCode: art2.qr_code,
      method: "POST",
      headers: humanHeaders(),
      clientIp: "198.51.100.23",
      visitorCookieValue: generateVisitorCookieValue(),
      rawBody: { mode: "without_location", reason: "not_requested" },
    });
    expect(rInactiveNb.counted_for_general_influence).toBe(false);
    expect(rInactiveNb.rejection_reason).toBe("origin_neighborhood_inactive");
  });

  it("23, 24, 25, 29 e 30. Desempates determinísticos (obras distintas, timestamp e participant_id), virada de mês SP, % domínio, capilaridade e Névoa de Guerra sem session_hash", async () => {
    const { coreRepo, dominioRepo, dominioService, publishArtwork } = await createPhase2Harness();

    // 25: Virada de mês em America/Sao_Paulo (2026-12-31 23:30 SP = 2027-01-01 02:30 UTC -> ainda 2026-12!)
    expect(getSaoPauloSeasonMonth(new Date("2027-01-01T02:30:00Z"))).toBe("2026-12");
    expect(getSaoPauloSeasonMonth(new Date("2027-01-01T03:05:00Z"))).toBe("2027-01");

    // Participante A (2 obras distintas), Participante B (1 obra, timestamp mais cedo), Participante C (1 obra, timestamp idêntico a B)
    const a1 = await publishArtwork({ vulgo: "Alpha", pin: "Alph4123", isNew: true, title: "A1" });
    const a2 = await publishArtwork({ vulgo: "Alpha", pin: "Alph4123", isNew: false, title: "A2" });
    const b1 = await publishArtwork({ vulgo: "Beta", pin: "Bet41234", isNew: true, title: "B1" });
    const c1 = await publishArtwork({ vulgo: "Gamma", pin: "Gamm4123", isNew: true, title: "C1" });

    const visitorCookie = generateVisitorCookieValue();

    // Alpha: 2 pontos em 2 obras distintas (Centro e Barra Funda em SP) -> capilaridade municipal = 2!
    await dominioService.processQrInteraction({
      qrCode: a1.qr_code,
      method: "POST",
      headers: humanHeaders(),
      clientIp: "198.51.100.70",
      visitorCookieValue: visitorCookie,
      rawBody: { mode: "with_location", latitude: -23.55, longitude: -46.635, accuracy_meters: 20 }, // SP/Centro
      now: new Date("2026-12-20T15:00:00Z"),
    });
    await dominioService.processQrInteraction({
      qrCode: a2.qr_code,
      method: "POST",
      headers: humanHeaders(),
      clientIp: "198.51.100.71",
      visitorCookieValue: visitorCookie,
      rawBody: { mode: "with_location", latitude: -23.525, longitude: -46.665, accuracy_meters: 20 }, // SP/Barra Funda
      now: new Date("2026-12-20T15:10:00Z"),
    });

    // Beta e Gamma: ambos 2 pontos em 1 obra no mesmíssimo timestamp (2026-12-20T15:05:00Z)
    const sameTs = new Date("2026-12-20T15:05:00Z");
    for (const art of [b1, c1]) {
      for (let k = 0; k < 2; k++) {
        await dominioService.processQrInteraction({
          qrCode: art.qr_code,
          method: "POST",
          headers: humanHeaders(),
          clientIp: `198.51.100.${80 + k}`,
          visitorCookieValue: generateVisitorCookieValue(),
          rawBody: { mode: "with_location", latitude: -23.55, longitude: -46.635, accuracy_meters: 20 },
          now: sameTs,
        });
      }
    }

    // 23 e 24: Todos têm 2 pontos em SP/sao-paulo.
    // 2º critério: Alpha vence por ter 2 obras distintas;
    // 3º critério: vamos adicionar Delta com 1 obra e 2 pontos atingidos ANTES (15:02Z < 15:05Z) -> Delta vence Beta e Gamma!
    const d1 = await publishArtwork({ vulgo: "Delta", pin: "Delt4123", isNew: true, title: "D1" });
    for (let k = 0; k < 2; k++) {
      await dominioService.processQrInteraction({
        qrCode: d1.qr_code,
        method: "POST",
        headers: humanHeaders(),
        clientIp: `198.51.100.${90 + k}`,
        visitorCookieValue: generateVisitorCookieValue(),
        rawBody: { mode: "with_location", latitude: -23.55, longitude: -46.635, accuracy_meters: 20 },
        now: new Date("2026-12-20T15:02:00Z"),
      });
    }

    const cityOverview = await dominioService.getDominioOverview({
      month: "2026-12",
      scope: "city",
      state: "SP",
      city: "sao-paulo",
    });

    expect(cityOverview.rankings).toHaveLength(4);
    expect(cityOverview.rankings[0].vulgo).toBe("Alpha");
    expect(cityOverview.rankings[0].distinct_artworks).toBe(2);
    expect(cityOverview.rankings[0].capillarity).toBe(2);
    expect(cityOverview.rankings[0].dominance_pct).toBeCloseTo(25.0, 1);

    // 3º critério (menor MAX(created_at)): Delta (15:02Z) fica em 2º lugar, acima de Beta e Gamma (15:05Z)
    expect(cityOverview.rankings[1].vulgo).toBe("Delta");

    // 4º critério (timestamp idêntico 15:05Z): vence menor participant_id entre Beta e Gamma
    const pBetaId = coreRepo.artworks.get(b1.artwork_id)!.participant_id;
    const pGammaId = coreRepo.artworks.get(c1.artwork_id)!.participant_id;
    const expectedThird = pBetaId.localeCompare(pGammaId) < 0 ? pBetaId : pGammaId;
    expect(cityOverview.rankings[2].participant_id).toBe(expectedThird);

    // 30: Névoa de Guerra (/api/dominio/me) retorna apenas IDs públicos desbloqueados e NUNCA session_hash
    const passport = await dominioService.getVisitorPassport({
      visitorCookieValue: visitorCookie,
      month: "2026-12",
    });
    expect(passport.unlocked_state_codes).toEqual(["SP"]);
    expect(passport.unlocked_neighborhood_ids).toEqual([
      "nb-sp-sao-paulo-barra-funda",
      "nb-sp-sao-paulo-centro",
    ]);
    const serialized = JSON.stringify(passport);
    expect(serialized).not.toContain("session_hash");
    expect(serialized).not.toContain(visitorCookie);
    expect(dominioRepo.scans.some((s) => s.session_hash === visitorCookie)).toBe(false);
  });

  it("26 e 27. Proteção contra PIN brute force, rate limit no QR, permissões reais da RPC register_qr_scan e schema PostGIS `extensions`", async () => {
    const { circulationService, dominioService, publishArtwork } = await createPhase2Harness();
    const art = await publishArtwork({
      vulgo: "Sentinela",
      pin: "Sent9876",
      isNew: true,
      title: "Escudo",
    });

    // 26A: Brute force de PIN é bloqueado progressivamente com 429
    const sampleImg = await createSampleImage();
    let blockedStatus = 0;
    for (let attempt = 0; attempt < 6; attempt++) {
      try {
        await circulationService.authorizeUpload(
          {
            vulgo: "Sentinela",
            pin: "Wrong999",
            is_new_participant: false,
            files: [
              {
                slot: "image",
                position: 0,
                mime_type: "image/jpeg",
                size_bytes: sampleImg.length,
              },
            ],
          },
          "198.51.100.200"
        );
      } catch (err) {
        if (err && typeof err === "object" && "status" in err) {
          blockedStatus = Number((err as { status: number }).status);
          if (blockedStatus === 429) break;
        }
      }
    }
    expect(blockedStatus).toBe(429);

    // 26B: Rate limit em QR interaction bloqueia excesso da mesma rede sem pontuar
    let rateLimitedResult = null;
    for (let i = 0; i < 95; i++) {
      const res = await dominioService.processQrInteraction({
        qrCode: art.qr_code,
        method: "POST",
        headers: humanHeaders(),
        clientIp: "198.51.100.250",
        visitorCookieValue: generateVisitorCookieValue(),
        rawBody: { mode: "without_location", reason: "not_requested" },
      });
      if (res.rejection_reason === "rate_limited") {
        rateLimitedResult = res;
        break;
      }
    }
    expect(rateLimitedResult).not.toBeNull();
    expect(rateLimitedResult?.counted_for_general_influence).toBe(false);

    // 27: Permissões SQL reais (SECURITY DEFINER, search_path vazio, REVOKE PUBLIC/anon/authenticated, GRANT service_role)
    const migrationPath = path.resolve(
      import.meta.dirname,
      "../../../supabase/migrations/202612200003_iskra_v4_phase2_dominio_postgis.sql"
    );
    const sql = fs.readFileSync(migrationPath, "utf8");

    expect(sql).toContain("extensions.geometry(MultiPolygon, 4326)");
    expect(sql).toContain("extensions.ST_Contains(tb.geom, v_point)");
    expect(sql).toContain("USING GIST (geom)");
    expect(sql).toContain("CREATE OR REPLACE FUNCTION public.register_qr_scan(");
    expect(sql).toContain("SECURITY DEFINER");
    expect(sql).toContain("SET search_path = ''");
    expect(sql).toContain("FOR UPDATE;");
    expect(sql).toContain("REVOKE ALL ON FUNCTION public.register_qr_scan(");
    expect(sql).toContain("FROM PUBLIC, anon, authenticated;");
    expect(sql).toContain("GRANT EXECUTE ON FUNCTION public.register_qr_scan(");
    expect(sql).toContain("TO service_role;");
    // Jamais colunas de lat/lng em qr_scans
    const qrScansBlock = sql.slice(
      sql.indexOf("CREATE TABLE public.qr_scans"),
      sql.indexOf("CREATE INDEX idx_qr_scans_dedup_24h")
    );
    expect(qrScansBlock.toLowerCase()).not.toContain("latitude");
    expect(qrScansBlock.toLowerCase()).not.toContain("longitude");

    // Garante que /q/[code] usa page.tsx (fluxo 2 etapas) e não tem conflito com route.ts
    const qDir = path.resolve(import.meta.dirname, "../../app/q/[code]");
    expect(fs.existsSync(path.join(qDir, "page.tsx"))).toBe(true);
    expect(fs.existsSync(path.join(qDir, "route.ts"))).toBe(false);
  });
});
