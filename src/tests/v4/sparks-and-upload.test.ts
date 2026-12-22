import fs from "node:fs";
import path from "node:path";
import sharp from "sharp";
import { afterEach, describe, expect, it, vi } from "vitest";
import { V4_MEDIA_LIMITS } from "@/domain/schemas/circulation.schema";
import {
  inspectAndReprocessImage,
  MediaInspectionError,
} from "@/lib/circulation/media-inspector";
import { computeDominioOverview } from "@/lib/dominio/ranking";
import { SEED_NEIGHBORHOODS } from "@/repositories/memory/in-memory-circulation.repository";
import { DEFAULT_CITY_MAPS } from "@/repositories/memory/in-memory-dominio.repository";
import { InMemorySparksRepository } from "@/repositories/memory/in-memory-sparks.repository";
import * as sparksServiceModule from "@/services/sparks.service";
import {
  MAX_SPARKS_PER_VISITOR,
  SparksService,
  SparksServiceError,
} from "@/services/sparks.service";

const revalidatePathMock = vi.fn();
const cookieGetMock = vi.fn();

vi.mock("next/cache", () => ({
  revalidatePath: (...args: unknown[]) => revalidatePathMock(...args),
}));

vi.mock("next/headers", () => ({
  cookies: async () => ({
    get: (name: string) => cookieGetMock(name),
  }),
}));

const VISITOR_SALT = "iskra-v4-spark-test-visitor-salt-32chars!!";
const NETWORK_SECRET = "iskra-v4-spark-test-net-secret-32chars!!";
const ARTWORK_UUID_1 = "11111111-1111-4111-8111-111111111111";
const ARTWORK_UUID_2 = "22222222-2222-4222-8222-222222222222";

function createSparksHarness() {
  const repository = new InMemorySparksRepository([
    {
      id: ARTWORK_UUID_1,
      slug: "vigilia-na-barra-funda",
      status: "published",
      sparks_count: 2,
      moral: 5,
    },
    {
      id: ARTWORK_UUID_2,
      slug: "ecos-da-lapa",
      status: "published",
      sparks_count: 0,
      moral: 0,
    },
  ]);
  const service = new SparksService({
    repository,
    visitorSalt: VISITOR_SALT,
    networkSaltSecret: NETWORK_SECRET,
  });
  return { repository, service };
}

