import fs from "node:fs";
import path from "node:path";
import * as React from "react";
import { fireEvent, render, screen, waitFor } from "@testing-library/react";
import sharp from "sharp";
import { afterEach, describe, expect, it, vi } from "vitest";
import { ArtworkDetailView } from "@/components/circulation/ArtworkDetailView";
import { CollectionClient } from "@/components/moral/CollectionClient";
import {
  formatArtworkLocation,
  isGenericMunicipalNeighborhood,
} from "@/lib/circulation/location-format";
import {
  computeMoralBreakdown,
  computeTriangularMilestone,
  reconcileMoralFromLedger,
} from "@/lib/moral/calculator";
import { generateVisitorCookieValue } from "@/lib/dominio/session";
import {
  InMemoryCirculationRepository,
  InMemoryCirculationStorage,
  PREVIEW_PUBLIC_ARTWORKS,
} from "@/repositories/memory/in-memory-circulation.repository";
import { InMemoryDominioRepository } from "@/repositories/memory/in-memory-dominio.repository";
import { InMemoryMoralRepository } from "@/repositories/memory/in-memory-moral.repository";
import { CirculationService } from "@/services/circulation.service";
import { DominioService } from "@/services/dominio.service";
import * as moralServiceModule from "@/services/moral.service";
import { MoralService } from "@/services/moral.service";

const TEST_SESSION_SECRET =
  "iskra-v46-phase3-session-hmac-secret-test-64chars-0123456789abc";
const TEST_NETWORK_SECRET =
  "iskra-v46-phase3-network-salt-secret-test-64chars-0123456789abc";
const TEST_SP_LOCATION = {
  latitude: -23.548,
  longitude: -46.638,
  accuracy_meters: 20,
} as const;

let imgSeed = 0;

async function createUniqueJpeg(): Promise<Buffer> {
  imgSeed += 1;
  return sharp({
    create: {
      width: 32,
      height: 32,
      channels: 3,
      background: {
        r: (imgSeed * 41) % 256,
        g: (imgSeed * 83) % 256,
        b: (imgSeed * 127) % 256,
      },
    },
  })
    .jpeg()
    .toBuffer();
}

function humanHeaders(
  ua = "Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X)"
): Headers {
  return new Headers({ "user-agent": ua });
}

async function createPhase3Harness(options?: {
  maxNewPinsPerDay?: number;
  maxArtworksPerDay?: number;
}) {
  const storage = new InMemoryCirculationStorage();
  const coreRepo = new InMemoryCirculationRepository(
    storage,
    "https://iskra.art.br"
  );
  const dominioRepo = new InMemoryDominioRepository(coreRepo);
  const moralRepo = new InMemoryMoralRepository(coreRepo);

  const circulationService = new CirculationService({
    repository: coreRepo,
    storage,
    siteUrl: "https://iskra.art.br",
    networkSaltSecret: TEST_NETWORK_SECRET,
    autoPublish: true,
    maxArtworksPerDay: options?.maxArtworksPerDay ?? 5,
  });

  const dominioService = new DominioService({
    repository: dominioRepo,
    sessionHmacSecret: TEST_SESSION_SECRET,
    networkSaltSecret: TEST_NETWORK_SECRET,
    maxForcePerArtworkPerMonth: 50,
    geolocationMaxAccuracyMeters: 500,
    source: "preview",
  });

  const moralService = new MoralService({
    repository: moralRepo,
    sessionHmacSecret: TEST_SESSION_SECRET,
    networkSaltSecret: TEST_NETWORK_SECRET,
    maxNewPinsPerParticipantPerDay: options?.maxNewPinsPerDay ?? 30,
  });

  const publishArtwork = async (params: {
    vulgo: string;
    pin: string;
    isNew: boolean;
    title: string;
    autoPublish?: boolean;
    materials?: string;
    technicalSheet?: Record<string, string>;
    customImage?: Buffer;
  }) => {
    const img = params.customImage ?? (await createUniqueJpeg());
    const auth = await circulationService.authorizeUpload(
      {
        vulgo: params.vulgo,
        pin: params.pin,
        is_new_participant: params.isNew,
        files: [
          {
            slot: "image",
            position: 0,
            mime_type: "image/jpeg",
            size_bytes: img.length,
          },
        ],
      },
      "203.0.113.10"
    );
    await storage.uploadBuffer(
      "iskra-media-quarantine",
      auth.uploads[0].quarantine_path,
      img,
      "image/jpeg"
    );
    const created = await circulationService.finalizeArtworkSubmission(
      {
        upload_session_id: auth.upload_session_id,
        vulgo: params.vulgo,
        pin: params.pin,
        is_new_participant: params.isNew,
        neighborhood_id: "nb-sp-sao-paulo-centro",
        title: params.title,
        description: `Descrição editorial de ${params.title}`,
        materials: params.materials,
        technical_sheet: params.technicalSheet,
      },
      "203.0.113.10",
      params.autoPublish ?? true
    );
    moralRepo.syncProductionEventsFromCore();
    return created;
  };

  return {
    storage,
    coreRepo,
    dominioRepo,
    moralRepo,
    circulationService,
    dominioService,
    moralService,
    publishArtwork,
  };
}

