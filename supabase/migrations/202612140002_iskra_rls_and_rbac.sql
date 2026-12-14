-- =============================================================================
-- ISKRA — Migration 0002: Zero Trust Row Level Security (RLS) & RBAC
-- Todas as tabelas expostas no schema `public` possuem RLS habilitado (deny-by-default).
-- =============================================================================

-- Funções de autorização RBAC seguras (SECURITY DEFINER + search_path fixo)
CREATE OR REPLACE FUNCTION public.current_app_role()
RETURNS public.app_role
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT role
  FROM public.profiles
  WHERE id = auth.uid()
    AND is_active = true
  LIMIT 1;
$$;

CREATE OR REPLACE FUNCTION public.is_admin()
RETURNS boolean
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT COALESCE(public.current_app_role() = 'admin', false);
$$;

CREATE OR REPLACE FUNCTION public.is_editorial_staff()
RETURNS boolean
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT COALESCE(public.current_app_role() IN ('admin', 'editor'), false);
$$;

-- Habilitar RLS em 100% das tabelas do schema public
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.media_assets ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.authors ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.tags ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.artists ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.exhibitions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.cultural_references ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.collections ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.artworks ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.artwork_media ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.print_variants ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.posts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.post_blocks ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.post_media ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.post_tags ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.post_relations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.post_artists ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.post_projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.post_artworks ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.post_references ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.artist_projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.editorial_notes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.carts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.cart_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.order_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.shipping_addresses ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.inventory_movements ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.payments ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.webhook_events ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.comments ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.submissions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.newsletter_subscribers ENABLE ROW LEVEL SECURITY;

-- -----------------------------------------------------------------------------
-- PROFILES (Impede auto-elevação de privilégio)
-- -----------------------------------------------------------------------------
CREATE POLICY "profiles_select_own_or_admin" ON public.profiles
  FOR SELECT USING (id = auth.uid() OR public.is_admin());

CREATE POLICY "profiles_update_admin_only" ON public.profiles
  FOR UPDATE USING (public.is_admin()) WITH CHECK (public.is_admin());

CREATE POLICY "profiles_insert_admin_only" ON public.profiles
  FOR INSERT WITH CHECK (public.is_admin());

-- -----------------------------------------------------------------------------
-- CONTEÚDO EDITORIAL & CULTURAL (Leitura pública somente para publicados)
-- -----------------------------------------------------------------------------
CREATE POLICY "categories_public_read" ON public.categories FOR SELECT USING (true);
CREATE POLICY "categories_staff_write" ON public.categories FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "tags_public_read" ON public.tags FOR SELECT USING (true);
CREATE POLICY "tags_staff_write" ON public.tags FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "authors_public_read" ON public.authors FOR SELECT USING (true);
CREATE POLICY "authors_staff_write" ON public.authors FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "media_public_read_non_private" ON public.media_assets
  FOR SELECT USING (storage_bucket <> 'artwork-originals' OR public.is_admin());
CREATE POLICY "media_staff_write" ON public.media_assets
  FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "posts_public_read_published" ON public.posts
  FOR SELECT USING (
    (status = 'published' AND (published_at IS NULL OR published_at <= now()))
    OR public.is_editorial_staff()
  );
CREATE POLICY "posts_staff_write" ON public.posts
  FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "post_blocks_public_read_published" ON public.post_blocks
  FOR SELECT USING (
    public.is_editorial_staff()
    OR EXISTS (
      SELECT 1 FROM public.posts p
      WHERE p.id = post_blocks.post_id
        AND p.status = 'published'
        AND (p.published_at IS NULL OR p.published_at <= now())
    )
  );
CREATE POLICY "post_blocks_staff_write" ON public.post_blocks
  FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "post_media_public_read" ON public.post_media
  FOR SELECT USING (
    public.is_editorial_staff()
    OR EXISTS (SELECT 1 FROM public.posts p WHERE p.id = post_media.post_id AND p.status = 'published')
  );
CREATE POLICY "post_media_staff_write" ON public.post_media
  FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "post_tags_public_read" ON public.post_tags FOR SELECT USING (true);
