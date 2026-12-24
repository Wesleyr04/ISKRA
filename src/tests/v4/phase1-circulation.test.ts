import fs from "node:fs";
import path from "node:path";
import sharp from "sharp";
import { describe, expect, it } from "vitest";
import { V4_MEDIA_LIMITS } from "@/domain/schemas/circulation.schema";
import {
  inspectAndReprocessImage,
  inspectAudioBuffer,
  MediaInspectionError,
} from "@/lib/circulation/media-inspector";
import { computeDailyNetworkHash } from "@/lib/circulation/network-hash";
import {
  generateHighEntropyPin,
  hashPinScrypt,
  verifyPinScrypt,
} from "@/lib/circulation/pin";
import { generateArtworkQrPng, generateArtworkQrSvg } from "@/lib/circulation/qr";
import { generateOpaqueQrCode, normalizeVulgo } from "@/lib/circulation/vulgo";
import {
  InMemoryCirculationRepository,
  InMemoryCirculationStorage,
} from "@/repositories/memory/in-memory-circulation.repository";
import {
  CirculationService,
  CirculationServiceError,
} from "@/services/circulation.service";

const TEST_NETWORK_SECRET = "iskra-v4-test-network-salt-secret-32chars!!";

async function makeValidJpegBuffer(
  withExif = false,
  bg: { r: number; g: number; b: number } = { r: 210, g: 189, b: 101 }
): Promise<Buffer> {
  let pipeline = sharp({
    create: {
      width: 64,
      height: 48,
      channels: 3,
      background: bg,
    },
  });

  if (withExif) {
    pipeline = pipeline.withMetadata({
      exif: {
        IFD0: {
          Make: "IskraTestCamera",
          Copyright: "GPS-SENSITIVE-TAG",
        },
      },
    });
  }

  return pipeline.jpeg({ quality: 90 }).toBuffer();
}

function makeValidMp3Buffer(): Buffer {
  // Cabeçalho ID3v2 mínimo seguido de bytes de frame válidos
  const header = Buffer.from([
    0x49, 0x44, 0x33, 0x03, 0x00, 0x00, 0x00, 0x00, 0x00, 0x10,
  ]);
  return Buffer.concat([header, Buffer.alloc(64, 0xaa)]);
}

function createHarness(
  autoPublish = true,
  options?: { maxArtworksPerDay?: number; nowFn?: () => Date }
) {
  const storage = new InMemoryCirculationStorage();
  const repository = new InMemoryCirculationRepository(
    storage,
    "https://iskra.art.br"
  );
  if (options?.nowFn) {
    repository.nowFn = options.nowFn;
  }
  const service = new CirculationService({
    repository,
    storage,
    siteUrl: "https://iskra.art.br",
    networkSaltSecret: TEST_NETWORK_SECRET,
    autoPublish,
    maxArtworksPerDay: options?.maxArtworksPerDay,
    nowFn: options?.nowFn,
  });
  return { storage, repository, service };
}

