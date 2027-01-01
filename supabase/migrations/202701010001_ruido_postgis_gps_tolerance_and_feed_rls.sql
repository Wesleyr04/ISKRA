-- =============================================================================
-- RUÍDO (v4.7.4) — Tolerância Urbana de GPS no PostGIS + RLS Admin-Only no Feed
-- Migration incremental e idempotente (preserva integralmente os dados reais).
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. PostGIS: resolve_territory_from_point com margem urbana configurável
--    - Prioridade 0: ST_Contains exato (neighborhood > city > state)
--    - Prioridade 1: ST_DWithin em geography (0..150 m, padrão 75 m) ordenado
--      por especificidade e menor distância (evita falsos negativos em bordas
--      de bairros na rua por desvio normal de GPS 4G/urbano).
--    - Remove overload antigo de 2 argumentos para evitar ambiguidade PGRST203
--      mantendo compatibilidade total via DEFAULT 75.
-- -----------------------------------------------------------------------------
DROP FUNCTION IF EXISTS public.resolve_territory_from_point(double precision, double precision);
DROP FUNCTION IF EXISTS public.resolve_territory_from_point(double precision, double precision, integer);

CREATE OR REPLACE FUNCTION public.resolve_territory_from_point(
  p_lat DOUBLE PRECISION,
  p_lng DOUBLE PRECISION,
  p_tolerance_meters INTEGER DEFAULT 75
)
RETURNS TABLE (
  location_scope TEXT,
  detected_neighborhood_id UUID,
  detected_city_slug TEXT,
  detected_state_code TEXT
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_point extensions.geometry(Point, 4326);
  v_tolerance_meters DOUBLE PRECISION;
BEGIN
  IF p_lat IS NULL OR p_lng IS NULL THEN
    RETURN;
  END IF;

  IF p_lat < -90 OR p_lat > 90 OR p_lng < -180 OR p_lng > 180 THEN
    RETURN;
  END IF;

  v_point := extensions.ST_SetSRID(extensions.ST_MakePoint(p_lng, p_lat), 4326);
  v_tolerance_meters := LEAST(GREATEST(COALESCE(p_tolerance_meters, 75), 0), 150)::DOUBLE PRECISION;

  -- Ordenação territorial realista para uso urbano na rua:
  -- 1. Especificidade territorial (neighborhood > city > state)
  -- 2. Correspondência exata (ST_Contains = 0) antes de margem urbana (ST_DWithin = 1)
  -- 3. Menor distância em metros quando resolvido dentro da tolerância urbana
  -- Isso garante que um desvio de 30–75 m na borda de um bairro (ainda dentro do
  -- polígono do município/estado) não seja rebaixado para 'city'/'state'.
  RETURN QUERY
  SELECT
    tb.territory_type::TEXT AS location_scope,
    tb.neighborhood_id AS detected_neighborhood_id,
    tb.city_slug AS detected_city_slug,
    trim(tb.state_code)::TEXT AS detected_state_code
  FROM public.territory_boundaries tb
  LEFT JOIN public.neighborhoods n ON n.id = tb.neighborhood_id
  WHERE tb.active = true
    AND (tb.territory_type <> 'neighborhood' OR (n.id IS NOT NULL AND n.active = true))
    AND (
      extensions.ST_Contains(tb.geom, v_point)
      OR (
        v_tolerance_meters > 0
        AND extensions.ST_DWithin(
          tb.geom::extensions.geography,
          v_point::extensions.geography,
          v_tolerance_meters
        )
      )
    )
  ORDER BY
    CASE tb.territory_type
      WHEN 'neighborhood' THEN 1
      WHEN 'city' THEN 2
      WHEN 'state' THEN 3
      ELSE 4
    END ASC,
    CASE WHEN extensions.ST_Contains(tb.geom, v_point) THEN 0 ELSE 1 END ASC,
    extensions.ST_Distance(
      tb.geom::extensions.geography,
      v_point::extensions.geography
    ) ASC
  LIMIT 1;
END;
$$;

REVOKE ALL ON FUNCTION public.resolve_territory_from_point(DOUBLE PRECISION, DOUBLE PRECISION, INTEGER)
  FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.resolve_territory_from_point(DOUBLE PRECISION, DOUBLE PRECISION, INTEGER)
  TO service_role;

-- -----------------------------------------------------------------------------
-- 2. Defesa em profundidade (RLS explícito admin-only) em public.feed_entries
--    e no bucket storage.objects ('feed-media')
-- -----------------------------------------------------------------------------
ALTER TABLE public.feed_entries ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "feed_entries_admin_insert" ON public.feed_entries;
CREATE POLICY "feed_entries_admin_insert"
  ON public.feed_entries
  FOR INSERT
  TO authenticated
  WITH CHECK (public.is_admin());

DROP POLICY IF EXISTS "feed_entries_admin_update" ON public.feed_entries;
CREATE POLICY "feed_entries_admin_update"
  ON public.feed_entries
  FOR UPDATE
  TO authenticated
  USING (public.is_admin())
  WITH CHECK (public.is_admin());

DROP POLICY IF EXISTS "feed_entries_admin_delete" ON public.feed_entries;
CREATE POLICY "feed_entries_admin_delete"
  ON public.feed_entries
  FOR DELETE
  TO authenticated
  USING (public.is_admin());

-- Mantém bloqueio de escrita via GRANT para anon (leitura pública continua apenas via SELECT)
REVOKE INSERT, UPDATE, DELETE ON public.feed_entries FROM anon;

-- Storage: escrita/atualização/exclusão em feed-media restrita exclusivamente a admin
DROP POLICY IF EXISTS "feed_media_admin_insert" ON storage.objects;
CREATE POLICY "feed_media_admin_insert"
  ON storage.objects
  FOR INSERT
  TO authenticated
  WITH CHECK (bucket_id = 'feed-media' AND public.is_admin());

DROP POLICY IF EXISTS "feed_media_admin_update" ON storage.objects;
CREATE POLICY "feed_media_admin_update"
  ON storage.objects
  FOR UPDATE
  TO authenticated
  USING (bucket_id = 'feed-media' AND public.is_admin())
  WITH CHECK (bucket_id = 'feed-media' AND public.is_admin());

DROP POLICY IF EXISTS "feed_media_admin_delete" ON storage.objects;
CREATE POLICY "feed_media_admin_delete"
  ON storage.objects
  FOR DELETE
  TO authenticated
  USING (bucket_id = 'feed-media' AND public.is_admin());

NOTIFY pgrst, 'reload schema';
