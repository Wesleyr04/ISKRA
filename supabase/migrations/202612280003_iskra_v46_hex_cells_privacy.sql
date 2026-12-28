-- =============================================================================
-- ISKRA v4.6 — Grade Espacial Hexagonal Privacy-by-Design (LGPD)
-- - Adiciona `hex_cell_id` (índice hexagonal agregado ~750 m, equivalente a H3 res 7/8)
--   em `public.qr_scans` — ZERO armazenamento de latitude/longitude exatas!
-- - Atualiza `public.register_qr_scan` para gravar opcionalmente `p_hex_cell_id`
--   mantendo 100% de retrocompatibilidade e RLS Zero-Trust (`service_role` only).
-- - Cria `public.get_city_boundary_center` para retornar apenas o centróide
--   público de municípios em `territory_boundaries` (jamais coordenadas de usuários).
-- =============================================================================

ALTER TABLE public.qr_scans
  ADD COLUMN IF NOT EXISTS hex_cell_id text;

ALTER TABLE public.qr_scans
  DROP CONSTRAINT IF EXISTS qr_scans_hex_cell_id_chk;

ALTER TABLE public.qr_scans
  ADD CONSTRAINT qr_scans_hex_cell_id_chk
  CHECK (hex_cell_id IS NULL OR hex_cell_id ~ '^hx8:-?[0-9]{1,7}:-?[0-9]{1,7}$');

CREATE INDEX IF NOT EXISTS idx_qr_scans_hex_cell_dominio
  ON public.qr_scans (season_month, detected_state_code, detected_city_slug, hex_cell_id)
  WHERE counted_for_dominio = true AND hex_cell_id IS NOT NULL;

-- Substitui assinatura de 10 parâmetros pela versão estendida com `p_hex_cell_id DEFAULT NULL`
-- evitando ambiguidade de overload no PostgREST.
DROP FUNCTION IF EXISTS public.register_qr_scan(
  text, text, integer, text, text, uuid, text, text, integer, text
);