describe("ISKRA v4.6 — Fase 3: Testes Obrigatórios 1 a 21 (Alfinetes, Coleção e Moral)", () => {
  afterEach(() => {
    vi.restoreAllMocks();
  });

  it("1, 2, 3 e 4. Visibilidade condicional por obra no servidor (visitante, participante que alfinetou, histórico após retirada e isolamento entre obras)", async () => {
    const { moralService, publishArtwork } = await createPhase3Harness();

    const obraA = await publishArtwork({
      vulgo: "AutorA",
      pin: "Aut0r111",
      isNew: true,
      title: "Obra A",
    });
    const obraB = await publishArtwork({
      vulgo: "AutorA",
      pin: "Aut0r111",
      isNew: false,
      title: "Obra B",
    });

    // Cria dois outros participantes (Alice e Bruno)
    await publishArtwork({
      vulgo: "Alice",
      pin: "Alic3111",
      isNew: true,
      title: "Obra Alice",
    });
    await publishArtwork({
      vulgo: "Bruno",
      pin: "Brun0111",
      isNew: true,
      title: "Obra Bruno",
    });

    // Alice e Bruno alfinetam a Obra A (com GPS quantizado em hex + salve)
    const pinAlice = await moralService.createPin({
      artworkIdentifier: obraA.artwork_id,
      rawBody: {
        vulgo: "Alice",
        pin: "Alic3111",
        salve: "peso!",
        location: TEST_SP_LOCATION,
        placement: { x: 0.3, y: 0.4, scale: 1, rotation: -5, style: "stamp", note: "peso!" },
      },
      headers: humanHeaders(),
      clientIp: "198.51.100.1",
    });
    const pinBruno = await moralService.createPin({
      artworkIdentifier: obraA.artwork_id,
      rawBody: {
        vulgo: "Bruno",
        pin: "Brun0111",
        salve: "na rua",
        location: TEST_SP_LOCATION,
        placement: { x: 0.7, y: 0.6, scale: 1.4, rotation: 8, style: "cover", note: "na rua" },
      },
      headers: humanHeaders(),
      clientIp: "198.51.100.2",
    });

    // 1. Alfinetes agora são públicos (obra abre limpa no front até clicar em "Ver salves")
    const anonView = await moralService.getArtworkPinsState({
      artworkIdentifier: obraA.artwork_id,
      sessionCookieToken: null,
    });
    expect(anonView.hype).toBe(2);
    expect(anonView.pins).toHaveLength(2);
    expect(anonView.pins.map((p) => p.salve)).toEqual(["peso!", "na rua"]);

    // 2. Alice visualiza todos os 2 alfinetes ativos (com is_mine=true no seu)
    const aliceViewA = await moralService.getArtworkPinsState({
      artworkIdentifier: obraA.artwork_id,
      sessionCookieToken: pinAlice.issuedSessionToken,
    });
    expect(aliceViewA.hype).toBe(2);
    expect(aliceViewA.viewer_has_unlocked).toBe(true);
    expect(aliceViewA.pins).toHaveLength(2);
    expect(aliceViewA.pins.map((p) => p.participant_vulgo).sort()).toEqual([
      "Alice",
      "Bruno",
    ]);

    // 4. Histórico de autorização por obra continua isolado entre Obra A e Obra B
    await moralService.createPin({
      artworkIdentifier: obraB.artwork_id,
      sessionCookieToken: pinBruno.issuedSessionToken,
      rawBody: {
        location: TEST_SP_LOCATION,
        placement: { x: 0.5, y: 0.5, scale: 1, rotation: 0, style: "tag" },
      },
      headers: humanHeaders(),
      clientIp: "198.51.100.2",
    });
    const aliceViewB = await moralService.getArtworkPinsState({
      artworkIdentifier: obraB.artwork_id,
      sessionCookieToken: pinAlice.issuedSessionToken,
    });
    expect(aliceViewB.hype).toBe(1);
    expect(aliceViewB.viewer_has_unlocked).toBe(false);
    expect(aliceViewB.pins).toHaveLength(1);

    // 3. Após Alice retirar seu próprio alfinete na Obra A, continua autorizada historicamente a ver o de Bruno
    await moralService.removeMyPin({
      artworkIdentifier: obraA.artwork_id,
      sessionCookieToken: pinAlice.issuedSessionToken,
      headers: humanHeaders(),
      clientIp: "198.51.100.1",
    });
    const aliceAfterRemoval = await moralService.getArtworkPinsState({
      artworkIdentifier: obraA.artwork_id,
      sessionCookieToken: pinAlice.issuedSessionToken,
    });
    expect(aliceAfterRemoval.hype).toBe(1);
    expect(aliceAfterRemoval.viewer_has_active_pin).toBe(false);
    expect(aliceAfterRemoval.viewer_has_unlocked).toBe(true);
    expect(aliceAfterRemoval.pins).toHaveLength(1);
    expect(aliceAfterRemoval.pins[0]?.participant_vulgo).toBe("Bruno");
  });

  it("5, 6, 7, 8, 9 e 10. Bloqueio de autoalfinetada, concorrência simultânea, retirada exclusiva pelo dono, consistência do Hype e histórico preservado", async () => {
    const { moralRepo, moralService, publishArtwork } = await createPhase3Harness();

    const obra = await publishArtwork({
      vulgo: "Criadora",
      pin: "Cria1234",
      isNew: true,
      title: "Mural Central",
    });
    await publishArtwork({
      vulgo: "Colecionador1",
      pin: "Col11111",
      isNew: true,
      title: "Obra C1",
    });
    await publishArtwork({
      vulgo: "Colecionador2",
      pin: "Col22222",
      isNew: true,
      title: "Obra C2",
    });

    const authC1 = await moralService.authenticateParticipant({
      rawBody: { vulgo: "Colecionador1", pin: "Col11111" },
      clientIp: "198.51.100.11",
    });
    const authC2 = await moralService.authenticateParticipant({
      rawBody: { vulgo: "Colecionador2", pin: "Col22222" },
      clientIp: "198.51.100.12",
    });

    // 5. Autoalfinetada rejeitada (403 SELF_PIN_FORBIDDEN)
    await expect(
      moralService.createPin({
        artworkIdentifier: obra.artwork_id,
        rawBody: {
          vulgo: "Criadora",
          pin: "Cria1234",
          location: TEST_SP_LOCATION,
          placement: { x: 0.5, y: 0.5, scale: 1, rotation: 0, style: "stamp" },
        },
        headers: humanHeaders(),
        clientIp: "198.51.100.10",
      })
    ).rejects.toMatchObject({ status: 403, code: "SELF_PIN_FORBIDDEN" });

    // 6. Concorrência simultânea: 6 cliques simultâneos de Colecionador1 -> exatamente 1 cria, 5 recebem 409 ALREADY_PINNED
    const race = await Promise.allSettled(
      Array.from({ length: 6 }, () =>
        moralService.createPin({
          artworkIdentifier: obra.artwork_id,
          sessionCookieToken: authC1.sessionToken,
          rawBody: {
            location: TEST_SP_LOCATION,
            placement: { x: 0.4, y: 0.4, scale: 1, rotation: 0, style: "stamp" },
          },
          headers: humanHeaders(),
          clientIp: "198.51.100.11",
        })
      )
    );
    const succeeded = race.filter((r) => r.status === "fulfilled");
    const conflicts = race.filter(
      (r) =>
        r.status === "rejected" &&
        (r.reason as { code?: string })?.code === "ALREADY_PINNED"
    );
    expect(succeeded).toHaveLength(1);
    expect(conflicts).toHaveLength(5);

    // 7. Retirada por terceiro (Colecionador2 tentando retirar sem ter alfinete ativo) é rejeitada
    await expect(
      moralService.removeMyPin({
        artworkIdentifier: obra.artwork_id,
        sessionCookieToken: authC2.sessionToken,
        headers: humanHeaders(),
        clientIp: "198.51.100.12",
      })
    ).rejects.toMatchObject({ status: 404, code: "ACTIVE_PIN_NOT_FOUND" });

    // Colecionador2 também alfinetou -> Hype = 2
    await moralService.createPin({
      artworkIdentifier: obra.artwork_id,
      sessionCookieToken: authC2.sessionToken,
      rawBody: {
        location: TEST_SP_LOCATION,
        placement: { x: 0.6, y: 0.6, scale: 1, rotation: 0, style: "tape" },
      },
      headers: humanHeaders(),
      clientIp: "198.51.100.12",
    });
    expect(await moralRepo.countActivePinsByArtwork(obra.artwork_id)).toBe(2);

    // 8 e 9. Retirada própria de Colecionador1 desativa apenas seu alfinete (Hype 2 -> 1)
    const removed = await moralService.removeMyPin({
      artworkIdentifier: obra.artwork_id,
      sessionCookieToken: authC1.sessionToken,
      headers: humanHeaders(),
      clientIp: "198.51.100.11",
    });
    expect(removed.removed.hype_count).toBe(1);
    expect(await moralRepo.countActivePinsByArtwork(obra.artwork_id)).toBe(1);

    // 10. Histórico preservado + nova alfinetada cria novo registro (total 3 linhas na tabela, 2 ativas)
    const repin = await moralService.createPin({
      artworkIdentifier: obra.artwork_id,
      sessionCookieToken: authC1.sessionToken,
      rawBody: {
        location: TEST_SP_LOCATION,
        placement: { x: 0.25, y: 0.75, scale: 1.2, rotation: 10, style: "tag" },
      },
      headers: humanHeaders(),
      clientIp: "198.51.100.11",
    });
    expect(repin.pin.hype_count).toBe(2);
    expect(repin.pin.is_first_pin).toBe(false);
    expect(moralRepo.pins.filter((p) => p.artwork_id === obra.artwork_id)).toHaveLength(3);
    expect(
      moralRepo.pins.filter(
        (p) => p.artwork_id === obra.artwork_id && p.status === "active"
      )
    ).toHaveLength(2);
    expect(
      moralRepo.pins.filter(
        (p) => p.artwork_id === obra.artwork_id && p.status === "removed"
      )
    ).toHaveLength(1);
  });

  it("11, 12, 13 e 14. Coleção persistente (imagem original + ficha), 1.ª alfinetada emite +1 Circulação/+1 Reconhecimento, retirada/re-pin não duplicam nem revertem", async () => {
    const { coreRepo, moralRepo, moralService, publishArtwork } =
      await createPhase3Harness();

    const obraAutor = await publishArtwork({
      vulgo: "ArtistaBase",
      pin: "Base1234",
      isNew: true,
      title: "Gravura Original",
      materials: "Nanquim sobre papel algodão 300g",
      technicalSheet: { technique: "Xilogravura", year: "2026" },
    });
    const obraCurador = await publishArtwork({
      vulgo: "Curadora",
      pin: "Cura1234",
      isNew: true,
      title: "Série Curadora",
    });

    const autorId = coreRepo.artworks.get(obraAutor.artwork_id)!.participant_id;
    const curadoraId = coreRepo.artworks.get(obraCurador.artwork_id)!.participant_id;

    const authCuradora = await moralService.authenticateParticipant({
      rawBody: { vulgo: "Curadora", pin: "Cura1234" },
      clientIp: "198.51.100.30",
    });

    // 11. 1.ª alfinetada -> emite +1 Circulação (Curadora) e +1 Reconhecimento (ArtistaBase),
    //     e NÃO adiciona automaticamente na Coleção (separação definitiva!)
    const firstPin = await moralService.createPin({
      artworkIdentifier: obraAutor.artwork_id,
      sessionCookieToken: authCuradora.sessionToken,
      rawBody: {
        location: TEST_SP_LOCATION,
        placement: { x: 0.5, y: 0.5, scale: 2.0, rotation: 0, style: "cover" },
      },
      headers: humanHeaders(),
      clientIp: "198.51.100.30",
    });
    expect(firstPin.pin.is_first_pin).toBe(true);
    expect(
      moralRepo.collectionEntries.filter((c) => c.participant_id === curadoraId)
    ).toHaveLength(0);

    const curadoraBefore = await moralService.getInternalMoralBreakdown(curadoraId);
    const autorBefore = await moralService.getInternalMoralBreakdown(autorId);
    expect(curadoraBefore.production_raw).toBe(1);
    expect(curadoraBefore.circulation_raw).toBe(1);
    expect(curadoraBefore.recognition_raw).toBe(0);
    // 3*T(1) + 2*T(1) + 1*T(0) = 3*1 + 2*1 + 0 = 5
    expect(curadoraBefore.moral).toBe(5);

    expect(autorBefore.production_raw).toBe(1);
    expect(autorBefore.recognition_raw).toBe(1);
    // 3*1 + 0 + 1*1 = 4
    expect(autorBefore.moral).toBe(4);

    // Salvar manualmente na Coleção dedicada (ZERO impacto na Moral!)
    await moralService.addToCollection({
      rawBody: { artwork_id: obraAutor.artwork_id },
      sessionCookieToken: authCuradora.sessionToken,
      headers: humanHeaders(),
      clientIp: "198.51.100.30",
    });
    expect((await moralService.getInternalMoralBreakdown(curadoraId)).moral).toBe(5);
    expect((await moralService.getInternalMoralBreakdown(autorId)).moral).toBe(4);

    // 12. Retirada do alfinete NÃO apaga Coleção salva manualmente e NÃO reverte eventos de Moral
    await moralService.removeMyPin({
      artworkIdentifier: obraAutor.artwork_id,
      sessionCookieToken: authCuradora.sessionToken,
      headers: humanHeaders(),
      clientIp: "198.51.100.30",
    });
    expect(
      moralRepo.collectionEntries.filter((c) => c.participant_id === curadoraId)
    ).toHaveLength(1);
    expect((await moralService.getInternalMoralBreakdown(curadoraId)).circulation_raw).toBe(1);
    expect((await moralService.getInternalMoralBreakdown(autorId)).recognition_raw).toBe(1);

    // 13. Nova alfinetada após retirada altera apenas Hype — zero duplicação na Coleção e zero novo ponto de Moral
    const secondPin = await moralService.createPin({
      artworkIdentifier: obraAutor.artwork_id,
      sessionCookieToken: authCuradora.sessionToken,
      rawBody: {
        location: TEST_SP_LOCATION,
        placement: { x: 0.3, y: 0.3, scale: 1, rotation: 0, style: "stamp" },
      },
      headers: humanHeaders(),
      clientIp: "198.51.100.30",
    });
    expect(secondPin.pin.is_first_pin).toBe(false);
    expect(secondPin.pin.hype_count).toBe(1);
    expect(
      moralRepo.collectionEntries.filter((c) => c.participant_id === curadoraId)
    ).toHaveLength(1);
    expect((await moralService.getInternalMoralBreakdown(curadoraId)).circulation_raw).toBe(1);
    expect((await moralService.getInternalMoralBreakdown(autorId)).recognition_raw).toBe(1);

    // 14. Coleção privada (401 sem sessão) retorna imagem ORIGINAL e ficha técnica (sem camada de alfinetes)
    await expect(moralService.getMyCollection(null)).rejects.toMatchObject({
      status: 401,
      code: "PARTICIPANT_AUTH_REQUIRED",
    });
    const col = await moralService.getMyCollection(authCuradora.sessionToken);
    expect(col.total_items).toBe(1);
    expect(col.items[0]).toMatchObject({
      title: "Gravura Original",
      materials: "Nanquim sobre papel algodão 300g",
      technical_sheet: { technique: "Xilogravura", year: "2026" },
      artist: { vulgo: "ArtistaBase", vulgo_slug: "artistabase" },
    });
    expect(col.items[0]?.original_image_url).toContain("iskra-media-public");
    expect("pins" in (col.items[0] as object)).toBe(false);
  });

  it("15, 16 e 21. Pilar Produção (limite diário, duplicata SHA-256, estorno lógico), separação absoluta DOMÍNIO vs. MORAL e reconciliação pelo livro-razão", async () => {
    const {
      coreRepo,
      dominioRepo,
      moralRepo,
      dominioService,
      moralService,
      publishArtwork,
    } = await createPhase3Harness({ maxArtworksPerDay: 2 });

    const fixedImg = await createUniqueJpeg();
    const pub1 = await publishArtwork({
      vulgo: "Produtor",
      pin: "Prod1234",
      isNew: true,
      title: "Obra 1",
      customImage: fixedImg,
    });
    // Obra pendente não conta para Produção
    const pend = await publishArtwork({
      vulgo: "Produtor",
      pin: "Prod1234",
      isNew: false,
      title: "Obra Pendente",
      autoPublish: false,
    });
    const produtorId = coreRepo.artworks.get(pub1.artwork_id)!.participant_id;
    expect(pend.status).toBe("pending");
    expect((await moralService.getInternalMoralBreakdown(produtorId)).production_raw).toBe(1);

    // 15A. Limite diário (2 obras/dia: pub1 + pend já atingiram 2 -> 3ª bloqueada com 429)
    await expect(
      publishArtwork({
        vulgo: "Produtor",
        pin: "Prod1234",
        isNew: false,
        title: "Obra 3 acima do limite",
      })
    ).rejects.toMatchObject({ status: 429 });

    // 15B. Duplicata SHA-256 pelo mesmo participante em outro harness com limite maior é rejeitada (409)
    const hDup = await createPhase3Harness({ maxArtworksPerDay: 5 });
    const dupImg = await createUniqueJpeg();
    await hDup.publishArtwork({
      vulgo: "Duplicador",
      pin: "Dupl1234",
      isNew: true,
      title: "Original",
      customImage: dupImg,
    });
    await expect(
      hDup.publishArtwork({
        vulgo: "Duplicador",
        pin: "Dupl1234",
        isNew: false,
        title: "Cópia Exata",
        customImage: dupImg,
      })
    ).rejects.toMatchObject({ status: 409 });

    // 16A. Scans válidos de QR Code (com e sem GPS) alimentam DOMÍNIO/Influência, mas NUNCA alteram Moral!
    const moralBeforeScans = (
      await moralService.getInternalMoralBreakdown(produtorId)
    ).moral;

    for (let i = 0; i < 4; i++) {
      const scan = await dominioService.processQrInteraction({
        qrCode: pub1.qr_code,
        method: "POST",
        headers: humanHeaders(),
        clientIp: `198.51.100.${40 + i}`,
        visitorCookieValue: generateVisitorCookieValue(),
        rawBody:
          i % 2 === 0
            ? { mode: "with_location", latitude: -23.55, longitude: -46.635, accuracy_meters: 25 }
            : { mode: "without_location", reason: "not_requested" },
      });
      expect(scan.counted_for_general_influence).toBe(true);
    }

    const moralAfterScans = (
      await moralService.getInternalMoralBreakdown(produtorId)
    ).moral;
    expect(moralAfterScans).toBe(moralBeforeScans);
    expect(dominioRepo.scans).toHaveLength(4);

    // 16B. Criar/retirar alfinetes NUNCA altera qr_scans nem DOMÍNIO/EXPANSÃO!
    await publishArtwork({
      vulgo: "OutroArtista",
      pin: "Outr1234",
      isNew: true,
      title: "Obra Outro",
    });
    const scansCountBeforePin = dominioRepo.scans.length;
    await moralService.createPin({
      artworkIdentifier: pub1.artwork_id,
      rawBody: {
        vulgo: "OutroArtista",
        pin: "Outr1234",
        location: TEST_SP_LOCATION,
        placement: { x: 0.5, y: 0.5, scale: 1, rotation: 0, style: "stamp" },
      },
      headers: humanHeaders(),
      clientIp: "198.51.100.55",
    });
    expect(dominioRepo.scans).toHaveLength(scansCountBeforePin);

    // 15C. Estorno lógico por abuso (moderação oculta obra -> valid = false, reversed_at preenchido, Produção cai 1 -> 0)
    moralRepo.adminSetArtworkStatus(pub1.artwork_id, "hidden");
    const afterReversal = await moralService.getInternalMoralBreakdown(produtorId);
    expect(afterReversal.production_raw).toBe(0);
    // Registro bruto permanece preservado no livro-razão com valid=false e reversed_at != null
    const prodEvent = moralRepo.activityEvents.find(
      (e) => e.artwork_id === pub1.artwork_id && e.event_type === "production_published"
    );
    expect(prodEvent?.valid).toBe(false);
    expect(prodEvent?.reversed_at).not.toBeNull();

    // 21. Reconciliação exata a partir do livro-razão coincide com o agregado do serviço
    const reconciled = reconcileMoralFromLedger(
      produtorId,
      moralRepo.activityEvents
    );
    expect(reconciled).toEqual(afterReversal);
  });

  it("17. Marcos triangulares (T_n) e fórmula oficial Moral = 3*n_P + 2*n_C + 1*n_R nos limites exatos", () => {
    // Sequência oficial v4.6: 0, 1, 3, 6, 10, 15, 21, 28, 36, 45, 55, 66, 78, 91, 105
    const exactMilestones: Array<[number, number]> = [
      [0, 0],
      [1, 1],
      [2, 1],
      [3, 2],
      [5, 2],
      [6, 3],
      [9, 3],
      [10, 4],
      [14, 4],
      [15, 5],
      [20, 5],
      [21, 6],
      [27, 6],
      [28, 7],
      [36, 8],
      [45, 9],
      [55, 10],
      [66, 11],
      [78, 12],
      [91, 13],
      [104, 13],
      [105, 14],
    ];
    for (const [x, expectedN] of exactMilestones) {
      expect(computeTriangularMilestone(x)).toBe(expectedN);
    }

    // Valores negativos/NaN -> 0
    expect(computeTriangularMilestone(-5)).toBe(0);
    expect(computeTriangularMilestone(Number.NaN)).toBe(0);

    // Fórmula consolidada: x_P=6 (n_P=3), x_C=10 (n_C=4), x_R=15 (n_R=5)
    // Moral = 3*3 + 2*4 + 1*5 = 9 + 8 + 5 = 22 (exemplo exato da Seção 8.8!)
    const example = computeMoralBreakdown({
      productionRaw: 6,
      circulationRaw: 10,
      recognitionRaw: 15,
    });
    expect(example.production_milestone).toBe(3);
    expect(example.circulation_milestone).toBe(4);
    expect(example.recognition_milestone).toBe(5);
    expect(example.moral).toBe(22);
  });

  it("18, 19 e 20. Endpoint público /api/participants/[vulgo_slug]/moral (sem pilares/fórmula + sanitização 5xx), bloqueios antiabuso e RLS/permissões SQL", async () => {
    const { coreRepo, moralService, publishArtwork } = await createPhase3Harness({
      maxNewPinsPerDay: 2,
    });

    const art1 = await publishArtwork({
      vulgo: "Mestre",
      pin: "Mest1234",
      isNew: true,
      title: "M1",
    });
    const art2 = await publishArtwork({
      vulgo: "Mestre",
      pin: "Mest1234",
      isNew: false,
      title: "M2",
    });
    const art3 = await publishArtwork({
      vulgo: "Mestre",
      pin: "Mest1234",
      isNew: false,
      title: "M3",
    });
    const pendingArt = await publishArtwork({
      vulgo: "Mestre",
      pin: "Mest1234",
      isNew: false,
      title: "M Pending",
      autoPublish: false,
    });
    const artVisitante = await publishArtwork({
      vulgo: "VisitanteAtivo",
      pin: "Visi1234",
      isNew: true,
      title: "V1",
    });

    const authVis = await moralService.authenticateParticipant({
      rawBody: { vulgo: "VisitanteAtivo", pin: "Visi1234" },
      clientIp: "198.51.100.70",
    });

    // Bloqueia obra pendente, oculta, excluída e bot
    await expect(
      moralService.createPin({
        artworkIdentifier: pendingArt.artwork_id,
        sessionCookieToken: authVis.sessionToken,
        rawBody: {
          location: TEST_SP_LOCATION,
          placement: { x: 0.5, y: 0.5, scale: 1, rotation: 0, style: "stamp" },
        },
        headers: humanHeaders(),
        clientIp: "198.51.100.70",
      })
    ).rejects.toMatchObject({ status: 403, code: "ARTWORK_NOT_PUBLISHED" });

    await expect(
      moralService.createPin({
        artworkIdentifier: art1.artwork_id,
        sessionCookieToken: authVis.sessionToken,
        rawBody: {
          location: TEST_SP_LOCATION,
          placement: { x: 0.5, y: 0.5, scale: 1, rotation: 0, style: "stamp" },
        },
        headers: new Headers({ "user-agent": "Googlebot/2.1" }),
        clientIp: "198.51.100.70",
      })
    ).rejects.toMatchObject({ status: 403, code: "AUTOMATION_BLOCKED" });

    // Limite diário de novas alfinetadas (maxNewPinsPerDay = 2): 1ª e 2ª passam, 3ª bloqueada (429)
    await moralService.createPin({
      artworkIdentifier: art1.artwork_id,
      sessionCookieToken: authVis.sessionToken,
      rawBody: {
        location: TEST_SP_LOCATION,
        placement: { x: 0.5, y: 0.5, scale: 1, rotation: 0, style: "stamp" },
      },
      headers: humanHeaders(),
      clientIp: "198.51.100.70",
    });
    await moralService.createPin({
      artworkIdentifier: art2.artwork_id,
      sessionCookieToken: authVis.sessionToken,
      rawBody: {
        location: TEST_SP_LOCATION,
        placement: { x: 0.5, y: 0.5, scale: 1, rotation: 0, style: "stamp" },
      },
      headers: humanHeaders(),
      clientIp: "198.51.100.70",
    });
    await expect(
      moralService.createPin({
        artworkIdentifier: art3.artwork_id,
        sessionCookieToken: authVis.sessionToken,
        rawBody: {
          location: TEST_SP_LOCATION,
          placement: { x: 0.5, y: 0.5, scale: 1, rotation: 0, style: "stamp" },
        },
        headers: humanHeaders(),
        clientIp: "198.51.100.70",
      })
    ).rejects.toMatchObject({ status: 429, code: "DAILY_PIN_LIMIT_REACHED" });

    // Participante restrito bloqueado
    const visId = coreRepo.artworks.get(artVisitante.artwork_id)!.participant_id;
    const visRecord = coreRepo.participants.get(visId)!;
    coreRepo.participants.set(visId, { ...visRecord, status: "restricted" });
    await expect(
      moralService.createPin({
        artworkIdentifier: art3.artwork_id,
        sessionCookieToken: authVis.sessionToken,
        rawBody: {
          location: TEST_SP_LOCATION,
          placement: { x: 0.5, y: 0.5, scale: 1, rotation: 0, style: "stamp" },
        },
        headers: humanHeaders(),
        clientIp: "198.51.100.70",
      })
    ).rejects.toMatchObject({ status: 401 });

    // 18. Endpoint público GET /api/participants/[vulgo_slug]/moral retorna APENAS Moral consolidada
    vi.spyOn(
      moralServiceModule,
      "createProductionMoralService"
    ).mockReturnValue(moralService);
    const { GET: getPublicMoral } = await import(
      "@/app/api/participants/[vulgo_slug]/moral/route"
    );

    const res = await getPublicMoral(
      new Request("http://localhost:3000/api/participants/mestre/moral"),
      { params: Promise.resolve({ vulgo_slug: "mestre" }) }
    );
    expect(res.status).toBe(200);
    expect(res.headers.get("cache-control")).toBe("no-store");
    const json = (await res.json()) as Record<string, unknown>;
    // Mestre: 3 obras publicadas (n_P=2 -> 6) + 2 reconhecimentos (n_R=1 -> 1) = Moral 7
    expect(json).toEqual({
      ok: true,
      vulgo: "Mestre",
      vulgo_slug: "mestre",
      moral: 7,
    });
    expect(Object.keys(json).sort()).toEqual(["moral", "ok", "vulgo", "vulgo_slug"]);
    const rawBody = JSON.stringify(json);
    expect(rawBody).not.toContain("production");
    expect(rawBody).not.toContain("circulation");
    expect(rawBody).not.toContain("recognition");
    expect(rawBody).not.toContain("milestone");

    // Sanitização 5xx: erro interno SQL nunca vaza ao cliente
    const errSpy = vi.spyOn(console, "error").mockImplementation(() => {});
    vi.spyOn(moralService, "getPublicParticipantMoral").mockRejectedValueOnce(
      new Error("permission denied for table participant_activity_events (42501)")
    );
    const errRes = await getPublicMoral(
      new Request("http://localhost:3000/api/participants/mestre/moral"),
      { params: Promise.resolve({ vulgo_slug: "mestre" }) }
    );
    expect(errRes.status).toBe(500);
    const errTxt = await errRes.text();
    expect(errTxt).not.toContain("42501");
    expect(errTxt).not.toContain("participant_activity_events");
    expect(errSpy).toHaveBeenCalled();

    // 19 e 20. Validação estrita de RLS Zero Trust, REVOKE/GRANT e RPCs na migration da Fase 3
    const sqlPath = path.resolve(
      import.meta.dirname,
      "../../../supabase/migrations/202612250001_iskra_v46_phase3_pins_collection_moral.sql"
    );
    const sql = fs.readFileSync(sqlPath, "utf8");

    expect(sql).toContain("CREATE TABLE IF NOT EXISTS public.artwork_pins");
    expect(sql).toContain("CREATE TABLE IF NOT EXISTS public.artwork_collection_entries");
    expect(sql).toContain("CREATE TABLE IF NOT EXISTS public.participant_activity_events");
    expect(sql).toContain("uq_artwork_pins_one_active_per_participant");
    expect(sql).toContain("uq_participant_activity_events_pin_once");
    expect(sql).toContain("ALTER TABLE public.artwork_pins ENABLE ROW LEVEL SECURITY;");
    expect(sql).toContain("ALTER TABLE public.artwork_collection_entries ENABLE ROW LEVEL SECURITY;");
    expect(sql).toContain("ALTER TABLE public.participant_activity_events ENABLE ROW LEVEL SECURITY;");
    expect(sql).toContain("REVOKE ALL ON TABLE public.artwork_pins FROM PUBLIC, anon, authenticated;");
    expect(sql).toContain("REVOKE ALL ON TABLE public.artwork_collection_entries FROM PUBLIC, anon, authenticated;");
    expect(sql).toContain("REVOKE ALL ON TABLE public.participant_activity_events FROM PUBLIC, anon, authenticated;");
    expect(sql).toContain("GRANT ALL ON TABLE public.artwork_pins TO service_role;");
    expect(sql).toContain("GRANT ALL ON TABLE public.artwork_collection_entries TO service_role;");
    expect(sql).toContain("GRANT ALL ON TABLE public.participant_activity_events TO service_role;");
    expect(sql).toContain("CREATE OR REPLACE FUNCTION public.create_artwork_pin(");
    expect(sql).toContain("CREATE OR REPLACE FUNCTION public.remove_artwork_pin(");
    expect(sql).toContain("SECURITY DEFINER");
    expect(sql).toContain("SET search_path = ''");
    expect(sql).toContain("FOR UPDATE;");
    expect(sql).toContain("REVOKE ALL ON FUNCTION public.create_artwork_pin(uuid, uuid, jsonb, integer)");
    expect(sql).toContain("GRANT EXECUTE ON FUNCTION public.create_artwork_pin(uuid, uuid, jsonb, integer)");
    expect(sql).toContain("NOTIFY pgrst, 'reload schema';");

    // Valida também a migration 0002 que corrige ambiguidade PL/pgSQL 42702 em create_artwork_pin
    const fixSqlPath = path.resolve(
      import.meta.dirname,
      "../../../supabase/migrations/202612250002_iskra_v46_fix_create_artwork_pin_ambiguity.sql"
    );
    const fixSql = fs.readFileSync(fixSqlPath, "utf8");
    expect(fixSql).toContain("#variable_conflict use_column");
    expect(fixSql).toContain(
      "ON CONFLICT ON CONSTRAINT uq_artwork_collection_participant_artwork DO NOTHING"
    );
    expect(fixSql).toContain("SECURITY DEFINER");
    expect(fixSql).toContain("SET search_path = ''");
    expect(fixSql).toContain("GRANT EXECUTE ON FUNCTION public.create_artwork_pin(uuid, uuid, jsonb, integer)");
    expect(fixSql).toContain("NOTIFY pgrst, 'reload schema';");
  });

  it("UI Fase 3 (minimalista + mobile + sessão + Área Municipal): alfinete físico SVG sem controles extras, popover de vulgo, sessão com Trocar e localização limpa", async () => {
    const sampleWithAreaMunicipal = {
      ...PREVIEW_PUBLIC_ARTWORKS[0],
      neighborhood: {
        ...PREVIEW_PUBLIC_ARTWORKS[0].neighborhood,
        name: "Área Municipal",
        slug: "area-municipal",
        city_name: "Ribeirão Preto",
        city_slug: "ribeirao-preto",
        state_code: "SP",
      },
    };

    // Helper de localização omite "Área Municipal · " e preserva bairros reais
    expect(
      formatArtworkLocation({
        neighborhoodName: "Área Municipal",
        neighborhoodSlug: "area-municipal",
        cityName: "Ribeirão Preto",
        stateCode: "SP",
      })
    ).toBe("Ribeirão Preto / SP");
    expect(
      formatArtworkLocation({
        neighborhoodName: "Centro",
        neighborhoodSlug: "centro",
        cityName: "São Paulo",
        stateCode: "SP",
      })
    ).toBe("Centro · São Paulo / SP");
    expect(
      isGenericMunicipalNeighborhood({ name: "Área Municipal", slug: "area-municipal" })
    ).toBe(true);

    const fetchSpy = vi
      .spyOn(globalThis, "fetch")
      .mockResolvedValueOnce(
        new Response(
          JSON.stringify({
            ok: true,
            pin: { is_first_pin: true, hype_count: 1 },
            state: {
              artwork_id: sampleWithAreaMunicipal.id,
              hype: 1,
              viewer_authenticated: true,
              viewer_vulgo: "Dcontra",
              viewer_is_author: false,
              viewer_has_unlocked: true,
              viewer_has_active_pin: true,
              viewer_active_pin_id: "pin-ui-1",
              pins: [
                {
                  id: "pin-ui-1",
                  participant_vulgo: "Dcontra",
                  participant_vulgo_slug: "dcontra",
                  participant_accent_color: "#ff4d2e",
                  placement: {
                    x: 0.42,
                    y: 0.38,
                    scale: 1,
                    rotation: 0,
                    style: "stamp",
                    note: null,
                  },
                  created_at: "2026-12-24T17:00:00.000Z",
                  is_mine: true,
                },
              ],
            },
          }),
          { status: 201, headers: { "Content-Type": "application/json" } }
        )
      )
      .mockResolvedValueOnce(
        new Response(JSON.stringify({ ok: true }), {
          status: 200,
          headers: { "Content-Type": "application/json" },
        })
      );

    const { unmount } = render(
      <ArtworkDetailView
        artwork={sampleWithAreaMunicipal}
        initialPinsState={{
          artwork_id: sampleWithAreaMunicipal.id,
          hype: 0,
          viewer_authenticated: true,
          viewer_vulgo: "Dcontra",
          viewer_is_author: false,
          viewer_has_unlocked: false,
          viewer_has_active_pin: false,
          viewer_active_pin_id: null,
          pins: [],
        }}
      />
    );

    // Localização limpa sem "Área Municipal · "
    expect(screen.getByText("Ribeirão Preto / SP")).toBeInTheDocument();
    expect(screen.queryByText(/Área Municipal/i)).not.toBeInTheDocument();

    // /obra/[slug] continua 100% limpa de QR permanente, Artes de divulgação e Compartilhar
    expect(screen.queryByText(/QR Code permanente/i)).not.toBeInTheDocument();
    expect(
      screen.queryByRole("region", { name: "Artes de divulgação" })
    ).not.toBeInTheDocument();
    expect(
      screen.queryByRole("button", { name: /Compartilhar/i })
    ).not.toBeInTheDocument();

    // Simula GPS do navegador autorizado para o fluxo de cravar alfinete
    const origGeo = navigator.geolocation;
    Object.defineProperty(navigator, "geolocation", {
      configurable: true,
      value: {
        getCurrentPosition: (ok: PositionCallback) => {
          ok({
            coords: {
              latitude: -23.548,
              longitude: -46.638,
              accuracy: 18,
            },
          } as GeolocationPosition);
        },
      },
    });

    try {
    // Abre modo de cravar alfinete (formulário começa recolhido)
    expect(screen.queryByTestId("pin-composer-form")).not.toBeInTheDocument();
    expect(screen.getByTestId("artwork-hype-count")).toHaveTextContent(
      "0 interferências"
    );
    fireEvent.click(screen.getByRole("button", { name: /^Alfinetar$/i }));

    // Garante ausência total das invenções removidas (Selo, Fita, Etiqueta, Cobertura, Escala, Inclinação, Seu alfinete, Nota curta)
    for (const forbidden of [
      /^Selo$/i,
      /^Fita$/i,
      /^Etiqueta$/i,
      /^Cobertura$/i,
      /Escala/i,
      /Inclinação/i,
      /Seu alfinete/i,
      /Nota curta/i,
    ]) {
      expect(screen.queryByText(forbidden)).not.toBeInTheDocument();
    }

    // Prévia exibe apenas o alfinete SVG + campo "Um salve" + sessão reconhecida ("Alfinetando como @Dcontra")
    expect(screen.getByTestId("draft-pin-marker")).toBeInTheDocument();
    expect(screen.getByText(/Toque na imagem para posicionar o alfinete/i)).toBeInTheDocument();
    expect(screen.getByText(/@Dcontra/i)).toBeInTheDocument();
    expect(screen.getByRole("button", { name: /Trocar/i })).toBeInTheDocument();

    // Confirma o alfinete enviando coordenadas { x, y }, salve e localização GPS
    fireEvent.click(screen.getByRole("button", { name: /Confirmar alfinete/i }));

    await waitFor(() => {
      expect(screen.getByTestId("toggle-salves-button")).toHaveTextContent(
        "Ocultar interferências (1)"
      );
    });
    expect(
      screen.getByRole("button", { name: /Retirar meu alfinete/i })
    ).toBeInTheDocument();

    const postBody = JSON.parse(String(fetchSpy.mock.calls[0]?.[1]?.body));
    expect(postBody).toEqual({
      placement: { x: 0.5, y: 0.5, note: null },
      salve: null,
      location: { latitude: -23.548, longitude: -46.638, accuracy_meters: 18 },
    });

    // Clicar no alfinete cravado abre popover discreto com o vulgo e link relativo
    const pinnedBtn = screen.getByRole("button", { name: "Alfinete de Dcontra" });
    fireEvent.click(pinnedBtn);
    const tooltip = screen.getByRole("tooltip");
    expect(tooltip).toHaveTextContent("Dcontra");
    expect(
      screen.getByRole("link", { name: "Dcontra" })
    ).toHaveAttribute("href", "/vulgo/dcontra");

    unmount();

    // Testa botão "Trocar" reabrindo campos de vulgo/PIN + criação sob demanda
    const { unmount: unmountSwitch } = render(
      <ArtworkDetailView
        artwork={sampleWithAreaMunicipal}
        initialPinsState={{
          artwork_id: sampleWithAreaMunicipal.id,
          hype: 0,
          viewer_authenticated: true,
          viewer_vulgo: "Dcontra",
          viewer_is_author: false,
          viewer_has_unlocked: false,
          viewer_has_active_pin: false,
          viewer_active_pin_id: null,
          pins: [],
        }}
      />
    );
    fireEvent.click(screen.getByRole("button", { name: /^Alfinetar$/i }));
    fireEvent.click(screen.getByRole("button", { name: /Trocar/i }));
    await waitFor(() => {
      expect(screen.getByPlaceholderText("Vulgo")).toBeInTheDocument();
      expect(screen.getByPlaceholderText("PIN")).toBeInTheDocument();
    });
    expect(
      screen.getByText(/Se o vulgo ainda não existir, ele será criado automaticamente/i)
    ).toBeInTheDocument();
    unmountSwitch();

    // CollectionClient exibe imagem original limpa (sem camada de alfinetes), ficha técnica e localização sem "Área Municipal"
    render(
      <CollectionClient
        initialCollection={{
          participant: {
            vulgo: "Dcontra",
            vulgo_slug: "dcontra",
            accent_color: "#ff4d2e",
          },
          total_items: 1,
          items: [
            {
              entry_id: "entry-1",
              acquired_at: "2026-12-24T17:00:00.000Z",
              artwork_id: sampleWithAreaMunicipal.id,
              slug: sampleWithAreaMunicipal.slug,
              title: sampleWithAreaMunicipal.title,
              description: sampleWithAreaMunicipal.description,
              materials: "Tinta acrílica sobre tela",
              technical_sheet: { technique: "Acrílica", year: "2026" },
              original_image_url: sampleWithAreaMunicipal.images[0]?.url ?? null,
              artist: {
                vulgo: sampleWithAreaMunicipal.participant.vulgo,
                vulgo_slug: sampleWithAreaMunicipal.participant.vulgo_slug,
                accent_color: sampleWithAreaMunicipal.participant.accent_color,
              },
              territory: {
                neighborhood_name: "Área Municipal",
                city_name: "Ribeirão Preto",
                state_code: "SP",
              },
              has_active_pin: false,
            },
          ],
        }}
      />
    );

    expect(screen.getByText(/Obras na sua Coleção/i)).toBeInTheDocument();
    expect(screen.getByText("Tinta acrílica sobre tela")).toBeInTheDocument();
    expect(screen.getByText("Ribeirão Preto / SP")).toBeInTheDocument();
    expect(screen.queryByText(/Área Municipal/i)).not.toBeInTheDocument();
    expect(
      screen.queryByLabelText("Camada de alfinetes ativos")
    ).not.toBeInTheDocument();
    } finally {
      Object.defineProperty(navigator, "geolocation", {
        configurable: true,
        value: origGeo,
      });
    }
  });
});