CREATE POLICY "post_tags_staff_write" ON public.post_tags FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "post_relations_public_read" ON public.post_relations FOR SELECT USING (true);
CREATE POLICY "post_relations_staff_write" ON public.post_relations FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "post_artists_public_read" ON public.post_artists FOR SELECT USING (true);
CREATE POLICY "post_artists_staff_write" ON public.post_artists FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "post_projects_public_read" ON public.post_projects FOR SELECT USING (true);
CREATE POLICY "post_projects_staff_write" ON public.post_projects FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "post_artworks_public_read" ON public.post_artworks FOR SELECT USING (true);
CREATE POLICY "post_artworks_staff_write" ON public.post_artworks FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "post_references_public_read" ON public.post_references FOR SELECT USING (true);
CREATE POLICY "post_references_staff_write" ON public.post_references FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "artist_projects_public_read" ON public.artist_projects FOR SELECT USING (true);
CREATE POLICY "artist_projects_staff_write" ON public.artist_projects FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "editorial_notes_public_read_published" ON public.editorial_notes
  FOR SELECT USING (
    (status = 'published' AND (published_at IS NULL OR published_at <= now()))
    OR public.is_editorial_staff()
  );
CREATE POLICY "editorial_notes_staff_write" ON public.editorial_notes
  FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "artists_public_read_published" ON public.artists
  FOR SELECT USING (is_published = true OR public.is_editorial_staff());
CREATE POLICY "artists_staff_write" ON public.artists
  FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "projects_public_read_published" ON public.projects
  FOR SELECT USING (is_published = true OR public.is_editorial_staff());
CREATE POLICY "projects_staff_write" ON public.projects
  FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "exhibitions_public_read_published" ON public.exhibitions
  FOR SELECT USING (is_published = true OR public.is_editorial_staff());
CREATE POLICY "exhibitions_staff_write" ON public.exhibitions
  FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "cultural_references_public_read_published" ON public.cultural_references
  FOR SELECT USING (is_published = true OR public.is_editorial_staff());
CREATE POLICY "cultural_references_staff_write" ON public.cultural_references
  FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

-- -----------------------------------------------------------------------------
-- GALERIA (Escrita restrita a admin)
-- -----------------------------------------------------------------------------
CREATE POLICY "collections_public_read_published" ON public.collections
  FOR SELECT USING (is_published = true OR public.is_editorial_staff());
CREATE POLICY "collections_admin_write" ON public.collections
  FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());

CREATE POLICY "artworks_public_read_published" ON public.artworks
  FOR SELECT USING (is_published = true OR public.is_editorial_staff());
CREATE POLICY "artworks_admin_write" ON public.artworks
  FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());

CREATE POLICY "artwork_media_public_read" ON public.artwork_media
  FOR SELECT USING (
    public.is_editorial_staff()
    OR EXISTS (SELECT 1 FROM public.artworks a WHERE a.id = artwork_media.artwork_id AND a.is_published = true)
  );
CREATE POLICY "artwork_media_admin_write" ON public.artwork_media
  FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());

CREATE POLICY "print_variants_public_read_active" ON public.print_variants
  FOR SELECT USING (
    public.is_editorial_staff()
    OR (
      is_active = true
      AND EXISTS (SELECT 1 FROM public.artworks a WHERE a.id = print_variants.artwork_id AND a.is_published = true)
    )
  );
CREATE POLICY "print_variants_admin_write" ON public.print_variants
  FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());

-- -----------------------------------------------------------------------------
-- COMERCIAL E PII — ZERO ACESSO ANON DIRETO (Apenas admin ou server-side validado)
-- -----------------------------------------------------------------------------
CREATE POLICY "carts_admin_only" ON public.carts FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());
CREATE POLICY "cart_items_admin_only" ON public.cart_items FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());
CREATE POLICY "orders_admin_only" ON public.orders FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());
CREATE POLICY "order_items_admin_only" ON public.order_items FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());
CREATE POLICY "shipping_addresses_admin_only" ON public.shipping_addresses FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());
CREATE POLICY "inventory_movements_admin_only" ON public.inventory_movements FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());
CREATE POLICY "payments_admin_only" ON public.payments FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());
CREATE POLICY "webhook_events_admin_only" ON public.webhook_events FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());

-- -----------------------------------------------------------------------------
-- COMUNIDADE E MODERAÇÃO (Proteção rigorosa de e-mail e IP)
-- -----------------------------------------------------------------------------
-- Tabela `comments` só é lida diretamente por staff (para não expor author_email/ip_hash).
-- O público consome exclusivamente a view `public_approved_comments`.
CREATE POLICY "comments_staff_all" ON public.comments
  FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE OR REPLACE VIEW public.public_approved_comments AS
SELECT
  id,
  post_id,
  author_name,
  body,
  created_at
FROM public.comments
WHERE status = 'approved';

GRANT SELECT ON public.public_approved_comments TO anon, authenticated;

CREATE POLICY "submissions_staff_all" ON public.submissions
  FOR ALL USING (public.is_editorial_staff()) WITH CHECK (public.is_editorial_staff());

CREATE POLICY "newsletter_admin_only" ON public.newsletter_subscribers
  FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());
