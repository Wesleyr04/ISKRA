import fs from "node:fs";
import path from "node:path";
import sharp from "sharp";
import { describe, expect, it } from "vitest";
import { V4_MEDIA_LIMITS } from "@/domain/schemas/circulation.schema";
import {
  inspectAndReprocessImage,
  MediaInspectionError,
} from "@/lib/circulation/media-inspector";
import { computeDominioOverview } from "@/lib/dominio/ranking";
import {
  signSparkPassToken,
  verifySparkPassToken,
} from "@/lib/sparks/token";
import { SEED_NEIGHBORHOODS } from "@/repositories/memory/in-memory-circulation.repository";
import { DEFAULT_CITY_MAPS } from "@/repositories/memory/in-memory-dominio.repository";
import { InMemorySparksRepository } from "@/repositories/memory/in-memory-sparks.repository";
import {
  SparksService,
  SparksServiceError,
} from "@/services/sparks.service";

const HMAC_SECRET = "iskra-v4-spark-test-hmac-secret-32chars!!";
const NETWORK_SECRET = "iskra-v4-spark-test-net-secret-32chars!!";
const VISITOR_A = "a".repeat(64);
const VISITOR_B = "b".repeat(64);

function createSparksHarness() {
  const repository = new InMemorySparksRepository([
    { id: "art-001", slug: "vigilia-na-barra-funda", status: "published" },
    { id: "art-002", slug: "ecos-da-lapa", status: "published" },
  ]);
  const service = new SparksService({
    repository,
    sessionHmacSecret: HMAC_SECRET,
    networkSaltSecret: NETWORK_SECRET,
  });
  return { repository, service };
}

