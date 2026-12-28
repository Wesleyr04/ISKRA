-- =============================================================================
-- ISKRA v4.6 — "Um Salve" (140 chars), GPS Quantizado em Hexágono (~750 m) nos
-- Alfinetes e Separação Definitiva da COLEÇÃO (`public.collection_items`)
--
-- Regras de segurança & Privacy-by-Design (LGPD):
-- - ZERO colunas de latitude/longitude exatas em `artwork_pins` (apenas
--   `hex_cell_id` agregado ~750 m + UF/cidade/bairro);
-- - `public.collection_items` dedicada e 100% isolada de `artwork_pins` e do
--   livro-razão de Moral (`participant_activity_events`), com RLS Zero-Trust;
-- - `public.create_artwork_pin` deixa de gravar na Coleção automaticamente;
-- - Preserva 100% dos dados existentes.
-- =============================================================================

-- 1. Evolução incremental de `public.artwork_pins` (salve + zona hexagonal agregada)
ALTER TABLE public.artwork_pins
  ADD COLUMN IF NOT EXISTS salve text,
  ADD COLUMN IF NOT EXISTS hex_cell_id text,
  ADD COLUMN IF NOT EXISTS detected_state_code char(2),
  ADD COLUMN IF NOT EXISTS detected_city_slug text,
  ADD COLUMN IF NOT EXISTS detected_neighborhood_id uuid REFERENCES public.neighborhoods(id);

ALTER TABLE public.artwork_pins
  DROP CONSTRAINT IF EXISTS artwork_pins_salve_chk;

ALTER TABLE public.artwork_pins
  ADD CONSTRAINT artwork_pins_salve_chk
  CHECK (salve IS NULL OR (char_length(salve) <= 140 AND salve !~ '[<>]'));

ALTER TABLE public.artwork_pins
  DROP CONSTRAINT IF EXISTS artwork_pins_hex_cell_id_chk;

ALTER TABLE public.artwork_pins
  ADD CONSTRAINT artwork_pins_hex_cell_id_chk
  CHECK (hex_cell_id IS NULL OR hex_cell_id ~ '^hx8:-?[0-9]{1,7}:-?[0-9]{1,7}$');

CREATE INDEX IF NOT EXISTS idx_artwork_pins_hex_cell_active
  ON public.artwork_pins (detected_state_code, detected_city_slug, hex_cell_id)
  WHERE status = 'active' AND hex_cell_id IS NOT NULL;

-- 2. Nova tabela dedicada exclusivamente à COLEÇÃO pessoal (zero impacto na Moral)
CREATE TABLE IF NOT EXISTS public.collection_items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  participant_id uuid NOT NULL REFERENCES public.participants(id) ON DELETE CASCADE,
  artwork_id uuid NOT NULL REFERENCES public.artworks(id) ON DELETE CASCADE,
  created_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT uq_collection_items_participant_artwork UNIQUE (participant_id, artwork_id)
);

CREATE INDEX IF NOT EXISTS idx_collection_items_participant_created
  ON public.collection_items (participant_id, created_at DESC);

ALTER TABLE public.collection_items ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.collection_items FROM PUBLIC, anon, authenticated;
GRANT SELECT, INSERT, DELETE ON TABLE public.collection_items TO service_role;

-- 3. Atualiza `public.create_artwork_pin`:
--    - Grava `salve` (<= 140 chars) e metadados territoriais agregados (`hex_cell_id`, UF, cidade, bairro);
--    - NÃO insere mais na Coleção (separação definitiva);
--    - Mantém Moral (+1 Circulação / +1 Reconhecimento) idempotente na 1.ª alfinetada.
DROP FUNCTION IF EXISTS public.create_artwork_pin(uuid, uuid, jsonb, integer);

