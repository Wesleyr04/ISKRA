-- =============================================================================
-- ISKRA v4.4 — Migration Incremental: Reação Proprietária Faísca ISKRA (1..3)
-- Isolada do cálculo territorial de DOMÍNIO (`qr_scans`).
-- Segurança Zero Trust: bloqueio total para `anon`/`authenticated` na tabela crua.
-- =============================================================================

CREATE TABLE IF NOT EXISTS public.artwork_sparks (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  artwork_id uuid NOT NULL REFERENCES public.artworks(id) ON DELETE CASCADE,
  qr_scan_id uuid NULL REFERENCES public.qr_scans(id) ON DELETE SET NULL,
  spark_level smallint NOT NULL CHECK (spark_level BETWEEN 1 AND 3),
  visitor_hash char(64) NOT NULL CHECK (visitor_hash ~ '^[a-f0-9]{64}$'),
  has_gps_verified boolean NOT NULL DEFAULT false,
  location_scope text NULL CHECK (
    location_scope IS NULL
    OR location_scope IN ('neighborhood', 'city', 'state', 'general')
  ),
  season_month char(7) NOT NULL CHECK (season_month ~ '^[0-9]{4}-[0-9]{2}$'),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT uq_artwork_sparks_artwork_visitor UNIQUE (artwork_id, visitor_hash)
);

CREATE INDEX IF NOT EXISTS idx_artwork_sparks_artwork_updated
  ON public.artwork_sparks (artwork_id, updated_at DESC);

CREATE INDEX IF NOT EXISTS idx_artwork_sparks_season_artwork
  ON public.artwork_sparks (season_month, artwork_id);

-- RLS Zero Trust: nenhum acesso direto pelo client (`anon` ou `authenticated`) -> erro 42501
ALTER TABLE public.artwork_sparks ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.artwork_sparks FROM PUBLIC, anon, authenticated;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.artwork_sparks TO service_role;

DROP POLICY IF EXISTS "artwork_sparks_deny_clients" ON public.artwork_sparks;
CREATE POLICY "artwork_sparks_deny_clients"
  ON public.artwork_sparks FOR ALL
  USING (false)
  WITH CHECK (false);
