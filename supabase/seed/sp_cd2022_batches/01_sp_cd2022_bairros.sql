-- =============================================================================
-- ISKRA v4.4 — Bairros IBGE CD2022 (SP) · Lote 01
-- Pré-requisito: migration 202612200004_iskra_v4_territory_boundaries_uniqueness.sql
-- Idempotente (ON CONFLICT) · PostGIS qualificado em `extensions` · EPSG:4326
-- =============================================================================

BEGIN;
-- Município: Anhembi (3502309) — 13 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'anhembi', 'Anhembi', '/maps/sp-anhembi.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Anhembi', 'anhembi', 'Altos de Anhembi', 'altos-de-anhembi', 'sp-anhembi-altos-de-anhembi', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'anhembi', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.14059 -22.7949,-48.141 -22.79204,-48.13706 -22.79074,-48.13333 -22.79017,-48.13293 -22.79011,-48.13802 -22.79823,-48.14005 -22.79779,-48.14013 -22.79695,-48.14079 -22.79606,-48.14059 -22.7949)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'anhembi' AND n.slug = 'altos-de-anhembi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Anhembi', 'anhembi', 'Centro', 'centro', 'sp-anhembi-centro', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'anhembi', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.12789 -22.79243,-48.13128 -22.79259,-48.12972 -22.78984,-48.13293 -22.79011,-48.12865 -22.78635,-48.12825 -22.78693,-48.12933 -22.78715,-48.12931 -22.78811,-48.12502 -22.78832,-48.12488 -22.78957,-48.12217 -22.79005,-48.12793 -22.79529,-48.12789 -22.79243)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'anhembi' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Anhembi', 'anhembi', 'Centro (Pirambóia)', 'centro-piramboia', 'sp-anhembi-centro-piramboia', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'anhembi', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.1594 -22.92902,-48.1597 -22.92952,-48.15924 -22.93166,-48.15801 -22.93291,-48.16166 -22.93843,-48.16349 -22.93643,-48.16412 -22.93491,-48.16411 -22.93367,-48.16348 -22.93303,-48.16288 -22.93178,-48.16284 -22.93061,-48.16158 -22.93004,-48.16144 -22.92924,-48.16084 -22.92906,-48.16097 -22.92862,-48.1594 -22.92902)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'anhembi' AND n.slug = 'centro-piramboia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Anhembi', 'anhembi', 'Distrito Industrial', 'distrito-industrial', 'sp-anhembi-distrito-industrial', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'anhembi', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.12259 -22.78181,-48.124 -22.78264,-48.12286 -22.78116,-48.12289 -22.77979,-48.12392 -22.77894,-48.12454 -22.77502,-48.12621 -22.77663,-48.12762 -22.77555,-48.12286 -22.77194,-48.12234 -22.77251,-48.12184 -22.7744,-48.12193 -22.77993,-48.12259 -22.78181)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'anhembi' AND n.slug = 'distrito-industrial'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Anhembi', 'anhembi', 'Jardim Bandeirantes', 'jardim-bandeirantes', 'sp-anhembi-jardim-bandeirantes', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'anhembi', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.12496 -22.78816,-48.12931 -22.78811,-48.12933 -22.78715,-48.12825 -22.78693,-48.12865 -22.78635,-48.13137 -22.78843,-48.1316 -22.78824,-48.13108 -22.7878,-48.13109 -22.78678,-48.13193 -22.78645,-48.1357 -22.78301,-48.13585 -22.7825,-48.13341 -22.78146,-48.124 -22.78264,-48.12419 -22.78381,-48.12375 -22.78393,-48.1235 -22.78459,-48.1232 -22.78943,-48.12215 -22.78998,-48.12488 -22.78957,-48.12496 -22.78816)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'anhembi' AND n.slug = 'jardim-bandeirantes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Anhembi', 'anhembi', 'Jardim Cruzeiro', 'jardim-cruzeiro', 'sp-anhembi-jardim-cruzeiro', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'anhembi', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.13137 -22.78843,-48.13293 -22.79011,-48.13415 -22.79024,-48.13354 -22.7864,-48.13349 -22.78501,-48.13146 -22.78685,-48.13109 -22.78678,-48.13108 -22.7878,-48.1316 -22.78824,-48.13137 -22.78843)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'anhembi' AND n.slug = 'jardim-cruzeiro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Anhembi', 'anhembi', 'Jardim Nova Anhembi', 'jardim-nova-anhembi', 'sp-anhembi-jardim-nova-anhembi', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'anhembi', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.12777 -22.79463,-48.13262 -22.79422,-48.13201 -22.79259,-48.13133 -22.79259,-48.12789 -22.79243,-48.12777 -22.79463)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'anhembi' AND n.slug = 'jardim-nova-anhembi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Anhembi', 'anhembi', 'Jardim Nova Pirambóia', 'jardim-nova-piramboia', 'sp-anhembi-jardim-nova-piramboia', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'anhembi', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.16166 -22.93843,-48.16272 -22.93999,-48.16542 -22.94065,-48.16776 -22.93746,-48.16829 -22.93512,-48.16411 -22.93367,-48.1642 -22.93465,-48.16374 -22.93569,-48.16349 -22.93643,-48.16166 -22.93843)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'anhembi' AND n.slug = 'jardim-nova-piramboia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Anhembi', 'anhembi', 'Morada do Sol', 'morada-do-sol', 'sp-anhembi-morada-do-sol', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'anhembi', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.13474 -22.79012,-48.13768 -22.78858,-48.13717 -22.78747,-48.13764 -22.78728,-48.13709 -22.7862,-48.13644 -22.78627,-48.13645 -22.78686,-48.13363 -22.78697,-48.13415 -22.79024,-48.13474 -22.79012)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'anhembi' AND n.slug = 'morada-do-sol'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Anhembi', 'anhembi', 'Nossa Senhora das Graças', 'nossa-senhora-das-gracas', 'sp-anhembi-nossa-senhora-das-gracas', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'anhembi', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.15913 -22.92853,-48.15758 -22.92683,-48.15333 -22.93162,-48.15671 -22.93241,-48.15801 -22.93291,-48.15924 -22.93166,-48.1597 -22.92952,-48.15913 -22.92853)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'anhembi' AND n.slug = 'nossa-senhora-das-gracas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Anhembi', 'anhembi', 'Nossa Senhora dos Navegantes', 'nossa-senhora-dos-navegantes', 'sp-anhembi-nossa-senhora-dos-navegantes', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'anhembi', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.13349 -22.78501,-48.13363 -22.78697,-48.13645 -22.78686,-48.13644 -22.78627,-48.13677 -22.78621,-48.13675 -22.78271,-48.13585 -22.7825,-48.1357 -22.78301,-48.13349 -22.78501)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'anhembi' AND n.slug = 'nossa-senhora-dos-navegantes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Anhembi', 'anhembi', 'Recanto da Figueira', 'recanto-da-figueira', 'sp-anhembi-recanto-da-figueira', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'anhembi', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.13237 -22.79423,-48.12777 -22.79463,-48.12824 -22.79621,-48.12845 -22.7968,-48.13802 -22.79823,-48.13537 -22.79394,-48.13237 -22.79423)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'anhembi' AND n.slug = 'recanto-da-figueira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Anhembi', 'anhembi', 'Vila São José', 'vila-sao-jose', 'sp-anhembi-vila-sao-jose', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'anhembi', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.13128 -22.79259,-48.13201 -22.79259,-48.13262 -22.79422,-48.13537 -22.79394,-48.13293 -22.79011,-48.12972 -22.78984,-48.13128 -22.79259)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'anhembi' AND n.slug = 'vila-sao-jose'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Artur Nogueira (3503802) — 13 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'artur-nogueira', 'Artur Nogueira', '/maps/sp-artur-nogueira.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Artur Nogueira', 'artur-nogueira', 'Cinco', 'cinco', 'sp-artur-nogueira-cinco', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'artur-nogueira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.16471 -22.54762,-47.16842 -22.54729,-47.17054 -22.54482,-47.17087 -22.54496,-47.17217 -22.54125,-47.17097 -22.53997,-47.17204 -22.53512,-47.17156 -22.53141,-47.16822 -22.52892,-47.16586 -22.53314,-47.16786 -22.53396,-47.16696 -22.5357,-47.16505 -22.53435,-47.16354 -22.5369,-47.16695 -22.53833,-47.16251 -22.54781,-47.16471 -22.54762)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'artur-nogueira' AND n.slug = 'cinco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Artur Nogueira', 'artur-nogueira', 'Dez', 'dez', 'sp-artur-nogueira-dez', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'artur-nogueira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.15877 -22.59452,-47.17271 -22.5835,-47.17201 -22.58286,-47.17104 -22.58371,-47.16592 -22.57871,-47.15976 -22.58401,-47.15806 -22.58485,-47.15651 -22.58496,-47.15654 -22.58553,-47.14846 -22.5872,-47.15306 -22.59201,-47.15249 -22.59256,-47.15606 -22.59661,-47.15877 -22.59452)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'artur-nogueira' AND n.slug = 'dez'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Artur Nogueira', 'artur-nogueira', 'Dois', 'dois', 'sp-artur-nogueira-dois', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'artur-nogueira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.16319 -22.55909,-47.16299 -22.56551,-47.16758 -22.57023,-47.17172 -22.56674,-47.1734 -22.56795,-47.1729 -22.56386,-47.16976 -22.56215,-47.16909 -22.56116,-47.16877 -22.56133,-47.1667 -22.5581,-47.16669 -22.55685,-47.16341 -22.55447,-47.16247 -22.55641,-47.16319 -22.55909)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'artur-nogueira' AND n.slug = 'dois'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Artur Nogueira', 'artur-nogueira', 'Doze', 'doze', 'sp-artur-nogueira-doze', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'artur-nogueira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.18428 -22.58244,-47.18569 -22.58007,-47.18439 -22.57801,-47.18485 -22.5766,-47.17833 -22.57487,-47.17938 -22.57583,-47.17755 -22.57728,-47.18116 -22.58465,-47.18565 -22.58462,-47.18603 -22.58328,-47.18428 -22.58244)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'artur-nogueira' AND n.slug = 'doze'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Artur Nogueira', 'artur-nogueira', 'Nove', 'nove', 'sp-artur-nogueira-nove', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'artur-nogueira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.15589 -22.57735,-47.1537 -22.57485,-47.15424 -22.57283,-47.15386 -22.57271,-47.14644 -22.57127,-47.14599 -22.57466,-47.14588 -22.57527,-47.14996 -22.57706,-47.15061 -22.57817,-47.1494 -22.57906,-47.15048 -22.58043,-47.15174 -22.57954,-47.15624 -22.58504,-47.15806 -22.58485,-47.15973 -22.58398,-47.15868 -22.5811,-47.15589 -22.57735)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'artur-nogueira' AND n.slug = 'nove'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Artur Nogueira', 'artur-nogueira', 'Oito', 'oito', 'sp-artur-nogueira-oito', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'artur-nogueira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.16041 -22.57431,-47.15424 -22.57283,-47.15368 -22.57474,-47.15402 -22.57495,-47.15868 -22.5811,-47.15976 -22.58401,-47.16458 -22.57986,-47.16381 -22.5792,-47.16239 -22.5748,-47.16041 -22.57431)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'artur-nogueira' AND n.slug = 'oito'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Artur Nogueira', 'artur-nogueira', 'Onze', 'onze', 'sp-artur-nogueira-onze', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'artur-nogueira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.17198 -22.57819,-47.16851 -22.58129,-47.17104 -22.58371,-47.17201 -22.58286,-47.17271 -22.5835,-47.17178 -22.58449,-47.17744 -22.59027,-47.17811 -22.58979,-47.18147 -22.59166,-47.18417 -22.59057,-47.17614 -22.57475,-47.17198 -22.57819)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'artur-nogueira' AND n.slug = 'onze'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Artur Nogueira', 'artur-nogueira', 'Quatro', 'quatro', 'sp-artur-nogueira-quatro', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'artur-nogueira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.1661 -22.54962,-47.16384 -22.55324,-47.16419 -22.55363,-47.16341 -22.55447,-47.16706 -22.55711,-47.16867 -22.55476,-47.17123 -22.5518,-47.17087 -22.54496,-47.17054 -22.54482,-47.1661 -22.54962)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'artur-nogueira' AND n.slug = 'quatro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Artur Nogueira', 'artur-nogueira', 'Seis', 'seis', 'sp-artur-nogueira-seis', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'artur-nogueira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.15591 -22.55564,-47.15412 -22.55693,-47.14938 -22.55636,-47.14868 -22.5608,-47.14876 -22.56188,-47.14971 -22.56286,-47.14989 -22.56396,-47.153 -22.56302,-47.15347 -22.56345,-47.15492 -22.56199,-47.1559 -22.56247,-47.15642 -22.56158,-47.15708 -22.56227,-47.15676 -22.56253,-47.15794 -22.56379,-47.15916 -22.56243,-47.16299 -22.56551,-47.16319 -22.55909,-47.16247 -22.55641,-47.16275 -22.55635,-47.16295 -22.55507,-47.16419 -22.55363,-47.1638 -22.55341,-47.16184 -22.54843,-47.16044 -22.55432,-47.15952 -22.55333,-47.15727 -22.55477,-47.15719 -22.55434,-47.15239 -22.5513,-47.15248 -22.55069,-47.14791 -22.54781,-47.14661 -22.54899,-47.14558 -22.54926,-47.15591 -22.55564)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'artur-nogueira' AND n.slug = 'seis'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Artur Nogueira', 'artur-nogueira', 'Sete', 'sete', 'sp-artur-nogueira-sete', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'artur-nogueira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.15627 -22.56923,-47.15264 -22.5716,-47.15052 -22.56497,-47.14773 -22.56474,-47.14584 -22.56892,-47.14664 -22.57141,-47.14911 -22.5716,-47.16102 -22.57445,-47.16228 -22.57473,-47.16758 -22.57023,-47.16271 -22.56524,-47.15916 -22.56243,-47.15794 -22.56379,-47.15676 -22.56253,-47.15708 -22.56227,-47.15642 -22.56158,-47.1559 -22.56247,-47.15492 -22.56199,-47.15223 -22.56454,-47.15644 -22.56897,-47.15627 -22.56923)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'artur-nogueira' AND n.slug = 'sete'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Artur Nogueira', 'artur-nogueira', 'Três', 'tres', 'sp-artur-nogueira-tres', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'artur-nogueira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.17207 -22.55726,-47.17134 -22.55127,-47.17107 -22.55217,-47.17001 -22.55357,-47.16901 -22.5542,-47.16746 -22.55665,-47.16706 -22.55711,-47.16669 -22.55685,-47.16671 -22.55747,-47.1667 -22.5581,-47.16877 -22.56133,-47.16909 -22.56116,-47.17083 -22.563,-47.1729 -22.56386,-47.17207 -22.55726)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'artur-nogueira' AND n.slug = 'tres'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Artur Nogueira', 'artur-nogueira', 'Treze', 'treze', 'sp-artur-nogueira-treze', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'artur-nogueira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.17351 -22.59028,-47.17501 -22.59212,-47.17744 -22.59027,-47.17178 -22.58449,-47.16848 -22.58674,-47.15913 -22.59424,-47.16291 -22.59843,-47.17351 -22.59028)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'artur-nogueira' AND n.slug = 'treze'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Artur Nogueira', 'artur-nogueira', 'Um', 'um', 'sp-artur-nogueira-um', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'artur-nogueira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.16239 -22.5748,-47.16381 -22.5792,-47.16458 -22.57986,-47.16592 -22.57871,-47.16851 -22.58129,-47.17614 -22.57475,-47.17393 -22.5703,-47.1734 -22.56795,-47.17172 -22.56674,-47.16239 -22.5748)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'artur-nogueira' AND n.slug = 'um'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Atibaia (3504107) — 42 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'atibaia', 'Atibaia', '/maps/sp-atibaia.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Água Espraiada', 'agua-espraiada', 'sp-atibaia-agua-espraiada', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56719 -23.23517,-46.56825 -23.23373,-46.57267 -23.23327,-46.57388 -23.23272,-46.57639 -23.23264,-46.57625 -23.23122,-46.57474 -23.23134,-46.57499 -23.23042,-46.57375 -23.23054,-46.5729 -23.22993,-46.57272 -23.22913,-46.57346 -23.22881,-46.57347 -23.22784,-46.57233 -23.22759,-46.57269 -23.22414,-46.57325 -23.22418,-46.57313 -23.22526,-46.5752 -23.2258,-46.57458 -23.22345,-46.57586 -23.22307,-46.57576 -23.22284,-46.57495 -23.2226,-46.57485 -23.22185,-46.57293 -23.22134,-46.57198 -23.22233,-46.57115 -23.22169,-46.57053 -23.22174,-46.5703 -23.22325,-46.56966 -23.22333,-46.56815 -23.22199,-46.56801 -23.22124,-46.56615 -23.22056,-46.56579 -23.21928,-46.56404 -23.21786,-46.56277 -23.21791,-46.56005 -23.21935,-46.55961 -23.21913,-46.55963 -23.21832,-46.5586 -23.21694,-46.55795 -23.21834,-46.55722 -23.21826,-46.55591 -23.218,-46.55417 -23.21904,-46.55376 -23.21896,-46.55344 -23.2201,-46.5518 -23.22273,-46.55116 -23.22177,-46.55078 -23.22197,-46.54984 -23.22281,-46.54926 -23.22499,-46.54868 -23.22454,-46.54739 -23.22469,-46.54727 -23.22642,-46.54487 -23.22746,-46.54582 -23.22819,-46.54578 -23.22984,-46.54671 -23.23138,-46.54588 -23.23226,-46.54597 -23.23291,-46.54494 -23.2325,-46.54466 -23.23277,-46.54219 -23.2308,-46.54078 -23.23211,-46.54357 -23.23371,-46.54384 -23.23446,-46.54363 -23.23612,-46.54661 -23.23612,-46.54661 -23.23399,-46.55033 -23.23293,-46.55134 -23.23224,-46.55197 -23.235,-46.55161 -23.23842,-46.55021 -23.23835,-46.54782 -23.23905,-46.54572 -23.24033,-46.54148 -23.24017,-46.54459 -23.24119,-46.54679 -23.24131,-46.5515 -23.23934,-46.55227 -23.23697,-46.55351 -23.23625,-46.55896 -23.23521,-46.5636 -23.23655,-46.56486 -23.23602,-46.56654 -23.23598,-46.56719 -23.23517)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'agua-espraiada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Alvinópolis', 'alvinopolis', 'sp-atibaia-alvinopolis', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5611 -23.13005,-46.56114 -23.13117,-46.5638 -23.1349,-46.56359 -23.13587,-46.56648 -23.13982,-46.5662 -23.14045,-46.56648 -23.14098,-46.56828 -23.14249,-46.56783 -23.14345,-46.56809 -23.14492,-46.56639 -23.14521,-46.56541 -23.14489,-46.56705 -23.1471,-46.56815 -23.14648,-46.5713 -23.1458,-46.57321 -23.14472,-46.575 -23.14483,-46.57644 -23.13207,-46.57763 -23.13214,-46.57768 -23.13134,-46.57711 -23.13044,-46.57781 -23.1264,-46.57738 -23.12524,-46.57789 -23.12513,-46.57771 -23.12124,-46.57848 -23.12038,-46.57803 -23.11956,-46.57705 -23.11716,-46.57861 -23.11405,-46.57805 -23.11386,-46.57831 -23.11308,-46.57716 -23.11294,-46.57718 -23.11122,-46.57575 -23.11034,-46.57465 -23.11078,-46.57263 -23.11052,-46.57162 -23.10866,-46.57088 -23.10883,-46.57039 -23.10829,-46.56752 -23.10836,-46.56596 -23.10909,-46.56517 -23.10881,-46.56433 -23.11176,-46.56248 -23.11559,-46.56148 -23.11667,-46.55969 -23.11755,-46.56117 -23.12266,-46.5611 -23.13005)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'alvinopolis'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Arrozal', 'arrozal', 'sp-atibaia-arrozal', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.65094 -23.09225,-46.65035 -23.09356,-46.65118 -23.09673,-46.64842 -23.09791,-46.64776 -23.09862,-46.64807 -23.10148,-46.64861 -23.10299,-46.64974 -23.10398,-46.6508 -23.10669,-46.65176 -23.1073,-46.65451 -23.1063,-46.65608 -23.10763,-46.65717 -23.10962,-46.65905 -23.11091,-46.66032 -23.11266,-46.66045 -23.11486,-46.66521 -23.11794,-46.6655 -23.11869,-46.66664 -23.11971,-46.66707 -23.11886,-46.66802 -23.11871,-46.66961 -23.1174,-46.67024 -23.11633,-46.6719 -23.11592,-46.67381 -23.11464,-46.67467 -23.1117,-46.67663 -23.10971,-46.67788 -23.10783,-46.67873 -23.10465,-46.67827 -23.10299,-46.67696 -23.10094,-46.67722 -23.09869,-46.67658 -23.09791,-46.67551 -23.09758,-46.67497 -23.09663,-46.67405 -23.09742,-46.67232 -23.09583,-46.66931 -23.09557,-46.66646 -23.09433,-46.66505 -23.09251,-46.66456 -23.08851,-46.66361 -23.08807,-46.66178 -23.08821,-46.66019 -23.08707,-46.66055 -23.08906,-46.66 -23.0898,-46.6565 -23.0921,-46.6526 -23.09274,-46.65094 -23.09225)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'arrozal'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Boa Vista', 'boa-vista', 'sp-atibaia-boa-vista', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53584 -23.09814,-46.53642 -23.098,-46.53774 -23.09922,-46.53867 -23.09871,-46.54004 -23.09947,-46.54459 -23.09845,-46.55117 -23.09884,-46.55099 -23.09829,-46.54455 -23.09363,-46.5419 -23.09333,-46.5391 -23.09217,-46.53893 -23.09036,-46.5378 -23.08865,-46.53814 -23.08727,-46.53759 -23.08494,-46.5351 -23.08151,-46.53497 -23.08019,-46.53611 -23.0784,-46.53568 -23.07727,-46.5365 -23.07553,-46.53753 -23.07435,-46.53968 -23.07403,-46.54076 -23.07305,-46.54149 -23.07145,-46.54183 -23.06912,-46.54355 -23.06706,-46.54458 -23.06471,-46.54316 -23.06163,-46.54286 -23.05877,-46.54223 -23.05813,-46.54165 -23.05789,-46.5394 -23.05892,-46.5358 -23.05949,-46.53378 -23.05879,-46.53293 -23.05795,-46.53263 -23.05536,-46.53314 -23.05212,-46.53549 -23.04875,-46.53628 -23.04676,-46.53732 -23.04569,-46.53763 -23.04437,-46.53659 -23.04336,-46.53625 -23.04203,-46.53558 -23.04132,-46.53494 -23.03805,-46.53362 -23.03664,-46.53075 -23.03614,-46.52988 -23.03542,-46.52957 -23.03456,-46.52751 -23.03345,-46.52681 -23.03365,-46.525 -23.03317,-46.52039 -23.02853,-46.51851 -23.02856,-46.51628 -23.02793,-46.51411 -23.02857,-46.50895 -23.02814,-46.50734 -23.02785,-46.50658 -23.02665,-46.50365 -23.02617,-46.50277 -23.02637,-46.50096 -23.02789,-46.49828 -23.02714,-46.49759 -23.02725,-46.49713 -23.0282,-46.49712 -23.03031,-46.49648 -23.03112,-46.49493 -23.0295,-46.49352 -23.02937,-46.49131 -23.03161,-46.4891 -23.03029,-46.48801 -23.02865,-46.48463 -23.02849,-46.48208 -23.02986,-46.4803 -23.03131,-46.47851 -23.03459,-46.47529 -23.03744,-46.47186 -23.04408,-46.46981 -23.04567,-46.46741 -23.04857,-46.46652 -23.05057,-46.46518 -23.05171,-46.46524 -23.0522,-46.46637 -23.05329,-46.46893 -23.05366,-46.47064 -23.0547,-46.47074 -23.05548,-46.47005 -23.05736,-46.47252 -23.05838,-46.47478 -23.06004,-46.47469 -23.06332,-46.47699 -23.0641,-46.47803 -23.0643,-46.47913 -23.06315,-46.48047 -23.0627,-46.4805 -23.06117,-46.48237 -23.05934,-46.48308 -23.05604,-46.48467 -23.05614,-46.48653 -23.05506,-46.48756 -23.0558,-46.4873 -23.05703,-46.48792 -23.05828,-46.48997 -23.05913,-46.48862 -23.06081,-46.48869 -23.06289,-46.48705 -23.06373,-46.48591 -23.06547,-46.48581 -23.06649,-46.48664 -23.06659,-46.48666 -23.06717,-46.48588 -23.06799,-46.48263 -23.06847,-46.48077 -23.06999,-46.48009 -23.06992,-46.47798 -23.07084,-46.47485 -23.07056,-46.47383 -23.07078,-46.4736 -23.0714,-46.47224 -23.07135,-46.47208 -23.07229,-46.47277 -23.07333,-46.47886 -23.07469,-46.48148 -23.07677,-46.48278 -23.07585,-46.48368 -23.07706,-46.48548 -23.07725,-46.48591 -23.07872,-46.48638 -23.07914,-46.49151 -23.07901,-46.49447 -23.07972,-46.49795 -23.08169,-46.50194 -23.08299,-46.50546 -23.08519,-46.50997 -23.08647,-46.51205 -23.08144,-46.51306 -23.08163,-46.51359 -23.08103,-46.51411 -23.08127,-46.515 -23.08075,-46.51729 -23.08286,-46.51744 -23.08408,-46.51899 -23.08584,-46.51971 -23.09108,-46.52115 -23.09322,-46.52183 -23.09623,-46.52341 -23.09788,-46.52407 -23.09805,-46.52498 -23.09744,-46.52553 -23.09834,-46.52578 -23.09716,-46.52726 -23.0982,-46.5269 -23.10022,-46.52765 -23.10015,-46.52836 -23.09928,-46.53005 -23.10029,-46.53112 -23.09988,-46.5317 -23.10059,-46.53263 -23.10002,-46.53365 -23.10098,-46.53399 -23.10076,-46.53379 -23.0996,-46.53423 -23.09927,-46.53657 -23.09906,-46.53584 -23.09814)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'boa-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Boa Vista dos Gomes', 'boa-vista-dos-gomes', 'sp-atibaia-boa-vista-dos-gomes', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.66455 -23.22435,-46.66738 -23.22502,-46.66834 -23.22486,-46.66886 -23.22569,-46.6689 -23.22915,-46.6685 -23.23128,-46.66747 -23.23334,-46.66719 -23.2372,-46.66738 -23.23844,-46.66824 -23.23991,-46.66825 -23.24079,-46.6678 -23.24139,-46.66795 -23.24212,-46.66989 -23.24298,-46.67162 -23.24444,-46.67397 -23.24454,-46.67505 -23.24495,-46.67551 -23.24639,-46.6749 -23.24879,-46.67696 -23.25087,-46.67737 -23.25199,-46.67877 -23.25357,-46.67915 -23.2557,-46.68193 -23.25714,-46.68516 -23.25728,-46.68564 -23.25846,-46.68657 -23.25896,-46.68989 -23.25722,-46.69094 -23.25704,-46.6925 -23.25866,-46.69393 -23.25929,-46.69574 -23.25722,-46.6988 -23.25694,-46.69895 -23.25603,-46.69718 -23.25497,-46.69794 -23.2536,-46.70211 -23.25181,-46.70298 -23.25167,-46.70406 -23.25212,-46.70332 -23.25013,-46.70351 -23.24872,-46.70256 -23.2465,-46.70282 -23.24546,-46.70421 -23.24361,-46.70361 -23.24056,-46.70425 -23.237,-46.70498 -23.23609,-46.70633 -23.23573,-46.70862 -23.23332,-46.7106 -23.23294,-46.71309 -23.23088,-46.71365 -23.22776,-46.71461 -23.22719,-46.71364 -23.2246,-46.71178 -23.22432,-46.71023 -23.22281,-46.70908 -23.22316,-46.70784 -23.22464,-46.7071 -23.22278,-46.70799 -23.22084,-46.70276 -23.22193,-46.70187 -23.2218,-46.70069 -23.22089,-46.70101 -23.21971,-46.70064 -23.21951,-46.69982 -23.22028,-46.69866 -23.22067,-46.69771 -23.2217,-46.69733 -23.22397,-46.69225 -23.22792,-46.6914 -23.22936,-46.6909 -23.23124,-46.69091 -23.23413,-46.69187 -23.2365,-46.69321 -23.23671,-46.69561 -23.2351,-46.6959 -23.23594,-46.69568 -23.23671,-46.69769 -23.23711,-46.69756 -23.23752,-46.69566 -23.23857,-46.69488 -23.24025,-46.69438 -23.24032,-46.69011 -23.2441,-46.6888 -23.24398,-46.68758 -23.24288,-46.68708 -23.24146,-46.68546 -23.2391,-46.68354 -23.23819,-46.68302 -23.23631,-46.68162 -23.23545,-46.68136 -23.23426,-46.67994 -23.23312,-46.67772 -23.23206,-46.67729 -23.23108,-46.67776 -23.22923,-46.67549 -23.22671,-46.67389 -23.22553,-46.67323 -23.22413,-46.67153 -23.22351,-46.67078 -23.22282,-46.67076 -23.22124,-46.6701 -23.22019,-46.6689 -23.21944,-46.66687 -23.22353,-46.66586 -23.22419,-46.66455 -23.22435)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'boa-vista-dos-gomes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Brotas', 'brotas', 'sp-atibaia-brotas', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.58134 -23.148,-46.5827 -23.14956,-46.59043 -23.15039,-46.58991 -23.14724,-46.59081 -23.14836,-46.59189 -23.14889,-46.59524 -23.14879,-46.59972 -23.15195,-46.60181 -23.15142,-46.60393 -23.14953,-46.60418 -23.14905,-46.60326 -23.1474,-46.60361 -23.13746,-46.60007 -23.13122,-46.5997 -23.12852,-46.59684 -23.12663,-46.59678 -23.1279,-46.59674 -23.12933,-46.59545 -23.13148,-46.59387 -23.13238,-46.59313 -23.1318,-46.59149 -23.13138,-46.59033 -23.13276,-46.58766 -23.13425,-46.58808 -23.13533,-46.58703 -23.13443,-46.58271 -23.13399,-46.5831 -23.13305,-46.58109 -23.13237,-46.57644 -23.13207,-46.57513 -23.14358,-46.57671 -23.14388,-46.57663 -23.14451,-46.57743 -23.14589,-46.57853 -23.1462,-46.58134 -23.148)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'brotas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Cachoeira', 'cachoeira', 'sp-atibaia-cachoeira', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.47277 -23.07333,-46.47208 -23.07229,-46.47224 -23.07135,-46.4736 -23.0714,-46.47383 -23.07078,-46.47485 -23.07056,-46.47798 -23.07084,-46.48009 -23.06992,-46.48077 -23.06999,-46.48263 -23.06847,-46.48588 -23.06799,-46.48666 -23.06717,-46.48664 -23.06659,-46.48581 -23.06649,-46.48591 -23.06547,-46.48705 -23.06373,-46.48869 -23.06289,-46.48862 -23.06081,-46.48997 -23.05913,-46.48792 -23.05828,-46.4873 -23.05703,-46.48747 -23.05561,-46.48653 -23.05506,-46.48467 -23.05614,-46.48308 -23.05604,-46.48237 -23.05934,-46.4805 -23.06117,-46.48047 -23.0627,-46.47913 -23.06315,-46.47803 -23.0643,-46.47469 -23.06332,-46.47478 -23.06004,-46.47252 -23.05838,-46.47005 -23.05736,-46.47074 -23.05548,-46.47064 -23.0547,-46.46893 -23.05366,-46.46637 -23.05329,-46.46524 -23.0522,-46.46518 -23.05171,-46.46174 -23.05104,-46.45956 -23.05163,-46.4608 -23.04998,-46.46024 -23.04722,-46.45965 -23.04638,-46.45718 -23.045,-46.45636 -23.04682,-46.45438 -23.04829,-46.45318 -23.04896,-46.45118 -23.04886,-46.45052 -23.04922,-46.45066 -23.05105,-46.45368 -23.05662,-46.45392 -23.05907,-46.45465 -23.06042,-46.45473 -23.06244,-46.45715 -23.06549,-46.458 -23.06584,-46.4581 -23.06731,-46.45941 -23.06985,-46.46037 -23.0743,-46.46145 -23.07562,-46.46122 -23.07631,-46.46177 -23.07923,-46.46431 -23.08217,-46.46424 -23.08426,-46.46549 -23.08624,-46.46524 -23.08928,-46.46719 -23.09577,-46.46687 -23.09663,-46.47112 -23.09903,-46.47217 -23.10093,-46.47394 -23.1021,-46.47605 -23.10573,-46.47709 -23.10628,-46.47911 -23.10628,-46.48126 -23.10767,-46.48453 -23.10666,-46.48462 -23.10457,-46.48847 -23.10466,-46.48886 -23.10623,-46.48945 -23.10604,-46.48985 -23.1074,-46.49053 -23.10778,-46.49155 -23.10769,-46.49204 -23.10822,-46.49269 -23.10777,-46.49355 -23.10826,-46.49293 -23.10626,-46.49301 -23.10475,-46.49365 -23.10467,-46.49198 -23.10386,-46.4913 -23.1031,-46.48922 -23.10222,-46.4881 -23.10098,-46.48724 -23.10228,-46.48522 -23.10131,-46.48382 -23.10015,-46.48279 -23.09995,-46.4829 -23.09947,-46.48336 -23.09871,-46.48422 -23.09828,-46.48699 -23.09843,-46.48808 -23.09797,-46.48992 -23.09464,-46.4907 -23.09454,-46.49281 -23.09536,-46.49388 -23.09477,-46.49668 -23.09434,-46.49752 -23.09498,-46.49793 -23.09608,-46.49645 -23.09664,-46.49603 -23.09729,-46.49552 -23.0987,-46.49638 -23.10087,-46.49558 -23.10128,-46.49557 -23.10199,-46.49636 -23.10217,-46.49603 -23.10148,-46.49675 -23.10163,-46.49737 -23.10127,-46.49889 -23.10121,-46.49939 -23.10162,-46.49925 -23.10058,-46.50011 -23.10114,-46.50042 -23.10089,-46.49988 -23.09966,-46.50068 -23.09978,-46.50086 -23.10107,-46.50155 -23.09986,-46.50038 -23.09886,-46.50003 -23.09663,-46.49837 -23.09682,-46.4983 -23.09648,-46.4996 -23.09595,-46.49995 -23.09536,-46.5058 -23.09412,-46.50644 -23.09453,-46.50634 -23.09652,-46.50587 -23.09739,-46.50638 -23.09819,-46.50585 -23.09815,-46.50519 -23.09667,-46.50476 -23.09809,-46.50602 -23.09879,-46.50657 -23.09956,-46.507 -23.09922,-46.50703 -23.09833,-46.50775 -23.0988,-46.50797 -23.10029,-46.50725 -23.10159,-46.50742 -23.10186,-46.50887 -23.10178,-46.50986 -23.10043,-46.51028 -23.10189,-46.51222 -23.09959,-46.51258 -23.10006,-46.51235 -23.10103,-46.51282 -23.1009,-46.51304 -23.10003,-46.51337 -23.10022,-46.51325 -23.10099,-46.51257 -23.10168,-46.51316 -23.10216,-46.51454 -23.10201,-46.51492 -23.10098,-46.51568 -23.10158,-46.51646 -23.10165,-46.51858 -23.10135,-46.51929 -23.10077,-46.5206 -23.10092,-46.52107 -23.10032,-46.52305 -23.09932,-46.52368 -23.09805,-46.52164 -23.09586,-46.52115 -23.09322,-46.51971 -23.09108,-46.51911 -23.0861,-46.51744 -23.08408,-46.51729 -23.08286,-46.515 -23.08075,-46.51411 -23.08127,-46.51359 -23.08103,-46.51306 -23.08163,-46.51205 -23.08144,-46.50997 -23.08647,-46.50817 -23.08609,-46.50546 -23.08519,-46.50194 -23.08299,-46.49795 -23.08169,-46.49447 -23.07972,-46.49151 -23.07901,-46.48638 -23.07914,-46.48591 -23.07872,-46.48548 -23.07725,-46.48368 -23.07706,-46.48278 -23.07585,-46.48148 -23.07677,-46.47886 -23.07469,-46.47277 -23.07333)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'cachoeira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Caetetuba', 'caetetuba', 'sp-atibaia-caetetuba', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.59659 -23.10622,-46.59628 -23.10579,-46.59411 -23.1053,-46.59316 -23.10343,-46.59223 -23.10409,-46.59059 -23.10714,-46.59005 -23.10707,-46.58918 -23.1058,-46.58836 -23.1066,-46.5875 -23.10678,-46.5864 -23.10538,-46.58627 -23.10602,-46.58531 -23.10673,-46.58529 -23.10768,-46.58423 -23.10771,-46.58313 -23.10689,-46.5821 -23.1081,-46.58212 -23.1093,-46.58102 -23.10877,-46.58062 -23.10897,-46.58173 -23.11045,-46.58117 -23.11077,-46.5801 -23.11032,-46.57981 -23.11063,-46.58094 -23.11151,-46.58111 -23.11257,-46.57992 -23.11401,-46.57861 -23.11405,-46.57705 -23.11716,-46.57848 -23.12038,-46.57771 -23.12124,-46.57789 -23.12513,-46.57738 -23.12524,-46.57781 -23.1264,-46.57711 -23.13044,-46.57768 -23.13134,-46.57763 -23.13214,-46.58179 -23.13257,-46.5831 -23.13305,-46.58271 -23.13399,-46.58703 -23.13443,-46.58808 -23.13533,-46.58766 -23.13425,-46.59033 -23.13276,-46.59149 -23.13138,-46.59313 -23.1318,-46.59387 -23.13238,-46.59545 -23.13148,-46.59618 -23.13068,-46.59685 -23.12896,-46.59684 -23.12663,-46.5997 -23.12852,-46.60007 -23.13122,-46.60361 -23.13746,-46.60325 -23.14621,-46.60351 -23.14824,-46.6078 -23.15243,-46.60927 -23.15315,-46.61921 -23.15601,-46.62118 -23.15716,-46.62153 -23.15557,-46.62137 -23.15426,-46.6222 -23.15248,-46.623 -23.15191,-46.62282 -23.15105,-46.62563 -23.15021,-46.6284 -23.15082,-46.62868 -23.15155,-46.62914 -23.15261,-46.63068 -23.15196,-46.63122 -23.15207,-46.63224 -23.15247,-46.63352 -23.15382,-46.63646 -23.15475,-46.6367 -23.15732,-46.63859 -23.15904,-46.63934 -23.15929,-46.64337 -23.15646,-46.64279 -23.15488,-46.64436 -23.15157,-46.64352 -23.15106,-46.64301 -23.15006,-46.64308 -23.14894,-46.64201 -23.14778,-46.64226 -23.13893,-46.64266 -23.13673,-46.64342 -23.13555,-46.64325 -23.1342,-46.64246 -23.13304,-46.64045 -23.13158,-46.63888 -23.12972,-46.6348 -23.12733,-46.63261 -23.12676,-46.63031 -23.12519,-46.62725 -23.12463,-46.62538 -23.12366,-46.62488 -23.12239,-46.6209 -23.11928,-46.62178 -23.11731,-46.62162 -23.1126,-46.62045 -23.11082,-46.61915 -23.10977,-46.62229 -23.10977,-46.62221 -23.10836,-46.62083 -23.10615,-46.62026 -23.10726,-46.61915 -23.1066,-46.61843 -23.10709,-46.61792 -23.107,-46.61821 -23.10435,-46.61733 -23.104,-46.61649 -23.10254,-46.61538 -23.1026,-46.61456 -23.10201,-46.61345 -23.10339,-46.61307 -23.10473,-46.61184 -23.10373,-46.61087 -23.10467,-46.61022 -23.10464,-46.60908 -23.10298,-46.60849 -23.10289,-46.60822 -23.10446,-46.60761 -23.10511,-46.60464 -23.10679,-46.60322 -23.10709,-46.60311 -23.10937,-46.60018 -23.10921,-46.59922 -23.11136,-46.59868 -23.11098,-46.59899 -23.1099,-46.59857 -23.10865,-46.59687 -23.10741,-46.59659 -23.10622)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'caetetuba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Caioçara', 'caiocara', 'sp-atibaia-caiocara', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57533 -23.15958,-46.57933 -23.16832,-46.58452 -23.16864,-46.58546 -23.16831,-46.58632 -23.16727,-46.58886 -23.16677,-46.59746 -23.17182,-46.59875 -23.17333,-46.59923 -23.1747,-46.59758 -23.17609,-46.59692 -23.17737,-46.59913 -23.18258,-46.6 -23.18353,-46.60266 -23.18468,-46.60466 -23.18334,-46.60561 -23.18217,-46.60777 -23.18189,-46.61023 -23.18385,-46.61238 -23.18383,-46.60992 -23.18639,-46.60869 -23.18874,-46.60722 -23.18977,-46.60587 -23.19006,-46.60538 -23.19127,-46.60713 -23.19395,-46.60685 -23.19622,-46.60721 -23.197,-46.60835 -23.19743,-46.60817 -23.19888,-46.60882 -23.1995,-46.60956 -23.19897,-46.612 -23.1999,-46.61222 -23.20149,-46.61368 -23.20462,-46.61394 -23.2084,-46.61505 -23.20832,-46.61827 -23.20966,-46.62077 -23.20952,-46.62242 -23.21024,-46.62305 -23.21012,-46.62422 -23.20858,-46.62556 -23.20536,-46.62855 -23.20278,-46.62931 -23.20273,-46.63116 -23.20354,-46.63331 -23.20322,-46.63564 -23.20342,-46.63896 -23.2019,-46.64334 -23.2018,-46.64589 -23.20098,-46.65027 -23.19636,-46.65277 -23.19674,-46.65657 -23.19886,-46.65794 -23.19864,-46.6588 -23.19791,-46.65927 -23.19544,-46.66104 -23.19312,-46.66226 -23.19057,-46.6614 -23.18888,-46.66008 -23.18822,-46.65952 -23.18747,-46.65855 -23.18309,-46.65937 -23.17879,-46.65745 -23.17761,-46.65458 -23.17461,-46.65539 -23.17208,-46.65474 -23.17079,-46.65243 -23.17202,-46.65281 -23.17306,-46.65084 -23.17606,-46.65014 -23.1766,-46.64921 -23.17907,-46.64828 -23.17825,-46.64622 -23.17798,-46.64608 -23.17763,-46.64551 -23.1782,-46.64567 -23.17963,-46.64477 -23.18084,-46.64459 -23.18333,-46.64609 -23.18718,-46.64592 -23.18854,-46.64738 -23.1905,-46.64482 -23.19228,-46.64385 -23.19252,-46.64159 -23.19276,-46.63875 -23.19249,-46.63723 -23.19095,-46.63567 -23.19024,-46.63521 -23.1891,-46.63484 -23.18591,-46.63422 -23.18574,-46.63317 -23.18622,-46.63291 -23.1805,-46.62337 -23.18267,-46.61963 -23.17605,-46.61866 -23.17597,-46.61452 -23.17337,-46.61302 -23.17492,-46.61211 -23.17524,-46.61152 -23.17637,-46.61054 -23.17421,-46.60952 -23.17345,-46.60833 -23.17351,-46.60818 -23.17184,-46.60595 -23.17052,-46.6059 -23.16837,-46.60621 -23.16785,-46.60689 -23.1673,-46.60892 -23.16708,-46.6108 -23.16554,-46.61351 -23.16224,-46.60878 -23.15929,-46.60831 -23.15731,-46.60937 -23.15601,-46.61015 -23.1558,-46.61091 -23.15498,-46.61682 -23.15532,-46.6085 -23.15284,-46.60418 -23.14905,-46.60244 -23.15104,-46.60038 -23.15196,-46.59909 -23.15167,-46.59524 -23.14879,-46.59189 -23.14889,-46.59081 -23.14836,-46.58991 -23.14724,-46.59043 -23.15039,-46.5827 -23.14956,-46.58134 -23.148,-46.57853 -23.1462,-46.57743 -23.14589,-46.57663 -23.14451,-46.57671 -23.14388,-46.57513 -23.14358,-46.57336 -23.16142,-46.57401 -23.1613,-46.57389 -23.16032,-46.57533 -23.15958)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'caiocara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Campininha', 'campininha', 'sp-atibaia-campininha', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.64377 -23.24134,-46.64214 -23.24509,-46.64025 -23.24646,-46.63948 -23.24901,-46.6392 -23.25065,-46.63981 -23.25365,-46.63975 -23.25662,-46.64142 -23.25534,-46.64298 -23.25459,-46.64365 -23.25464,-46.64629 -23.25661,-46.64923 -23.25753,-46.65134 -23.25948,-46.65247 -23.25988,-46.65631 -23.25991,-46.66365 -23.25855,-46.66669 -23.25881,-46.66775 -23.25829,-46.66905 -23.25638,-46.67209 -23.25603,-46.67363 -23.25806,-46.67531 -23.26153,-46.67787 -23.26123,-46.68172 -23.2589,-46.68341 -23.25737,-46.68138 -23.25693,-46.67902 -23.25553,-46.67877 -23.25357,-46.67737 -23.25199,-46.67696 -23.25087,-46.6749 -23.24879,-46.67551 -23.24639,-46.67505 -23.24495,-46.67397 -23.24454,-46.67162 -23.24444,-46.66971 -23.24288,-46.66795 -23.24212,-46.6678 -23.24154,-46.66825 -23.24079,-46.66824 -23.23991,-46.66718 -23.2374,-46.66759 -23.23389,-46.66644 -23.23427,-46.66525 -23.23554,-46.66494 -23.2373,-46.66263 -23.23784,-46.66214 -23.23849,-46.66112 -23.23722,-46.66005 -23.23684,-46.65798 -23.23709,-46.65688 -23.23827,-46.65589 -23.23831,-46.65518 -23.23774,-46.65563 -23.23633,-46.65516 -23.2357,-46.65441 -23.23556,-46.65306 -23.23728,-46.65209 -23.2379,-46.65032 -23.23879,-46.64632 -23.23927,-46.64505 -23.23994,-46.64377 -23.24134)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'campininha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Campo dos Aleixos', 'campo-dos-aleixos', 'sp-atibaia-campo-dos-aleixos', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.68466 -23.07013,-46.68538 -23.06832,-46.6843 -23.06627,-46.6827 -23.06481,-46.67815 -23.06655,-46.67518 -23.06614,-46.67361 -23.06856,-46.67261 -23.06908,-46.66952 -23.06971,-46.6623 -23.07207,-46.66415 -23.07523,-46.6649 -23.07506,-46.66533 -23.07869,-46.66291 -23.07905,-46.65989 -23.081,-46.65677 -23.07755,-46.65232 -23.07958,-46.65218 -23.0801,-46.64925 -23.07567,-46.64875 -23.07585,-46.64791 -23.07696,-46.65203 -23.08142,-46.65328 -23.08118,-46.655 -23.08223,-46.65693 -23.08227,-46.65862 -23.08387,-46.65976 -23.08656,-46.66087 -23.08773,-46.66191 -23.08825,-46.66361 -23.08807,-46.66456 -23.08851,-46.66505 -23.09251,-46.66588 -23.09386,-46.66891 -23.09545,-46.67232 -23.09583,-46.67405 -23.09742,-46.67499 -23.09673,-46.67442 -23.09409,-46.67682 -23.09267,-46.67778 -23.09094,-46.67762 -23.0896,-46.67637 -23.08767,-46.67661 -23.08529,-46.67634 -23.08364,-46.67751 -23.08243,-46.6792 -23.07871,-46.68218 -23.07552,-46.68466 -23.07013)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'campo-dos-aleixos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Canedos', 'canedos', 'sp-atibaia-canedos', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45172 -23.05268,-46.45066 -23.05105,-46.45052 -23.04922,-46.45118 -23.04886,-46.45318 -23.04896,-46.45438 -23.04829,-46.45636 -23.04682,-46.45718 -23.045,-46.45295 -23.04363,-46.45135 -23.04155,-46.4513 -23.0393,-46.4498 -23.03635,-46.44989 -23.034,-46.44819 -23.03091,-46.44551 -23.0297,-46.44222 -23.03004,-46.43994 -23.03073,-46.43846 -23.03216,-46.43532 -23.03328,-46.43466 -23.03482,-46.43297 -23.0369,-46.43109 -23.04138,-46.43091 -23.04275,-46.432 -23.04512,-46.43333 -23.0508,-46.43303 -23.05164,-46.43475 -23.05716,-46.43451 -23.06016,-46.43338 -23.06184,-46.43197 -23.06682,-46.43311 -23.06999,-46.43322 -23.0736,-46.43397 -23.07512,-46.43383 -23.07676,-46.43504 -23.07821,-46.43636 -23.08077,-46.43867 -23.08326,-46.44077 -23.0866,-46.44182 -23.08896,-46.44184 -23.09011,-46.44388 -23.09176,-46.44466 -23.09307,-46.44685 -23.09219,-46.44844 -23.09271,-46.44873 -23.09397,-46.44964 -23.09388,-46.45 -23.09321,-46.45116 -23.0941,-46.45108 -23.09486,-46.45193 -23.095,-46.45177 -23.09598,-46.45214 -23.09628,-46.45289 -23.09606,-46.45484 -23.09664,-46.45531 -23.09592,-46.4562 -23.09592,-46.45694 -23.09642,-46.45765 -23.09608,-46.45814 -23.09695,-46.4596 -23.09737,-46.4597 -23.09776,-46.45916 -23.09837,-46.45982 -23.09913,-46.46195 -23.09863,-46.4623 -23.09896,-46.46372 -23.09902,-46.46352 -23.09979,-46.46402 -23.09959,-46.46413 -23.09884,-46.46497 -23.09957,-46.46556 -23.09895,-46.4662 -23.09984,-46.46663 -23.09917,-46.46759 -23.09885,-46.4679 -23.09972,-46.46731 -23.10007,-46.46782 -23.10041,-46.46757 -23.10102,-46.46841 -23.10016,-46.46985 -23.10104,-46.47123 -23.10114,-46.47115 -23.10274,-46.47171 -23.10231,-46.47189 -23.10252,-46.47063 -23.10365,-46.47195 -23.10351,-46.47193 -23.10494,-46.47265 -23.10451,-46.47326 -23.10483,-46.47325 -23.10553,-46.4739 -23.10573,-46.47384 -23.10655,-46.47447 -23.10617,-46.47476 -23.10693,-46.47535 -23.10679,-46.47514 -23.10607,-46.47605 -23.10686,-46.47556 -23.10754,-46.47667 -23.10783,-46.47676 -23.10719,-46.47739 -23.10791,-46.47837 -23.10787,-46.47924 -23.1105,-46.4798 -23.1104,-46.47944 -23.10868,-46.47999 -23.10858,-46.48036 -23.10878,-46.48075 -23.11025,-46.48112 -23.1093,-46.48237 -23.11023,-46.48214 -23.11051,-46.48315 -23.11048,-46.48348 -23.11142,-46.4825 -23.11118,-46.48234 -23.11173,-46.48358 -23.11292,-46.48483 -23.11204,-46.48549 -23.11234,-46.48629 -23.1113,-46.48766 -23.11134,-46.48349 -23.11031,-46.48126 -23.10767,-46.47934 -23.10637,-46.47709 -23.10628,-46.47631 -23.10591,-46.47394 -23.1021,-46.47217 -23.10093,-46.47112 -23.09903,-46.46687 -23.09663,-46.46719 -23.09577,-46.46524 -23.08928,-46.46549 -23.08624,-46.46424 -23.08426,-46.46431 -23.08217,-46.46177 -23.07923,-46.46122 -23.07631,-46.46145 -23.07562,-46.46037 -23.0743,-46.45941 -23.06985,-46.4581 -23.06731,-46.4581 -23.06609,-46.45715 -23.06549,-46.45473 -23.06244,-46.45465 -23.06042,-46.45392 -23.05907,-46.45368 -23.05662,-46.45172 -23.05268)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'canedos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Centro', 'centro', 'sp-atibaia-centro', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54775 -23.11998,-46.54798 -23.12087,-46.55249 -23.12041,-46.55546 -23.12121,-46.5575 -23.11979,-46.55969 -23.11755,-46.5619 -23.11633,-46.56392 -23.11259,-46.56181 -23.11141,-46.55669 -23.11072,-46.55439 -23.11093,-46.55172 -23.10979,-46.5466 -23.11038,-46.54115 -23.11047,-46.53649 -23.10982,-46.53582 -23.10993,-46.53565 -23.11152,-46.53563 -23.11553,-46.53533 -23.11559,-46.53562 -23.11869,-46.53496 -23.11996,-46.53368 -23.12048,-46.5328 -23.12309,-46.5353 -23.12363,-46.53792 -23.12321,-46.53947 -23.12164,-46.53956 -23.12433,-46.54211 -23.12529,-46.54339 -23.12306,-46.54775 -23.11998)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'dos Pires', 'dos-pires', 'sp-atibaia-dos-pires', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.61452 -23.07537,-46.61413 -23.07277,-46.61507 -23.07246,-46.61556 -23.07161,-46.61374 -23.07076,-46.61254 -23.06812,-46.6128 -23.06666,-46.61096 -23.06327,-46.6106 -23.05901,-46.60813 -23.05729,-46.60726 -23.05561,-46.60885 -23.0543,-46.60966 -23.05276,-46.61153 -23.05257,-46.61218 -23.0521,-46.61278 -23.04626,-46.61828 -23.04584,-46.61749 -23.04386,-46.61766 -23.0409,-46.61885 -23.03913,-46.61979 -23.03867,-46.61865 -23.03651,-46.61393 -23.03146,-46.61326 -23.03196,-46.61191 -23.03129,-46.61148 -23.02965,-46.60293 -23.03139,-46.59596 -23.03433,-46.59563 -23.03493,-46.59589 -23.03585,-46.59808 -23.03692,-46.59795 -23.03761,-46.59592 -23.03861,-46.59522 -23.03929,-46.59519 -23.04046,-46.59388 -23.0416,-46.59364 -23.04319,-46.5924 -23.04422,-46.59476 -23.04752,-46.5905 -23.05017,-46.59036 -23.05239,-46.58816 -23.05528,-46.58849 -23.05818,-46.58662 -23.06342,-46.58627 -23.06386,-46.58568 -23.06378,-46.58494 -23.06508,-46.58336 -23.06579,-46.5819 -23.06715,-46.5811 -23.0705,-46.57951 -23.07106,-46.57867 -23.07087,-46.57915 -23.07177,-46.57874 -23.07218,-46.58228 -23.07423,-46.58358 -23.07563,-46.58492 -23.07585,-46.58437 -23.07628,-46.5851 -23.07867,-46.58457 -23.08075,-46.58493 -23.0821,-46.5865 -23.0843,-46.5907 -23.08821,-46.59186 -23.09124,-46.59387 -23.09217,-46.5935 -23.09384,-46.59978 -23.09307,-46.60302 -23.09226,-46.61113 -23.08934,-46.6181 -23.08522,-46.61672 -23.08337,-46.61676 -23.08137,-46.61497 -23.08059,-46.61452 -23.07537)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'dos-pires'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Estância Lynce', 'estancia-lynce', 'sp-atibaia-estancia-lynce', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55443 -23.14062,-46.55479 -23.13839,-46.55361 -23.12414,-46.55467 -23.12096,-46.55249 -23.12041,-46.54812 -23.12089,-46.54768 -23.12059,-46.54775 -23.11998,-46.54741 -23.11993,-46.5462 -23.12111,-46.54618 -23.12199,-46.54684 -23.12186,-46.54755 -23.12249,-46.54753 -23.12346,-46.54688 -23.12332,-46.54635 -23.12371,-46.54717 -23.1243,-46.54398 -23.12823,-46.54446 -23.13238,-46.54344 -23.13295,-46.54346 -23.1333,-46.54192 -23.13463,-46.54139 -23.13583,-46.54031 -23.13563,-46.54031 -23.1361,-46.54163 -23.13694,-46.54319 -23.13662,-46.54407 -23.13589,-46.54577 -23.13252,-46.548 -23.13174,-46.55024 -23.13223,-46.54803 -23.13731,-46.54786 -23.13933,-46.55318 -23.14148,-46.55403 -23.14225,-46.55443 -23.14062)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'estancia-lynce'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Guaxinduva', 'guaxinduva', 'sp-atibaia-guaxinduva', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48985 -23.1074,-46.48945 -23.10604,-46.48886 -23.10623,-46.48847 -23.10466,-46.48462 -23.10457,-46.48453 -23.10666,-46.48126 -23.10767,-46.48349 -23.11031,-46.48766 -23.11134,-46.48723 -23.1119,-46.48726 -23.11278,-46.4885 -23.11428,-46.49802 -23.10915,-46.50739 -23.10747,-46.51584 -23.10758,-46.51852 -23.10724,-46.54004 -23.09947,-46.53867 -23.09871,-46.53774 -23.09922,-46.53612 -23.09792,-46.53589 -23.09831,-46.53657 -23.09906,-46.53423 -23.09927,-46.53375 -23.09972,-46.53381 -23.10097,-46.53263 -23.10002,-46.5317 -23.10059,-46.53112 -23.09988,-46.53005 -23.10029,-46.52836 -23.09928,-46.52708 -23.10029,-46.52678 -23.09985,-46.52726 -23.0982,-46.52578 -23.09716,-46.52553 -23.09834,-46.52498 -23.09744,-46.52458 -23.09742,-46.52425 -23.09798,-46.52337 -23.09823,-46.52305 -23.09932,-46.52107 -23.10032,-46.5206 -23.10092,-46.51929 -23.10077,-46.51858 -23.10135,-46.51646 -23.10165,-46.51568 -23.10158,-46.51492 -23.10098,-46.51454 -23.10201,-46.51316 -23.10216,-46.51257 -23.10168,-46.51325 -23.10099,-46.51322 -23.10007,-46.51259 -23.10107,-46.51225 -23.10088,-46.51258 -23.10006,-46.51222 -23.09959,-46.51028 -23.10189,-46.50986 -23.10043,-46.50887 -23.10178,-46.50726 -23.10177,-46.50797 -23.10029,-46.50775 -23.0988,-46.50703 -23.09833,-46.507 -23.09922,-46.50657 -23.09956,-46.50602 -23.09879,-46.50476 -23.09809,-46.50519 -23.09667,-46.50585 -23.09815,-46.50638 -23.09819,-46.50587 -23.09739,-46.50634 -23.09652,-46.50644 -23.09453,-46.5058 -23.09412,-46.50426 -23.09422,-46.50313 -23.0949,-46.49995 -23.09536,-46.4996 -23.09595,-46.49824 -23.09658,-46.49837 -23.09682,-46.49971 -23.09648,-46.50023 -23.09684,-46.49999 -23.0977,-46.50031 -23.0987,-46.50155 -23.09986,-46.501 -23.10096,-46.50072 -23.10096,-46.50068 -23.09978,-46.50001 -23.09955,-46.50038 -23.10103,-46.49925 -23.10058,-46.49939 -23.10162,-46.49889 -23.10121,-46.49623 -23.10143,-46.49596 -23.10177,-46.49648 -23.10206,-46.49605 -23.10223,-46.49557 -23.10199,-46.4955 -23.10148,-46.49638 -23.10087,-46.49555 -23.09856,-46.49622 -23.09686,-46.49793 -23.09608,-46.49752 -23.09498,-46.49634 -23.09432,-46.4923 -23.09538,-46.49026 -23.09454,-46.48964 -23.09482,-46.48808 -23.09797,-46.48699 -23.09843,-46.48422 -23.09828,-46.48336 -23.09871,-46.48279 -23.09995,-46.48382 -23.10015,-46.48522 -23.10131,-46.48724 -23.10228,-46.4881 -23.10098,-46.48922 -23.10222,-46.4913 -23.1031,-46.4924 -23.10433,-46.49355 -23.10449,-46.49301 -23.10475,-46.49293 -23.10626,-46.49355 -23.10826,-46.49269 -23.10777,-46.49204 -23.10822,-46.49155 -23.10769,-46.49053 -23.10778,-46.48985 -23.1074)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'guaxinduva'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Iara', 'iara', 'sp-atibaia-iara', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.69777 -23.22157,-46.70064 -23.21951,-46.70101 -23.21971,-46.70068 -23.22106,-46.70226 -23.22189,-46.70465 -23.22173,-46.70634 -23.22096,-46.70799 -23.22084,-46.7071 -23.22278,-46.70784 -23.22464,-46.70908 -23.22316,-46.71007 -23.2228,-46.71178 -23.22432,-46.71364 -23.2246,-46.71322 -23.2216,-46.71513 -23.21832,-46.71624 -23.21716,-46.71643 -23.2158,-46.71537 -23.21314,-46.71462 -23.21256,-46.71257 -23.21238,-46.71113 -23.21146,-46.71122 -23.21032,-46.70941 -23.2099,-46.70937 -23.20953,-46.71016 -23.20919,-46.71126 -23.20774,-46.70842 -23.20471,-46.70603 -23.20493,-46.70486 -23.20461,-46.70377 -23.20569,-46.7041 -23.20761,-46.70383 -23.20875,-46.70422 -23.20983,-46.70218 -23.20918,-46.70004 -23.2071,-46.69895 -23.20786,-46.69613 -23.20782,-46.69476 -23.20926,-46.69253 -23.2096,-46.69102 -23.20895,-46.6904 -23.20767,-46.68949 -23.20776,-46.68848 -23.20661,-46.68688 -23.20639,-46.6848 -23.20788,-46.68353 -23.20714,-46.68275 -23.20716,-46.68217 -23.20785,-46.68116 -23.20817,-46.68078 -23.2093,-46.678 -23.21184,-46.67545 -23.21118,-46.6738 -23.21168,-46.67181 -23.2149,-46.67053 -23.21495,-46.66981 -23.21371,-46.66864 -23.21406,-46.67035 -23.21678,-46.66886 -23.21829,-46.66884 -23.21928,-46.6701 -23.22019,-46.67076 -23.22124,-46.6706 -23.22252,-46.67104 -23.22313,-46.67323 -23.22413,-46.67389 -23.22553,-46.67549 -23.22671,-46.67776 -23.22923,-46.67729 -23.23108,-46.67772 -23.23206,-46.67994 -23.23312,-46.68136 -23.23426,-46.68162 -23.23545,-46.68302 -23.23631,-46.68354 -23.23819,-46.68546 -23.2391,-46.68708 -23.24146,-46.68758 -23.24288,-46.6888 -23.24398,-46.69011 -23.2441,-46.69438 -23.24032,-46.69488 -23.24025,-46.69566 -23.23857,-46.69767 -23.23731,-46.69748 -23.2369,-46.69568 -23.23671,-46.6959 -23.23594,-46.69561 -23.2351,-46.69321 -23.23671,-46.69187 -23.2365,-46.69091 -23.23413,-46.6909 -23.23124,-46.6914 -23.22936,-46.69225 -23.22792,-46.69733 -23.22397,-46.69777 -23.22157)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'iara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Itapetinga', 'itapetinga', 'sp-atibaia-itapetinga', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55376 -23.21896,-46.55417 -23.21904,-46.55591 -23.218,-46.55784 -23.21839,-46.5586 -23.21694,-46.55956 -23.21817,-46.55985 -23.21935,-46.56306 -23.21781,-46.56433 -23.21794,-46.56579 -23.21928,-46.56615 -23.22056,-46.56801 -23.22124,-46.56815 -23.22199,-46.56931 -23.22307,-46.5703 -23.22325,-46.57053 -23.22174,-46.56957 -23.21228,-46.56675 -23.21054,-46.56682 -23.2098,-46.56603 -23.20917,-46.56338 -23.2076,-46.5629 -23.2062,-46.56306 -23.20538,-46.56452 -23.20341,-46.56535 -23.19745,-46.56516 -23.19562,-46.56616 -23.19349,-46.5667 -23.19059,-46.56847 -23.18749,-46.56897 -23.18418,-46.56974 -23.1823,-46.57122 -23.17994,-46.57037 -23.17472,-46.57035 -23.17073,-46.57281 -23.17149,-46.57456 -23.16704,-46.57423 -23.16633,-46.57201 -23.1648,-46.57125 -23.1636,-46.56953 -23.16446,-46.56953 -23.16516,-46.56668 -23.16578,-46.56505 -23.16675,-46.56212 -23.16734,-46.56043 -23.16709,-46.55996 -23.16663,-46.55861 -23.16165,-46.55897 -23.16069,-46.55504 -23.15518,-46.55507 -23.1549,-46.55581 -23.15533,-46.55634 -23.15441,-46.55798 -23.15373,-46.55693 -23.15282,-46.55819 -23.15206,-46.55578 -23.15019,-46.55342 -23.14545,-46.55403 -23.14225,-46.55318 -23.14148,-46.54786 -23.13933,-46.54689 -23.14409,-46.54148 -23.14149,-46.54193 -23.14053,-46.54087 -23.14081,-46.53855 -23.14289,-46.53743 -23.14327,-46.53685 -23.14588,-46.53625 -23.14654,-46.53625 -23.14759,-46.53495 -23.14971,-46.53517 -23.15155,-46.53461 -23.15277,-46.53495 -23.15321,-46.53487 -23.15546,-46.53637 -23.15458,-46.53854 -23.15602,-46.53982 -23.1563,-46.53846 -23.15756,-46.53865 -23.15849,-46.53737 -23.16024,-46.53541 -23.16112,-46.5366 -23.16195,-46.53583 -23.16299,-46.53515 -23.1652,-46.53819 -23.16516,-46.53907 -23.16408,-46.53918 -23.16569,-46.54017 -23.16529,-46.54096 -23.1659,-46.54015 -23.16794,-46.54018 -23.16874,-46.5391 -23.16931,-46.54044 -23.16998,-46.54096 -23.17065,-46.54075 -23.17148,-46.54368 -23.18613,-46.5441 -23.1882,-46.54494 -23.18848,-46.54825 -23.18713,-46.54819 -23.18808,-46.54905 -23.18888,-46.54904 -23.19004,-46.55017 -23.19276,-46.55026 -23.19413,-46.54867 -23.19743,-46.54888 -23.19977,-46.54812 -23.20003,-46.54669 -23.20159,-46.54755 -23.20179,-46.54863 -23.20344,-46.5482 -23.20511,-46.55146 -23.20482,-46.55219 -23.20342,-46.55426 -23.20215,-46.55472 -23.20361,-46.5564 -23.20547,-46.55642 -23.20642,-46.55568 -23.20752,-46.5573 -23.20867,-46.55659 -23.20968,-46.55683 -23.21098,-46.5556 -23.21159,-46.55287 -23.21026,-46.55255 -23.21158,-46.55295 -23.21277,-46.55425 -23.21456,-46.55413 -23.21536,-46.55146 -23.21706,-46.5505 -23.21724,-46.55123 -23.2163,-46.55058 -23.21496,-46.55022 -23.21623,-46.54848 -23.21579,-46.54586 -23.21651,-46.54398 -23.21759,-46.54461 -23.21876,-46.54635 -23.21912,-46.5469 -23.21855,-46.5478 -23.21882,-46.54859 -23.22001,-46.54756 -23.22245,-46.54536 -23.22285,-46.54308 -23.22518,-46.54275 -23.2238,-46.5437 -23.22187,-46.54229 -23.22036,-46.54145 -23.22105,-46.54105 -23.22332,-46.53996 -23.22067,-46.53354 -23.22379,-46.53113 -23.22291,-46.52986 -23.22367,-46.5263 -23.22312,-46.52448 -23.22337,-46.52389 -23.222,-46.52317 -23.22175,-46.51759 -23.22292,-46.51639 -23.22404,-46.51359 -23.22359,-46.51273 -23.22499,-46.51134 -23.22618,-46.51066 -23.22977,-46.50933 -23.23165,-46.50936 -23.23254,-46.51294 -23.23473,-46.51388 -23.2349,-46.51479 -23.23685,-46.51668 -23.23851,-46.52016 -23.23744,-46.5238 -23.23807,-46.52601 -23.23907,-46.52857 -23.24147,-46.53008 -23.24138,-46.53276 -23.2404,-46.53958 -23.23977,-46.5437 -23.24042,-46.54572 -23.24033,-46.54782 -23.23905,-46.55021 -23.23835,-46.55161 -23.23842,-46.55197 -23.235,-46.55134 -23.23224,-46.55033 -23.23293,-46.54661 -23.23399,-46.54661 -23.23612,-46.54363 -23.23612,-46.54384 -23.23446,-46.54357 -23.23371,-46.54078 -23.23211,-46.54219 -23.2308,-46.54466 -23.23277,-46.54494 -23.2325,-46.54597 -23.23291,-46.54588 -23.23226,-46.54671 -23.23138,-46.54578 -23.22984,-46.54582 -23.22819,-46.54475 -23.22762,-46.54727 -23.22642,-46.54739 -23.22469,-46.54868 -23.22454,-46.54926 -23.22499,-46.54984 -23.22281,-46.55078 -23.22197,-46.55116 -23.22177,-46.5518 -23.22273,-46.55344 -23.2201,-46.55376 -23.21896)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'itapetinga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Jundiaizinho', 'jundiaizinho', 'sp-atibaia-jundiaizinho', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.62326 -23.236,-46.62203 -23.23519,-46.61918 -23.2321,-46.61604 -23.23175,-46.61555 -23.23214,-46.617 -23.2333,-46.61781 -23.23703,-46.61832 -23.2385,-46.61757 -23.23973,-46.61837 -23.24009,-46.62048 -23.23895,-46.62064 -23.23806,-46.62326 -23.236)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'jundiaizinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Lagoa', 'lagoa', 'sp-atibaia-lagoa', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.62352 -23.23603,-46.6227 -23.23623,-46.62064 -23.23806,-46.62035 -23.23905,-46.61837 -23.24009,-46.61752 -23.23995,-46.61791 -23.24078,-46.61894 -23.2416,-46.62196 -23.24242,-46.62276 -23.2457,-46.62244 -23.25056,-46.62277 -23.25246,-46.62216 -23.25481,-46.62317 -23.25709,-46.62641 -23.25621,-46.62973 -23.25911,-46.63113 -23.25849,-46.63324 -23.25825,-46.6343 -23.25746,-46.63604 -23.2581,-46.63845 -23.25767,-46.63975 -23.25662,-46.63981 -23.25365,-46.6392 -23.25065,-46.63948 -23.24901,-46.64025 -23.24646,-46.64193 -23.24531,-46.64381 -23.24125,-46.64263 -23.2405,-46.64171 -23.23802,-46.64051 -23.23709,-46.64004 -23.23524,-46.64019 -23.23444,-46.63931 -23.23264,-46.6378 -23.23081,-46.63766 -23.23006,-46.63861 -23.23018,-46.63867 -23.2297,-46.63625 -23.22877,-46.6363 -23.22734,-46.63484 -23.22693,-46.63368 -23.2259,-46.63226 -23.22568,-46.63156 -23.22618,-46.63138 -23.22946,-46.6301 -23.22895,-46.62921 -23.22927,-46.6291 -23.23062,-46.62844 -23.23117,-46.62823 -23.23193,-46.62916 -23.23329,-46.62892 -23.23392,-46.62717 -23.23428,-46.62717 -23.2353,-46.62532 -23.23664,-46.62352 -23.23603)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'lagoa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Laranja Azeda', 'laranja-azeda', 'sp-atibaia-laranja-azeda', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50717 -23.12284,-46.50674 -23.11997,-46.50559 -23.11849,-46.49445 -23.11315,-46.49292 -23.11172,-46.4885 -23.11428,-46.48839 -23.1152,-46.49167 -23.11724,-46.49233 -23.11885,-46.49338 -23.11973,-46.49412 -23.12178,-46.49528 -23.12272,-46.49551 -23.12414,-46.49741 -23.12554,-46.49766 -23.12779,-46.49826 -23.12891,-46.49976 -23.12938,-46.4996 -23.13035,-46.50062 -23.13123,-46.50064 -23.13263,-46.50142 -23.13308,-46.50222 -23.13445,-46.50169 -23.13601,-46.50232 -23.1378,-46.5042 -23.1386,-46.5057 -23.14171,-46.5075 -23.143,-46.50816 -23.1445,-46.51033 -23.14501,-46.51209 -23.14986,-46.51212 -23.15292,-46.51249 -23.1544,-46.51483 -23.15514,-46.51625 -23.15825,-46.51834 -23.15787,-46.52007 -23.15852,-46.52291 -23.16254,-46.5237 -23.16317,-46.52461 -23.16318,-46.52619 -23.16408,-46.52862 -23.16321,-46.52843 -23.16224,-46.52916 -23.16189,-46.52967 -23.16318,-46.52947 -23.16554,-46.53405 -23.16998,-46.53745 -23.17139,-46.5399 -23.17075,-46.53986 -23.17205,-46.54094 -23.17113,-46.54073 -23.17026,-46.5391 -23.16931,-46.54018 -23.16874,-46.54015 -23.16794,-46.54096 -23.1659,-46.54017 -23.16529,-46.53918 -23.16569,-46.53907 -23.16408,-46.53819 -23.16516,-46.53515 -23.1652,-46.53583 -23.16299,-46.5366 -23.16195,-46.53541 -23.16112,-46.53737 -23.16024,-46.53865 -23.15849,-46.53846 -23.15756,-46.5398 -23.15659,-46.53972 -23.15615,-46.53854 -23.15602,-46.53637 -23.15458,-46.53487 -23.15546,-46.53495 -23.15321,-46.53461 -23.15277,-46.53253 -23.15326,-46.53029 -23.15306,-46.5276 -23.15207,-46.52472 -23.15025,-46.52313 -23.14793,-46.52166 -23.14402,-46.51839 -23.13969,-46.51599 -23.13577,-46.51436 -23.13192,-46.5132 -23.12781,-46.51214 -23.12657,-46.51244 -23.12846,-46.5118 -23.12971,-46.51003 -23.12768,-46.50914 -23.1275,-46.50897 -23.12632,-46.50819 -23.12559,-46.50834 -23.12359,-46.50792 -23.12298,-46.50717 -23.12284)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'laranja-azeda'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Laranjal', 'laranjal', 'sp-atibaia-laranjal', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.61919 -23.07098,-46.6219 -23.07001,-46.62489 -23.06818,-46.62617 -23.06845,-46.62706 -23.06817,-46.62847 -23.06689,-46.62896 -23.06557,-46.63017 -23.0649,-46.62949 -23.06397,-46.62681 -23.06239,-46.62535 -23.05901,-46.62555 -23.05708,-46.62339 -23.05487,-46.62458 -23.05414,-46.62652 -23.05473,-46.62796 -23.05349,-46.62774 -23.05247,-46.62582 -23.05128,-46.62514 -23.04947,-46.62607 -23.04818,-46.62716 -23.04776,-46.62761 -23.04694,-46.6277 -23.0426,-46.63121 -23.04182,-46.63204 -23.03981,-46.63234 -23.03665,-46.63281 -23.03576,-46.63217 -23.03507,-46.63145 -23.03542,-46.63087 -23.03489,-46.63057 -23.03505,-46.63073 -23.03572,-46.63005 -23.03499,-46.63003 -23.03594,-46.6289 -23.03546,-46.6279 -23.03611,-46.62765 -23.03464,-46.62715 -23.03441,-46.62673 -23.03599,-46.62355 -23.03742,-46.62126 -23.03578,-46.61849 -23.0328,-46.61393 -23.03146,-46.61865 -23.03651,-46.61979 -23.03867,-46.61885 -23.03913,-46.61766 -23.0409,-46.61749 -23.04386,-46.61828 -23.04584,-46.61278 -23.04626,-46.61218 -23.0521,-46.61153 -23.05257,-46.60966 -23.05276,-46.60885 -23.0543,-46.60726 -23.05561,-46.60813 -23.05729,-46.6106 -23.05901,-46.61096 -23.06327,-46.6127 -23.06641,-46.61242 -23.06777,-46.61374 -23.07076,-46.61556 -23.07161,-46.61631 -23.07146,-46.61711 -23.0723,-46.61831 -23.07259,-46.61919 -23.07098)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'laranjal'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Maracanã', 'maracana', 'sp-atibaia-maracana', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.62118 -23.15716,-46.61921 -23.15601,-46.61504 -23.15502,-46.61091 -23.15498,-46.61015 -23.1558,-46.60937 -23.15601,-46.60831 -23.15731,-46.60863 -23.15907,-46.61351 -23.16224,-46.6108 -23.16554,-46.60892 -23.16708,-46.60689 -23.1673,-46.60621 -23.16785,-46.6059 -23.16837,-46.60595 -23.17052,-46.60818 -23.17184,-46.60833 -23.17351,-46.60952 -23.17345,-46.61054 -23.17421,-46.61152 -23.17637,-46.61211 -23.17524,-46.61302 -23.17492,-46.61452 -23.17337,-46.61866 -23.17597,-46.61963 -23.17605,-46.62337 -23.18267,-46.63291 -23.1805,-46.63317 -23.18622,-46.63422 -23.18574,-46.63484 -23.18591,-46.63548 -23.1899,-46.63591 -23.19052,-46.63757 -23.19137,-46.63875 -23.19249,-46.64159 -23.19276,-46.64482 -23.19228,-46.64738 -23.1905,-46.64592 -23.18854,-46.64609 -23.18718,-46.64459 -23.18333,-46.64477 -23.18084,-46.64567 -23.17963,-46.64551 -23.1782,-46.64608 -23.17763,-46.64622 -23.17798,-46.64828 -23.17825,-46.64921 -23.17907,-46.65022 -23.17647,-46.65096 -23.17597,-46.65253 -23.17374,-46.65281 -23.17306,-46.65243 -23.17202,-46.65474 -23.17079,-46.65435 -23.17013,-46.65509 -23.16841,-46.65506 -23.16756,-46.654 -23.1639,-46.64636 -23.16209,-46.64108 -23.15947,-46.63859 -23.15904,-46.6367 -23.15732,-46.63658 -23.15511,-46.63617 -23.15455,-46.63352 -23.15382,-46.63224 -23.15247,-46.63122 -23.15207,-46.63068 -23.15196,-46.62914 -23.15261,-46.6284 -23.15082,-46.62563 -23.15021,-46.62282 -23.15105,-46.623 -23.15191,-46.6222 -23.15248,-46.62137 -23.15426,-46.62153 -23.15557,-46.62118 -23.15716)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'maracana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Marmeleiro', 'marmeleiro', 'sp-atibaia-marmeleiro', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52324 -23.11447,-46.52317 -23.11246,-46.52221 -23.10978,-46.52357 -23.10927,-46.52293 -23.10878,-46.52233 -23.10594,-46.51653 -23.10754,-46.50739 -23.10747,-46.50016 -23.10863,-46.49712 -23.10947,-46.49292 -23.11172,-46.49445 -23.11315,-46.50589 -23.11881,-46.50699 -23.12073,-46.50717 -23.12284,-46.50792 -23.12298,-46.50834 -23.12359,-46.50819 -23.12559,-46.50897 -23.12632,-46.50914 -23.1275,-46.51003 -23.12768,-46.5118 -23.12971,-46.51244 -23.12846,-46.51214 -23.12657,-46.5132 -23.12781,-46.51507 -23.1339,-46.51839 -23.13969,-46.52166 -23.14402,-46.52313 -23.14793,-46.52472 -23.15025,-46.5276 -23.15207,-46.53138 -23.15327,-46.53472 -23.15271,-46.53517 -23.15155,-46.53495 -23.14971,-46.53625 -23.14759,-46.53625 -23.14654,-46.53685 -23.14588,-46.53736 -23.14335,-46.53855 -23.14289,-46.54087 -23.14081,-46.54193 -23.14053,-46.54148 -23.14149,-46.54689 -23.14409,-46.54769 -23.14099,-46.54799 -23.13745,-46.55024 -23.13223,-46.548 -23.13174,-46.54577 -23.13252,-46.54407 -23.13589,-46.54319 -23.13662,-46.54107 -23.1368,-46.54029 -23.13589,-46.54031 -23.13563,-46.54139 -23.13583,-46.54192 -23.13463,-46.54346 -23.1333,-46.54344 -23.13295,-46.54446 -23.13238,-46.54398 -23.12823,-46.54717 -23.1243,-46.54635 -23.12371,-46.54688 -23.12332,-46.54753 -23.12346,-46.5474 -23.12229,-46.54684 -23.12186,-46.54618 -23.12199,-46.5462 -23.12133,-46.54509 -23.12167,-46.54339 -23.12306,-46.54211 -23.12529,-46.53956 -23.12433,-46.53947 -23.12164,-46.53792 -23.12321,-46.5353 -23.12363,-46.5328 -23.12309,-46.53368 -23.12048,-46.53475 -23.1199,-46.52926 -23.11835,-46.52749 -23.11991,-46.52569 -23.11975,-46.52453 -23.11858,-46.5225 -23.11798,-46.52324 -23.11447)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'marmeleiro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Mato Dentro', 'mato-dentro', 'sp-atibaia-mato-dentro', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5566 -23.09931,-46.55555 -23.09955,-46.55555 -23.1012,-46.55909 -23.10048,-46.5604 -23.10169,-46.56492 -23.10214,-46.56693 -23.10383,-46.56814 -23.10381,-46.56838 -23.10336,-46.56855 -23.10494,-46.56976 -23.10831,-46.57039 -23.10829,-46.57099 -23.10886,-46.57162 -23.10866,-46.57246 -23.11033,-46.57341 -23.11069,-46.57556 -23.10982,-46.57669 -23.10892,-46.57684 -23.10543,-46.57833 -23.10529,-46.5812 -23.10428,-46.5808 -23.10108,-46.59607 -23.10149,-46.60253 -23.10118,-46.60879 -23.10016,-46.6182 -23.09774,-46.61708 -23.09086,-46.6185 -23.0867,-46.6181 -23.08522,-46.61113 -23.08934,-46.60302 -23.09226,-46.59978 -23.09307,-46.5935 -23.09384,-46.59387 -23.09217,-46.59186 -23.09124,-46.5907 -23.08821,-46.58712 -23.08483,-46.58574 -23.08335,-46.58456 -23.08098,-46.5851 -23.07867,-46.58437 -23.07628,-46.58492 -23.07585,-46.58358 -23.07563,-46.58228 -23.07423,-46.57874 -23.07218,-46.57461 -23.07261,-46.57132 -23.07062,-46.56918 -23.07109,-46.56767 -23.07311,-46.56768 -23.07415,-46.5661 -23.07505,-46.56606 -23.07581,-46.56566 -23.07526,-46.56564 -23.07569,-46.56472 -23.07611,-46.56162 -23.07515,-46.5598 -23.07575,-46.55863 -23.07538,-46.55812 -23.076,-46.5565 -23.07609,-46.55136 -23.07471,-46.55243 -23.07682,-46.55226 -23.07842,-46.55289 -23.07972,-46.55274 -23.08051,-46.55164 -23.08184,-46.55165 -23.08422,-46.55048 -23.08633,-46.55001 -23.08917,-46.55044 -23.09065,-46.55235 -23.09189,-46.55309 -23.09286,-46.55324 -23.0942,-46.55223 -23.09606,-46.55048 -23.09803,-46.55117 -23.09884,-46.5566 -23.09931)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'mato-dentro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Mato Dentro do Lajeado', 'mato-dentro-do-lajeado', 'sp-atibaia-mato-dentro-do-lajeado', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.62707 -23.03462,-46.62725 -23.03434,-46.62765 -23.03464,-46.6279 -23.03611,-46.6289 -23.03546,-46.63003 -23.03594,-46.63005 -23.03499,-46.63073 -23.03572,-46.63057 -23.03505,-46.63087 -23.03489,-46.63145 -23.03542,-46.63217 -23.03507,-46.63304 -23.0359,-46.6338 -23.03606,-46.63726 -23.03407,-46.63794 -23.03227,-46.63878 -23.03229,-46.63921 -23.03166,-46.64117 -23.03188,-46.64154 -23.03296,-46.64502 -23.03218,-46.64627 -23.02792,-46.64586 -23.02544,-46.64457 -23.02292,-46.64827 -23.0193,-46.64609 -23.01406,-46.64871 -23.01228,-46.64835 -23.01134,-46.64702 -23.01137,-46.64346 -23.01341,-46.63737 -23.01903,-46.63705 -23.01897,-46.63676 -23.01537,-46.63605 -23.01374,-46.63433 -23.01259,-46.63172 -23.01191,-46.63131 -23.00955,-46.63064 -23.00848,-46.62744 -23.00644,-46.62551 -23.00673,-46.62362 -23.0063,-46.62236 -23.0065,-46.62065 -23.00761,-46.6208 -23.01006,-46.62192 -23.01317,-46.62201 -23.01491,-46.62013 -23.01662,-46.61906 -23.01689,-46.61806 -23.01651,-46.61138 -23.01655,-46.60787 -23.01833,-46.60579 -23.01824,-46.60585 -23.02168,-46.60786 -23.0246,-46.60905 -23.02566,-46.60911 -23.02715,-46.61029 -23.0279,-46.6113 -23.02914,-46.61218 -23.03158,-46.61326 -23.03196,-46.61445 -23.0315,-46.61849 -23.0328,-46.62126 -23.03578,-46.62355 -23.03742,-46.62673 -23.03599,-46.62707 -23.03462)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'mato-dentro-do-lajeado'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Pinheirinho', 'pinheirinho', 'sp-atibaia-pinheirinho', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57842 -23.17556,-46.57928 -23.17767,-46.58067 -23.17685,-46.58217 -23.1752,-46.58498 -23.17524,-46.58617 -23.17631,-46.58696 -23.17647,-46.58723 -23.17607,-46.58668 -23.17417,-46.58881 -23.17368,-46.58966 -23.17453,-46.59477 -23.17731,-46.59615 -23.17848,-46.59732 -23.17865,-46.59703 -23.17686,-46.59788 -23.17576,-46.59909 -23.175,-46.59925 -23.17438,-46.59746 -23.17182,-46.58886 -23.16677,-46.58632 -23.16727,-46.58546 -23.16831,-46.58452 -23.16864,-46.57933 -23.16832,-46.57533 -23.15958,-46.57389 -23.16032,-46.57392 -23.16138,-46.57233 -23.16139,-46.5718 -23.16178,-46.56936 -23.15967,-46.56991 -23.16093,-46.56953 -23.16446,-46.57125 -23.1636,-46.57201 -23.1648,-46.57423 -23.16633,-46.57456 -23.16704,-46.57281 -23.17149,-46.57035 -23.17073,-46.57037 -23.17472,-46.571 -23.17817,-46.57257 -23.17843,-46.57329 -23.17944,-46.57494 -23.17971,-46.57598 -23.17903,-46.57663 -23.17674,-46.57741 -23.17656,-46.57741 -23.17591,-46.57842 -23.17556)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'pinheirinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Pintos', 'pintos', 'sp-atibaia-pintos', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52862 -23.16321,-46.52917 -23.16334,-46.52921 -23.16435,-46.52848 -23.16637,-46.52817 -23.17006,-46.52669 -23.17057,-46.52579 -23.17344,-46.52476 -23.17438,-46.52131 -23.1755,-46.5203 -23.17918,-46.52166 -23.18161,-46.52481 -23.18401,-46.526 -23.18792,-46.53001 -23.19121,-46.53031 -23.19288,-46.53121 -23.19457,-46.53139 -23.19628,-46.53486 -23.19906,-46.53708 -23.19979,-46.53908 -23.20275,-46.53895 -23.20465,-46.53948 -23.20628,-46.54252 -23.20717,-46.54332 -23.20836,-46.54277 -23.21067,-46.54073 -23.21332,-46.54067 -23.21634,-46.53932 -23.21716,-46.53589 -23.21811,-46.53532 -23.21861,-46.53498 -23.22006,-46.53113 -23.22291,-46.53372 -23.22374,-46.53466 -23.223,-46.53996 -23.22067,-46.54105 -23.22332,-46.54145 -23.22105,-46.54229 -23.22036,-46.5437 -23.22187,-46.54275 -23.2238,-46.5429 -23.22506,-46.54477 -23.22333,-46.54536 -23.22285,-46.54756 -23.22245,-46.54858 -23.21961,-46.54808 -23.21895,-46.5469 -23.21855,-46.54635 -23.21912,-46.54461 -23.21876,-46.54398 -23.21759,-46.54586 -23.21651,-46.54848 -23.21579,-46.55022 -23.21623,-46.55058 -23.21496,-46.55123 -23.2163,-46.5505 -23.21724,-46.55335 -23.21597,-46.55413 -23.21536,-46.55425 -23.21456,-46.55253 -23.21202,-46.55287 -23.21026,-46.55599 -23.21156,-46.55683 -23.21098,-46.55659 -23.20968,-46.5573 -23.20867,-46.55571 -23.20765,-46.55642 -23.20642,-46.5564 -23.20547,-46.55472 -23.20361,-46.55426 -23.20215,-46.55219 -23.20342,-46.55146 -23.20482,-46.5482 -23.20511,-46.54863 -23.20344,-46.54755 -23.20179,-46.54669 -23.20159,-46.54812 -23.20003,-46.54888 -23.19977,-46.54867 -23.19743,-46.55026 -23.19413,-46.55017 -23.19276,-46.54904 -23.19004,-46.54905 -23.18888,-46.54819 -23.18808,-46.54825 -23.18713,-46.54539 -23.18845,-46.5441 -23.1882,-46.54075 -23.17148,-46.53986 -23.17205,-46.5399 -23.17075,-46.53745 -23.17139,-46.53405 -23.16998,-46.52947 -23.16554,-46.52967 -23.16318,-46.52916 -23.16189,-46.52843 -23.16224,-46.52862 -23.16321)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'pintos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Piqueri', 'piqueri', 'sp-atibaia-piqueri', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55546 -23.12121,-46.55467 -23.12096,-46.55361 -23.12414,-46.5548 -23.13868,-46.55342 -23.14545,-46.5559 -23.15033,-46.55819 -23.15206,-46.56106 -23.15277,-46.56144 -23.15192,-46.56294 -23.15061,-46.56578 -23.14929,-46.56652 -23.14776,-46.56705 -23.1471,-46.56541 -23.14489,-46.56639 -23.14521,-46.56809 -23.14492,-46.56783 -23.14345,-46.56828 -23.14249,-46.56648 -23.14098,-46.5662 -23.14045,-46.56648 -23.13982,-46.56359 -23.13587,-46.5638 -23.1349,-46.56111 -23.13109,-46.56117 -23.12266,-46.55969 -23.11755,-46.5575 -23.11979,-46.55546 -23.12121)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'piqueri'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Ponte', 'ponte', 'sp-atibaia-ponte', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5553 -23.1091,-46.55362 -23.10871,-46.55316 -23.11047,-46.55439 -23.11093,-46.55669 -23.11072,-46.56181 -23.11141,-46.56383 -23.11247,-46.56517 -23.10881,-46.56596 -23.10909,-46.56752 -23.10836,-46.56976 -23.10831,-46.56855 -23.10494,-46.56838 -23.10336,-46.56814 -23.10381,-46.56693 -23.10383,-46.56492 -23.10214,-46.5604 -23.10169,-46.55909 -23.10048,-46.55555 -23.1012,-46.55555 -23.09955,-46.5566 -23.09931,-46.54614 -23.09841,-46.54256 -23.09876,-46.54004 -23.09947,-46.54045 -23.09978,-46.54153 -23.09949,-46.54089 -23.10058,-46.54205 -23.10037,-46.54239 -23.10135,-46.54281 -23.10137,-46.54329 -23.10072,-46.54359 -23.10089,-46.54355 -23.10133,-46.54261 -23.10186,-46.54324 -23.1026,-46.54416 -23.10122,-46.54507 -23.10136,-46.54462 -23.1026,-46.54516 -23.10308,-46.5448 -23.10382,-46.54535 -23.10373,-46.54644 -23.10262,-46.54752 -23.10388,-46.54847 -23.10251,-46.54872 -23.10412,-46.54925 -23.10421,-46.54957 -23.10345,-46.54985 -23.10348,-46.55002 -23.10489,-46.55051 -23.105,-46.55137 -23.10447,-46.55204 -23.10628,-46.55303 -23.10588,-46.55235 -23.10425,-46.55408 -23.10447,-46.55458 -23.10563,-46.55547 -23.10572,-46.55599 -23.1067,-46.5553 -23.1091)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'ponte'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Ponte Alta', 'ponte-alta', 'sp-atibaia-ponte-alta', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.68096 -23.02771,-46.68282 -23.02582,-46.6853 -23.02533,-46.68899 -23.02324,-46.68947 -23.02084,-46.69259 -23.018,-46.69331 -23.01518,-46.69563 -23.01452,-46.69741 -23.01506,-46.69774 -23.0138,-46.69728 -23.01276,-46.69611 -23.01193,-46.69567 -23.01074,-46.69524 -23.01128,-46.69438 -23.01103,-46.69256 -23.01168,-46.69092 -23.00978,-46.68997 -23.01018,-46.68916 -23.01004,-46.68831 -23.01082,-46.6876 -23.01029,-46.68589 -23.01041,-46.68431 -23.00968,-46.68328 -23.008,-46.68225 -23.00753,-46.6821 -23.00687,-46.68024 -23.0059,-46.67764 -23.00247,-46.67654 -23.00193,-46.67616 -23.00078,-46.67381 -22.99923,-46.6723 -22.99973,-46.67137 -22.99965,-46.67065 -23.00021,-46.6689 -22.99915,-46.66696 -22.9991,-46.66642 -22.99805,-46.6657 -22.99754,-46.6631 -22.99758,-46.6624 -22.9982,-46.66121 -23.00052,-46.65677 -23.00607,-46.65299 -23.00826,-46.65126 -23.01055,-46.64835 -23.01134,-46.64871 -23.01228,-46.64609 -23.01406,-46.64841 -23.01905,-46.64457 -23.02292,-46.64568 -23.02494,-46.64621 -23.02732,-46.64985 -23.03025,-46.65051 -23.03186,-46.65258 -23.03103,-46.65715 -23.02795,-46.65915 -23.02747,-46.66138 -23.02843,-46.66191 -23.03033,-46.66254 -23.03099,-46.66603 -23.0328,-46.66805 -23.03526,-46.67053 -23.03724,-46.67146 -23.0403,-46.66952 -23.04129,-46.66906 -23.04242,-46.66903 -23.04413,-46.66791 -23.04428,-46.66678 -23.04311,-46.6654 -23.0452,-46.66645 -23.04766,-46.66851 -23.04944,-46.66948 -23.05109,-46.67099 -23.05364,-46.67008 -23.05553,-46.67011 -23.05947,-46.66952 -23.05974,-46.66845 -23.05936,-46.66803 -23.05889,-46.66814 -23.05823,-46.66709 -23.05751,-46.66639 -23.05877,-46.66703 -23.06171,-46.66443 -23.06116,-46.66333 -23.06052,-46.66175 -23.06067,-46.66049 -23.06163,-46.66089 -23.06264,-46.66204 -23.06324,-46.66083 -23.06335,-46.66023 -23.06443,-46.66153 -23.06404,-46.66196 -23.06435,-46.6618 -23.06712,-46.66267 -23.06907,-46.66227 -23.06979,-46.66146 -23.06965,-46.66085 -23.07035,-46.66058 -23.07138,-46.66088 -23.07254,-46.66952 -23.06971,-46.67261 -23.06908,-46.67361 -23.06856,-46.67518 -23.06614,-46.67815 -23.06655,-46.68244 -23.06479,-46.6843 -23.06627,-46.68538 -23.06839,-46.68581 -23.06649,-46.68488 -23.06353,-46.68496 -23.06161,-46.68411 -23.05929,-46.68555 -23.05811,-46.68662 -23.05634,-46.68515 -23.05511,-46.68469 -23.0538,-46.68379 -23.05285,-46.68112 -23.05098,-46.6811 -23.04817,-46.67834 -23.04514,-46.6778 -23.0423,-46.6768 -23.04145,-46.67646 -23.04049,-46.67734 -23.03957,-46.67714 -23.03845,-46.67776 -23.03648,-46.67731 -23.0348,-46.67999 -23.03154,-46.6823 -23.02951,-46.68112 -23.02835,-46.68096 -23.02771)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'ponte-alta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Portão', 'portao', 'sp-atibaia-portao', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57474 -23.2218,-46.57495 -23.2226,-46.57586 -23.22307,-46.57458 -23.22345,-46.5752 -23.2258,-46.57313 -23.22526,-46.57325 -23.22418,-46.57269 -23.22414,-46.57233 -23.22759,-46.57347 -23.22784,-46.57346 -23.22881,-46.57272 -23.22913,-46.5729 -23.22993,-46.57375 -23.23054,-46.57499 -23.23042,-46.57474 -23.23134,-46.57625 -23.23122,-46.57639 -23.23264,-46.58339 -23.23277,-46.58522 -23.23415,-46.58829 -23.23479,-46.58986 -23.23668,-46.59371 -23.23655,-46.59864 -23.23543,-46.60117 -23.23424,-46.6036 -23.23518,-46.60421 -23.23508,-46.60526 -23.22847,-46.60698 -23.22672,-46.6092 -23.22592,-46.60898 -23.22551,-46.61008 -23.22307,-46.6082 -23.21722,-46.60845 -23.21644,-46.60994 -23.21541,-46.61041 -23.21436,-46.61808 -23.2169,-46.61976 -23.21677,-46.62222 -23.21499,-46.62383 -23.21289,-46.62408 -23.21172,-46.62343 -23.21068,-46.62356 -23.20976,-46.62257 -23.21025,-46.62077 -23.20952,-46.61827 -23.20966,-46.61505 -23.20832,-46.61394 -23.2084,-46.61368 -23.20462,-46.61222 -23.20149,-46.612 -23.1999,-46.60956 -23.19897,-46.60882 -23.1995,-46.60805 -23.19867,-46.60835 -23.19743,-46.60721 -23.197,-46.60682 -23.19585,-46.60713 -23.19395,-46.60538 -23.19127,-46.60572 -23.19023,-46.60722 -23.18977,-46.60869 -23.18874,-46.60992 -23.18639,-46.61238 -23.18383,-46.61023 -23.18385,-46.60777 -23.18189,-46.60561 -23.18217,-46.60327 -23.18447,-46.6022 -23.18454,-46.59936 -23.18296,-46.59805 -23.17962,-46.59732 -23.17865,-46.59487 -23.18166,-46.59323 -23.18507,-46.59291 -23.1865,-46.59311 -23.18789,-46.59537 -23.19283,-46.59328 -23.19379,-46.59025 -23.19093,-46.58817 -23.19029,-46.58617 -23.19243,-46.58616 -23.19374,-46.58579 -23.19332,-46.58502 -23.19369,-46.58514 -23.1962,-46.58825 -23.20127,-46.58834 -23.20264,-46.58787 -23.20442,-46.58532 -23.20387,-46.582 -23.20754,-46.5809 -23.20778,-46.57983 -23.20748,-46.57827 -23.20798,-46.57746 -23.20724,-46.57575 -23.20712,-46.57395 -23.20629,-46.57 -23.20755,-46.5679 -23.20584,-46.56645 -23.2036,-46.56526 -23.20407,-46.56444 -23.20361,-46.56306 -23.20538,-46.56292 -23.2063,-46.56338 -23.2076,-46.56603 -23.20917,-46.56682 -23.2098,-46.56675 -23.21054,-46.56957 -23.21228,-46.57053 -23.22174,-46.57115 -23.22169,-46.57198 -23.22233,-46.57293 -23.22134,-46.57474 -23.2218)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'portao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Ressaca', 'ressaca', 'sp-atibaia-ressaca', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53544 -23.11553,-46.53582 -23.10993,-46.53705 -23.1098,-46.54115 -23.11047,-46.5466 -23.11038,-46.55172 -23.10979,-46.55316 -23.11047,-46.55362 -23.10871,-46.5553 -23.1091,-46.55599 -23.1067,-46.55547 -23.10572,-46.55458 -23.10563,-46.55408 -23.10447,-46.55235 -23.10425,-46.55303 -23.10588,-46.55204 -23.10628,-46.55137 -23.10447,-46.55051 -23.105,-46.55002 -23.10489,-46.54985 -23.10348,-46.54957 -23.10345,-46.54925 -23.10421,-46.54872 -23.10412,-46.54847 -23.10251,-46.54739 -23.10389,-46.547 -23.10294,-46.54644 -23.10262,-46.54535 -23.10373,-46.54466 -23.10378,-46.54516 -23.10308,-46.54473 -23.10282,-46.54509 -23.10177,-46.5449 -23.10119,-46.54416 -23.10122,-46.54307 -23.1026,-46.54261 -23.10186,-46.54355 -23.10133,-46.54353 -23.10079,-46.54254 -23.10142,-46.54205 -23.10037,-46.54089 -23.10058,-46.54153 -23.09949,-46.54045 -23.09978,-46.54004 -23.09947,-46.52233 -23.10594,-46.52293 -23.10878,-46.52357 -23.10927,-46.52221 -23.10978,-46.52317 -23.11246,-46.52326 -23.11376,-46.52289 -23.11723,-46.5225 -23.11798,-46.52453 -23.11858,-46.52551 -23.11965,-46.52645 -23.12,-46.52815 -23.1196,-46.52926 -23.11835,-46.53496 -23.11996,-46.53574 -23.11794,-46.53533 -23.11791,-46.53544 -23.11553)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'ressaca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Ribeirão dos Porcos', 'ribeirao-dos-porcos', 'sp-atibaia-ribeirao-dos-porcos', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56936 -23.15967,-46.57161 -23.16174,-46.57336 -23.16142,-46.575 -23.14483,-46.57344 -23.14465,-46.5713 -23.1458,-46.56772 -23.14666,-46.5668 -23.14732,-46.56578 -23.14929,-46.56294 -23.15061,-46.56144 -23.15192,-46.56106 -23.15277,-46.55819 -23.15206,-46.55782 -23.15232,-46.55693 -23.15282,-46.55798 -23.15373,-46.55634 -23.15441,-46.55581 -23.15533,-46.55507 -23.1549,-46.55504 -23.15518,-46.55897 -23.16069,-46.55861 -23.16165,-46.55974 -23.16602,-46.56043 -23.16709,-46.56317 -23.16725,-46.5658 -23.16646,-46.56668 -23.16578,-46.56953 -23.16516,-46.56991 -23.16093,-46.56936 -23.15967)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'ribeirao-dos-porcos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Rio Abaixo', 'rio-abaixo', 'sp-atibaia-rio-abaixo', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.63425 -23.09504,-46.63593 -23.09437,-46.63584 -23.09384,-46.63632 -23.09332,-46.63628 -23.09299,-46.63489 -23.09238,-46.63511 -23.09068,-46.63593 -23.08809,-46.63607 -23.08528,-46.63713 -23.08523,-46.63821 -23.08427,-46.63804 -23.08384,-46.637 -23.08362,-46.63655 -23.082,-46.63691 -23.08074,-46.63778 -23.0808,-46.6394 -23.07899,-46.63939 -23.07848,-46.6383 -23.07774,-46.63902 -23.07687,-46.6409 -23.07537,-46.64229 -23.07541,-46.64234 -23.07629,-46.64369 -23.07626,-46.64441 -23.07367,-46.64557 -23.07297,-46.64613 -23.07343,-46.64706 -23.07336,-46.64762 -23.07299,-46.64694 -23.07211,-46.6485 -23.07156,-46.64929 -23.07178,-46.65076 -23.07104,-46.65113 -23.06866,-46.65292 -23.06767,-46.65487 -23.06745,-46.65634 -23.06667,-46.65695 -23.06725,-46.66014 -23.06774,-46.66146 -23.06965,-46.66227 -23.06979,-46.66267 -23.06907,-46.6618 -23.06712,-46.66196 -23.06435,-46.66153 -23.06404,-46.66019 -23.0643,-46.66083 -23.06335,-46.66204 -23.06324,-46.66089 -23.06264,-46.66049 -23.06163,-46.66175 -23.06067,-46.66333 -23.06052,-46.66443 -23.06116,-46.66703 -23.06171,-46.66639 -23.05877,-46.66709 -23.05751,-46.66814 -23.05823,-46.66803 -23.05889,-46.66845 -23.05936,-46.66952 -23.05974,-46.67011 -23.05947,-46.67008 -23.05553,-46.671 -23.05391,-46.67092 -23.05339,-46.66851 -23.04944,-46.66645 -23.04766,-46.66539 -23.0455,-46.66678 -23.04311,-46.66791 -23.04428,-46.66903 -23.04413,-46.66906 -23.04242,-46.66952 -23.04129,-46.67146 -23.0403,-46.67053 -23.03724,-46.66805 -23.03526,-46.66603 -23.0328,-46.66254 -23.03099,-46.66191 -23.03033,-46.66138 -23.02843,-46.6587 -23.02737,-46.65715 -23.02795,-46.65214 -23.03127,-46.65051 -23.03186,-46.64985 -23.03025,-46.64621 -23.02732,-46.64622 -23.02885,-46.64502 -23.03218,-46.64154 -23.03296,-46.64117 -23.03188,-46.63921 -23.03166,-46.63878 -23.03229,-46.63794 -23.03227,-46.63705 -23.03424,-46.63411 -23.03601,-46.6326 -23.03587,-46.63204 -23.03981,-46.63121 -23.04182,-46.6277 -23.0426,-46.62761 -23.04694,-46.62716 -23.04776,-46.62607 -23.04818,-46.62514 -23.04947,-46.62582 -23.05128,-46.62774 -23.05247,-46.62796 -23.05349,-46.62652 -23.05473,-46.62458 -23.05414,-46.62339 -23.05487,-46.62555 -23.05708,-46.62535 -23.05901,-46.62681 -23.06239,-46.62949 -23.06397,-46.63017 -23.0649,-46.62896 -23.06557,-46.62847 -23.06689,-46.62682 -23.0683,-46.62489 -23.06818,-46.6219 -23.07001,-46.61999 -23.07055,-46.61901 -23.07114,-46.61831 -23.07259,-46.61711 -23.0723,-46.61604 -23.07139,-46.61487 -23.07262,-46.61413 -23.07277,-46.61497 -23.08059,-46.61676 -23.08137,-46.61672 -23.08337,-46.61852 -23.0863,-46.61708 -23.09086,-46.6182 -23.09774,-46.60879 -23.10016,-46.60253 -23.10118,-46.59607 -23.10149,-46.5808 -23.10108,-46.5812 -23.10428,-46.57833 -23.10529,-46.57684 -23.10543,-46.57669 -23.10892,-46.57397 -23.11066,-46.57594 -23.11037,-46.57729 -23.11136,-46.57725 -23.11305,-46.57839 -23.11317,-46.57808 -23.11394,-46.57992 -23.11401,-46.58111 -23.1123,-46.58094 -23.11151,-46.57994 -23.11098,-46.57987 -23.11046,-46.58028 -23.1103,-46.58117 -23.11077,-46.58173 -23.11045,-46.5817 -23.11002,-46.58055 -23.10908,-46.58102 -23.10877,-46.58212 -23.1093,-46.5821 -23.1081,-46.58301 -23.10692,-46.58407 -23.10764,-46.58512 -23.10778,-46.58531 -23.10673,-46.58627 -23.10602,-46.58648 -23.10538,-46.5872 -23.10665,-46.58836 -23.1066,-46.58918 -23.1058,-46.59043 -23.1072,-46.59223 -23.10409,-46.59328 -23.10342,-46.59411 -23.1053,-46.59628 -23.10579,-46.59687 -23.10741,-46.59857 -23.10865,-46.59899 -23.1099,-46.59868 -23.11098,-46.59922 -23.11136,-46.60018 -23.10921,-46.60311 -23.10937,-46.60322 -23.10709,-46.60464 -23.10679,-46.60761 -23.10511,-46.60822 -23.10446,-46.60832 -23.10308,-46.60869 -23.1028,-46.61022 -23.10464,-46.61087 -23.10467,-46.61184 -23.10373,-46.61307 -23.10473,-46.61345 -23.10339,-46.61456 -23.10201,-46.61538 -23.1026,-46.61649 -23.10254,-46.61733 -23.104,-46.61821 -23.10435,-46.61792 -23.107,-46.61843 -23.10709,-46.61915 -23.1066,-46.62026 -23.10726,-46.62177 -23.10344,-46.62296 -23.10236,-46.62329 -23.09999,-46.62479 -23.1002,-46.62655 -23.09973,-46.62675 -23.09857,-46.62867 -23.09697,-46.63143 -23.09674,-46.63233 -23.09554,-46.63425 -23.09504)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'rio-abaixo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Rio Acima', 'rio-acima', 'sp-atibaia-rio-acima', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.65393 -23.2359,-46.65441 -23.23556,-46.65528 -23.23581,-46.65563 -23.23633,-46.65518 -23.23774,-46.65589 -23.23831,-46.65688 -23.23827,-46.65798 -23.23709,-46.65987 -23.23684,-46.66112 -23.23722,-46.66214 -23.23849,-46.66263 -23.23784,-46.66424 -23.23766,-46.66494 -23.2373,-46.66486 -23.23652,-46.66533 -23.23545,-46.66644 -23.23427,-46.66759 -23.23389,-46.6675 -23.23323,-46.6685 -23.23128,-46.6689 -23.22915,-46.6689 -23.22594,-46.66848 -23.22497,-46.66455 -23.22435,-46.66616 -23.22407,-46.66698 -23.22339,-46.6689 -23.21944,-46.66879 -23.21842,-46.67028 -23.21706,-46.66864 -23.21406,-46.66863 -23.21348,-46.67064 -23.21139,-46.66995 -23.20892,-46.67014 -23.20691,-46.66943 -23.20621,-46.66708 -23.20522,-46.66429 -23.20047,-46.66144 -23.19934,-46.66047 -23.19857,-46.6594 -23.19682,-46.65927 -23.19544,-46.65888 -23.19782,-46.65725 -23.19886,-46.65574 -23.19855,-46.65277 -23.19674,-46.65056 -23.19631,-46.64954 -23.19684,-46.64612 -23.20086,-46.64356 -23.20174,-46.63896 -23.2019,-46.63564 -23.20342,-46.63331 -23.20322,-46.63116 -23.20354,-46.62931 -23.20273,-46.62855 -23.20278,-46.62509 -23.20602,-46.62356 -23.20976,-46.62343 -23.21068,-46.62408 -23.21159,-46.62383 -23.21289,-46.62106 -23.21598,-46.61976 -23.21677,-46.61808 -23.2169,-46.61041 -23.21436,-46.60994 -23.21541,-46.60883 -23.21623,-46.6082 -23.21722,-46.61008 -23.22307,-46.60898 -23.22551,-46.6092 -23.22592,-46.60992 -23.22582,-46.61555 -23.22767,-46.61696 -23.22702,-46.61973 -23.22479,-46.62127 -23.22192,-46.62431 -23.22032,-46.62523 -23.22091,-46.625 -23.22147,-46.62634 -23.22245,-46.62781 -23.22479,-46.62759 -23.22631,-46.62606 -23.22727,-46.62198 -23.22813,-46.62108 -23.22862,-46.61987 -23.23041,-46.61797 -23.23179,-46.61928 -23.23216,-46.62203 -23.23519,-46.62461 -23.23661,-46.62532 -23.23664,-46.62717 -23.2353,-46.62717 -23.23428,-46.62906 -23.23378,-46.6291 -23.23315,-46.62823 -23.23193,-46.62844 -23.23117,-46.6291 -23.23062,-46.62921 -23.22927,-46.6301 -23.22895,-46.63138 -23.22946,-46.63143 -23.22645,-46.63197 -23.22582,-46.63281 -23.22562,-46.63484 -23.22693,-46.6363 -23.22734,-46.63639 -23.22887,-46.63867 -23.2297,-46.63861 -23.23018,-46.63766 -23.23006,-46.6378 -23.23081,-46.63931 -23.23264,-46.64019 -23.23444,-46.64004 -23.23524,-46.64051 -23.23709,-46.64171 -23.23802,-46.64263 -23.2405,-46.64381 -23.24125,-46.64505 -23.23994,-46.64632 -23.23927,-46.65032 -23.23879,-46.65117 -23.23839,-46.65295 -23.23739,-46.65393 -23.2359)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'rio-acima'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Rosário', 'rosario', 'sp-atibaia-rosario', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.58563 -23.19339,-46.58616 -23.19374,-46.58617 -23.19243,-46.58844 -23.19028,-46.59025 -23.19093,-46.59328 -23.19379,-46.59537 -23.19283,-46.59311 -23.18789,-46.59291 -23.1865,-46.59323 -23.18507,-46.59487 -23.18166,-46.59732 -23.17865,-46.59615 -23.17848,-46.59477 -23.17731,-46.58966 -23.17453,-46.58895 -23.17374,-46.58817 -23.17373,-46.58661 -23.17427,-46.58723 -23.17607,-46.58696 -23.17647,-46.58617 -23.17631,-46.58498 -23.17524,-46.58217 -23.1752,-46.58067 -23.17685,-46.57928 -23.17767,-46.57842 -23.17556,-46.57741 -23.17591,-46.57747 -23.17648,-46.57663 -23.17674,-46.5765 -23.17775,-46.57611 -23.17775,-46.57598 -23.17903,-46.57494 -23.17971,-46.57329 -23.17944,-46.57257 -23.17843,-46.571 -23.17817,-46.57119 -23.18006,-46.56948 -23.18315,-46.56879 -23.18492,-46.56847 -23.18749,-46.56693 -23.18998,-46.56604 -23.19386,-46.56516 -23.19562,-46.56521 -23.19896,-46.56444 -23.20361,-46.56526 -23.20407,-46.56645 -23.2036,-46.5679 -23.20584,-46.57 -23.20755,-46.57395 -23.20629,-46.57575 -23.20712,-46.57746 -23.20724,-46.57827 -23.20798,-46.57983 -23.20748,-46.58104 -23.20776,-46.58215 -23.20742,-46.58532 -23.20387,-46.58787 -23.20442,-46.58834 -23.20264,-46.58825 -23.20127,-46.5853 -23.19652,-46.5849 -23.19528,-46.58502 -23.19369,-46.58563 -23.19339)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'rosario'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'São João das Pitas', 'sao-joao-das-pitas', 'sp-atibaia-sao-joao-das-pitas', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5378 -23.08865,-46.53893 -23.09036,-46.53923 -23.09229,-46.5419 -23.09333,-46.54455 -23.09363,-46.55048 -23.09803,-46.55223 -23.09606,-46.55324 -23.0942,-46.55309 -23.09286,-46.55235 -23.09189,-46.55044 -23.09065,-46.55001 -23.08917,-46.5504 -23.0866,-46.55144 -23.08482,-46.55177 -23.08305,-46.55164 -23.08184,-46.55274 -23.08051,-46.55288 -23.07958,-46.55226 -23.07842,-46.55243 -23.07682,-46.55136 -23.07471,-46.54977 -23.07538,-46.54652 -23.07566,-46.54342 -23.07483,-46.53794 -23.07417,-46.53732 -23.07451,-46.53597 -23.07648,-46.53568 -23.0776,-46.53611 -23.0784,-46.53494 -23.08037,-46.5353 -23.08204,-46.53759 -23.08494,-46.53814 -23.08727,-46.5378 -23.08865)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'sao-joao-das-pitas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'São Roque', 'sao-roque', 'sp-atibaia-sao-roque', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.66664 -23.11971,-46.6655 -23.11869,-46.66521 -23.11794,-46.66036 -23.11477,-46.66059 -23.11343,-46.66032 -23.11266,-46.65905 -23.11091,-46.65717 -23.10962,-46.65608 -23.10763,-46.65469 -23.10645,-46.65176 -23.1073,-46.65097 -23.10687,-46.64974 -23.10398,-46.64867 -23.10311,-46.64807 -23.10148,-46.64774 -23.10708,-46.64624 -23.10727,-46.64377 -23.10981,-46.63725 -23.11761,-46.63502 -23.12192,-46.6329 -23.12378,-46.63103 -23.12425,-46.63042 -23.12524,-46.63224 -23.12658,-46.6348 -23.12733,-46.6385 -23.12945,-46.64045 -23.13158,-46.64223 -23.13281,-46.64325 -23.1342,-46.64342 -23.13555,-46.64266 -23.13673,-46.64226 -23.13893,-46.64201 -23.14778,-46.64308 -23.14894,-46.64301 -23.15006,-46.64352 -23.15106,-46.64436 -23.15157,-46.64279 -23.15488,-46.64337 -23.15646,-46.63934 -23.15929,-46.6402 -23.15913,-46.64108 -23.15947,-46.64636 -23.16209,-46.654 -23.1639,-46.654 -23.16161,-46.65476 -23.16084,-46.65734 -23.16092,-46.65836 -23.1601,-46.65835 -23.15908,-46.65927 -23.15774,-46.66191 -23.15785,-46.66244 -23.15756,-46.66426 -23.15483,-46.66324 -23.15203,-46.66432 -23.15076,-46.66688 -23.14973,-46.66792 -23.14663,-46.67033 -23.14181,-46.6707 -23.13796,-46.67188 -23.13632,-46.67189 -23.13052,-46.67255 -23.12879,-46.67358 -23.12758,-46.67351 -23.12506,-46.67478 -23.12264,-46.67363 -23.12003,-46.67381 -23.11464,-46.6719 -23.11592,-46.67 -23.11649,-46.66946 -23.11756,-46.66802 -23.11871,-46.66719 -23.11874,-46.66664 -23.11971)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'sao-roque'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Tanque', 'tanque', 'sp-atibaia-tanque', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56601 -23.07571,-46.56618 -23.07496,-46.56768 -23.07415,-46.56767 -23.07311,-46.56918 -23.07109,-46.57132 -23.07062,-46.57461 -23.07261,-46.57893 -23.07212,-46.57915 -23.07177,-46.57867 -23.07087,-46.57951 -23.07106,-46.5811 -23.0705,-46.5819 -23.06715,-46.58336 -23.06579,-46.58494 -23.06508,-46.58568 -23.06378,-46.58627 -23.06386,-46.58662 -23.06342,-46.58849 -23.05818,-46.58816 -23.05528,-46.59036 -23.05239,-46.5905 -23.05017,-46.59476 -23.04752,-46.5924 -23.04422,-46.59364 -23.04319,-46.59388 -23.0416,-46.59526 -23.04035,-46.59537 -23.03902,-46.598 -23.03755,-46.59798 -23.03668,-46.59577 -23.03571,-46.59583 -23.03442,-46.60293 -23.03139,-46.61148 -23.02965,-46.61072 -23.02835,-46.60911 -23.02715,-46.60905 -23.02566,-46.60786 -23.0246,-46.60585 -23.02168,-46.60579 -23.01824,-46.60464 -23.01794,-46.6005 -23.01813,-46.59938 -23.01875,-46.59836 -23.02001,-46.59726 -23.02032,-46.59568 -23.01994,-46.59419 -23.0201,-46.59317 -23.01961,-46.59196 -23.01995,-46.58972 -23.01836,-46.58779 -23.01804,-46.58678 -23.01835,-46.58546 -23.01994,-46.58372 -23.01993,-46.58321 -23.0208,-46.58254 -23.02096,-46.58182 -23.02059,-46.58095 -23.01866,-46.57977 -23.01808,-46.5791 -23.01863,-46.57961 -23.02092,-46.57904 -23.02454,-46.57737 -23.02499,-46.57471 -23.02944,-46.57373 -23.02983,-46.57326 -23.03039,-46.5733 -23.03098,-46.57133 -23.0325,-46.57081 -23.0342,-46.56894 -23.03452,-46.56818 -23.03534,-46.56807 -23.03616,-46.56875 -23.0365,-46.56899 -23.03824,-46.56879 -23.04078,-46.56771 -23.04184,-46.56827 -23.04332,-46.56766 -23.04403,-46.56643 -23.04446,-46.56588 -23.04619,-46.5653 -23.0465,-46.56304 -23.04546,-46.56224 -23.04417,-46.5617 -23.042,-46.55977 -23.04033,-46.5571 -23.03672,-46.55312 -23.03364,-46.55156 -23.0334,-46.54856 -23.03418,-46.5467 -23.03355,-46.54642 -23.03309,-46.54348 -23.0316,-46.54215 -23.03153,-46.54108 -23.03082,-46.53941 -23.02861,-46.53648 -23.02594,-46.53568 -23.02647,-46.53347 -23.02698,-46.53077 -23.02854,-46.52839 -23.03159,-46.52751 -23.03345,-46.52957 -23.03456,-46.5305 -23.036,-46.53185 -23.03646,-46.5329 -23.03628,-46.53466 -23.03768,-46.53558 -23.04132,-46.53625 -23.04203,-46.53659 -23.04336,-46.53763 -23.04437,-46.53732 -23.04569,-46.53628 -23.04676,-46.53549 -23.04875,-46.53314 -23.05212,-46.53263 -23.05536,-46.53293 -23.05795,-46.53378 -23.05879,-46.5358 -23.05949,-46.5394 -23.05892,-46.54165 -23.05789,-46.54286 -23.05877,-46.54316 -23.05965,-46.54316 -23.06163,-46.54428 -23.06378,-46.54455 -23.06529,-46.54312 -23.06773,-46.54183 -23.06912,-46.54121 -23.07239,-46.54016 -23.07377,-46.53911 -23.07418,-46.54652 -23.07566,-46.54977 -23.07538,-46.55136 -23.07471,-46.5565 -23.07609,-46.55812 -23.076,-46.55863 -23.07538,-46.5598 -23.07575,-46.56162 -23.07515,-46.56455 -23.0761,-46.56564 -23.07569,-46.56566 -23.07526,-46.56601 -23.07571)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'tanque'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Usina', 'usina', 'sp-atibaia-usina', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.64807 -23.10148,-46.64785 -23.09838,-46.65118 -23.09673,-46.65035 -23.09356,-46.65094 -23.09225,-46.6526 -23.09274,-46.65588 -23.09238,-46.66 -23.0898,-46.66061 -23.08848,-46.65862 -23.08387,-46.65693 -23.08227,-46.655 -23.08223,-46.65328 -23.08118,-46.65191 -23.08139,-46.64791 -23.07696,-46.64925 -23.07567,-46.65218 -23.0801,-46.65232 -23.07958,-46.65677 -23.07755,-46.65989 -23.081,-46.66291 -23.07905,-46.66533 -23.07869,-46.6649 -23.07506,-46.66415 -23.07523,-46.6623 -23.07207,-46.66088 -23.07254,-46.66061 -23.07106,-46.66146 -23.06965,-46.66042 -23.0679,-46.65695 -23.06725,-46.65634 -23.06667,-46.65487 -23.06745,-46.65292 -23.06767,-46.65147 -23.06839,-46.65097 -23.06896,-46.65076 -23.07104,-46.64929 -23.07178,-46.6485 -23.07156,-46.64694 -23.07211,-46.64758 -23.07311,-46.64613 -23.07343,-46.64557 -23.07297,-46.64475 -23.07337,-46.64422 -23.07411,-46.64369 -23.07626,-46.64234 -23.07629,-46.64229 -23.07541,-46.64046 -23.07554,-46.6383 -23.07774,-46.63928 -23.07837,-46.63912 -23.07945,-46.63778 -23.0808,-46.63702 -23.08069,-46.63671 -23.08113,-46.63687 -23.08338,-46.63711 -23.08373,-46.63804 -23.08384,-46.63821 -23.08427,-46.63755 -23.08502,-46.63621 -23.08515,-46.63602 -23.08549,-46.63593 -23.08809,-46.63541 -23.08909,-46.63555 -23.09,-46.63511 -23.09068,-46.63489 -23.09238,-46.63628 -23.09299,-46.63593 -23.09437,-46.63233 -23.09554,-46.63143 -23.09674,-46.62867 -23.09697,-46.62675 -23.09857,-46.62655 -23.09973,-46.62479 -23.1002,-46.62346 -23.09984,-46.62296 -23.10236,-46.62203 -23.1031,-46.62123 -23.10451,-46.62083 -23.10615,-46.62212 -23.10809,-46.62243 -23.10971,-46.62142 -23.10997,-46.61915 -23.10977,-46.62045 -23.11082,-46.62162 -23.1126,-46.62178 -23.11731,-46.6209 -23.11928,-46.62488 -23.12239,-46.62538 -23.12366,-46.62725 -23.12463,-46.63042 -23.12524,-46.63122 -23.12413,-46.63204 -23.12417,-46.63326 -23.12355,-46.63549 -23.12125,-46.63801 -23.11657,-46.64377 -23.10981,-46.64624 -23.10727,-46.64774 -23.10708,-46.64807 -23.10148)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'usina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Atibaia', 'atibaia', 'Vila das Palmeiras', 'vila-das-palmeiras', 'sp-atibaia-vila-das-palmeiras', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'atibaia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.61555 -23.22767,-46.61454 -23.23009,-46.61475 -23.23142,-46.61555 -23.23214,-46.61604 -23.23175,-46.6179 -23.23182,-46.61987 -23.23041,-46.62108 -23.22862,-46.62198 -23.22813,-46.62606 -23.22727,-46.62759 -23.22631,-46.62781 -23.22479,-46.6266 -23.22324,-46.62634 -23.22245,-46.625 -23.22147,-46.62523 -23.22091,-46.62431 -23.22032,-46.62127 -23.22192,-46.61973 -23.22479,-46.61696 -23.22702,-46.61555 -23.22767)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'atibaia' AND n.slug = 'vila-das-palmeiras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Barueri (3505708) — 16 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'barueri', 'Barueri', '/maps/sp-barueri.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Aldeia', 'aldeia', 'sp-barueri-aldeia', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86295 -23.51412,-46.86453 -23.5131,-46.86503 -23.51219,-46.86464 -23.51027,-46.86375 -23.50919,-46.86365 -23.50843,-46.86412 -23.50724,-46.86317 -23.5065,-46.85987 -23.50566,-46.85695 -23.50866,-46.85389 -23.51025,-46.83848 -23.51062,-46.83921 -23.51111,-46.84008 -23.51264,-46.84131 -23.51385,-46.84455 -23.51559,-46.84699 -23.51616,-46.85412 -23.51651,-46.85296 -23.51424,-46.85312 -23.51304,-46.85384 -23.51256,-46.85514 -23.51264,-46.85761 -23.51392,-46.85953 -23.5144,-46.86135 -23.51449,-46.86295 -23.51412)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'aldeia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Aldeia da Serra', 'aldeia-da-serra', 'sp-barueri-aldeia-da-serra', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.95995 -23.50155,-46.96221 -23.49957,-46.96525 -23.49836,-46.96525 -23.49648,-46.96428 -23.49478,-46.96333 -23.49466,-46.96349 -23.49373,-46.96151 -23.4926,-46.96057 -23.49289,-46.95727 -23.49134,-46.95572 -23.48948,-46.95648 -23.48781,-46.95573 -23.48727,-46.95603 -23.48545,-46.9551 -23.48536,-46.95419 -23.48614,-46.95332 -23.48498,-46.95336 -23.48384,-46.94872 -23.48515,-46.94713 -23.4849,-46.94468 -23.48624,-46.94411 -23.48783,-46.94334 -23.48757,-46.94254 -23.48621,-46.94176 -23.48656,-46.94166 -23.48711,-46.9422 -23.48758,-46.94181 -23.48831,-46.94273 -23.48887,-46.94283 -23.49012,-46.94314 -23.49027,-46.94238 -23.49108,-46.94228 -23.49261,-46.94201 -23.49358,-46.94118 -23.49423,-46.9357 -23.49566,-46.93433 -23.49546,-46.93307 -23.49628,-46.92942 -23.49721,-46.92605 -23.49977,-46.92427 -23.50053,-46.9247 -23.50221,-46.92662 -23.50382,-46.92663 -23.50473,-46.92748 -23.5057,-46.92938 -23.51081,-46.92935 -23.51319,-46.92956 -23.51283,-46.93124 -23.51309,-46.93276 -23.51277,-46.94183 -23.50756,-46.94388 -23.50761,-46.94558 -23.50466,-46.94797 -23.50533,-46.94933 -23.50448,-46.95165 -23.50468,-46.95246 -23.50548,-46.95495 -23.5046,-46.95623 -23.50352,-46.95859 -23.50316,-46.95995 -23.50155)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'aldeia-da-serra'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Alphaville', 'alphaville', 'sp-barueri-alphaville', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8497 -23.48179,-46.84866 -23.48092,-46.84708 -23.48178,-46.84647 -23.48276,-46.84425 -23.48183,-46.84169 -23.48299,-46.84077 -23.4828,-46.83977 -23.48335,-46.83886 -23.48254,-46.83715 -23.48284,-46.83543 -23.48449,-46.83717 -23.48612,-46.83719 -23.48657,-46.83332 -23.48804,-46.83392 -23.4884,-46.83477 -23.492,-46.8345 -23.49262,-46.84005 -23.49124,-46.84121 -23.49292,-46.84276 -23.5001,-46.84446 -23.49952,-46.84507 -23.50297,-46.84634 -23.50287,-46.84655 -23.50483,-46.84715 -23.50449,-46.84732 -23.50545,-46.8484 -23.5056,-46.84839 -23.50614,-46.84721 -23.50651,-46.84701 -23.50728,-46.85156 -23.50873,-46.85222 -23.50981,-46.85356 -23.50955,-46.85389 -23.51025,-46.85695 -23.50866,-46.86023 -23.50503,-46.8606 -23.50191,-46.86102 -23.50111,-46.86445 -23.49899,-46.86599 -23.49732,-46.86618 -23.49338,-46.8668 -23.49125,-46.86825 -23.48965,-46.87324 -23.48663,-46.87762 -23.48008,-46.87156 -23.47831,-46.86973 -23.47738,-46.86795 -23.47812,-46.86794 -23.47882,-46.86723 -23.47933,-46.86627 -23.47937,-46.86517 -23.48127,-46.86306 -23.48114,-46.86148 -23.48293,-46.85319 -23.48398,-46.85013 -23.48259,-46.8497 -23.48179)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'alphaville'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Altos', 'altos', 'sp-barueri-altos', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.90391 -23.50093,-46.90102 -23.50155,-46.90075 -23.50242,-46.8993 -23.503,-46.894 -23.50253,-46.88841 -23.50255,-46.88787 -23.50281,-46.88829 -23.50355,-46.88783 -23.50448,-46.88792 -23.50564,-46.89957 -23.50705,-46.91453 -23.51139,-46.91818 -23.51272,-46.92094 -23.5142,-46.92185 -23.51401,-46.92339 -23.51296,-46.92397 -23.51425,-46.92521 -23.51455,-46.92935 -23.51319,-46.92945 -23.51176,-46.92748 -23.5057,-46.92663 -23.50473,-46.92668 -23.50391,-46.92475 -23.50229,-46.92427 -23.50053,-46.92605 -23.49977,-46.92942 -23.49721,-46.93366 -23.49594,-46.93433 -23.49546,-46.93563 -23.49566,-46.93737 -23.49535,-46.93847 -23.49477,-46.94069 -23.49442,-46.94192 -23.49369,-46.94245 -23.49214,-46.94238 -23.49108,-46.94314 -23.49027,-46.94283 -23.49012,-46.94273 -23.48887,-46.94183 -23.48835,-46.9422 -23.48758,-46.94159 -23.48692,-46.94254 -23.48621,-46.94182 -23.48596,-46.9397 -23.48628,-46.93857 -23.48724,-46.93658 -23.48784,-46.93532 -23.48712,-46.93244 -23.48685,-46.9311 -23.48734,-46.9302 -23.48834,-46.92843 -23.48794,-46.92545 -23.48879,-46.92404 -23.48869,-46.91971 -23.48707,-46.91791 -23.48793,-46.91542 -23.48809,-46.9147 -23.48864,-46.91458 -23.48976,-46.91538 -23.49484,-46.90941 -23.49594,-46.90391 -23.50093)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'altos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Belval', 'belval', 'sp-barueri-belval', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88952 -23.51036,-46.88893 -23.51251,-46.88975 -23.51705,-46.89161 -23.51686,-46.89264 -23.51764,-46.89423 -23.51977,-46.89522 -23.52209,-46.89527 -23.52454,-46.89607 -23.52426,-46.897 -23.52493,-46.89769 -23.52428,-46.89831 -23.52451,-46.89993 -23.52394,-46.90152 -23.52249,-46.90344 -23.51941,-46.90573 -23.5203,-46.9072 -23.52002,-46.90837 -23.52148,-46.91043 -23.52155,-46.91324 -23.52017,-46.91442 -23.51857,-46.91442 -23.51672,-46.91525 -23.51453,-46.91519 -23.51247,-46.91704 -23.5124,-46.91403 -23.51123,-46.89922 -23.50696,-46.88792 -23.50564,-46.88843 -23.5073,-46.88825 -23.50931,-46.88952 -23.51036)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'belval'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Boa Vista', 'boa-vista', 'sp-barueri-boa-vista', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86164 -23.50064,-46.86074 -23.50145,-46.86023 -23.50465,-46.87684 -23.5048,-46.87833 -23.50372,-46.87859 -23.50285,-46.87801 -23.50008,-46.87614 -23.49722,-46.87614 -23.4963,-46.87531 -23.49602,-46.87269 -23.49546,-46.87216 -23.49441,-46.87129 -23.49389,-46.86952 -23.49508,-46.87022 -23.49529,-46.87092 -23.49653,-46.86857 -23.49552,-46.86619 -23.49598,-46.86599 -23.49732,-46.86525 -23.4983,-46.86164 -23.50064)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'boa-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Califórnia', 'california', 'sp-barueri-california', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88071 -23.5035,-46.88506 -23.50459,-46.88596 -23.50437,-46.88857 -23.50252,-46.8999 -23.50291,-46.90077 -23.5024,-46.90102 -23.50155,-46.90391 -23.50093,-46.90941 -23.49594,-46.91538 -23.49484,-46.91458 -23.48976,-46.91383 -23.49063,-46.91191 -23.49141,-46.90928 -23.49129,-46.90611 -23.49057,-46.90064 -23.49156,-46.89949 -23.4914,-46.89898 -23.49107,-46.89889 -23.49049,-46.89733 -23.49006,-46.89268 -23.49057,-46.88685 -23.4931,-46.88662 -23.49269,-46.88473 -23.49342,-46.88256 -23.49546,-46.87862 -23.49647,-46.87881 -23.49679,-46.87821 -23.49835,-46.87693 -23.49829,-46.87801 -23.50008,-46.87855 -23.50336,-46.87684 -23.5048,-46.87796 -23.50516,-46.88107 -23.50518,-46.87905 -23.50442,-46.87967 -23.5037,-46.88071 -23.5035)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'california'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Centro', 'centro', 'sp-barueri-centro', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87816 -23.51295,-46.88638 -23.51022,-46.88816 -23.51084,-46.88893 -23.51251,-46.88952 -23.51036,-46.88825 -23.50931,-46.88843 -23.5073,-46.88779 -23.50469,-46.88829 -23.50355,-46.88787 -23.50281,-46.88565 -23.50449,-46.88464 -23.50456,-46.88071 -23.5035,-46.87926 -23.50394,-46.87908 -23.50448,-46.88107 -23.50518,-46.87796 -23.50516,-46.87684 -23.5048,-46.86221 -23.50456,-46.86023 -23.50465,-46.85987 -23.50566,-46.86391 -23.50688,-46.86375 -23.50919,-46.8648 -23.51073,-46.86503 -23.51219,-46.86474 -23.51289,-46.86502 -23.51321,-46.86668 -23.51038,-46.8685 -23.50962,-46.8699 -23.51003,-46.87257 -23.51226,-46.87816 -23.51295)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Cruz Preta', 'cruz-preta', 'sp-barueri-cruz-preta', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86741 -23.49041,-46.86638 -23.49224,-46.86619 -23.49598,-46.86857 -23.49552,-46.87092 -23.49653,-46.87022 -23.49529,-46.86952 -23.49508,-46.87129 -23.49389,-46.87216 -23.49441,-46.87269 -23.49546,-46.87611 -23.49626,-46.87604 -23.49701,-46.87693 -23.49829,-46.87821 -23.49835,-46.87881 -23.49679,-46.87862 -23.49647,-46.88256 -23.49546,-46.88473 -23.49342,-46.88341 -23.49202,-46.88053 -23.49323,-46.88121 -23.49173,-46.88082 -23.49003,-46.87885 -23.48996,-46.87899 -23.4904,-46.87964 -23.49026,-46.87979 -23.49091,-46.8787 -23.49113,-46.8778 -23.48834,-46.87807 -23.487,-46.8777 -23.48471,-46.87855 -23.48435,-46.88109 -23.48431,-46.884 -23.48186,-46.88668 -23.48201,-46.88847 -23.48154,-46.88887 -23.48085,-46.88839 -23.47917,-46.88873 -23.47551,-46.88836 -23.47469,-46.88612 -23.47401,-46.88539 -23.47296,-46.88099 -23.47234,-46.87917 -23.47083,-46.87854 -23.47239,-46.87923 -23.47636,-46.87871 -23.47883,-46.8771 -23.48055,-46.87324 -23.48663,-46.86741 -23.49041)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'cruz-preta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Engenho Novo', 'engenho-novo', 'sp-barueri-engenho-novo', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88662 -23.49269,-46.88685 -23.4931,-46.89268 -23.49057,-46.89733 -23.49006,-46.89889 -23.49049,-46.89878 -23.48986,-46.89618 -23.48613,-46.89659 -23.485,-46.8931 -23.48405,-46.88867 -23.48413,-46.88903 -23.48088,-46.88875 -23.48011,-46.88887 -23.48105,-46.88844 -23.48156,-46.88652 -23.48204,-46.88429 -23.48182,-46.88369 -23.48212,-46.88109 -23.48431,-46.87855 -23.48435,-46.8777 -23.48471,-46.87807 -23.487,-46.87783 -23.48845,-46.8787 -23.49113,-46.87979 -23.49091,-46.87964 -23.49026,-46.87899 -23.4904,-46.87885 -23.48996,-46.88082 -23.49003,-46.88121 -23.49173,-46.88053 -23.49323,-46.88341 -23.49202,-46.88473 -23.49342,-46.88662 -23.49269)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'engenho-novo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Fazenda Militar', 'fazenda-militar', 'sp-barueri-fazenda-militar', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86611 -23.52842,-46.86995 -23.52883,-46.87256 -23.53193,-46.87371 -23.53102,-46.87563 -23.53144,-46.87684 -23.53225,-46.87992 -23.53122,-46.87919 -23.52972,-46.8793 -23.52787,-46.87805 -23.52601,-46.87819 -23.52385,-46.87941 -23.52278,-46.88486 -23.5199,-46.88751 -23.51773,-46.88975 -23.51705,-46.88884 -23.51202,-46.88799 -23.51071,-46.88623 -23.51023,-46.87914 -23.51286,-46.87621 -23.51288,-46.87257 -23.51226,-46.8699 -23.51003,-46.86832 -23.50963,-46.86668 -23.51038,-46.86502 -23.51321,-46.86474 -23.51289,-46.86295 -23.51412,-46.86135 -23.51449,-46.85953 -23.5144,-46.85433 -23.51251,-46.85348 -23.51274,-46.85295 -23.51348,-46.85296 -23.51424,-46.85412 -23.51651,-46.85498 -23.517,-46.85537 -23.51812,-46.8563 -23.51853,-46.85699 -23.52,-46.85886 -23.52085,-46.86015 -23.52245,-46.8601 -23.52325,-46.86162 -23.52194,-46.86293 -23.52275,-46.86241 -23.5231,-46.86227 -23.52434,-46.86261 -23.5251,-46.86152 -23.52594,-46.86053 -23.52613,-46.86029 -23.52663,-46.86056 -23.52737,-46.86251 -23.5279,-46.86406 -23.52711,-46.86514 -23.52888,-46.86611 -23.52842)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'fazenda-militar'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Jubran', 'jubran', 'sp-barueri-jubran', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.83332 -23.48804,-46.83706 -23.48664,-46.8372 -23.48617,-46.83543 -23.48449,-46.8341 -23.48446,-46.83331 -23.48348,-46.83224 -23.48344,-46.83199 -23.48264,-46.82939 -23.48232,-46.82865 -23.48184,-46.82707 -23.4824,-46.82643 -23.4817,-46.82453 -23.48139,-46.82417 -23.4809,-46.82236 -23.48161,-46.82162 -23.48141,-46.82083 -23.48049,-46.82033 -23.48139,-46.81958 -23.48225,-46.82234 -23.48594,-46.82912 -23.49235,-46.82881 -23.4936,-46.82948 -23.49547,-46.82999 -23.49537,-46.83033 -23.49579,-46.83032 -23.49664,-46.8324 -23.50298,-46.83702 -23.50175,-46.8372 -23.50372,-46.83632 -23.50382,-46.8364 -23.50559,-46.83667 -23.50558,-46.83674 -23.50693,-46.83799 -23.50684,-46.83848 -23.51062,-46.85389 -23.51025,-46.85356 -23.50955,-46.85222 -23.50981,-46.85156 -23.50873,-46.84701 -23.50728,-46.84705 -23.50666,-46.84839 -23.50614,-46.8484 -23.5056,-46.84732 -23.50545,-46.84715 -23.50449,-46.84655 -23.50483,-46.84634 -23.50287,-46.84507 -23.50297,-46.84446 -23.49952,-46.84276 -23.5001,-46.84104 -23.49259,-46.84005 -23.49124,-46.8345 -23.49262,-46.83477 -23.492,-46.83392 -23.4884,-46.83332 -23.48804)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'jubran'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Mutinga', 'mutinga', 'sp-barueri-mutinga', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80931 -23.50521,-46.80812 -23.50719,-46.80845 -23.50995,-46.8103 -23.51247,-46.81555 -23.51524,-46.81776 -23.51314,-46.81696 -23.51297,-46.8164 -23.51181,-46.8174 -23.5109,-46.8172 -23.50964,-46.82155 -23.50905,-46.82172 -23.50845,-46.82148 -23.50282,-46.82058 -23.50046,-46.81905 -23.49878,-46.81211 -23.49325,-46.81246 -23.49212,-46.81456 -23.48905,-46.81601 -23.48829,-46.81568 -23.48611,-46.81397 -23.48605,-46.8135 -23.48468,-46.81259 -23.48441,-46.81057 -23.48553,-46.80824 -23.4847,-46.80688 -23.48213,-46.80711 -23.48063,-46.80645 -23.4789,-46.80669 -23.47811,-46.80655 -23.47617,-46.80546 -23.47452,-46.80248 -23.4733,-46.80069 -23.47036,-46.79991 -23.47085,-46.79953 -23.47138,-46.79975 -23.47413,-46.79873 -23.47676,-46.80129 -23.47859,-46.80176 -23.4807,-46.80141 -23.48195,-46.80026 -23.48258,-46.79975 -23.48369,-46.80038 -23.48414,-46.8004 -23.48476,-46.80161 -23.48473,-46.80433 -23.48595,-46.80558 -23.48863,-46.80542 -23.49015,-46.80692 -23.49308,-46.80904 -23.4946,-46.80948 -23.49571,-46.81122 -23.49711,-46.81222 -23.49906,-46.81211 -23.50157,-46.81106 -23.50229,-46.81029 -23.50417,-46.80931 -23.50521)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'mutinga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Silveira', 'silveira', 'sp-barueri-silveira', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88201 -23.53309,-46.88053 -23.53328,-46.88012 -23.53638,-46.8805 -23.53765,-46.88222 -23.54037,-46.88448 -23.54141,-46.88403 -23.54666,-46.88478 -23.54751,-46.88735 -23.5487,-46.88821 -23.55075,-46.88895 -23.55152,-46.89105 -23.54977,-46.89095 -23.54774,-46.89006 -23.54549,-46.8907 -23.54457,-46.89053 -23.5434,-46.89268 -23.54035,-46.89459 -23.53926,-46.89452 -23.53813,-46.89316 -23.53476,-46.89218 -23.53381,-46.89178 -23.53149,-46.89337 -23.52865,-46.89411 -23.5258,-46.89527 -23.52454,-46.89523 -23.52216,-46.89423 -23.51977,-46.89264 -23.51764,-46.8915 -23.5168,-46.88751 -23.51773,-46.88486 -23.5199,-46.87941 -23.52278,-46.87819 -23.52385,-46.87801 -23.52581,-46.8793 -23.52787,-46.87922 -23.52981,-46.87992 -23.53122,-46.88176 -23.53027,-46.88208 -23.53139,-46.88125 -23.5321,-46.88261 -23.53192,-46.88243 -23.53304,-46.88201 -23.53309)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'silveira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Tamboré', 'tambore', 'sp-barueri-tambore', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8337 -23.51166,-46.83563 -23.5108,-46.83848 -23.51062,-46.83799 -23.50684,-46.83674 -23.50693,-46.83667 -23.50558,-46.8364 -23.50559,-46.83632 -23.50382,-46.8372 -23.50372,-46.83702 -23.50175,-46.8324 -23.50298,-46.83032 -23.49664,-46.83033 -23.49579,-46.82999 -23.49537,-46.82948 -23.49547,-46.82881 -23.4936,-46.82912 -23.49235,-46.82234 -23.48594,-46.81958 -23.48225,-46.81665 -23.4828,-46.81637 -23.48338,-46.81516 -23.48389,-46.81455 -23.48619,-46.81565 -23.48607,-46.81603 -23.48824,-46.81456 -23.48905,-46.81246 -23.49212,-46.81211 -23.49325,-46.81987 -23.49954,-46.82114 -23.50151,-46.82148 -23.50282,-46.82182 -23.50721,-46.82155 -23.50905,-46.8172 -23.50964,-46.8174 -23.5109,-46.8164 -23.51181,-46.81696 -23.51297,-46.81776 -23.51314,-46.81555 -23.51524,-46.81429 -23.5147,-46.81698 -23.51792,-46.81753 -23.51951,-46.81739 -23.52072,-46.81804 -23.52045,-46.81952 -23.52179,-46.82145 -23.52174,-46.82233 -23.52101,-46.82325 -23.51881,-46.82818 -23.51721,-46.83224 -23.51399,-46.8322 -23.51268,-46.8337 -23.51166)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'tambore'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Votupoca', 'votupoca', 'sp-barueri-votupoca', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87256 -23.53193,-46.86985 -23.52879,-46.86617 -23.52841,-46.86522 -23.52893,-46.86406 -23.52711,-46.86188 -23.52794,-46.86056 -23.52737,-46.86029 -23.52663,-46.86007 -23.52698,-46.86017 -23.52905,-46.86219 -23.53006,-46.86249 -23.53061,-46.86192 -23.532,-46.86072 -23.53283,-46.86195 -23.53467,-46.86129 -23.53539,-46.86148 -23.53581,-46.86078 -23.53707,-46.86209 -23.53743,-46.86211 -23.53875,-46.86269 -23.53976,-46.86172 -23.54041,-46.86212 -23.54145,-46.8629 -23.54193,-46.86221 -23.54283,-46.86194 -23.54497,-46.86063 -23.54484,-46.86476 -23.54637,-46.86614 -23.5472,-46.86713 -23.54835,-46.86978 -23.54857,-46.8731 -23.55052,-46.87557 -23.54945,-46.87573 -23.54872,-46.87636 -23.54846,-46.87755 -23.54885,-46.88044 -23.55097,-46.88144 -23.55243,-46.88576 -23.55332,-46.888 -23.55246,-46.88895 -23.55152,-46.88821 -23.55075,-46.88735 -23.5487,-46.88478 -23.54751,-46.88403 -23.54666,-46.88461 -23.54184,-46.88421 -23.54118,-46.88222 -23.54037,-46.88056 -23.53781,-46.88012 -23.53638,-46.88053 -23.53303,-46.87992 -23.53122,-46.87684 -23.53225,-46.87563 -23.53144,-46.87371 -23.53102,-46.87256 -23.53193)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'votupoca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Bauru (3506003) — 12 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'bauru', 'Bauru', '/maps/sp-bauru.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bauru', 'bauru', 'Bacia do Córrego Água Comprida', 'bacia-do-corrego-agua-comprida', 'sp-bauru-bacia-do-corrego-agua-comprida', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bauru', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.02275 -22.33144,-49.02275 -22.33333,-49.01853 -22.33685,-49.04086 -22.36217,-49.05665 -22.31033,-49.05262 -22.31009,-49.04948 -22.30951,-49.04712 -22.308,-49.0466 -22.30666,-49.04353 -22.3064,-49.03942 -22.30516,-49.03539 -22.30479,-49.03523 -22.30505,-49.03563 -22.30521,-49.0352 -22.30639,-49.03572 -22.30808,-49.03522 -22.30873,-49.03565 -22.31014,-49.03493 -22.31141,-49.03527 -22.31267,-49.036 -22.31328,-49.03632 -22.31426,-49.03384 -22.31392,-49.02931 -22.3126,-49.02777 -22.31812,-49.0288 -22.31838,-49.02869 -22.3188,-49.02763 -22.31863,-49.02761 -22.31995,-49.02453 -22.32024,-49.02515 -22.32669,-49.02234 -22.32674,-49.02275 -22.33144)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bauru' AND n.slug = 'bacia-do-corrego-agua-comprida'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bauru', 'bauru', 'Bacia do Córrego Água da Forquilha', 'bacia-do-corrego-agua-da-forquilha', 'sp-bauru-bacia-do-corrego-agua-da-forquilha', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bauru', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.08734 -22.33546,-49.08562 -22.3351,-49.08597 -22.33352,-49.08538 -22.33114,-49.08403 -22.32912,-49.0839 -22.32943,-49.08287 -22.32945,-49.083 -22.33307,-49.08098 -22.33633,-49.07954 -22.34246,-49.07775 -22.34472,-49.08394 -22.35045,-49.08507 -22.35134,-49.08465 -22.35175,-49.08529 -22.35238,-49.08516 -22.35272,-49.08731 -22.3548,-49.07507 -22.36236,-49.07541 -22.36403,-49.0758 -22.36463,-49.09078 -22.36416,-49.0924 -22.37026,-49.09466 -22.37207,-49.0992 -22.36654,-49.09976 -22.36539,-49.10073 -22.36618,-49.10227 -22.36405,-49.10109 -22.36324,-49.1005 -22.3609,-49.09933 -22.36119,-49.09401 -22.34367,-49.09185 -22.34321,-49.09239 -22.34088,-49.09158 -22.33998,-49.09129 -22.34056,-49.08893 -22.34006,-49.08913 -22.33925,-49.08824 -22.33909,-49.08886 -22.33637,-49.08776 -22.33469,-49.08734 -22.33546)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bauru' AND n.slug = 'bacia-do-corrego-agua-da-forquilha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bauru', 'bauru', 'Bacia do Córrego Água da Grama', 'bacia-do-corrego-agua-da-grama', 'sp-bauru-bacia-do-corrego-agua-da-grama', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bauru', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.10015 -22.30416,-49.09733 -22.30546,-49.09756 -22.30795,-49.0919 -22.30849,-49.09202 -22.31022,-49.09313 -22.31403,-49.08975 -22.31521,-49.08962 -22.31487,-49.08619 -22.31581,-49.08594 -22.31499,-49.0771 -22.31732,-49.07569 -22.31807,-49.07524 -22.31914,-49.07706 -22.32054,-49.0768 -22.3208,-49.07756 -22.32191,-49.07729 -22.32282,-49.07809 -22.32301,-49.08183 -22.32896,-49.08176 -22.3295,-49.0839 -22.32943,-49.08403 -22.32912,-49.08532 -22.33103,-49.08576 -22.33095,-49.08605 -22.33195,-49.08701 -22.33014,-49.0868 -22.32972,-49.08845 -22.32874,-49.08793 -22.32797,-49.08957 -22.32696,-49.08853 -22.32543,-49.08935 -22.32493,-49.08989 -22.32572,-49.09074 -22.32522,-49.09231 -22.32752,-49.09313 -22.32704,-49.09261 -22.32626,-49.09429 -22.32529,-49.09588 -22.3276,-49.09523 -22.32799,-49.10063 -22.32937,-49.10144 -22.33047,-49.10716 -22.33192,-49.10828 -22.33179,-49.10783 -22.33331,-49.11541 -22.33493,-49.11706 -22.33794,-49.1185 -22.33799,-49.11853 -22.3359,-49.11883 -22.33532,-49.11955 -22.33574,-49.12179 -22.33148,-49.11918 -22.33044,-49.12091 -22.32967,-49.12976 -22.33086,-49.12993 -22.32924,-49.12472 -22.32801,-49.12525 -22.3277,-49.1274 -22.32792,-49.12805 -22.32535,-49.12963 -22.32373,-49.12913 -22.32286,-49.12936 -22.32274,-49.13345 -22.32311,-49.13456 -22.32359,-49.13556 -22.32448,-49.13745 -22.32781,-49.13911 -22.32699,-49.13819 -22.32533,-49.13861 -22.3251,-49.13723 -22.32301,-49.13804 -22.3225,-49.13877 -22.32273,-49.13882 -22.3223,-49.13716 -22.31894,-49.13974 -22.31762,-49.13989 -22.31609,-49.14143 -22.31579,-49.13835 -22.31591,-49.13509 -22.31478,-49.10701 -22.29545,-49.10716 -22.29648,-49.10907 -22.29889,-49.108 -22.29963,-49.10862 -22.30046,-49.10729 -22.30268,-49.10678 -22.30203,-49.10521 -22.30305,-49.10465 -22.30229,-49.10344 -22.30337,-49.10187 -22.3034,-49.10015 -22.30416)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bauru' AND n.slug = 'bacia-do-corrego-agua-da-grama'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bauru', 'bauru', 'Bacia do Córrego Água da Ressaca', 'bacia-do-corrego-agua-da-ressaca', 'sp-bauru-bacia-do-corrego-agua-da-ressaca', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bauru', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.06109 -22.40121,-49.0651 -22.40089,-49.06736 -22.39915,-49.06886 -22.3988,-49.0757 -22.3988,-49.07766 -22.38419,-49.08242 -22.38422,-49.07965 -22.379,-49.08015 -22.37645,-49.07925 -22.37453,-49.07868 -22.36871,-49.07541 -22.36403,-49.07507 -22.36236,-49.08419 -22.357,-49.08732 -22.35471,-49.08516 -22.35272,-49.08529 -22.35238,-49.08465 -22.35175,-49.08507 -22.35134,-49.07775 -22.34472,-49.07861 -22.344,-49.07965 -22.34218,-49.08098 -22.33633,-49.083 -22.33307,-49.08285 -22.33132,-49.08132 -22.33092,-49.08111 -22.3317,-49.08013 -22.33151,-49.07987 -22.33249,-49.07884 -22.33222,-49.07825 -22.33418,-49.07629 -22.3337,-49.07653 -22.33282,-49.07556 -22.33257,-49.07609 -22.33076,-49.06322 -22.3276,-49.06299 -22.32854,-49.06392 -22.32876,-49.06407 -22.32832,-49.06508 -22.32937,-49.06587 -22.32924,-49.06413 -22.33529,-49.06298 -22.33634,-49.06493 -22.33844,-49.06123 -22.34127,-49.0603 -22.3402,-49.05691 -22.34215,-49.05626 -22.34148,-49.05487 -22.34243,-49.05162 -22.34032,-49.05041 -22.34196,-49.05276 -22.34347,-49.05066 -22.34453,-49.04899 -22.34359,-49.04868 -22.34398,-49.04655 -22.3435,-49.04086 -22.36217,-49.03314 -22.35342,-49.03212 -22.35367,-49.03182 -22.35457,-49.02358 -22.36047,-49.02121 -22.3612,-49.01665 -22.3614,-49.01467 -22.36486,-49.017 -22.36561,-49.01733 -22.36652,-49.02238 -22.36785,-49.02185 -22.36881,-49.0267 -22.37129,-49.02677 -22.37249,-49.026 -22.37377,-49.02603 -22.37438,-49.02639 -22.3749,-49.02712 -22.37484,-49.02934 -22.37896,-49.02891 -22.3796,-49.02926 -22.3798,-49.02114 -22.39175,-49.02581 -22.39171,-49.02747 -22.39235,-49.03672 -22.39291,-49.03829 -22.39339,-49.03955 -22.39449,-49.04223 -22.39842,-49.0457 -22.39975,-49.0497 -22.40376,-49.05009 -22.40498,-49.05129 -22.40583,-49.05281 -22.40591,-49.0552 -22.40446,-49.06121 -22.40221,-49.06109 -22.40121)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bauru' AND n.slug = 'bacia-do-corrego-agua-da-ressaca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bauru', 'bauru', 'Bacia do Córrego Água do Castelo', 'bacia-do-corrego-agua-do-castelo', 'sp-bauru-bacia-do-corrego-agua-do-castelo', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bauru', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.08245 -22.31598,-49.08594 -22.31499,-49.08619 -22.31581,-49.08962 -22.31487,-49.08975 -22.31521,-49.09313 -22.31403,-49.09202 -22.31022,-49.0919 -22.30849,-49.09756 -22.30795,-49.09733 -22.30546,-49.09769 -22.30521,-49.1014 -22.30352,-49.10344 -22.30337,-49.10465 -22.30229,-49.10521 -22.30305,-49.10678 -22.30203,-49.10729 -22.30268,-49.10862 -22.30046,-49.108 -22.29963,-49.10907 -22.29889,-49.10685 -22.29567,-49.11116 -22.29341,-49.09906 -22.28547,-49.09884 -22.28235,-49.09726 -22.2787,-49.09988 -22.27641,-49.09816 -22.27169,-49.08892 -22.27947,-49.08645 -22.28075,-49.087 -22.28137,-49.06232 -22.30287,-49.05683 -22.31001,-49.05584 -22.31243,-49.06513 -22.31371,-49.06755 -22.31541,-49.06896 -22.31592,-49.06895 -22.3151,-49.07185 -22.31579,-49.07237 -22.31405,-49.07276 -22.31398,-49.07305 -22.31453,-49.07364 -22.31427,-49.07437 -22.31576,-49.07401 -22.31592,-49.07554 -22.31831,-49.0771 -22.31732,-49.08245 -22.31598)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bauru' AND n.slug = 'bacia-do-corrego-agua-do-castelo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bauru', 'bauru', 'Bacia do Córrego Água do Sobrado', 'bacia-do-corrego-agua-do-sobrado', 'sp-bauru-bacia-do-corrego-agua-do-sobrado', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bauru', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.10144 -22.33047,-49.10063 -22.32937,-49.09523 -22.32799,-49.09588 -22.3276,-49.09429 -22.32529,-49.09261 -22.32626,-49.09313 -22.32704,-49.09231 -22.32752,-49.09074 -22.32522,-49.08989 -22.32572,-49.08935 -22.32493,-49.08853 -22.32543,-49.08957 -22.32696,-49.08793 -22.32797,-49.08845 -22.32874,-49.0868 -22.32972,-49.08701 -22.33014,-49.08615 -22.33193,-49.08573 -22.33152,-49.08576 -22.33095,-49.08532 -22.33103,-49.08597 -22.33352,-49.08562 -22.3351,-49.08734 -22.33546,-49.08776 -22.33469,-49.08886 -22.33637,-49.08824 -22.33909,-49.08913 -22.33925,-49.08893 -22.34006,-49.09129 -22.34056,-49.09158 -22.33998,-49.09239 -22.34088,-49.09185 -22.34321,-49.09401 -22.34367,-49.09933 -22.36119,-49.1005 -22.3609,-49.10134 -22.36328,-49.10823 -22.36843,-49.10979 -22.36643,-49.10852 -22.36555,-49.10967 -22.36175,-49.10833 -22.36134,-49.10819 -22.36098,-49.10657 -22.36114,-49.10506 -22.3563,-49.10818 -22.35526,-49.10752 -22.35309,-49.10958 -22.35187,-49.10917 -22.35081,-49.11103 -22.3497,-49.11132 -22.34897,-49.11308 -22.34788,-49.11604 -22.34774,-49.11676 -22.34728,-49.11696 -22.34675,-49.11649 -22.34377,-49.11742 -22.34377,-49.11698 -22.34118,-49.1172 -22.34034,-49.11669 -22.34008,-49.11706 -22.33794,-49.11557 -22.33503,-49.10783 -22.33331,-49.10828 -22.33179,-49.10716 -22.33192,-49.10144 -22.33047)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bauru' AND n.slug = 'bacia-do-corrego-agua-do-sobrado'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bauru', 'bauru', 'Bacia do Córrego Barreirinho', 'bacia-do-corrego-barreirinho', 'sp-bauru-bacia-do-corrego-barreirinho', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bauru', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.05467 -22.28904,-49.04675 -22.29361,-49.04187 -22.30342,-49.03462 -22.30138,-49.03368 -22.30438,-49.03678 -22.3051,-49.03942 -22.30516,-49.04353 -22.3064,-49.0466 -22.30666,-49.04701 -22.30788,-49.04855 -22.30889,-49.05059 -22.30988,-49.05665 -22.31033,-49.06232 -22.30287,-49.07181 -22.29441,-49.0714 -22.29389,-49.0711 -22.29082,-49.06486 -22.27544,-49.06233 -22.27739,-49.06127 -22.27872,-49.05913 -22.28281,-49.05639 -22.28352,-49.05715 -22.28624,-49.05604 -22.28827,-49.05467 -22.28904)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bauru' AND n.slug = 'bacia-do-corrego-barreirinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bauru', 'bauru', 'Bacia do Córrego das Flores/Avenida Nações Unidas', 'bacia-do-corrego-das-flores-avenida-nacoes-unidas', 'sp-bauru-bacia-do-corrego-das-flores-avenida-nacoes-unidas', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bauru', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.0603 -22.3402,-49.06125 -22.34131,-49.06493 -22.33844,-49.06298 -22.33634,-49.06413 -22.33529,-49.06587 -22.32924,-49.06508 -22.32937,-49.06407 -22.32832,-49.06392 -22.32876,-49.06299 -22.32854,-49.0639 -22.32517,-49.06599 -22.32286,-49.06759 -22.32325,-49.06809 -22.3215,-49.0674 -22.32132,-49.06859 -22.31972,-49.0691 -22.31795,-49.06896 -22.31592,-49.06755 -22.31541,-49.06513 -22.31371,-49.05731 -22.31275,-49.05584 -22.31243,-49.04655 -22.3435,-49.04868 -22.34398,-49.04899 -22.34359,-49.05072 -22.34452,-49.05276 -22.34347,-49.05041 -22.34196,-49.05162 -22.34032,-49.05487 -22.34243,-49.05626 -22.34148,-49.05691 -22.34215,-49.0603 -22.3402)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bauru' AND n.slug = 'bacia-do-corrego-das-flores-avenida-nacoes-unidas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bauru', 'bauru', 'Bacia do Córrego do Pau d''Alho', 'bacia-do-corrego-do-pau-d-alho', 'sp-bauru-bacia-do-corrego-do-pau-d-alho', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bauru', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.07401 -22.29268,-49.087 -22.28137,-49.08645 -22.28075,-49.08905 -22.27961,-49.09496 -22.27447,-49.09451 -22.27402,-49.09408 -22.27223,-49.08394 -22.26855,-49.08353 -22.26891,-49.07508 -22.26564,-49.07424 -22.26711,-49.07227 -22.26841,-49.07088 -22.26581,-49.07019 -22.26615,-49.06957 -22.26509,-49.06214 -22.26864,-49.0711 -22.29082,-49.0717 -22.29467,-49.07401 -22.29268)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bauru' AND n.slug = 'bacia-do-corrego-do-pau-d-alho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bauru', 'bauru', 'Bacia do Córrego Vargem Limpa', 'bacia-do-corrego-vargem-limpa', 'sp-bauru-bacia-do-corrego-vargem-limpa', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bauru', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.9978 -22.3052,-49.00023 -22.30307,-49.00234 -22.30213,-49.00505 -22.30165,-49.00735 -22.30183,-49.00734 -22.29888,-49.0083 -22.2987,-49.01155 -22.29956,-49.01244 -22.29923,-49.01302 -22.29963,-49.01386 -22.29954,-49.01418 -22.29916,-49.01491 -22.29976,-49.01816 -22.29888,-49.01896 -22.30026,-49.01993 -22.30085,-49.02241 -22.30038,-49.02491 -22.30217,-49.02939 -22.30248,-49.03118 -22.30374,-49.03368 -22.30438,-49.03462 -22.30138,-49.04187 -22.30342,-49.04675 -22.29361,-49.0537 -22.28957,-49.05596 -22.28834,-49.05715 -22.28624,-49.05639 -22.28352,-49.05913 -22.28281,-49.06127 -22.27872,-49.06233 -22.27739,-49.06486 -22.27544,-49.05418 -22.24889,-49.0535 -22.24622,-49.05343 -22.24291,-49.05109 -22.24278,-49.04536 -22.25559,-49.04535 -22.25978,-49.04481 -22.262,-49.04395 -22.26337,-49.03989 -22.26668,-49.03661 -22.27371,-49.03591 -22.27448,-49.02767 -22.27988,-49.02174 -22.28092,-49.0189 -22.28228,-49.01659 -22.28409,-49.01413 -22.28778,-49.00936 -22.29019,-49.00257 -22.29234,-48.99793 -22.29188,-48.99804 -22.29626,-48.99724 -22.2971,-48.99596 -22.30009,-48.99169 -22.30379,-48.98971 -22.30399,-48.98733 -22.30554,-48.98359 -22.30653,-48.98818 -22.30929,-48.99025 -22.30726,-48.99364 -22.3098,-48.9941 -22.30869,-48.9978 -22.3052)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bauru' AND n.slug = 'bacia-do-corrego-vargem-limpa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bauru', 'bauru', 'Bacia do Ribeirão Vargem Limpa', 'bacia-do-ribeirao-vargem-limpa', 'sp-bauru-bacia-do-ribeirao-vargem-limpa', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bauru', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.01853 -22.33685,-49.02275 -22.33333,-49.02234 -22.32674,-49.02515 -22.32669,-49.02453 -22.32024,-49.02761 -22.31995,-49.02763 -22.31863,-49.02869 -22.3188,-49.0288 -22.31838,-49.02777 -22.31812,-49.02931 -22.3126,-49.03384 -22.31392,-49.03632 -22.31426,-49.036 -22.31328,-49.03527 -22.31267,-49.03493 -22.31141,-49.03565 -22.31014,-49.03522 -22.30873,-49.03572 -22.30808,-49.0352 -22.30639,-49.03563 -22.30521,-49.03523 -22.30505,-49.03539 -22.30479,-49.03118 -22.30374,-49.02939 -22.30248,-49.02512 -22.30225,-49.02241 -22.30038,-49.01993 -22.30085,-49.01896 -22.30026,-49.01816 -22.29888,-49.01605 -22.29943,-49.01491 -22.29976,-49.01418 -22.29916,-49.01386 -22.29954,-49.01302 -22.29963,-49.01244 -22.29923,-49.01155 -22.29956,-49.00891 -22.29872,-49.00734 -22.29888,-49.00735 -22.30183,-49.00386 -22.30176,-49.00043 -22.30294,-48.99706 -22.30621,-48.99643 -22.3063,-48.9941 -22.30869,-48.99364 -22.3098,-48.99025 -22.30726,-48.98818 -22.30929,-48.98359 -22.30653,-48.98316 -22.30673,-48.98035 -22.30904,-48.97631 -22.31105,-48.97487 -22.3124,-48.97353 -22.31619,-48.97307 -22.32087,-48.98482 -22.31878,-48.98295 -22.32017,-48.98332 -22.32075,-48.99037 -22.32339,-48.99029 -22.32489,-48.99091 -22.32713,-48.99315 -22.32894,-48.99394 -22.32831,-48.99443 -22.3289,-48.99541 -22.33229,-48.99581 -22.33196,-48.99696 -22.33323,-48.99958 -22.33482,-48.99718 -22.33848,-48.99704 -22.34089,-49.00181 -22.34548,-49.00224 -22.34628,-49.00759 -22.3498,-49.00815 -22.35128,-49.00806 -22.35224,-49.02195 -22.34165,-49.02213 -22.34211,-49.02272 -22.34163,-49.01853 -22.33685)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bauru' AND n.slug = 'bacia-do-ribeirao-vargem-limpa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bauru', 'bauru', 'Centro', 'centro', 'sp-bauru-centro', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bauru', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.0639 -22.32517,-49.06325 -22.32761,-49.07609 -22.33076,-49.07556 -22.33257,-49.07653 -22.33282,-49.07629 -22.3337,-49.07825 -22.33418,-49.07884 -22.33222,-49.07987 -22.33249,-49.08013 -22.33151,-49.08111 -22.3317,-49.08132 -22.33092,-49.08285 -22.33132,-49.08287 -22.32945,-49.08178 -22.32952,-49.08183 -22.32896,-49.08068 -22.32713,-49.07809 -22.32301,-49.07729 -22.32282,-49.07756 -22.32191,-49.0768 -22.3208,-49.07706 -22.32054,-49.07524 -22.31914,-49.07554 -22.31831,-49.07401 -22.31592,-49.07437 -22.31576,-49.074 -22.31497,-49.07364 -22.31427,-49.07305 -22.31453,-49.07276 -22.31398,-49.07237 -22.31405,-49.07185 -22.31579,-49.06895 -22.3151,-49.0691 -22.31795,-49.06838 -22.32019,-49.0674 -22.32132,-49.06809 -22.3215,-49.06759 -22.32325,-49.06599 -22.32286,-49.0639 -22.32517)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bauru' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Bebedouro (3506102) — 63 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'bebedouro', 'Bebedouro', '/maps/sp-bebedouro.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Centro', 'centro', 'sp-bebedouro-centro', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.4869 -20.95468,-48.48755 -20.95399,-48.48827 -20.95479,-48.48893 -20.95413,-48.48825 -20.95341,-48.48898 -20.9528,-48.48639 -20.95006,-48.48711 -20.94947,-48.48648 -20.94878,-48.48794 -20.94763,-48.48599 -20.94553,-48.49022 -20.94197,-48.48994 -20.93991,-48.48692 -20.94244,-48.48468 -20.94052,-48.4828 -20.94211,-48.48157 -20.94109,-48.48151 -20.94201,-48.48081 -20.94136,-48.4801 -20.94195,-48.47812 -20.94002,-48.47597 -20.94184,-48.47461 -20.94214,-48.47191 -20.94157,-48.47213 -20.94278,-48.4735 -20.94364,-48.47497 -20.94604,-48.47462 -20.94711,-48.47271 -20.94896,-48.47698 -20.9534,-48.47871 -20.95625,-48.4807 -20.95472,-48.48466 -20.95881,-48.48664 -20.95725,-48.4855 -20.95576,-48.4869 -20.95468)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Chácaras Parati', 'chacaras-parati', 'sp-bebedouro-chacaras-parati', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.48683 -20.91938,-48.4925 -20.91885,-48.49222 -20.91639,-48.49273 -20.91247,-48.49198 -20.91236,-48.49202 -20.91167,-48.49231 -20.91054,-48.48756 -20.91049,-48.48785 -20.91355,-48.48683 -20.91938)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'chacaras-parati'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Distrito Industrial I', 'distrito-industrial-i', 'sp-bebedouro-distrito-industrial-i', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.46112 -20.93866,-48.46764 -20.94021,-48.46845 -20.93576,-48.46913 -20.93216,-48.46188 -20.931,-48.46102 -20.93575,-48.46112 -20.93866)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'distrito-industrial-i'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Distrito Industrial II', 'distrito-industrial-ii', 'sp-bebedouro-distrito-industrial-ii', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45023 -20.93993,-48.44784 -20.9474,-48.45512 -20.94648,-48.4573 -20.93945,-48.45643 -20.93936,-48.45387 -20.93959,-48.45351 -20.9399,-48.45307 -20.93966,-48.45023 -20.93993)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'distrito-industrial-ii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Estância Vila Verde', 'estancia-vila-verde', 'sp-bebedouro-estancia-vila-verde', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.50546 -20.92962,-48.51159 -20.92818,-48.51145 -20.92739,-48.51218 -20.92719,-48.51241 -20.92799,-48.51312 -20.92782,-48.51293 -20.92693,-48.51429 -20.92498,-48.51203 -20.92302,-48.51667 -20.9176,-48.5158 -20.91663,-48.51508 -20.91592,-48.50882 -20.92305,-48.50827 -20.92457,-48.50515 -20.92333,-48.50295 -20.92879,-48.50184 -20.93017,-48.50224 -20.93038,-48.50546 -20.92962)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'estancia-vila-verde'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Alvorada', 'jardim-alvorada', 'sp-bebedouro-jardim-alvorada', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.50921 -20.94577,-48.51114 -20.94455,-48.51425 -20.94328,-48.51132 -20.93825,-48.50243 -20.94333,-48.50052 -20.94498,-48.50246 -20.945,-48.50467 -20.94641,-48.50713 -20.94701,-48.50921 -20.94577)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-alvorada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Califórnia', 'jardim-california', 'sp-bebedouro-jardim-california', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.50762 -20.94038,-48.51109 -20.93819,-48.51009 -20.93638,-48.50712 -20.93823,-48.50353 -20.94052,-48.50444 -20.94219,-48.50762 -20.94038)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-california'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Canadá', 'jardim-canada', 'sp-bebedouro-jardim-canada', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.50967 -20.93661,-48.51009 -20.93638,-48.51109 -20.93819,-48.51229 -20.93702,-48.51282 -20.93584,-48.5129 -20.93432,-48.51159 -20.92818,-48.50119 -20.93063,-48.49962 -20.9326,-48.50128 -20.93395,-48.50262 -20.93251,-48.50557 -20.93371,-48.50446 -20.93487,-48.50588 -20.93604,-48.50712 -20.93823,-48.50967 -20.93661)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-canada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Casa Grande', 'jardim-casa-grande', 'sp-bebedouro-jardim-casa-grande', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49585 -20.94313,-48.49409 -20.93869,-48.49067 -20.94155,-48.49048 -20.94215,-48.4927 -20.94636,-48.49493 -20.94573,-48.49563 -20.94756,-48.49743 -20.94704,-48.49585 -20.94313)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-casa-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Ciranda', 'jardim-ciranda', 'sp-bebedouro-jardim-ciranda', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.48601 -20.93782,-48.48369 -20.93652,-48.48367 -20.93784,-48.4841 -20.93806,-48.48384 -20.93967,-48.48548 -20.94135,-48.48595 -20.94141,-48.48632 -20.94179,-48.48947 -20.93892,-48.48601 -20.93782)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-ciranda'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Cláudia I', 'jardim-claudia-i', 'sp-bebedouro-jardim-claudia-i', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.4948 -20.92907,-48.49469 -20.92794,-48.49129 -20.92826,-48.49133 -20.93047,-48.49345 -20.93201,-48.49402 -20.93231,-48.4944 -20.93162,-48.49505 -20.9296,-48.4948 -20.92907)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-claudia-i'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Cláudia II', 'jardim-claudia-ii', 'sp-bebedouro-jardim-claudia-ii', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49682 -20.9241,-48.49839 -20.91911,-48.49653 -20.91861,-48.49443 -20.92564,-48.49105 -20.92593,-48.4911 -20.92652,-48.49129 -20.92826,-48.49469 -20.92794,-48.49505 -20.9296,-48.49682 -20.9241)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-claudia-ii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim das Acácias', 'jardim-das-acacias', 'sp-bebedouro-jardim-das-acacias', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.46399 -20.93942,-48.46132 -20.93871,-48.46111 -20.93991,-48.4573 -20.93945,-48.45584 -20.94407,-48.45761 -20.94459,-48.46059 -20.94367,-48.46249 -20.94313,-48.46659 -20.94399,-48.46735 -20.94068,-48.46777 -20.94037,-48.46399 -20.93942)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-das-acacias'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim das Laranjeiras', 'jardim-das-laranjeiras', 'sp-bebedouro-jardim-das-laranjeiras', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.47351 -20.93688,-48.46845 -20.93576,-48.46764 -20.94021,-48.47209 -20.94162,-48.47496 -20.94207,-48.47597 -20.94184,-48.4775 -20.94052,-48.47593 -20.9387,-48.47351 -20.93688)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-das-laranjeiras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim de Lúcia', 'jardim-de-lucia', 'sp-bebedouro-jardim-de-lucia', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.47157 -20.93253,-48.46913 -20.93216,-48.46845 -20.93576,-48.47334 -20.93677,-48.47593 -20.9387,-48.4775 -20.94052,-48.47956 -20.93905,-48.48186 -20.93902,-48.48193 -20.93814,-48.48202 -20.93426,-48.47157 -20.93253)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-de-lucia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim do Bosque', 'jardim-do-bosque', 'sp-bebedouro-jardim-do-bosque', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.50313 -20.92826,-48.50479 -20.92387,-48.5097 -20.91693,-48.50307 -20.91493,-48.50204 -20.91829,-48.50375 -20.91878,-48.50339 -20.9199,-48.502 -20.91952,-48.50071 -20.92336,-48.49836 -20.9301,-48.49913 -20.93112,-48.50224 -20.93038,-48.50184 -20.93017,-48.50313 -20.92826)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-do-bosque'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim do Sonho', 'jardim-do-sonho', 'sp-bebedouro-jardim-do-sonho', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.48205 -20.93635,-48.48157 -20.94109,-48.4828 -20.94211,-48.48351 -20.94152,-48.48468 -20.94052,-48.48384 -20.93967,-48.4841 -20.93806,-48.48367 -20.93784,-48.48369 -20.93652,-48.48205 -20.93635)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-do-sonho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Esplanada', 'jardim-esplanada', 'sp-bebedouro-jardim-esplanada', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.48947 -20.93892,-48.49028 -20.94197,-48.49071 -20.94203,-48.49075 -20.94163,-48.49409 -20.93869,-48.49278 -20.93536,-48.48947 -20.93892)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-esplanada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Estoril', 'jardim-estoril', 'sp-bebedouro-jardim-estoril', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.47811 -20.95685,-48.47418 -20.96006,-48.4764 -20.96343,-48.47662 -20.96441,-48.47869 -20.9645,-48.47767 -20.96101,-48.47949 -20.95992,-48.48073 -20.96106,-48.48167 -20.96135,-48.4816 -20.96198,-48.48228 -20.96158,-48.4862 -20.96375,-48.49062 -20.96586,-48.49215 -20.96437,-48.48847 -20.96039,-48.49178 -20.95886,-48.49124 -20.95802,-48.48789 -20.95966,-48.48653 -20.96126,-48.4854 -20.96151,-48.48063 -20.95901,-48.47882 -20.95629,-48.47811 -20.95685)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-estoril'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Júlia', 'jardim-julia', 'sp-bebedouro-jardim-julia', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49913 -20.93112,-48.49506 -20.93207,-48.49743 -20.93401,-48.49793 -20.93442,-48.50124 -20.93073,-48.49913 -20.93112)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-julia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Marajá', 'jardim-maraja', 'sp-bebedouro-jardim-maraja', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49402 -20.93231,-48.49153 -20.93349,-48.49226 -20.93406,-48.49283 -20.93534,-48.49409 -20.93869,-48.49793 -20.93442,-48.49506 -20.93207,-48.49402 -20.93231)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-maraja'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Menino Deus I', 'jardim-menino-deus-i', 'sp-bebedouro-jardim-menino-deus-i', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.50012 -20.9244,-48.502 -20.91952,-48.4999 -20.91892,-48.49817 -20.92446,-48.49688 -20.92862,-48.49836 -20.9301,-48.50012 -20.9244)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-menino-deus-i'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Menino Deus II', 'jardim-menino-deus-ii', 'sp-bebedouro-jardim-menino-deus-ii', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49974 -20.91946,-48.50129 -20.91447,-48.50552 -20.91565,-48.50629 -20.91379,-48.50676 -20.9111,-48.5056 -20.91016,-48.50443 -20.90986,-48.50177 -20.9083,-48.49874 -20.90497,-48.49736 -20.9057,-48.49403 -20.90711,-48.49899 -20.91731,-48.49577 -20.92742,-48.49688 -20.92862,-48.49974 -20.91946)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-menino-deus-ii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Nossa Senhora Aparecida', 'jardim-nossa-senhora-aparecida', 'sp-bebedouro-jardim-nossa-senhora-aparecida', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.48898 -20.9528,-48.49109 -20.95104,-48.48794 -20.94763,-48.48648 -20.94878,-48.48711 -20.94947,-48.48639 -20.95006,-48.48898 -20.9528)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-nossa-senhora-aparecida'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Paraíso', 'jardim-paraiso', 'sp-bebedouro-jardim-paraiso', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49128 -20.94382,-48.49023 -20.94187,-48.48605 -20.94559,-48.48919 -20.94897,-48.49038 -20.94802,-48.49142 -20.94835,-48.4936 -20.948,-48.49128 -20.94382)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-paraiso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Progresso', 'jardim-progresso', 'sp-bebedouro-jardim-progresso', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49856 -20.93894,-48.49659 -20.93591,-48.49546 -20.93718,-48.4975 -20.94203,-48.49797 -20.94313,-48.49885 -20.9424,-48.50041 -20.94476,-48.50168 -20.94376,-48.49856 -20.93894)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-progresso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Sanderson', 'jardim-sanderson', 'sp-bebedouro-jardim-sanderson', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49797 -20.94313,-48.49634 -20.94427,-48.49757 -20.94698,-48.49886 -20.94642,-48.50041 -20.94476,-48.49885 -20.9424,-48.49797 -20.94313)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-sanderson'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim São Fernando', 'jardim-sao-fernando', 'sp-bebedouro-jardim-sao-fernando', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.4999 -20.91892,-48.50339 -20.9199,-48.50375 -20.91878,-48.50204 -20.91829,-48.50289 -20.91553,-48.50307 -20.91493,-48.50129 -20.91447,-48.4999 -20.91892)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-sao-fernando'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim São João', 'jardim-sao-joao', 'sp-bebedouro-jardim-sao-joao', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.47812 -20.94002,-48.4801 -20.94195,-48.48081 -20.94136,-48.48151 -20.94201,-48.48164 -20.94077,-48.48186 -20.93902,-48.47984 -20.93897,-48.47812 -20.94002)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-sao-joao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim São Sebastião', 'jardim-sao-sebastiao', 'sp-bebedouro-jardim-sao-sebastiao', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.48376 -20.95787,-48.4807 -20.95472,-48.47882 -20.95629,-48.48037 -20.95881,-48.48235 -20.95976,-48.48512 -20.96148,-48.4868 -20.96105,-48.48376 -20.95787)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-sao-sebastiao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Talarico', 'jardim-talarico', 'sp-bebedouro-jardim-talarico', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49024 -20.93372,-48.48452 -20.93443,-48.48202 -20.93426,-48.48205 -20.93635,-48.48324 -20.93633,-48.48694 -20.93834,-48.48947 -20.93892,-48.4929 -20.93526,-48.49153 -20.93349,-48.49024 -20.93372)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-talarico'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Três Marias', 'jardim-tres-marias', 'sp-bebedouro-jardim-tres-marias', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49056 -20.96287,-48.49227 -20.96188,-48.49062 -20.95989,-48.49024 -20.95942,-48.48847 -20.96039,-48.49056 -20.96287)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-tres-marias'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Jardim Tropical', 'jardim-tropical', 'sp-bebedouro-jardim-tropical', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.47038 -20.96478,-48.46852 -20.96426,-48.46766 -20.96704,-48.4742 -20.9688,-48.47394 -20.96814,-48.47392 -20.96585,-48.47263 -20.96515,-48.47038 -20.96478)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'jardim-tropical'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Parque Eldorado', 'parque-eldorado', 'sp-bebedouro-parque-eldorado', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.5041 -20.94155,-48.50353 -20.94052,-48.50712 -20.93823,-48.50588 -20.93604,-48.50446 -20.93487,-48.50557 -20.93371,-48.50262 -20.93251,-48.50128 -20.93395,-48.49962 -20.9326,-48.4967 -20.9358,-48.50168 -20.94376,-48.50444 -20.94219,-48.5041 -20.94155)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'parque-eldorado'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Parque Residencial Irmãos Furquim', 'parque-residencial-irmaos-furquim', 'sp-bebedouro-parque-residencial-irmaos-furquim', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.46862 -20.96099,-48.47112 -20.96272,-48.47383 -20.9595,-48.47342 -20.95883,-48.47203 -20.95671,-48.46862 -20.96099)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'parque-residencial-irmaos-furquim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Parque Residencial Santo Antônio', 'parque-residencial-santo-antonio', 'sp-bebedouro-parque-residencial-santo-antonio', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.47112 -20.96272,-48.46808 -20.9606,-48.46596 -20.9632,-48.47038 -20.96478,-48.47263 -20.96515,-48.47392 -20.96585,-48.47391 -20.96811,-48.47417 -20.96825,-48.47575 -20.96592,-48.47112 -20.96272)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'parque-residencial-santo-antonio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Pioneiro', 'pioneiro', 'sp-bebedouro-pioneiro', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.44608 -20.94335,-48.44515 -20.94306,-48.44412 -20.94613,-48.4447 -20.94669,-48.44475 -20.94794,-48.44784 -20.9474,-48.45312 -20.9308,-48.45526 -20.92457,-48.45361 -20.92409,-48.4531 -20.92558,-48.45414 -20.9259,-48.45288 -20.92996,-48.44592 -20.93238,-48.44635 -20.93399,-48.44686 -20.93385,-48.44723 -20.93516,-48.44838 -20.93486,-48.44664 -20.94022,-48.4471 -20.94021,-48.44608 -20.94335)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'pioneiro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Residencial Antônia Santaella', 'residencial-antonia-santaella', 'sp-bebedouro-residencial-antonia-santaella', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.46182 -20.94769,-48.46247 -20.94552,-48.45213 -20.94686,-48.44784 -20.9474,-48.447 -20.94998,-48.46155 -20.94807,-48.46133 -20.94925,-48.46168 -20.94928,-48.46182 -20.94769)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'residencial-antonia-santaella'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Residencial Bebedouro', 'residencial-bebedouro', 'sp-bebedouro-residencial-bebedouro', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.47139 -20.92848,-48.47049 -20.93236,-48.47727 -20.9335,-48.47787 -20.93148,-48.47787 -20.92987,-48.47651 -20.92755,-48.47194 -20.92623,-48.47139 -20.92848)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'residencial-bebedouro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Residencial Centenário', 'residencial-centenario', 'sp-bebedouro-residencial-centenario', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.4654 -20.94374,-48.4624 -20.94313,-48.45761 -20.94459,-48.45584 -20.94407,-48.45512 -20.94648,-48.46131 -20.94567,-48.46247 -20.94552,-48.46232 -20.9461,-48.46474 -20.94656,-48.46437 -20.94829,-48.46747 -20.94902,-48.46846 -20.94746,-48.46716 -20.94716,-48.46747 -20.94602,-48.46808 -20.94616,-48.46868 -20.94398,-48.46672 -20.9435,-48.46659 -20.94399,-48.4654 -20.94374)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'residencial-centenario'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Residencial Doutor Pedro Paschoal', 'residencial-doutor-pedro-paschoal', 'sp-bebedouro-residencial-doutor-pedro-paschoal', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.48683 -20.91938,-48.48785 -20.91355,-48.48756 -20.91049,-48.48272 -20.91033,-48.48096 -20.91369,-48.47891 -20.91792,-48.48105 -20.92295,-48.48683 -20.92228,-48.48683 -20.91938)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'residencial-doutor-pedro-paschoal'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Residencial Franciscano', 'residencial-franciscano', 'sp-bebedouro-residencial-franciscano', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.47383 -20.96458,-48.47575 -20.96592,-48.47656 -20.96425,-48.47566 -20.96228,-48.47383 -20.96458)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'residencial-franciscano'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Residencial Hércules Pereira Hortal', 'residencial-hercules-pereira-hortal', 'sp-bebedouro-residencial-hercules-pereira-hortal', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.47214 -20.94817,-48.47271 -20.94896,-48.47474 -20.94695,-48.4749 -20.94574,-48.47336 -20.94349,-48.47213 -20.94278,-48.47191 -20.94157,-48.4682 -20.94057,-48.46769 -20.94026,-48.46735 -20.94068,-48.46672 -20.9435,-48.46868 -20.94398,-48.46808 -20.94616,-48.46747 -20.94602,-48.46716 -20.94716,-48.46846 -20.94746,-48.46747 -20.94902,-48.46884 -20.94936,-48.47214 -20.94817)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'residencial-hercules-pereira-hortal'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Residencial Parati I', 'residencial-parati-i', 'sp-bebedouro-residencial-parati-i', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.4925 -20.91885,-48.49393 -20.92328,-48.49497 -20.92358,-48.49601 -20.92027,-48.49653 -20.91861,-48.49223 -20.9174,-48.4925 -20.91885)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'residencial-parati-i'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Residencial Parati II', 'residencial-parati-ii', 'sp-bebedouro-residencial-parati-ii', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49108 -20.92627,-48.49105 -20.92593,-48.49443 -20.92564,-48.49497 -20.92358,-48.49393 -20.92328,-48.4925 -20.91885,-48.4869 -20.91937,-48.48683 -20.92228,-48.48105 -20.92295,-48.4792 -20.92763,-48.48028 -20.93183,-48.47877 -20.93188,-48.47797 -20.93127,-48.47773 -20.93178,-48.47727 -20.9335,-48.48163 -20.9342,-48.48452 -20.93443,-48.49024 -20.93372,-48.48779 -20.93237,-48.48926 -20.92993,-48.4915 -20.93031,-48.49108 -20.92627)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'residencial-parati-ii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Residencial Pedro Maia', 'residencial-pedro-maia', 'sp-bebedouro-residencial-pedro-maia', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.46884 -20.94936,-48.46437 -20.94829,-48.46474 -20.94656,-48.46232 -20.9461,-48.46154 -20.9501,-48.4634 -20.95056,-48.46314 -20.95167,-48.46569 -20.95216,-48.46514 -20.95401,-48.46749 -20.95435,-48.47112 -20.95,-48.47271 -20.94896,-48.47214 -20.94817,-48.47171 -20.94813,-48.46884 -20.94936)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'residencial-pedro-maia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Residencial Rassim Dibe', 'residencial-rassim-dibe', 'sp-bebedouro-residencial-rassim-dibe', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49507 -20.91519,-48.49384 -20.91272,-48.49273 -20.91247,-48.49222 -20.9169,-48.49223 -20.9174,-48.49594 -20.91844,-48.49623 -20.9175,-48.49507 -20.91519)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'residencial-rassim-dibe'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Residencial San Conrado', 'residencial-san-conrado', 'sp-bebedouro-residencial-san-conrado', true, 48)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49388 -20.95468,-48.49429 -20.95026,-48.49409 -20.94889,-48.4936 -20.948,-48.49125 -20.94835,-48.49038 -20.94802,-48.48919 -20.94897,-48.49109 -20.95104,-48.48825 -20.95341,-48.48893 -20.95413,-48.48827 -20.95479,-48.49099 -20.95794,-48.49326 -20.95644,-48.49388 -20.95468)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'residencial-san-conrado'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Residencial São Carlos', 'residencial-sao-carlos', 'sp-bebedouro-residencial-sao-carlos', true, 49)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.4625 -20.96674,-48.46137 -20.96892,-48.46664 -20.97035,-48.4686 -20.96395,-48.46625 -20.96327,-48.46523 -20.96292,-48.4625 -20.96674)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'residencial-sao-carlos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Residencial São Francisco', 'residencial-sao-francisco', 'sp-bebedouro-residencial-sao-francisco', true, 50)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.47112 -20.96272,-48.47383 -20.96458,-48.47566 -20.96228,-48.47439 -20.96033,-48.47383 -20.9595,-48.47112 -20.96272)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'residencial-sao-francisco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Residencial Souza Lima', 'residencial-souza-lima', 'sp-bebedouro-residencial-souza-lima', true, 51)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.46316 -20.9312,-48.47049 -20.93236,-48.47194 -20.92623,-48.47651 -20.92755,-48.47622 -20.92678,-48.47482 -20.92567,-48.47378 -20.92542,-48.47255 -20.92425,-48.47146 -20.92471,-48.47091 -20.92439,-48.46831 -20.91836,-48.46736 -20.91697,-48.46523 -20.91636,-48.4639 -20.91551,-48.46206 -20.91523,-48.46015 -20.91401,-48.45875 -20.91382,-48.45195 -20.93443,-48.45236 -20.9336,-48.45358 -20.93307,-48.45448 -20.93191,-48.45615 -20.93129,-48.45954 -20.93077,-48.46316 -20.9312)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'residencial-souza-lima'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Residencial União', 'residencial-uniao', 'sp-bebedouro-residencial-uniao', true, 52)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.47058 -20.96783,-48.46766 -20.96704,-48.46664 -20.97035,-48.47069 -20.97146,-48.47361 -20.9723,-48.4742 -20.9688,-48.47058 -20.96783)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'residencial-uniao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Residencial Vale do Sol', 'residencial-vale-do-sol', 'sp-bebedouro-residencial-vale-do-sol', true, 53)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49825 -20.91594,-48.49608 -20.91159,-48.49358 -20.91217,-48.49623 -20.9175,-48.49608 -20.91798,-48.49594 -20.91844,-48.49839 -20.91911,-48.49899 -20.91731,-48.49825 -20.91594)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'residencial-vale-do-sol'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Vila Aeroporto', 'vila-aeroporto', 'sp-bebedouro-vila-aeroporto', true, 54)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49505 -20.9296,-48.49402 -20.93231,-48.49506 -20.93207,-48.49913 -20.93112,-48.49576 -20.92758,-48.49505 -20.9296)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'vila-aeroporto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Vila Alto do Sumaré', 'vila-alto-do-sumare', 'sp-bebedouro-vila-alto-do-sumare', true, 55)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45023 -20.93993,-48.45701 -20.93941,-48.46111 -20.93991,-48.46132 -20.93871,-48.45441 -20.93659,-48.45141 -20.93606,-48.45023 -20.93993)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'vila-alto-do-sumare'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Vila Cruzeiro', 'vila-cruzeiro', 'sp-bebedouro-vila-cruzeiro', true, 56)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.4927 -20.94636,-48.4936 -20.948,-48.49496 -20.94776,-48.49563 -20.94756,-48.49493 -20.94573,-48.4927 -20.94636)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'vila-cruzeiro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Vila Elizabeth', 'vila-elizabeth', 'sp-bebedouro-vila-elizabeth', true, 57)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49409 -20.93869,-48.49634 -20.94427,-48.49797 -20.94313,-48.49728 -20.94147,-48.49546 -20.93718,-48.49409 -20.93869)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'vila-elizabeth'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Vila Irmã Antonieta Farani', 'vila-irma-antonieta-farani', 'sp-bebedouro-vila-irma-antonieta-farani', true, 58)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45195 -20.93443,-48.45141 -20.93606,-48.45441 -20.93659,-48.46112 -20.93866,-48.46102 -20.93575,-48.46184 -20.93123,-48.45954 -20.93077,-48.45615 -20.93129,-48.45448 -20.93191,-48.45358 -20.93307,-48.45236 -20.9336,-48.45195 -20.93443)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'vila-irma-antonieta-farani'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Vila Major Cícero de Carvalho', 'vila-major-cicero-de-carvalho', 'sp-bebedouro-vila-major-cicero-de-carvalho', true, 59)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.47134 -20.95311,-48.47144 -20.95589,-48.47418 -20.96011,-48.47794 -20.957,-48.47871 -20.95625,-48.47698 -20.9534,-48.47428 -20.95045,-48.47134 -20.95311)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'vila-major-cicero-de-carvalho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Vila Novo Lar', 'vila-novo-lar', 'sp-bebedouro-vila-novo-lar', true, 60)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.48466 -20.95881,-48.4868 -20.96105,-48.48792 -20.95961,-48.48664 -20.95725,-48.48466 -20.95881)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'vila-novo-lar'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Vila Paula', 'vila-paula', 'sp-bebedouro-vila-paula', true, 61)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.48954 -20.95613,-48.48755 -20.95399,-48.4855 -20.95576,-48.48691 -20.9577,-48.48795 -20.95963,-48.49099 -20.95794,-48.48954 -20.95613)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'vila-paula'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Vila Paulista', 'vila-paulista', 'sp-bebedouro-vila-paulista', true, 62)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.47391 -20.95019,-48.47271 -20.94896,-48.47112 -20.95,-48.46757 -20.95418,-48.46741 -20.95749,-48.46363 -20.96221,-48.466 -20.96311,-48.46702 -20.96192,-48.46808 -20.9606,-48.46862 -20.96099,-48.47203 -20.95671,-48.47144 -20.95589,-48.47118 -20.95332,-48.47423 -20.95055,-48.47391 -20.95019)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'vila-paulista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bebedouro', 'bebedouro', 'Vila Santa Terezinha', 'vila-santa-terezinha', 'sp-bebedouro-vila-santa-terezinha', true, 63)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bebedouro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49024 -20.93372,-48.49402 -20.93231,-48.49345 -20.93201,-48.49166 -20.9306,-48.48926 -20.92993,-48.48779 -20.93237,-48.49024 -20.93372)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bebedouro' AND n.slug = 'vila-santa-terezinha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Bertioga (3506359) — 18 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'bertioga', 'Bertioga', '/maps/sp-bertioga.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bertioga', 'bertioga', 'Albatróz', 'albatroz', 'sp-bertioga-albatroz', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bertioga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.12891 -23.84004,-46.1432 -23.827,-46.1414 -23.82522,-46.14243 -23.82435,-46.14151 -23.82361,-46.13716 -23.82765,-46.13096 -23.82185,-46.1285 -23.83528,-46.12792 -23.83497,-46.12737 -23.83816,-46.12603 -23.84015,-46.1276 -23.84124,-46.12891 -23.84004)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bertioga' AND n.slug = 'albatroz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bertioga', 'bertioga', 'Bairros Chácaras', 'bairros-chacaras', 'sp-bertioga-bairros-chacaras', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bertioga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.05796 -23.79357,-46.05794 -23.79642,-46.08911 -23.80597,-46.08943 -23.80292,-46.09209 -23.79861,-46.09225 -23.79962,-46.09286 -23.79973,-46.09315 -23.79817,-46.09837 -23.79867,-46.09894 -23.79912,-46.10025 -23.79886,-46.09964 -23.79801,-46.09868 -23.79821,-46.0975 -23.79769,-46.09054 -23.79386,-46.09083 -23.79657,-46.0898 -23.79622,-46.08931 -23.7955,-46.08863 -23.79553,-46.08707 -23.79712,-46.0861 -23.79963,-46.08496 -23.80075,-46.08435 -23.80074,-46.08433 -23.79507,-46.08523 -23.79515,-46.08618 -23.79585,-46.08642 -23.79566,-46.08723 -23.79228,-46.08944 -23.79132,-46.09079 -23.78988,-46.09074 -23.7894,-46.08994 -23.78899,-46.08461 -23.78935,-46.08461 -23.78862,-46.08717 -23.78626,-46.09027 -23.78786,-46.09084 -23.78745,-46.09018 -23.78601,-46.0883 -23.78547,-46.08747 -23.78472,-46.08495 -23.78494,-46.08328 -23.78421,-46.08238 -23.78423,-46.08119 -23.78244,-46.07976 -23.78335,-46.079 -23.78333,-46.0793 -23.78431,-46.08217 -23.78529,-46.08157 -23.78614,-46.08019 -23.78521,-46.07985 -23.78542,-46.07976 -23.78812,-46.08056 -23.78851,-46.08009 -23.78885,-46.07936 -23.78839,-46.07891 -23.7871,-46.07778 -23.78638,-46.07753 -23.78481,-46.07668 -23.78543,-46.07548 -23.7849,-46.07408 -23.78515,-46.07231 -23.78595,-46.07079 -23.78872,-46.06779 -23.78909,-46.06628 -23.7892,-46.05801 -23.78655,-46.05796 -23.79357)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bertioga' AND n.slug = 'bairros-chacaras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bertioga', 'bertioga', 'Boraceia', 'boraceia', 'sp-bertioga-boraceia', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bertioga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.85879 -23.72871,-45.85783 -23.72873,-45.85779 -23.72921,-45.85683 -23.72995,-45.8563 -23.72914,-45.85481 -23.72927,-45.85475 -23.73044,-45.85399 -23.73131,-45.85419 -23.7315,-45.8528 -23.73255,-45.85176 -23.73256,-45.82374 -23.74043,-45.84001 -23.75592,-45.8427 -23.75592,-45.86274 -23.75835,-45.86327 -23.74583,-45.86295 -23.73144,-45.86094 -23.7301,-45.86142 -23.72898,-45.85879 -23.72871)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bertioga' AND n.slug = 'boraceia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bertioga', 'bertioga', 'Buriqui Costa Nativa', 'buriqui-costa-nativa', 'sp-bertioga-buriqui-costa-nativa', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bertioga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.09443 -23.82046,-46.09413 -23.82355,-46.10389 -23.82762,-46.10536 -23.8258,-46.11014 -23.81442,-46.09547 -23.80981,-46.09443 -23.82046)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bertioga' AND n.slug = 'buriqui-costa-nativa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bertioga', 'bertioga', 'Caiubura', 'caiubura', 'sp-bertioga-caiubura', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bertioga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.19166 -23.88148,-46.19444 -23.88023,-46.1972 -23.88117,-46.19851 -23.88013,-46.19941 -23.88029,-46.1995 -23.87845,-46.20029 -23.87643,-46.20135 -23.87607,-46.20255 -23.87479,-46.20446 -23.8747,-46.20487 -23.87277,-46.20677 -23.87155,-46.20796 -23.87011,-46.20702 -23.87046,-46.20621 -23.87166,-46.20585 -23.8716,-46.20504 -23.87023,-46.20462 -23.87049,-46.20488 -23.87164,-46.2042 -23.87307,-46.20262 -23.87332,-46.20186 -23.87278,-46.20056 -23.8735,-46.20027 -23.87288,-46.20055 -23.87145,-46.19934 -23.86831,-46.19693 -23.8714,-46.19632 -23.87148,-46.19606 -23.87121,-46.19648 -23.86933,-46.19484 -23.86591,-46.19381 -23.86544,-46.19289 -23.86677,-46.19214 -23.86698,-46.19164 -23.86625,-46.19186 -23.86444,-46.19097 -23.8642,-46.19079 -23.86334,-46.18976 -23.86285,-46.18945 -23.86189,-46.18816 -23.861,-46.18758 -23.8613,-46.18685 -23.86094,-46.18517 -23.86152,-46.18564 -23.86246,-46.18539 -23.86295,-46.18332 -23.86171,-46.18196 -23.86303,-46.18112 -23.86488,-46.18166 -23.86553,-46.18171 -23.86642,-46.18146 -23.86683,-46.1806 -23.86681,-46.18095 -23.87062,-46.18058 -23.8719,-46.18066 -23.87354,-46.18024 -23.87442,-46.1793 -23.87461,-46.17775 -23.87317,-46.1743 -23.87261,-46.17352 -23.87284,-46.17208 -23.87431,-46.17184 -23.87534,-46.17218 -23.87646,-46.16833 -23.87631,-46.1658 -23.87712,-46.17049 -23.88224,-46.17193 -23.88302,-46.17384 -23.88604,-46.1779 -23.88757,-46.17745 -23.88636,-46.17861 -23.88631,-46.17926 -23.88583,-46.17913 -23.88551,-46.1784 -23.88561,-46.17807 -23.88513,-46.17913 -23.88431,-46.17803 -23.88333,-46.17863 -23.88337,-46.17848 -23.88233,-46.18055 -23.88255,-46.18223 -23.88184,-46.18573 -23.8821,-46.1893 -23.88165,-46.19157 -23.88251,-46.19135 -23.88169,-46.19166 -23.88148)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bertioga' AND n.slug = 'caiubura'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bertioga', 'bertioga', 'Centro', 'centro', 'sp-bertioga-centro', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bertioga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.14033 -23.83077,-46.13979 -23.83025,-46.1276 -23.84124,-46.13137 -23.84513,-46.13369 -23.84936,-46.13446 -23.85227,-46.13444 -23.85327,-46.13389 -23.85421,-46.13436 -23.8553,-46.13893 -23.85615,-46.14154 -23.85622,-46.14235 -23.85587,-46.14383 -23.85637,-46.145 -23.85645,-46.14556 -23.85498,-46.1459 -23.85308,-46.14577 -23.84943,-46.1489 -23.8467,-46.14562 -23.84602,-46.1438 -23.8449,-46.14268 -23.84355,-46.14236 -23.84271,-46.14316 -23.84126,-46.14257 -23.8402,-46.14235 -23.83772,-46.14811 -23.83418,-46.1439 -23.83309,-46.14033 -23.83077)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bertioga' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bertioga', 'bertioga', 'Costa do Sol', 'costa-do-sol', 'sp-bertioga-costa-do-sol', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bertioga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.90385 -23.76474,-45.92161 -23.76852,-45.94134 -23.77362,-45.94435 -23.7653,-45.9235 -23.75838,-45.90008 -23.75126,-45.89931 -23.75523,-45.89927 -23.75862,-45.89696 -23.76227,-45.9003 -23.7638,-45.90385 -23.76474)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bertioga' AND n.slug = 'costa-do-sol'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bertioga', 'bertioga', 'Guaratuba', 'guaratuba', 'sp-bertioga-guaratuba', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bertioga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.95656 -23.77396,-45.95821 -23.77405,-45.95921 -23.76525,-45.95772 -23.76526,-45.95769 -23.76367,-45.94693 -23.76229,-45.94694 -23.76598,-45.94435 -23.7653,-45.94218 -23.77141,-45.94134 -23.77362,-45.95644 -23.77794,-45.95656 -23.77396)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bertioga' AND n.slug = 'guaratuba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bertioga', 'bertioga', 'Indaiá', 'indaia', 'sp-bertioga-indaia', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bertioga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.05602 -23.81342,-46.05734 -23.81303,-46.0639 -23.81307,-46.06426 -23.8028,-46.05791 -23.8024,-46.05794 -23.79642,-46.0498 -23.79404,-46.04801 -23.79799,-46.04393 -23.81069,-46.04264 -23.81066,-46.04218 -23.81108,-46.04081 -23.81594,-46.04096 -23.8175,-46.04281 -23.81838,-46.04119 -23.82117,-46.04331 -23.82317,-46.04316 -23.82401,-46.04378 -23.82448,-46.04641 -23.81961,-46.0474 -23.81852,-46.05177 -23.81518,-46.05602 -23.81342)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bertioga' AND n.slug = 'indaia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bertioga', 'bertioga', 'Jardim Raphael', 'jardim-raphael', 'sp-bertioga-jardim-raphael', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bertioga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.09443 -23.82046,-46.09541 -23.80987,-46.09575 -23.80994,-46.09521 -23.8095,-46.09559 -23.80771,-46.09536 -23.80673,-46.0923 -23.80456,-46.09191 -23.80708,-46.09122 -23.8072,-46.08932 -23.80618,-46.08893 -23.80672,-46.08921 -23.80722,-46.08131 -23.81824,-46.0905 -23.82173,-46.09413 -23.82355,-46.09443 -23.82046)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bertioga' AND n.slug = 'jardim-raphael'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bertioga', 'bertioga', 'Jardim Vicente de Carvalho', 'jardim-vicente-de-carvalho', 'sp-bertioga-jardim-vicente-de-carvalho', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bertioga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.14867 -23.82183,-46.13985 -23.83021,-46.14141 -23.8317,-46.14421 -23.83322,-46.1505 -23.83456,-46.1505 -23.83229,-46.15004 -23.83222,-46.15087 -23.83011,-46.15207 -23.82899,-46.15303 -23.8285,-46.15443 -23.82843,-46.15484 -23.82793,-46.15381 -23.82367,-46.15365 -23.81999,-46.15266 -23.81799,-46.14867 -23.82183)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bertioga' AND n.slug = 'jardim-vicente-de-carvalho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bertioga', 'bertioga', 'Maitinga', 'maitinga', 'sp-bertioga-maitinga', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bertioga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.11824 -23.83495,-46.12544 -23.83984,-46.12603 -23.84015,-46.12668 -23.83953,-46.12737 -23.83816,-46.12792 -23.83497,-46.1285 -23.83528,-46.13096 -23.82185,-46.13233 -23.81323,-46.13173 -23.80987,-46.1312 -23.8092,-46.13063 -23.80937,-46.13115 -23.81179,-46.13054 -23.81286,-46.12787 -23.81359,-46.12348 -23.81353,-46.12254 -23.81413,-46.12212 -23.81499,-46.12082 -23.81541,-46.11918 -23.81443,-46.11881 -23.81344,-46.11807 -23.81374,-46.11829 -23.81463,-46.11778 -23.82532,-46.11623 -23.83365,-46.11824 -23.83495)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bertioga' AND n.slug = 'maitinga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bertioga', 'bertioga', 'Morada da Praia', 'morada-da-praia', 'sp-bertioga-morada-da-praia', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bertioga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.86971 -23.73812,-45.87131 -23.73024,-45.87403 -23.71001,-45.86469 -23.7092,-45.86295 -23.73144,-45.86305 -23.73785,-45.86327 -23.74583,-45.86269 -23.75759,-45.86527 -23.75787,-45.86971 -23.73812)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bertioga' AND n.slug = 'morada-da-praia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bertioga', 'bertioga', 'Rio da Praia', 'rio-da-praia', 'sp-bertioga-rio-da-praia', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bertioga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.11761 -23.82649,-46.11829 -23.81463,-46.11807 -23.81374,-46.11881 -23.81344,-46.11856 -23.81215,-46.11638 -23.81094,-46.11599 -23.81378,-46.11506 -23.81365,-46.11465 -23.81499,-46.1158 -23.81513,-46.11563 -23.81609,-46.11536 -23.81601,-46.11014 -23.81442,-46.10536 -23.8258,-46.10389 -23.82762,-46.11623 -23.83365,-46.11761 -23.82649)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bertioga' AND n.slug = 'rio-da-praia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bertioga', 'bertioga', 'Riviera', 'riviera', 'sp-bertioga-riviera', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bertioga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.00128 -23.7967,-46.0011 -23.7985,-46.00507 -23.79813,-46.01096 -23.79933,-46.02097 -23.80278,-46.03501 -23.80946,-46.03768 -23.81156,-46.03884 -23.81307,-46.0399 -23.81506,-46.04028 -23.81789,-46.04096 -23.8175,-46.04082 -23.8159,-46.04218 -23.81108,-46.0428 -23.81063,-46.04393 -23.81069,-46.04801 -23.79799,-46.0498 -23.79404,-46.00625 -23.78085,-46.00128 -23.7967)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bertioga' AND n.slug = 'riviera'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bertioga', 'bertioga', 'São João', 'sao-joao', 'sp-bertioga-sao-joao', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bertioga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.17352 -23.87284,-46.17544 -23.87261,-46.17775 -23.87317,-46.17793 -23.87059,-46.17616 -23.8697,-46.17609 -23.8692,-46.17549 -23.86901,-46.17413 -23.86722,-46.17315 -23.86741,-46.17116 -23.8652,-46.17115 -23.8646,-46.17291 -23.86477,-46.17415 -23.86443,-46.17617 -23.86493,-46.17603 -23.86302,-46.17443 -23.86142,-46.17447 -23.86102,-46.17503 -23.8608,-46.17437 -23.86007,-46.17449 -23.85976,-46.17884 -23.85889,-46.17959 -23.85854,-46.17953 -23.8576,-46.1802 -23.85662,-46.18109 -23.85633,-46.1819 -23.85655,-46.18231 -23.85689,-46.18289 -23.85664,-46.18208 -23.85611,-46.18185 -23.85496,-46.17991 -23.85541,-46.17881 -23.85438,-46.1789 -23.85232,-46.17861 -23.85172,-46.17777 -23.85148,-46.17815 -23.85023,-46.17671 -23.84956,-46.17564 -23.8478,-46.17583 -23.84683,-46.17495 -23.84691,-46.17314 -23.8444,-46.17291 -23.8438,-46.17323 -23.84341,-46.16632 -23.8303,-46.16401 -23.83022,-46.163 -23.82966,-46.16249 -23.82867,-46.15654 -23.82699,-46.15476 -23.83038,-46.15183 -23.83344,-46.15229 -23.83815,-46.15165 -23.84079,-46.15085 -23.84196,-46.14916 -23.84284,-46.14773 -23.84293,-46.1446 -23.84191,-46.14373 -23.84212,-46.14325 -23.84276,-46.14359 -23.84347,-46.14482 -23.84408,-46.15143 -23.8455,-46.15364 -23.84687,-46.15457 -23.85,-46.15714 -23.85516,-46.15774 -23.85735,-46.1578 -23.86028,-46.15692 -23.86238,-46.15852 -23.86861,-46.15909 -23.87004,-46.16147 -23.87318,-46.1658 -23.87712,-46.16833 -23.87631,-46.17218 -23.87646,-46.17185 -23.8756,-46.172 -23.87447,-46.17352 -23.87284)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bertioga' AND n.slug = 'sao-joao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bertioga', 'bertioga', 'São Lourenço', 'sao-lourenco', 'sp-bertioga-sao-lourenco', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bertioga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.00181 -23.79509,-46.00625 -23.78085,-45.99406 -23.77758,-45.99256 -23.77724,-45.99183 -23.79011,-45.99226 -23.79145,-45.99206 -23.79181,-45.99359 -23.79426,-45.99404 -23.79581,-45.99362 -23.79672,-45.99611 -23.79864,-45.99887 -23.80012,-46.0011 -23.7985,-46.00099 -23.79758,-46.00181 -23.79509)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bertioga' AND n.slug = 'sao-lourenco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bertioga', 'bertioga', 'Vista Linda', 'vista-linda', 'sp-bertioga-vista-linda', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bertioga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.06391 -23.81214,-46.0639 -23.81307,-46.07062 -23.81447,-46.08131 -23.81824,-46.08921 -23.80722,-46.08893 -23.80672,-46.08947 -23.80616,-46.07313 -23.80097,-46.05794 -23.79642,-46.05791 -23.8024,-46.06426 -23.8028,-46.06391 -23.81214)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bertioga' AND n.slug = 'vista-linda'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Boituva (3507001) — 57 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'boituva', 'Boituva', '/maps/sp-boituva.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AA', 'aa', 'sp-boituva-aa', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.685 -23.2831,-47.68611 -23.2823,-47.67886 -23.27921,-47.67596 -23.28232,-47.67525 -23.28482,-47.68234 -23.28824,-47.685 -23.2831)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'aa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AB', 'ab', 'sp-boituva-ab', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.67596 -23.28232,-47.6791 -23.27887,-47.68029 -23.27522,-47.67562 -23.27474,-47.67326 -23.27435,-47.67303 -23.28422,-47.67525 -23.28482,-47.67596 -23.28232)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'ab'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AC', 'ac', 'sp-boituva-ac', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66852 -23.26678,-47.66655 -23.27,-47.66453 -23.27217,-47.664 -23.27215,-47.66165 -23.26742,-47.65993 -23.26775,-47.65962 -23.27491,-47.65776 -23.27525,-47.65473 -23.27706,-47.65736 -23.27886,-47.65819 -23.28044,-47.65985 -23.28036,-47.65979 -23.27928,-47.65932 -23.27927,-47.65934 -23.27663,-47.66153 -23.27591,-47.66269 -23.27604,-47.66312 -23.27618,-47.66396 -23.27561,-47.66642 -23.27591,-47.67047 -23.27851,-47.67184 -23.27871,-47.67185 -23.27755,-47.67319 -23.27769,-47.67328 -23.27145,-47.67744 -23.27167,-47.67748 -23.26944,-47.67338 -23.26777,-47.66852 -23.26678)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'ac'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AD', 'ad', 'sp-boituva-ad', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.67316 -23.27884,-47.67319 -23.27769,-47.67185 -23.27755,-47.67184 -23.27871,-47.67047 -23.27851,-47.66856 -23.2773,-47.66799 -23.27768,-47.6676 -23.28069,-47.66708 -23.28262,-47.67303 -23.28422,-47.67316 -23.27884)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'ad'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AE', 'ae', 'sp-boituva-ae', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66456 -23.27565,-47.66526 -23.27722,-47.66532 -23.28215,-47.66708 -23.28262,-47.66714 -23.28225,-47.66799 -23.27768,-47.66856 -23.2773,-47.66642 -23.27591,-47.66456 -23.27565)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'ae'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AF', 'af', 'sp-boituva-af', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.69387 -23.28339,-47.69019 -23.29109,-47.69438 -23.29236,-47.69654 -23.29372,-47.69877 -23.29399,-47.70042 -23.29365,-47.70212 -23.29278,-47.70326 -23.29014,-47.70149 -23.28587,-47.69418 -23.28278,-47.69387 -23.28339)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'af'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AG', 'ag', 'sp-boituva-ag', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.65341 -23.28075,-47.65402 -23.28172,-47.65819 -23.28044,-47.65736 -23.27886,-47.65473 -23.27706,-47.65776 -23.27525,-47.65962 -23.27491,-47.65993 -23.26775,-47.65673 -23.26697,-47.65653 -23.26468,-47.63827 -23.2614,-47.63717 -23.26518,-47.62504 -23.26505,-47.62642 -23.2665,-47.62661 -23.26792,-47.6286 -23.26982,-47.62945 -23.27004,-47.63026 -23.27125,-47.63025 -23.27234,-47.6323 -23.27434,-47.63536 -23.27548,-47.63635 -23.2771,-47.63786 -23.27854,-47.63844 -23.27854,-47.63722 -23.28127,-47.63584 -23.28275,-47.63948 -23.28579,-47.64253 -23.28625,-47.64846 -23.28272,-47.65341 -23.28075)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'ag'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AH', 'ah', 'sp-boituva-ah', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.64892 -23.30625,-47.65109 -23.29035,-47.65103 -23.2888,-47.65147 -23.28821,-47.64769 -23.28819,-47.64181 -23.28594,-47.63965 -23.28586,-47.63691 -23.28352,-47.63663 -23.28385,-47.63715 -23.28431,-47.63758 -23.28565,-47.63798 -23.28832,-47.63926 -23.29195,-47.6401 -23.29343,-47.64151 -23.29477,-47.64469 -23.3019,-47.64512 -23.30575,-47.63886 -23.30681,-47.64026 -23.31238,-47.63998 -23.31429,-47.63877 -23.31592,-47.64592 -23.31133,-47.64852 -23.30787,-47.64892 -23.30625)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'ah'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AJ', 'aj', 'sp-boituva-aj', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66528 -23.28794,-47.66442 -23.28704,-47.66382 -23.28735,-47.66152 -23.2868,-47.66139 -23.28462,-47.66059 -23.28476,-47.6602 -23.28287,-47.65898 -23.28311,-47.65275 -23.28767,-47.65315 -23.28902,-47.65398 -23.28991,-47.65534 -23.29,-47.66271 -23.28842,-47.66284 -23.28928,-47.66369 -23.2892,-47.66378 -23.29002,-47.66626 -23.29034,-47.66723 -23.29006,-47.66669 -23.28861,-47.66528 -23.28794)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'aj'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AK', 'ak', 'sp-boituva-ak', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66723 -23.29006,-47.66833 -23.29655,-47.67038 -23.30012,-47.67841 -23.29791,-47.67684 -23.29671,-47.67524 -23.29492,-47.67486 -23.29382,-47.67611 -23.29046,-47.67213 -23.29144,-47.66948 -23.29077,-47.66964 -23.2901,-47.66669 -23.28861,-47.66723 -23.29006)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'ak'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AL', 'al', 'sp-boituva-al', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.68592 -23.29055,-47.68568 -23.28952,-47.67839 -23.28639,-47.68023 -23.29397,-47.68062 -23.29696,-47.68686 -23.29526,-47.68592 -23.29055)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'al'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AM', 'am', 'sp-boituva-am', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.68592 -23.29055,-47.68686 -23.29526,-47.69306 -23.29407,-47.70196 -23.29474,-47.70204 -23.29284,-47.70029 -23.29373,-47.69877 -23.29399,-47.69654 -23.29372,-47.69438 -23.29236,-47.68568 -23.28952,-47.68592 -23.29055)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'am'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AN', 'an', 'sp-boituva-an', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.67519 -23.26436,-47.67278 -23.26476,-47.6721 -23.26743,-47.68124 -23.27099,-47.68218 -23.2658,-47.68198 -23.26473,-47.68031 -23.26176,-47.68117 -23.25804,-47.68404 -23.25478,-47.68819 -23.25177,-47.68962 -23.25004,-47.68858 -23.24995,-47.68161 -23.25172,-47.67979 -23.25149,-47.67824 -23.25103,-47.67749 -23.24981,-47.67529 -23.24846,-47.67296 -23.24782,-47.67082 -23.24765,-47.66922 -23.24849,-47.66697 -23.2484,-47.66604 -23.24798,-47.66617 -23.24925,-47.66837 -23.25187,-47.66986 -23.25583,-47.671 -23.25715,-47.67564 -23.26019,-47.67558 -23.26066,-47.67504 -23.26062,-47.67478 -23.26109,-47.67683 -23.26339,-47.67613 -23.2642,-47.67519 -23.26436)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'an'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AO', 'ao', 'sp-boituva-ao', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.6535 -23.24821,-47.64797 -23.2496,-47.64608 -23.25064,-47.64719 -23.25765,-47.64568 -23.2627,-47.66824 -23.26669,-47.66788 -23.26451,-47.66825 -23.26146,-47.66995 -23.25976,-47.671 -23.25715,-47.66986 -23.25583,-47.66837 -23.25187,-47.66617 -23.24925,-47.66604 -23.24798,-47.66549 -23.24744,-47.6621 -23.24839,-47.65799 -23.24763,-47.6535 -23.24821)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'ao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AP', 'ap', 'sp-boituva-ap', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.71993 -23.29241,-47.71848 -23.2946,-47.71741 -23.29473,-47.71785 -23.29602,-47.71923 -23.29537,-47.73355 -23.29302,-47.73491 -23.29438,-47.73514 -23.29576,-47.73444 -23.29635,-47.73285 -23.29593,-47.73139 -23.29829,-47.73005 -23.29963,-47.73474 -23.30209,-47.73554 -23.30104,-47.73662 -23.30098,-47.73879 -23.30248,-47.73841 -23.30352,-47.73494 -23.30725,-47.73442 -23.30734,-47.73702 -23.30792,-47.73968 -23.30631,-47.74204 -23.30421,-47.74402 -23.30341,-47.74298 -23.30107,-47.74235 -23.29839,-47.74271 -23.2954,-47.74319 -23.29428,-47.74517 -23.29341,-47.7464 -23.29212,-47.7483 -23.29174,-47.74869 -23.29126,-47.72783 -23.28356,-47.72157 -23.28283,-47.72158 -23.28816,-47.72332 -23.28888,-47.7242 -23.28999,-47.72251 -23.29232,-47.71993 -23.29241)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'ap'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AQ', 'aq', 'sp-boituva-aq', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.70326 -23.29014,-47.70204 -23.29284,-47.70196 -23.29474,-47.70034 -23.29457,-47.70013 -23.29609,-47.70081 -23.29794,-47.70195 -23.29889,-47.70234 -23.30033,-47.70231 -23.30139,-47.7003 -23.30583,-47.7003 -23.30832,-47.70517 -23.30772,-47.70967 -23.31518,-47.71267 -23.31314,-47.71379 -23.30794,-47.71476 -23.30891,-47.71599 -23.3059,-47.71112 -23.30284,-47.71315 -23.30061,-47.71516 -23.29999,-47.71661 -23.29647,-47.71785 -23.29602,-47.71741 -23.29473,-47.71848 -23.2946,-47.71993 -23.29241,-47.71786 -23.2825,-47.70691 -23.28143,-47.70326 -23.29014)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'aq'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AR', 'ar', 'sp-boituva-ar', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.68686 -23.29526,-47.67814 -23.29763,-47.68092 -23.30059,-47.68161 -23.30772,-47.6823 -23.30916,-47.68493 -23.31224,-47.69415 -23.31579,-47.69431 -23.31724,-47.69563 -23.31758,-47.69575 -23.31791,-47.6953 -23.31924,-47.6923 -23.31802,-47.6919 -23.31842,-47.69211 -23.31941,-47.69343 -23.32043,-47.69276 -23.32252,-47.69082 -23.32186,-47.68671 -23.32216,-47.68525 -23.3252,-47.68222 -23.32522,-47.68188 -23.33121,-47.68228 -23.33187,-47.68454 -23.33321,-47.68783 -23.33041,-47.69053 -23.32975,-47.69148 -23.33008,-47.69281 -23.33238,-47.69411 -23.33256,-47.69429 -23.33375,-47.69568 -23.3341,-47.6959 -23.33456,-47.69531 -23.33574,-47.69557 -23.33608,-47.69669 -23.33555,-47.69722 -23.33669,-47.69913 -23.33638,-47.69945 -23.33582,-47.69925 -23.33452,-47.69968 -23.33439,-47.70075 -23.33602,-47.70189 -23.33518,-47.70257 -23.3362,-47.7015 -23.32262,-47.70363 -23.32289,-47.7058 -23.32241,-47.70545 -23.32192,-47.70567 -23.32171,-47.70473 -23.31574,-47.70368 -23.3141,-47.70079 -23.31133,-47.7002 -23.30973,-47.7003 -23.30583,-47.70231 -23.30139,-47.70234 -23.30033,-47.70195 -23.29889,-47.70081 -23.29794,-47.70013 -23.29609,-47.70034 -23.29457,-47.69306 -23.29407,-47.68686 -23.29526)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'ar'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AT', 'at', 'sp-boituva-at', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.68962 -23.25004,-47.68819 -23.25177,-47.68404 -23.25478,-47.68117 -23.25804,-47.68031 -23.26176,-47.68198 -23.26473,-47.68218 -23.2658,-47.68124 -23.27099,-47.70643 -23.2813,-47.70708 -23.27967,-47.6837 -23.27022,-47.68428 -23.26694,-47.68424 -23.26493,-47.68313 -23.26182,-47.683 -23.26008,-47.68417 -23.25821,-47.68726 -23.25662,-47.69184 -23.25133,-47.69292 -23.24933,-47.69363 -23.24613,-47.69374 -23.24462,-47.69298 -23.23874,-47.69706 -23.23418,-47.70035 -23.23153,-47.70186 -23.22942,-47.70393 -23.22801,-47.7018 -23.22758,-47.70261 -23.22718,-47.70348 -23.22594,-47.70254 -23.22568,-47.70002 -23.22761,-47.69861 -23.2294,-47.69644 -23.23109,-47.69287 -23.23511,-47.69084 -23.23685,-47.6904 -23.23863,-47.69162 -23.2435,-47.69078 -23.24766,-47.68962 -23.25004)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'at'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AU', 'au', 'sp-boituva-au', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.67932 -23.31226,-47.67965 -23.31487,-47.67779 -23.31781,-47.6778 -23.31849,-47.67796 -23.31929,-47.67986 -23.32168,-47.67965 -23.32282,-47.67795 -23.32463,-47.67754 -23.3256,-47.67803 -23.32943,-47.68074 -23.33268,-47.68051 -23.33326,-47.68078 -23.33382,-47.68247 -23.33558,-47.6827 -23.3349,-47.68454 -23.33321,-47.68262 -23.33211,-47.68186 -23.33103,-47.68256 -23.3194,-47.68153 -23.30671,-47.68107 -23.30674,-47.67944 -23.31043,-47.67932 -23.31226)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'au'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AV', 'av', 'sp-boituva-av', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.65995 -23.31428,-47.66121 -23.31873,-47.66221 -23.32051,-47.65884 -23.32261,-47.65986 -23.32443,-47.66233 -23.32366,-47.66483 -23.33068,-47.66603 -23.33284,-47.66747 -23.33398,-47.67042 -23.33741,-47.67556 -23.33891,-47.67398 -23.33977,-47.6776 -23.34409,-47.68013 -23.34287,-47.68149 -23.34457,-47.68163 -23.34277,-47.68314 -23.34094,-47.68204 -23.33926,-47.68269 -23.33801,-47.68217 -23.33695,-47.68247 -23.33558,-47.68078 -23.33382,-47.68051 -23.33326,-47.6808 -23.33287,-47.68034 -23.3321,-47.6782 -23.32994,-47.67768 -23.32685,-47.67754 -23.3256,-47.67793 -23.32468,-47.67965 -23.32282,-47.67986 -23.32168,-47.67796 -23.31929,-47.6778 -23.31849,-47.67779 -23.31781,-47.67965 -23.31487,-47.67932 -23.31226,-47.67608 -23.3137,-47.67611 -23.31479,-47.67428 -23.31605,-47.67251 -23.31537,-47.67238 -23.31277,-47.67068 -23.31129,-47.66725 -23.31307,-47.66375 -23.31309,-47.65995 -23.31428)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'av'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AX', 'ax', 'sp-boituva-ax', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.65498 -23.30648,-47.6464 -23.31211,-47.64579 -23.31145,-47.63847 -23.31617,-47.63737 -23.31587,-47.63686 -23.31566,-47.6375 -23.31766,-47.64377 -23.3204,-47.64493 -23.3204,-47.64935 -23.31956,-47.65304 -23.31733,-47.65629 -23.31422,-47.65738 -23.31554,-47.65995 -23.31428,-47.6574 -23.3049,-47.65498 -23.30648)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'ax'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AY', 'ay', 'sp-boituva-ay', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.69211 -23.31941,-47.69185 -23.3185,-47.6923 -23.31802,-47.6954 -23.31923,-47.69572 -23.31764,-47.69431 -23.31724,-47.69415 -23.31579,-47.68493 -23.31224,-47.6823 -23.30916,-47.6817 -23.30785,-47.68256 -23.3194,-47.68222 -23.32522,-47.68525 -23.3252,-47.68671 -23.32216,-47.69082 -23.32186,-47.69276 -23.32252,-47.69343 -23.32043,-47.69211 -23.31941)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'ay'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'AZ', 'az', 'sp-boituva-az', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.67398 -23.33977,-47.67255 -23.34365,-47.66831 -23.34389,-47.6644 -23.34479,-47.66621 -23.34688,-47.67122 -23.34713,-47.67162 -23.34753,-47.66928 -23.34961,-47.67109 -23.35233,-47.67338 -23.3511,-47.67338 -23.34986,-47.67403 -23.34934,-47.67489 -23.35081,-47.6757 -23.35023,-47.677 -23.35016,-47.67713 -23.34978,-47.67729 -23.34842,-47.67811 -23.34751,-47.68066 -23.34754,-47.68054 -23.34592,-47.68149 -23.34457,-47.68013 -23.34287,-47.6776 -23.34409,-47.67398 -23.33977)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'az'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'BB', 'bb', 'sp-boituva-bb', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.71725 -23.27231,-47.72064 -23.27027,-47.72445 -23.26693,-47.7259 -23.26297,-47.72574 -23.26068,-47.72702 -23.25907,-47.72555 -23.2581,-47.72383 -23.25896,-47.72284 -23.25844,-47.72046 -23.25835,-47.71831 -23.25907,-47.71564 -23.25805,-47.71717 -23.26601,-47.71642 -23.26708,-47.7159 -23.26846,-47.71376 -23.26926,-47.71046 -23.27235,-47.70996 -23.27381,-47.71181 -23.27507,-47.71193 -23.27557,-47.71352 -23.27536,-47.71243 -23.27718,-47.71348 -23.27753,-47.71494 -23.27726,-47.71636 -23.27928,-47.71967 -23.27753,-47.72151 -23.27511,-47.71725 -23.27231)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'bb'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Boituville', 'boituville', 'sp-boituva-boituville', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.64817 -23.33818,-47.64903 -23.33951,-47.64814 -23.34565,-47.64421 -23.34618,-47.64602 -23.35894,-47.64995 -23.36158,-47.65079 -23.36828,-47.65231 -23.36818,-47.65174 -23.36395,-47.65304 -23.36392,-47.65301 -23.36487,-47.65551 -23.36493,-47.65484 -23.35604,-47.65676 -23.35685,-47.65919 -23.35615,-47.66232 -23.35453,-47.66354 -23.35301,-47.66283 -23.34593,-47.66192 -23.3432,-47.65737 -23.33814,-47.65402 -23.33819,-47.64878 -23.33678,-47.64769 -23.33713,-47.64817 -23.33818)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'boituville'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Campo Belo', 'campo-belo', 'sp-boituva-campo-belo', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.72551 -23.31704,-47.72808 -23.3178,-47.72915 -23.31448,-47.72775 -23.31369,-47.72651 -23.31309,-47.72551 -23.31704)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'campo-belo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Centro Empresarial Castello Branco', 'centro-empresarial-castello-branco', 'sp-boituva-centro-empresarial-castello-branco', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.6464 -23.31211,-47.65957 -23.30368,-47.6639 -23.30193,-47.67038 -23.30012,-47.66843 -23.29661,-47.66143 -23.29572,-47.65826 -23.29468,-47.65716 -23.29462,-47.65636 -23.2953,-47.65633 -23.29599,-47.65533 -23.29736,-47.65487 -23.29948,-47.65431 -23.29982,-47.6537 -23.30259,-47.64933 -23.30323,-47.64872 -23.3075,-47.64579 -23.31145,-47.6464 -23.31211)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'centro-empresarial-castello-branco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Chácara dos Pinhais', 'chacara-dos-pinhais', 'sp-boituva-chacara-dos-pinhais', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.63049 -23.30299,-47.63025 -23.30378,-47.63161 -23.30513,-47.63134 -23.30662,-47.63236 -23.30938,-47.63332 -23.31541,-47.63544 -23.31702,-47.63654 -23.31674,-47.63678 -23.31569,-47.63762 -23.31597,-47.63859 -23.31609,-47.63984 -23.31461,-47.64026 -23.31238,-47.63941 -23.30804,-47.63682 -23.30223,-47.63049 -23.30299)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'chacara-dos-pinhais'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Colina Nova Boituva', 'colina-nova-boituva', 'sp-boituva-colina-nova-boituva', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66823 -23.26673,-47.65653 -23.26468,-47.65673 -23.26697,-47.65993 -23.26775,-47.66165 -23.26742,-47.664 -23.27215,-47.66453 -23.27217,-47.66655 -23.27,-47.6679 -23.26752,-47.66818 -23.26761,-47.66852 -23.26678,-47.66823 -23.26673)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'colina-nova-boituva'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Estância Ubaitaba', 'estancia-ubaitaba', 'sp-boituva-estancia-ubaitaba', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.74902 -23.27106,-47.74828 -23.26981,-47.74808 -23.26719,-47.74813 -23.26626,-47.74404 -23.26333,-47.74429 -23.26474,-47.74527 -23.26667,-47.74482 -23.2686,-47.74902 -23.27106)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'estancia-ubaitaba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Green Ville', 'green-ville', 'sp-boituva-green-ville', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.63682 -23.30223,-47.63886 -23.30681,-47.64398 -23.30614,-47.64512 -23.30575,-47.64432 -23.30107,-47.64179 -23.29533,-47.64038 -23.29541,-47.63671 -23.29648,-47.63716 -23.29779,-47.63751 -23.30216,-47.63682 -23.30223)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'green-ville'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Jardim América', 'jardim-america', 'sp-boituva-jardim-america', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.67941 -23.29066,-47.67839 -23.28639,-47.67528 -23.28483,-47.67484 -23.28653,-47.67635 -23.29036,-47.67491 -23.29315,-47.6749 -23.29414,-47.67548 -23.29524,-47.67786 -23.29762,-47.68062 -23.29696,-47.67941 -23.29066)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'jardim-america'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'sp-boituva-jardim-das-palmeiras', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66589 -23.2823,-47.66559 -23.28234,-47.66477 -23.2854,-47.66345 -23.2871,-47.66382 -23.28735,-47.66442 -23.28704,-47.66507 -23.2876,-47.66741 -23.28903,-47.66854 -23.2838,-47.66809 -23.28368,-47.6683 -23.28295,-47.66589 -23.2823)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'jardim-das-palmeiras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Jardim Egídio Labronici', 'jardim-egidio-labronici', 'sp-boituva-jardim-egidio-labronici', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.67217 -23.287,-47.67303 -23.28422,-47.6683 -23.28295,-47.66809 -23.28368,-47.66854 -23.2838,-47.66774 -23.28775,-47.66741 -23.28903,-47.66964 -23.2901,-47.67217 -23.287)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'jardim-egidio-labronici'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Jardim Flamboyant', 'jardim-flamboyant', 'sp-boituva-jardim-flamboyant', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.65372 -23.28116,-47.65357 -23.28068,-47.64846 -23.28272,-47.65106 -23.28522,-47.65123 -23.28604,-47.65274 -23.28774,-47.65805 -23.28401,-47.66016 -23.28035,-47.65767 -23.28051,-47.65402 -23.28172,-47.65372 -23.28116)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'jardim-flamboyant'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Jardim Oreana', 'jardim-oreana', 'sp-boituva-jardim-oreana', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.67217 -23.287,-47.66964 -23.2901,-47.66948 -23.29077,-47.67213 -23.29144,-47.67611 -23.29046,-47.67632 -23.29068,-47.67622 -23.28957,-47.67484 -23.28653,-47.67528 -23.28483,-47.67303 -23.28422,-47.67217 -23.287)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'jardim-oreana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Jardim Parque Ecológico', 'jardim-parque-ecologico', 'sp-boituva-jardim-parque-ecologico', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.65385 -23.28984,-47.65444 -23.29194,-47.66066 -23.29082,-47.66171 -23.29081,-47.6616 -23.28874,-47.65599 -23.28995,-47.65385 -23.28984)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'jardim-parque-ecologico'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Jardim Santa Adélia', 'jardim-santa-adelia', 'sp-boituva-jardim-santa-adelia', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.63049 -23.30299,-47.63751 -23.30216,-47.63716 -23.29779,-47.63671 -23.29648,-47.64173 -23.29523,-47.64075 -23.29406,-47.63574 -23.29562,-47.63304 -23.29529,-47.63054 -23.2945,-47.62988 -23.29511,-47.6285 -23.29872,-47.62923 -23.30143,-47.63049 -23.30299)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'jardim-santa-adelia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Jardim São Paulo', 'jardim-sao-paulo', 'sp-boituva-jardim-sao-paulo', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.68362 -23.28118,-47.68611 -23.2823,-47.68815 -23.28071,-47.69226 -23.27871,-47.69241 -23.2778,-47.6934 -23.27663,-47.69385 -23.27619,-47.68118 -23.27096,-47.67978 -23.27737,-47.67886 -23.27921,-47.68362 -23.28118)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'jardim-sao-paulo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Jardim Valparaíso', 'jardim-valparaiso', 'sp-boituva-jardim-valparaiso', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.69418 -23.28278,-47.70149 -23.28587,-47.70326 -23.29014,-47.70484 -23.28671,-47.70691 -23.28143,-47.69688 -23.27744,-47.69418 -23.28278)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'jardim-valparaiso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Nova Rheata', 'nova-rheata', 'sp-boituva-nova-rheata', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.74555 -23.31665,-47.74627 -23.3171,-47.74684 -23.31911,-47.74854 -23.31975,-47.75199 -23.31973,-47.75261 -23.31671,-47.7531 -23.31681,-47.75337 -23.30928,-47.74578 -23.30901,-47.74595 -23.31448,-47.74525 -23.31521,-47.74555 -23.31665)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'nova-rheata'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Parque Ecológico', 'parque-ecologico', 'sp-boituva-parque-ecologico', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.65444 -23.29194,-47.65453 -23.29467,-47.65387 -23.29834,-47.65375 -23.29972,-47.65431 -23.29982,-47.65487 -23.29948,-47.65533 -23.29736,-47.65633 -23.29599,-47.65613 -23.29311,-47.65544 -23.29188,-47.65444 -23.29194)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'parque-ecologico'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Parque Nossa Senhora das Graças', 'parque-nossa-senhora-das-gracas', 'sp-boituva-parque-nossa-senhora-das-gracas', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66348 -23.28224,-47.66532 -23.28215,-47.66526 -23.27722,-47.66456 -23.27565,-47.66379 -23.27564,-47.66312 -23.27618,-47.66153 -23.27591,-47.65934 -23.27663,-47.65932 -23.27927,-47.65979 -23.27928,-47.65985 -23.28036,-47.66016 -23.28035,-47.65873 -23.28274,-47.65868 -23.28339,-47.66348 -23.28224)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'parque-nossa-senhora-das-gracas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Parque Novo Mundo', 'parque-novo-mundo', 'sp-boituva-parque-novo-mundo', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66831 -23.26635,-47.66823 -23.26673,-47.6721 -23.26743,-47.67278 -23.26476,-47.67613 -23.2642,-47.67623 -23.26373,-47.67678 -23.26368,-47.67683 -23.26328,-47.67548 -23.26161,-47.67478 -23.26109,-47.67504 -23.26062,-47.67558 -23.26066,-47.67564 -23.26019,-47.671 -23.25715,-47.66995 -23.25976,-47.66825 -23.26146,-47.66788 -23.26451,-47.66831 -23.26635)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'parque-novo-mundo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Parque Residencial Esplanada', 'parque-residencial-esplanada', 'sp-boituva-parque-residencial-esplanada', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.67365 -23.27164,-47.67328 -23.27145,-47.67326 -23.27435,-47.68004 -23.27518,-47.68118 -23.27096,-47.67748 -23.26944,-47.67744 -23.27167,-47.67365 -23.27164)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'parque-residencial-esplanada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Portal dos Pássaros', 'portal-dos-passaros', 'sp-boituva-portal-dos-passaros', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.65453 -23.29467,-47.65412 -23.29026,-47.65315 -23.28902,-47.65274 -23.28774,-47.65118 -23.28834,-47.64988 -23.29878,-47.65373 -23.29927,-47.65453 -23.29467)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'portal-dos-passaros'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Rancho dos Arcos', 'rancho-dos-arcos', 'sp-boituva-rancho-dos-arcos', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.71993 -23.29241,-47.72251 -23.29232,-47.7242 -23.28999,-47.72332 -23.28888,-47.72158 -23.28816,-47.72156 -23.28495,-47.72157 -23.28283,-47.71786 -23.2825,-47.71993 -23.29241)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'rancho-dos-arcos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Recanto Maravilha', 'recanto-maravilha', 'sp-boituva-recanto-maravilha', true, 48)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.73072 -23.30002,-47.73005 -23.29963,-47.73139 -23.29829,-47.73285 -23.29593,-47.73444 -23.29635,-47.73514 -23.29576,-47.73491 -23.29438,-47.73355 -23.29302,-47.71903 -23.29542,-47.71785 -23.29602,-47.71918 -23.29854,-47.7231 -23.30127,-47.72278 -23.30384,-47.72666 -23.30777,-47.72697 -23.30875,-47.72788 -23.30969,-47.72956 -23.30847,-47.73223 -23.30933,-47.73433 -23.30735,-47.73495 -23.30724,-47.73841 -23.30352,-47.73879 -23.30248,-47.73662 -23.30098,-47.73554 -23.30104,-47.73474 -23.30209,-47.73072 -23.30002)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'recanto-maravilha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Residencial Del Lorenzi', 'residencial-del-lorenzi', 'sp-boituva-residencial-del-lorenzi', true, 49)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66761 -23.29211,-47.66723 -23.29006,-47.66626 -23.29034,-47.66378 -23.29002,-47.66369 -23.2892,-47.66284 -23.28928,-47.66271 -23.28842,-47.66169 -23.28846,-47.66171 -23.29077,-47.66128 -23.29068,-47.6619 -23.29579,-47.66838 -23.29659,-47.66761 -23.29211)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'residencial-del-lorenzi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Residencial Flora Ville', 'residencial-flora-ville', 'sp-boituva-residencial-flora-ville', true, 50)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.64253 -23.28625,-47.64828 -23.2883,-47.65147 -23.28821,-47.65268 -23.28763,-47.65123 -23.28604,-47.65106 -23.28522,-47.64846 -23.28272,-47.64253 -23.28625)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'residencial-flora-ville'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;
COMMIT;
