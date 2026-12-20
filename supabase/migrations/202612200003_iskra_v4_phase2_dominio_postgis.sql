-- =============================================================================
-- ISKRA v4.4 — Fase 2 Migration 0003:
-- - Grants explícitos least-privilege (corrige 42501 em projetos sem default grants)
-- - Tabela territory_boundaries (PostGIS no schema `extensions`)
-- - Tabela qr_scans com congelamento histórico (sem persistência de lat/lng)
-- - Trigger de imutabilidade geográfica de neighborhoods
-- - Índices oficiais da Seção 9.11
-- - RPCs SECURITY DEFINER: resolve_territory_from_point e register_qr_scan
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. Grants explícitos least-privilege nas tabelas da Fase 1 (RLS permanece ativo)
-- -----------------------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO anon, authenticated, service_role;
GRANT USAGE ON SCHEMA extensions TO service_role;

GRANT ALL ON ALL TABLES IN SCHEMA public TO service_role;
GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO service_role;

-- Leitura pública apenas nas tabelas públicas (filtradas por políticas RLS)
GRANT SELECT ON public.neighborhoods, public.city_maps, public.participants, public.artworks, public.artwork_images
  TO anon, authenticated;

-- Staff autenticado (validado por RLS is_admin / is_editorial_staff)
GRANT SELECT ON public.profiles, public.artwork_contacts, public.admin_audit_logs TO authenticated;
GRANT INSERT ON public.admin_audit_logs TO authenticated;
GRANT UPDATE ON public.artworks TO authenticated;
GRANT INSERT, UPDATE, DELETE ON public.neighborhoods, public.city_maps TO authenticated;

-- Revoga qualquer privilégio acidental de anon/authenticated em tabelas estritamente privadas
REVOKE ALL ON public.participant_credentials, public.upload_sessions, public.security_rate_limits
  FROM PUBLIC, anon, authenticated;

-- -----------------------------------------------------------------------------
-- 2. Geometrias Territoriais (Seção 9.9 — PostGIS no schema `extensions`)
-- -----------------------------------------------------------------------------
CREATE TABLE public.territory_boundaries (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  territory_type text NOT NULL CHECK (territory_type IN ('state', 'city', 'neighborhood')),
  state_code char(2) NOT NULL CHECK (state_code ~ '^[A-Z]{2}$'),
  city_slug text CHECK (city_slug IS NULL OR city_slug ~ '^[a-z0-9]+(?:-[a-z0-9]+)*$'),
  neighborhood_id uuid REFERENCES public.neighborhoods(id) ON DELETE RESTRICT,
  geom extensions.geometry(MultiPolygon, 4326) NOT NULL,
  source_name text NOT NULL CHECK (char_length(btrim(source_name)) >= 2),
  source_license text,
  active boolean NOT NULL DEFAULT true,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT territory_boundaries_type_consistency_chk CHECK (
    (territory_type = 'state' AND city_slug IS NULL AND neighborhood_id IS NULL)
    OR (territory_type = 'city' AND city_slug IS NOT NULL AND neighborhood_id IS NULL)
    OR (territory_type = 'neighborhood' AND city_slug IS NOT NULL AND neighborhood_id IS NOT NULL)
  )
);

CREATE INDEX idx_territory_boundaries_geom
  ON public.territory_boundaries USING GIST (geom);

CREATE INDEX idx_territory_boundaries_lookup
  ON public.territory_boundaries (territory_type, state_code, city_slug, active);

CREATE TRIGGER trg_territory_boundaries_updated_at
  BEFORE UPDATE ON public.territory_boundaries
  FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();

