-- =============================================================================
-- ISKRA v4.4 — Fase 1 Migration 0002: RLS Zero Trust, Storage Buckets e RPCs Atômicas
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. Helpers RBAC preservados e endurecidos (search_path vazio + nomes qualificados)
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.current_app_role()
RETURNS text
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
  SELECT p.role
  FROM public.profiles AS p
  WHERE p.id = auth.uid()
    AND p.is_active = true
  LIMIT 1;
$$;

CREATE OR REPLACE FUNCTION public.is_admin()
RETURNS boolean
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
  SELECT COALESCE(public.current_app_role() = 'admin', false);
$$;

CREATE OR REPLACE FUNCTION public.is_editorial_staff()
RETURNS boolean
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
  SELECT COALESCE(public.current_app_role() IN ('admin', 'editor'), false);
$$;

-- -----------------------------------------------------------------------------
-- 2. Habilitar Row Level Security (Zero Trust) em TODAS as tabelas v4.4
-- -----------------------------------------------------------------------------
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.participants ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.participant_credentials ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.neighborhoods ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.city_maps ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.artworks ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.artwork_images ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.artwork_contacts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.admin_audit_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.upload_sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.security_rate_limits ENABLE ROW LEVEL SECURITY;

-- -----------------------------------------------------------------------------
-- 3. Políticas RLS — Leitura Pública Restrita & Zero Acesso a Dados Sensíveis
-- -----------------------------------------------------------------------------

-- participants: público lê apenas participantes ativos (campos públicos explícitos via app)
DROP POLICY IF EXISTS "participants_public_read_active" ON public.participants;
CREATE POLICY "participants_public_read_active"
  ON public.participants FOR SELECT
  USING (status = 'active' OR public.is_editorial_staff());

-- participant_credentials: NENHUMA leitura ou escrita por anon/authenticated (exclusivo service_role)
DROP POLICY IF EXISTS "participant_credentials_deny_all_clients" ON public.participant_credentials;
CREATE POLICY "participant_credentials_deny_all_clients"
  ON public.participant_credentials FOR ALL
  USING (false)
  WITH CHECK (false);

-- neighborhoods: leitura pública (ativos ou histórico consultável); escrita exclusiva admin
DROP POLICY IF EXISTS "neighborhoods_public_read" ON public.neighborhoods;
CREATE POLICY "neighborhoods_public_read"
  ON public.neighborhoods FOR SELECT
  USING (true);

DROP POLICY IF EXISTS "neighborhoods_admin_write" ON public.neighborhoods;
CREATE POLICY "neighborhoods_admin_write"
  ON public.neighborhoods FOR ALL
  USING (public.is_admin())
  WITH CHECK (public.is_admin());

-- city_maps: público lê apenas mapas ativos; admin gerencia todos
DROP POLICY IF EXISTS "city_maps_public_read_active" ON public.city_maps;
CREATE POLICY "city_maps_public_read_active"
  ON public.city_maps FOR SELECT
  USING (map_active = true OR public.is_admin());

DROP POLICY IF EXISTS "city_maps_admin_write" ON public.city_maps;
CREATE POLICY "city_maps_admin_write"
  ON public.city_maps FOR ALL
  USING (public.is_admin())
  WITH CHECK (public.is_admin());

-- artworks: público lê apenas obras published; staff lê todas; escritas sensíveis via servidor/admin
DROP POLICY IF EXISTS "artworks_public_read_published" ON public.artworks;
CREATE POLICY "artworks_public_read_published"
  ON public.artworks FOR SELECT
  USING (status = 'published' OR public.is_editorial_staff());

DROP POLICY IF EXISTS "artworks_staff_update" ON public.artworks;
CREATE POLICY "artworks_staff_update"
  ON public.artworks FOR UPDATE
  USING (public.is_editorial_staff())
  WITH CHECK (public.is_editorial_staff());

-- artwork_images: público lê somente imagens em bucket público de obras published
DROP POLICY IF EXISTS "artwork_images_public_read_published" ON public.artwork_images;
CREATE POLICY "artwork_images_public_read_published"
  ON public.artwork_images FOR SELECT
  USING (
    public.is_editorial_staff()
    OR (
      bucket = 'iskra-media-public'
      AND EXISTS (
        SELECT 1
        FROM public.artworks AS a
        WHERE a.id = artwork_images.artwork_id
          AND a.status = 'published'
      )
    )
  );

-- artwork_contacts: acesso EXCLUSIVO administrativo autenticado (nunca público)
DROP POLICY IF EXISTS "artwork_contacts_admin_read" ON public.artwork_contacts;
CREATE POLICY "artwork_contacts_admin_read"
  ON public.artwork_contacts FOR SELECT
  USING (public.is_admin());

-- admin_audit_logs: leitura exclusiva admin; inserção por staff autenticado ou service_role
DROP POLICY IF EXISTS "admin_audit_logs_admin_read" ON public.admin_audit_logs;
CREATE POLICY "admin_audit_logs_admin_read"
  ON public.admin_audit_logs FOR SELECT
  USING (public.is_admin());

