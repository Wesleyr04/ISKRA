#!/usr/bin/env node
/**
 * ISKRA v4.4 — Importador da Malha Municipal de São Paulo (IBGE 2025 — 645 municípios)
 *
 * Lê `arquivos para mapas/SP_Municipios_2025.zip` (GCS_SIRGAS_2000 / UTF-8, 645 feições)
 * e gera lotes SQL idempotentes (~380 KB cada) em `supabase/seed/sp_municipios_batches/`
 * para `public.territory_boundaries` com `territory_type = 'city'` (`location_scope = 'city'`).
 *
 * Na resolução GPS (`resolve_territory_from_point`):
 *   1) Prioridade 1: `neighborhood` (bairros ativos, ex.: 58 cidades CD2022 + São Paulo Fase 2)
 *   2) Prioridade 2 (fallback): `city` (qualquer um dos 645 municípios de SP, incluindo
 *      Guaíra, Barretos, Colina, Franca, Ribeirão Preto zona rural e São Paulo capital).
 *
 * Uso:
 *   node scripts/import-sp-municipios-2025.mjs
 */

import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { execFileSync } from "node:child_process";

const REPO_ROOT = process.cwd();
const ZIP_PATH = path.resolve(
  REPO_ROOT,
  "arquivos para mapas",
  "SP_Municipios_2025.zip"
);
const BATCHES_DIR = path.resolve(
  REPO_ROOT,
  "supabase",
  "seed",
  "sp_municipios_batches"
);
const TARGET_BATCH_BYTES = 380 * 1024; // ~380 KB por lote (faixa segura 300–500 KB)

