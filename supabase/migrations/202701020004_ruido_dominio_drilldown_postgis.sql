CREATE INDEX IF NOT EXISTS idx_territory_boundaries_geom_gist
  ON public.territory_boundaries
  USING GIST (geom);

CREATE INDEX IF NOT EXISTS idx_territory_boundaries_active_geom_gist
  ON public.territory_boundaries
  USING GIST (geom)
  WHERE active = true;

DROP FUNCTION IF EXISTS public.get_dominio_moral_rankings(text, text, text, text);

CREATE OR REPLACE FUNCTION public.get_dominio_moral_rankings(
  p_month TEXT,
  p_scope TEXT DEFAULT 'br',
  p_state TEXT DEFAULT NULL,
  p_city TEXT DEFAULT NULL
)
RETURNS TABLE (
  participant_id UUID,
  pontos_moral NUMERIC,
  moral_pct NUMERIC,
  distinct_artworks INTEGER,
  last_event_at TIMESTAMPTZ
)
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
  WITH normalized_params AS (
    SELECT
      COALESCE(NULLIF(trim(p_scope), ''), 'br') AS scope_val,
      UPPER(NULLIF(trim(p_state), '')) AS state_val,
      LOWER(NULLIF(trim(p_city), '')) AS city_val
  ),
  qr_agg AS (
    SELECT
      q.participant_id,
      COUNT(*)::NUMERIC AS qr_count,
      COUNT(DISTINCT q.artwork_id)::INTEGER AS qr_artworks,
      MAX(q.created_at) AS last_at
    FROM public.qr_scans q
    CROSS JOIN normalized_params np
    WHERE q.season_month = p_month
      AND q.counted_for_general_influence = true
      AND q.counted_for_dominio = true
      AND q.location_scope <> 'general'
      AND (
        (np.scope_val IN ('br', 'state')
          AND q.detected_state_code IS NOT NULL
          AND (np.state_val IS NULL OR UPPER(trim(q.detected_state_code)) = np.state_val))
        OR
        (np.scope_val = 'city'
          AND q.detected_city_slug IS NOT NULL
          AND (np.state_val IS NULL OR UPPER(trim(q.detected_state_code)) = np.state_val)
          AND (np.city_val IS NULL OR LOWER(trim(q.detected_city_slug)) = np.city_val))
      )
    GROUP BY q.participant_id
  ),
  artworks_agg AS (
    SELECT
      a.participant_id,
      COUNT(*)::NUMERIC AS artworks_count,
      COUNT(DISTINCT a.id)::INTEGER AS distinct_artworks_cnt,
      MAX(a.created_at) AS last_at
    FROM public.artworks a
    INNER JOIN public.neighborhoods n ON n.id = a.neighborhood_id
    CROSS JOIN normalized_params np
    WHERE a.status = 'published'
      AND to_char(a.created_at AT TIME ZONE 'America/Sao_Paulo', 'YYYY-MM') <= p_month
      AND (
        (np.scope_val IN ('br', 'state')
          AND (np.state_val IS NULL OR UPPER(trim(n.state_code)) = np.state_val))
        OR
        (np.scope_val = 'city'
          AND (np.state_val IS NULL OR UPPER(trim(n.state_code)) = np.state_val)
          AND (np.city_val IS NULL OR LOWER(trim(n.city_slug)) = np.city_val))
      )
    GROUP BY a.participant_id
  ),
  pins_agg AS (
    SELECT
      p.participant_id,
      COUNT(*)::NUMERIC AS pins_count,
      COUNT(DISTINCT p.artwork_id)::INTEGER AS pin_artworks,
      MAX(p.created_at) AS last_at
    FROM public.artwork_pins p
    INNER JOIN public.artworks a ON a.id = p.artwork_id
    INNER JOIN public.neighborhoods n ON n.id = a.neighborhood_id
    CROSS JOIN normalized_params np
    WHERE p.status = 'active'
      AND a.status = 'published'
      AND to_char(p.created_at AT TIME ZONE 'America/Sao_Paulo', 'YYYY-MM') <= p_month
      AND (
        (np.scope_val IN ('br', 'state')
          AND (np.state_val IS NULL OR UPPER(trim(COALESCE(p.detected_state_code, n.state_code))) = np.state_val))
        OR
        (np.scope_val = 'city'
          AND (np.state_val IS NULL OR UPPER(trim(COALESCE(p.detected_state_code, n.state_code))) = np.state_val)
          AND (np.city_val IS NULL OR LOWER(trim(COALESCE(p.detected_city_slug, n.city_slug))) = np.city_val))
      )
    GROUP BY p.participant_id
  ),
  collections_agg AS (
    SELECT
      c.participant_id,
      COUNT(*)::NUMERIC AS collections_count,
      COUNT(DISTINCT c.artwork_id)::INTEGER AS col_artworks,
      MAX(c.created_at) AS last_at
    FROM public.collection_items c
    INNER JOIN public.artworks a ON a.id = c.artwork_id
    INNER JOIN public.neighborhoods n ON n.id = a.neighborhood_id
    CROSS JOIN normalized_params np
    WHERE a.status = 'published'
      AND to_char(c.created_at AT TIME ZONE 'America/Sao_Paulo', 'YYYY-MM') <= p_month
      AND (
        (np.scope_val IN ('br', 'state')
          AND (np.state_val IS NULL OR UPPER(trim(n.state_code)) = np.state_val))
        OR
        (np.scope_val = 'city'
          AND (np.state_val IS NULL OR UPPER(trim(n.state_code)) = np.state_val)
          AND (np.city_val IS NULL OR LOWER(trim(n.city_slug)) = np.city_val))
      )
    GROUP BY c.participant_id
  ),
  all_participants AS (
    SELECT participant_id FROM qr_agg
    UNION
    SELECT participant_id FROM artworks_agg
    UNION
    SELECT participant_id FROM pins_agg
    UNION
    SELECT participant_id FROM collections_agg
  ),
  scored AS (
    SELECT
      ap.participant_id,
      ROUND(
        (COALESCE(q.qr_count, 0) * 10.0)
        + (COALESCE(aw.artworks_count, 0) * 3.0)
        + ((COALESCE(pn.pins_count, 0) + COALESCE(cl.collections_count, 0)) * 0.5),
        2
      ) AS pontos_moral,
      GREATEST(
        COALESCE(q.qr_artworks, 0),
        COALESCE(aw.distinct_artworks_cnt, 0),
        COALESCE(pn.pin_artworks, 0),
        COALESCE(cl.col_artworks, 0)
      )::INTEGER AS distinct_artworks,
      GREATEST(
        COALESCE(q.last_at, 'epoch'::TIMESTAMPTZ),
        COALESCE(aw.last_at, 'epoch'::TIMESTAMPTZ),
        COALESCE(pn.last_at, 'epoch'::TIMESTAMPTZ),
        COALESCE(cl.last_at, 'epoch'::TIMESTAMPTZ)
      ) AS last_event_at
    FROM all_participants ap
    LEFT JOIN qr_agg q ON q.participant_id = ap.participant_id
    LEFT JOIN artworks_agg aw ON aw.participant_id = ap.participant_id
    LEFT JOIN pins_agg pn ON pn.participant_id = ap.participant_id
    LEFT JOIN collections_agg cl ON cl.participant_id = ap.participant_id
  ),
  totals AS (
    SELECT COALESCE(SUM(pontos_moral), 0)::NUMERIC AS total_moral
    FROM scored
    WHERE pontos_moral > 0
  )
  SELECT
    s.participant_id,
    s.pontos_moral,
    CASE
      WHEN t.total_moral > 0 THEN ROUND((s.pontos_moral / t.total_moral) * 100.0, 1)
      ELSE 0::NUMERIC
    END AS moral_pct,
    s.distinct_artworks,
    s.last_event_at
  FROM scored s
  CROSS JOIN totals t
  WHERE s.pontos_moral > 0
  ORDER BY s.pontos_moral DESC, s.distinct_artworks DESC, s.last_event_at ASC, s.participant_id ASC;