describe("ISKRA v4.4 — Ignição / Brasa Contida (0..10 atômica, idempotência, rota HTTP e Upload JPEG Mobile)", () => {
  afterEach(() => {
    revalidatePathMock.mockReset();
    cookieGetMock.mockReset();
    vi.restoreAllMocks();
  });

  it("POST /api/obras/[slug]/spark persiste carga válida, define cookie HttpOnly iskra_vid, revalida rotas e retorna moral atualizada", async () => {
    const { service, repository } = createSparksHarness();
    cookieGetMock.mockReturnValue(undefined);
    vi.spyOn(
      sparksServiceModule,
      "createProductionSparksService"
    ).mockReturnValue(service);

    const { POST } = await import("@/app/api/obras/[slug]/spark/route");
    const req = new Request(
      `http://localhost:3000/api/obras/${ARTWORK_UUID_1}/spark`,
      {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          "x-forwarded-for": "203.0.113.10",
        },
        body: JSON.stringify({ targetCount: 4 }),
      }
    );

    const res = await POST(req, {
      params: Promise.resolve({ slug: ARTWORK_UUID_1 }),
    });
    expect(res.status).toBe(200);

    const body = await res.json();
    expect(body).toMatchObject({
      ok: true,
      artworkId: ARTWORK_UUID_1,
      slug: "vigilia-na-barra-funda",
      visitorCount: 4,
      maxPerVisitor: MAX_SPARKS_PER_VISITOR,
      appliedDelta: 4,
      sparksCount: 6,
      moral: 9,
      uniqueVisitors: 1,
    });

    // Cookie anônimo `iskra_vid` recém-gerado no servidor
    const setCookie = res.headers.get("set-cookie") ?? "";
    expect(setCookie).toContain("iskra_vid=");
    expect(setCookie).toContain("HttpOnly");
    expect(setCookie).toContain("Max-Age=31536000");
    expect(setCookie.toLowerCase()).toContain("samesite=lax");

    // Revalidação imediata das rotas públicas afetadas (incluindo Top 3 da Home)
    expect(revalidatePathMock).toHaveBeenCalledWith("/");
    expect(revalidatePathMock).toHaveBeenCalledWith("/obras");
    expect(revalidatePathMock).toHaveBeenCalledWith("/dominio");
    expect(revalidatePathMock).toHaveBeenCalledWith(
      "/obra/vigilia-na-barra-funda"
    );

    expect(repository.sparks.size).toBe(1);
    expect(repository.artworksById.get(ARTWORK_UUID_1)?.moral).toBe(9);
  });

  it("regra monotônica trata requisições paralelas idênticas (4 e 4) e fora de ordem (5 depois 3) sem inflar moral e respeitando teto 10", async () => {
    const { service, repository } = createSparksHarness();
    const visitorCookieA = "a".repeat(64);
    const visitorCookieB = "b".repeat(64);

    // Duas requisições idênticas com targetCount: 4 em paralelo -> delta total aplicado = 4 (nunca 8)
    const [r1, r2] = await Promise.all([
      service.applyArtworkIgnition({
        identifier: ARTWORK_UUID_2,
        rawBody: { targetCount: 4 },
        visitorCookieValue: visitorCookieA,
        clientIp: "203.0.113.11",
      }),
      service.applyArtworkIgnition({
        identifier: ARTWORK_UUID_2,
        rawBody: { targetCount: 4 },
        visitorCookieValue: visitorCookieA,
        clientIp: "203.0.113.11",
      }),
    ]);

    expect(r1.state.appliedDelta + r2.state.appliedDelta).toBe(4);
    expect(repository.artworksById.get(ARTWORK_UUID_2)?.moral).toBe(4);
    expect(repository.artworksById.get(ARTWORK_UUID_2)?.sparks_count).toBe(4);

    // Fora de ordem: chega 5 e depois chega um pacote atrasado com 3 -> 3 é ignorado (appliedDelta = 0)
    const r5 = await service.applyArtworkIgnition({
      identifier: "ecos-da-lapa",
      rawBody: { targetCount: 5 },
      visitorCookieValue: visitorCookieA,
      clientIp: "203.0.113.11",
    });
    expect(r5.state.visitorCount).toBe(5);
    expect(r5.state.appliedDelta).toBe(1);
    expect(r5.state.moral).toBe(5);

    const r3Late = await service.applyArtworkIgnition({
      identifier: "ecos-da-lapa",
      rawBody: { targetCount: 3 },
      visitorCookieValue: visitorCookieA,
      clientIp: "203.0.113.11",
    });
    expect(r3Late.state.visitorCount).toBe(5);
    expect(r3Late.state.appliedDelta).toBe(0);
    expect(r3Late.state.moral).toBe(5);

    // Evolui até o teto 10 e tenta repetir 10 -> aplicado apenas delta restante (5) e depois 0
    const r10 = await service.applyArtworkIgnition({
      identifier: ARTWORK_UUID_2,
      rawBody: { targetCount: 10 },
      visitorCookieValue: visitorCookieA,
      clientIp: "203.0.113.11",
    });
    expect(r10.state.visitorCount).toBe(10);
    expect(r10.state.appliedDelta).toBe(5);
    expect(r10.state.moral).toBe(10);

    const r10Repeat = await service.applyArtworkIgnition({
      identifier: ARTWORK_UUID_2,
      rawBody: { targetCount: 10 },
      visitorCookieValue: visitorCookieA,
      clientIp: "203.0.113.11",
    });
    expect(r10Repeat.state.visitorCount).toBe(10);
    expect(r10Repeat.state.appliedDelta).toBe(0);
    expect(r10Repeat.state.moral).toBe(10);

    // Segundo visitante independente soma normalmente até 10 sobre a mesma obra
    const rVisitorB = await service.applyArtworkIgnition({
      identifier: ARTWORK_UUID_2,
      rawBody: { targetCount: 7 },
      visitorCookieValue: visitorCookieB,
      clientIp: "203.0.113.12",
    });
    expect(rVisitorB.state.visitorCount).toBe(7);
    expect(rVisitorB.state.appliedDelta).toBe(7);
    expect(rVisitorB.state.sparksCount).toBe(17);
    expect(rVisitorB.state.moral).toBe(17);
    expect(rVisitorB.state.uniqueVisitors).toBe(2);

    // Isolamento territorial: ignições jamais alteram o cálculo geográfico do DOMÍNIO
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
    expect(dominioOverview.rankings).toHaveLength(0);
  });

  it("rejeita payloads inválidos (targetCount 99, 0, negativo ou campos extras como visitorHash/moral) com HTTP 400", async () => {
    const { service } = createSparksHarness();
    cookieGetMock.mockReturnValue(undefined);
    vi.spyOn(
      sparksServiceModule,
      "createProductionSparksService"
    ).mockReturnValue(service);

    const { POST } = await import("@/app/api/obras/[slug]/spark/route");

    const invalidBodies = [
      { targetCount: 99 },
      { targetCount: 0 },
      { targetCount: -3 },
      { targetCount: 2.5 },
      { targetCount: 3, visitorHash: "forged-hash" },
      { targetCount: 3, moral: 9999 },
      { targetCount: 3, delta: 10 },
    ];

    for (const payload of invalidBodies) {
      const req = new Request(
        `http://localhost:3000/api/obras/${ARTWORK_UUID_1}/spark`,
        {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify(payload),
        }
      );
      const res = await POST(req, {
        params: Promise.resolve({ slug: ARTWORK_UUID_1 }),
      });
      expect(res.status).toBe(400);
      const json = await res.json();
      expect(json.ok).toBe(false);
    }

    // Obra inexistente retorna HTTP 404
    await expect(
      service.applyArtworkIgnition({
        identifier: "obra-inexistente-xyz",
        rawBody: { targetCount: 2 },
        visitorCookieValue: undefined,
        clientIp: "203.0.113.10",
      })
    ).rejects.toBeInstanceOf(SparksServiceError);
  });

  it("valida segurança e atomicidade da migration SQL de Ignição (202612210001) e da migration base (202612200005)", () => {
    const legacySqlPath = path.resolve(
      import.meta.dirname,
      "../../../supabase/migrations/202612200005_iskra_v4_artwork_sparks.sql"
    );
    const legacySql = fs.readFileSync(legacySqlPath, "utf8");
    expect(legacySql).toContain("CREATE TABLE IF NOT EXISTS public.artwork_sparks");
    expect(legacySql).toContain("ALTER TABLE public.artwork_sparks ENABLE ROW LEVEL SECURITY;");

    const atomicSqlPath = path.resolve(
      import.meta.dirname,
      "../../../supabase/migrations/202612210001_iskra_v4_ignition_sparks_atomic.sql"
    );
    const atomicSql = fs.readFileSync(atomicSqlPath, "utf8");

    expect(atomicSql).toContain("ADD COLUMN IF NOT EXISTS sparks_count");
    expect(atomicSql).toContain("ADD COLUMN IF NOT EXISTS moral");
    expect(atomicSql).toContain("CHECK (spark_count >= 0 AND spark_count <= 10)");
    expect(atomicSql).toContain("UNIQUE (artwork_id, visitor_hash)");
    expect(atomicSql).toContain(
      "CREATE OR REPLACE FUNCTION public.set_artwork_visitor_sparks"
    );
    expect(atomicSql).toContain("SECURITY DEFINER");
    expect(atomicSql).toContain("SET search_path = public");
    expect(atomicSql).toContain("FOR UPDATE;");
    expect(atomicSql).toContain(
      "v_clamped_target := LEAST(GREATEST(COALESCE(p_target_count, 0), 0), 10);"
    );
    expect(atomicSql).toContain(
      "v_new_count := GREATEST(v_current_count, v_clamped_target);"
    );
    expect(atomicSql).toContain(
      "REVOKE ALL ON TABLE public.artwork_sparks FROM PUBLIC, anon, authenticated;"
    );
    expect(atomicSql).toContain(
      "REVOKE INSERT, UPDATE, DELETE ON TABLE public.artworks FROM PUBLIC, anon;"
    );
    expect(atomicSql).toContain(
      "REVOKE ALL ON FUNCTION public.set_artwork_visitor_sparks(uuid, text, integer)"
    );
    expect(atomicSql).toContain("TO service_role;");
    expect(atomicSql).not.toMatch(/\bip_address\b/i);
  });

  it("aceita JPEG real de alta resolução de celular (>4096px, progressivo, com EXIF e bytes finais extras) sem falso positivo e rejeita >20 MB", async () => {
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
      declaredMime: "IMAGE/JPG",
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

    const over20Mb = Buffer.alloc(V4_MEDIA_LIMITS.maxImageSizeBytes + 16, 0xff);
    await expect(
      inspectAndReprocessImage({ buffer: over20Mb, declaredMime: "image/jpeg" })
    ).rejects.toMatchObject({ code: "FILE_TOO_LARGE" });

    const truncated = highResJpeg.subarray(0, 64);
    await expect(
      inspectAndReprocessImage({ buffer: truncated, declaredMime: "image/jpeg" })
    ).rejects.toBeInstanceOf(MediaInspectionError);
  });
});
