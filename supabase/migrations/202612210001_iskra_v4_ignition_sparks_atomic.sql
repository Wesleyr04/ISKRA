-- =============================================================================
-- ISKRA v4.4 — Migration Incremental: Ignição / Brasa Contida (0..10 por visitante)
-- Persistência atômica, monotônica e naturalmente idempotente no PostgreSQL
-- com atualização sincronizada de `sparks_count` e `moral` + RLS Zero-Trust.
-- =============================================================================

-- 1. Colunas agregadas reais em `public.artworks` (idempotente)
ALTER TABLE public.artworks
  ADD COLUMN IF NOT EXISTS sparks_count integer NOT NULL DEFAULT 0 CHECK (sparks_count >= 0);

ALTER TABLE public.artworks
  ADD COLUMN IF NOT EXISTS moral integer NOT NULL DEFAULT 0 CHECK (moral >= 0);

CREATE INDEX IF NOT EXISTS idx_artworks_published_moral
  ON public.artworks (status, moral DESC, created_at DESC);

-- 2. Tabela `public.artwork_sparks` (criação limpa ou evolução compatível com 202612200005)
CREATE TABLE IF NOT EXISTS public.artwork_sparks (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  artwork_id uuid NOT NULL REFERENCES public.artworks(id) ON DELETE CASCADE,
  visitor_hash text NOT NULL CHECK (char_length(btrim(visitor_hash)) BETWEEN 32 AND 128),
  spark_count smallint NOT NULL DEFAULT 0 CHECK (spark_count >= 0 AND spark_count <= 10),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT uq_artwork_sparks_artwork_visitor UNIQUE (artwork_id, visitor_hash)
);

-- Evolução idempotente caso a tabela já exista no schema legado (202612200005)
DO $$
DECLARE
  v_con record;
BEGIN
  -- Garantir coluna `spark_count` (0..10)
  IF NOT EXISTS (
    SELECT 1
    FROM information_schema.columns
    WHERE table_schema = 'public'
      AND table_name = 'artwork_sparks'
      AND column_name = 'spark_count'
  ) THEN
    ALTER TABLE public.artwork_sparks
      ADD COLUMN spark_count smallint NOT NULL DEFAULT 0;
  END IF;

  IF NOT EXISTS (
    SELECT 1
    FROM pg_constraint
    WHERE conrelid = 'public.artwork_sparks'::regclass
      AND conname = 'artwork_sparks_spark_count_range_chk'
  ) THEN
    ALTER TABLE public.artwork_sparks
      ADD CONSTRAINT artwork_sparks_spark_count_range_chk
      CHECK (spark_count >= 0 AND spark_count <= 10);
  END IF;

  -- Relaxar colunas legadas `spark_level` (1..3 NOT NULL) e `season_month` (NOT NULL) se existirem
  IF EXISTS (
    SELECT 1
    FROM information_schema.columns
    WHERE table_schema = 'public'
      AND table_name = 'artwork_sparks'
      AND column_name = 'spark_level'
  ) THEN
    FOR v_con IN
      SELECT c.conname
      FROM pg_constraint c
      WHERE c.conrelid = 'public.artwork_sparks'::regclass
        AND c.contype = 'c'
        AND pg_get_constraintdef(c.oid) ILIKE '%spark_level%'
    LOOP
      EXECUTE format('ALTER TABLE public.artwork_sparks DROP CONSTRAINT IF EXISTS %I', v_con.conname);
    END LOOP;

    ALTER TABLE public.artwork_sparks
      ALTER COLUMN spark_level DROP NOT NULL;

    UPDATE public.artwork_sparks
      SET spark_count = GREATEST(spark_count, LEAST(GREATEST(COALESCE(spark_level, 0), 0), 10))
      WHERE spark_level IS NOT NULL;
  END IF;

  IF EXISTS (
    SELECT 1
    FROM information_schema.columns
    WHERE table_schema = 'public'
      AND table_name = 'artwork_sparks'
      AND column_name = 'season_month'
  ) THEN
    ALTER TABLE public.artwork_sparks
      ALTER COLUMN season_month DROP NOT NULL;
  END IF;

  -- Normalizar tipo `visitor_hash` para text (sem padding de char(64))
  IF EXISTS (
    SELECT 1
    FROM information_schema.columns
    WHERE table_schema = 'public'
      AND table_name = 'artwork_sparks'
      AND column_name = 'visitor_hash'
      AND data_type = 'character'
  ) THEN
    ALTER TABLE public.artwork_sparks
      ALTER COLUMN visitor_hash TYPE text USING btrim(visitor_hash);
  END IF;

  -- Garantir unicidade obrigatória (artwork_id, visitor_hash)
  IF NOT EXISTS (
    SELECT 1
    FROM pg_constraint
    WHERE conrelid = 'public.artwork_sparks'::regclass
      AND contype = 'u'
      AND pg_get_constraintdef(oid) ILIKE '%(artwork_id, visitor_hash)%'
  ) THEN
    ALTER TABLE public.artwork_sparks
      ADD CONSTRAINT uq_artwork_sparks_artwork_visitor UNIQUE (artwork_id, visitor_hash);
  END IF;
END
$$;

CREATE INDEX IF NOT EXISTS idx_artwork_sparks_artwork_updated
  ON public.artwork_sparks (artwork_id, updated_at DESC);

