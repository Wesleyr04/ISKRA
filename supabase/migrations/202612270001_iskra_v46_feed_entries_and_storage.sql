-- =============================================================================
-- ISKRA v4.6 — Refatoração do Feed Editorial & Suporte a Vídeo Local
-- Cria a tabela `public.feed_entries` e o bucket `feed-media` no Supabase Storage
-- para hospedagem local de vídeos (até 50 MB) e imagens/capas do Feed.
--
-- Regras de segurança:
-- - Estritamente incremental: preserva 100% dos dados existentes.
-- - RLS Zero-Trust: leitura pública permitida em `feed_entries`; escrita
--   bloqueada para `anon` e `authenticated` (apenas `service_role` via rotas
--   protegidas por `requireStaffRole(["admin", "editor"])`).
-- =============================================================================

CREATE TABLE IF NOT EXISTS public.feed_entries (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  category text NOT NULL CHECK (category IN ('video_local', 'indicacao', 'processo', 'nota')),
  media_type text CHECK (media_type IN ('video', 'artigo', 'livro', 'imagem', 'texto')),
  title text NOT NULL CHECK (char_length(btrim(title)) BETWEEN 2 AND 180),
  note text NOT NULL CHECK (char_length(btrim(note)) BETWEEN 4 AND 1600),
  external_url text,
  source_name text,
  thumbnail_url text,
  media_storage_path text,
  duration_seconds integer CHECK (duration_seconds IS NULL OR (duration_seconds >= 0 AND duration_seconds <= 86400)),
  file_size_bytes bigint CHECK (file_size_bytes IS NULL OR (file_size_bytes >= 0 AND file_size_bytes <= 52428800)),
  highlight_timestamp text,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_feed_entries_created_at
  ON public.feed_entries (created_at DESC);

CREATE INDEX IF NOT EXISTS idx_feed_entries_category_created_at
  ON public.feed_entries (category, created_at DESC);

-- RLS Zero-Trust
ALTER TABLE public.feed_entries ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.feed_entries FROM PUBLIC, anon, authenticated;
GRANT SELECT ON TABLE public.feed_entries TO anon, authenticated;
GRANT ALL ON TABLE public.feed_entries TO service_role;

DROP POLICY IF EXISTS "feed_entries_public_read" ON public.feed_entries;
CREATE POLICY "feed_entries_public_read"
  ON public.feed_entries FOR SELECT
  TO anon, authenticated
  USING (true);

-- Bucket dedicado `feed-media` para vídeos locais e imagens/capas do Feed (até 50 MB)
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
  'feed-media',
  'feed-media',
  true,
  52428800,
  ARRAY[
    'video/mp4',
    'video/webm',
    'video/quicktime',
    'image/jpeg',
    'image/png',
    'image/webp'
  ]::text[]
)
ON CONFLICT (id) DO UPDATE SET
  public = EXCLUDED.public,
  file_size_limit = EXCLUDED.file_size_limit,
  allowed_mime_types = EXCLUDED.allowed_mime_types;

DROP POLICY IF EXISTS "feed_media_public_read" ON storage.objects;
CREATE POLICY "feed_media_public_read"
  ON storage.objects FOR SELECT
  TO anon, authenticated
  USING (bucket_id = 'feed-media');

-- Recarrega schema cache do PostgREST
NOTIFY pgrst, 'reload schema';
