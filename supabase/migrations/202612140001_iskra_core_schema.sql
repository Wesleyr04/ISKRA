-- =============================================================================
-- ISKRA — Migration 0001: Core Schema (Editorial, Cultural, Galeria, Comercial, Comunidade)
-- =============================================================================

CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- -----------------------------------------------------------------------------
-- ENUMs
-- -----------------------------------------------------------------------------
CREATE TYPE public.app_role AS ENUM ('admin', 'editor');

CREATE TYPE public.post_format AS ENUM (
  'article',
  'note',
  'visual_essay',
  'discovery',
  'process',
  'interview',
  'reference',
  'commercial'
);

CREATE TYPE public.post_status AS ENUM (
  'draft',
  'scheduled',
  'published',
  'archived'
);

CREATE TYPE public.post_block_type AS ENUM (
  'paragraph',
  'heading',
  'quote',
  'image',
  'gallery',
  'video_embed',
  'interview_qa',
  'reference_link',
  'artwork_callout',
  'divider'
);

CREATE TYPE public.block_layout_variant AS ENUM (
  'default',
  'wide',
  'full',
  'offset_left',
  'offset_right',
  'pair'
);

CREATE TYPE public.editorial_note_kind AS ENUM (
  'observation',
  'reflection',
  'recommendation',
  'reference',
  'curatorial',
  'event'
);

CREATE TYPE public.media_purpose AS ENUM (
  'editorial',
  'artwork',
  'artist',
  'project',
  'exhibition',
  'system'
);

CREATE TYPE public.edition_type AS ENUM ('open', 'limited', 'unique');

CREATE TYPE public.inventory_movement_type AS ENUM (
  'initial',
  'adjustment',
  'reserve',
  'release',
  'sale',
  'cancel_restore'
);

CREATE TYPE public.cart_status AS ENUM ('active', 'converted', 'abandoned');

CREATE TYPE public.order_status AS ENUM (
  'pending_payment',
  'paid',
  'cancelled',
  'refunded',
  'expired'
);

CREATE TYPE public.fulfillment_status AS ENUM (
  'unfulfilled',
  'preparing',
  'shipped',
  'delivered',
  'cancelled'
);

CREATE TYPE public.payment_status AS ENUM (
  'pending',
  'authorized',
  'approved',
  'rejected',
  'cancelled',
  'refunded'
);

CREATE TYPE public.moderation_status AS ENUM (
  'pending',
  'approved',
  'rejected',
  'archived'
);

CREATE TYPE public.submission_type AS ENUM (
  'artist_nomination',
  'topic_suggestion',
  'interview_suggestion',
  'exhibition_tip',
  'editorial_proposal',
  'portfolio',
  'collaboration'
);

CREATE TYPE public.newsletter_status AS ENUM (
  'pending_confirmation',
  'active',
  'unsubscribed'
);

CREATE TYPE public.reference_type AS ENUM (
  'book',
  'film',
  'music',
  'essay',
  'archive',
  'movement',
  'publication'
);

-- -----------------------------------------------------------------------------
-- Trigger helper para updated_at
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.handle_updated_at()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$;

