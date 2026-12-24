-- =============================================================================
-- ISKRA v4.6 — Migration 0007: Artes de Divulgação do QR Code (`qr_promo_templates`)
-- Preserva integralmente todas as tabelas, dados e buckets existentes.
-- =============================================================================

CREATE TABLE IF NOT EXISTS public.qr_promo_templates (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL CHECK (char_length(btrim(name)) BETWEEN 2 AND 100),
  slug text NOT NULL UNIQUE CHECK (slug ~ '^[a-z0-9]+(?:-[a-z0-9]+)*$'),
  description text NULL CHECK (description IS NULL OR char_length(btrim(description)) <= 300),
  image_bucket text NOT NULL DEFAULT 'iskra-media-public' CHECK (image_bucket = 'iskra-media-public'),
  image_path text NOT NULL CHECK (image_path LIKE 'qr-templates/%'),
  image_width integer NOT NULL CHECK (image_width > 0 AND image_width <= 4096),
  image_height integer NOT NULL CHECK (image_height > 0 AND image_height <= 4096),
  qr_x_ratio double precision NOT NULL CHECK (qr_x_ratio >= 0 AND qr_x_ratio < 1),
  qr_y_ratio double precision NOT NULL CHECK (qr_y_ratio >= 0 AND qr_y_ratio < 1),
  qr_size_ratio double precision NOT NULL CHECK (qr_size_ratio >= 0.08 AND qr_size_ratio <= 0.95),
  qr_quiet_zone boolean NOT NULL DEFAULT true,
  active boolean NOT NULL DEFAULT true,
  display_order integer NOT NULL DEFAULT 0,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_qr_promo_templates_active_order
  ON public.qr_promo_templates (active, display_order ASC, created_at ASC);

-- -----------------------------------------------------------------------------
-- RLS Zero Trust:
-- - SELECT público permitido apenas para registros com active = true;
-- - INSERT, UPDATE e DELETE bloqueados para anon/authenticated (escritas
--   exclusivamente via servidor/service_role após validar requireStaffRole).
-- -----------------------------------------------------------------------------
ALTER TABLE public.qr_promo_templates ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "qr_promo_templates_public_read_active" ON public.qr_promo_templates;
CREATE POLICY "qr_promo_templates_public_read_active"
  ON public.qr_promo_templates
  FOR SELECT
  USING (active = true);

GRANT ALL ON TABLE public.qr_promo_templates TO service_role;
GRANT SELECT ON TABLE public.qr_promo_templates TO anon, authenticated;
REVOKE INSERT, UPDATE, DELETE ON TABLE public.qr_promo_templates FROM PUBLIC, anon, authenticated;

-- Recarrega schema cache do PostgREST
NOTIFY pgrst, 'reload schema';
