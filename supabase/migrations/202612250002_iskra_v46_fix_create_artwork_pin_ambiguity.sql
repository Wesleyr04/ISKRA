-- =============================================================================
-- ISKRA v4.6 — Fase 3 Hotfix Migration 0002:
-- Corrige erro PostgreSQL 42702 ("column reference participant_id is ambiguous")
-- na RPC `public.create_artwork_pin` causado pela colisão entre os nomes das
-- colunas de saída de `RETURNS TABLE (artwork_id, participant_id, ...)` e
-- `ON CONFLICT (participant_id, artwork_id)`.
--
-- Estritamente incremental: preserva 100% dos dados existentes, mantém
-- SECURITY DEFINER, SET search_path = '', locks FOR UPDATE e GRANT exclusivo
-- para `service_role`.
-- =============================================================================

CREATE OR REPLACE FUNCTION public.create_artwork_pin(
  p_artwork_id uuid,
  p_participant_id uuid,
  p_placement_data jsonb,
  p_max_new_pins_per_day integer DEFAULT 30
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
  v_pin_id uuid;
  v_collection_inserted uuid;
  v_is_first_pin boolean := false;
  v_hype integer;
BEGIN
  IF p_artwork_id IS NULL OR p_participant_id IS NULL THEN
    RAISE EXCEPTION 'INVALID_PIN_INPUT';
  END IF;

  IF p_placement_data IS NULL OR jsonb_typeof(p_placement_data) <> 'object' THEN
    RAISE EXCEPTION 'INVALID_PLACEMENT_DATA';
  END IF;

  -- Lock pessimista na obra (serializa concorrência de pin/Hype nesta obra)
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

  -- Lock pessimista no participante (serializa limite diário e status ativo)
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

  -- Limite diário configurável de novas alfinetadas (dia civil em America/Sao_Paulo)
  SELECT COUNT(*)::integer
  INTO v_today_pins
  FROM public.artwork_pins AS ap
  WHERE ap.participant_id = p_participant_id
    AND (ap.created_at AT TIME ZONE 'America/Sao_Paulo')::date = v_today_brt;

  IF v_today_pins >= v_daily_limit THEN
    RAISE EXCEPTION 'DAILY_PIN_LIMIT_REACHED';
  END IF;

  -- Cria novo registro histórico de alfinete ativo (jamais sobrescreve anteriores)
  INSERT INTO public.artwork_pins AS ap (
    artwork_id,
    participant_id,
    status,
    placement_data,
    created_at
  ) VALUES (
    p_artwork_id,
    p_participant_id,
    'active',
    p_placement_data,
    v_now
  )
  RETURNING ap.id INTO v_pin_id;

  -- Entrada persistente na Coleção somente na 1.ª alfinetada (constraint explícita sem ambiguidade PL/pgSQL)
  INSERT INTO public.artwork_collection_entries AS ace (
    participant_id,
    artwork_id,
    first_pin_id,
    acquired_at
  ) VALUES (
    p_participant_id,
    p_artwork_id,
    v_pin_id,
    v_now
  )
  ON CONFLICT ON CONSTRAINT uq_artwork_collection_participant_artwork DO NOTHING
  RETURNING ace.id INTO v_collection_inserted;

  v_is_first_pin := v_collection_inserted IS NOT NULL;

  -- Eventos de Moral somente na 1.ª alfinetada (protegido também pelo índice único parcial)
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
    v_is_first_pin,
    v_hype;
END;
$$;

REVOKE ALL ON FUNCTION public.create_artwork_pin(uuid, uuid, jsonb, integer)
  FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.create_artwork_pin(uuid, uuid, jsonb, integer)
  TO service_role;

CREATE OR REPLACE FUNCTION public.remove_artwork_pin(
  p_artwork_id uuid,
  p_participant_id uuid
)
RETURNS TABLE (
  removed_pin_id uuid,
  removed_at timestamptz,
  hype_count integer
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
#variable_conflict use_column
DECLARE
  v_now timestamptz := now();
  v_pin_id uuid;
  v_hype integer;
BEGIN
  IF p_artwork_id IS NULL OR p_participant_id IS NULL THEN
    RAISE EXCEPTION 'INVALID_PIN_INPUT';
  END IF;

  PERFORM 1
  FROM public.artworks AS a
  WHERE a.id = p_artwork_id
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'ARTWORK_NOT_FOUND';
  END IF;

  SELECT ap.id
  INTO v_pin_id
  FROM public.artwork_pins AS ap
  WHERE ap.artwork_id = p_artwork_id
    AND ap.participant_id = p_participant_id
    AND ap.status = 'active'
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'ACTIVE_PIN_NOT_FOUND';
  END IF;

  UPDATE public.artwork_pins AS ap
  SET
    status = 'removed',
    removed_at = v_now
  WHERE ap.id = v_pin_id;

  SELECT COUNT(*)::integer
  INTO v_hype
  FROM public.artwork_pins AS ap
  WHERE ap.artwork_id = p_artwork_id
    AND ap.status = 'active';

  RETURN QUERY SELECT v_pin_id, v_now, v_hype;
END;
$$;

REVOKE ALL ON FUNCTION public.remove_artwork_pin(uuid, uuid)
  FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.remove_artwork_pin(uuid, uuid)
  TO service_role;

NOTIFY pgrst, 'reload schema';
