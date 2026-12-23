-- =============================================================================
-- ISKRA v4 — Migration Incremental:
--   Parte A: Reação por Moedas de Rua (4 · 3 · 2 · 1) via QR Code + Carteira BRT
--   Parte B: Limite atômico de 10 obras visíveis por artista/vulgo
-- Segurança Zero-Trust: RLS habilitado, REVOKE em PUBLIC/anon/authenticated,
-- GRANT EXECUTE exclusivo para service_role.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. Garantir colunas agregadas `moral` e `sparks_count` em `public.artworks`
-- -----------------------------------------------------------------------------
ALTER TABLE public.artworks
  ADD COLUMN IF NOT EXISTS sparks_count integer NOT NULL DEFAULT 0 CHECK (sparks_count >= 0);

ALTER TABLE public.artworks
  ADD COLUMN IF NOT EXISTS moral integer NOT NULL DEFAULT 0 CHECK (moral >= 0);

CREATE INDEX IF NOT EXISTS idx_artworks_participant_visible
  ON public.artworks (participant_id, status)
  WHERE status IN ('published', 'pending');

-- -----------------------------------------------------------------------------
-- 2. Tabela `public.street_coin_throws` (Moedas de Rua 4 · 3 · 2 · 1 por dia BRT)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.street_coin_throws (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  artwork_id uuid NOT NULL REFERENCES public.artworks(id) ON DELETE CASCADE,
  coin_value smallint NOT NULL CHECK (coin_value IN (1, 2, 3, 4)),
  visitor_id text NOT NULL CHECK (char_length(btrim(visitor_id)) BETWEEN 16 AND 128),
  device_day_hash char(64) NOT NULL CHECK (device_day_hash ~ '^[a-f0-9]{64}$'),
  network_day_hash char(64) NOT NULL CHECK (network_day_hash ~ '^[a-f0-9]{64}$'),
  day_brt date NOT NULL DEFAULT ((now() AT TIME ZONE 'America/Sao_Paulo')::date),
  created_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT uq_street_coins_artwork_visitor UNIQUE (artwork_id, visitor_id),
  CONSTRAINT uq_street_coins_artwork_device UNIQUE (artwork_id, device_day_hash),
  CONSTRAINT uq_street_coins_visitor_day_value UNIQUE (visitor_id, day_brt, coin_value),
  CONSTRAINT uq_street_coins_device_day_value UNIQUE (device_day_hash, day_brt, coin_value)
);

CREATE INDEX IF NOT EXISTS idx_street_coins_visitor_day
  ON public.street_coin_throws (visitor_id, day_brt);

CREATE INDEX IF NOT EXISTS idx_street_coins_device_day
  ON public.street_coin_throws (device_day_hash, day_brt);

CREATE INDEX IF NOT EXISTS idx_street_coins_network_day
  ON public.street_coin_throws (network_day_hash, day_brt);

CREATE INDEX IF NOT EXISTS idx_street_coins_artwork_created
  ON public.street_coin_throws (artwork_id, created_at DESC);

-- RLS Zero-Trust em `public.street_coin_throws`
ALTER TABLE public.street_coin_throws ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.street_coin_throws FROM PUBLIC, anon, authenticated;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.street_coin_throws TO service_role;

DROP POLICY IF EXISTS "street_coin_throws_deny_clients" ON public.street_coin_throws;
CREATE POLICY "street_coin_throws_deny_clients"
  ON public.street_coin_throws FOR ALL
  USING (false)
  WITH CHECK (false);

-- Garantir que anon nunca possa alterar `artworks.moral` diretamente
ALTER TABLE public.artworks ENABLE ROW LEVEL SECURITY;
REVOKE INSERT, UPDATE, DELETE ON TABLE public.artworks FROM PUBLIC, anon;