-- -----------------------------------------------------------------------------
-- 3. Scans de QR Code, Influência Geral e DOMÍNIO (Seção 9.8)
-- Jamais persiste latitude ou longitude precisas — apenas território resolvido e accuracy_meters.
-- -----------------------------------------------------------------------------
CREATE TABLE public.qr_scans (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  artwork_id uuid NOT NULL REFERENCES public.artworks(id) ON DELETE RESTRICT,
  participant_id uuid NOT NULL REFERENCES public.participants(id) ON DELETE RESTRICT,
  origin_neighborhood_id uuid NOT NULL REFERENCES public.neighborhoods(id) ON DELETE RESTRICT,
  detected_neighborhood_id uuid REFERENCES public.neighborhoods(id) ON DELETE RESTRICT,
  detected_city_slug text CHECK (detected_city_slug IS NULL OR detected_city_slug ~ '^[a-z0-9]+(?:-[a-z0-9]+)*$'),
  detected_state_code char(2) CHECK (detected_state_code IS NULL OR detected_state_code ~ '^[A-Z]{2}$'),
  location_scope text NOT NULL CHECK (location_scope IN ('neighborhood', 'city', 'state', 'general')),
  location_status text NOT NULL CHECK (
    location_status IN ('verified', 'denied', 'unavailable', 'timeout', 'inaccurate', 'unsupported', 'not_requested')
  ),
  accuracy_meters integer CHECK (accuracy_meters IS NULL OR (accuracy_meters > 0 AND accuracy_meters <= 100000)),
  season_month char(7) NOT NULL CHECK (season_month ~ '^\d{4}-(0[1-9]|1[0-2])$'),
  session_hash text NOT NULL CHECK (char_length(session_hash) = 64),
  counted_for_general_influence boolean NOT NULL DEFAULT false,
  counted_for_dominio boolean NOT NULL DEFAULT false,
  rejection_reason text,
  created_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT qr_scans_scope_consistency_chk CHECK (
    (
      location_scope = 'general'
      AND counted_for_dominio = false
      AND detected_neighborhood_id IS NULL
      AND detected_city_slug IS NULL
      AND detected_state_code IS NULL
    )
    OR (
      location_scope = 'state'
      AND detected_state_code IS NOT NULL
      AND detected_city_slug IS NULL
      AND detected_neighborhood_id IS NULL
    )
    OR (
      location_scope = 'city'
      AND detected_state_code IS NOT NULL
      AND detected_city_slug IS NOT NULL
      AND detected_neighborhood_id IS NULL
    )
    OR (
      location_scope = 'neighborhood'
      AND detected_state_code IS NOT NULL
      AND detected_city_slug IS NOT NULL
      AND detected_neighborhood_id IS NOT NULL
    )
  ),
  CONSTRAINT qr_scans_dominio_requires_general_chk CHECK (
    counted_for_dominio = false OR counted_for_general_influence = true
  )
);

-- Índices obrigatórios da Seção 9.11
CREATE INDEX idx_qr_scans_dedup_24h
  ON public.qr_scans (artwork_id, session_hash, created_at DESC)
  WHERE counted_for_general_influence = true;

CREATE INDEX idx_qr_scans_dominio_neighborhood
  ON public.qr_scans (season_month, detected_neighborhood_id, participant_id)
  WHERE counted_for_dominio = true;

CREATE INDEX idx_qr_scans_dominio_city
  ON public.qr_scans (season_month, detected_city_slug, participant_id)
  WHERE counted_for_dominio = true;

CREATE INDEX idx_qr_scans_dominio_state
  ON public.qr_scans (season_month, detected_state_code, participant_id)
  WHERE counted_for_dominio = true;

CREATE INDEX idx_qr_scans_artwork_monthly_cap
  ON public.qr_scans (artwork_id, season_month)
  WHERE counted_for_general_influence = true;

CREATE INDEX idx_qr_scans_fog_of_war_neighborhood
  ON public.qr_scans (session_hash, detected_neighborhood_id)
  WHERE counted_for_dominio = true;

CREATE INDEX idx_qr_scans_fog_of_war_state
  ON public.qr_scans (session_hash, detected_state_code)
  WHERE counted_for_dominio = true;