$$;

REVOKE ALL ON FUNCTION public.get_dominio_moral_rankings(TEXT, TEXT, TEXT, TEXT)
  FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_dominio_moral_rankings(TEXT, TEXT, TEXT, TEXT)
  TO service_role;

DROP FUNCTION IF EXISTS public.get_dominio_moral_by_region(text, text, text, text);

CREATE OR REPLACE FUNCTION public.get_dominio_moral_by_region(
  p_month TEXT,
  p_scope TEXT DEFAULT 'br',
  p_state TEXT DEFAULT NULL,
  p_city TEXT DEFAULT NULL
)
RETURNS TABLE (
  region_key TEXT,
  participant_id UUID,
  pontos_moral NUMERIC,
  moral_pct NUMERIC,
  last_event_at TIMESTAMPTZ
)
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
  WITH normalized_params AS (
    SELECT
      COALESCE(NULLIF(trim(p_scope), ''), 'br') AS scope_val,
      UPPER(NULLIF(trim(p_state), '')) AS state_val,
      LOWER(NULLIF(trim(p_city), '')) AS city_val
  ),
  qr_agg AS (
    SELECT
      CASE
        WHEN np.scope_val = 'city' THEN q.detected_neighborhood_id::TEXT
        WHEN np.scope_val = 'state' THEN LOWER(trim(q.detected_city_slug))
        ELSE UPPER(trim(q.detected_state_code))
      END AS region_key,
      q.participant_id,
      COUNT(*)::NUMERIC AS qr_count,
      MAX(q.created_at) AS last_at
    FROM public.qr_scans q
    CROSS JOIN normalized_params np
    WHERE q.season_month = p_month
      AND q.counted_for_general_influence = true
      AND q.counted_for_dominio = true
      AND q.location_scope <> 'general'
      AND (
        (np.scope_val = 'br' AND q.detected_state_code IS NOT NULL)
        OR
        (np.scope_val = 'state'
          AND q.detected_city_slug IS NOT NULL
          AND (np.state_val IS NULL OR UPPER(trim(q.detected_state_code)) = np.state_val))
        OR
        (np.scope_val = 'city'
          AND q.detected_neighborhood_id IS NOT NULL
          AND (np.state_val IS NULL OR UPPER(trim(q.detected_state_code)) = np.state_val)
          AND (np.city_val IS NULL OR LOWER(trim(q.detected_city_slug)) = np.city_val))
      )
    GROUP BY 1, q.participant_id
  ),
  artworks_agg AS (
    SELECT
      CASE
        WHEN np.scope_val = 'city' THEN a.neighborhood_id::TEXT
        WHEN np.scope_val = 'state' THEN LOWER(trim(n.city_slug))
        ELSE UPPER(trim(n.state_code))
      END AS region_key,
      a.participant_id,
      COUNT(*)::NUMERIC AS artworks_count,
      MAX(a.created_at) AS last_at
    FROM public.artworks a
    INNER JOIN public.neighborhoods n ON n.id = a.neighborhood_id
    CROSS JOIN normalized_params np
    WHERE a.status = 'published'
      AND to_char(a.created_at AT TIME ZONE 'America/Sao_Paulo', 'YYYY-MM') <= p_month
      AND (
        np.scope_val = 'br'
        OR
        (np.scope_val = 'state'
          AND (np.state_val IS NULL OR UPPER(trim(n.state_code)) = np.state_val))
        OR
        (np.scope_val = 'city'
          AND (np.state_val IS NULL OR UPPER(trim(n.state_code)) = np.state_val)
          AND (np.city_val IS NULL OR LOWER(trim(n.city_slug)) = np.city_val))
      )
    GROUP BY 1, a.participant_id
  ),
  pins_agg AS (
    SELECT
      CASE
        WHEN np.scope_val = 'city' THEN COALESCE(p.detected_neighborhood_id, a.neighborhood_id)::TEXT
        WHEN np.scope_val = 'state' THEN LOWER(trim(COALESCE(p.detected_city_slug, n.city_slug)))
        ELSE UPPER(trim(COALESCE(p.detected_state_code, n.state_code)))
      END AS region_key,
      p.participant_id,
      COUNT(*)::NUMERIC AS pins_count,
      MAX(p.created_at) AS last_at
    FROM public.artwork_pins p
    INNER JOIN public.artworks a ON a.id = p.artwork_id
    INNER JOIN public.neighborhoods n ON n.id = a.neighborhood_id
    CROSS JOIN normalized_params np
    WHERE p.status = 'active'
      AND a.status = 'published'
      AND to_char(p.created_at AT TIME ZONE 'America/Sao_Paulo', 'YYYY-MM') <= p_month
      AND (
        np.scope_val = 'br'
        OR
        (np.scope_val = 'state'
          AND (np.state_val IS NULL OR UPPER(trim(COALESCE(p.detected_state_code, n.state_code))) = np.state_val))
        OR
        (np.scope_val = 'city'
          AND (np.state_val IS NULL OR UPPER(trim(COALESCE(p.detected_state_code, n.state_code))) = np.state_val)
          AND (np.city_val IS NULL OR LOWER(trim(COALESCE(p.detected_city_slug, n.city_slug))) = np.city_val))
      )
    GROUP BY 1, p.participant_id
  ),
  collections_agg AS (
    SELECT
      CASE
        WHEN np.scope_val = 'city' THEN a.neighborhood_id::TEXT
        WHEN np.scope_val = 'state' THEN LOWER(trim(n.city_slug))
        ELSE UPPER(trim(n.state_code))
      END AS region_key,
      c.participant_id,
      COUNT(*)::NUMERIC AS collections_count,
      MAX(c.created_at) AS last_at
    FROM public.collection_items c
    INNER JOIN public.artworks a ON a.id = c.artwork_id
    INNER JOIN public.neighborhoods n ON n.id = a.neighborhood_id
    CROSS JOIN normalized_params np
    WHERE a.status = 'published'
      AND to_char(c.created_at AT TIME ZONE 'America/Sao_Paulo', 'YYYY-MM') <= p_month
      AND (
        np.scope_val = 'br'
        OR
        (np.scope_val = 'state'
          AND (np.state_val IS NULL OR UPPER(trim(n.state_code)) = np.state_val))
        OR
        (np.scope_val = 'city'
          AND (np.state_val IS NULL OR UPPER(trim(n.state_code)) = np.state_val)
          AND (np.city_val IS NULL OR LOWER(trim(n.city_slug)) = np.city_val))
      )
    GROUP BY 1, c.participant_id
  ),
  all_pairs AS (
    SELECT region_key, participant_id FROM qr_agg WHERE region_key IS NOT NULL
    UNION
    SELECT region_key, participant_id FROM artworks_agg WHERE region_key IS NOT NULL
    UNION
    SELECT region_key, participant_id FROM pins_agg WHERE region_key IS NOT NULL
    UNION
    SELECT region_key, participant_id FROM collections_agg WHERE region_key IS NOT NULL
  ),
  scored AS (
    SELECT
      ap.region_key,
      ap.participant_id,
      ROUND(
        (COALESCE(q.qr_count, 0) * 10.0)
        + (COALESCE(aw.artworks_count, 0) * 3.0)
        + ((COALESCE(pn.pins_count, 0) + COALESCE(cl.collections_count, 0)) * 0.5),
        2
      ) AS pontos_moral,
      GREATEST(
        COALESCE(q.last_at, 'epoch'::TIMESTAMPTZ),
        COALESCE(aw.last_at, 'epoch'::TIMESTAMPTZ),
        COALESCE(pn.last_at, 'epoch'::TIMESTAMPTZ),
        COALESCE(cl.last_at, 'epoch'::TIMESTAMPTZ)
      ) AS last_event_at
    FROM all_pairs ap
    LEFT JOIN qr_agg q
      ON q.region_key = ap.region_key AND q.participant_id = ap.participant_id
    LEFT JOIN artworks_agg aw
      ON aw.region_key = ap.region_key AND aw.participant_id = ap.participant_id
    LEFT JOIN pins_agg pn
      ON pn.region_key = ap.region_key AND pn.participant_id = ap.participant_id
    LEFT JOIN collections_agg cl
      ON cl.region_key = ap.region_key AND cl.participant_id = ap.participant_id
  ),
  region_totals AS (
    SELECT region_key, COALESCE(SUM(pontos_moral), 0)::NUMERIC AS total_moral
    FROM scored
    WHERE pontos_moral > 0
    GROUP BY region_key
  )
  SELECT
    s.region_key,
    s.participant_id,
    s.pontos_moral,
    CASE
      WHEN rt.total_moral > 0 THEN ROUND((s.pontos_moral / rt.total_moral) * 100.0, 1)
      ELSE 0::NUMERIC
    END AS moral_pct,
    s.last_event_at
  FROM scored s
  INNER JOIN region_totals rt ON rt.region_key = s.region_key
  WHERE s.pontos_moral > 0
  ORDER BY s.region_key ASC, s.pontos_moral DESC, s.last_event_at ASC, s.participant_id ASC;
