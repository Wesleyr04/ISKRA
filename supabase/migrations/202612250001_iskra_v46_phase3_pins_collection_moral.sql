-- =============================================================================
-- ISKRA v4.6 — Fase 3 Migration: Alfinetes, Coleção e Moral
-- Referência: iskra_documenta_o_t_cnica_consolidada_v4_6.md (Seções 6, 7, 8, 12.10–12.14)
--
-- Regras invioláveis:
-- - Estritamente incremental: preserva 100% dos dados existentes no Supabase
--   (participants, artworks, artwork_images, qr_scans, neighborhoods, city_maps,
--    territory_boundaries, qr_promo_templates, profiles).
-- - Separação absoluta DOMÍNIO vs. MORAL: nenhuma escrita em qr_scans.
-- - RLS Zero Trust + REVOKE em PUBLIC/anon/authenticated + GRANT service_role.
-- - RPCs SECURITY DEFINER com SET search_path = '' e locks SELECT ... FOR UPDATE.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. Tabela `public.artwork_pins` (Seção 12.10)
-- Intervenções visuais em camada separada da imagem original; retirada lógica.
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.artwork_pins (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  artwork_id uuid NOT NULL REFERENCES public.artworks(id) ON DELETE RESTRICT,
  participant_id uuid NOT NULL REFERENCES public.participants(id) ON DELETE RESTRICT,
  status text NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'removed')),
  placement_data jsonb NOT NULL CHECK (jsonb_typeof(placement_data) = 'object'),
  created_at timestamptz NOT NULL DEFAULT now(),
  removed_at timestamptz,
  CONSTRAINT artwork_pins_status_removed_at_chk CHECK (
    (status = 'active' AND removed_at IS NULL)
    OR (status = 'removed' AND removed_at IS NOT NULL)
  )
);

-- Índice único parcial: no máximo 1 alfinete ativo por (artwork_id, participant_id)
CREATE UNIQUE INDEX IF NOT EXISTS uq_artwork_pins_one_active_per_participant
  ON public.artwork_pins (artwork_id, participant_id)
  WHERE status = 'active';

-- Índice para cálculo de Hype e listagem de intervenções ativas
CREATE INDEX IF NOT EXISTS idx_artwork_pins_artwork_status
  ON public.artwork_pins (artwork_id, status);

-- Índice para histórico individual (incluindo autorização histórica de visualização por obra)
CREATE INDEX IF NOT EXISTS idx_artwork_pins_participant_history
  ON public.artwork_pins (participant_id, artwork_id, created_at DESC);

-- Índice auxiliar para limite diário de novas alfinetadas por participante
CREATE INDEX IF NOT EXISTS idx_artwork_pins_participant_created
  ON public.artwork_pins (participant_id, created_at DESC);

-- -----------------------------------------------------------------------------
-- 2. Tabela `public.artwork_collection_entries` (Seção 12.11)
-- Registro persistente da 1.ª alfinetada bem-sucedida; retirada não apaga a coleção.
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.artwork_collection_entries (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  participant_id uuid NOT NULL REFERENCES public.participants(id) ON DELETE RESTRICT,
  artwork_id uuid NOT NULL REFERENCES public.artworks(id) ON DELETE RESTRICT,
  first_pin_id uuid REFERENCES public.artwork_pins(id) ON DELETE RESTRICT,
  acquired_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT uq_artwork_collection_participant_artwork UNIQUE (participant_id, artwork_id)
);

CREATE INDEX IF NOT EXISTS idx_artwork_collection_participant_acquired
  ON public.artwork_collection_entries (participant_id, acquired_at DESC);

