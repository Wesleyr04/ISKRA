-- =============================================================================
-- ISKRA — Migration 0003: Storage Buckets Segregados & Estoque Atômico
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. Buckets de mídia organizados por finalidade (Seção 7.5)
-- -----------------------------------------------------------------------------
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES
  (
    'editorial-media',
    'editorial-media',
    true,
    15728640, -- 15 MB
    ARRAY['image/jpeg', 'image/png', 'image/webp', 'image/avif', 'video/mp4']
  ),
  (
    'artwork-display',
    'artwork-display',
    true,
    26214400, -- 25 MB (alta fidelidade comercial sem filtros)
    ARRAY['image/jpeg', 'image/png', 'image/webp', 'image/avif']
  ),
  (
    'artwork-originals',
    'artwork-originals',
    false, -- PRIVADO: arquivos originais em alta resolução restritos a admin
    104857600, -- 100 MB
    ARRAY['image/tiff', 'image/png', 'image/jpeg']
  )
ON CONFLICT (id) DO NOTHING;

-- Políticas de Storage
CREATE POLICY "storage_public_read_editorial_and_display"
  ON storage.objects FOR SELECT
  USING (bucket_id IN ('editorial-media', 'artwork-display'));

CREATE POLICY "storage_admin_read_originals"
  ON storage.objects FOR SELECT
  USING (bucket_id = 'artwork-originals' AND public.is_admin());

CREATE POLICY "storage_staff_insert_editorial"
  ON storage.objects FOR INSERT
  WITH CHECK (bucket_id = 'editorial-media' AND public.is_editorial_staff());

CREATE POLICY "storage_admin_write_artworks"
  ON storage.objects FOR INSERT
  WITH CHECK (bucket_id IN ('artwork-display', 'artwork-originals') AND public.is_admin());

CREATE POLICY "storage_staff_delete_editorial"
  ON storage.objects FOR DELETE
  USING (bucket_id = 'editorial-media' AND public.is_editorial_staff());

CREATE POLICY "storage_admin_delete_artworks"
  ON storage.objects FOR DELETE
  USING (bucket_id IN ('artwork-display', 'artwork-originals') AND public.is_admin());

-- -----------------------------------------------------------------------------
-- 2. Função transacional atômica para controle de estoque (Edições limitadas)
-- Previne condições de concorrência (overselling da última unidade).
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.adjust_print_variant_stock(
  p_variant_id uuid,
  p_delta integer,
  p_movement_type public.inventory_movement_type,
  p_reason text DEFAULT NULL,
  p_order_id uuid DEFAULT NULL,
  p_actor_id uuid DEFAULT NULL
)
RETURNS integer
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_current_stock integer;
  v_new_stock integer;
BEGIN
  IF p_delta = 0 THEN
    RAISE EXCEPTION 'quantity_delta cannot be zero';
  END IF;

  -- Lock pessimista na linha da variante durante a transação
  SELECT stock_quantity
  INTO v_current_stock
  FROM public.print_variants
  WHERE id = p_variant_id
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'print_variant % not found', p_variant_id;
  END IF;

  v_new_stock := v_current_stock + p_delta;

  IF v_new_stock < 0 THEN
    RAISE EXCEPTION 'Insufficient stock for variant % (current: %, requested delta: %)',
      p_variant_id, v_current_stock, p_delta;
  END IF;

  UPDATE public.print_variants
  SET stock_quantity = v_new_stock,
      updated_at = now()
  WHERE id = p_variant_id;

  INSERT INTO public.inventory_movements (
    print_variant_id,
    order_id,
    movement_type,
    quantity_delta,
    balance_after,
    reason,
    created_by
  ) VALUES (
    p_variant_id,
    p_order_id,
    p_movement_type,
    p_delta,
    v_new_stock,
    p_reason,
    p_actor_id
  );

  RETURN v_new_stock;
END;
$$;

REVOKE ALL ON FUNCTION public.adjust_print_variant_stock(uuid, integer, public.inventory_movement_type, text, uuid, uuid) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.adjust_print_variant_stock(uuid, integer, public.inventory_movement_type, text, uuid, uuid) TO service_role;
