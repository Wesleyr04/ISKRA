-- =============================================================================
-- ISKRA — Seed Demonstrativo Inicial (`is_demo = true`)
-- Executar manualmente apenas em ambiente de desenvolvimento/homologação
-- de um projeto Supabase EXCLUSIVO para o ISKRA.
-- =============================================================================

INSERT INTO public.categories (slug, name, description, sort_order) VALUES
  ('artes-visuais', 'Artes Visuais', 'Pintura, gravura, desenho, cor e observação de superfície.', 1),
  ('processos-criativos', 'Processos Criativos', 'Bastidores de bancada, provas descartadas e experimentação.', 2),
  ('publicacoes-independentes', 'Publicações & Design', 'Design gráfico, livros de artista, tipografia e arquivo impresso.', 3),
  ('arquitetura-e-cinema', 'Arquitetura & Cinema', 'Espaço, luz, enquadramento e temporalidade em imagens.', 4),
  ('musica-e-literatura', 'Música & Literatura', 'Cadernos de escuta, ensaios literários e referências cruzadas.', 5),
  ('galeria-edicoes', 'Galeria & Edições', 'Contexto e apresentação editorial de prints autorais.', 6)
ON CONFLICT (slug) DO NOTHING;

INSERT INTO public.tags (slug, name) VALUES
  ('papel-algodao', 'Papel de algodão'),
  ('luz-e-sombra', 'Luz e sombra'),
  ('arquivo-visual', 'Arquivo visual'),
  ('bastidores', 'Bastidores'),
  ('historia-natural', 'História natural'),
  ('design-editorial', 'Design editorial'),
  ('edicao-limitada', 'Edição limitada'),
  ('espaco-negativo', 'Espaço negativo')
ON CONFLICT (slug) DO NOTHING;

INSERT INTO public.authors (slug, name, role_title, bio, is_demo) VALUES
  ('redacao-iskra', 'Caderno ISKRA', 'Curadoria & Direção Editorial', 'Registros editoriais, pesquisa visual, referências culturais e ensaios da ISKRA.', true),
  ('atelie-iskra', 'Ateliê ISKRA', 'Pesquisa Pictórica & Edições', 'Caderno de bancada dedicado a pigmentos, papéis de algodão e prints autorais.', true)
ON CONFLICT (slug) DO NOTHING;

INSERT INTO public.editorial_notes (body, note_kind, status, published_at, is_demo) VALUES
  ('Luz de fim de tarde sobre papel 310g sem vidro: o preto mineral absorve a claridade da janela e cria profundidade quase escultórica.', 'observation', 'published', now() - interval '1 day', true),
  ('Vale revisitar pranchas naturalistas do século XIX observando não o desenho central, mas a proporção de vazio deixada ao redor.', 'recommendation', 'published', now() - interval '3 days', true)
ON CONFLICT DO NOTHING;