-- -----------------------------------------------------------------------------
-- 3. Tabela `public.participant_activity_events` (Seção 12.12)
-- Livro-razão imutável dos 3 pilares da Moral: Produção, Circulação, Reconhecimento.
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.participant_activity_events (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  participant_id uuid NOT NULL REFERENCES public.participants(id) ON DELETE RESTRICT,
  actor_participant_id uuid NOT NULL REFERENCES public.participants(id) ON DELETE RESTRICT,
  artwork_id uuid REFERENCES public.artworks(id) ON DELETE RESTRICT,
  event_type text NOT NULL CHECK (
    event_type IN (
      'production_published',
      'recognition_pin_received',
      'circulation_pin_created'
    )
  ),
  pillar text NOT NULL CHECK (pillar IN ('production', 'recognition', 'circulation')),
  source_table text NOT NULL CHECK (char_length(btrim(source_table)) >= 2),
  source_id uuid NOT NULL,
  valid boolean NOT NULL DEFAULT true,
  created_at timestamptz NOT NULL DEFAULT now(),
  reversed_at timestamptz,
  CONSTRAINT participant_activity_events_pillar_type_chk CHECK (
    (event_type = 'production_published' AND pillar = 'production')
    OR (event_type = 'recognition_pin_received' AND pillar = 'recognition')
    OR (event_type = 'circulation_pin_created' AND pillar = 'circulation')
  ),
  CONSTRAINT participant_activity_events_valid_reversed_chk CHECK (
    (valid = true AND reversed_at IS NULL)
    OR (valid = false AND reversed_at IS NOT NULL)
  ),
  CONSTRAINT uq_participant_activity_events_source UNIQUE (source_table, source_id, event_type)
);

-- Índice para agregação determinística dos pilares válidos por participante
CREATE INDEX IF NOT EXISTS idx_participant_activity_events_pillar_valid
  ON public.participant_activity_events (participant_id, pillar, created_at)
  WHERE valid = true;

-- Índice único parcial anti-farm (Seção 8.3, 8.4 e 12.14):
-- garante no máximo 1 evento pontuável por (actor_participant_id, artwork_id, event_type)
-- para eventos de alfinetada, impedindo farm por retirar e alfinetar novamente.
CREATE UNIQUE INDEX IF NOT EXISTS uq_participant_activity_events_pin_once
  ON public.participant_activity_events (actor_participant_id, artwork_id, event_type)
  WHERE event_type IN ('circulation_pin_created', 'recognition_pin_received')
    AND artwork_id IS NOT NULL;

CREATE INDEX IF NOT EXISTS idx_participant_activity_events_artwork_type
  ON public.participant_activity_events (artwork_id, event_type)
  WHERE artwork_id IS NOT NULL;

-- -----------------------------------------------------------------------------
-- 4. RLS Zero Trust e Permissões Explícitas (Seções 6.7, 8.8 e 11.2)
-- Impede leitura direta não autorizada de alfinetes/Coleção e impede qualquer
-- escrita direta em eventos de Moral fora do servidor autorizado (`service_role`).
-- -----------------------------------------------------------------------------
ALTER TABLE public.artwork_pins ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.artwork_collection_entries ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.participant_activity_events ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.artwork_pins FROM PUBLIC, anon, authenticated;
REVOKE ALL ON TABLE public.artwork_collection_entries FROM PUBLIC, anon, authenticated;
REVOKE ALL ON TABLE public.participant_activity_events FROM PUBLIC, anon, authenticated;

GRANT ALL ON TABLE public.artwork_pins TO service_role;
GRANT ALL ON TABLE public.artwork_collection_entries TO service_role;
GRANT ALL ON TABLE public.participant_activity_events TO service_role;

DROP POLICY IF EXISTS "artwork_pins_deny_clients" ON public.artwork_pins;
CREATE POLICY "artwork_pins_deny_clients"
  ON public.artwork_pins FOR ALL
  USING (false)
  WITH CHECK (false);

DROP POLICY IF EXISTS "artwork_collection_entries_deny_clients" ON public.artwork_collection_entries;
CREATE POLICY "artwork_collection_entries_deny_clients"
  ON public.artwork_collection_entries FOR ALL
  USING (false)
  WITH CHECK (false);

DROP POLICY IF EXISTS "participant_activity_events_deny_clients" ON public.participant_activity_events;
CREATE POLICY "participant_activity_events_deny_clients"
  ON public.participant_activity_events FOR ALL
  USING (false)
  WITH CHECK (false);

-- -----------------------------------------------------------------------------
-- 5. Backfill idempotente + Trigger transacional do Pilar Produção (`artworks`)
-- Emite `production_published` quando uma obra é publicada e aplica estorno
-- lógico (`valid = false`, `reversed_at`) quando oculta ou removida por moderação.
-- -----------------------------------------------------------------------------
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
)
SELECT
  a.participant_id,
  a.participant_id,
  a.id,
  'production_published',
  'production',
  'artworks',
  a.id,
  true,
  a.created_at
