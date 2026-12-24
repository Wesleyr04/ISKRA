-- =============================================================================
-- ISKRA v4.6 — Fase 1 Migration 0005 (Delta Incremental Seguro)
-- Preserva integralmente os registros existentes em participants, artworks,
-- artwork_images, qr_scans, neighborhoods, city_maps e territory_boundaries.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. Colunas opcionais da ficha técnica em `public.artworks` (Seção 9.5)
-- -----------------------------------------------------------------------------
ALTER TABLE public.artworks
  ADD COLUMN IF NOT EXISTS materials text;

ALTER TABLE public.artworks
  ADD COLUMN IF NOT EXISTS technical_sheet jsonb;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM pg_constraint
    WHERE conname = 'artworks_materials_length_check'
      AND conrelid = 'public.artworks'::regclass
  ) THEN
    ALTER TABLE public.artworks
      ADD CONSTRAINT artworks_materials_length_check
      CHECK (materials IS NULL OR char_length(btrim(materials)) <= 500);
  END IF;

  IF NOT EXISTS (
    SELECT 1
    FROM pg_constraint
    WHERE conname = 'artworks_technical_sheet_object_check'
      AND conrelid = 'public.artworks'::regclass
  ) THEN
    ALTER TABLE public.artworks
      ADD CONSTRAINT artworks_technical_sheet_object_check
      CHECK (
        technical_sheet IS NULL
        OR jsonb_typeof(technical_sheet) = 'object'
      );
  END IF;
END;
$$;

-- -----------------------------------------------------------------------------
-- 2. Hash SHA-256 da imagem reprocessada em `public.artwork_images` (Seção 9.6)
-- Mantido nullable para compatibilidade com imagens existentes pré-v4.6;
-- obrigatório nos novos uploads via servidor/RPC.
-- -----------------------------------------------------------------------------
ALTER TABLE public.artwork_images
  ADD COLUMN IF NOT EXISTS file_hash text;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM pg_constraint
    WHERE conname = 'artwork_images_file_hash_sha256_check'
      AND conrelid = 'public.artwork_images'::regclass
  ) THEN
    ALTER TABLE public.artwork_images
      ADD CONSTRAINT artwork_images_file_hash_sha256_check
      CHECK (file_hash IS NULL OR file_hash ~ '^[a-f0-9]{64}$');
  END IF;
END;
$$;

-- -----------------------------------------------------------------------------
-- 3. Índices auxiliares (duplicidade por participante + limite diário)
-- -----------------------------------------------------------------------------
CREATE INDEX IF NOT EXISTS idx_artwork_images_file_hash
  ON public.artwork_images (file_hash)
  WHERE file_hash IS NOT NULL;

CREATE INDEX IF NOT EXISTS idx_artworks_participant_created_active
  ON public.artworks (participant_id, created_at DESC)
  WHERE status IN ('published', 'pending');

-- -----------------------------------------------------------------------------
-- 4. Atualização atômica da RPC `public.create_artwork_with_participant`
--    - Suporta `p_materials`, `p_technical_sheet` e `file_hash` por imagem;
--    - Impõe limite diário configurável (`p_max_artworks_per_day`, dia civil BRT);
--    - Rejeita duplicata exata de `file_hash` pelo mesmo participante em obras
--      ativas (`published`/`pending`), permitindo que outro participante envie;
--    - Preserva `SECURITY DEFINER`, `SET search_path = ''` e acesso exclusivo
--      a `service_role`.
-- -----------------------------------------------------------------------------
-- Remove qualquer overload prévio de `public.create_artwork_with_participant`
-- para eliminar ambiguidade no schema cache do PostgREST.
DO $$
DECLARE
  v_sig text;
BEGIN
  FOR v_sig IN
    SELECT oid::regprocedure::text
    FROM pg_proc
    WHERE pronamespace = 'public'::regnamespace
      AND proname = 'create_artwork_with_participant'
  LOOP
    EXECUTE format('DROP FUNCTION IF EXISTS %s', v_sig);
  END LOOP;
