-- =============================================================================
-- ISKRA v4.4 — Fase 1 Migration 0001: Schema Core de Identidade, Territórios e Obras
-- Preserva public.profiles e evolui public.artworks para o schema oficial da Seção 9.
-- =============================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- -----------------------------------------------------------------------------
-- 1. Preservação da infraestrutura administrativa (profiles + handle_updated_at)
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.handle_updated_at()
RETURNS trigger
LANGUAGE plpgsql
SET search_path = ''
AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$;

CREATE TABLE IF NOT EXISTS public.profiles (
  id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  role text NOT NULL DEFAULT 'editor' CHECK (role IN ('admin', 'editor')),
  display_name text NOT NULL DEFAULT 'Equipe ISKRA',
  is_active boolean NOT NULL DEFAULT true,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

-- -----------------------------------------------------------------------------
-- 2. Reconciliação limpa de public.artworks (banco v4.4 parte limpo conforme aprovado)
-- Remove apenas estruturas antigas incompatíveis com public.artworks v4.4.
-- -----------------------------------------------------------------------------
DROP TABLE IF EXISTS public.artwork_images CASCADE;
DROP TABLE IF EXISTS public.artwork_contacts CASCADE;
DROP TABLE IF EXISTS public.artwork_media CASCADE;
DROP TABLE IF EXISTS public.post_artworks CASCADE;
DROP TABLE IF EXISTS public.inventory_movements CASCADE;
DROP TABLE IF EXISTS public.order_items CASCADE;
DROP TABLE IF EXISTS public.cart_items CASCADE;
DROP TABLE IF EXISTS public.print_variants CASCADE;
DROP TABLE IF EXISTS public.artworks CASCADE;

-- -----------------------------------------------------------------------------
-- 3. Participantes e Vulgos (Seção 9.1)
-- -----------------------------------------------------------------------------
CREATE TABLE public.participants (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  vulgo text NOT NULL CHECK (char_length(btrim(vulgo)) BETWEEN 2 AND 40),
  vulgo_slug text NOT NULL UNIQUE CHECK (vulgo_slug ~ '^[a-z0-9]+(?:-[a-z0-9]+)*$'),
  accent_color text CHECK (accent_color IS NULL OR accent_color ~ '^#[0-9A-Fa-f]{6}$'),
  status text NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'restricted')),
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX idx_participants_status ON public.participants (status);

-- -----------------------------------------------------------------------------
-- 4. Credenciais de PIN dos Participantes (Seção 9.2)
-- -----------------------------------------------------------------------------
CREATE TABLE public.participant_credentials (
  participant_id uuid PRIMARY KEY REFERENCES public.participants(id) ON DELETE RESTRICT,
  pin_hash text NOT NULL CHECK (char_length(pin_hash) >= 32),
  failed_attempts integer NOT NULL DEFAULT 0 CHECK (failed_attempts >= 0),
  locked_until timestamptz,
  updated_at timestamptz NOT NULL DEFAULT now()
);

-- -----------------------------------------------------------------------------
-- 5. Bairros / Territórios (Seção 9.3)
-- UNIQUE (state_code, city_slug, slug) permite bairros homônimos em cidades distintas.
-- -----------------------------------------------------------------------------
CREATE TABLE public.neighborhoods (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  state_code char(2) NOT NULL CHECK (state_code ~ '^[A-Z]{2}$'),
  city_name text NOT NULL CHECK (char_length(btrim(city_name)) BETWEEN 2 AND 120),
  city_slug text NOT NULL CHECK (city_slug ~ '^[a-z0-9]+(?:-[a-z0-9]+)*$'),
  name text NOT NULL CHECK (char_length(btrim(name)) BETWEEN 2 AND 120),
  slug text NOT NULL CHECK (slug ~ '^[a-z0-9]+(?:-[a-z0-9]+)*$'),
  svg_region_id text CHECK (svg_region_id IS NULL OR svg_region_id ~ '^[a-zA-Z0-9_-]{1,80}$'),
  active boolean NOT NULL DEFAULT true,
  display_order integer NOT NULL DEFAULT 0,
  created_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT neighborhoods_state_city_slug_uniq UNIQUE (state_code, city_slug, slug)
);