-- -----------------------------------------------------------------------------
-- 4. Imutabilidade dos atributos geográficos de neighborhoods com scans históricos (Seção 6.7)
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.enforce_neighborhood_geo_immutability()
RETURNS trigger
LANGUAGE plpgsql
SET search_path = ''
AS $$
BEGIN
  IF (NEW.state_code IS DISTINCT FROM OLD.state_code OR NEW.city_slug IS DISTINCT FROM OLD.city_slug) THEN
    IF EXISTS (
      SELECT 1
      FROM public.qr_scans AS s
      WHERE s.origin_neighborhood_id = OLD.id
         OR s.detected_neighborhood_id = OLD.id
      LIMIT 1
    ) THEN
      RAISE EXCEPTION 'state_code and city_slug are immutable for neighborhoods referenced by qr_scans';
    END IF;
  END IF;
  RETURN NEW;
END;
$$;

CREATE TRIGGER trg_neighborhoods_geo_immutable
  BEFORE UPDATE ON public.neighborhoods
  FOR EACH ROW EXECUTE FUNCTION public.enforce_neighborhood_geo_immutability();

-- -----------------------------------------------------------------------------
-- 5. RLS Zero Trust e Grants para territory_boundaries e qr_scans
-- -----------------------------------------------------------------------------
ALTER TABLE public.territory_boundaries ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.qr_scans ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON public.territory_boundaries, public.qr_scans FROM PUBLIC, anon, authenticated;
GRANT ALL ON public.territory_boundaries, public.qr_scans TO service_role;

DROP POLICY IF EXISTS "territory_boundaries_deny_clients" ON public.territory_boundaries;
CREATE POLICY "territory_boundaries_deny_clients"
  ON public.territory_boundaries FOR ALL
  USING (public.is_admin())
  WITH CHECK (public.is_admin());

DROP POLICY IF EXISTS "qr_scans_deny_clients" ON public.qr_scans;
CREATE POLICY "qr_scans_deny_clients"
  ON public.qr_scans FOR ALL
  USING (false)
  WITH CHECK (false);

-- -----------------------------------------------------------------------------
-- 6. Função PostGIS de Resolução Territorial (nível mais específico, sem aproximação)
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
    AND extensions.ST_Contains(tb.geom, v_point)
  ORDER BY
    CASE tb.territory_type
      WHEN 'neighborhood' THEN 1
      WHEN 'city' THEN 2
      WHEN 'state' THEN 3
      ELSE 4
    END ASC
  LIMIT 1;
END;
$$;

REVOKE ALL ON FUNCTION public.resolve_territory_from_point(double precision, double precision)
  FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.resolve_territory_from_point(double precision, double precision)
  TO service_role;