-- -----------------------------------------------------------------------------
-- 3. RPC Atômica: Arremesso de Moeda de Rua (`throw_street_coin`)
-- Trava transacional por visitante/dispositivo/rede/dia BRT contra concorrência.
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.throw_street_coin(
  p_artwork_id uuid,
  p_visitor_id text,
  p_coin_value smallint,
  p_device_day_hash text,
  p_network_day_hash text,
  p_day_brt date DEFAULT NULL,
  p_network_daily_cap integer DEFAULT 16
)
RETURNS TABLE (
  coin_value smallint,
  new_moral integer,
  remaining_coins smallint[],
  used_coins smallint[],
  day_brt date
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_visitor_id text;
  v_device_hash text;
  v_network_hash text;
  v_day_brt date;
  v_status text;
  v_new_moral integer;
  v_network_count integer;
  v_used_coins smallint[];
  v_remaining_coins smallint[];
BEGIN
  IF p_artwork_id IS NULL THEN
    RAISE EXCEPTION 'INVALID_ARTWORK_ID';
  END IF;

  IF p_coin_value IS NULL OR p_coin_value NOT IN (1, 2, 3, 4) THEN
    RAISE EXCEPTION 'INVALID_COIN_VALUE';
  END IF;

  v_visitor_id := btrim(COALESCE(p_visitor_id, ''));
  IF char_length(v_visitor_id) < 16 OR char_length(v_visitor_id) > 128 THEN
    RAISE EXCEPTION 'INVALID_VISITOR_ID';
  END IF;

  v_device_hash := lower(btrim(COALESCE(p_device_day_hash, '')));
  IF v_device_hash !~ '^[a-f0-9]{64}$' THEN
    RAISE EXCEPTION 'INVALID_DEVICE_HASH';
  END IF;

  v_network_hash := lower(btrim(COALESCE(p_network_day_hash, '')));
  IF v_network_hash !~ '^[a-f0-9]{64}$' THEN
    RAISE EXCEPTION 'INVALID_NETWORK_HASH';
  END IF;

  v_day_brt := COALESCE(p_day_brt, (now() AT TIME ZONE 'America/Sao_Paulo')::date);

  -- Locks transacionais determinísticos para serializar tentativas paralelas da mesma carteira/aparelho/rede
  PERFORM pg_advisory_xact_lock(hashtext('iskra:coin:visitor:' || v_visitor_id || ':' || v_day_brt::text));
  PERFORM pg_advisory_xact_lock(hashtext('iskra:coin:device:' || v_device_hash || ':' || v_day_brt::text));
  PERFORM pg_advisory_xact_lock(hashtext('iskra:coin:network:' || v_network_hash || ':' || v_day_brt::text));

  -- Trava a linha da obra publicada
  SELECT a.status, a.moral
    INTO v_status, v_new_moral
  FROM public.artworks a
  WHERE a.id = p_artwork_id
  FOR UPDATE;

  IF NOT FOUND OR v_status <> 'published' THEN
    RAISE EXCEPTION 'ARTWORK_NOT_FOUND';
  END IF;

  -- Regra (a): máximo 1 moeda por obra para este visitante ou aparelho
  IF EXISTS (
    SELECT 1
    FROM public.street_coin_throws t
    WHERE t.artwork_id = p_artwork_id
      AND (t.visitor_id = v_visitor_id OR t.device_day_hash = v_device_hash)
  ) THEN
    RAISE EXCEPTION 'ARTWORK_ALREADY_COINED';
  END IF;

  -- Regra (b): cada peso (4, 3, 2, 1) só pode ser usado uma vez por dia BRT
  IF EXISTS (
    SELECT 1
    FROM public.street_coin_throws t
    WHERE t.day_brt = v_day_brt
      AND t.coin_value = p_coin_value
      AND (t.visitor_id = v_visitor_id OR t.device_day_hash = v_device_hash)
  ) THEN
    RAISE EXCEPTION 'COIN_ALREADY_USED_TODAY';
  END IF;

  -- Regra (c): teto diário folgado por rede (Wi-Fi/CGNAT sem flood)
  SELECT COUNT(*)::integer
    INTO v_network_count
  FROM public.street_coin_throws t
  WHERE t.network_day_hash = v_network_hash
    AND t.day_brt = v_day_brt;

  IF v_network_count >= GREATEST(4, COALESCE(p_network_daily_cap, 16)) THEN
    RAISE EXCEPTION 'NETWORK_DAILY_LIMIT_REACHED';
  END IF;

  -- Registra o arremesso e soma diretamente na Moral da obra na mesma transação
  INSERT INTO public.street_coin_throws (
    artwork_id,
    coin_value,
    visitor_id,
    device_day_hash,
    network_day_hash,
    day_brt
  ) VALUES (
    p_artwork_id,
    p_coin_value,
    v_visitor_id,
    v_device_hash,
    v_network_hash,
    v_day_brt
  );

  UPDATE public.artworks
  SET moral = public.artworks.moral + p_coin_value,
      sparks_count = public.artworks.sparks_count + p_coin_value,
      updated_at = now()
  WHERE id = p_artwork_id
  RETURNING public.artworks.moral INTO v_new_moral;

  SELECT COALESCE(array_agg(DISTINCT t.coin_value ORDER BY t.coin_value DESC), ARRAY[]::smallint[])
    INTO v_used_coins
  FROM public.street_coin_throws t
  WHERE t.day_brt = v_day_brt
    AND (t.visitor_id = v_visitor_id OR t.device_day_hash = v_device_hash);

  SELECT COALESCE(array_agg(v.val ORDER BY v.val DESC), ARRAY[]::smallint[])
    INTO v_remaining_coins
  FROM unnest(ARRAY[4, 3, 2, 1]::smallint[]) AS v(val)
  WHERE NOT (v.val = ANY(v_used_coins));

  RETURN QUERY
  SELECT
    p_coin_value,
    v_new_moral,
    v_remaining_coins,
    v_used_coins,
    v_day_brt;
END;
$$;

REVOKE ALL ON FUNCTION public.throw_street_coin(uuid, text, smallint, text, text, date, integer)
  FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.throw_street_coin(uuid, text, smallint, text, text, date, integer)
  TO service_role;

-- -----------------------------------------------------------------------------
-- 4. Parte B — Atualização Atômica da RPC `create_artwork_with_participant`
-- Aplica lock transacional por `participant_id` e trava o limite de 10 obras
-- visíveis (`status IN ('published', 'pending')`).
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.create_artwork_with_participant(
  p_is_new_participant boolean,
  p_participant_id uuid,
  p_vulgo text,
  p_vulgo_slug text,
  p_accent_color text,
  p_pin_hash text,
  p_neighborhood_id uuid,
  p_qr_code text,
  p_slug text,
  p_title text,
  p_description text,
  p_status text,
  p_audio_bucket text,
  p_audio_path text,
  p_audio_title text,
  p_images jsonb,
  p_contact_value text
)
RETURNS TABLE (
  artwork_id uuid,
  participant_id uuid,
  qr_code text,
  slug text,
  status text
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_participant_id uuid;
  v_participant_status text;
  v_neighborhood_active boolean;
  v_visible_artworks_count integer;
  v_artwork_id uuid;
  v_img jsonb;
  v_img_count integer;
BEGIN
  IF p_status NOT IN ('pending', 'published') THEN
    RAISE EXCEPTION 'Invalid initial artwork status: %', p_status;
  END IF;

  IF p_images IS NULL OR jsonb_typeof(p_images) <> 'array' THEN
    RAISE EXCEPTION 'Artwork requires 1 to 3 validated images';
  END IF;

  v_img_count := jsonb_array_length(p_images);
  IF v_img_count < 1 OR v_img_count > 3 THEN
    RAISE EXCEPTION 'Artwork must have between 1 and 3 images (received %)', v_img_count;
  END IF;

  SELECT n.active
  INTO v_neighborhood_active
  FROM public.neighborhoods AS n
  WHERE n.id = p_neighborhood_id;

  IF NOT FOUND OR v_neighborhood_active IS NOT TRUE THEN
    RAISE EXCEPTION 'NEIGHBORHOOD_INACTIVE_OR_MISSING';
  END IF;

  IF p_is_new_participant THEN
    IF p_pin_hash IS NULL OR char_length(p_pin_hash) < 32 THEN
      RAISE EXCEPTION 'INVALID_PIN_HASH';
    END IF;

    INSERT INTO public.participants (vulgo, vulgo_slug, accent_color, status)
    VALUES (btrim(p_vulgo), p_vulgo_slug, p_accent_color, 'active')
    RETURNING id INTO v_participant_id;

    INSERT INTO public.participant_credentials (participant_id, pin_hash)
    VALUES (v_participant_id, p_pin_hash);
  ELSE
    SELECT p.id, p.status
    INTO v_participant_id, v_participant_status
    FROM public.participants AS p
    WHERE p.id = p_participant_id
    FOR UPDATE;

    IF NOT FOUND THEN
      RAISE EXCEPTION 'PARTICIPANT_NOT_FOUND';
    END IF;

    IF v_participant_status <> 'active' THEN
      RAISE EXCEPTION 'PARTICIPANT_RESTRICTED';
    END IF;

    -- Lock transacional explícito por participante contra envios simultâneos
    PERFORM pg_advisory_xact_lock(hashtext('iskra:artist_quota:' || v_participant_id::text));

    SELECT COUNT(*)::integer
    INTO v_visible_artworks_count
    FROM public.artworks AS a
    WHERE a.participant_id = v_participant_id
      AND a.status IN ('published', 'pending');

    IF v_visible_artworks_count >= 10 THEN
      RAISE EXCEPTION 'ARTIST_ARTWORK_LIMIT_REACHED';
    END IF;
  END IF;

  INSERT INTO public.artworks (
    participant_id,
    neighborhood_id,
    qr_code,
    slug,
    title,
    description,
    status,
    audio_bucket,
    audio_path,
    audio_title
  ) VALUES (
    v_participant_id,
    p_neighborhood_id,
    p_qr_code,
    p_slug,
    btrim(p_title),
    COALESCE(p_description, ''),
    p_status,
    p_audio_bucket,
    p_audio_path,
    p_audio_title
  )
  RETURNING id INTO v_artwork_id;

  FOR v_img IN SELECT * FROM jsonb_array_elements(p_images)
  LOOP
    INSERT INTO public.artwork_images (
      artwork_id,
      bucket,
      path,
      position,
      width,
      height
    ) VALUES (
      v_artwork_id,
      v_img->>'bucket',
      v_img->>'path',
      (v_img->>'position')::smallint,
      (v_img->>'width')::integer,
      (v_img->>'height')::integer
    );
  END LOOP;

  IF p_contact_value IS NOT NULL AND char_length(btrim(p_contact_value)) >= 3 THEN
    INSERT INTO public.artwork_contacts (artwork_id, contact_value)
    VALUES (v_artwork_id, btrim(p_contact_value));
  END IF;

  RETURN QUERY
  SELECT v_artwork_id, v_participant_id, p_qr_code, p_slug, p_status;
END;
$$;

REVOKE ALL ON FUNCTION public.create_artwork_with_participant(
  boolean, uuid, text, text, text, text, uuid, text, text, text, text, text, text, text, text, jsonb, text
) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.create_artwork_with_participant(
  boolean, uuid, text, text, text, text, uuid, text, text, text, text, text, text, text, text, jsonb, text
) TO service_role;
