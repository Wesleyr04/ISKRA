import fs from "node:fs";
import path from "node:path";
import sharp from "sharp";
import { afterEach, describe, expect, it, vi } from "vitest";
import {
  inspectAudioHeader,
  MediaInspectionError,
} from "@/lib/circulation/media-inspector";
import {
  InMemoryCirculationRepository,
  InMemoryCirculationStorage,
} from "@/repositories/memory/in-memory-circulation.repository";
import * as circulationServiceModule from "@/services/circulation.service";
import { CirculationService } from "@/services/circulation.service";

const TEST_NETWORK_SECRET = "iskra-v46-audio-test-network-secret-32chars!!";

function makeValidWavBuffer(): Buffer {
  // Cabeçalho RIFF/WAVE PCM mínimo válido (44 bytes + 16 bytes de amostra)
  const buf = Buffer.alloc(60, 0);
  buf.write("RIFF", 0, "ascii");
  buf.writeUInt32LE(52, 4); // tamanho do chunk RIFF (>= 12)
  buf.write("WAVE", 8, "ascii");
  buf.write("fmt ", 12, "ascii");
  buf.writeUInt32LE(16, 16); // PCM fmt chunk size
  buf.writeUInt16LE(1, 20); // PCM
  buf.writeUInt16LE(1, 22); // mono
  buf.writeUInt32LE(44100, 24);
  buf.writeUInt32LE(88200, 28);
  buf.writeUInt16LE(2, 32);
  buf.writeUInt16LE(16, 34);
  buf.write("data", 36, "ascii");
  buf.writeUInt32LE(16, 40);
  return buf;
}

function makeValidMp3Id3Buffer(): Buffer {
  const header = Buffer.from([
    0x49, 0x44, 0x33, 0x03, 0x00, 0x00, 0x00, 0x00, 0x00, 0x10,
  ]);
  return Buffer.concat([header, Buffer.alloc(64, 0xaa)]);
}

function makeValidMp3FrameSyncBuffer(): Buffer {
  // MPEG1 Layer III, 128 kbps (0xFF 0xFB 0x90 0x00)
  const header = Buffer.from([0xff, 0xfb, 0x90, 0x00]);
  return Buffer.concat([header, Buffer.alloc(64, 0x55)]);
}

async function makeValidJpegBuffer(seed = 1): Promise<Buffer> {
  return sharp({
    create: {
      width: 48,
      height: 48,
      channels: 3,
      background: {
        r: (seed * 41) % 256,
        g: (seed * 73) % 256,
        b: (seed * 113) % 256,
      },
    },
  })
    .jpeg({ quality: 85 })
    .toBuffer();
}

function createHarness(maxAudioSizeBytes = 50 * 1024 * 1024) {
  const storage = new InMemoryCirculationStorage();
  const repository = new InMemoryCirculationRepository(
    storage,
    "https://iskra.art.br"
  );
  const service = new CirculationService({
    repository,
    storage,
    siteUrl: "https://iskra.art.br",
    networkSaltSecret: TEST_NETWORK_SECRET,
    autoPublish: true,
    maxAudioSizeBytes,
  });
  return { storage, repository, service };
}