-- -----------------------------------------------------------------------------
-- 7. RPC Transacional Oficial: register_qr_scan (Seção 7)
-- -----------------------------------------------------------------------------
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
  p_pre_rejection_reason text DEFAULT NULL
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

  -- Lock pessimista na linha da obra (evita corrida de teto mensal, dedup e edição administrativa)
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

  -- Motivo de rejeição prévio (bot, prefetch, rate limit)
  IF p_pre_rejection_reason IS NOT NULL AND btrim(p_pre_rejection_reason) <> '' THEN
    INSERT INTO public.qr_scans (
      artwork_id, participant_id, origin_neighborhood_id,
      detected_neighborhood_id, detected_city_slug, detected_state_code,
      location_scope, location_status, accuracy_meters,
      season_month, session_hash,
      counted_for_general_influence, counted_for_dominio, rejection_reason, created_at
    ) VALUES (
      v_artwork.id, v_artwork.participant_id, v_artwork.neighborhood_id,
      NULL, NULL, NULL,
      'general', v_final_status, p_accuracy_meters,
      v_season_month, p_session_hash,
      false, false, btrim(p_pre_rejection_reason), v_now
    );

    RETURN QUERY SELECT 'rejected', v_artwork.slug, false, false, btrim(p_pre_rejection_reason), 'general', v_season_month::text;
    RETURN;
  END IF;

  -- Validar participante ativo
  SELECT p.status INTO v_participant_status
  FROM public.participants AS p
  WHERE p.id = v_artwork.participant_id;

  IF v_participant_status IS DISTINCT FROM 'active' THEN
    RETURN QUERY SELECT 'rejected', v_artwork.slug, false, false, 'participant_restricted', 'general', v_season_month::text;
    RETURN;
  END IF;

  -- Validar bairro de origem ativo
  SELECT n.active INTO v_origin_active
  FROM public.neighborhoods AS n
  WHERE n.id = v_artwork.neighborhood_id;

  IF v_origin_active IS NOT TRUE THEN
    RETURN QUERY SELECT 'rejected', v_artwork.slug, false, false, 'origin_neighborhood_inactive', 'general', v_season_month::text;
    RETURN;
  END IF;

  -- Deduplicação móvel de 24 horas (por obra + session_hash, independente de GPS)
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
      location_scope, location_status, accuracy_meters,
      season_month, session_hash,
      counted_for_general_influence, counted_for_dominio, rejection_reason, created_at
    ) VALUES (
      v_artwork.id, v_artwork.participant_id, v_artwork.neighborhood_id,
      NULL, NULL, NULL,
      'general', v_final_status, p_accuracy_meters,
      v_season_month, p_session_hash,
      false, false, 'duplicate_24h', v_now
    );

    RETURN QUERY SELECT 'duplicate', v_artwork.slug, false, false, 'duplicate_24h', 'general', v_season_month::text;
    RETURN;
  END IF;

  -- Teto mensal atômico por obra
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
      location_scope, location_status, accuracy_meters,
      season_month, session_hash,
      counted_for_general_influence, counted_for_dominio, rejection_reason, created_at
    ) VALUES (
      v_artwork.id, v_artwork.participant_id, v_artwork.neighborhood_id,
      NULL, NULL, NULL,
      'general', v_final_status, p_accuracy_meters,
      v_season_month, p_session_hash,
      false, false, 'artwork_cap_reached', v_now
    );

    RETURN QUERY SELECT 'cap_reached', v_artwork.slug, false, false, 'artwork_cap_reached', 'general', v_season_month::text;
    RETURN;
  END IF;

  -- Normaliza e valida território detectado (sem atribuir por aproximação nem usar bairro de origem)
  IF v_final_scope = 'neighborhood' THEN
    IF v_final_nb_id IS NOT NULL AND v_final_city IS NOT NULL AND v_final_state IS NOT NULL THEN
      SELECT n.active INTO v_detected_active
      FROM public.neighborhoods AS n
      WHERE n.id = v_final_nb_id;

      IF v_detected_active IS TRUE THEN
        v_count_dominio := true;
      ELSE
        -- Bairro detectado inativo: não atribui força territorial
        v_final_scope := 'general';
        v_final_nb_id := NULL;
        v_final_city := NULL;
        v_final_state := NULL;
        v_count_dominio := false;
      END IF;
    ELSE
      v_final_scope := 'general';
      v_final_nb_id := NULL;
      v_final_city := NULL;
      v_final_state := NULL;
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
    END IF;
  ELSE
    v_final_scope := 'general';
    v_final_nb_id := NULL;
    v_final_city := NULL;
    v_final_state := NULL;
    v_count_dominio := false;
  END IF;

  INSERT INTO public.qr_scans (
    artwork_id, participant_id, origin_neighborhood_id,
    detected_neighborhood_id, detected_city_slug, detected_state_code,
    location_scope, location_status, accuracy_meters,
    season_month, session_hash,
    counted_for_general_influence, counted_for_dominio, rejection_reason, created_at
  ) VALUES (
    v_artwork.id, v_artwork.participant_id, v_artwork.neighborhood_id,
    v_final_nb_id, v_final_city, v_final_state,
    v_final_scope, v_final_status, p_accuracy_meters,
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
  text, text, integer, text, text, uuid, text, text, integer, text
) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.register_qr_scan(
  text, text, integer, text, text, uuid, text, text, integer, text
) TO service_role;