CREATE OR REPLACE FUNCTION public.create_artwork_pin(
  p_artwork_id uuid,
  p_participant_id uuid,
  p_placement_data jsonb,
  p_max_new_pins_per_day integer DEFAULT 30,
  p_salve text DEFAULT NULL,
  p_hex_cell_id text DEFAULT NULL,
  p_detected_state_code text DEFAULT NULL,
  p_detected_city_slug text DEFAULT NULL,
  p_detected_neighborhood_id uuid DEFAULT NULL
)
RETURNS TABLE (
  pin_id uuid,
  artwork_id uuid,
  participant_id uuid,
  status text,
  placement_data jsonb,
  created_at timestamptz,
  is_first_pin boolean,
  hype_count integer
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
#variable_conflict use_column
DECLARE
  v_now timestamptz := now();
  v_today_brt date := (v_now AT TIME ZONE 'America/Sao_Paulo')::date;
  v_daily_limit integer := GREATEST(1, LEAST(COALESCE(p_max_new_pins_per_day, 30), 500));
  v_artwork record;
  v_participant_status text;
  v_today_pins integer;
  v_had_previous_pin boolean := false;
  v_pin_id uuid;
  v_hype integer;
  v_clean_salve text := NULLIF(btrim(COALESCE(p_salve, '')), '');
  v_clean_hex text := CASE
    WHEN p_hex_cell_id IS NOT NULL AND btrim(p_hex_cell_id) ~ '^hx8:-?[0-9]{1,7}:-?[0-9]{1,7}$'
    THEN btrim(p_hex_cell_id)
    ELSE NULL
  END;
  v_clean_state char(2) := CASE
    WHEN p_detected_state_code IS NOT NULL AND btrim(p_detected_state_code) ~ '^[A-Z]{2}$'
    THEN upper(btrim(p_detected_state_code))::char(2)
    ELSE NULL
  END;
  v_clean_city text := NULLIF(lower(btrim(COALESCE(p_detected_city_slug, ''))), '');
BEGIN
  IF p_artwork_id IS NULL OR p_participant_id IS NULL THEN
    RAISE EXCEPTION 'INVALID_PIN_INPUT';
  END IF;

  IF p_placement_data IS NULL OR jsonb_typeof(p_placement_data) <> 'object' THEN
    RAISE EXCEPTION 'INVALID_PLACEMENT_DATA';
  END IF;

  IF v_clean_salve IS NOT NULL AND (char_length(v_clean_salve) > 140 OR v_clean_salve ~ '[<>]') THEN
    RAISE EXCEPTION 'INVALID_SALVE_TEXT';
  END IF;

  -- Lock pessimista na obra
  SELECT a.id, a.participant_id, a.status
  INTO v_artwork
  FROM public.artworks AS a
  WHERE a.id = p_artwork_id
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'ARTWORK_NOT_FOUND';
  END IF;

  IF v_artwork.status <> 'published' THEN
    RAISE EXCEPTION 'ARTWORK_NOT_PUBLISHED';
  END IF;

  IF v_artwork.participant_id = p_participant_id THEN
    RAISE EXCEPTION 'SELF_PIN_FORBIDDEN';
  END IF;

  -- Lock pessimista no participante
  SELECT p.status
  INTO v_participant_status
  FROM public.participants AS p
  WHERE p.id = p_participant_id
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'PARTICIPANT_NOT_FOUND';
  END IF;

  IF v_participant_status <> 'active' THEN
    RAISE EXCEPTION 'PARTICIPANT_RESTRICTED';
  END IF;

  -- Impede 2 alfinetes ativos simultâneos do mesmo participante na mesma obra
  IF EXISTS (
    SELECT 1
    FROM public.artwork_pins AS ap
    WHERE ap.artwork_id = p_artwork_id
      AND ap.participant_id = p_participant_id
      AND ap.status = 'active'
  ) THEN
    RAISE EXCEPTION 'ALREADY_PINNED';
  END IF;

  -- Verifica se é a 1.ª alfinetada histórica deste participante nesta obra
  SELECT EXISTS (
    SELECT 1
    FROM public.artwork_pins AS ap
    WHERE ap.artwork_id = p_artwork_id
      AND ap.participant_id = p_participant_id
  ) INTO v_had_previous_pin;

  -- Limite diário configurável de novas alfinetadas (dia civil em America/Sao_Paulo)
  SELECT COUNT(*)::integer
  INTO v_today_pins
  FROM public.artwork_pins AS ap
  WHERE ap.participant_id = p_participant_id
    AND (ap.created_at AT TIME ZONE 'America/Sao_Paulo')::date = v_today_brt;

  IF v_today_pins >= v_daily_limit THEN
    RAISE EXCEPTION 'DAILY_PIN_LIMIT_REACHED';
  END IF;

  INSERT INTO public.artwork_pins AS ap (
    artwork_id,
    participant_id,
    status,
    placement_data,
    salve,
    hex_cell_id,
    detected_state_code,
    detected_city_slug,
    detected_neighborhood_id,
    created_at
  ) VALUES (
    p_artwork_id,
    p_participant_id,
    'active',
    p_placement_data,
    v_clean_salve,
    v_clean_hex,
    v_clean_state,
    v_clean_city,
    p_detected_neighborhood_id,
    v_now
  )
  RETURNING ap.id INTO v_pin_id;

  -- Eventos de Moral somente na 1.ª alfinetada (protegido pelo índice único parcial)
  INSERT INTO public.participant_activity_events (
    participant_id,
    actor_participant_id,
    artwork_id,
    event_type,
    pillar,
    source_table,
    source_id,
    valid,
    created_at
  ) VALUES (
    p_participant_id,
    p_participant_id,
    p_artwork_id,
    'circulation_pin_created',
    'circulation',
    'artwork_pins',
    v_pin_id,
    true,
    v_now
  )
  ON CONFLICT DO NOTHING;

  INSERT INTO public.participant_activity_events (
    participant_id,
    actor_participant_id,
    artwork_id,
    event_type,
    pillar,
    source_table,
    source_id,
    valid,
    created_at
  ) VALUES (
    v_artwork.participant_id,
    p_participant_id,
    p_artwork_id,
    'recognition_pin_received',
    'recognition',
    'artwork_pins',
    v_pin_id,
    true,
    v_now
  )
  ON CONFLICT DO NOTHING;

  SELECT COUNT(*)::integer
  INTO v_hype
  FROM public.artwork_pins AS ap
  WHERE ap.artwork_id = p_artwork_id
    AND ap.status = 'active';

  RETURN QUERY SELECT
    v_pin_id,
    p_artwork_id,
    p_participant_id,
    'active'::text,
    p_placement_data,
    v_now,
    NOT v_had_previous_pin,
    v_hype;
END;
$$;

REVOKE ALL ON FUNCTION public.create_artwork_pin(
  uuid, uuid, jsonb, integer, text, text, text, text, uuid
) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.create_artwork_pin(
  uuid, uuid, jsonb, integer, text, text, text, text, uuid
) TO service_role;

NOTIFY pgrst, 'reload schema';
