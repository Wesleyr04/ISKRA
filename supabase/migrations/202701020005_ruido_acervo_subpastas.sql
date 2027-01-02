ALTER TABLE public.acervo_pastas
  ADD COLUMN IF NOT EXISTS parent_id UUID NULL REFERENCES public.acervo_pastas(id) ON DELETE SET NULL;

ALTER TABLE public.acervo_pastas
  DROP CONSTRAINT IF EXISTS acervo_pastas_no_self_parent_chk;

ALTER TABLE public.acervo_pastas
  ADD CONSTRAINT acervo_pastas_no_self_parent_chk
  CHECK (parent_id IS NULL OR parent_id <> id);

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
      AND rel.relname = 'acervo_pastas'
      AND con.contype = 'u'
      AND (
        pg_get_constraintdef(con.oid) ILIKE '%(nome)%'
        OR pg_get_constraintdef(con.oid) ILIKE '%(slug)%'
      )
  LOOP
    EXECUTE format('ALTER TABLE public.acervo_pastas DROP CONSTRAINT IF EXISTS %I', v_constraint.conname);
  END LOOP;
END $$;

DROP INDEX IF EXISTS public.uq_acervo_pastas_parent_lower_nome;
CREATE UNIQUE INDEX uq_acervo_pastas_parent_lower_nome
  ON public.acervo_pastas (
    COALESCE(parent_id, '00000000-0000-0000-0000-000000000000'::uuid),
    lower(trim(nome))
  );

DROP INDEX IF EXISTS public.uq_acervo_pastas_parent_slug;
CREATE UNIQUE INDEX uq_acervo_pastas_parent_slug
  ON public.acervo_pastas (
    COALESCE(parent_id, '00000000-0000-0000-0000-000000000000'::uuid),
    slug
  );

CREATE INDEX IF NOT EXISTS idx_acervo_pastas_parent_ordem
  ON public.acervo_pastas (parent_id, ordem ASC, created_at ASC);

CREATE OR REPLACE FUNCTION public.prevent_acervo_pastas_cycle()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_has_cycle BOOLEAN := false;
BEGIN
  IF NEW.parent_id IS NULL THEN
    RETURN NEW;
  END IF;

  IF NEW.parent_id = NEW.id THEN
    RAISE EXCEPTION 'PASTA_CYCLE_FORBIDDEN: uma pasta não pode ser pai de si mesma.';
  END IF;

  WITH RECURSIVE ancestry AS (
    SELECT p.id, p.parent_id, 1 AS depth
    FROM public.acervo_pastas p
    WHERE p.id = NEW.parent_id
    UNION ALL
    SELECT p.id, p.parent_id, a.depth + 1
    FROM public.acervo_pastas p
    INNER JOIN ancestry a ON p.id = a.parent_id
    WHERE a.depth < 32
  )
  SELECT EXISTS (
    SELECT 1 FROM ancestry WHERE id = NEW.id
  ) INTO v_has_cycle;

  IF v_has_cycle THEN
    RAISE EXCEPTION 'PASTA_CYCLE_FORBIDDEN: uma pasta não pode ser movida para dentro de uma subpasta sua.';
  END IF;

  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_prevent_acervo_pastas_cycle ON public.acervo_pastas;
CREATE TRIGGER trg_prevent_acervo_pastas_cycle
  BEFORE INSERT OR UPDATE OF parent_id ON public.acervo_pastas
  FOR EACH ROW
  EXECUTE FUNCTION public.prevent_acervo_pastas_cycle();

NOTIFY pgrst, 'reload schema';