FROM public.artworks AS a
WHERE a.status = 'published'
ON CONFLICT (source_table, source_id, event_type) DO NOTHING;

CREATE OR REPLACE FUNCTION public.sync_artwork_production_moral_event()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
BEGIN
  IF TG_OP = 'INSERT' THEN
    IF NEW.status = 'published' THEN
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
        NEW.participant_id,
        NEW.participant_id,
        NEW.id,
        'production_published',
        'production',
        'artworks',
        NEW.id,
        true,
        COALESCE(NEW.created_at, now())
      )
      ON CONFLICT (source_table, source_id, event_type) DO NOTHING;
    END IF;
    RETURN NEW;
  END IF;

  IF TG_OP = 'UPDATE' AND NEW.status IS DISTINCT FROM OLD.status THEN
    IF NEW.status = 'published' THEN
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
        NEW.participant_id,
        NEW.participant_id,
        NEW.id,
        'production_published',
        'production',
        'artworks',
        NEW.id,
        true,
        now()
      )
      ON CONFLICT (source_table, source_id, event_type)
      DO UPDATE SET
        valid = true,
        reversed_at = NULL;
    ELSIF NEW.status IN ('hidden', 'deleted') THEN
      UPDATE public.participant_activity_events
      SET
        valid = false,
        reversed_at = COALESCE(reversed_at, now())
      WHERE source_table = 'artworks'
        AND source_id = NEW.id
        AND event_type = 'production_published'
        AND valid = true;
    END IF;
  END IF;

  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_artworks_sync_production_moral_event ON public.artworks;
CREATE TRIGGER trg_artworks_sync_production_moral_event
  AFTER INSERT OR UPDATE OF status ON public.artworks
  FOR EACH ROW
  EXECUTE FUNCTION public.sync_artwork_production_moral_event();

REVOKE ALL ON FUNCTION public.sync_artwork_production_moral_event()
  FROM PUBLIC, anon, authenticated;

-- -----------------------------------------------------------------------------
-- 6. RPC Transacional: `public.create_artwork_pin`
-- Garante atomicamente sob concorrência (`SELECT ... FOR UPDATE`):
-- - Obra publicada + participante ativo + proibição de autoalfinetada;
-- - Máximo 1 alfinete ativo por (artwork_id, participant_id);
-- - Limite diário de novas alfinetadas (`p_max_new_pins_per_day`, BRT);
-- - 1.ª alfinetada cria entrada única na Coleção e emite +1 Circulação (autor do pin)
--   e +1 Reconhecimento (autor da obra); alfinetadas posteriores após retirada
--   alteram apenas o Hype e criam novo registro visual sem duplicar Coleção/Moral.
-- -----------------------------------------------------------------------------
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
  INSERT INTO public.artwork_pins (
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
  RETURNING id INTO v_pin_id;

  -- Entrada persistente na Coleção somente na 1.ª alfinetada bem-sucedida
  INSERT INTO public.artwork_collection_entries (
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
  ON CONFLICT (participant_id, artwork_id) DO NOTHING
  RETURNING id INTO v_collection_inserted;

  v_is_first_pin := v_collection_inserted IS NOT NULL;

  -- Eventos de Moral somente na 1.ª alfinetada (garantido também pelo índice único parcial)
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

-- -----------------------------------------------------------------------------
-- 7. RPC Transacional: `public.remove_artwork_pin`
-- Retirada lógica exclusiva do próprio alfinete ativo:
-- - Nunca remove alfinete de terceiro;
-- - Decrementa Hype atomicamente;
-- - Preserva histórico em artwork_pins, artwork_collection_entries e Moral.
-- -----------------------------------------------------------------------------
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
DECLARE
  v_now timestamptz := now();
  v_pin_id uuid;
  v_hype integer;
BEGIN
  IF p_artwork_id IS NULL OR p_participant_id IS NULL THEN
    RAISE EXCEPTION 'INVALID_PIN_INPUT';
  END IF;

  -- Lock pessimista na obra para manter consistência do Hype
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

  UPDATE public.artwork_pins
  SET
    status = 'removed',
    removed_at = v_now
  WHERE id = v_pin_id;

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

-- Recarrega schema cache do PostgREST
NOTIFY pgrst, 'reload schema';