-- -----------------------------------------------------------------------------
-- 1. IDENTIDADE, PERFIS, AUTORES E MÍDIA CENTRAL
-- -----------------------------------------------------------------------------
CREATE TABLE public.profiles (
  id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  role public.app_role NOT NULL DEFAULT 'editor',
  display_name text NOT NULL,
  bio text,
  is_active boolean NOT NULL DEFAULT true,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.media_assets (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  storage_bucket text NOT NULL,
  storage_path text NOT NULL,
  original_path text,
  mime_type text NOT NULL,
  width integer CHECK (width IS NULL OR width > 0),
  height integer CHECK (height IS NULL OR height > 0),
  size_bytes bigint CHECK (size_bytes IS NULL OR size_bytes >= 0),
  alt_text text NOT NULL CHECK (char_length(trim(alt_text)) >= 3),
  caption text,
  credit text,
  license_info text,
  purpose public.media_purpose NOT NULL DEFAULT 'editorial',
  uploaded_by uuid REFERENCES public.profiles(id) ON DELETE SET NULL,
  is_demo boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (storage_bucket, storage_path)
);

CREATE TABLE public.authors (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  profile_id uuid UNIQUE REFERENCES public.profiles(id) ON DELETE SET NULL,
  slug text NOT NULL UNIQUE,
  name text NOT NULL,
  role_title text,
  bio text,
  avatar_media_id uuid REFERENCES public.media_assets(id) ON DELETE SET NULL,
  website_url text,
  is_demo boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

-- -----------------------------------------------------------------------------
-- 2. UNIVERSO CULTURAL
-- -----------------------------------------------------------------------------
CREATE TABLE public.categories (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  slug text NOT NULL UNIQUE,
  name text NOT NULL,
  description text,
  sort_order integer NOT NULL DEFAULT 0,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.tags (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  slug text NOT NULL UNIQUE,
  name text NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.artists (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  slug text NOT NULL UNIQUE,
  name text NOT NULL,
  discipline text NOT NULL,
  location text,
  short_bio text NOT NULL,
  biography text[] NOT NULL DEFAULT '{}',
  portrait_media_id uuid REFERENCES public.media_assets(id) ON DELETE SET NULL,
  website_url text,
  external_links text[] NOT NULL DEFAULT '{}',
  is_published boolean NOT NULL DEFAULT false,
  is_demo boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.projects (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  slug text NOT NULL UNIQUE,
  title text NOT NULL,
  subtitle text,
  year text,
  discipline text,
  status_label text,
  summary text NOT NULL,
  description text[] NOT NULL DEFAULT '{}',
  cover_media_id uuid REFERENCES public.media_assets(id) ON DELETE SET NULL,
  external_url text,
  is_published boolean NOT NULL DEFAULT false,
  is_demo boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.exhibitions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  slug text NOT NULL UNIQUE,
  title text NOT NULL,
  venue text NOT NULL,
  city text NOT NULL,
  starts_at date,
  ends_at date,
  period_label text,
  summary text NOT NULL,
  description text,
  cover_media_id uuid REFERENCES public.media_assets(id) ON DELETE SET NULL,
  external_url text,
  is_macro_featured boolean NOT NULL DEFAULT false,
  is_published boolean NOT NULL DEFAULT false,
  is_demo boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

-- Mapeamento explícito da entidade `references` evitando palavra reservada SQL
CREATE TABLE public.cultural_references (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  slug text NOT NULL UNIQUE,
  title text NOT NULL,
  reference_type public.reference_type NOT NULL,
  creator_name text,
  year text,
  curatorial_note text NOT NULL,
  category_id uuid REFERENCES public.categories(id) ON DELETE SET NULL,
  external_url text,
  cover_media_id uuid REFERENCES public.media_assets(id) ON DELETE SET NULL,
  is_published boolean NOT NULL DEFAULT false,
  is_demo boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

-- -----------------------------------------------------------------------------
-- 3. GALERIA (PRINTS AUTORAIS)
-- -----------------------------------------------------------------------------
CREATE TABLE public.collections (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  slug text NOT NULL UNIQUE,
  title text NOT NULL,
  subtitle text,
  description text NOT NULL,
  year text,
  cover_media_id uuid REFERENCES public.media_assets(id) ON DELETE SET NULL,
  sort_order integer NOT NULL DEFAULT 0,
  is_macro_featured boolean NOT NULL DEFAULT false,
  is_published boolean NOT NULL DEFAULT false,
  is_demo boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.artworks (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  slug text NOT NULL UNIQUE,
  collection_id uuid REFERENCES public.collections(id) ON DELETE SET NULL,
  title text NOT NULL,
  subtitle text,
  year text NOT NULL,
  technique text NOT NULL,
  edition_type public.edition_type NOT NULL DEFAULT 'limited',
  edition_total integer CHECK (edition_total IS NULL OR edition_total > 0),
  is_available boolean NOT NULL DEFAULT true,
  is_published boolean NOT NULL DEFAULT false,
  is_macro_featured boolean NOT NULL DEFAULT false,
  /* Dimensão B — O Contexto */
  story text,
  inspiration text,
  creative_process text,
  artistic_intention text,
  references_note text,
  personal_notes text,
  seo_title text,
  seo_description text,
  is_demo boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.artwork_media (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  artwork_id uuid NOT NULL REFERENCES public.artworks(id) ON DELETE CASCADE,
  media_id uuid NOT NULL REFERENCES public.media_assets(id) ON DELETE RESTRICT,
  role text NOT NULL DEFAULT 'gallery' CHECK (role IN ('primary', 'gallery', 'detail', 'context')),
  position integer NOT NULL DEFAULT 0,
  created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (artwork_id, media_id, role)
);

CREATE TABLE public.print_variants (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  artwork_id uuid NOT NULL REFERENCES public.artworks(id) ON DELETE CASCADE,
  sku text NOT NULL UNIQUE,
  label text NOT NULL,
  dimensions_cm text NOT NULL,
  paper_material text NOT NULL,
  finish text,
  price_cents integer NOT NULL CHECK (price_cents > 0),
  currency char(3) NOT NULL DEFAULT 'BRL',
  stock_quantity integer NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
  edition_limit integer CHECK (edition_limit IS NULL OR edition_limit > 0),
  is_active boolean NOT NULL DEFAULT true,
  sort_order integer NOT NULL DEFAULT 0,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

-- -----------------------------------------------------------------------------
-- 4. ESTRUTURA EDITORIAL (`posts` + `post_blocks` e `editorial_notes` separada)
-- -----------------------------------------------------------------------------
CREATE TABLE public.posts (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  slug text NOT NULL UNIQUE,
  format public.post_format NOT NULL DEFAULT 'article',
  status public.post_status NOT NULL DEFAULT 'draft',
  title text NOT NULL,
  subtitle text,
  excerpt text NOT NULL,
  author_id uuid REFERENCES public.authors(id) ON DELETE SET NULL,
  category_id uuid REFERENCES public.categories(id) ON DELETE SET NULL,
  cover_media_id uuid REFERENCES public.media_assets(id) ON DELETE SET NULL,
  cover_aspect text NOT NULL DEFAULT 'landscape' CHECK (cover_aspect IN ('landscape', 'portrait', 'square', 'wide', 'editorial')),
  is_macro_featured boolean NOT NULL DEFAULT false,
  macro_priority integer NOT NULL DEFAULT 0,
  comments_enabled boolean NOT NULL DEFAULT false,
  reading_time_minutes integer NOT NULL DEFAULT 3 CHECK (reading_time_minutes > 0),
  published_at timestamptz,
  scheduled_for timestamptz,
  seo_title text,
  seo_description text,
  is_demo boolean NOT NULL DEFAULT false,
  created_by uuid REFERENCES public.profiles(id) ON DELETE SET NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.post_blocks (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  post_id uuid NOT NULL REFERENCES public.posts(id) ON DELETE CASCADE,
  position integer NOT NULL CHECK (position >= 0),
  block_type public.post_block_type NOT NULL,
  layout_variant public.block_layout_variant NOT NULL DEFAULT 'default',
  content_text text,
  secondary_text text,
  media_id uuid REFERENCES public.media_assets(id) ON DELETE SET NULL,
  artwork_id uuid REFERENCES public.artworks(id) ON DELETE SET NULL,
  external_url text,
  caption text,
  credit text,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.post_media (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  post_id uuid NOT NULL REFERENCES public.posts(id) ON DELETE CASCADE,
  media_id uuid NOT NULL REFERENCES public.media_assets(id) ON DELETE RESTRICT,
  role text NOT NULL DEFAULT 'gallery' CHECK (role IN ('cover', 'gallery', 'inline')),
  position integer NOT NULL DEFAULT 0,
  caption_override text,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.post_tags (
  post_id uuid NOT NULL REFERENCES public.posts(id) ON DELETE CASCADE,
  tag_id uuid NOT NULL REFERENCES public.tags(id) ON DELETE CASCADE,
  PRIMARY KEY (post_id, tag_id)
);

CREATE TABLE public.post_relations (
  source_post_id uuid NOT NULL REFERENCES public.posts(id) ON DELETE CASCADE,
  target_post_id uuid NOT NULL REFERENCES public.posts(id) ON DELETE CASCADE,
  relation_label text,
  PRIMARY KEY (source_post_id, target_post_id),
  CHECK (source_post_id <> target_post_id)
);

CREATE TABLE public.post_artists (
  post_id uuid NOT NULL REFERENCES public.posts(id) ON DELETE CASCADE,
  artist_id uuid NOT NULL REFERENCES public.artists(id) ON DELETE CASCADE,
  PRIMARY KEY (post_id, artist_id)
);

CREATE TABLE public.post_projects (
  post_id uuid NOT NULL REFERENCES public.posts(id) ON DELETE CASCADE,
  project_id uuid NOT NULL REFERENCES public.projects(id) ON DELETE CASCADE,
  PRIMARY KEY (post_id, project_id)
);

CREATE TABLE public.post_artworks (
  post_id uuid NOT NULL REFERENCES public.posts(id) ON DELETE CASCADE,
  artwork_id uuid NOT NULL REFERENCES public.artworks(id) ON DELETE CASCADE,
  PRIMARY KEY (post_id, artwork_id)
);

CREATE TABLE public.post_references (
  post_id uuid NOT NULL REFERENCES public.posts(id) ON DELETE CASCADE,
  reference_id uuid NOT NULL REFERENCES public.cultural_references(id) ON DELETE CASCADE,
  PRIMARY KEY (post_id, reference_id)
);

CREATE TABLE public.artist_projects (
  artist_id uuid NOT NULL REFERENCES public.artists(id) ON DELETE CASCADE,
  project_id uuid NOT NULL REFERENCES public.projects(id) ON DELETE CASCADE,
  PRIMARY KEY (artist_id, project_id)
);

-- Estrutura SEPARADA de `posts`: notas curtas complementares da área secundária da homepage
CREATE TABLE public.editorial_notes (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title text,
  body text NOT NULL CHECK (char_length(trim(body)) >= 5),
  note_kind public.editorial_note_kind NOT NULL DEFAULT 'observation',
  external_url text,
  external_label text,
  related_post_id uuid REFERENCES public.posts(id) ON DELETE SET NULL,
  related_artist_id uuid REFERENCES public.artists(id) ON DELETE SET NULL,
  related_artwork_id uuid REFERENCES public.artworks(id) ON DELETE SET NULL,
  related_exhibition_id uuid REFERENCES public.exhibitions(id) ON DELETE SET NULL,
  author_id uuid REFERENCES public.authors(id) ON DELETE SET NULL,
  status public.post_status NOT NULL DEFAULT 'draft',
  published_at timestamptz,
  is_demo boolean NOT NULL DEFAULT false,
  created_by uuid REFERENCES public.profiles(id) ON DELETE SET NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

-- -----------------------------------------------------------------------------
-- 5. COMERCIAL & ESTOQUE (Estrutura preparada para Paguezy na Etapa 5)
-- -----------------------------------------------------------------------------
CREATE TABLE public.carts (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  token_hash text NOT NULL UNIQUE,
  status public.cart_status NOT NULL DEFAULT 'active',
  expires_at timestamptz NOT NULL DEFAULT (now() + interval '14 days'),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.cart_items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  cart_id uuid NOT NULL REFERENCES public.carts(id) ON DELETE CASCADE,
  print_variant_id uuid NOT NULL REFERENCES public.print_variants(id) ON DELETE CASCADE,
  quantity integer NOT NULL CHECK (quantity > 0),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (cart_id, print_variant_id)
);

CREATE TABLE public.orders (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  order_number text NOT NULL UNIQUE,
  access_token_hash text NOT NULL,
  cart_id uuid REFERENCES public.carts(id) ON DELETE SET NULL,
  customer_name text NOT NULL,
  customer_email text NOT NULL,
  customer_phone text,
  status public.order_status NOT NULL DEFAULT 'pending_payment',
  fulfillment_status public.fulfillment_status NOT NULL DEFAULT 'unfulfilled',
  subtotal_cents integer NOT NULL CHECK (subtotal_cents >= 0),
  shipping_cents integer NOT NULL DEFAULT 0 CHECK (shipping_cents >= 0),
  total_cents integer NOT NULL CHECK (total_cents >= 0),
  currency char(3) NOT NULL DEFAULT 'BRL',
  shipping_provider text,
  shipping_service text,
  tracking_code text,
  notes text,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.order_items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  order_id uuid NOT NULL REFERENCES public.orders(id) ON DELETE CASCADE,
  artwork_id uuid NOT NULL REFERENCES public.artworks(id) ON DELETE RESTRICT,
  print_variant_id uuid NOT NULL REFERENCES public.print_variants(id) ON DELETE RESTRICT,
  artwork_title_snapshot text NOT NULL,
  variant_label_snapshot text NOT NULL,
  unit_price_cents integer NOT NULL CHECK (unit_price_cents > 0),
  quantity integer NOT NULL CHECK (quantity > 0),
  line_total_cents integer NOT NULL CHECK (line_total_cents > 0),
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.shipping_addresses (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  order_id uuid NOT NULL UNIQUE REFERENCES public.orders(id) ON DELETE CASCADE,
  recipient_name text NOT NULL,
  postal_code text NOT NULL,
  street text NOT NULL,
  number text NOT NULL,
  complement text,
  neighborhood text NOT NULL,
  city text NOT NULL,
  state text NOT NULL,
  country char(2) NOT NULL DEFAULT 'BR',
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.inventory_movements (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  print_variant_id uuid NOT NULL REFERENCES public.print_variants(id) ON DELETE RESTRICT,
  order_id uuid REFERENCES public.orders(id) ON DELETE SET NULL,
  movement_type public.inventory_movement_type NOT NULL,
  quantity_delta integer NOT NULL CHECK (quantity_delta <> 0),
  balance_after integer NOT NULL CHECK (balance_after >= 0),
  reason text,
  created_by uuid REFERENCES public.profiles(id) ON DELETE SET NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.payments (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  order_id uuid NOT NULL REFERENCES public.orders(id) ON DELETE CASCADE,
  provider text NOT NULL DEFAULT 'paguezy' CHECK (provider IN ('paguezy')),
  external_payment_id text UNIQUE,
  external_session_id text,
  status public.payment_status NOT NULL DEFAULT 'pending',
  amount_cents integer NOT NULL CHECK (amount_cents > 0),
  currency char(3) NOT NULL DEFAULT 'BRL',
  payment_method text,
  status_detail text,
  paid_at timestamptz,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.webhook_events (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  provider text NOT NULL DEFAULT 'paguezy' CHECK (provider IN ('paguezy')),
  external_event_id text NOT NULL,
  event_type text NOT NULL,
  signature_valid boolean NOT NULL DEFAULT false,
  processing_status text NOT NULL DEFAULT 'received' CHECK (processing_status IN ('received', 'processed', 'ignored', 'failed')),
  payload_hash text NOT NULL,
  error_message text,
  received_at timestamptz NOT NULL DEFAULT now(),
  processed_at timestamptz,
  UNIQUE (provider, external_event_id)
);

-- -----------------------------------------------------------------------------
-- 6. PARTICIPAÇÃO COMUNITÁRIA E MODERAÇÃO
-- -----------------------------------------------------------------------------
CREATE TABLE public.comments (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  post_id uuid NOT NULL REFERENCES public.posts(id) ON DELETE CASCADE,
  author_name text NOT NULL,
  author_email text NOT NULL,
  body text NOT NULL CHECK (char_length(trim(body)) >= 3 AND char_length(body) <= 2000),
  status public.moderation_status NOT NULL DEFAULT 'pending',
  moderated_by uuid REFERENCES public.profiles(id) ON DELETE SET NULL,
  moderated_at timestamptz,
  ip_hash text,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.submissions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  submission_type public.submission_type NOT NULL,
  sender_name text NOT NULL,
  sender_email text NOT NULL,
  subject text NOT NULL,
  message text NOT NULL CHECK (char_length(trim(message)) >= 10),
  reference_urls text[] NOT NULL DEFAULT '{}',
  status public.moderation_status NOT NULL DEFAULT 'pending',
  review_notes text,
  reviewed_by uuid REFERENCES public.profiles(id) ON DELETE SET NULL,
  reviewed_at timestamptz,
  ip_hash text,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE public.newsletter_subscribers (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  email text NOT NULL UNIQUE,
  status public.newsletter_status NOT NULL DEFAULT 'active',
  unsubscribe_token_hash text NOT NULL,
  consented_at timestamptz NOT NULL DEFAULT now(),
  created_at timestamptz NOT NULL DEFAULT now()
);

-- -----------------------------------------------------------------------------
-- ÍNDICES
-- -----------------------------------------------------------------------------
CREATE INDEX idx_posts_status_published ON public.posts (status, published_at DESC);
CREATE INDEX idx_posts_format_status ON public.posts (format, status, published_at DESC);
CREATE INDEX idx_posts_macro_featured ON public.posts (is_macro_featured, macro_priority DESC) WHERE is_macro_featured = true;
CREATE INDEX idx_post_blocks_post_position ON public.post_blocks (post_id, position);
CREATE INDEX idx_editorial_notes_status_published ON public.editorial_notes (status, published_at DESC);
CREATE INDEX idx_artworks_published_collection ON public.artworks (is_published, collection_id);
CREATE INDEX idx_print_variants_artwork_active ON public.print_variants (artwork_id, is_active);
CREATE INDEX idx_inventory_movements_variant_created ON public.inventory_movements (print_variant_id, created_at DESC);
CREATE INDEX idx_orders_status_created ON public.orders (status, created_at DESC);
CREATE INDEX idx_payments_order_id ON public.payments (order_id);
CREATE INDEX idx_comments_post_status_created ON public.comments (post_id, status, created_at DESC);
CREATE INDEX idx_submissions_status_created ON public.submissions (status, created_at DESC);

-- -----------------------------------------------------------------------------
-- TRIGGERS updated_at
-- -----------------------------------------------------------------------------
CREATE TRIGGER trg_profiles_updated_at BEFORE UPDATE ON public.profiles FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE TRIGGER trg_authors_updated_at BEFORE UPDATE ON public.authors FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE TRIGGER trg_artists_updated_at BEFORE UPDATE ON public.artists FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE TRIGGER trg_projects_updated_at BEFORE UPDATE ON public.projects FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE TRIGGER trg_exhibitions_updated_at BEFORE UPDATE ON public.exhibitions FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE TRIGGER trg_cultural_references_updated_at BEFORE UPDATE ON public.cultural_references FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE TRIGGER trg_collections_updated_at BEFORE UPDATE ON public.collections FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE TRIGGER trg_artworks_updated_at BEFORE UPDATE ON public.artworks FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE TRIGGER trg_print_variants_updated_at BEFORE UPDATE ON public.print_variants FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE TRIGGER trg_posts_updated_at BEFORE UPDATE ON public.posts FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE TRIGGER trg_post_blocks_updated_at BEFORE UPDATE ON public.post_blocks FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE TRIGGER trg_editorial_notes_updated_at BEFORE UPDATE ON public.editorial_notes FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE TRIGGER trg_carts_updated_at BEFORE UPDATE ON public.carts FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE TRIGGER trg_cart_items_updated_at BEFORE UPDATE ON public.cart_items FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE TRIGGER trg_orders_updated_at BEFORE UPDATE ON public.orders FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE TRIGGER trg_payments_updated_at BEFORE UPDATE ON public.payments FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