describe("ISKRA v4.6 — Áudio MP3/WAV até 50 MB, Leitura Parcial, Fallback Mobile e Sanitização de Erros", () => {
  afterEach(() => {
    vi.restoreAllMocks();
  });

  it("1. Aceita WAV (audio/wav, audio/x-wav, audio/wave) e MP3 (audio/mpeg, audio/mp3), incluindo fallback application/octet-stream gravando Content-Type canônico", async () => {
    const wavBuf = makeValidWavBuffer();
    const mp3Id3Buf = makeValidMp3Id3Buffer();
    const mp3SyncBuf = makeValidMp3FrameSyncBuffer();

    // Variações MIME WAV
    for (const mime of [
      "audio/wav",
      "audio/x-wav",
      "audio/wave",
      "audio/vnd.wave",
    ]) {
      const inspected = inspectAudioHeader({
        headerBuffer: wavBuf,
        totalSizeBytes: wavBuf.byteLength,
        declaredMime: mime,
      });
      expect(inspected).toMatchObject({
        mimeType: "audio/wav",
        extension: "wav",
      });
    }

    // Variações MIME MP3 (ID3 e frame sync)
    for (const [buf, mime] of [
      [mp3Id3Buf, "audio/mpeg"],
      [mp3SyncBuf, "audio/mp3"],
    ] as const) {
      const inspected = inspectAudioHeader({
        headerBuffer: buf,
        totalSizeBytes: buf.byteLength,
        declaredMime: mime,
      });
      expect(inspected).toMatchObject({
        mimeType: "audio/mpeg",
        extension: "mp3",
      });
    }

    // Fluxo end-to-end com fallback mobile `application/octet-stream` + extensão `.wav` -> grava como `audio/wav` no destino
    const { service, storage } = createHarness();
    const imgBuf = await makeValidJpegBuffer(1);

    const auth = await service.authorizeUpload(
      {
        vulgo: "Acustica",
        pin: "Acu12345",
        is_new_participant: true,
        files: [
          {
            slot: "image",
            position: 0,
            mime_type: "image/jpeg",
            size_bytes: imgBuf.length,
            filename: "capa.jpg",
          },
          {
            slot: "audio",
            mime_type: "application/octet-stream",
            size_bytes: wavBuf.length,
            filename: "gravacao-rua.WAV",
          },
        ],
      },
      "203.0.113.90"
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
      wavBuf,
      "application/octet-stream"
    );

    const created = await service.finalizeArtworkSubmission(
      {
        upload_session_id: auth.upload_session_id,
        vulgo: "Acustica",
        pin: "Acu12345",
        is_new_participant: true,
        neighborhood_id: "nb-sp-sao-paulo-centro",
        title: "Estudo Sonoro WAV",
        description: "Gravação mobile com fallback octet-stream.",
        audio_title: "Trecho 01",
      },
      "203.0.113.90"
    );

    expect(created.status).toBe("published");
    expect(storage.headerRangeReads).toBe(1);
    expect(storage.serverSideCopies).toBe(1);
    expect(storage.buckets["iskra-media-quarantine"].size).toBe(0);

    // Confirma que o objeto final gravado no bucket público recebeu `audio/wav` (jamais `application/octet-stream`)
    const publicAudioEntry = Array.from(
      storage.buckets["iskra-media-public"].entries()
    ).find(([p]) => p.endsWith(".wav"));
    expect(publicAudioEntry).toBeDefined();
    expect(publicAudioEntry?.[1].contentType).toBe("audio/wav");

    // Rejeita `application/octet-stream` sem extensão de áudio autorizada
    await expect(
      service.authorizeUpload(
        {
          vulgo: "OutroVulgo",
          pin: "Pin12345",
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
              mime_type: "application/octet-stream",
              size_bytes: wavBuf.length,
              filename: "payload.exe",
            },
          ],
        },
        "203.0.113.91"
      )
    ).rejects.toMatchObject({ status: 400, code: "VALIDATION_ERROR" });
  });

  it("2. Aceita áudio WAV/MP3 maior que 10 MB dentro do teto de 50 MB (sem alocar buffer gigante) e rejeita acima de MAX_AUDIO_FILE_SIZE_MB", async () => {
    const { service, storage } = createHarness(50 * 1024 * 1024);
    const imgBuf = await makeValidJpegBuffer(2);
    const wavBuf = makeValidWavBuffer();
    const size28Mb = 28 * 1024 * 1024;
    const size51Mb = 51 * 1024 * 1024;

    // 28 MB (> 10 MB e <= 50 MB) -> ACEITO usando leitura parcial de cabeçalho + cópia server-side
    const auth28 = await service.authorizeUpload(
      {
        vulgo: "Frequencia",
        pin: "Freq1234",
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
            mime_type: "audio/wav",
            size_bytes: size28Mb,
            filename: "master-28mb.wav",
          },
        ],
      },
      "203.0.113.92"
    );

    await storage.uploadBuffer(
      "iskra-media-quarantine",
      auth28.uploads[0].quarantine_path,
      imgBuf,
      "image/jpeg"
    );
    await storage.uploadBuffer(
      "iskra-media-quarantine",
      auth28.uploads[1].quarantine_path,
      wavBuf,
      "audio/wav"
    );
    storage.virtualSizeOverrides.set(
      `iskra-media-quarantine:${auth28.uploads[1].quarantine_path}`,
      size28Mb
    );

    const created28 = await service.finalizeArtworkSubmission(
      {
        upload_session_id: auth28.upload_session_id,
        vulgo: "Frequencia",
        pin: "Freq1234",
        is_new_participant: true,
        neighborhood_id: "nb-sp-sao-paulo-centro",
        title: "Sessão 28 MB",
        description: "",
      },
      "203.0.113.92"
    );
    expect(created28.status).toBe("published");
    expect(storage.headerRangeReads).toBe(1);
    expect(storage.serverSideCopies).toBe(1);

    // 51 MB (> 50 MB) -> REJEITADO já na Etapa 1
    await expect(
      service.authorizeUpload(
        {
          vulgo: "Frequencia",
          pin: "Freq1234",
          is_new_participant: false,
          files: [
            {
              slot: "image",
              position: 0,
              mime_type: "image/jpeg",
              size_bytes: imgBuf.length,
            },
            {
              slot: "audio",
              mime_type: "audio/wav",
              size_bytes: size51Mb,
              filename: "excedente.wav",
            },
          ],
        },
        "203.0.113.92"
      )
    ).rejects.toMatchObject({ status: 400, code: "VALIDATION_ERROR" });

    // Teto customizado menor (ex.: MAX_AUDIO_FILE_SIZE_MB=20): 28 MB real no Storage é rejeitado na Etapa 2 com limpeza da quarentena
    const { service: smallCapService, storage: smallCapStorage } = createHarness(
      20 * 1024 * 1024
    );
    const authLie = await smallCapService.authorizeUpload(
      {
        vulgo: "LimiteAudio",
        pin: "Lim12345",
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
            size_bytes: 5 * 1024 * 1024, // cliente mentiu 5 MB na Etapa 1
            filename: "faixa.mp3",
          },
        ],
      },
      "203.0.113.93"
    );
    await smallCapStorage.uploadBuffer(
      "iskra-media-quarantine",
      authLie.uploads[0].quarantine_path,
      imgBuf,
      "image/jpeg"
    );
    await smallCapStorage.uploadBuffer(
      "iskra-media-quarantine",
      authLie.uploads[1].quarantine_path,
      makeValidMp3Id3Buffer(),
      "audio/mpeg"
    );
    smallCapStorage.virtualSizeOverrides.set(
      `iskra-media-quarantine:${authLie.uploads[1].quarantine_path}`,
      size28Mb // objeto real no Storage tem 28 MB > 20 MB
    );

    await expect(
      smallCapService.finalizeArtworkSubmission(
        {
          upload_session_id: authLie.upload_session_id,
          vulgo: "LimiteAudio",
          pin: "Lim12345",
          is_new_participant: true,
          neighborhood_id: "nb-sp-sao-paulo-centro",
          title: "Áudio Acima do Teto",
          description: "",
        },
        "203.0.113.93"
      )
    ).rejects.toMatchObject({ status: 422, code: "FILE_TOO_LARGE" });

    expect(smallCapStorage.buckets["iskra-media-quarantine"].size).toBe(0);
    expect(smallCapStorage.buckets["iskra-media-public"].size).toBe(0);
  });

  it("3. Rejeita arquivo falso/malformado renomeado para .wav ou .mp3 e limpa integralmente a quarentena e destino", async () => {
    const fakeWav = Buffer.from("NOT_A_WAV_FILE_JUST_PLAIN_TEXT_PAYLOAD_123456");
    const fakeRiffWebp = Buffer.from("RIFF\x24\x00\x00\x00WEBPVP8 1234567890");

    expect(() =>
      inspectAudioHeader({
        headerBuffer: fakeWav,
        totalSizeBytes: fakeWav.byteLength,
        declaredMime: "audio/wav",
        declaredFilename: "falso.wav",
      })
    ).toThrow(MediaInspectionError);

    expect(() =>
      inspectAudioHeader({
        headerBuffer: fakeRiffWebp,
        totalSizeBytes: fakeRiffWebp.byteLength,
        declaredMime: "audio/wav",
        declaredFilename: "webp-disfarcado.wav",
      })
    ).toThrow(MediaInspectionError);

    const { service, storage } = createHarness();
    const imgBuf = await makeValidJpegBuffer(3);

    const auth = await service.authorizeUpload(
      {
        vulgo: "Mascara",
        pin: "Masc1234",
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
            size_bytes: fakeWav.length,
            filename: "falso.mp3",
          },
        ],
      },
      "203.0.113.94"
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
      fakeWav,
      "audio/mpeg"
    );

    await expect(
      service.finalizeArtworkSubmission(
        {
          upload_session_id: auth.upload_session_id,
          vulgo: "Mascara",
          pin: "Masc1234",
          is_new_participant: true,
          neighborhood_id: "nb-sp-sao-paulo-centro",
          title: "Áudio Falso",
          description: "",
        },
        "203.0.113.94"
      )
    ).rejects.toMatchObject({ status: 422, code: "INVALID_MAGIC_BYTES" });

    // Quarentena e bucket final 100% limpos (inclusive a imagem já processada antes do erro de áudio)
    expect(storage.buckets["iskra-media-quarantine"].size).toBe(0);
    expect(storage.buckets["iskra-media-public"].size).toBe(0);
  });

  it("4. POST /api/artworks e rotas correlatas NUNCA vazam erros internos do PostgREST/RPC (create_artwork_with_participant, p_pin_hash, schema cache)", async () => {
    const consoleErrorSpy = vi
      .spyOn(console, "error")
      .mockImplementation(() => {});

    const { service, storage, repository } = createHarness();
    const imgBuf = await makeValidJpegBuffer(4);

    // Simula erro real do PostgREST contendo nome da RPC e parâmetros internos sensíveis
    vi.spyOn(
      repository,
      "createArtworkWithParticipantAtomic"
    ).mockRejectedValueOnce(
      new Error(
        "Could not find the function public.create_artwork_with_participant(p_accent_color, p_participant_id, p_pin_hash, p_materials) in the schema cache"
      )
    );

    vi.spyOn(
      circulationServiceModule,
      "createProductionCirculationService"
    ).mockReturnValue(service);

    const auth = await service.authorizeUpload(
      {
        vulgo: "Blindado",
        pin: "Blin1234",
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
      "203.0.113.95"
    );
    await storage.uploadBuffer(
      "iskra-media-quarantine",
      auth.uploads[0].quarantine_path,
      imgBuf,
      "image/jpeg"
    );

    const { POST: postArtworks } = await import("@/app/api/artworks/route");
    const req = new Request("http://localhost:3000/api/artworks", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        "x-forwarded-for": "203.0.113.95",
      },
      body: JSON.stringify({
        upload_session_id: auth.upload_session_id,
        vulgo: "Blindado",
        pin: "Blin1234",
        is_new_participant: true,
        neighborhood_id: "nb-sp-sao-paulo-centro",
        title: "Teste Sanitização",
        description: "",
      }),
    });

    const res = await postArtworks(req);
    expect(res.status).toBe(500);
    const rawBody = await res.text();

    expect(rawBody).not.toContain("create_artwork_with_participant");
    expect(rawBody).not.toContain("p_pin_hash");
    expect(rawBody).not.toContain("p_participant_id");
    expect(rawBody).not.toContain("schema cache");

    const parsed = JSON.parse(rawBody) as { ok: boolean; message: string };
    expect(parsed.ok).toBe(false);
    expect(parsed.message).toContain(
      "Não foi possível concluir a publicação agora."
    );
    expect(consoleErrorSpy).toHaveBeenCalled();

    // Também garante limpeza dos arquivos após a falha simulada de RPC
    expect(storage.buckets["iskra-media-quarantine"].size).toBe(0);
    expect(storage.buckets["iskra-media-public"].size).toBe(0);

    // Rota correlata: POST /api/uploads/authorize também não vaza erro técnico interno
    vi.spyOn(repository, "consumeRateLimit").mockRejectedValueOnce(
      new Error("relation public.security_rate_limits does not exist (p_pin_hash)")
    );
    const { POST: postAuthorize } = await import(
      "@/app/api/uploads/authorize/route"
    );
    const authRes = await postAuthorize(
      new Request("http://localhost:3000/api/uploads/authorize", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          "x-forwarded-for": "203.0.113.95",
        },
        body: JSON.stringify({
          vulgo: "Blindado",
          pin: "Blin1234",
          is_new_participant: true,
          files: [
            {
              slot: "image",
              position: 0,
              mime_type: "image/jpeg",
              size_bytes: imgBuf.length,
            },
          ],
        }),
      })
    );
    expect(authRes.status).toBe(500);
    const authRaw = await authRes.text();
    expect(authRaw).not.toContain("security_rate_limits");
    expect(authRaw).not.toContain("p_pin_hash");
  });

  it("5. Verifica integridade das migrations 202612240001 e 202612240002 (50 MB, WAV, octet-stream só na quarentena e NOTIFY pgrst)", () => {
    const migrationsDir = path.resolve(
      import.meta.dirname,
      "../../../supabase/migrations"
    );
    const phase1DeltaSql = fs.readFileSync(
      path.join(migrationsDir, "202612240001_iskra_v46_phase1_delta.sql"),
      "utf8"
    );
    const audioStorageSql = fs.readFileSync(
      path.join(
        migrationsDir,
        "202612240002_iskra_v46_audio_storage_upgrade.sql"
      ),
      "utf8"
    );

    expect(phase1DeltaSql).toContain("NOTIFY pgrst, 'reload schema';");
    expect(phase1DeltaSql).toContain("DROP FUNCTION IF EXISTS");

    expect(audioStorageSql).toContain("file_size_limit = 52428800");
    expect(audioStorageSql).toContain("'audio/wav'");
    expect(audioStorageSql).toContain("'audio/x-wav'");
    expect(audioStorageSql).toContain("'audio/wave'");
    expect(audioStorageSql).toContain("'audio/vnd.wave'");
    expect(audioStorageSql).toContain("'audio/mpeg'");
    expect(audioStorageSql).toContain("'audio/mp3'");
    expect(audioStorageSql).toContain("'image/webp'");
    expect(audioStorageSql).toContain("'image/jpeg'");
    expect(audioStorageSql).toContain("'image/png'");
    expect(audioStorageSql).toContain("NOTIFY pgrst, 'reload schema';");

    // Garante que o literal SQL 'application/octet-stream' aparece APENAS no UPDATE de iskra-media-quarantine
    const [finalBucketsBlock, quarantineBlock] = audioStorageSql.split(
      "WHERE id IN ('iskra-media-public', 'iskra-media-private');"
    );
    expect(finalBucketsBlock).not.toContain("'application/octet-stream'");
    expect(quarantineBlock).toContain("'application/octet-stream'");
    expect(quarantineBlock).toContain("WHERE id = 'iskra-media-quarantine';");
  });
});
