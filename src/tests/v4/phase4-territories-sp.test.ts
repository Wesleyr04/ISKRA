import fs from "node:fs";
import path from "node:path";
import { describe, expect, it } from "vitest";
import {
  InMemoryCirculationRepository,
  InMemoryCirculationStorage,
} from "@/repositories/memory/in-memory-circulation.repository";
import { InMemoryDominioRepository } from "@/repositories/memory/in-memory-dominio.repository";

/**
 * Parser leve de WKT MULTIPOLYGON para validar geometricamente (point-in-polygon)
 * os lotes SQL reais gerados a partir de SP_bairros_CD2022.zip e SP_Municipios_2025.zip.
 */
function parseMultiPolygonWkt(wkt: string): number[][][][] {
  const inner = wkt.replace(/^MULTIPOLYGON\s*\(\s*/, "").replace(/\s*\)\s*$/, "");
  const polygons: number[][][][] = [];
  // Divide polígonos no nível ((...)),((...))
  let depth = 0;
  let start = 0;
  const polyChunks: string[] = [];
  for (let i = 0; i < inner.length; i++) {
    const ch = inner[i];
    if (ch === "(") depth++;
    else if (ch === ")") {
      depth--;
      if (depth === 0) {
        polyChunks.push(inner.slice(start, i + 1).trim());
        start = i + 2; // pula vírgula
      }
    }
  }

  for (const chunk of polyChunks) {
    const cleaned = chunk.replace(/^\(\(/, "").replace(/\)\)$/, "");
    const ringStrings = cleaned.split(/\)\s*,\s*\(/);
    const rings: number[][][] = ringStrings.map((rs) =>
      rs
        .split(",")
        .map((pair) => pair.trim().split(/\s+/).map(Number))
        .filter((xy) => xy.length === 2 && !Number.isNaN(xy[0]) && !Number.isNaN(xy[1]))
    );
    polygons.push(rings);
  }
  return polygons;
}

function pointInRing(lng: number, lat: number, ring: number[][]): boolean {
  let inside = false;
  for (let i = 0, j = ring.length - 1; i < ring.length; j = i++) {
    const [xi, yi] = ring[i];
    const [xj, yj] = ring[j];
    const intersect =
      yi > lat !== yj > lat &&
      lng < ((xj - xi) * (lat - yi)) / (yj - yi + 1e-15) + xi;
    if (intersect) inside = !inside;
  }
  return inside;
}

function pointInMultiPolygon(
  lng: number,
  lat: number,
  multiPoly: number[][][][]
): boolean {
  for (const poly of multiPoly) {
    if (poly.length === 0) continue;
    const inOuter = pointInRing(lng, lat, poly[0]);
    if (!inOuter) continue;
    let inHole = false;
    for (let h = 1; h < poly.length; h++) {
      if (pointInRing(lng, lat, poly[h])) {
        inHole = true;
        break;
      }
    }
    if (!inHole) return true;
  }
  return false;
}

function readAllBatchSql(dirRel: string): { file: string; bytes: number; content: string }[] {
  const fullDir = path.resolve(process.cwd(), dirRel);
  return fs
    .readdirSync(fullDir)
    .filter((f) => f.endsWith(".sql"))
    .sort()
    .map((file) => {
      const content = fs.readFileSync(path.join(fullDir, file), "utf8");
      return { file, bytes: Buffer.byteLength(content, "utf8"), content };
    });
}

