-- =============================================================================
-- ISKRA v4.4 — Seed Inicial de Geometrias Territoriais Licenciadas (PostGIS 4326)
-- e Ativação Progressiva de Mapa Municipal (`city_maps`).
-- Fonte base: IBGE — Malha Territorial & Censo Demográfico 2022 (Domínio Público / CC-BY).
-- Nota: envelopes simplificados iniciais para validação operacional; malha detalhada
-- completa de SP_bairros_CD2022.zip será importada em carga dedicada na Fase 3.
-- =============================================================================

INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'sao-paulo', 'São Paulo', '/maps/sp-sao-paulo.svg', true)
ON CONFLICT (state_code, city_slug) DO UPDATE SET
  map_active = EXCLUDED.map_active,
  svg_asset_path = EXCLUDED.svg_asset_path;

-- Bairros iniciais de São Paulo (resolução nível neighborhood)
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT
  'neighborhood', 'SP', 'sao-paulo', n.id,
  extensions.ST_Multi(extensions.ST_GeomFromText(v.wkt, 4326)),
  'IBGE Malha Setorial CD2022 (Simplificada)',
  'IBGE Dados Abertos',
  true
FROM (
  VALUES
    ('centro', 'POLYGON((-46.652 -23.562, -46.625 -23.562, -46.625 -23.535, -46.652 -23.535, -46.652 -23.562))'),
    ('vila-madalena', 'POLYGON((-46.705 -23.564, -46.680 -23.564, -46.680 -23.542, -46.705 -23.542, -46.705 -23.564))'),
    ('pinheiros', 'POLYGON((-46.710 -23.580, -46.675 -23.580, -46.675 -23.564, -46.710 -23.564, -46.710 -23.580))'),
    ('barra-funda', 'POLYGON((-46.680 -23.536, -46.652 -23.536, -46.652 -23.515, -46.680 -23.515, -46.680 -23.536))')
) AS v(nb_slug, wkt)
JOIN public.neighborhoods AS n
  ON n.state_code = 'SP' AND n.city_slug = 'sao-paulo' AND n.slug = v.nb_slug
WHERE NOT EXISTS (
  SELECT 1 FROM public.territory_boundaries tb
  WHERE tb.territory_type = 'neighborhood' AND tb.neighborhood_id = n.id
);

-- Envelopes estaduais iniciais (resolução nível state quando fora de bairros cadastrados)
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT
  'state', v.uf, NULL, NULL,
  extensions.ST_Multi(extensions.ST_GeomFromText(v.wkt, 4326)),
  'IBGE Malha UF 2022 (Envelope Inicial)',
  'IBGE Dados Abertos',
  true
FROM (
  VALUES
    ('SP', 'POLYGON((-53.11 -25.31, -44.16 -25.31, -44.16 -19.78, -53.11 -19.78, -53.11 -25.31))'),
    ('RJ', 'POLYGON((-44.89 -23.37, -40.96 -23.37, -40.96 -20.76, -44.89 -20.76, -44.89 -23.37))'),
    ('MG', 'POLYGON((-51.05 -22.92, -39.86 -22.92, -39.86 -14.23, -51.05 -14.23, -51.05 -22.92))'),
    ('BA', 'POLYGON((-46.62 -18.35, -37.34 -18.35, -37.34 -8.53, -46.62 -8.53, -46.62 -18.35))'),
    ('PE', 'POLYGON((-41.36 -9.49, -34.81 -9.49, -34.81 -7.15, -41.36 -7.15, -41.36 -9.49))')
) AS v(uf, wkt)
WHERE NOT EXISTS (
  SELECT 1 FROM public.territory_boundaries tb
  WHERE tb.territory_type = 'state' AND tb.state_code = v.uf
);