END;
$$;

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
  p_contact_value text,
  p_materials text DEFAULT NULL,
  p_technical_sheet jsonb DEFAULT NULL,
  p_max_artworks_per_day integer DEFAULT 5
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
  v_artwork_id uuid;
  v_img jsonb;
  v_img_count integer;
  v_daily_limit integer;
  v_today_count integer;
  v_today_brt date;
  v_img_hash text;
  v_seen_hashes text[] := ARRAY[]::text[];
  v_materials text;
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

  IF p_technical_sheet IS NOT NULL AND jsonb_typeof(p_technical_sheet) <> 'object' THEN
    RAISE EXCEPTION 'INVALID_TECHNICAL_SHEET';
  END IF;

  v_materials := NULLIF(btrim(COALESCE(p_materials, '')), '');
  IF v_materials IS NOT NULL AND char_length(v_materials) > 500 THEN
    RAISE EXCEPTION 'INVALID_MATERIALS_LENGTH';
  END IF;

  v_daily_limit := GREATEST(1, LEAST(COALESCE(p_max_artworks_per_day, 5), 100));
  v_today_brt := (now() AT TIME ZONE 'America/Sao_Paulo')::date;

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

    -- Limite diário configurável antiabuso (dia civil em America/Sao_Paulo)
    SELECT COUNT(*)::integer
    INTO v_today_count
    FROM public.artworks AS a
    WHERE a.participant_id = v_participant_id
      AND a.status IN ('published', 'pending')
      AND (a.created_at AT TIME ZONE 'America/Sao_Paulo')::date = v_today_brt;

    IF v_today_count >= v_daily_limit THEN
      RAISE EXCEPTION 'DAILY_ARTWORK_LIMIT_REACHED';
    END IF;
  END IF;

  -- Validação de integridade e unicidade de `file_hash` (SHA-256) para o mesmo participante
  FOR v_img IN SELECT * FROM jsonb_array_elements(p_images)
  LOOP
    v_img_hash := NULLIF(btrim(COALESCE(v_img->>'file_hash', '')), '');
    IF v_img_hash IS NOT NULL THEN
      IF v_img_hash !~ '^[a-f0-9]{64}$' THEN
        RAISE EXCEPTION 'INVALID_FILE_HASH';
      END IF;

      IF v_img_hash = ANY(v_seen_hashes) THEN
        RAISE EXCEPTION 'DUPLICATE_IMAGE_HASH';
      END IF;
      v_seen_hashes := array_append(v_seen_hashes, v_img_hash);

      IF NOT p_is_new_participant THEN
        IF EXISTS (
          SELECT 1
          FROM public.artwork_images AS ai
          INNER JOIN public.artworks AS a ON a.id = ai.artwork_id
          WHERE a.participant_id = v_participant_id
            AND a.status IN ('published', 'pending')
            AND ai.file_hash = v_img_hash
        ) THEN
          RAISE EXCEPTION 'DUPLICATE_IMAGE_HASH';
        END IF;
      END IF;
    END IF;
  END LOOP;

  INSERT INTO public.artworks (
    participant_id,
    neighborhood_id,
    qr_code,
    slug,
    title,
    description,
    materials,
    technical_sheet,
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
    v_materials,
    p_technical_sheet,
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
      height,
      file_hash
    ) VALUES (
      v_artwork_id,
      v_img->>'bucket',
      v_img->>'path',
      (v_img->>'position')::smallint,
      (v_img->>'width')::integer,
      (v_img->>'height')::integer,
      NULLIF(btrim(COALESCE(v_img->>'file_hash', '')), '')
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
  boolean, uuid, text, text, text, text, uuid, text, text, text, text, text, text, text, text, jsonb, text, text, jsonb, integer
) FROM PUBLIC, anon, authenticated;

GRANT EXECUTE ON FUNCTION public.create_artwork_with_participant(
  boolean, uuid, text, text, text, text, uuid, text, text, text, text, text, text, text, text, jsonb, text, text, jsonb, integer
) TO service_role;

-- Reforço Zero Trust: nenhuma tabela sensível abre escrita pública direta
REVOKE INSERT, UPDATE, DELETE ON TABLE public.artworks FROM PUBLIC, anon;
REVOKE INSERT, UPDATE, DELETE ON TABLE public.artwork_images FROM PUBLIC, anon;
REVOKE ALL ON TABLE public.participant_credentials FROM PUBLIC, anon, authenticated;

-- Força recarregamento imediato do schema cache do PostgREST
NOTIFY pgrst, 'reload schema';