describe("ISKRA v4.4 — Malhas SP (58 cidades CD2022 + 645 municípios IBGE 2025) e Prioridade Territorial", () => {
  it("enforces strict priority neighborhood > city > state in territory resolution", async () => {
    const storage = new InMemoryCirculationStorage();
    const coreRepo = new InMemoryCirculationRepository(storage);
    const dominioRepo = new InMemoryDominioRepository(coreRepo);

    // Adiciona Ribeirão Preto (bairro + município), Guaíra, Barretos, Colina e Franca (município)
    coreRepo.neighborhoods.set("nb-sp-ribeirao-preto-centro", {
      id: "nb-sp-ribeirao-preto-centro",
      state_code: "SP",
      city_name: "Ribeirão Preto",
      city_slug: "ribeirao-preto",
      name: "Subsetor Central - 1 (C-1)",
      slug: "subsetor-central-1-c-1",
      svg_region_id: "sp-ribeirao-preto-subsetor-central-1-c-1",
      active: true,
      display_order: 1,
      created_at: "2026-12-20T00:00:00.000Z",
    });

    dominioRepo.boundaries.push(
      {
        id: "tb-nb-rp-centro",
        territory_type: "neighborhood",
        state_code: "SP",
        city_slug: "ribeirao-preto",
        neighborhood_id: "nb-sp-ribeirao-preto-centro",
        bbox: [-47.825, -21.19, -47.795, -21.165],
        active: true,
      },
      {
        id: "tb-city-rp",
        territory_type: "city",
        state_code: "SP",
        city_slug: "ribeirao-preto",
        neighborhood_id: null,
        bbox: [-47.96, -21.31, -47.65, -21.08],
        active: true,
      },
      {
        id: "tb-city-guaira",
        territory_type: "city",
        state_code: "SP",
        city_slug: "guaira",
        neighborhood_id: null,
        bbox: [-48.55, -20.52, -48.14, -20.08],
        active: true,
      },
      {
        id: "tb-city-barretos",
        territory_type: "city",
        state_code: "SP",
        city_slug: "barretos",
        neighborhood_id: null,
        bbox: [-48.82, -20.65, -48.32, -20.38],
        active: true,
      },
      {
        id: "tb-city-colina",
        territory_type: "city",
        state_code: "SP",
        city_slug: "colina",
        neighborhood_id: null,
        bbox: [-48.72, -20.84, -48.41, -20.66],
        active: true,
      },
      {
        id: "tb-city-franca",
        territory_type: "city",
        state_code: "SP",
        city_slug: "franca",
        neighborhood_id: null,
        bbox: [-47.55, -20.68, -47.25, -20.4],
        active: true,
      }
    );

    // 1) Ponto urbano em Ribeirão Preto -> prioridade 1: neighborhood (acima de city e state)
    const rpUrban = await dominioRepo.resolveTerritoryFromCoordinates(-21.1775, -47.8103);
    expect(rpUrban).toEqual({
      location_scope: "neighborhood",
      detected_neighborhood_id: "nb-sp-ribeirao-preto-centro",
      detected_city_slug: "ribeirao-preto",
      detected_state_code: "SP",
    });

    // 2) Ponto fora dos bairros em Ribeirão Preto -> fallback automático para city
    const rpRural = await dominioRepo.resolveTerritoryFromCoordinates(-21.28, -47.70);
    expect(rpRural).toEqual({
      location_scope: "city",
      detected_neighborhood_id: null,
      detected_city_slug: "ribeirao-preto",
      detected_state_code: "SP",
    });

    // 3) Pontos em Guaíra, Barretos, Colina e Franca -> fallback municipal (`city`)
    const cityCases: Array<[string, number, number]> = [
      ["guaira", -20.3186, -48.3114],
      ["barretos", -20.5572, -48.5678],
      ["colina", -20.7136, -48.5411],
      ["franca", -20.5386, -47.4008],
    ];

    for (const [expectedSlug, lat, lng] of cityCases) {
      const resolved = await dominioRepo.resolveTerritoryFromCoordinates(lat, lng);
      expect(resolved).toEqual({
        location_scope: "city",
        detected_neighborhood_id: null,
        detected_city_slug: expectedSlug,
        detected_state_code: "SP",
      });
    }
  });

  it("verifies real generated WKT polygons contain actual coordinates of Ribeirão Preto, Guaíra, Barretos, Colina, Franca, and São Paulo", () => {
    const munBatches = readAllBatchSql("supabase/seed/sp_municipios_batches");
    const munSqlAll = munBatches.map((b) => b.content).join("\n");

    const extractCityWkt = (citySlug: string): string | null => {
      const regex = new RegExp(
        `VALUES \\('city', 'SP', '${citySlug}', NULL,[\\s\\S]*?ST_GeomFromText\\('(MULTIPOLYGON\\([^']+\\))', 4326\\)`,
        "m"
      );
      return munSqlAll.match(regex)?.[1] ?? null;
    };

    const cityChecks: Array<{ slug: string; lat: number; lng: number }> = [
      { slug: "ribeirao-preto", lat: -21.1775, lng: -47.8103 },
      { slug: "guaira", lat: -20.3186, lng: -48.3114 },
      { slug: "barretos", lat: -20.5572, lng: -48.5678 },
      { slug: "colina", lat: -20.7136, lng: -48.5411 },
      { slug: "franca", lat: -20.5386, lng: -47.4008 },
      { slug: "sao-paulo", lat: -23.5505, lng: -46.6333 },
    ];

    for (const c of cityChecks) {
      const wkt = extractCityWkt(c.slug);
      expect(wkt, `WKT municipal ausente para ${c.slug}`).not.toBeNull();
      const multi = parseMultiPolygonWkt(wkt!);
      expect(
        pointInMultiPolygon(c.lng, c.lat, multi),
        `Coordenada oficial (${c.lat}, ${c.lng}) fora do polígono municipal de ${c.slug}`
      ).toBe(true);
    }

    // Verifica que o centro de Ribeirão Preto também cai em um polígono de BAIRRO gerado em sp_cd2022_batches
    const cdBatches = readAllBatchSql("supabase/seed/sp_cd2022_batches");
    const cdSqlAll = cdBatches.map((b) => b.content).join("\n");
    const rpNbRegex =
      /SELECT 'neighborhood', 'SP', 'ribeirao-preto', n\.id,[\s\S]*?ST_GeomFromText\('(MULTIPOLYGON\([^']+\))', 4326\)/g;
    let rpMatch: RegExpExecArray | null;
    let rpNbCount = 0;
    let rpUrbanMatchedNeighborhood = false;

    while ((rpMatch = rpNbRegex.exec(cdSqlAll)) !== null) {
      rpNbCount++;
      const multi = parseMultiPolygonWkt(rpMatch[1]);
      if (pointInMultiPolygon(-47.8103, -21.1775, multi)) {
        rpUrbanMatchedNeighborhood = true;
      }
    }

    expect(rpNbCount).toBe(55);
    expect(rpUrbanMatchedNeighborhood).toBe(true);
  });

  it("verifies São Sebastião duplicate 'Olaria' is disambiguated without losing areas and all batches are Free-Plan safe (<500 KB)", () => {
    const ssJson = JSON.parse(
      fs.readFileSync(
        path.resolve(process.cwd(), "public", "maps", "sp-sao-sebastiao.json"),
        "utf8"
      )
    ) as { regions: { id: string; code: string; label: string }[] };

    expect(ssJson.regions).toHaveLength(37);
    const codes = new Set(ssJson.regions.map((r) => r.code));
    expect(codes.size).toBe(37);
    expect(codes.has("olaria-sao-sebastiao")).toBe(true);
    expect(codes.has("olaria-sao-francisco-da-praia")).toBe(true);

    const cdBatches = readAllBatchSql("supabase/seed/sp_cd2022_batches");
    const munBatches = readAllBatchSql("supabase/seed/sp_municipios_batches");

    expect(cdBatches.length).toBeGreaterThanOrEqual(8);
    expect(munBatches.length).toBeGreaterThanOrEqual(7);

    // Verifica tamanho seguro (< 500 KB), BEGIN/COMMIT, extensions.* e ON CONFLICT em todos os 19 lotes
    for (const batch of [...cdBatches, ...munBatches]) {
      expect(batch.bytes, `${batch.file} excedeu 500 KB`).toBeLessThan(500 * 1024);
      expect(batch.content).toContain("BEGIN;");
      expect(batch.content).toContain("COMMIT;");
      expect(batch.content).toContain("extensions.ST_Multi(extensions.ST_MakeValid(");
      expect(batch.content).toContain("ON CONFLICT");
      expect(batch.content).not.toContain("MULTIPOLYGON()");
    }

    // Garante que SP/sao-paulo da Fase 2 não foi sobrescrito pelos lotes de bairros CD2022
    const cdAll = cdBatches.map((b) => b.content).join("\n");
    expect(cdAll).not.toContain("'SP', 'sao-paulo'");

    // Garante que a migration 0004 protege a RPC com SECURITY DEFINER, search_path vazio e REVOKE
    const mig0004 = fs.readFileSync(
      path.resolve(
        process.cwd(),
        "supabase",
        "migrations",
        "202612200004_iskra_v4_territory_boundaries_uniqueness.sql"
      ),
      "utf8"
    );
    expect(mig0004).toContain("ux_territory_boundaries_city");
    expect(mig0004).toContain("ux_territory_boundaries_neighborhood");
    expect(mig0004).toContain("SET search_path = ''");
    expect(mig0004).toContain("SECURITY DEFINER");
    expect(mig0004).toContain("extensions.ST_Covers");
    expect(mig0004).toContain("REVOKE ALL ON FUNCTION public.resolve_territory_from_point");
    expect(mig0004).toContain("GRANT EXECUTE ON FUNCTION public.resolve_territory_from_point");

    // Garante remoção do antigo seed parcial de 11 cidades
    expect(
      fs.existsSync(
        path.resolve(
          process.cwd(),
          "supabase",
          "seed",
          "iskra_v4_sp_bairros_cd2022_seed.sql"
        )
      )
    ).toBe(false);
  });
});