CREATE INDEX idx_neighborhoods_state_city_active
  ON public.neighborhoods (state_code, city_slug, active, display_order);

-- -----------------------------------------------------------------------------
-- 6. Mapas Municipais Progressivos (Seção 9.4)
-- -----------------------------------------------------------------------------
CREATE TABLE public.city_maps (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  state_code char(2) NOT NULL CHECK (state_code ~ '^[A-Z]{2}$'),
  city_slug text NOT NULL CHECK (city_slug ~ '^[a-z0-9]+(?:-[a-z0-9]+)*$'),
  city_name text NOT NULL CHECK (char_length(btrim(city_name)) BETWEEN 2 AND 120),
  svg_asset_path text NOT NULL CHECK (char_length(btrim(svg_asset_path)) >= 4),
  map_active boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT city_maps_state_city_uniq UNIQUE (state_code, city_slug)
);

CREATE TRIGGER trg_city_maps_updated_at
  BEFORE UPDATE ON public.city_maps
  FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();

-- -----------------------------------------------------------------------------
-- 7. Obras (Seção 9.5)
-- -----------------------------------------------------------------------------
CREATE TABLE public.artworks (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  participant_id uuid NOT NULL REFERENCES public.participants(id) ON DELETE RESTRICT,
  neighborhood_id uuid NOT NULL REFERENCES public.neighborhoods(id) ON DELETE RESTRICT,
  qr_code text NOT NULL UNIQUE CHECK (qr_code ~ '^[A-Za-z0-9]{12}$'),
  slug text NOT NULL UNIQUE CHECK (slug ~ '^[a-z0-9]+(?:-[a-z0-9]+)*$'),
  title text NOT NULL CHECK (char_length(btrim(title)) BETWEEN 2 AND 140),
  description text NOT NULL DEFAULT '' CHECK (char_length(description) <= 4000),
  status text NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'published', 'hidden', 'deleted')),
  audio_bucket text CHECK (audio_bucket IS NULL OR audio_bucket IN ('iskra-media-private', 'iskra-media-public')),
  audio_path text,
  audio_title text CHECK (audio_title IS NULL OR char_length(audio_title) <= 140),
  print_available boolean NOT NULL DEFAULT false,
  print_price_cents integer CHECK (print_price_cents IS NULL OR print_price_cents >= 0),
  print_info text CHECK (print_info IS NULL OR char_length(print_info) <= 2000),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT artworks_audio_pair_chk CHECK (
    (audio_bucket IS NULL AND audio_path IS NULL)
    OR (audio_bucket IS NOT NULL AND audio_path IS NOT NULL)
  ),
  CONSTRAINT artworks_print_price_chk CHECK (
    print_available = false OR print_price_cents IS NOT NULL
  )
);

CREATE INDEX idx_artworks_status_created ON public.artworks (status, created_at DESC);
CREATE INDEX idx_artworks_participant ON public.artworks (participant_id, status);
CREATE INDEX idx_artworks_neighborhood ON public.artworks (neighborhood_id, status);

CREATE TRIGGER trg_artworks_updated_at
  BEFORE UPDATE ON public.artworks
  FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();

-- Imutabilidade do qr_code após criação (Seção 2.3)
CREATE OR REPLACE FUNCTION public.enforce_artwork_qr_immutable()
RETURNS trigger
LANGUAGE plpgsql
SET search_path = ''
AS $$
BEGIN
  IF NEW.qr_code IS DISTINCT FROM OLD.qr_code THEN
    RAISE EXCEPTION 'qr_code is immutable after artwork creation';
  END IF;
  RETURN NEW;
END;
$$;

