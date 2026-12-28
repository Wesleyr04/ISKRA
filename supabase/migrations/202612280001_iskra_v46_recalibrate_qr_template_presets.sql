-- =============================================================================
-- ISKRA v4.6 — Recalibração dos presets padrão de QR Templates (`template2`, `lambe1`)
-- Medição pixel-a-pixel nas molduras internas reais (3543×3543px), usando
-- `qr_quiet_zone = false` (módulos sobre o fundo claro da própria arte sem
-- frestas/bordas duplas) e encaixe centralizado sem vazar a borda preta:
-- - `template2`: moldura 1638..3199 × 1556..3022 (1562×1467px) -> 1736, 1606, 1367px
-- - `lambe1`:    moldura 1103..2438 × 1149..2392 (1336×1244px) -> 1194, 1194, 1154px
-- =============================================================================

UPDATE public.qr_promo_templates
SET
  qr_x_ratio = 0.4900,
  qr_y_ratio = 0.4533,
  qr_size_ratio = 0.3858,
  qr_quiet_zone = false,
  updated_at = now()
WHERE slug = 'template2';

UPDATE public.qr_promo_templates
SET
  qr_x_ratio = 0.3370,
  qr_y_ratio = 0.3370,
  qr_size_ratio = 0.3257,
  qr_quiet_zone = false,
  updated_at = now()
WHERE slug = 'lambe1';

NOTIFY pgrst, 'reload schema';