$$;

REVOKE ALL ON FUNCTION public.get_dominio_moral_by_region(TEXT, TEXT, TEXT, TEXT)
  FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_dominio_moral_by_region(TEXT, TEXT, TEXT, TEXT)
  TO service_role;

DROP FUNCTION IF EXISTS public.get_dominio_city_neighborhood_zones(text, text);

CREATE OR REPLACE FUNCTION public.get_dominio_city_neighborhood_zones(
  p_state_code TEXT,
  p_city_slug TEXT
)
RETURNS TABLE (
  neighborhood_id UUID,
  neighborhood_name TEXT,
  center_lat DOUBLE PRECISION,
  center_lng DOUBLE PRECISION,
  geojson_text TEXT
)
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
  SELECT
    tb.neighborhood_id,
    COALESCE(n.name, 'Bairro') AS neighborhood_name,
    extensions.ST_Y(extensions.ST_PointOnSurface(tb.geom)) AS center_lat,
    extensions.ST_X(extensions.ST_PointOnSurface(tb.geom)) AS center_lng,
    extensions.ST_AsGeoJSON(
      extensions.ST_SimplifyPreserveTopology(tb.geom, 0.00035),
      5
    ) AS geojson_text
  FROM public.territory_boundaries tb
  INNER JOIN public.neighborhoods n ON n.id = tb.neighborhood_id
  WHERE tb.territory_type = 'neighborhood'
    AND tb.active = true
    AND tb.neighborhood_id IS NOT NULL
    AND UPPER(trim(tb.state_code)) = UPPER(trim(p_state_code))
    AND LOWER(trim(tb.city_slug)) = LOWER(trim(p_city_slug))
  ORDER BY n.display_order ASC, n.name ASC;
$$;

REVOKE ALL ON FUNCTION public.get_dominio_city_neighborhood_zones(TEXT, TEXT)
  FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_dominio_city_neighborhood_zones(TEXT, TEXT)
  TO service_role;

NOTIFY pgrst, 'reload schema';