-- 3. Backfill idempotente de `sparks_count` e `moral` a partir de dados existentes
WITH spark_totals AS (
  SELECT artwork_id, COALESCE(SUM(spark_count), 0)::integer AS total_sparks
  FROM public.artwork_sparks
  GROUP BY artwork_id
),
scan_totals AS (
  SELECT artwork_id, COUNT(*)::integer AS total_scans
  FROM public.qr_scans
  WHERE counted_for_general_influence = true
  GROUP BY artwork_id
)
UPDATE public.artworks a
SET
  sparks_count = GREATEST(a.sparks_count, COALESCE(st.total_sparks, 0)),
  moral = GREATEST(a.moral, COALESCE(st.total_sparks, 0) + COALESCE(sc.total_scans, 0))
FROM (SELECT id FROM public.artworks) base
LEFT JOIN spark_totals st ON st.artwork_id = base.id
LEFT JOIN scan_totals sc ON sc.artwork_id = base.id
WHERE a.id = base.id
  AND (
    a.sparks_count < COALESCE(st.total_sparks, 0)
    OR a.moral < COALESCE(st.total_sparks, 0) + COALESCE(sc.total_scans, 0)
  );

-- 4. RLS Zero-Trust
ALTER TABLE public.artwork_sparks ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.artwork_sparks FROM PUBLIC, anon, authenticated;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.artwork_sparks TO service_role;

DROP POLICY IF EXISTS "artwork_sparks_deny_clients" ON public.artwork_sparks;
CREATE POLICY "artwork_sparks_deny_clients"
  ON public.artwork_sparks FOR ALL
  USING (false)
  WITH CHECK (false);

-- Garantir que `anon` nunca possa fazer INSERT/UPDATE/DELETE direto em `public.artworks` (`moral`/`sparks_count`)
ALTER TABLE public.artworks ENABLE ROW LEVEL SECURITY;
REVOKE INSERT, UPDATE, DELETE ON TABLE public.artworks FROM PUBLIC, anon;

-- 5. RPC Atômica e Naturalmente Idempotente (monotônica 0..10 por visitante)
CREATE OR REPLACE FUNCTION public.set_artwork_visitor_sparks(
  p_artwork_id uuid,
  p_visitor_hash text,
  p_target_count integer
)
RETURNS TABLE (
  visitor_count integer,
  applied_delta integer,
  max_per_visitor integer,
  sparks_count integer,
  moral integer
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_clean_hash text;
  v_status text;
  v_sparks_count integer;
  v_moral integer;
  v_current_count integer;
  v_clamped_target integer;
  v_new_count integer;
  v_applied_delta integer;
BEGIN
  IF p_artwork_id IS NULL THEN
    RAISE EXCEPTION 'INVALID_ARTWORK_ID';
  END IF;

  v_clean_hash := btrim(COALESCE(p_visitor_hash, ''));
  IF char_length(v_clean_hash) < 32 OR char_length(v_clean_hash) > 128 THEN
    RAISE EXCEPTION 'INVALID_VISITOR_HASH';
  END IF;

  -- Trava a linha da obra publicada na mesma transação
  SELECT a.status, a.sparks_count, a.moral
    INTO v_status, v_sparks_count, v_moral
  FROM public.artworks a
  WHERE a.id = p_artwork_id
  FOR UPDATE;

  IF NOT FOUND OR v_status <> 'published' THEN
    RAISE EXCEPTION 'ARTWORK_NOT_FOUND';
  END IF;

  -- Garante a linha (artwork_id, visitor_hash) sem condição de corrida
  INSERT INTO public.artwork_sparks (artwork_id, visitor_hash, spark_count, updated_at)
  VALUES (p_artwork_id, v_clean_hash, 0, now())
  ON CONFLICT (artwork_id, visitor_hash) DO NOTHING;

  -- Trava a linha do visitante para a obra
  SELECT s.spark_count::integer
    INTO v_current_count
  FROM public.artwork_sparks s
  WHERE s.artwork_id = p_artwork_id
    AND s.visitor_hash = v_clean_hash
  FOR UPDATE;

  v_current_count := COALESCE(v_current_count, 0);
  v_clamped_target := LEAST(GREATEST(COALESCE(p_target_count, 0), 0), 10);
  v_new_count := GREATEST(v_current_count, v_clamped_target);
  v_applied_delta := v_new_count - v_current_count;

  IF v_applied_delta > 0 THEN
    UPDATE public.artwork_sparks
    SET spark_count = v_new_count::smallint,
        updated_at = now()
    WHERE artwork_id = p_artwork_id
      AND visitor_hash = v_clean_hash;

    UPDATE public.artworks
    SET sparks_count = public.artworks.sparks_count + v_applied_delta,
        moral = public.artworks.moral + v_applied_delta,
        updated_at = now()
    WHERE id = p_artwork_id
    RETURNING public.artworks.sparks_count, public.artworks.moral
      INTO v_sparks_count, v_moral;
  END IF;

  RETURN QUERY
  SELECT
    v_new_count,
    v_applied_delta,
    10,
    v_sparks_count,
    v_moral;
END;
$$;

REVOKE ALL ON FUNCTION public.set_artwork_visitor_sparks(uuid, text, integer)
  FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.set_artwork_visitor_sparks(uuid, text, integer)
  TO service_role;
