-- =============================================================================
-- ISKRA v4.6 — Paleta Curada de `accent_color` para Vulgos (`public.participants`)
-- - Garante `accent_color` com valor padrão '#d9483b' (Vermelho Iskra);
-- - Normaliza participantes existentes com valor nulo ou fora da lista curada
--   para uma cor vibrante de alto contraste (preservando 100% dos registros);
-- - Aplica constraint CHECK fechada contra a paleta curada de 12 cores.
-- =============================================================================

ALTER TABLE public.participants
  ALTER COLUMN accent_color SET DEFAULT '#d9483b';

-- Normaliza cores existentes válidas para lowercase
UPDATE public.participants
SET accent_color = lower(accent_color)
WHERE accent_color IS NOT NULL
  AND lower(accent_color) IN (
    '#d9483b', '#22c55e', '#a855f7', '#eab308',
    '#06b6d4', '#f97316', '#ec4899', '#3b82f6',
    '#84cc16', '#14b8a6', '#6366f1', '#fb7185'
  );

-- Converte participantes nulos ou com hex legado fora da paleta curada
UPDATE public.participants
SET accent_color = (
  ARRAY[
    '#d9483b', '#22c55e', '#a855f7', '#eab308',
    '#06b6d4', '#f97316', '#ec4899', '#3b82f6',
    '#84cc16', '#14b8a6', '#6366f1', '#fb7185'
  ]
)[1 + (abs(hashtext(vulgo_slug)) % 12)]
WHERE accent_color IS NULL
   OR lower(accent_color) NOT IN (
    '#d9483b', '#22c55e', '#a855f7', '#eab308',
    '#06b6d4', '#f97316', '#ec4899', '#3b82f6',
    '#84cc16', '#14b8a6', '#6366f1', '#fb7185'
  );

ALTER TABLE public.participants
  DROP CONSTRAINT IF EXISTS participants_accent_color_check;

ALTER TABLE public.participants
  DROP CONSTRAINT IF EXISTS participants_accent_color_palette_chk;

ALTER TABLE public.participants
  ADD CONSTRAINT participants_accent_color_palette_chk
  CHECK (
    accent_color IS NULL
    OR lower(accent_color) IN (
      '#d9483b', '#22c55e', '#a855f7', '#eab308',
      '#06b6d4', '#f97316', '#ec4899', '#3b82f6',
      '#84cc16', '#14b8a6', '#6366f1', '#fb7185'
    )
  );

NOTIFY pgrst, 'reload schema';