describe("ISKRA v4.4 — Fase 1: Testes Obrigatórios (Identidade, PIN, Mídia, Transação e Promoção)", () => {
  it("1 e 2. Normaliza acentos/caracteres e cria novo vulgo com QR Base62 permanente (PNG e SVG)", async () => {
    expect(normalizeVulgo("Sombra").vulgoSlug).toBe("sombra");
    expect(normalizeVulgo("sombra").vulgoSlug).toBe("sombra");
    expect(normalizeVulgo("  SÓMBRA!! ").vulgoSlug).toBe("sombra");
    expect(normalizeVulgo("Vento   Norte").vulgoSlug).toBe("vento-norte");

    const { service, storage, repository } = createHarness(true);
    const check = await service.checkVulgoAvailability("SÓMBRA");
    expect(check.vulgo_slug).toBe("sombra");
    expect(check.available).toBe(true);

    const imgBuf = await makeValidJpegBuffer();
    const auth = await service.authorizeUpload(
      {
        vulgo: "SÓMBRA",
        pin: "8429Kp",
        is_new_participant: true,
        files: [
          {
            slot: "image",
            position: 0,
            mime_type: "image/jpeg",
            size_bytes: imgBuf.length,
          },
        ],
      },
      "203.0.113.10"
    );

    await storage.uploadBuffer(
      "iskra-media-quarantine",
      auth.uploads[0].quarantine_path,
      imgBuf,
      "image/jpeg"
    );

    const created = await service.finalizeArtworkSubmission(
      {
        upload_session_id: auth.upload_session_id,
        vulgo: "SÓMBRA",
        pin: "8429Kp",
        is_new_participant: true,
        neighborhood_id: "nb-sp-sao-paulo-centro",
        title: "Faísca Urbana",
        description: "Obra de estreia",
        contact_value: "@sombra.privado",
      },
      "203.0.113.10"
    );

    expect(created.status).toBe("published");
    expect(created.participant.vulgo_slug).toBe("sombra");
    expect(created.qr_code).toMatch(/^[A-Za-z0-9]{12}$/);
    expect(created.qr_url).toBe(`https://iskra.art.br/q/${created.qr_code}`);
    // Quarentena deve estar 100% limpa após sucesso
    expect(storage.buckets["iskra-media-quarantine"].size).toBe(0);
    // Arquivo final deve existir em iskra-media-public
    expect(storage.buckets["iskra-media-public"].size).toBe(1);
    // Contato privado armazenado separadamente
    expect(repository.artworkContacts.get(created.artwork_id)?.contact_value).toBe(
      "@sombra.privado"
    );

    // Geração imediata de QR PNG e SVG
    const svg = await generateArtworkQrSvg(created.qr_code, "https://iskra.art.br");
    const png = await generateArtworkQrPng(created.qr_code, "https://iskra.art.br");
    expect(svg).toContain("<svg");
    expect(png.subarray(0, 4)).toEqual(Buffer.from([0x89, 0x50, 0x4e, 0x47]));
  });

  it("3. Trata conflito de vulgo simultâneo garantindo exclusividade e limpeza de órfãos", async () => {
    const { service, storage, repository } = createHarness(true);
    const imgBuf = await makeValidJpegBuffer();

    const [authA, authB] = await Promise.all([
      service.authorizeUpload(
        {
          vulgo: "Kroma",
          pin: "PinA1234",
          is_new_participant: true,
          files: [
            {
              slot: "image",
              position: 0,
              mime_type: "image/jpeg",
              size_bytes: imgBuf.length,
            },
          ],
        },
        "198.51.100.1"
      ),
      service.authorizeUpload(
        {
          vulgo: "KRÓMA",
          pin: "PinB5678",
          is_new_participant: true,
          files: [
            {
              slot: "image",
              position: 0,
              mime_type: "image/jpeg",
              size_bytes: imgBuf.length,
            },
          ],
        },
        "198.51.100.2"
      ),
    ]);

    await storage.uploadBuffer(
      "iskra-media-quarantine",
      authA.uploads[0].quarantine_path,
      imgBuf,
      "image/jpeg"
    );
    await storage.uploadBuffer(
      "iskra-media-quarantine",
      authB.uploads[0].quarantine_path,
      imgBuf,
      "image/jpeg"
    );

    const results = await Promise.allSettled([
      service.finalizeArtworkSubmission(
        {
          upload_session_id: authA.upload_session_id,
          vulgo: "Kroma",
          pin: "PinA1234",
          is_new_participant: true,
          neighborhood_id: "nb-sp-sao-paulo-centro",
          title: "Obra A",
          description: "",
        },
        "198.51.100.1"
      ),
      service.finalizeArtworkSubmission(
        {
          upload_session_id: authB.upload_session_id,
          vulgo: "KRÓMA",
          pin: "PinB5678",
          is_new_participant: true,
          neighborhood_id: "nb-sp-sao-paulo-centro",
          title: "Obra B",
          description: "",
        },
        "198.51.100.2"
      ),
    ]);

    const fulfilled = results.filter((r) => r.status === "fulfilled");
    const rejected = results.filter((r) => r.status === "rejected");

    expect(fulfilled).toHaveLength(1);
    expect(rejected).toHaveLength(1);
    expect((rejected[0] as PromiseRejectedResult).reason).toBeInstanceOf(
      CirculationServiceError
    );
    expect(
      ((rejected[0] as PromiseRejectedResult).reason as CirculationServiceError)
        .code
    ).toBe("VULGO_ALREADY_EXISTS");

    // Apenas 1 participante, 1 credencial, 1 obra e 1 arquivo público (órfão da falha foi limpo)
    expect(repository.participants.size).toBe(1);
    expect(repository.credentials.size).toBe(1);
    expect(repository.artworks.size).toBe(1);
    expect(storage.buckets["iskra-media-public"].size).toBe(1);
    expect(storage.buckets["iskra-media-quarantine"].size).toBe(0);
  });

  it("4. Executa criação transacional de participante e credenciais (rollback total em falha intermediária)", async () => {
    const { service, storage, repository } = createHarness(true);
    const imgBuf = await makeValidJpegBuffer();

    const auth = await service.authorizeUpload(
      {
        vulgo: "Trama",
        pin: "Tr4m4Pin",
        is_new_participant: true,
        files: [
          {
            slot: "image",
            position: 0,
            mime_type: "image/jpeg",
            size_bytes: imgBuf.length,
          },
        ],
      },
      "203.0.113.20"
    );
    await storage.uploadBuffer(
      "iskra-media-quarantine",
      auth.uploads[0].quarantine_path,
      imgBuf,
      "image/jpeg"
    );

    // Força erro no banco DEPOIS de inserir participante/credencial
    repository.failArtworkInsertOnce = true;

    await expect(
      service.finalizeArtworkSubmission(
        {
          upload_session_id: auth.upload_session_id,
          vulgo: "Trama",
          pin: "Tr4m4Pin",
          is_new_participant: true,
          neighborhood_id: "nb-sp-sao-paulo-centro",
          title: "Falha Transacional",
          description: "",
        },
        "203.0.113.20"
      )
    ).rejects.toThrow();

    // Zero participantes órfãos, zero credenciais, zero arquivos finais e zero arquivos em quarentena
    expect(repository.participants.size).toBe(0);
    expect(repository.credentials.size).toBe(0);
    expect(repository.artworks.size).toBe(0);
    expect(storage.buckets["iskra-media-public"].size).toBe(0);
    expect(storage.buckets["iskra-media-quarantine"].size).toBe(0);
  });

  it("5 e 6. Valida PIN correto/incorreto com scrypt e aplica bloqueio progressivo contra força bruta", async () => {
    const generated = generateHighEntropyPin(8);
    expect(generated).toHaveLength(8);
    const hashA = await hashPinScrypt(generated);
    const hashB = await hashPinScrypt(generated);
    // Salts individuais produzem hashes distintos para o mesmo PIN
    expect(hashA).not.toBe(hashB);
    expect(await verifyPinScrypt(generated, hashA)).toBe(true);
    expect(await verifyPinScrypt("wrong-pin", hashA)).toBe(false);

    const { service, storage } = createHarness(true);
    const imgBuf = await makeValidJpegBuffer();

    // Cadastra vulgo "Lume"
    const authCreate = await service.authorizeUpload(
      {
        vulgo: "Lume",
        pin: "Lume2026",
        is_new_participant: true,
        files: [
          {
            slot: "image",
            position: 0,
            mime_type: "image/jpeg",
            size_bytes: imgBuf.length,
          },
        ],
      },
      "203.0.113.30"
    );
    await storage.uploadBuffer(
      "iskra-media-quarantine",
      authCreate.uploads[0].quarantine_path,
      imgBuf,
      "image/jpeg"
    );
    await service.finalizeArtworkSubmission(
      {
        upload_session_id: authCreate.upload_session_id,
        vulgo: "Lume",
        pin: "Lume2026",
        is_new_participant: true,
        neighborhood_id: "nb-sp-sao-paulo-centro",
        title: "Primeira Luz",
        description: "",
      },
      "203.0.113.30"
    );

    // 3 tentativas erradas -> 401 PIN_INVALID; 4ª tentativa errada -> 429 PIN_INVALID_AND_LOCKED
    for (let attempt = 1; attempt <= 4; attempt++) {
      await expect(
        service.authorizeUpload(
          {
            vulgo: "Lume",
            pin: "Errado99",
            is_new_participant: false,
            files: [
              {
                slot: "image",
                position: 0,
                mime_type: "image/jpeg",
                size_bytes: imgBuf.length,
              },
            ],
          },
          "203.0.113.31"
        )
      ).rejects.toMatchObject({
        status: attempt < 4 ? 401 : 429,
      });
    }

    // Tentativa seguinte durante o bloqueio temporário retorna 429 PIN_LOCKED
    await expect(
      service.authorizeUpload(
        {
          vulgo: "Lume",
          pin: "Lume2026",
          is_new_participant: false,
          files: [
            {
              slot: "image",
              position: 0,
              mime_type: "image/jpeg",
              size_bytes: imgBuf.length,
            },
          ],
        },
        "203.0.113.32"
      )
    ).rejects.toMatchObject({
      status: 429,
      code: "PIN_LOCKED",
    });
  });

  it("7 e 8. Bloqueia SVG/HTML, arquivos malformados e acima do limite; remove EXIF/GPS via sharp", async () => {
    // SVG disfarçado de JPEG
    const svgBuffer = Buffer.from(
      '<svg xmlns="http://www.w3.org/2000/svg"><script>alert(1)</script></svg>',
      "utf8"
    );
    await expect(
      inspectAndReprocessImage({ buffer: svgBuffer, declaredMime: "image/jpeg" })
    ).rejects.toMatchObject({ code: "BLOCKED_PAYLOAD" });

    // Magic bytes de JPEG mas payload truncado/malformado
    const malformedJpeg = Buffer.from([
      0xff, 0xd8, 0xff, 0xe0, 0x00, 0x10, 0x4a, 0x46, 0x49, 0x46, 0x00, 0x01,
      0x02, 0x03,
    ]);
    await expect(
      inspectAndReprocessImage({
        buffer: malformedJpeg,
        declaredMime: "image/jpeg",
      })
    ).rejects.toBeInstanceOf(MediaInspectionError);

    // Imagem acima do limite máximo configurado (20 MB)
    const oversizedImg = Buffer.alloc(
      V4_MEDIA_LIMITS.maxImageSizeBytes + 16,
      0xff
    );
    await expect(
      inspectAndReprocessImage({
        buffer: oversizedImg,
        declaredMime: "image/jpeg",
      })
    ).rejects.toMatchObject({ code: "FILE_TOO_LARGE" });

    // Áudio acima do limite de 10 MB e áudio válido MP3
    const oversizedAudio = Buffer.alloc(10 * 1024 * 1024 + 16, 0x00);
    expect(() =>
      inspectAudioBuffer({ buffer: oversizedAudio, declaredMime: "audio/mpeg" })
    ).toThrow(MediaInspectionError);

    const validMp3 = makeValidMp3Buffer();
    const audioResult = inspectAudioBuffer({
      buffer: validMp3,
      declaredMime: "audio/mpeg",
    });
    expect(audioResult.extension).toBe("mp3");

    // Remoção de EXIF / GPS via sharp
    const jpegWithExif = await makeValidJpegBuffer(true);
    const metaBefore = await sharp(jpegWithExif).metadata();
    expect(metaBefore.exif).toBeDefined();

    const reprocessed = await inspectAndReprocessImage({
      buffer: jpegWithExif,
      declaredMime: "image/jpeg",
    });
    expect(reprocessed.mimeType).toBe("image/webp");
    expect(reprocessed.width).toBe(64);
    expect(reprocessed.height).toBe(48);

    const metaAfter = await sharp(reprocessed.buffer).metadata();
    expect(metaAfter.exif).toBeUndefined();
    expect(reprocessed.buffer.toString("latin1")).not.toContain(
      "GPS-SENSITIVE-TAG"
    );
  });

  it("9. Limpa arquivos temporários e finais órfãos em falha intermediária de upload", async () => {
    const { service, storage } = createHarness(true);
    const img0 = await makeValidJpegBuffer();
    const badImg1 = Buffer.from("NOT_A_VALID_IMAGE_BYTES_1234567890");

    const auth = await service.authorizeUpload(
      {
        vulgo: "Brecha",
        pin: "Br3ch499",
        is_new_participant: true,
        files: [
          {
            slot: "image",
            position: 0,
            mime_type: "image/jpeg",
            size_bytes: img0.length,
          },
          {
            slot: "image",
            position: 1,
            mime_type: "image/jpeg",
            size_bytes: badImg1.length,
          },
        ],
      },
      "203.0.113.40"
    );

    await storage.uploadBuffer(
      "iskra-media-quarantine",
      auth.uploads[0].quarantine_path,
      img0,
      "image/jpeg"
    );
    await storage.uploadBuffer(
      "iskra-media-quarantine",
      auth.uploads[1].quarantine_path,
      badImg1,
      "image/jpeg"
    );

    // img0 é gravada no destino antes de badImg1 falhar na vistoria -> img0 deve ser removida no cleanup!
    await expect(
      service.finalizeArtworkSubmission(
        {
          upload_session_id: auth.upload_session_id,
          vulgo: "Brecha",
          pin: "Br3ch499",
          is_new_participant: true,
          neighborhood_id: "nb-sp-sao-paulo-centro",
          title: "Falha no segundo arquivo",
          description: "",
        },
        "203.0.113.40"
      )
    ).rejects.toMatchObject({ status: 422, code: "INVALID_MAGIC_BYTES" });

    expect(storage.buckets["iskra-media-public"].size).toBe(0);
    expect(storage.buckets["iskra-media-quarantine"].size).toBe(0);
  });

  it("10 e 11. Suporta publicação pendente (ARTWORK_AUTO_PUBLISH=false) e promoção idempotente de mídia privada -> pública", async () => {
    const { service, storage, repository } = createHarness(false);
    const imgBuf = await makeValidJpegBuffer();
    const mp3Buf = makeValidMp3Buffer();

    const auth = await service.authorizeUpload(
      {
        vulgo: "Pulso",
        pin: "Puls0123",
        is_new_participant: true,
        files: [
          {
            slot: "image",
            position: 0,
            mime_type: "image/jpeg",
            size_bytes: imgBuf.length,
          },
          {
            slot: "audio",
            mime_type: "audio/mpeg",
            size_bytes: mp3Buf.length,
          },
        ],
      },
      "203.0.113.50"
    );

    await storage.uploadBuffer(
      "iskra-media-quarantine",
      auth.uploads[0].quarantine_path,
      imgBuf,
      "image/jpeg"
    );
    await storage.uploadBuffer(
      "iskra-media-quarantine",
      auth.uploads[1].quarantine_path,
      mp3Buf,
      "audio/mpeg"
    );

    const pendingResult = await service.finalizeArtworkSubmission(
      {
        upload_session_id: auth.upload_session_id,
        vulgo: "Pulso",
        pin: "Puls0123",
        is_new_participant: true,
        neighborhood_id: "nb-rj-rio-de-janeiro-centro",
        title: "Estudo em Revisão",
        description: "Aguardando aprovação",
        audio_title: "Faixa teste",
      },
      "203.0.113.50"
    );

    expect(pendingResult.status).toBe("pending");
    expect(pendingResult.review_notice).toContain("revisão");
    // Mídias ficam isoladas em iskra-media-private, nunca em público antes da aprovação
    expect(storage.buckets["iskra-media-private"].size).toBe(2);
    expect(storage.buckets["iskra-media-public"].size).toBe(0);
    // Obra pendente não aparece em listagens públicas
    expect(await repository.listPublishedArtworks()).toHaveLength(0);

    // Promoção administrativa idempotente (1ª chamada)
    const promoted = await service.promoteArtworkMedia({
      artworkId: pendingResult.artwork_id,
      adminId: "admin-uuid-01",
      reason: "Aprovada na revisão editorial",
    });
    expect(promoted.status).toBe("published");
    expect(promoted.already_published).toBe(false);
    expect(promoted.promoted_files).toBe(2);
    expect(storage.buckets["iskra-media-public"].size).toBe(2);
    expect(storage.buckets["iskra-media-private"].size).toBe(0);
    expect(repository.adminAuditLogs).toHaveLength(1);
    expect(await repository.listPublishedArtworks()).toHaveLength(1);

    // 2ª chamada é idempotente e não falha nem duplica logs
    const secondPromotion = await service.promoteArtworkMedia({
      artworkId: pendingResult.artwork_id,
      adminId: "admin-uuid-01",
    });
    expect(secondPromotion.already_published).toBe(true);
    expect(repository.adminAuditLogs).toHaveLength(1);
  });

  it("12. Permite bairros homônimos ('Centro') em cidades distintas e bloqueia duplicata na mesma cidade", () => {
    const { repository } = createHarness(true);
    const centros = Array.from(repository.neighborhoods.values()).filter(
      (n) => n.slug === "centro"
    );
    expect(centros.length).toBeGreaterThanOrEqual(4); // SP/São Paulo, SP/Campinas, RJ/Rio, MG/BH

    // Novo bairro "Centro" em outra cidade (PR/Curitiba) deve ser aceito
    expect(() =>
      repository.addNeighborhood({
        id: "nb-pr-curitiba-centro",
        state_code: "PR",
        city_name: "Curitiba",
        city_slug: "curitiba",
        name: "Centro",
        slug: "centro",
        svg_region_id: null,
        active: true,
        display_order: 1,
        created_at: "2026-12-20T00:00:00.000Z",
      })
    ).not.toThrow();

    // Duplicar ("SP", "sao-paulo", "centro") deve falhar pela restrição composta
    expect(() =>
      repository.addNeighborhood({
        id: "nb-sp-sao-paulo-centro-dup",
        state_code: "SP",
        city_name: "São Paulo",
        city_slug: "sao-paulo",
        name: "Centro",
        slug: "centro",
        svg_region_id: null,
        active: true,
        display_order: 9,
        created_at: "2026-12-20T00:00:00.000Z",
      })
    ).toThrow(/UNIQUE/);
  });

  it("verifica integridade das migrations v4.4 (RLS Zero Trust, search_path vazio e hash de rede rotativo)", () => {
    const migrationsDir = path.resolve(
      import.meta.dirname,
      "../../../supabase/migrations"
    );
    const schemaSql = fs.readFileSync(
      path.join(migrationsDir, "202612200001_iskra_v4_phase1_schema.sql"),
      "utf8"
    );
    const rlsSql = fs.readFileSync(
      path.join(
        migrationsDir,
        "202612200002_iskra_v4_phase1_rls_storage_rpcs.sql"
      ),
      "utf8"
    );

    const tables = [
      "participants",
      "participant_credentials",
      "neighborhoods",
      "city_maps",
      "artworks",
      "artwork_images",
      "artwork_contacts",
      "admin_audit_logs",
      "upload_sessions",
      "security_rate_limits",
    ];

    for (const table of tables) {
      expect(schemaSql).toContain(`CREATE TABLE public.${table}`);
      expect(rlsSql).toContain(
        `ALTER TABLE public.${table} ENABLE ROW LEVEL SECURITY;`
      );
    }

    expect(rlsSql).toContain("SET search_path = ''");
    expect(rlsSql).toContain("FROM PUBLIC, anon, authenticated;");
    expect(rlsSql).toContain("iskra-media-private");
    expect(rlsSql).toContain("iskra-media-public");
    expect(rlsSql).toContain("iskra-media-quarantine");

    // Delta v4.6 Fase 1: materials, technical_sheet, file_hash, limite diário e duplicata SHA-256
    const v46DeltaSql = fs.readFileSync(
      path.join(migrationsDir, "202612240001_iskra_v46_phase1_delta.sql"),
      "utf8"
    );
    expect(v46DeltaSql).toContain("ADD COLUMN IF NOT EXISTS materials text");
    expect(v46DeltaSql).toContain("ADD COLUMN IF NOT EXISTS technical_sheet jsonb");
    expect(v46DeltaSql).toContain("ADD COLUMN IF NOT EXISTS file_hash text");
    expect(v46DeltaSql).toContain("idx_artwork_images_file_hash");
    expect(v46DeltaSql).toContain("DAILY_ARTWORK_LIMIT_REACHED");
    expect(v46DeltaSql).toContain("DUPLICATE_IMAGE_HASH");
    expect(v46DeltaSql).toContain("SET search_path = ''");
    expect(v46DeltaSql).toContain("FROM PUBLIC, anon, authenticated;");
    expect(v46DeltaSql).toContain("TO service_role;");

    // Migrations pré-v4.6 de Faíscas/Moedas não devem mais existir
    expect(
      fs.existsSync(
        path.join(migrationsDir, "202612200005_iskra_v4_artwork_sparks.sql")
      )
    ).toBe(false);
    expect(
      fs.existsSync(
        path.join(
          migrationsDir,
          "202612210001_iskra_v4_ignition_sparks_atomic.sql"
        )
      )
    ).toBe(false);
    expect(
      fs.existsSync(
        path.join(
          migrationsDir,
          "202612220001_iskra_v4_street_coins_and_artist_quota.sql"
        )
      )
    ).toBe(false);

    // Hash de rede rotaciona diariamente em America/Sao_Paulo e jamais contém o IP puro
    const hDay1 = computeDailyNetworkHash(
      "203.0.113.99",
      TEST_NETWORK_SECRET,
      new Date("2026-12-20T15:00:00Z")
    );
    const hDay2 = computeDailyNetworkHash(
      "203.0.113.99",
      TEST_NETWORK_SECRET,
      new Date("2026-12-21T15:00:00Z")
    );
    expect(hDay1).not.toBe(hDay2);
    expect(hDay1).not.toContain("203.0.113.99");
    expect(generateOpaqueQrCode(12)).toMatch(/^[A-Za-z0-9]{12}$/);
  });

  it("14. Persiste materials e technical_sheet validados no servidor e rejeita campos desconhecidos no schema", async () => {
    const { service, storage, repository } = createHarness(true);
    const imgBuf = await makeValidJpegBuffer(false, { r: 40, g: 120, b: 180 });

    const auth = await service.authorizeUpload(
      {
        vulgo: "Tinta",
        pin: "T1nt4Pin",
        is_new_participant: true,
        files: [
          {
            slot: "image",
            position: 0,
            mime_type: "image/jpeg",
            size_bytes: imgBuf.length,
          },
        ],
      },
      "203.0.113.60"
    );
    await storage.uploadBuffer(
      "iskra-media-quarantine",
      auth.uploads[0].quarantine_path,
      imgBuf,
      "image/jpeg"
    );

    // Rejeita campo arbitrário não autorizado em technical_sheet (schema .strict())
    await expect(
      service.finalizeArtworkSubmission(
        {
          upload_session_id: auth.upload_session_id,
          vulgo: "Tinta",
          pin: "T1nt4Pin",
          is_new_participant: true,
          neighborhood_id: "nb-sp-sao-paulo-centro",
          title: "Estudo Inválido",
          description: "",
          technical_sheet: {
            technique: "Serigrafia",
            __injected_field: "malicious",
          },
        },
        "203.0.113.60"
      )
    ).rejects.toMatchObject({ status: 400, code: "VALIDATION_ERROR" });

    // Persiste corretamente materials + technical_sheet limpo (omitindo chaves vazias)
    const created = await service.finalizeArtworkSubmission(
      {
        upload_session_id: auth.upload_session_id,
        vulgo: "Tinta",
        pin: "T1nt4Pin",
        is_new_participant: true,
        neighborhood_id: "nb-sp-sao-paulo-centro",
        title: "Estudo em Serigrafia",
        description: "Impressão manual.",
        materials: "  Tinta vinílica sobre papel algodão 300g  ",
        technical_sheet: {
          technique: "Serigrafia 2 cores",
          dimensions: "42 × 59 cm",
          year: "2026",
          support: "   ",
        },
      },
      "203.0.113.60"
    );

    const dto = await repository.findPublicArtworkBySlug(created.slug);
    expect(dto?.materials).toBe("Tinta vinílica sobre papel algodão 300g");
    expect(dto?.technical_sheet).toEqual({
      technique: "Serigrafia 2 cores",
      dimensions: "42 × 59 cm",
      year: "2026",
    });

    // file_hash SHA-256 salvo em artwork_images
    const stored = await repository.findArtworkById(created.artwork_id);
    expect(stored?.images[0]?.file_hash).toMatch(/^[a-f0-9]{64}$/);
  });

  it("15. Rejeita duplicata exata de imagem (SHA-256) pelo mesmo participante limpando temporários e permite a outro participante", async () => {
    const { service, storage, repository } = createHarness(true);
    const sameImageBuf = await makeValidJpegBuffer(false, {
      r: 180,
      g: 60,
      b: 40,
    });

    // 1. Artista A publica a imagem pela primeira vez
    const authA1 = await service.authorizeUpload(
      {
        vulgo: "Rastro",
        pin: "Rastr012",
        is_new_participant: true,
        files: [
          {
            slot: "image",
            position: 0,
            mime_type: "image/jpeg",
            size_bytes: sameImageBuf.length,
          },
        ],
      },
      "203.0.113.70"
    );
    await storage.uploadBuffer(
      "iskra-media-quarantine",
      authA1.uploads[0].quarantine_path,
      sameImageBuf,
      "image/jpeg"
    );
    await service.finalizeArtworkSubmission(
      {
        upload_session_id: authA1.upload_session_id,
        vulgo: "Rastro",
        pin: "Rastr012",
        is_new_participant: true,
        neighborhood_id: "nb-sp-sao-paulo-centro",
        title: "Obra Original",
        description: "",
      },
      "203.0.113.70"
    );
    expect(storage.buckets["iskra-media-public"].size).toBe(1);

    // 2. Artista A tenta republicar a MESMA imagem -> bloqueado com 409 DUPLICATE_IMAGE_HASH e sem deixar órfãos
    const authA2 = await service.authorizeUpload(
      {
        vulgo: "Rastro",
        pin: "Rastr012",
        is_new_participant: false,
        files: [
          {
            slot: "image",
            position: 0,
            mime_type: "image/jpeg",
            size_bytes: sameImageBuf.length,
          },
        ],
      },
      "203.0.113.70"
    );
    await storage.uploadBuffer(
      "iskra-media-quarantine",
      authA2.uploads[0].quarantine_path,
      sameImageBuf,
      "image/jpeg"
    );

    await expect(
      service.finalizeArtworkSubmission(
        {
          upload_session_id: authA2.upload_session_id,
          vulgo: "Rastro",
          pin: "Rastr012",
          is_new_participant: false,
          neighborhood_id: "nb-sp-sao-paulo-centro",
          title: "Obra Duplicada",
          description: "",
        },
        "203.0.113.70"
      )
    ).rejects.toMatchObject({ status: 409, code: "DUPLICATE_IMAGE_HASH" });

    expect(storage.buckets["iskra-media-quarantine"].size).toBe(0);
    expect(storage.buckets["iskra-media-public"].size).toBe(1);
    expect(repository.artworks.size).toBe(1);

    // 3. Artista B envia a mesma imagem -> PERMITIDO (detecção é por participante)
    const authB1 = await service.authorizeUpload(
      {
        vulgo: "Vulto",
        pin: "Vult0123",
        is_new_participant: true,
        files: [
          {
            slot: "image",
            position: 0,
            mime_type: "image/jpeg",
            size_bytes: sameImageBuf.length,
          },
        ],
      },
      "203.0.113.71"
    );
    await storage.uploadBuffer(
      "iskra-media-quarantine",
      authB1.uploads[0].quarantine_path,
      sameImageBuf,
      "image/jpeg"
    );

    const createdB = await service.finalizeArtworkSubmission(
      {
        upload_session_id: authB1.upload_session_id,
        vulgo: "Vulto",
        pin: "Vult0123",
        is_new_participant: true,
        neighborhood_id: "nb-sp-sao-paulo-centro",
        title: "Mesma imagem em outro vulgo",
        description: "",
      },
      "203.0.113.71"
    );
    expect(createdB.status).toBe("published");
    expect(repository.artworks.size).toBe(2);
  });

  it("16. Aplica limite diário configurável (MAX_ARTWORKS_PER_PARTICIPANT_PER_DAY) e libera no dia civil seguinte (BRT)", async () => {
    let fakeNow = new Date("2026-12-24T15:00:00.000Z"); // 12:00 BRT
    const { service, storage } = createHarness(true, {
      maxArtworksPerDay: 2,
      nowFn: () => fakeNow,
    });

    const publishOne = async (
      isNew: boolean,
      idx: number,
      rgb: { r: number; g: number; b: number }
    ) => {
      const img = await makeValidJpegBuffer(false, rgb);
      const auth = await service.authorizeUpload(
        {
          vulgo: "Fagulha",
          pin: "Fag12345",
          is_new_participant: isNew,
          files: [
            {
              slot: "image",
              position: 0,
              mime_type: "image/jpeg",
              size_bytes: img.length,
            },
          ],
        },
        "203.0.113.80"
      );
      await storage.uploadBuffer(
        "iskra-media-quarantine",
        auth.uploads[0].quarantine_path,
        img,
        "image/jpeg"
      );
      return service.finalizeArtworkSubmission(
        {
          upload_session_id: auth.upload_session_id,
          vulgo: "Fagulha",
          pin: "Fag12345",
          is_new_participant: isNew,
          neighborhood_id: "nb-sp-sao-paulo-centro",
          title: `Obra ${idx}`,
          description: "",
        },
        "203.0.113.80"
      );
    };

    // 2 publicações no mesmo dia -> aceitas
    await publishOne(true, 1, { r: 10, g: 20, b: 30 });
    await publishOne(false, 2, { r: 40, g: 50, b: 60 });

    const checkToday = await service.checkVulgoAvailability("Fagulha");
    expect(checkToday.artworks_today_count).toBe(2);
    expect(checkToday.max_artworks_per_day).toBe(2);

    // 3ª publicação no mesmo dia -> bloqueada com HTTP 429 DAILY_ARTWORK_LIMIT_REACHED
    await expect(
      publishOne(false, 3, { r: 70, g: 80, b: 90 })
    ).rejects.toMatchObject({ status: 429, code: "DAILY_ARTWORK_LIMIT_REACHED" });

    // Avança para o dia civil seguinte em America/Sao_Paulo -> volta a liberar
    fakeNow = new Date("2026-12-25T03:05:00.000Z"); // 00:05 BRT do dia seguinte
    const createdNextDay = await publishOne(false, 3, { r: 70, g: 80, b: 90 });
    expect(createdNextDay.status).toBe("published");
  });
});
