import fs from "node:fs";
import path from "node:path";
import { describe, expect, it } from "vitest";

const MIGRATIONS_DIR = path.resolve(
  import.meta.dirname,
  "../../supabase/migrations"
);

describe("SQL Migrations security and architectural invariants", () => {
  const schemaSql = fs.readFileSync(
    path.join(MIGRATIONS_DIR, "202612140001_iskra_core_schema.sql"),
    "utf8"
  );
  const rlsSql = fs.readFileSync(
    path.join(MIGRATIONS_DIR, "202612140002_iskra_rls_and_rbac.sql"),
    "utf8"
  );
  const storageSql = fs.readFileSync(
    path.join(MIGRATIONS_DIR, "202612140003_iskra_storage_and_atomic_inventory.sql"),
    "utf8"
  );

  it("enables Row Level Security on every table created in public schema", () => {
    const createdTables = [...schemaSql.matchAll(/CREATE TABLE public\.(\w+)/g)].map(
      (match) => match[1]
    );
    expect(createdTables.length).toBeGreaterThanOrEqual(30);

    for (const table of createdTables) {
      expect(rlsSql).toContain(
        `ALTER TABLE public.${table} ENABLE ROW LEVEL SECURITY;`
      );
    }
  });

  it("keeps editorial_notes separate from posts and reserves payments exclusively for paguezy", () => {
    expect(schemaSql).toContain("CREATE TABLE public.posts");
    expect(schemaSql).toContain("CREATE TABLE public.editorial_notes");
    expect(schemaSql).toContain("provider text NOT NULL DEFAULT 'paguezy' CHECK (provider IN ('paguezy'))");
    expect(schemaSql.toLowerCase()).not.toContain("mercadopago");
    expect(schemaSql.toLowerCase()).not.toContain("stripe");
    expect(schemaSql).toContain("UNIQUE (provider, external_event_id)");
  });

  it("protects comment PII via public view and locks inventory updates atomically", () => {
    expect(rlsSql).toContain("CREATE OR REPLACE VIEW public.public_approved_comments");
    const viewSection = rlsSql.slice(
      rlsSql.indexOf("CREATE OR REPLACE VIEW public.public_approved_comments")
    );
    expect(viewSection).not.toContain("author_email");
    expect(viewSection).not.toContain("ip_hash");

    expect(storageSql).toContain("FOR UPDATE;");
    expect(storageSql).toContain("'artwork-originals'");
  });
});