CREATE OR REPLACE FUNCTION public.register_qr_scan(
  p_qr_code text,
  p_session_hash text,
  p_max_force_per_artwork integer,
  p_location_scope text,
  p_location_status text,
  p_detected_neighborhood_id uuid DEFAULT NULL,
  p_detected_city_slug text DEFAULT NULL,
  p_detected_state_code text DEFAULT NULL,
  p_accuracy_meters integer DEFAULT NULL,
  p_pre_rejection_reason text DEFAULT NULL,
  p_hex_cell_id text DEFAULT NULL
)
RETURNS TABLE (
  operation_status text,
  artwork_slug text,
  counted_for_general_influence boolean,
  counted_for_dominio boolean,
  rejection_reason text,
  location_scope text,
  season_month text
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_now timestamptz := now();
  v_season_month char(7) := to_char(v_now AT TIME ZONE 'America/Sao_Paulo', 'YYYY-MM');
  v_artwork record;
  v_participant_status text;
  v_origin_active boolean;
  v_detected_active boolean;
  v_recent_exists boolean;
  v_month_count integer;
  v_final_scope text := COALESCE(p_location_scope, 'general');
  v_final_status text := COALESCE(p_location_status, 'not_requested');
  v_final_nb_id uuid := p_detected_neighborhood_id;
  v_final_city text := p_detected_city_slug;
  v_final_state char(2) := CASE
    WHEN p_detected_state_code IS NOT NULL AND btrim(p_detected_state_code) ~ '^[A-Z]{2}$'
    THEN btrim(p_detected_state_code)::char(2)
    ELSE NULL
  END;
  v_final_hex text := CASE
    WHEN p_hex_cell_id IS NOT NULL AND btrim(p_hex_cell_id) ~ '^hx8:-?[0-9]{1,7}:-?[0-9]{1,7}$'
    THEN btrim(p_hex_cell_id)
    ELSE NULL
  END;
  v_count_dominio boolean := false;
BEGIN
  IF p_qr_code IS NULL OR btrim(p_qr_code) = '' THEN
    RETURN QUERY SELECT 'not_found', NULL::text, false, false, 'invalid_code', 'general', v_season_month::text;
    RETURN;
  END IF;

  IF p_session_hash IS NULL OR char_length(p_session_hash) <> 64 THEN
    RETURN QUERY SELECT 'rejected', NULL::text, false, false, 'invalid_session', 'general', v_season_month::text;
    RETURN;
  END IF;

  IF p_max_force_per_artwork IS NULL OR p_max_force_per_artwork < 1 THEN
    RAISE EXCEPTION 'Invalid p_max_force_per_artwork';
  END IF;

  SELECT a.id, a.slug, a.status, a.participant_id, a.neighborhood_id
  INTO v_artwork
  FROM public.artworks AS a
  WHERE a.qr_code = btrim(p_qr_code)
  FOR UPDATE;

  IF NOT FOUND THEN
    RETURN QUERY SELECT 'not_found', NULL::text, false, false, 'artwork_not_found', 'general', v_season_month::text;
    RETURN;
  END IF;

  IF v_artwork.status <> 'published' THEN
    RETURN QUERY SELECT 'artwork_unavailable', v_artwork.slug, false, false, 'artwork_' || v_artwork.status, 'general', v_season_month::text;
    RETURN;
  END IF;

  IF p_pre_rejection_reason IS NOT NULL AND btrim(p_pre_rejection_reason) <> '' THEN
    INSERT INTO public.qr_scans (
      artwork_id, participant_id, origin_neighborhood_id,
      detected_neighborhood_id, detected_city_slug, detected_state_code,
      hex_cell_id, location_scope, location_status, accuracy_meters,
      season_month, session_hash,
      counted_for_general_influence, counted_for_dominio, rejection_reason, created_at
    ) VALUES (
      v_artwork.id, v_artwork.participant_id, v_artwork.neighborhood_id,
      NULL, NULL, NULL,
      NULL, 'general', v_final_status, p_accuracy_meters,
      v_season_month, p_session_hash,
      false, false, btrim(p_pre_rejection_reason), v_now
    );

    RETURN QUERY SELECT 'rejected', v_artwork.slug, false, false, btrim(p_pre_rejection_reason), 'general', v_season_month::text;
    RETURN;
  END IF;

  SELECT p.status INTO v_participant_status
  FROM public.participants AS p
  WHERE p.id = v_artwork.participant_id;

  IF v_participant_status IS DISTINCT FROM 'active' THEN
    RETURN QUERY SELECT 'rejected', v_artwork.slug, false, false, 'participant_restricted', 'general', v_season_month::text;
    RETURN;
  END IF;

  SELECT n.active INTO v_origin_active
  FROM public.neighborhoods AS n
  WHERE n.id = v_artwork.neighborhood_id;

  IF v_origin_active IS NOT TRUE THEN
    RETURN QUERY SELECT 'rejected', v_artwork.slug, false, false, 'origin_neighborhood_inactive', 'general', v_season_month::text;
    RETURN;
  END IF;

  SELECT EXISTS (
    SELECT 1
    FROM public.qr_scans AS s
    WHERE s.artwork_id = v_artwork.id
      AND s.session_hash = p_session_hash
      AND s.counted_for_general_influence = true
      AND s.created_at > (v_now - interval '24 hours')
  ) INTO v_recent_exists;

  IF v_recent_exists THEN
    INSERT INTO public.qr_scans (
      artwork_id, participant_id, origin_neighborhood_id,
      detected_neighborhood_id, detected_city_slug, detected_state_code,
      hex_cell_id, location_scope, location_status, accuracy_meters,
      season_month, session_hash,
      counted_for_general_influence, counted_for_dominio, rejection_reason, created_at
    ) VALUES (
      v_artwork.id, v_artwork.participant_id, v_artwork.neighborhood_id,
      NULL, NULL, NULL,
      NULL, 'general', v_final_status, p_accuracy_meters,
      v_season_month, p_session_hash,
      false, false, 'duplicate_24h', v_now
    );

    RETURN QUERY SELECT 'duplicate', v_artwork.slug, false, false, 'duplicate_24h', 'general', v_season_month::text;
    RETURN;
  END IF;

  SELECT count(*)::integer
  INTO v_month_count
  FROM public.qr_scans AS s
  WHERE s.artwork_id = v_artwork.id
    AND s.season_month = v_season_month
    AND s.counted_for_general_influence = true;

  IF v_month_count >= p_max_force_per_artwork THEN
    INSERT INTO public.qr_scans (
      artwork_id, participant_id, origin_neighborhood_id,
      detected_neighborhood_id, detected_city_slug, detected_state_code,
      hex_cell_id, location_scope, location_status, accuracy_meters,
      season_month, session_hash,
      counted_for_general_influence, counted_for_dominio, rejection_reason, created_at
    ) VALUES (
      v_artwork.id, v_artwork.participant_id, v_artwork.neighborhood_id,
      NULL, NULL, NULL,
      NULL, 'general', v_final_status, p_accuracy_meters,
      v_season_month, p_session_hash,
      false, false, 'artwork_cap_reached', v_now
    );

    RETURN QUERY SELECT 'cap_reached', v_artwork.slug, false, false, 'artwork_cap_reached', 'general', v_season_month::text;
    RETURN;
  END IF;

  IF v_final_scope = 'neighborhood' THEN
    IF v_final_nb_id IS NOT NULL AND v_final_city IS NOT NULL AND v_final_state IS NOT NULL THEN
      SELECT n.active INTO v_detected_active
      FROM public.neighborhoods AS n
      WHERE n.id = v_final_nb_id;

      IF v_detected_active IS TRUE THEN
        v_count_dominio := true;
      ELSE
        v_final_scope := 'general';
        v_final_nb_id := NULL;
        v_final_city := NULL;
        v_final_state := NULL;
        v_final_hex := NULL;
        v_count_dominio := false;
      END IF;
    ELSE
      v_final_scope := 'general';
      v_final_nb_id := NULL;
      v_final_city := NULL;
      v_final_state := NULL;
      v_final_hex := NULL;
    END IF;
  ELSIF v_final_scope = 'city' THEN
    IF v_final_city IS NOT NULL AND v_final_state IS NOT NULL THEN
      v_final_nb_id := NULL;
      v_count_dominio := true;
    ELSE
      v_final_scope := 'general';
      v_final_nb_id := NULL;
      v_final_city := NULL;
      v_final_state := NULL;
      v_final_hex := NULL;
    END IF;
  ELSIF v_final_scope = 'state' THEN
    IF v_final_state IS NOT NULL THEN
      v_final_nb_id := NULL;
      v_final_city := NULL;
      v_count_dominio := true;
    ELSE
      v_final_scope := 'general';
      v_final_nb_id := NULL;
      v_final_city := NULL;
      v_final_state := NULL;
      v_final_hex := NULL;
    END IF;
  ELSE
    v_final_scope := 'general';
    v_final_nb_id := NULL;
    v_final_city := NULL;
    v_final_state := NULL;
    v_final_hex := NULL;
    v_count_dominio := false;
  END IF;

  INSERT INTO public.qr_scans (
    artwork_id, participant_id, origin_neighborhood_id,
    detected_neighborhood_id, detected_city_slug, detected_state_code,
    hex_cell_id, location_scope, location_status, accuracy_meters,
    season_month, session_hash,
    counted_for_general_influence, counted_for_dominio, rejection_reason, created_at
  ) VALUES (
    v_artwork.id, v_artwork.participant_id, v_artwork.neighborhood_id,
    v_final_nb_id, v_final_city, v_final_state,
    v_final_hex, v_final_scope, v_final_status, p_accuracy_meters,
    v_season_month, p_session_hash,
    true, v_count_dominio, NULL, v_now
  );

  RETURN QUERY SELECT
    'counted',
    v_artwork.slug,
    true,
    v_count_dominio,
    NULL::text,
    v_final_scope,
    v_season_month::text;
END;
$$;

REVOKE ALL ON FUNCTION public.register_qr_scan(
  text, text, integer, text, text, uuid, text, text, integer, text, text
) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.register_qr_scan(
  text, text, integer, text, text, uuid, text, text, integer, text, text
) TO service_role;

-- Centróide geográfico público de município (para centralizar o mapa escuro em qualquer cidade)
CREATE OR REPLACE FUNCTION public.get_city_boundary_center(
  p_state_code text,
  p_city_slug text
)
RETURNS TABLE (
  center_lat double precision,
  center_lng double precision
)
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
BEGIN
  IF p_state_code IS NULL OR p_city_slug IS NULL THEN
    RETURN;
  END IF;

  RETURN QUERY
  SELECT
    extensions.ST_Y(extensions.ST_Centroid(tb.geom))::double precision AS center_lat,
    extensions.ST_X(extensions.ST_Centroid(tb.geom))::double precision AS center_lng
  FROM public.territory_boundaries AS tb
  WHERE tb.active = true
    AND tb.territory_type = 'city'
    AND btrim(tb.state_code::text) = upper(btrim(p_state_code))
    AND tb.city_slug = lower(btrim(p_city_slug))
  LIMIT 1;
END;
$$;

REVOKE ALL ON FUNCTION public.get_city_boundary_center(text, text)
  FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_city_boundary_center(text, text)
  TO service_role;

NOTIFY pgrst, 'reload schema';
