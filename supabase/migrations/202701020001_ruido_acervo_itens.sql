-- =============================================================================
-- RUÍDO — Seção "Acervo" (Compartilhamento aberto via Google Drive)
-- Migration incremental e idempotente (preserva integralmente os dados reais).
-- =============================================================================

CREATE TABLE IF NOT EXISTS public.acervo_itens (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  titulo TEXT NOT NULL CHECK (char_length(trim(titulo)) BETWEEN 2 AND 140),
  categoria TEXT NOT NULL CHECK (categoria IN ('samples', 'hqs_zines', 'livros', 'outros')),
  descricao_curta TEXT NULL CHECK (descricao_curta IS NULL OR char_length(descricao_curta) <= 120),
  formato TEXT NULL CHECK (formato IS NULL OR char_length(formato) <= 24),
  tamanho TEXT NULL CHECK (tamanho IS NULL OR char_length(tamanho) <= 32),
  drive_url TEXT NOT NULL CHECK (drive_url ~ '^https://'),
  obra_id UUID NULL REFERENCES public.artworks(id) ON DELETE SET NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_acervo_itens_created_at
  ON public.acervo_itens (created_at DESC);

CREATE INDEX IF NOT EXISTS idx_acervo_itens_categoria_created_at
  ON public.acervo_itens (categoria, created_at DESC);

CREATE INDEX IF NOT EXISTS idx_acervo_itens_obra_id
  ON public.acervo_itens (obra_id)
  WHERE obra_id IS NOT NULL;

-- -----------------------------------------------------------------------------
-- Row Level Security (RLS)
-- - Leitura 100% aberta para visitantes (`anon` e `authenticated`)
-- - Escrita (`INSERT`, `UPDATE`, `DELETE`) restrita exclusivamente a `admin`
--   via `public.is_admin()` (mesmo padrão de verificação do Feed).
-- -----------------------------------------------------------------------------
ALTER TABLE public.acervo_itens ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "acervo_itens_public_read" ON public.acervo_itens;
CREATE POLICY "acervo_itens_public_read"
  ON public.acervo_itens
  FOR SELECT
  TO anon, authenticated
  USING (true);

DROP POLICY IF EXISTS "acervo_itens_admin_insert" ON public.acervo_itens;
CREATE POLICY "acervo_itens_admin_insert"
  ON public.acervo_itens
  FOR INSERT
  TO authenticated
  WITH CHECK (public.is_admin());

DROP POLICY IF EXISTS "acervo_itens_admin_update" ON public.acervo_itens;
CREATE POLICY "acervo_itens_admin_update"
  ON public.acervo_itens
  FOR UPDATE
  TO authenticated
  USING (public.is_admin())
  WITH CHECK (public.is_admin());

DROP POLICY IF EXISTS "acervo_itens_admin_delete" ON public.acervo_itens;
CREATE POLICY "acervo_itens_admin_delete"
  ON public.acervo_itens
  FOR DELETE
  TO authenticated
  USING (public.is_admin());

REVOKE ALL ON public.acervo_itens FROM PUBLIC, anon, authenticated;
GRANT SELECT ON public.acervo_itens TO anon, authenticated;
GRANT INSERT, UPDATE, DELETE ON public.acervo_itens TO authenticated;
GRANT ALL ON public.acervo_itens TO service_role;

NOTIFY pgrst, 'reload schema';
