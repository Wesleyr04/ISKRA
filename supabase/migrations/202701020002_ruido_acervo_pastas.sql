CREATE TABLE IF NOT EXISTS public.acervo_pastas (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nome TEXT NOT NULL UNIQUE CHECK (char_length(trim(nome)) BETWEEN 1 AND 60),
  slug TEXT NOT NULL UNIQUE CHECK (char_length(trim(slug)) BETWEEN 1 AND 80),
  ordem INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_acervo_pastas_ordem_created_at
  ON public.acervo_pastas (ordem ASC, created_at ASC);

ALTER TABLE public.acervo_pastas ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "acervo_pastas_public_read" ON public.acervo_pastas;
CREATE POLICY "acervo_pastas_public_read"
  ON public.acervo_pastas
  FOR SELECT
  TO anon, authenticated
  USING (true);

DROP POLICY IF EXISTS "acervo_pastas_admin_insert" ON public.acervo_pastas;
CREATE POLICY "acervo_pastas_admin_insert"
  ON public.acervo_pastas
  FOR INSERT
  TO authenticated
  WITH CHECK (public.is_admin());

DROP POLICY IF EXISTS "acervo_pastas_admin_update" ON public.acervo_pastas;
CREATE POLICY "acervo_pastas_admin_update"
  ON public.acervo_pastas
  FOR UPDATE
  TO authenticated
  USING (public.is_admin())
  WITH CHECK (public.is_admin());

DROP POLICY IF EXISTS "acervo_pastas_admin_delete" ON public.acervo_pastas;
CREATE POLICY "acervo_pastas_admin_delete"
  ON public.acervo_pastas
  FOR DELETE
  TO authenticated
  USING (public.is_admin());

REVOKE ALL ON public.acervo_pastas FROM PUBLIC, anon, authenticated;
GRANT SELECT ON public.acervo_pastas TO anon, authenticated;
GRANT INSERT, UPDATE, DELETE ON public.acervo_pastas TO authenticated;
GRANT ALL ON public.acervo_pastas TO service_role;

ALTER TABLE public.acervo_itens
  ADD COLUMN IF NOT EXISTS pasta_id UUID NULL REFERENCES public.acervo_pastas(id) ON DELETE SET NULL;

DROP INDEX IF EXISTS public.idx_acervo_itens_categoria_created_at;

DO $$
DECLARE
  v_constraint RECORD;
BEGIN
  FOR v_constraint IN
    SELECT con.conname
    FROM pg_constraint con
    JOIN pg_class rel ON rel.oid = con.conrelid
    JOIN pg_namespace nsp ON nsp.oid = rel.relnamespace
    WHERE nsp.nspname = 'public'
      AND rel.relname = 'acervo_itens'
      AND con.contype = 'c'
      AND pg_get_constraintdef(con.oid) ILIKE '%categoria%'
  LOOP
    EXECUTE format('ALTER TABLE public.acervo_itens DROP CONSTRAINT IF EXISTS %I', v_constraint.conname);
  END LOOP;
END $$;

ALTER TABLE public.acervo_itens
  DROP COLUMN IF EXISTS categoria;

CREATE INDEX IF NOT EXISTS idx_acervo_itens_pasta_id_created_at
  ON public.acervo_itens (pasta_id, created_at DESC);

NOTIFY pgrst, 'reload schema';