DROP POLICY IF EXISTS "admin_audit_logs_staff_insert" ON public.admin_audit_logs;
CREATE POLICY "admin_audit_logs_staff_insert"
  ON public.admin_audit_logs FOR INSERT
  WITH CHECK (public.is_editorial_staff() AND admin_id = auth.uid());

-- upload_sessions e security_rate_limits: exclusivos do backend (service_role)
DROP POLICY IF EXISTS "upload_sessions_deny_clients" ON public.upload_sessions;
CREATE POLICY "upload_sessions_deny_clients"
  ON public.upload_sessions FOR ALL
  USING (false)
  WITH CHECK (false);

DROP POLICY IF EXISTS "security_rate_limits_deny_clients" ON public.security_rate_limits;
CREATE POLICY "security_rate_limits_deny_clients"
  ON public.security_rate_limits FOR ALL
  USING (false)
  WITH CHECK (false);

-- -----------------------------------------------------------------------------
-- 4. Buckets do Supabase Storage (Seção 3.2)
-- - iskra-media-public: leitura pública, escrita exclusivamente servidor (service_role)
-- - iskra-media-private: privado (obras pending / revisão; acesso apenas via URL assinada admin)
-- - iskra-media-quarantine: privado temporário (Etapa 1 do upload; limpo após processamento)
-- -----------------------------------------------------------------------------
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES
  (
    'iskra-media-public',
    'iskra-media-public',
    true,
    10485760, -- 10 MB (cobre imagens até 5 MB e áudio até 10 MB)
    ARRAY['image/webp', 'image/jpeg', 'image/png', 'audio/mpeg', 'audio/ogg', 'audio/mp4', 'audio/x-m4a']
  ),
  (
    'iskra-media-private',
    'iskra-media-private',
    false,
    10485760,
    ARRAY['image/webp', 'image/jpeg', 'image/png', 'audio/mpeg', 'audio/ogg', 'audio/mp4', 'audio/x-m4a']
  ),
  (
    'iskra-media-quarantine',
    'iskra-media-quarantine',
    false,
    10485760,
    ARRAY['image/webp', 'image/jpeg', 'image/png', 'audio/mpeg', 'audio/ogg', 'audio/mp4', 'audio/x-m4a']
  )
ON CONFLICT (id) DO UPDATE SET
  public = EXCLUDED.public,
  file_size_limit = EXCLUDED.file_size_limit,
  allowed_mime_types = EXCLUDED.allowed_mime_types;

DROP POLICY IF EXISTS "storage_iskra_public_read" ON storage.objects;
CREATE POLICY "storage_iskra_public_read"
  ON storage.objects FOR SELECT
  USING (bucket_id = 'iskra-media-public');

DROP POLICY IF EXISTS "storage_iskra_private_admin_read" ON storage.objects;
CREATE POLICY "storage_iskra_private_admin_read"
  ON storage.objects FOR SELECT
  USING (bucket_id = 'iskra-media-private' AND public.is_editorial_staff());

-- Nenhuma política de INSERT/UPDATE/DELETE para anon/authenticated em iskra-media-public ou iskra-media-private:
-- o navegador NUNCA grava diretamente em caminhos públicos ou privados finais.

-- -----------------------------------------------------------------------------
-- 5. RPC Transacional Atômica: Criação de Participante + Credencial + Obra + Imagens
-- Garante que nunca exista participante sem credencial válida nem obra sem imagens.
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

-- -----------------------------------------------------------------------------
-- 6. RPC Atômica para Rate Limiting Compartilhado (Serverless-safe)
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.consume_security_rate_limit(
  p_scope text,
  p_bucket_key text,
  p_window_seconds integer,
  p_max_requests integer
)
RETURNS TABLE (
  allowed boolean,
  current_count integer,
  retry_after_seconds integer
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_now timestamptz := now();
  v_epoch bigint := floor(extract(epoch FROM v_now))::bigint;
  v_window_start timestamptz := to_timestamp((v_epoch / p_window_seconds) * p_window_seconds);
  v_expires_at timestamptz := v_window_start + make_interval(secs => p_window_seconds);
  v_count integer;
BEGIN
  INSERT INTO public.security_rate_limits (scope, bucket_key, window_start, hit_count, expires_at)
  VALUES (p_scope, p_bucket_key, v_window_start, 1, v_expires_at)
  ON CONFLICT (scope, bucket_key, window_start)
  DO UPDATE SET hit_count = public.security_rate_limits.hit_count + 1
  RETURNING hit_count INTO v_count;

  RETURN QUERY
  SELECT
    (v_count <= p_max_requests),
    v_count,
    GREATEST(1, ceil(extract(epoch FROM (v_expires_at - v_now)))::integer);
END;
$$;

REVOKE ALL ON FUNCTION public.consume_security_rate_limit(text, text, integer, integer) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.consume_security_rate_limit(text, text, integer, integer) TO service_role;