function slugify(value) {
  return String(value ?? "")
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-+|-+$/g, "")
    .replace(/-{2,}/g, "-");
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
  let offset = 100;
  while (offset + 8 <= shpBuf.length) {
    const contentLengthWords = shpBuf.readInt32BE(offset + 4);
    const contentStart = offset + 8;
    const contentBytes = contentLengthWords * 2;
    const shapeType = shpBuf.readInt32LE(contentStart);

    if (shapeType === 5) {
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
  const secondHalf = simplifyLineRdp([...open.slice(mid), open[0]], epsilon);
  const merged = [...firstHalf.slice(0, -1), ...secondHalf];
  if (merged.length < 4) {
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

function ringsToMultiPolygon(rings) {
  const outers = [];
  const holes = [];

  for (const ring of rings) {
    const area = ringSignedArea(ring);
    if (Math.abs(area) < 1e-11) continue;
    if (area < 0) outers.push({ outer: ring, holes: [] });
    else holes.push(ring);
  }

  if (outers.length === 0 && holes.length > 0) {
    for (const h of holes) outers.push({ outer: [...h].reverse(), holes: [] });
    return outers;
  }

  for (const hole of holes) {
    const sample = hole[0];
    const parent = outers.find((o) => pointInRing(sample, o.outer));
    if (parent) parent.holes.push(hole);
    else outers.push({ outer: [...hole].reverse(), holes: [] });
  }
  return outers;
}

function multiPolygonToWkt(polygons, epsilon = 0.0005, decimals = 4) {
  const fmt = (n) => Number(n.toFixed(decimals));
  const polyStrings = [];
  for (const poly of polygons) {
    const outerSimple = simplifyRing(poly.outer, epsilon);
    if (outerSimple.length < 4) continue;
    const ringsWkt = [
      `(${outerSimple.map(([x, y]) => `${fmt(x)} ${fmt(y)}`).join(",")})`,
    ];
    for (const hole of poly.holes) {
      const holeSimple = simplifyRing(hole, epsilon);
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

function main() {
  if (!fs.existsSync(ZIP_PATH)) {
    console.error(`Arquivo não encontrado: ${ZIP_PATH}`);
    process.exit(1);
  }

  const tmpDir = fs.mkdtempSync(path.join(os.tmpdir(), "iskra-sp-mun-2025-"));
  try {
    execFileSync(
      "powershell",
      [
        "-NoProfile",
        "-Command",
        `Expand-Archive -Path '${ZIP_PATH}' -DestinationPath '${tmpDir}' -Force`,
      ],
      { stdio: "pipe" }
    );

    const dbfBuf = fs.readFileSync(path.join(tmpDir, "SP_Municipios_2025.dbf"));
    const shpBuf = fs.readFileSync(path.join(tmpDir, "SP_Municipios_2025.shp"));

    const rows = parseDbf(dbfBuf);
    const geoms = parseShpPolygons(shpBuf);
    if (rows.length !== geoms.length) {
      throw new Error(
        `Divergência DBF (${rows.length}) vs SHP (${geoms.length}).`
      );
    }

    const municipalities = [];
    for (let i = 0; i < rows.length; i++) {
      const row = rows[i];
      if (row._deleted) continue;
      const cityName = row.NM_MUN;
      const cdMun = row.CD_MUN;
      const uf = (row.SIGLA_UF || "SP").toUpperCase();
      if (!cityName || uf !== "SP") continue;
      const citySlug = slugify(cityName);
      if (!citySlug) continue;
      const polys = ringsToMultiPolygon(geoms[i]);
      if (polys.length === 0) continue;

      municipalities.push({
        cdMun,
        cityName,
        citySlug,
        stateCode: uf,
        polys,
      });
    }

    municipalities.sort((a, b) => a.citySlug.localeCompare(b.citySlug));

    fs.rmSync(BATCHES_DIR, { recursive: true, force: true });
    fs.mkdirSync(BATCHES_DIR, { recursive: true });

    const statements = municipalities.map((m) => {
      const wkt = multiPolygonToWkt(m.polys, 0.0005, 4);
      return [
        `-- ${m.cityName} (${m.cdMun})`,
        `INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)`,
        `VALUES ('city', '${escapeSql(m.stateCode)}', '${escapeSql(m.citySlug)}', NULL,`,
        `  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('${wkt}', 4326))),`,
        `  'IBGE Malha Municipal 2025 (SP_Municipios_2025 · ${escapeSql(m.cdMun)})', 'Dados Abertos IBGE', true)`,
        `ON CONFLICT (state_code, city_slug) WHERE territory_type = 'city' DO UPDATE`,
        `  SET geom = EXCLUDED.geom,`,
        `      source_name = EXCLUDED.source_name,`,
        `      active = true;`,
      ].join("\n");
    });

    const batches = [];
    let currentStmts = [];
    let currentBytes = 0;

    const flushBatch = () => {
      if (currentStmts.length === 0) return;
      const num = String(batches.length + 1).padStart(2, "0");
      const fileName = `${num}_sp_municipios_2025.sql`;
      const header = [
        "-- =============================================================================",
        `-- ISKRA v4.4 — Malha Municipal IBGE 2025 (SP · location_scope = 'city') · Lote ${num}`,
        "-- Pré-requisito: migration 202612200004_iskra_v4_territory_boundaries_uniqueness.sql",
        "-- Idempotente (ON CONFLICT) · PostGIS qualificado em `extensions` · EPSG:4326",
        "-- =============================================================================",
        "",
        "BEGIN;",
        "",
      ].join("\n");
      const footer = "\nCOMMIT;\n";
      const content = header + currentStmts.join("\n\n") + footer;
      const outPath = path.join(BATCHES_DIR, fileName);
      fs.writeFileSync(outPath, content, "utf8");
      batches.push({
        file: fileName,
        bytes: Buffer.byteLength(content, "utf8"),
        municipalities: currentStmts.length,
      });
      currentStmts = [];
      currentBytes = 0;
    };

    for (const stmt of statements) {
      const stmtBytes = Buffer.byteLength(stmt, "utf8") + 2;
      if (currentBytes > 0 && currentBytes + stmtBytes > TARGET_BATCH_BYTES) {
        flushBatch();
      }
      currentStmts.push(stmt);
      currentBytes += stmtBytes;
    }
    flushBatch();

    const targets = ["guaira", "barretos", "ribeirao-preto", "colina", "franca", "sao-paulo"];
    const verifiedTargets = targets.map((slug) => {
      const m = municipalities.find((x) => x.citySlug === slug);
      return { slug, present: Boolean(m), cdMun: m?.cdMun ?? null, cityName: m?.cityName ?? null };
    });

    console.log(
      JSON.stringify(
        {
          totalMunicipalities: municipalities.length,
          verifiedTargets,
          batchesCount: batches.length,
          batches,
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
