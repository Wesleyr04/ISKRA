-- =============================================================================
-- ISKRA v4.4 — Migration 0004: Unicidade Idempotente em territory_boundaries
-- e Reforço de Prioridade Territorial (neighborhood > city > state)
--
-- Pré-requisito: 202612200003_iskra_v4_phase2_dominio_postgis.sql já aplicada.
-- PostGIS qualificado no esquema `extensions`.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. Deduplicação defensiva prévia (mantém o registro mais recente por chave)
-- -----------------------------------------------------------------------------
DELETE FROM public.territory_boundaries a
USING public.territory_boundaries b
WHERE a.territory_type = 'state'
  AND b.territory_type = 'state'
  AND a.state_code = b.state_code
  AND (a.updated_at < b.updated_at OR (a.updated_at = b.updated_at AND a.id < b.id));

DELETE FROM public.territory_boundaries a
USING public.territory_boundaries b
WHERE a.territory_type = 'city'
  AND b.territory_type = 'city'
  AND a.state_code = b.state_code
  AND a.city_slug = b.city_slug
  AND (a.updated_at < b.updated_at OR (a.updated_at = b.updated_at AND a.id < b.id));

DELETE FROM public.territory_boundaries a
USING public.territory_boundaries b
WHERE a.territory_type = 'neighborhood'
  AND b.territory_type = 'neighborhood'
  AND a.neighborhood_id = b.neighborhood_id
  AND (a.updated_at < b.updated_at OR (a.updated_at = b.updated_at AND a.id < b.id));

-- -----------------------------------------------------------------------------
-- 2. Índices únicos parciais para habilitar UPSERT (`ON CONFLICT`) idempotente
-- -----------------------------------------------------------------------------
CREATE UNIQUE INDEX IF NOT EXISTS ux_territory_boundaries_state
  ON public.territory_boundaries (state_code)
  WHERE territory_type = 'state';

CREATE UNIQUE INDEX IF NOT EXISTS ux_territory_boundaries_city
  ON public.territory_boundaries (state_code, city_slug)
  WHERE territory_type = 'city';

CREATE UNIQUE INDEX IF NOT EXISTS ux_territory_boundaries_neighborhood
  ON public.territory_boundaries (neighborhood_id)
  WHERE territory_type = 'neighborhood';

-- -----------------------------------------------------------------------------
-- 3. Reforço da RPC resolve_territory_from_point
--    - Usa extensions.ST_Covers (inclui fronteira exata sem aproximação externa)
--    - Prioridade estrita: 1) neighborhood ativo, 2) city, 3) state
--    - SECURITY DEFINER + SET search_path = '' + execução restrita a service_role
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.resolve_territory_from_point(
  p_lat double precision,
  p_lng double precision
)
RETURNS TABLE (
  location_scope text,
  detected_neighborhood_id uuid,
  detected_city_slug text,
  detected_state_code text
)
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_point extensions.geometry(Point, 4326);
BEGIN
  IF p_lat IS NULL OR p_lng IS NULL OR p_lat < -90 OR p_lat > 90 OR p_lng < -180 OR p_lng > 180 THEN
    RETURN;
  END IF;

  v_point := extensions.ST_SetSRID(extensions.ST_MakePoint(p_lng, p_lat), 4326);

  RETURN QUERY
  SELECT
    tb.territory_type AS location_scope,
    tb.neighborhood_id AS detected_neighborhood_id,
    tb.city_slug AS detected_city_slug,
    btrim(tb.state_code::text) AS detected_state_code
  FROM public.territory_boundaries AS tb
  LEFT JOIN public.neighborhoods AS n
    ON n.id = tb.neighborhood_id
  WHERE tb.active = true
    AND (tb.territory_type <> 'neighborhood' OR (n.id IS NOT NULL AND n.active = true))
    AND extensions.ST_Covers(tb.geom, v_point)
  ORDER BY
    CASE tb.territory_type
      WHEN 'neighborhood' THEN 1
      WHEN 'city' THEN 2
      WHEN 'state' THEN 3
      ELSE 4
    END ASC,
    tb.updated_at DESC
  LIMIT 1;
END;
$$;

REVOKE ALL ON FUNCTION public.resolve_territory_from_point(double precision, double precision)
  FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.resolve_territory_from_point(double precision, double precision)
  TO service_role;