CREATE TRIGGER trg_artworks_qr_immutable
  BEFORE UPDATE ON public.artworks
  FOR EACH ROW EXECUTE FUNCTION public.enforce_artwork_qr_immutable();

-- -----------------------------------------------------------------------------
-- 8. Imagens das Obras (Seção 9.6)
-- position entre 0 e 2 (0 = capa); uma posição única por obra.
-- -----------------------------------------------------------------------------
CREATE TABLE public.artwork_images (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  artwork_id uuid NOT NULL REFERENCES public.artworks(id) ON DELETE RESTRICT,
  bucket text NOT NULL CHECK (bucket IN ('iskra-media-private', 'iskra-media-public')),
  path text NOT NULL CHECK (char_length(btrim(path)) >= 3),
  position smallint NOT NULL CHECK (position BETWEEN 0 AND 2),
  width integer NOT NULL CHECK (width BETWEEN 1 AND 4096),
  height integer NOT NULL CHECK (height BETWEEN 1 AND 4096),
  created_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT artwork_images_position_uniq UNIQUE (artwork_id, position)
);

CREATE INDEX idx_artwork_images_artwork ON public.artwork_images (artwork_id, position);

-- -----------------------------------------------------------------------------
-- 9. Contatos Privados das Obras (Seção 9.7) — Acesso estritamente admin/servidor
-- -----------------------------------------------------------------------------
CREATE TABLE public.artwork_contacts (
  artwork_id uuid PRIMARY KEY REFERENCES public.artworks(id) ON DELETE RESTRICT,
  contact_value text NOT NULL CHECK (char_length(btrim(contact_value)) BETWEEN 3 AND 240),
  created_at timestamptz NOT NULL DEFAULT now()
);

-- -----------------------------------------------------------------------------
-- 10. Auditoria Administrativa (Seção 9.10) — Nunca registrar segredos/PINs
-- -----------------------------------------------------------------------------
CREATE TABLE public.admin_audit_logs (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  admin_id uuid NOT NULL REFERENCES public.profiles(id) ON DELETE RESTRICT,
  action text NOT NULL CHECK (char_length(btrim(action)) BETWEEN 2 AND 100),
  entity_type text NOT NULL CHECK (char_length(btrim(entity_type)) BETWEEN 2 AND 60),
  entity_id text NOT NULL,
  changes jsonb NOT NULL DEFAULT '{}'::jsonb,
  reason text,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX idx_admin_audit_logs_entity ON public.admin_audit_logs (entity_type, entity_id, created_at DESC);
CREATE INDEX idx_admin_audit_logs_created ON public.admin_audit_logs (created_at DESC);

-- -----------------------------------------------------------------------------
-- 11. Controle de Quarentena de Upload em Duas Etapas (Seção 3.1)
-- -----------------------------------------------------------------------------
CREATE TABLE public.upload_sessions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  vulgo_slug text NOT NULL,
  network_hash text NOT NULL,
  declared_files jsonb NOT NULL DEFAULT '[]'::jsonb,
  status text NOT NULL DEFAULT 'authorized' CHECK (status IN ('authorized', 'completed', 'aborted', 'expired')),
  expires_at timestamptz NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  completed_at timestamptz
);

CREATE INDEX idx_upload_sessions_expires ON public.upload_sessions (status, expires_at);

-- -----------------------------------------------------------------------------
-- 12. Rate Limiting Compartilhado compatível com Serverless (Seções 2.2 e 8.1)
-- Armazena apenas hashes pseudônimos temporários (jamais IP puro).
-- -----------------------------------------------------------------------------
CREATE TABLE public.security_rate_limits (
  scope text NOT NULL,
  bucket_key text NOT NULL,
  window_start timestamptz NOT NULL,
  hit_count integer NOT NULL DEFAULT 1 CHECK (hit_count >= 1),
  expires_at timestamptz NOT NULL,
  PRIMARY KEY (scope, bucket_key, window_start)
);

CREATE INDEX idx_security_rate_limits_expires ON public.security_rate_limits (expires_at);
