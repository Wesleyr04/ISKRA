-- =============================================================================
-- ISKRA v4.4 — Seed Inicial de Territórios (Estados, Cidades e Bairros)
-- Inclui bairros homônimos ("Centro") em cidades distintas para validar
-- UNIQUE (state_code, city_slug, slug).
-- =============================================================================

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES
  ('SP', 'São Paulo', 'sao-paulo', 'Centro', 'centro', 'sp-sao-paulo-centro', true, 1),
  ('SP', 'São Paulo', 'sao-paulo', 'Vila Madalena', 'vila-madalena', 'sp-sao-paulo-vila-madalena', true, 2),
  ('SP', 'São Paulo', 'sao-paulo', 'Pinheiros', 'pinheiros', 'sp-sao-paulo-pinheiros', true, 3),
  ('SP', 'São Paulo', 'sao-paulo', 'Barra Funda', 'barra-funda', 'sp-sao-paulo-barra-funda', true, 4),
  ('SP', 'São Paulo', 'sao-paulo', 'Bixiga', 'bixiga', 'sp-sao-paulo-bixiga', true, 5),
  ('SP', 'Campinas', 'campinas', 'Centro', 'centro', NULL, true, 1),
  ('SP', 'Campinas', 'campinas', 'Cambuí', 'cambui', NULL, true, 2),
  ('RJ', 'Rio de Janeiro', 'rio-de-janeiro', 'Centro', 'centro', NULL, true, 1),
  ('RJ', 'Rio de Janeiro', 'rio-de-janeiro', 'Lapa', 'lapa', NULL, true, 2),
  ('RJ', 'Rio de Janeiro', 'rio-de-janeiro', 'Santa Teresa', 'santa-teresa', NULL, true, 3),
  ('MG', 'Belo Horizonte', 'belo-horizonte', 'Centro', 'centro', NULL, true, 1),
  ('MG', 'Belo Horizonte', 'belo-horizonte', 'Santa Tereza', 'santa-tereza', NULL, true, 2),
  ('BA', 'Salvador', 'salvador', 'Rio Vermelho', 'rio-vermelho', NULL, true, 1),
  ('BA', 'Salvador', 'salvador', 'Pelourinho', 'pelourinho', NULL, true, 2),
  ('PE', 'Recife', 'recife', 'Recife Antigo', 'recife-antigo', NULL, true, 1),
  ('PR', 'Curitiba', 'curitiba', 'Centro', 'centro', NULL, true, 1),
  ('RS', 'Porto Alegre', 'porto-alegre', 'Cidade Baixa', 'cidade-baixa', NULL, true, 1),
  ('DF', 'Brasília', 'brasilia', 'Asa Norte', 'asa-norte', NULL, true, 1)
ON CONFLICT (state_code, city_slug, slug) DO NOTHING;