describe("ISKRA v4.4 — Faísca ISKRA (1..3) + Upload de JPEG Mobile Real", () => {
  it("rejeita reação sem cookie HMAC ou com cookie válido de outra obra", async () => {
    const { service } = createSparksHarness();

    await expect(
      service.setArtworkSparkLevel({
        slug: "vigilia-na-barra-funda",
        rawBody: { level: 1 },
        sparkPassToken: undefined,
        clientIp: "203.0.113.10",
      })
    ).rejects.toMatchObject({
      status: 403,
      code: "SPARK_TOKEN_REQUIRED",
    });

    // Token assinado para art-002 não pode reagir em art-001
    const tokenOtherArtwork = signSparkPassToken(
      {
        artwork_id: "art-002",
        qr_scan_id: "scan-other",
        visitor_hash: VISITOR_A,
        has_gps_verified: false,
        location_scope: "general",
      },
      HMAC_SECRET
    );

    await expect(
      service.setArtworkSparkLevel({
        slug: "vigilia-na-barra-funda",
        rawBody: { level: 2 },
        sparkPassToken: tokenOtherArtwork,
        clientIp: "203.0.113.10",
      })
    ).rejects.toMatchObject({
      status: 403,
      code: "SPARK_TOKEN_MISMATCH",
    });

    // Token adulterado ou expirado deve falhar na verificação
    expect(
      verifySparkPassToken(`${tokenOtherArtwork}00`, HMAC_SECRET)
    ).toBeNull();
    const expired = signSparkPassToken(
      {
        artwork_id: "art-001",
        qr_scan_id: null,
        visitor_hash: VISITOR_A,
        has_gps_verified: false,
        location_scope: "general",
      },
      HMAC_SECRET,
      Date.now() - 40 * 60 * 1000,
      30 * 60
    );
    expect(verifySparkPassToken(expired, HMAC_SECRET)).toBeNull();
  });

  it("aceita scan sem GPS, executa ciclo UPSERT 1 -> 2 -> 3 -> 0 sem duplicar visitor_hash e soma total_sparks corretamente", async () => {
    const { service, repository } = createSparksHarness();

    // Visitante A escaneou QR SEM GPS (`has_gps_verified: false`, `location_scope: "general"`)
    const tokenA = signSparkPassToken(
      {
        artwork_id: "art-001",
        qr_scan_id: "scan-a-nogps",
        visitor_hash: VISITOR_A,
        has_gps_verified: false,
        location_scope: "general",
      },
      HMAC_SECRET
    );

    const s1 = await service.setArtworkSparkLevel({
      slug: "vigilia-na-barra-funda",
      rawBody: { level: 1 },
      sparkPassToken: tokenA,
      clientIp: "203.0.113.11",
    });
    expect(s1.viewer_spark_level).toBe(1);
    expect(s1.summary.total_sparks).toBe(1);
    expect(s1.summary.unique_visitors).toBe(1);
    expect(repository.sparks.size).toBe(1);

    const s2 = await service.setArtworkSparkLevel({
      slug: "vigilia-na-barra-funda",
      rawBody: { level: 2 },
      sparkPassToken: tokenA,
      clientIp: "203.0.113.11",
    });
    expect(s2.viewer_spark_level).toBe(2);
    expect(s2.summary.total_sparks).toBe(2);
    expect(s2.summary.unique_visitors).toBe(1);
    expect(repository.sparks.size).toBe(1);

    const s3 = await service.setArtworkSparkLevel({
      slug: "vigilia-na-barra-funda",
      rawBody: { level: 3 },
      sparkPassToken: tokenA,
      clientIp: "203.0.113.11",
    });
    expect(s3.viewer_spark_level).toBe(3);
    expect(s3.summary.total_sparks).toBe(3);
    expect(s3.summary.unique_visitors).toBe(1);
    expect(repository.sparks.size).toBe(1);

    // Visitante B com GPS também acende nível 2 -> soma total = 5, unique_visitors = 2
    const tokenB = signSparkPassToken(
      {
        artwork_id: "art-001",
        qr_scan_id: "scan-b-gps",
        visitor_hash: VISITOR_B,
        has_gps_verified: true,
        location_scope: "neighborhood",
      },
      HMAC_SECRET
    );
    const sB = await service.setArtworkSparkLevel({
      slug: "vigilia-na-barra-funda",
      rawBody: { level: 2 },
      sparkPassToken: tokenB,
      clientIp: "203.0.113.12",
    });
    expect(sB.summary.total_sparks).toBe(5);
    expect(sB.summary.unique_visitors).toBe(2);
    expect(sB.summary.by_level).toEqual({ 1: 0, 2: 1, 3: 1 });

    // Visitante A toca novamente após nível 3 -> nível 0 remove sua linha
    const s0 = await service.setArtworkSparkLevel({
      slug: "vigilia-na-barra-funda",
      rawBody: { level: 0 },
      sparkPassToken: tokenA,
      clientIp: "203.0.113.11",
    });
    expect(s0.viewer_spark_level).toBe(0);
    expect(s0.summary.total_sparks).toBe(2);
    expect(s0.summary.unique_visitors).toBe(1);
    expect(repository.sparks.size).toBe(1);

    // Isolamento territorial: faíscas jamais alteram o cálculo do DOMÍNIO
    const dominioOverview = computeDominioOverview({
      month: "2026-12",
      scope: "br",
      scans: [],
      participants: [],
      neighborhoods: [...SEED_NEIGHBORHOODS],
      cityMaps: [...DEFAULT_CITY_MAPS],
      source: "preview",
    });
    expect(dominioOverview.influence_summary.territorial_influence).toBe(0);
    expect(dominioOverview.influence_summary.total_general_influence).toBe(0);
    expect(dominioOverview.rankings).toHaveLength(0);
  });

  it("valida segurança da migration SQL de public.artwork_sparks (UNIQUE, CHECK 1..3, bloqueio anon 42501 e sem IP bruto)", () => {
    const sqlPath = path.resolve(
      import.meta.dirname,
      "../../../supabase/migrations/202612200005_iskra_v4_artwork_sparks.sql"
    );
    const sql = fs.readFileSync(sqlPath, "utf8");

    expect(sql).toContain("CREATE TABLE IF NOT EXISTS public.artwork_sparks");
    expect(sql).toContain("spark_level smallint NOT NULL CHECK (spark_level BETWEEN 1 AND 3)");
    expect(sql).toContain("UNIQUE (artwork_id, visitor_hash)");
    expect(sql).toContain("ALTER TABLE public.artwork_sparks ENABLE ROW LEVEL SECURITY;");
    expect(sql).toContain("REVOKE ALL ON TABLE public.artwork_sparks FROM PUBLIC, anon, authenticated;");
    expect(sql).toContain("GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.artwork_sparks TO service_role;");
    expect(sql).toContain("USING (false)");
    expect(sql).not.toMatch(/\bip_address\b/i);
  });

  it("aceita JPEG real de alta resolução de celular (>4096px, progressivo, com EXIF e bytes finais extras) sem falso positivo e rejeita >20 MB", async () => {
    // Simula foto real de câmera Android ~17,3 MP (4800 x 3600) progressiva + EXIF + trailing MPF bytes após FF D9
    const highResJpeg = await sharp({
      create: {
        width: 4800,
        height: 3600,
        channels: 3,
        background: { r: 34, g: 31, b: 29 },
      },
    })
      .withMetadata({
        exif: {
          IFD0: {
            Make: "AndroidCamera",
            Model: "Pixel-Test",
            Copyright: "SENSITIVE-LOCATION-TAG",
          },
        },
      })
      .jpeg({ quality: 82, progressive: true })
      .toBuffer();

    const jpegWithTrailingMotionData = Buffer.concat([
      highResJpeg,
      Buffer.from("MPF_EXTRA_TRAILING_BYTES_ANDROID_CAMERA"),
    ]);

    const result = await inspectAndReprocessImage({
      buffer: jpegWithTrailingMotionData,
      declaredMime: "IMAGE/JPG", // case-insensitive + alias image/jpg
    });

    expect(result.mimeType).toBe("image/webp");
    expect(result.width).toBeLessThanOrEqual(
      V4_MEDIA_LIMITS.maxOutputImageDimensionPx
    );
    expect(result.height).toBeLessThanOrEqual(
      V4_MEDIA_LIMITS.maxOutputImageDimensionPx
    );
    expect(result.width).toBe(2560);
    expect(result.height).toBe(1920);

    const metaAfter = await sharp(result.buffer).metadata();
    expect(metaAfter.exif).toBeUndefined();
    expect(result.buffer.toString("latin1")).not.toContain(
      "SENSITIVE-LOCATION-TAG"
    );

    // Arquivo acima do teto de 20 MB é rejeitado claramente com FILE_TOO_LARGE
    const over20Mb = Buffer.alloc(V4_MEDIA_LIMITS.maxImageSizeBytes + 16, 0xff);
    await expect(
      inspectAndReprocessImage({ buffer: over20Mb, declaredMime: "image/jpeg" })
    ).rejects.toMatchObject({ code: "FILE_TOO_LARGE" });

    // JPEG truncado real continua sendo rejeitado com segurança
    const truncated = highResJpeg.subarray(0, 64);
    await expect(
      inspectAndReprocessImage({ buffer: truncated, declaredMime: "image/jpeg" })
    ).rejects.toBeInstanceOf(MediaInspectionError);
  });

  it("rejeita níveis de faísca fora de 0..3 via validação Zod", async () => {
    const { service } = createSparksHarness();
    const tokenA = signSparkPassToken(
      {
        artwork_id: "art-001",
        qr_scan_id: null,
        visitor_hash: VISITOR_A,
        has_gps_verified: false,
        location_scope: "general",
      },
      HMAC_SECRET
    );

    await expect(
      service.setArtworkSparkLevel({
        slug: "vigilia-na-barra-funda",
        rawBody: { level: 4 },
        sparkPassToken: tokenA,
        clientIp: "203.0.113.11",
      })
    ).rejects.toBeInstanceOf(SparksServiceError);
  });
});
