-- =============================================================================
-- ISKRA v4.6 — Migration 0009: Grants explícitos para `public.qr_promo_templates`
-- Corrige `42501: permission denied for table qr_promo_templates` no Supabase
-- mantendo RLS Zero Trust:
-- - `service_role`: acesso completo (servidor após requireStaffRole)
-- - `anon` / `authenticated`: apenas SELECT (filtrado pela policy active = true)
-- - escrita bloqueada para PUBLIC, anon e authenticated.
-- =============================================================================

GRANT ALL ON TABLE public.qr_promo_templates TO service_role;
GRANT SELECT ON TABLE public.qr_promo_templates TO anon, authenticated;
REVOKE INSERT, UPDATE, DELETE ON TABLE public.qr_promo_templates FROM PUBLIC, anon, authenticated;

NOTIFY pgrst, 'reload schema';
