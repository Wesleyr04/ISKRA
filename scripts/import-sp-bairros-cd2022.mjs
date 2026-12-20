#!/usr/bin/env node
/**
 * ISKRA v4.4 — Importador e Otimizador de Geometrias Territoriais (IBGE CD2022)
 *
 * Lê o Shapefile oficial `arquivos para mapas/SP_bairros_CD2022.zip` (GCS_SIRGAS_2000 / UTF-8)
 * sem dependências externas pesadas e gera:
 *   1. Arquivos vetoriais SVG/JSON ultraleves para mobile em `public/maps/sp-<city_slug>.json`
 *   2. Seed SQL idempotente em `supabase/seed/iskra_v4_sp_bairros_cd2022_seed.sql`
 *      sincronizando `public.neighborhoods`, `public.territory_boundaries` (PostGIS em `extensions`)
 *      e `public.city_maps` (`svg_asset_path` + `map_active`).
 *
 * Uso:
 *   node scripts/import-sp-bairros-cd2022.mjs
 *   node scripts/import-sp-bairros-cd2022.mjs --cities=santos,guarulhos,osasco
 *   node scripts/import-sp-bairros-cd2022.mjs --cities=all
 */

import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { execFileSync } from "node:child_process";

const REPO_ROOT = process.cwd();
const DEFAULT_ZIP_PATH = path.resolve(
  REPO_ROOT,
  "arquivos para mapas",
  "SP_bairros_CD2022.zip"
);
const PUBLIC_MAPS_DIR = path.resolve(REPO_ROOT, "public", "maps");
const OUTPUT_SQL_PATH = path.resolve(
  REPO_ROOT,
  "supabase",
  "seed",
  "iskra_v4_sp_bairros_cd2022_seed.sql"
);

// Conjunto prioritário (Grande SP, ABC, Litoral e polos paulistas presentes no CD2022)
// Nota: o IBGE CD2022 não publica camada de bairros para São Paulo capital (apenas distritos).
const DEFAULT_PRIORITY_CITIES = [
  "santo-andre",
  "sao-bernardo-do-campo",
  "sao-caetano-do-sul",
  "diadema",
  "guarulhos",
  "osasco",
  "barueri",
  "maua",
  "santos",
  "sao-jose-dos-campos",
  "ribeirao-preto",
];

function slugify(value) {
  return String(value ?? "")
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-+|-+$/g, "")
    .replace(/-{2,}/g, "-");
}

function buildSvgRegionId(stateCode, citySlug, neighborhoodSlug) {
  const base = `${stateCode.toLowerCase()}-${citySlug}-${neighborhoodSlug}`;
  if (base.length <= 80) return base;
  // Hash FNV-1a curto para preservar unicidade abaixo do limite de 80 chars
  let h = 2166136261;
  for (let i = 0; i < base.length; i++) {
    h = Math.imul(h ^ base.charCodeAt(i), 16777619);
  }
  const suffix = (h >>> 0).toString(36).slice(0, 6);
  return `${base.slice(0, 73)}-${suffix}`.replace(/-+$/, "");
}

