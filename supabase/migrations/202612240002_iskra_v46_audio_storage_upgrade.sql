-- =============================================================================
-- ISKRA v4.6 — Fase 1 Migration 0006 (Storage Áudio MP3/WAV/OGG/M4A até 50 MB)
-- Preserva integralmente os arquivos existentes e todas as políticas RLS.
-- =============================================================================

-- 1. Atualiza teto de tamanho para 50 MB (52.428.800 bytes) e MIMEs permitidos
--    nos buckets finais (`iskra-media-public` e `iskra-media-private`).
--    ATENÇÃO: `application/octet-stream` NUNCA é permitido nos buckets finais.
UPDATE storage.buckets
SET
  file_size_limit = 52428800,
  allowed_mime_types = ARRAY[
    'image/webp',
    'image/jpeg',
    'image/png',
    'audio/mpeg',
    'audio/mp3',
    'audio/wav',
    'audio/x-wav',
    'audio/wave',
    'audio/vnd.wave',
    'audio/ogg',
    'application/ogg',
    'audio/mp4',
    'audio/x-m4a',
    'audio/aac'
  ]
WHERE id IN ('iskra-media-public', 'iskra-media-private');

-- 2. Atualiza bucket temporário de quarentena (`iskra-media-quarantine`):
--    permite `application/octet-stream` EXCLUSIVAMENTE na quarentena para
--    compatibilidade com navegadores mobile (Android/iOS), ficando sujeito à
--    validação obrigatória de extensão + magic bytes no servidor antes de
--    promover para o bucket final com Content-Type canônico.
UPDATE storage.buckets
SET
  file_size_limit = 52428800,
  allowed_mime_types = ARRAY[
    'image/webp',
    'image/jpeg',
    'image/png',
    'audio/mpeg',
    'audio/mp3',
    'audio/wav',
    'audio/x-wav',
    'audio/wave',
    'audio/vnd.wave',
    'audio/ogg',
    'application/ogg',
    'audio/mp4',
    'audio/x-m4a',
    'audio/aac',
    'application/octet-stream'
  ]
WHERE id = 'iskra-media-quarantine';

-- 3. Recarrega schema cache do PostgREST
NOTIFY pgrst, 'reload schema';