function escapeSql(value) {
  return String(value).replace(/'/g, "''");
}

function parseDbf(dbfBuf) {
  const numRecords = dbfBuf.readUInt32LE(4);
  const headerBytes = dbfBuf.readUInt16LE(8);
  const recordBytes = dbfBuf.readUInt16LE(10);

  const fields = [];
  let offset = 32;
  while (offset < headerBytes && dbfBuf[offset] !== 0x0d) {
    const name = dbfBuf
      .subarray(offset, offset + 11)
      .toString("ascii")
      .replace(/\0+$/, "");
    const length = dbfBuf[offset + 16];
    fields.push({ name, length });
    offset += 32;
  }

  const rows = [];
  for (let i = 0; i < numRecords; i++) {
    const recOffset = headerBytes + i * recordBytes;
    const deleted = dbfBuf[recOffset] === 0x2a;
    let pos = recOffset + 1;
    const row = { _deleted: deleted };
    for (const f of fields) {
      row[f.name] = dbfBuf.subarray(pos, pos + f.length).toString("utf8").trim();
      pos += f.length;
    }
    rows.push(row);
  }
  return rows;
}

function parseShpPolygons(shpBuf) {
  const geometries = [];
  let offset = 100; // Main file header is 100 bytes
  while (offset + 8 <= shpBuf.length) {
    const contentLengthWords = shpBuf.readInt32BE(offset + 4);
    const contentStart = offset + 8;
    const contentBytes = contentLengthWords * 2;
    const shapeType = shpBuf.readInt32LE(contentStart);

    if (shapeType === 5) {
      // Polygon (supports multiple rings)
      const numParts = shpBuf.readInt32LE(contentStart + 36);
      const numPoints = shpBuf.readInt32LE(contentStart + 40);
      const parts = [];
      let pos = contentStart + 44;
      for (let p = 0; p < numParts; p++) {
        parts.push(shpBuf.readInt32LE(pos));
        pos += 4;
      }

      const points = [];
      for (let i = 0; i < numPoints; i++) {
        const x = shpBuf.readDoubleLE(pos);
        const y = shpBuf.readDoubleLE(pos + 8);
        points.push([x, y]);
        pos += 16;
      }

      const rings = [];
      for (let p = 0; p < numParts; p++) {
        const start = parts[p];
        const end = p + 1 < numParts ? parts[p + 1] : numPoints;
        const ring = points.slice(start, end);
        if (ring.length >= 4) rings.push(ring);
      }
      geometries.push(rings);
    } else {
      geometries.push([]);
    }

    offset = contentStart + contentBytes;
  }
  return geometries;
}

function ringSignedArea(ring) {
  let area = 0;
  for (let i = 0; i < ring.length - 1; i++) {
    const [x1, y1] = ring[i];
    const [x2, y2] = ring[i + 1];
    area += x1 * y2 - x2 * y1;
  }
  return area / 2;
}

function perpDistSq(pt, a, b) {
  const dx = b[0] - a[0];
  const dy = b[1] - a[1];
  if (dx === 0 && dy === 0) {
    const px = pt[0] - a[0];
    const py = pt[1] - a[1];
    return px * px + py * py;
  }
  const t = Math.max(
    0,
    Math.min(1, ((pt[0] - a[0]) * dx + (pt[1] - a[1]) * dy) / (dx * dx + dy * dy))
  );
  const projX = a[0] + t * dx;
  const projY = a[1] + t * dy;
  const ex = pt[0] - projX;
  const ey = pt[1] - projY;
  return ex * ex + ey * ey;
}

function simplifyLineRdp(points, epsilon) {
  if (points.length <= 2) return points;
  const epsSq = epsilon * epsilon;
  const keep = new Uint8Array(points.length);
  keep[0] = 1;
  keep[points.length - 1] = 1;

  const stack = [[0, points.length - 1]];
  while (stack.length > 0) {
    const [start, end] = stack.pop();
    let maxDistSq = 0;
    let index = -1;
    for (let i = start + 1; i < end; i++) {
      const d = perpDistSq(points[i], points[start], points[end]);
      if (d > maxDistSq) {
        maxDistSq = d;
        index = i;
      }
    }
    if (maxDistSq > epsSq && index !== -1) {
      keep[index] = 1;
      stack.push([start, index], [index, end]);
    }
  }

  const out = [];
  for (let i = 0; i < points.length; i++) {
    if (keep[i]) out.push(points[i]);
  }
  return out;
}

function simplifyRing(ring, epsilon) {
  if (ring.length <= 5) return ring;
  const open = ring.slice(0, -1);
  const mid = Math.floor(open.length / 2);
  const firstHalf = simplifyLineRdp(open.slice(0, mid + 1), epsilon);
  const secondHalf = simplifyLineRdp(
    [...open.slice(mid), open[0]],
    epsilon
  );
  const merged = [...firstHalf.slice(0, -1), ...secondHalf];
  if (merged.length < 4) {
    // fallback seguro: 4 pontos espaçados + fechamento
    const step = Math.max(1, Math.floor(open.length / 4));
    const safe = [open[0], open[step], open[step * 2], open[step * 3]].filter(Boolean);
    safe.push(safe[0]);
    return safe;
  }
  const first = merged[0];
  const last = merged[merged.length - 1];
  if (first[0] !== last[0] || first[1] !== last[1]) {
    merged.push([first[0], first[1]]);
  }
  return merged;
}

function pointInRing(pt, ring) {
  let inside = false;
  const [x, y] = pt;
  for (let i = 0, j = ring.length - 1; i < ring.length; j = i++) {
    const [xi, yi] = ring[i];
    const [xj, yj] = ring[j];
    const intersect =
      yi > y !== yj > y && x < ((xj - xi) * (y - yi)) / (yj - yi + 1e-15) + xi;
    if (intersect) inside = !inside;
  }
  return inside;
}

/**
 * Organiza anéis de um Shapefile em MultiPolygon (outer rings + holes).
 * No padrão Shapefile, anéis externos têm área com sinal negativa (horário)
 * e buracos têm área positiva (anti-horário).
 */
function ringsToMultiPolygon(rings) {
  const outers = [];
  const holes = [];

  for (const ring of rings) {
    const area = ringSignedArea(ring);
    if (Math.abs(area) < 1e-11) continue;
    if (area < 0) {
      outers.push({ outer: ring, holes: [] });
    } else {
      holes.push(ring);
    }
  }

  // Fallback se algum polígono veio com orientação invertida
  if (outers.length === 0 && holes.length > 0) {
    for (const h of holes) {
      outers.push({ outer: [...h].reverse(), holes: [] });
    }
    return outers;
  }

  for (const hole of holes) {
    const sample = hole[0];
    const parent = outers.find((o) => pointInRing(sample, o.outer));
    if (parent) {
      parent.holes.push(hole);
    } else {
      outers.push({ outer: [...hole].reverse(), holes: [] });
    }
  }
  return outers;
}

function multiPolygonToWkt(polygons, decimals = 5) {
  const fmt = (n) => Number(n.toFixed(decimals));
  const polyStrings = [];
  for (const poly of polygons) {
    const outerSimple = simplifyRing(poly.outer, 0.00022);
    if (outerSimple.length < 4) continue;
    const ringsWkt = [
      `(${outerSimple.map(([x, y]) => `${fmt(x)} ${fmt(y)}`).join(",")})`,
    ];
    for (const hole of poly.holes) {
      const holeSimple = simplifyRing(hole, 0.00022);
      if (holeSimple.length >= 4) {
        ringsWkt.push(
          `(${holeSimple.map(([x, y]) => `${fmt(x)} ${fmt(y)}`).join(",")})`
        );
      }
    }
    polyStrings.push(`(${ringsWkt.join(",")})`);
  }
  return `MULTIPOLYGON(${polyStrings.join(",")})`;
}

function buildCitySvgJson(cityMeta, neighborhoods) {
  // Calcula bbox geográfica da cidade com correção cos(lat)
  let minX = Infinity,
    maxX = -Infinity,
    minY = Infinity,
    maxY = -Infinity;
  let latSum = 0,
    latCount = 0;

  for (const nb of neighborhoods) {
    for (const poly of nb.polygons) {
      for (const [lon, lat] of poly.outer) {
        if (lon < minX) minX = lon;
        if (lon > maxX) maxX = lon;
        if (lat < minY) minY = lat;
        if (lat > maxY) maxY = lat;
        latSum += lat;
        latCount++;
      }
    }
  }

  const avgLatRad = ((latSum / Math.max(1, latCount)) * Math.PI) / 180;
  const cosLat = Math.cos(avgLatRad);

  const geoW = Math.max(1e-6, (maxX - minX) * cosLat);
  const geoH = Math.max(1e-6, maxY - minY);

  const vbW = 560;
  const vbH = 440;
  const pad = 18;
  const scale = Math.min((vbW - pad * 2) / geoW, (vbH - pad * 2) / geoH);
  const drawW = geoW * scale;
  const drawH = geoH * scale;
  const offsetX = (vbW - drawW) / 2;
  const offsetY = (vbH - drawH) / 2;

  const project = ([lon, lat]) => [
    offsetX + (lon - minX) * cosLat * scale,
    offsetY + (maxY - lat) * scale,
  ];

  const regions = [];
  for (const nb of neighborhoods) {
    const pathParts = [];
    let bestArea = -1;
    let cx = vbW / 2;
    let cy = vbH / 2;

    for (const poly of nb.polygons) {
      const projectedOuter = poly.outer.map(project);
      const simplifiedOuter = simplifyRing(projectedOuter, 1.35);
      if (simplifiedOuter.length < 4) continue;

      const area = Math.abs(ringSignedArea(simplifiedOuter));
      if (area > bestArea) {
        bestArea = area;
        // Centroide aproximado do maior anel externo
        let sx = 0,
          sy = 0;
        const n = simplifiedOuter.length - 1;
        for (let i = 0; i < n; i++) {
          sx += simplifiedOuter[i][0];
          sy += simplifiedOuter[i][1];
        }
        cx = Number((sx / n).toFixed(1));
        cy = Number((sy / n).toFixed(1));
      }

      const cmds = simplifiedOuter
        .slice(0, -1)
        .map(
          ([x, y], idx) =>
            `${idx === 0 ? "M" : "L"}${x.toFixed(1)},${y.toFixed(1)}`
        )
        .join(" ");
      pathParts.push(`${cmds} Z`);
    }

    if (pathParts.length === 0) continue;
    regions.push({
      id: nb.svgRegionId,
      code: nb.slug,
      label: nb.name,
      d: pathParts.join(" "),
      cx,
      cy,
    });
  }

  return {
    key: `SP:${cityMeta.citySlug}`,
    title: `${cityMeta.cityName} (SP) — Bairros IBGE CD2022`,
    viewBox: `0 0 ${vbW} ${vbH}`,
    source: "IBGE Censo Demográfico 2022 (SP_bairros_CD2022)",
    regions,
  };
}

function main() {
  const args = process.argv.slice(2);
  const citiesArg = args.find((a) => a.startsWith("--cities="));
  const requestedCities = citiesArg
    ? citiesArg.slice("--cities=".length)
    : DEFAULT_PRIORITY_CITIES.join(",");

  if (!fs.existsSync(DEFAULT_ZIP_PATH)) {
    console.error(`Arquivo não encontrado: ${DEFAULT_ZIP_PATH}`);
    process.exit(1);
  }

  const tmpDir = fs.mkdtempSync(path.join(os.tmpdir(), "iskra-sp-shp-"));
  try {
    execFileSync(
      "powershell",
      [
        "-NoProfile",
        "-Command",
        `Expand-Archive -Path '${DEFAULT_ZIP_PATH}' -DestinationPath '${tmpDir}' -Force`,
      ],
      { stdio: "pipe" }
    );

    const dbfBuf = fs.readFileSync(path.join(tmpDir, "SP_bairros_CD2022.dbf"));
    const shpBuf = fs.readFileSync(path.join(tmpDir, "SP_bairros_CD2022.shp"));

    const rows = parseDbf(dbfBuf);
    const geoms = parseShpPolygons(shpBuf);

    if (rows.length !== geoms.length) {
      throw new Error(
        `Divergência DBF (${rows.length}) vs SHP (${geoms.length}).`
      );
    }

    const filterSet =
      requestedCities === "all"
        ? null
        : new Set(
            requestedCities
              .split(",")
              .map((s) => slugify(s))
              .filter(Boolean)
          );

    // Agrupa por cidade e funde registros homônimos no mesmo município
    const byCity = new Map();

    for (let i = 0; i < rows.length; i++) {
      const row = rows[i];
      if (row._deleted) continue;
      const cityName = row.NM_MUN;
      const nbName = row.NM_BAIRRO;
      if (!cityName || !nbName) continue;

      const citySlug = slugify(cityName);
      if (filterSet && !filterSet.has(citySlug)) continue;

      const nbSlug = slugify(nbName);
      if (!nbSlug) continue;

      const polys = ringsToMultiPolygon(geoms[i]);
      if (polys.length === 0) continue;

      let cityEntry = byCity.get(citySlug);
      if (!cityEntry) {
        cityEntry = {
          stateCode: "SP",
          cityName,
          citySlug,
          neighborhoods: new Map(),
        };
        byCity.set(citySlug, cityEntry);
      }

      const existingNb = cityEntry.neighborhoods.get(nbSlug);
      if (existingNb) {
        existingNb.polygons.push(...polys);
      } else {
        cityEntry.neighborhoods.set(nbSlug, {
          name: nbName,
          slug: nbSlug,
          svgRegionId: buildSvgRegionId("SP", citySlug, nbSlug),
          polygons: [...polys],
        });
      }
    }

    fs.mkdirSync(PUBLIC_MAPS_DIR, { recursive: true });
    fs.mkdirSync(path.dirname(OUTPUT_SQL_PATH), { recursive: true });

    const sqlLines = [
      "-- =============================================================================",
      "-- ISKRA v4.4 — Fase 3 Seed de Geometrias Reais IBGE CD2022 (SP_bairros_CD2022)",
      "-- Fonte: IBGE Censo Demográfico 2022 (GCS_SIRGAS_2000 -> WGS84 / SRID 4326)",
      "-- PostGIS qualificado no esquema `extensions`.",
      "-- Idempotente: seguro para re-execução no Supabase SQL Editor.",
      "-- =============================================================================",
      "",
      "BEGIN;",
      "",
    ];

    const summary = [];
    const sortedCities = [...byCity.values()].sort((a, b) =>
      a.citySlug.localeCompare(b.citySlug)
    );

    for (const city of sortedCities) {
      const nbs = [...city.neighborhoods.values()].sort((a, b) =>
        a.name.localeCompare(b.name, "pt-BR")
      );

      const svgJson = buildCitySvgJson(city, nbs);
      const assetFileName = `sp-${city.citySlug}.json`;
      const assetPath = path.join(PUBLIC_MAPS_DIR, assetFileName);
      const publicAssetUrl = `/maps/${assetFileName}`;
      const jsonContent = JSON.stringify(svgJson);
      fs.writeFileSync(assetPath, jsonContent, "utf8");

      sqlLines.push(
        `-- Município: ${city.cityName} (SP) — ${nbs.length} bairros IBGE CD2022`
      );
      sqlLines.push(
        `INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)`,
        `VALUES ('SP', '${escapeSql(city.citySlug)}', '${escapeSql(city.cityName)}', '${escapeSql(publicAssetUrl)}', true)`,
        `ON CONFLICT (state_code, city_slug) DO UPDATE`,
        `  SET city_name = EXCLUDED.city_name,`,
        `      svg_asset_path = EXCLUDED.svg_asset_path,`,
        `      map_active = EXCLUDED.map_active;`,
        ""
      );

      nbs.forEach((nb, idx) => {
        const wkt = multiPolygonToWkt(nb.polygons, 5);
        sqlLines.push(
          `INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)`,
          `VALUES ('SP', '${escapeSql(city.cityName)}', '${escapeSql(city.citySlug)}', '${escapeSql(nb.name)}', '${escapeSql(nb.slug)}', '${escapeSql(nb.svgRegionId)}', true, ${idx + 1})`,
          `ON CONFLICT (state_code, city_slug, slug) DO UPDATE`,
          `  SET svg_region_id = EXCLUDED.svg_region_id,`,
          `      display_order = EXCLUDED.display_order;`
        );
        sqlLines.push(
          `DELETE FROM public.territory_boundaries`,
          `WHERE territory_type = 'neighborhood'`,
          `  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = '${escapeSql(city.citySlug)}' AND slug = '${escapeSql(nb.slug)}' LIMIT 1);`
        );
        sqlLines.push(
          `INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)`,
          `SELECT 'neighborhood', 'SP', '${escapeSql(city.citySlug)}', n.id,`,
          `  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('${wkt}', 4326))),`,
          `  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true`,
          `FROM public.neighborhoods n`,
          `WHERE n.state_code = 'SP' AND n.city_slug = '${escapeSql(city.citySlug)}' AND n.slug = '${escapeSql(nb.slug)}';`,
          ""
        );
      });

      summary.push({
        city: city.cityName,
        slug: city.citySlug,
        neighborhoods: nbs.length,
        svgJsonBytes: Buffer.byteLength(jsonContent, "utf8"),
        asset: publicAssetUrl,
      });
    }

    sqlLines.push("COMMIT;", "");
    const sqlContent = sqlLines.join("\n");
    fs.writeFileSync(OUTPUT_SQL_PATH, sqlContent, "utf8");

    console.log(
      JSON.stringify(
        {
          citiesImported: summary.length,
          totalNeighborhoods: summary.reduce((a, c) => a + c.neighborhoods, 0),
          sqlBytes: Buffer.byteLength(sqlContent, "utf8"),
          sqlPath: OUTPUT_SQL_PATH,
          cities: summary,
        },
        null,
        2
      )
    );
  } finally {
    fs.rmSync(tmpDir, { recursive: true, force: true });
  }
}

main();
