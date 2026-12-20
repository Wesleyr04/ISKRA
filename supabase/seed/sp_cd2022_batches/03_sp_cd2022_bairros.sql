-- =============================================================================
-- ISKRA v4.4 — Bairros IBGE CD2022 (SP) · Lote 03
-- Pré-requisito: migration 202612200004_iskra_v4_territory_boundaries_uniqueness.sql
-- Idempotente (ON CONFLICT) · PostGIS qualificado em `extensions` · EPSG:4326
-- =============================================================================

BEGIN;
INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Esperança', 'jardim-esperanca', 'sp-catanduva-jardim-esperanca', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.95109 -21.13423,-48.95015 -21.13284,-48.95035 -21.13149,-48.95262 -21.12964,-48.95233 -21.12939,-48.95275 -21.12914,-48.95191 -21.12825,-48.95042 -21.12846,-48.94569 -21.12887,-48.9453 -21.12839,-48.94474 -21.12881,-48.94395 -21.12783,-48.9433 -21.12759,-48.94473 -21.131,-48.94663 -21.13213,-48.94972 -21.13316,-48.95109 -21.13423)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-esperanca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Imperial', 'jardim-imperial', 'sp-catanduva-jardim-imperial', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.02267 -21.13198,-49.04308 -21.11642,-49.04242 -21.11506,-49.04132 -21.11436,-49.03873 -21.11373,-49.03461 -21.11159,-49.02268 -21.1209,-49.01992 -21.11913,-49.01989 -21.12001,-49.01903 -21.12114,-49.0184 -21.12201,-49.01871 -21.12414,-49.0183 -21.12589,-49.01527 -21.13147,-49.01926 -21.13295,-49.02015 -21.13389,-49.02267 -21.13198)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-imperial'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Ipanema', 'jardim-ipanema', 'sp-catanduva-jardim-ipanema', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.98783 -21.12988,-48.98559 -21.13115,-48.98736 -21.13321,-48.9885 -21.13286,-48.99192 -21.13241,-48.99292 -21.12845,-48.99095 -21.12815,-48.98783 -21.12988)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-ipanema'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Júlia Caparroz', 'jardim-julia-caparroz', 'sp-catanduva-jardim-julia-caparroz', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.95876 -21.10966,-48.95912 -21.11147,-48.95839 -21.1116,-48.95863 -21.11223,-48.96201 -21.11164,-48.96119 -21.10925,-48.95876 -21.10966)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-julia-caparroz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Monte Líbano', 'jardim-monte-libano', 'sp-catanduva-jardim-monte-libano', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.96532 -21.16428,-48.97025 -21.16152,-48.97025 -21.16115,-48.97508 -21.15824,-48.97089 -21.15334,-48.96916 -21.15485,-48.96941 -21.15598,-48.96891 -21.15529,-48.96628 -21.15648,-48.96636 -21.15706,-48.96538 -21.15898,-48.96317 -21.15801,-48.9625 -21.16603,-48.96532 -21.16428)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-monte-libano'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Moreschi', 'jardim-moreschi', 'sp-catanduva-jardim-moreschi', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.95386 -21.1353,-48.95765 -21.13407,-48.9572 -21.13342,-48.95587 -21.13212,-48.95316 -21.13437,-48.95386 -21.1353)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-moreschi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Nações Unidas', 'jardim-nacoes-unidas', 'sp-catanduva-jardim-nacoes-unidas', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.96278 -21.15102,-48.96301 -21.15156,-48.96368 -21.15162,-48.96338 -21.1549,-48.96554 -21.15391,-48.96691 -21.15335,-48.96623 -21.15194,-48.96573 -21.15213,-48.96469 -21.15072,-48.96378 -21.15108,-48.96339 -21.15057,-48.96278 -21.15102)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-nacoes-unidas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Oriental', 'jardim-oriental', 'sp-catanduva-jardim-oriental', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.93092 -21.1686,-48.93325 -21.1701,-48.94339 -21.16447,-48.94212 -21.16245,-48.94136 -21.16285,-48.94071 -21.1618,-48.93974 -21.16027,-48.93284 -21.1612,-48.92852 -21.16384,-48.92728 -21.16583,-48.93092 -21.1686)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-oriental'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Pedro Borgonovi', 'jardim-pedro-borgonovi', 'sp-catanduva-jardim-pedro-borgonovi', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.95602 -21.11254,-48.95854 -21.11215,-48.95839 -21.1116,-48.95912 -21.11147,-48.95876 -21.10966,-48.95695 -21.10997,-48.95573 -21.11084,-48.95378 -21.11123,-48.9538 -21.1118,-48.954 -21.11245,-48.95278 -21.11449,-48.95529 -21.11567,-48.95602 -21.11254)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-pedro-borgonovi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Primavera', 'jardim-primavera', 'sp-catanduva-jardim-primavera', true, 48)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.97908 -21.15563,-48.97859 -21.15596,-48.98057 -21.15827,-48.98255 -21.15702,-48.98275 -21.15726,-48.98388 -21.15656,-48.98199 -21.15376,-48.97908 -21.15563)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-primavera'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Salles', 'jardim-salles', 'sp-catanduva-jardim-salles', true, 49)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.97338 -21.11616,-48.97224 -21.11301,-48.96785 -21.11114,-48.96912 -21.11406,-48.96866 -21.11413,-48.96882 -21.11511,-48.96814 -21.11522,-48.96894 -21.12115,-48.97283 -21.1206,-48.97371 -21.11842,-48.97338 -21.11616)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-salles'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Santa Helena', 'jardim-santa-helena', 'sp-catanduva-jardim-santa-helena', true, 50)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.96186 -21.14883,-48.96066 -21.14975,-48.96169 -21.1509,-48.96231 -21.15044,-48.96278 -21.15102,-48.96339 -21.15057,-48.96288 -21.14998,-48.96388 -21.1492,-48.96383 -21.14864,-48.96492 -21.14806,-48.96437 -21.14685,-48.96186 -21.14883)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-santa-helena'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Santa Rosa', 'jardim-santa-rosa', 'sp-catanduva-jardim-santa-rosa', true, 51)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.95985 -21.13749,-48.95902 -21.13503,-48.95397 -21.13657,-48.95563 -21.13889,-48.95628 -21.14078,-48.9574 -21.14258,-48.95867 -21.14174,-48.95987 -21.13978,-48.96057 -21.13956,-48.95985 -21.13749)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-santa-rosa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim São Domingos', 'jardim-sao-domingos', 'sp-catanduva-jardim-sao-domingos', true, 52)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.95173 -21.13726,-48.9495 -21.13793,-48.94968 -21.13848,-48.9485 -21.13883,-48.95101 -21.14154,-48.95146 -21.14202,-48.95266 -21.1415,-48.95563 -21.13889,-48.95397 -21.13657,-48.95173 -21.13726)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-sao-domingos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Shangri-lá', 'jardim-shangri-la', 'sp-catanduva-jardim-shangri-la', true, 53)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.99741 -21.13598,-49.00426 -21.14049,-49.00457 -21.14103,-49.00556 -21.1409,-49.00472 -21.13982,-49.00473 -21.13912,-49.00754 -21.13778,-49.00687 -21.13359,-48.99917 -21.13297,-48.99787 -21.13458,-48.99741 -21.13598)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-shangri-la'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Soto', 'jardim-soto', 'sp-catanduva-jardim-soto', true, 54)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.97431 -21.14718,-48.97469 -21.14698,-48.97351 -21.14518,-48.96837 -21.14692,-48.96724 -21.14878,-48.96795 -21.14955,-48.96867 -21.14928,-48.96995 -21.15216,-48.9726 -21.15551,-48.97347 -21.15644,-48.97394 -21.15569,-48.97538 -21.15731,-48.97579 -21.15641,-48.9766 -21.15733,-48.97908 -21.15563,-48.97713 -21.15337,-48.97757 -21.1529,-48.97668 -21.15065,-48.97431 -21.14718)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-soto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Tarraf II', 'jardim-tarraf-ii', 'sp-catanduva-jardim-tarraf-ii', true, 55)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.9687 -21.11352,-48.96785 -21.11114,-48.96163 -21.10845,-48.96167 -21.10914,-48.96119 -21.10925,-48.96182 -21.11099,-48.96337 -21.11503,-48.96912 -21.11406,-48.9687 -21.11352)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-tarraf-ii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Vertoni', 'jardim-vertoni', 'sp-catanduva-jardim-vertoni', true, 56)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.95485 -21.13111,-48.95275 -21.12914,-48.95233 -21.12939,-48.95262 -21.12964,-48.95035 -21.13149,-48.95024 -21.13302,-48.95273 -21.13556,-48.95386 -21.1353,-48.95316 -21.13437,-48.95587 -21.13212,-48.95485 -21.13111)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-vertoni'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Loteamento Miguel Elias', 'loteamento-miguel-elias', 'sp-catanduva-loteamento-miguel-elias', true, 57)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.99851 -21.1508,-48.99351 -21.15467,-48.99385 -21.15507,-48.99433 -21.15464,-48.99652 -21.15631,-48.99854 -21.15643,-49.00233 -21.1595,-49.008 -21.16467,-49.00986 -21.16843,-49.02088 -21.14587,-49.02759 -21.14073,-49.02595 -21.13921,-49.02183 -21.13614,-49.02028 -21.13408,-48.99851 -21.1508)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'loteamento-miguel-elias'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Morada dos Executivos', 'morada-dos-executivos', 'sp-catanduva-morada-dos-executivos', true, 58)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.94956 -21.11501,-48.94639 -21.11371,-48.94279 -21.11343,-48.94344 -21.11773,-48.94655 -21.11725,-48.94836 -21.11949,-48.95002 -21.12077,-48.95107 -21.12,-48.9511 -21.12041,-48.95175 -21.12025,-48.95552 -21.11836,-48.95522 -21.11678,-48.95529 -21.11567,-48.95278 -21.11449,-48.954 -21.11245,-48.95378 -21.11123,-48.95269 -21.11066,-48.95296 -21.10961,-48.94961 -21.10883,-48.94968 -21.10822,-48.94773 -21.10831,-48.94782 -21.10677,-48.94714 -21.10596,-48.94629 -21.10706,-48.9461 -21.11181,-48.94809 -21.11284,-48.94956 -21.11501)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'morada-dos-executivos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Morada dos Pássaros', 'morada-dos-passaros', 'sp-catanduva-morada-dos-passaros', true, 59)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.94624 -21.10119,-48.94753 -21.10097,-48.94701 -21.1047,-48.95582 -21.10621,-48.96163 -21.10845,-48.96154 -21.10778,-48.9613 -21.10584,-48.96319 -21.09936,-48.94731 -21.09566,-48.94624 -21.10119)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'morada-dos-passaros'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Nosso Teto', 'nosso-teto', 'sp-catanduva-nosso-teto', true, 60)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.94701 -21.12399,-48.94734 -21.12553,-48.94716 -21.12759,-48.95004 -21.12726,-48.95109 -21.12716,-48.94701 -21.12399)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'nosso-teto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Nova Catanduva', 'nova-catanduva', 'sp-catanduva-nova-catanduva', true, 61)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.94716 -21.12759,-48.94713 -21.12882,-48.9522 -21.12811,-48.95109 -21.12716,-48.94716 -21.12759)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'nova-catanduva'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Parque Flamingo', 'parque-flamingo', 'sp-catanduva-parque-flamingo', true, 62)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.99933 -21.12754,-48.99979 -21.12484,-48.99461 -21.12258,-48.9921 -21.1243,-48.98998 -21.12537,-48.99095 -21.12815,-48.99899 -21.12939,-48.99933 -21.12754)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'parque-flamingo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Parque Glória I', 'parque-gloria-i', 'sp-catanduva-parque-gloria-i', true, 63)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.95615 -21.12639,-48.96048 -21.12575,-48.96042 -21.12331,-48.96008 -21.12299,-48.9587 -21.12357,-48.95884 -21.12398,-48.95887 -21.1243,-48.95777 -21.12436,-48.9577 -21.12397,-48.95665 -21.12402,-48.95056 -21.12672,-48.95109 -21.12716,-48.95615 -21.12639)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'parque-gloria-i'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Parque Glória II', 'parque-gloria-ii', 'sp-catanduva-parque-gloria-ii', true, 64)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.95373 -21.12531,-48.95665 -21.12402,-48.95887 -21.1243,-48.95857 -21.12337,-48.95654 -21.1234,-48.95296 -21.12495,-48.94891 -21.1254,-48.95056 -21.12672,-48.95373 -21.12531)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'parque-gloria-ii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Parque Glória III', 'parque-gloria-iii', 'sp-catanduva-parque-gloria-iii', true, 65)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.95857 -21.12337,-48.96008 -21.12299,-48.95889 -21.12133,-48.95727 -21.12011,-48.95633 -21.12175,-48.95562 -21.12122,-48.95529 -21.1214,-48.95537 -21.12196,-48.95333 -21.12283,-48.9471 -21.12393,-48.94891 -21.1254,-48.95296 -21.12495,-48.95654 -21.1234,-48.95857 -21.12337)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'parque-gloria-iii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Parque Glória IV', 'parque-gloria-iv', 'sp-catanduva-parque-gloria-iv', true, 66)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.95148 -21.12335,-48.95537 -21.12196,-48.95529 -21.1214,-48.95562 -21.12122,-48.95633 -21.12175,-48.95727 -21.12011,-48.95552 -21.11836,-48.95061 -21.1207,-48.94918 -21.12165,-48.94896 -21.12114,-48.94789 -21.12196,-48.94686 -21.12209,-48.94702 -21.12383,-48.95148 -21.12335)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'parque-gloria-iv'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Parque Glória V', 'parque-gloria-v', 'sp-catanduva-parque-gloria-v', true, 67)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.94676 -21.1238,-48.94428 -21.12184,-48.94198 -21.12492,-48.9433 -21.12759,-48.94435 -21.12834,-48.94474 -21.12881,-48.9453 -21.12839,-48.94569 -21.12887,-48.94713 -21.12882,-48.94734 -21.12553,-48.94676 -21.1238)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'parque-gloria-v'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Parque Glória VI', 'parque-gloria-vi', 'sp-catanduva-parque-gloria-vi', true, 68)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.94249 -21.12802,-48.94329 -21.12755,-48.94198 -21.12492,-48.94428 -21.12184,-48.9422 -21.1215,-48.93893 -21.12109,-48.94118 -21.12836,-48.94249 -21.12802)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'parque-gloria-vi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Parque Ipiranga', 'parque-ipiranga', 'sp-catanduva-parque-ipiranga', true, 69)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.98897 -21.1224,-48.98998 -21.12537,-48.99461 -21.12258,-48.99084 -21.12121,-48.99054 -21.12108,-48.98897 -21.1224)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'parque-ipiranga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Parque Iracema', 'parque-iracema', 'sp-catanduva-parque-iracema', true, 70)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.96201 -21.14645,-48.96204 -21.14508,-48.96614 -21.1454,-48.96838 -21.14261,-48.96883 -21.14118,-48.97168 -21.1391,-48.96928 -21.13333,-48.96668 -21.13752,-48.96705 -21.13767,-48.96648 -21.13813,-48.95987 -21.13978,-48.95804 -21.14218,-48.95419 -21.14367,-48.95265 -21.14544,-48.95182 -21.14721,-48.94924 -21.14727,-48.94864 -21.14807,-48.94839 -21.14793,-48.94444 -21.15343,-48.94859 -21.15884,-48.96186 -21.14883,-48.96201 -21.14645)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'parque-iracema'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Parque Joaquim Lopes', 'parque-joaquim-lopes', 'sp-catanduva-parque-joaquim-lopes', true, 71)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.98082 -21.15231,-48.98633 -21.15995,-48.9934 -21.15455,-48.99321 -21.15406,-48.99147 -21.1526,-48.98422 -21.14974,-48.98316 -21.15094,-48.98082 -21.15231)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'parque-joaquim-lopes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Parque Residencial Agudo Romão', 'parque-residencial-agudo-romao', 'sp-catanduva-parque-residencial-agudo-romao', true, 72)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.99495 -21.1536,-49.00039 -21.14936,-48.99888 -21.14761,-48.99852 -21.1475,-48.99483 -21.1502,-48.99369 -21.1494,-48.99184 -21.14636,-48.99413 -21.14414,-48.99256 -21.14241,-48.99005 -21.14182,-48.98675 -21.14173,-48.98452 -21.14182,-48.98314 -21.14247,-48.98479 -21.14418,-48.98377 -21.14514,-48.99351 -21.15467,-48.99495 -21.1536)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'parque-residencial-agudo-romao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Polo Coml. e Indl. Raul de Carvalho', 'polo-coml-e-indl-raul-de-carvalho', 'sp-catanduva-polo-coml-e-indl-raul-de-carvalho', true, 73)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.94624 -21.10119,-48.94731 -21.09566,-48.93854 -21.09364,-48.93783 -21.09863,-48.93944 -21.09932,-48.94018 -21.10361,-48.94392 -21.10421,-48.94701 -21.1047,-48.94753 -21.10097,-48.94624 -21.10119)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'polo-coml-e-indl-raul-de-carvalho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Polo Industrial Giordano Mestrinelli', 'polo-industrial-giordano-mestrinelli', 'sp-catanduva-polo-industrial-giordano-mestrinelli', true, 74)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.99959 -21.12621,-48.99834 -21.1329,-49.01733 -21.13437,-49.01878 -21.13406,-49.02015 -21.13389,-49.01926 -21.13295,-49.00707 -21.12768,-48.99979 -21.12484,-48.99959 -21.12621)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'polo-industrial-giordano-mestrinelli'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Residencial Agudo Romão 2', 'residencial-agudo-romao-2', 'sp-catanduva-residencial-agudo-romao-2', true, 75)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.99852 -21.1475,-49.00039 -21.14936,-49.00861 -21.14309,-49.00651 -21.14089,-49.00423 -21.14118,-49.00023 -21.1397,-48.99948 -21.13921,-48.99831 -21.13968,-48.99544 -21.14241,-48.99239 -21.14173,-48.99205 -21.14231,-48.99272 -21.14258,-48.99765 -21.14813,-48.99852 -21.1475)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'residencial-agudo-romao-2'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Residencial Anuar Pacha', 'residencial-anuar-pacha', 'sp-catanduva-residencial-anuar-pacha', true, 76)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.94212 -21.15834,-48.94349 -21.15585,-48.94281 -21.1553,-48.94584 -21.15151,-48.94246 -21.14894,-48.94015 -21.15114,-48.9385 -21.15188,-48.93747 -21.15233,-48.9364 -21.15413,-48.932 -21.15893,-48.92909 -21.15975,-48.92852 -21.16384,-48.93284 -21.1612,-48.93758 -21.16043,-48.9408 -21.16047,-48.94212 -21.15834)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'residencial-anuar-pacha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Residencial Cidade Jardim', 'residencial-cidade-jardim', 'sp-catanduva-residencial-cidade-jardim', true, 77)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.97011 -21.17262,-48.97523 -21.16855,-48.97033 -21.16127,-48.97018 -21.16151,-48.94956 -21.17402,-48.96437 -21.17738,-48.97011 -21.17262)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'residencial-cidade-jardim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Residencial Colina do Sol', 'residencial-colina-do-sol', 'sp-catanduva-residencial-colina-do-sol', true, 78)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.95967 -21.11736,-48.96108 -21.11577,-48.9633 -21.11482,-48.96231 -21.11159,-48.95724 -21.11242,-48.95602 -21.11254,-48.95529 -21.11567,-48.95552 -21.11836,-48.95787 -21.12055,-48.95967 -21.11736)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'residencial-colina-do-sol'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Residencial Diolfen Martani', 'residencial-diolfen-martani', 'sp-catanduva-residencial-diolfen-martani', true, 79)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.99694 -21.14099,-48.99831 -21.13968,-48.99948 -21.13921,-48.99812 -21.13808,-48.99556 -21.13778,-48.99123 -21.1371,-48.99145 -21.13956,-48.99095 -21.13967,-48.99107 -21.14205,-48.99205 -21.14231,-48.99239 -21.14173,-48.99544 -21.14241,-48.99694 -21.14099)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'residencial-diolfen-martani'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Residencial Esplanada', 'residencial-esplanada', 'sp-catanduva-residencial-esplanada', true, 80)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.01787 -21.12674,-49.0187 -21.1244,-49.0184 -21.12201,-49.01989 -21.12001,-49.01966 -21.11897,-49.01966 -21.11958,-49.01834 -21.12159,-49.01574 -21.12119,-49.01243 -21.12622,-49.01651 -21.12924,-49.01787 -21.12674)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'residencial-esplanada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Residencial Isabela', 'residencial-isabela', 'sp-catanduva-residencial-isabela', true, 81)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.98921 -21.13799,-48.9885 -21.13755,-48.98749 -21.13789,-48.98775 -21.1388,-48.98693 -21.13907,-48.98832 -21.1402,-48.98842 -21.14178,-48.99044 -21.14192,-48.99107 -21.14205,-48.99119 -21.14146,-48.99095 -21.13967,-48.99145 -21.13956,-48.99122 -21.13719,-48.98921 -21.13799)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'residencial-isabela'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Residencial Juliatti de Carvalho', 'residencial-juliatti-de-carvalho', 'sp-catanduva-residencial-juliatti-de-carvalho', true, 82)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.94344 -21.11773,-48.94279 -21.11343,-48.94639 -21.11371,-48.94956 -21.11501,-48.94809 -21.11284,-48.94431 -21.11132,-48.9405 -21.11145,-48.93609 -21.11082,-48.9348 -21.11969,-48.93714 -21.12078,-48.9393 -21.12114,-48.944 -21.12172,-48.94709 -21.12396,-48.94678 -21.12124,-48.94739 -21.12082,-48.94691 -21.12013,-48.9474 -21.12005,-48.94732 -21.11938,-48.94361 -21.11903,-48.94344 -21.11773)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'residencial-juliatti-de-carvalho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Residencial Maria Luiza Peres de Faria', 'residencial-maria-luiza-peres-de-faria', 'sp-catanduva-residencial-maria-luiza-peres-de-faria', true, 83)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.96337 -21.11503,-48.96383 -21.11595,-48.96883 -21.11508,-48.96866 -21.11413,-48.96337 -21.11503)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'residencial-maria-luiza-peres-de-faria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Residencial Paraíso', 'residencial-paraiso', 'sp-catanduva-residencial-paraiso', true, 84)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.96317 -21.15801,-48.96538 -21.15898,-48.96636 -21.15706,-48.96628 -21.15648,-48.96891 -21.15529,-48.96941 -21.15598,-48.96916 -21.15485,-48.97089 -21.15334,-48.97016 -21.15246,-48.96857 -21.15316,-48.96848 -21.15266,-48.96338 -21.1549,-48.96347 -21.15373,-48.96368 -21.15162,-48.96301 -21.15156,-48.96305 -21.1511,-48.96231 -21.15044,-48.96169 -21.1509,-48.96066 -21.14975,-48.95009 -21.15797,-48.94212 -21.16245,-48.94339 -21.16447,-48.93325 -21.1701,-48.93949 -21.17227,-48.94956 -21.17402,-48.9625 -21.16603,-48.96317 -21.15801)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'residencial-paraiso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Residencial Pedro Monteleone', 'residencial-pedro-monteleone', 'sp-catanduva-residencial-pedro-monteleone', true, 85)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.9986 -21.15647,-48.99652 -21.15631,-48.99433 -21.15464,-48.99385 -21.15507,-48.9934 -21.15455,-48.98633 -21.15995,-48.98778 -21.16329,-48.99144 -21.16932,-49.00159 -21.159,-48.9986 -21.15647)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'residencial-pedro-monteleone'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Residencial Primavera', 'residencial-primavera', 'sp-catanduva-residencial-primavera', true, 86)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.98736 -21.13321,-48.98927 -21.1344,-48.98966 -21.1362,-48.98921 -21.13799,-48.98996 -21.13762,-48.99139 -21.1371,-48.99192 -21.13241,-48.9893 -21.13262,-48.98736 -21.13321)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'residencial-primavera'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Residencial San Remo', 'residencial-san-remo', 'sp-catanduva-residencial-san-remo', true, 87)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.96201 -21.14645,-48.96186 -21.14883,-48.9646 -21.14668,-48.96614 -21.1454,-48.96204 -21.14508,-48.96201 -21.14645)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'residencial-san-remo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Residencial Santa Paula', 'residencial-santa-paula', 'sp-catanduva-residencial-santa-paula', true, 88)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.99767 -21.13802,-48.99875 -21.13839,-48.99995 -21.13959,-49.00431 -21.14109,-49.00457 -21.14103,-49.00426 -21.14049,-48.99741 -21.13598,-48.99767 -21.13802)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'residencial-santa-paula'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Residencial Sebastião Moraes', 'residencial-sebastiao-moraes', 'sp-catanduva-residencial-sebastiao-moraes', true, 89)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.94344 -21.11773,-48.94361 -21.11903,-48.94732 -21.11938,-48.9474 -21.12005,-48.94691 -21.12013,-48.94739 -21.12082,-48.94678 -21.12124,-48.94686 -21.12209,-48.94789 -21.12196,-48.94896 -21.12114,-48.94918 -21.12165,-48.9511 -21.12041,-48.95107 -21.12,-48.95002 -21.12077,-48.94836 -21.11949,-48.94655 -21.11725,-48.94344 -21.11773)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'residencial-sebastiao-moraes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'São Francisco', 'sao-francisco', 'sp-catanduva-sao-francisco', true, 90)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.95902 -21.13503,-48.96057 -21.13956,-48.96648 -21.13813,-48.96705 -21.13767,-48.96668 -21.13752,-48.96895 -21.13388,-48.96802 -21.13232,-48.96718 -21.13128,-48.96499 -21.13,-48.95633 -21.13128,-48.95902 -21.13503)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'sao-francisco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Solo Sagrado', 'solo-sagrado', 'sp-catanduva-solo-sagrado', true, 91)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.94766 -21.14372,-48.95146 -21.14202,-48.9485 -21.13883,-48.94968 -21.13848,-48.9495 -21.13793,-48.94041 -21.14063,-48.94556 -21.14465,-48.94766 -21.14372)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'solo-sagrado'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Vila Alexandria', 'vila-alexandria', 'sp-catanduva-vila-alexandria', true, 92)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.95554 -21.13178,-48.95765 -21.13407,-48.95273 -21.13556,-48.95376 -21.13632,-48.95436 -21.13648,-48.95902 -21.13503,-48.95633 -21.13128,-48.95553 -21.13142,-48.95554 -21.13178)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'vila-alexandria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Vila Bela', 'vila-bela', 'sp-catanduva-vila-bela', true, 93)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.96798 -21.12132,-48.96894 -21.12115,-48.96829 -21.11725,-48.96849 -21.1169,-48.96694 -21.11695,-48.96462 -21.11743,-48.96683 -21.12149,-48.96798 -21.12132)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'vila-bela'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Vila Celso Mauad', 'vila-celso-mauad', 'sp-catanduva-vila-celso-mauad', true, 94)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.96837 -21.14692,-48.97351 -21.14518,-48.97151 -21.14394,-48.96883 -21.14118,-48.96838 -21.14261,-48.96725 -21.14404,-48.96437 -21.14685,-48.96492 -21.14806,-48.96383 -21.14864,-48.96388 -21.1492,-48.96288 -21.14998,-48.96378 -21.15108,-48.96795 -21.14955,-48.96724 -21.14878,-48.96837 -21.14692)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'vila-celso-mauad'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Vila Engracia', 'vila-engracia', 'sp-catanduva-vila-engracia', true, 95)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.99139 -21.1371,-48.99767 -21.13802,-48.99741 -21.13598,-48.99787 -21.13458,-48.99917 -21.13297,-48.99781 -21.13287,-48.99192 -21.13241,-48.99139 -21.1371)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'vila-engracia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Vila Guzzo', 'vila-guzzo', 'sp-catanduva-vila-guzzo', true, 96)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.98106 -21.12856,-48.98011 -21.12941,-48.98093 -21.12971,-48.98103 -21.12925,-48.98172 -21.1294,-48.98181 -21.12909,-48.9823 -21.12971,-48.98446 -21.12914,-48.98416 -21.12819,-48.98354 -21.12619,-48.98196 -21.12659,-48.98106 -21.12856)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'vila-guzzo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Vila Industrial', 'vila-industrial', 'sp-catanduva-vila-industrial', true, 97)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.97431 -21.14718,-48.97668 -21.15065,-48.97757 -21.1529,-48.97713 -21.15337,-48.97908 -21.15563,-48.98199 -21.15376,-48.98016 -21.15152,-48.97861 -21.14976,-48.97793 -21.1496,-48.97469 -21.14698,-48.97431 -21.14718)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'vila-industrial'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Vila Jorge', 'vila-jorge', 'sp-catanduva-vila-jorge', true, 98)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.97316 -21.12259,-48.97283 -21.1206,-48.96683 -21.12149,-48.96691 -21.12182,-48.96745 -21.12469,-48.97335 -21.12382,-48.97316 -21.12259)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'vila-jorge'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Vila Juca Pedro', 'vila-juca-pedro', 'sp-catanduva-vila-juca-pedro', true, 99)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.97878 -21.14989,-48.98008 -21.15157,-48.98082 -21.15231,-48.98124 -21.15216,-48.98316 -21.15094,-48.98422 -21.14974,-48.98008 -21.14791,-48.97837 -21.14887,-48.97878 -21.14989)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'vila-juca-pedro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Vila Lunardelli', 'vila-lunardelli', 'sp-catanduva-vila-lunardelli', true, 100)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.96683 -21.12149,-48.96467 -21.11755,-48.9622 -21.11792,-48.96194 -21.11833,-48.96214 -21.11987,-48.96147 -21.12139,-48.96275 -21.1227,-48.96323 -21.12532,-48.96745 -21.12469,-48.96683 -21.12149)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'vila-lunardelli'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Vila Maria Jorge', 'vila-maria-jorge', 'sp-catanduva-vila-maria-jorge', true, 101)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.98422 -21.13188,-48.98559 -21.13115,-48.98446 -21.12914,-48.9823 -21.12971,-48.98181 -21.12909,-48.98172 -21.1294,-48.981 -21.12937,-48.98093 -21.12971,-48.98011 -21.12941,-48.9777 -21.13114,-48.97871 -21.13379,-48.98422 -21.13188)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'vila-maria-jorge'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Vila Mota', 'vila-mota', 'sp-catanduva-vila-mota', true, 102)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.97299 -21.12167,-48.97436 -21.12954,-48.9798 -21.12871,-48.98101 -21.12514,-48.9827 -21.12288,-48.9879 -21.12094,-48.98858 -21.12002,-48.97847 -21.1157,-48.97224 -21.11301,-48.9737 -21.11786,-48.97358 -21.11888,-48.97275 -21.12016,-48.97299 -21.12167)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'vila-mota'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Vila Paulista', 'vila-paulista', 'sp-catanduva-vila-paulista', true, 103)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.98689 -21.12744,-48.98596 -21.1248,-48.98354 -21.12619,-48.98416 -21.12819,-48.98559 -21.13115,-48.98783 -21.12988,-48.98689 -21.12744)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'vila-paulista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Vila Rodrigues', 'vila-rodrigues', 'sp-catanduva-vila-rodrigues', true, 104)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.98439 -21.13511,-48.98327 -21.13224,-48.97871 -21.13379,-48.97945 -21.1357,-48.98044 -21.13822,-48.98231 -21.13764,-48.98196 -21.13675,-48.98466 -21.13589,-48.98439 -21.13511)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'vila-rodrigues'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Vila Santo Antônio', 'vila-santo-antonio', 'sp-catanduva-vila-santo-antonio', true, 105)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.98839 -21.14096,-48.98832 -21.1402,-48.98693 -21.13907,-48.98775 -21.1388,-48.98749 -21.13789,-48.9885 -21.13755,-48.98793 -21.13681,-48.98263 -21.1385,-48.98078 -21.13909,-48.98185 -21.14158,-48.98323 -21.14274,-48.98314 -21.14247,-48.98452 -21.14182,-48.98842 -21.14178,-48.98839 -21.14096)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'vila-santo-antonio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Vila São Luís', 'vila-sao-luis', 'sp-catanduva-vila-sao-luis', true, 106)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.9798 -21.12871,-48.98106 -21.12856,-48.98196 -21.12659,-48.98458 -21.12585,-48.99054 -21.12107,-48.98858 -21.12002,-48.9879 -21.12094,-48.9827 -21.12288,-48.98101 -21.12514,-48.9798 -21.12871)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'vila-sao-luis'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Vila Stocco', 'vila-stocco', 'sp-catanduva-vila-stocco', true, 107)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.98422 -21.13188,-48.98327 -21.13224,-48.98466 -21.13589,-48.9865 -21.1353,-48.98775 -21.13354,-48.98559 -21.13115,-48.98422 -21.13188)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'vila-stocco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Zé Povão', 'ze-povao', 'sp-catanduva-ze-povao', true, 108)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.97443 -21.16735,-48.97495 -21.16831,-48.97523 -21.16855,-48.97627 -21.16773,-48.97458 -21.1671,-48.97443 -21.16735)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'ze-povao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Cubatão (3513504) — 41 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'cubatao', 'Cubatão', '/maps/sp-cubatao.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Areais', 'areais', 'sp-cubatao-areais', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39412 -23.85263,-46.39474 -23.8535,-46.39527 -23.85542,-46.39437 -23.85917,-46.39465 -23.86014,-46.39872 -23.86399,-46.40336 -23.87534,-46.40465 -23.87698,-46.40612 -23.87804,-46.40771 -23.87812,-46.40931 -23.87718,-46.41113 -23.87436,-46.41004 -23.87171,-46.41077 -23.87041,-46.4103 -23.86936,-46.41054 -23.86689,-46.41138 -23.86681,-46.41303 -23.8677,-46.41447 -23.86641,-46.41571 -23.86597,-46.41585 -23.86539,-46.41534 -23.86486,-46.41412 -23.86451,-46.41158 -23.86182,-46.40712 -23.85547,-46.40117 -23.85166,-46.39776 -23.84975,-46.39654 -23.84969,-46.39412 -23.85263)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'areais'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Caminho do Mar', 'caminho-do-mar', 'sp-cubatao-caminho-do-mar', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4373 -23.82924,-46.4339 -23.83268,-46.42938 -23.83497,-46.42616 -23.83821,-46.42406 -23.83792,-46.42163 -23.83914,-46.42174 -23.84038,-46.41524 -23.84101,-46.4142 -23.8418,-46.41495 -23.8438,-46.41654 -23.84403,-46.41793 -23.84534,-46.41767 -23.84759,-46.4182 -23.84876,-46.42234 -23.85441,-46.42131 -23.85621,-46.42243 -23.85851,-46.42409 -23.85914,-46.42349 -23.86207,-46.42531 -23.86215,-46.42647 -23.86374,-46.42852 -23.86468,-46.43023 -23.86348,-46.43146 -23.86318,-46.43218 -23.86362,-46.43255 -23.86326,-46.43331 -23.86366,-46.43369 -23.86313,-46.43547 -23.8632,-46.43585 -23.86277,-46.43746 -23.86265,-46.43786 -23.862,-46.4373 -23.86024,-46.43817 -23.86047,-46.43849 -23.85966,-46.43927 -23.85928,-46.44035 -23.85965,-46.44422 -23.85749,-46.44584 -23.85746,-46.4461 -23.85829,-46.44648 -23.85832,-46.44678 -23.85713,-46.44764 -23.85783,-46.44845 -23.85787,-46.44851 -23.85836,-46.44931 -23.8583,-46.44966 -23.85966,-46.45103 -23.85973,-46.45052 -23.86055,-46.44834 -23.86099,-46.44759 -23.86174,-46.44769 -23.8627,-46.45036 -23.86357,-46.44986 -23.86512,-46.45006 -23.86572,-46.45278 -23.86626,-46.45355 -23.86772,-46.45348 -23.86901,-46.45434 -23.86999,-46.45601 -23.86983,-46.45938 -23.87043,-46.46049 -23.86928,-46.46724 -23.86781,-46.46642 -23.86549,-46.46668 -23.86514,-46.46788 -23.86533,-46.46816 -23.86487,-46.46731 -23.86412,-46.46571 -23.86092,-46.46174 -23.86474,-46.46049 -23.86532,-46.45982 -23.86613,-46.45907 -23.86626,-46.45834 -23.86568,-46.45859 -23.86515,-46.45973 -23.86463,-46.4597 -23.86318,-46.45913 -23.86264,-46.45858 -23.86045,-46.45765 -23.86022,-46.45707 -23.85882,-46.45719 -23.8581,-46.4561 -23.85719,-46.45439 -23.85374,-46.45256 -23.85293,-46.45135 -23.85144,-46.4485 -23.85164,-46.44698 -23.85084,-46.44355 -23.85017,-46.44276 -23.8495,-46.44229 -23.84831,-46.44111 -23.84731,-46.43917 -23.84348,-46.4379 -23.84258,-46.43879 -23.8414,-46.4393 -23.83959,-46.44174 -23.84067,-46.4426 -23.8417,-46.44386 -23.8411,-46.44206 -23.83913,-46.44195 -23.83712,-46.4411 -23.8357,-46.44116 -23.83487,-46.44011 -23.83423,-46.43939 -23.83322,-46.44099 -23.83332,-46.43882 -23.83143,-46.44023 -23.83105,-46.44152 -23.82984,-46.44394 -23.8307,-46.44461 -23.82931,-46.44114 -23.82871,-46.44008 -23.82959,-46.43971 -23.82855,-46.43926 -23.82835,-46.43839 -23.82962,-46.4373 -23.82924)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'caminho-do-mar'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Centro', 'centro', 'sp-cubatao-centro', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42308 -23.88593,-46.42431 -23.8813,-46.42276 -23.88142,-46.42212 -23.8799,-46.42157 -23.88092,-46.41986 -23.88044,-46.41969 -23.88096,-46.41911 -23.88082,-46.41876 -23.88212,-46.41934 -23.88223,-46.41886 -23.88515,-46.41804 -23.88498,-46.41733 -23.88581,-46.41789 -23.88638,-46.41771 -23.88748,-46.41918 -23.88966,-46.42226 -23.88985,-46.42308 -23.88593)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Cota 200', 'cota-200', 'sp-cubatao-cota-200', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.47281 -23.88993,-46.47201 -23.88982,-46.47179 -23.88844,-46.4713 -23.88792,-46.46998 -23.88876,-46.47005 -23.88945,-46.46938 -23.88949,-46.46921 -23.89042,-46.46879 -23.88925,-46.46851 -23.88938,-46.46922 -23.89165,-46.47266 -23.89331,-46.47194 -23.8941,-46.47257 -23.89516,-46.47369 -23.89507,-46.47378 -23.89414,-46.47446 -23.89416,-46.478 -23.89455,-46.47824 -23.89359,-46.48018 -23.89186,-46.47908 -23.89093,-46.47674 -23.89124,-46.47675 -23.89054,-46.47515 -23.8895,-46.47404 -23.88943,-46.47281 -23.88993)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'cota-200'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Cruzeiro Quinhentista', 'cruzeiro-quinhentista', 'sp-cubatao-cruzeiro-quinhentista', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.44131 -23.88956,-46.44439 -23.88702,-46.44582 -23.88657,-46.448 -23.88736,-46.44968 -23.88864,-46.45003 -23.8883,-46.45071 -23.88852,-46.45306 -23.88504,-46.44789 -23.88103,-46.44658 -23.88084,-46.44676 -23.87889,-46.44743 -23.87777,-46.44571 -23.8757,-46.44391 -23.87498,-46.44172 -23.87521,-46.44074 -23.87153,-46.4402 -23.8715,-46.44007 -23.87003,-46.44172 -23.8695,-46.44127 -23.8682,-46.44348 -23.86711,-46.4428 -23.86639,-46.44121 -23.86572,-46.44001 -23.86442,-46.44266 -23.86413,-46.44344 -23.86354,-46.4428 -23.86326,-46.4428 -23.8628,-46.44124 -23.86355,-46.44092 -23.86278,-46.4398 -23.863,-46.43896 -23.86194,-46.4374 -23.86319,-46.4343 -23.863,-46.4336 -23.86316,-46.43331 -23.86366,-46.43255 -23.86326,-46.43218 -23.86362,-46.43146 -23.86318,-46.43023 -23.86348,-46.42852 -23.86468,-46.42699 -23.86408,-46.42531 -23.86215,-46.42368 -23.86226,-46.42353 -23.8617,-46.41926 -23.86159,-46.41888 -23.86175,-46.41898 -23.86616,-46.41839 -23.86614,-46.41815 -23.86681,-46.42361 -23.87363,-46.42512 -23.87681,-46.42603 -23.87576,-46.4275 -23.87778,-46.42793 -23.87899,-46.4287 -23.87934,-46.4287 -23.87967,-46.42669 -23.88035,-46.42863 -23.88461,-46.43064 -23.88616,-46.43568 -23.89154,-46.43586 -23.89206,-46.43266 -23.89527,-46.43274 -23.89576,-46.43432 -23.89463,-46.43475 -23.89487,-46.43598 -23.89345,-46.44108 -23.89192,-46.44171 -23.89074,-46.44131 -23.88956)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'cruzeiro-quinhentista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Guará-Vermelho', 'guara-vermelho', 'sp-cubatao-guara-vermelho', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41471 -23.91572,-46.41292 -23.91582,-46.41065 -23.91331,-46.41022 -23.91446,-46.41086 -23.91525,-46.4108 -23.91568,-46.40942 -23.9157,-46.40656 -23.9173,-46.40691 -23.91759,-46.40816 -23.91675,-46.40655 -23.91825,-46.40706 -23.91889,-46.4059 -23.91906,-46.40563 -23.91868,-46.40481 -23.91868,-46.40509 -23.91933,-46.40419 -23.9192,-46.40358 -23.91981,-46.40548 -23.92189,-46.40608 -23.92126,-46.40571 -23.92068,-46.40648 -23.92033,-46.40773 -23.91967,-46.40786 -23.9207,-46.40875 -23.92176,-46.41028 -23.9205,-46.41827 -23.91594,-46.42154 -23.91147,-46.42047 -23.91083,-46.41752 -23.91179,-46.41583 -23.91328,-46.41562 -23.91475,-46.41471 -23.91572)),((-46.40909 -23.89581,-46.40879 -23.89632,-46.40942 -23.89633,-46.40894 -23.89825,-46.40934 -23.89884,-46.40916 -23.89992,-46.40829 -23.90015,-46.40663 -23.8999,-46.40609 -23.90081,-46.40548 -23.89999,-46.40577 -23.89949,-46.40393 -23.89972,-46.40864 -23.9039,-46.40923 -23.90581,-46.40855 -23.90697,-46.40892 -23.9073,-46.4087 -23.9078,-46.41065 -23.90824,-46.41045 -23.90699,-46.41094 -23.90571,-46.41142 -23.90533,-46.41273 -23.90534,-46.41394 -23.90332,-46.41613 -23.90125,-46.41666 -23.90001,-46.41279 -23.89794,-46.41198 -23.89623,-46.40909 -23.89581)),((-46.40344 -23.88693,-46.40254 -23.88874,-46.40281 -23.89089,-46.4006 -23.89277,-46.40114 -23.89529,-46.40095 -23.89694,-46.39867 -23.89908,-46.39849 -23.89963,-46.39875 -23.90139,-46.40181 -23.90338,-46.40386 -23.90068,-46.40348 -23.89984,-46.40377 -23.89899,-46.40486 -23.89858,-46.40651 -23.89902,-46.40742 -23.8984,-46.40717 -23.89926,-46.40837 -23.89941,-46.40803 -23.89545,-46.40883 -23.895,-46.41061 -23.89576,-46.41144 -23.89514,-46.41172 -23.89385,-46.41136 -23.89273,-46.41007 -23.89368,-46.40868 -23.89365,-46.40885 -23.89283,-46.40707 -23.89263,-46.40826 -23.88969,-46.4088 -23.8896,-46.40891 -23.88922,-46.40829 -23.88921,-46.40788 -23.88833,-46.40948 -23.88821,-46.40937 -23.88794,-46.40986 -23.88766,-46.41182 -23.88773,-46.41052 -23.88885,-46.41172 -23.88839,-46.41127 -23.88895,-46.41028 -23.8895,-46.40975 -23.88926,-46.4107 -23.88988,-46.41067 -23.89028,-46.40953 -23.89028,-46.40895 -23.89072,-46.40924 -23.89138,-46.40844 -23.89161,-46.40885 -23.89249,-46.40997 -23.89332,-46.41074 -23.89237,-46.41193 -23.89265,-46.41259 -23.89146,-46.4137 -23.89095,-46.41416 -23.89099,-46.41369 -23.89187,-46.41434 -23.89243,-46.41546 -23.89182,-46.41691 -23.89034,-46.41799 -23.88822,-46.41767 -23.89004,-46.41712 -23.8906,-46.4176 -23.89046,-46.41755 -23.89082,-46.41662 -23.89178,-46.41679 -23.8925,-46.41766 -23.89408,-46.41808 -23.89401,-46.41818 -23.89353,-46.41873 -23.89406,-46.41592 -23.89584,-46.41853 -23.89682,-46.41947 -23.89814,-46.41772 -23.89695,-46.41744 -23.89897,-46.4185 -23.89868,-46.4178 -23.89959,-46.41779 -23.90061,-46.41433 -23.90401,-46.41407 -23.90475,-46.41468 -23.90458,-46.41467 -23.90504,-46.41177 -23.90686,-46.41167 -23.90737,-46.41236 -23.91025,-46.41238 -23.91204,-46.41145 -23.91276,-46.41217 -23.91408,-46.41402 -23.91504,-46.41479 -23.91429,-46.41461 -23.91296,-46.4156 -23.91261,-46.41573 -23.91183,-46.41698 -23.91171,-46.4185 -23.90984,-46.41901 -23.90976,-46.41914 -23.90927,-46.41827 -23.90865,-46.41822 -23.90709,-46.41915 -23.90767,-46.41878 -23.90867,-46.41949 -23.90906,-46.41982 -23.9086,-46.41969 -23.90757,-46.41885 -23.9067,-46.41976 -23.90624,-46.41963 -23.90572,-46.41998 -23.9057,-46.42086 -23.90771,-46.42152 -23.90735,-46.42208 -23.90545,-46.42255 -23.90565,-46.42189 -23.90724,-46.42217 -23.90789,-46.41982 -23.90896,-46.419 -23.91054,-46.42079 -23.91063,-46.42167 -23.91128,-46.42308 -23.90858,-46.42295 -23.90271,-46.41918 -23.88966,-46.41708 -23.88687,-46.41098 -23.88204,-46.41008 -23.88323,-46.40942 -23.8835,-46.40442 -23.88463,-46.40344 -23.88693)),((-46.41626 -23.89681,-46.41486 -23.89825,-46.41544 -23.89877,-46.41704 -23.89852,-46.41752 -23.89684,-46.41685 -23.89648,-46.41626 -23.89681)),((-46.41313 -23.89421,-46.414 -23.89475,-46.41301 -23.89634,-46.41339 -23.89762,-46.41466 -23.89786,-46.41574 -23.897,-46.41582 -23.89627,-46.41559 -23.89588,-46.41649 -23.89506,-46.41552 -23.89473,-46.41558 -23.89398,-46.4135 -23.89211,-46.41316 -23.89241,-46.41349 -23.89274,-46.41313 -23.89421)),((-46.40951 -23.8887,-46.40912 -23.8892,-46.40923 -23.8899,-46.41006 -23.8903,-46.41051 -23.89006,-46.40967 -23.88945,-46.40986 -23.88883,-46.40951 -23.8887)),((-46.41219 -23.89423,-46.41189 -23.89518,-46.41284 -23.89568,-46.41373 -23.89495,-46.41331 -23.89447,-46.41287 -23.89456,-46.41293 -23.893,-46.41259 -23.89289,-46.41214 -23.89316,-46.41219 -23.89423)),((-46.3931 -23.89574,-46.39387 -23.89556,-46.39407 -23.89491,-46.39319 -23.8945,-46.39216 -23.89442,-46.3931 -23.89574)),((-46.40268 -23.88028,-46.4017 -23.88061,-46.40139 -23.88298,-46.3989 -23.88718,-46.3976 -23.88686,-46.39668 -23.88549,-46.39498 -23.88553,-46.394 -23.88619,-46.39387 -23.88717,-46.395 -23.88857,-46.39544 -23.88991,-46.39516 -23.89172,-46.39433 -23.89293,-46.39146 -23.894,-46.39357 -23.89433,-46.39473 -23.89381,-46.3971 -23.89317,-46.39913 -23.89367,-46.39996 -23.89442,-46.40011 -23.89228,-46.40054 -23.8917,-46.40195 -23.89115,-46.40196 -23.88874,-46.40263 -23.88644,-46.40428 -23.88365,-46.40415 -23.88196,-46.40496 -23.88065,-46.40579 -23.88012,-46.40589 -23.87944,-46.40505 -23.87932,-46.40268 -23.88028)),((-46.37945 -23.89853,-46.3801 -23.89836,-46.37956 -23.89746,-46.37986 -23.89679,-46.37895 -23.89618,-46.37836 -23.89733,-46.3788 -23.8982,-46.37945 -23.89853)),((-46.39758 -23.89442,-46.39593 -23.89424,-46.39427 -23.89463,-46.39427 -23.89553,-46.39479 -23.89518,-46.39427 -23.89596,-46.39462 -23.89709,-46.39433 -23.89709,-46.3941 -23.89614,-46.39296 -23.89594,-46.39153 -23.89439,-46.39014 -23.89465,-46.38973 -23.8971,-46.38712 -23.89836,-46.38765 -23.89973,-46.38889 -23.89974,-46.38874 -23.90075,-46.38777 -23.90018,-46.38608 -23.90129,-46.38469 -23.9012,-46.38261 -23.90062,-46.38045 -23.89893,-46.37919 -23.89939,-46.37808 -23.90255,-46.37902 -23.90723,-46.37942 -23.9075,-46.38001 -23.9072,-46.37961 -23.90755,-46.37955 -23.90878,-46.38011 -23.90964,-46.37997 -23.91152,-46.38062 -23.91327,-46.38593 -23.91484,-46.38875 -23.91647,-46.38976 -23.91635,-46.38981 -23.915,-46.38758 -23.91139,-46.38703 -23.90927,-46.38764 -23.90771,-46.39052 -23.90454,-46.39179 -23.90409,-46.39436 -23.90472,-46.39663 -23.90459,-46.39899 -23.90487,-46.40112 -23.90607,-46.40142 -23.9058,-46.40149 -23.90469,-46.40089 -23.90368,-46.39871 -23.9021,-46.39787 -23.9005,-46.39796 -23.89883,-46.39989 -23.89687,-46.3999 -23.89486,-46.39926 -23.894,-46.39775 -23.89357,-46.39531 -23.89398,-46.39758 -23.89442)),((-46.39563 -23.90571,-46.39625 -23.90684,-46.3972 -23.90597,-46.39871 -23.90956,-46.40008 -23.90831,-46.40084 -23.90715,-46.39988 -23.90714,-46.39737 -23.90531,-46.39604 -23.9052,-46.39563 -23.90571)),((-46.40563 -23.90199,-46.40497 -23.90202,-46.40249 -23.90363,-46.40246 -23.90446,-46.403 -23.90547,-46.40287 -23.90655,-46.40162 -23.90891,-46.40185 -23.90925,-46.40491 -23.90922,-46.40667 -23.90963,-46.40948 -23.91136,-46.41112 -23.91216,-46.41114 -23.90925,-46.40828 -23.9082,-46.40779 -23.90739,-46.40834 -23.9048,-46.4076 -23.90365,-46.40563 -23.90199)),((-46.38913 -23.91053,-46.39142 -23.91324,-46.39173 -23.91514,-46.39083 -23.91768,-46.39434 -23.91794,-46.39938 -23.91767,-46.40104 -23.91812,-46.4029 -23.91923,-46.40453 -23.91856,-46.40462 -23.91814,-46.40344 -23.9172,-46.40181 -23.91498,-46.4035 -23.91638,-46.40448 -23.91579,-46.40428 -23.91727,-46.40477 -23.91782,-46.40517 -23.91787,-46.40646 -23.91639,-46.40772 -23.91584,-46.4101 -23.91377,-46.41019 -23.91322,-46.40623 -23.91105,-46.40305 -23.91106,-46.40067 -23.91044,-46.39683 -23.91069,-46.39535 -23.91026,-46.39187 -23.9062,-46.38976 -23.90711,-46.38922 -23.90786,-46.38851 -23.90928,-46.38849 -23.90998,-46.38913 -23.91053)),((-46.38211 -23.91588,-46.38069 -23.91647,-46.38699 -23.91775,-46.38397 -23.91596,-46.38211 -23.91588)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'guara-vermelho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Ilha Caraguatá', 'ilha-caraguata', 'sp-cubatao-ilha-caraguata', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42665 -23.93314,-46.42536 -23.93476,-46.42876 -23.93651,-46.43309 -23.93692,-46.43476 -23.93635,-46.43454 -23.9351,-46.43396 -23.93436,-46.43241 -23.93375,-46.43214 -23.93139,-46.43007 -23.93012,-46.42938 -23.92974,-46.42665 -23.93314)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'ilha-caraguata'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Ilha do Tatu', 'ilha-do-tatu', 'sp-cubatao-ilha-do-tatu', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41655 -23.92669,-46.41576 -23.9273,-46.417 -23.92868,-46.41559 -23.92975,-46.41554 -23.93048,-46.4133 -23.93084,-46.41478 -23.93255,-46.41561 -23.93227,-46.41715 -23.93245,-46.4184 -23.93312,-46.42219 -23.93315,-46.42358 -23.93272,-46.42219 -23.93338,-46.42425 -23.9343,-46.42695 -23.93172,-46.42498 -23.93437,-46.42536 -23.93476,-46.43478 -23.92292,-46.43307 -23.92429,-46.43077 -23.92471,-46.42903 -23.92449,-46.42141 -23.92208,-46.42105 -23.92306,-46.42013 -23.92278,-46.41979 -23.92337,-46.41904 -23.92315,-46.41846 -23.92433,-46.41784 -23.92414,-46.41736 -23.92469,-46.41826 -23.92543,-46.41682 -23.92691,-46.41655 -23.92669)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'ilha-do-tatu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Ilha Nhapium', 'ilha-nhapium', 'sp-cubatao-ilha-nhapium', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43785 -23.91909,-46.42938 -23.92974,-46.43214 -23.93139,-46.43241 -23.93375,-46.43396 -23.93436,-46.43454 -23.9351,-46.43476 -23.93635,-46.43747 -23.936,-46.44066 -23.93641,-46.44371 -23.93752,-46.4438 -23.93811,-46.44506 -23.9403,-46.44522 -23.94146,-46.44814 -23.94112,-46.45086 -23.93714,-46.45337 -23.93232,-46.44977 -23.91991,-46.44909 -23.91849,-46.44784 -23.91792,-46.44595 -23.91806,-46.44561 -23.91845,-46.44437 -23.91844,-46.43988 -23.91956,-46.43785 -23.91909)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'ilha-nhapium'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Ilha Pompeva', 'ilha-pompeva', 'sp-cubatao-ilha-pompeva', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39533 -23.93488,-46.3975 -23.93013,-46.39649 -23.93034,-46.39604 -23.92828,-46.39209 -23.92784,-46.39067 -23.92965,-46.39003 -23.93083,-46.39001 -23.93248,-46.39036 -23.93314,-46.39303 -23.93384,-46.39505 -23.93383,-46.39533 -23.93488)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'ilha-pompeva'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Itutinga-Pilões', 'itutinga-piloes', 'sp-cubatao-itutinga-piloes', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.44968 -23.88864,-46.44886 -23.88956,-46.44908 -23.88978,-46.45416 -23.89312,-46.45442 -23.8916,-46.45578 -23.89184,-46.45624 -23.89148,-46.4581 -23.89325,-46.45947 -23.89498,-46.45913 -23.89524,-46.46115 -23.89746,-46.46314 -23.89569,-46.46351 -23.8954,-46.46306 -23.89489,-46.46306 -23.89227,-46.45955 -23.88902,-46.45686 -23.88792,-46.45484 -23.88607,-46.45449 -23.88639,-46.45303 -23.88448,-46.45306 -23.88504,-46.45076 -23.88849,-46.45003 -23.8883,-46.44968 -23.88864)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'itutinga-piloes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Jardim Anchieta', 'jardim-anchieta', 'sp-cubatao-jardim-anchieta', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41359 -23.87969,-46.41595 -23.8816,-46.41876 -23.88212,-46.41911 -23.88082,-46.41969 -23.88096,-46.41986 -23.88044,-46.42157 -23.88092,-46.42212 -23.8799,-46.42121 -23.87808,-46.41897 -23.8766,-46.41696 -23.87469,-46.41571 -23.87411,-46.41399 -23.87395,-46.41279 -23.87493,-46.41153 -23.87832,-46.41156 -23.87891,-46.41261 -23.87893,-46.41359 -23.87969)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'jardim-anchieta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Jardim Casqueiro', 'jardim-casqueiro', 'sp-cubatao-jardim-casqueiro', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39933 -23.93494,-46.40327 -23.93222,-46.40628 -23.93226,-46.40678 -23.93262,-46.40707 -23.93231,-46.40925 -23.93233,-46.40994 -23.93275,-46.41019 -23.9324,-46.41209 -23.93269,-46.41439 -23.93231,-46.41151 -23.92874,-46.40833 -23.92521,-46.40846 -23.92459,-46.40764 -23.92422,-46.40499 -23.92603,-46.40196 -23.92746,-46.39935 -23.9281,-46.39604 -23.92828,-46.39649 -23.93034,-46.3975 -23.93013,-46.39533 -23.93488,-46.39566 -23.93517,-46.39933 -23.93494)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'jardim-casqueiro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Jardim Nova República', 'jardim-nova-republica', 'sp-cubatao-jardim-nova-republica', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42482 -23.91826,-46.42372 -23.91725,-46.4239 -23.91425,-46.42327 -23.91408,-46.42153 -23.91548,-46.42298 -23.91387,-46.4233 -23.91235,-46.42279 -23.91219,-46.42027 -23.91521,-46.4157 -23.91861,-46.41853 -23.92099,-46.42903 -23.92449,-46.43153 -23.92471,-46.43406 -23.92363,-46.43785 -23.91909,-46.43678 -23.91908,-46.43415 -23.91696,-46.43345 -23.91681,-46.43118 -23.91862,-46.4284 -23.91716,-46.42482 -23.91826)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'jardim-nova-republica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Jardim São Francisco', 'jardim-sao-francisco', 'sp-cubatao-jardim-sao-francisco', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41674 -23.88176,-46.41589 -23.88156,-46.41277 -23.87902,-46.41156 -23.87891,-46.41172 -23.88042,-46.41064 -23.88177,-46.41124 -23.88225,-46.41771 -23.88748,-46.41789 -23.88638,-46.41733 -23.88581,-46.41804 -23.88498,-46.41886 -23.88515,-46.41934 -23.88223,-46.41674 -23.88176)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'jardim-sao-francisco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Mãe Maria', 'mae-maria', 'sp-cubatao-mae-maria', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46085 -23.90369,-46.46181 -23.90472,-46.46249 -23.90624,-46.46276 -23.90877,-46.46243 -23.91,-46.46807 -23.912,-46.46838 -23.91367,-46.4699 -23.91576,-46.46844 -23.91577,-46.46777 -23.91651,-46.46915 -23.91699,-46.47032 -23.91609,-46.47131 -23.91393,-46.4704 -23.91305,-46.47063 -23.91171,-46.46927 -23.91041,-46.46928 -23.90965,-46.46827 -23.9097,-46.46768 -23.90797,-46.4655 -23.90852,-46.46543 -23.90732,-46.46628 -23.90606,-46.46536 -23.90398,-46.46433 -23.90395,-46.46413 -23.90338,-46.46368 -23.90326,-46.46396 -23.90269,-46.46357 -23.90227,-46.46085 -23.90369)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'mae-maria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Marzagão', 'marzagao', 'sp-cubatao-marzagao', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45913 -23.89524,-46.45933 -23.89477,-46.45624 -23.89148,-46.45578 -23.89184,-46.45442 -23.8916,-46.45416 -23.89312,-46.44908 -23.88978,-46.44886 -23.88956,-46.44968 -23.88864,-46.44914 -23.88809,-46.44582 -23.88657,-46.44439 -23.88702,-46.44131 -23.88956,-46.44171 -23.89074,-46.44108 -23.89192,-46.43598 -23.89345,-46.43502 -23.89432,-46.43464 -23.89565,-46.43543 -23.89739,-46.43689 -23.89814,-46.44181 -23.89743,-46.44909 -23.89815,-46.46085 -23.90369,-46.46357 -23.90227,-46.46396 -23.90269,-46.46368 -23.90326,-46.46463 -23.90392,-46.46536 -23.90398,-46.46628 -23.90606,-46.46543 -23.90732,-46.4655 -23.90852,-46.46783 -23.90806,-46.46817 -23.90964,-46.46923 -23.90957,-46.46927 -23.91041,-46.47063 -23.91171,-46.4704 -23.91305,-46.47127 -23.9138,-46.47129 -23.91423,-46.47032 -23.91609,-46.46915 -23.91699,-46.47171 -23.91854,-46.47555 -23.91852,-46.47951 -23.91736,-46.48278 -23.91495,-46.48621 -23.91168,-46.48322 -23.91104,-46.48101 -23.90818,-46.47045 -23.9012,-46.46866 -23.90105,-46.46732 -23.90142,-46.46536 -23.90077,-46.46234 -23.89797,-46.46115 -23.89746,-46.45913 -23.89524)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'marzagao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Paranhos', 'paranhos', 'sp-cubatao-paranhos', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.44931 -23.90498,-46.45136 -23.9033,-46.4505 -23.90259,-46.44854 -23.90333,-46.44709 -23.90307,-46.4445 -23.90368,-46.44445 -23.90458,-46.44417 -23.90364,-46.4432 -23.90359,-46.44324 -23.90413,-46.44277 -23.90467,-46.44206 -23.90495,-46.44142 -23.90458,-46.43952 -23.90606,-46.43962 -23.90647,-46.44155 -23.9078,-46.44212 -23.90936,-46.4419 -23.90992,-46.44 -23.9106,-46.43406 -23.90835,-46.43075 -23.91438,-46.43312 -23.91522,-46.43654 -23.91785,-46.43856 -23.91869,-46.43947 -23.91835,-46.44008 -23.91701,-46.44101 -23.91677,-46.44133 -23.91718,-46.43995 -23.91848,-46.44047 -23.91868,-46.44203 -23.91826,-46.44294 -23.91758,-46.44288 -23.91699,-46.44229 -23.91747,-46.44292 -23.91616,-46.44431 -23.91515,-46.4465 -23.91473,-46.44934 -23.91527,-46.4503 -23.91411,-46.45062 -23.91222,-46.45029 -23.91187,-46.44906 -23.91195,-46.4475 -23.91339,-46.44694 -23.91248,-46.4474 -23.91115,-46.44716 -23.90969,-46.44926 -23.9082,-46.45065 -23.90786,-46.4533 -23.90834,-46.4549 -23.90718,-46.4558 -23.90703,-46.45609 -23.90835,-46.45701 -23.90849,-46.45712 -23.90934,-46.46048 -23.91203,-46.46243 -23.91,-46.46267 -23.90715,-46.46221 -23.90548,-46.46137 -23.90419,-46.45981 -23.903,-46.45776 -23.90229,-46.45569 -23.90223,-46.45998 -23.90389,-46.46109 -23.9047,-46.46146 -23.90515,-46.46028 -23.90631,-46.45878 -23.90626,-46.45813 -23.9057,-46.458 -23.90431,-46.45601 -23.9034,-46.45178 -23.90424,-46.44954 -23.90569,-46.44931 -23.90498)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'paranhos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Parque Cotia-Pará', 'parque-cotia-para', 'sp-cubatao-parque-cotia-para', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42719 -23.90118,-46.42412 -23.90968,-46.42279 -23.91219,-46.42364 -23.91221,-46.4238 -23.91145,-46.42473 -23.91054,-46.4246 -23.91114,-46.42399 -23.91141,-46.42401 -23.91214,-46.42334 -23.91269,-46.42321 -23.91339,-46.42444 -23.91448,-46.42475 -23.91542,-46.42479 -23.91493,-46.42764 -23.91385,-46.42913 -23.91451,-46.43019 -23.91423,-46.43026 -23.91355,-46.43311 -23.90849,-46.43443 -23.90764,-46.43849 -23.90929,-46.4405 -23.9101,-46.44098 -23.90923,-46.44101 -23.91004,-46.44168 -23.9094,-46.44079 -23.9079,-46.439 -23.90627,-46.43954 -23.90511,-46.4408 -23.90436,-46.44151 -23.90278,-46.44126 -23.90227,-46.44023 -23.90196,-46.44119 -23.90209,-46.44049 -23.90172,-46.4391 -23.90185,-46.43815 -23.90355,-46.43731 -23.90412,-46.43404 -23.90281,-46.4328 -23.90149,-46.43045 -23.90174,-46.42751 -23.90065,-46.42719 -23.90118)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'parque-cotia-para'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Parque Perequê', 'parque-pereque', 'sp-cubatao-parque-pereque', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.40249 -23.84165,-46.40358 -23.84417,-46.40455 -23.84541,-46.40537 -23.8458,-46.40507 -23.84633,-46.40631 -23.84769,-46.40702 -23.84775,-46.40705 -23.84935,-46.40909 -23.8487,-46.40962 -23.85051,-46.40994 -23.85064,-46.41073 -23.84968,-46.41211 -23.85062,-46.41439 -23.85102,-46.41465 -23.85046,-46.41279 -23.84796,-46.41417 -23.84736,-46.41412 -23.84689,-46.41316 -23.84617,-46.41187 -23.84591,-46.41245 -23.84442,-46.41149 -23.8428,-46.4114 -23.84025,-46.41224 -23.83954,-46.41212 -23.83793,-46.41385 -23.83871,-46.41524 -23.83863,-46.41593 -23.83937,-46.4172 -23.83883,-46.41766 -23.83948,-46.41986 -23.84051,-46.42174 -23.84038,-46.42163 -23.83914,-46.42439 -23.8378,-46.42331 -23.83751,-46.42291 -23.83674,-46.42198 -23.83776,-46.42143 -23.83786,-46.42005 -23.83669,-46.41888 -23.8363,-46.41822 -23.83504,-46.41776 -23.8352,-46.41715 -23.83482,-46.41451 -23.83512,-46.41391 -23.83395,-46.41238 -23.83456,-46.41137 -23.83374,-46.40995 -23.83409,-46.40845 -23.83307,-46.40802 -23.83381,-46.40695 -23.83396,-46.40674 -23.83467,-46.40785 -23.83718,-46.40727 -23.8387,-46.40791 -23.8406,-46.40303 -23.83788,-46.40289 -23.84073,-46.40237 -23.84116,-46.40249 -23.84165)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'parque-pereque'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Parque São Luis', 'parque-sao-luis', 'sp-cubatao-parque-sao-luis', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4151 -23.93053,-46.41554 -23.93048,-46.41559 -23.92975,-46.417 -23.92868,-46.41576 -23.9273,-46.41655 -23.92669,-46.41682 -23.92691,-46.41826 -23.92543,-46.41736 -23.92469,-46.41784 -23.92414,-46.41846 -23.92433,-46.41904 -23.92315,-46.41979 -23.92337,-46.42013 -23.92278,-46.42105 -23.92306,-46.42141 -23.92208,-46.4191 -23.92138,-46.4157 -23.91861,-46.40764 -23.92422,-46.40846 -23.92459,-46.40833 -23.92521,-46.4133 -23.93084,-46.4151 -23.93053)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'parque-sao-luis'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Perequê', 'pereque', 'sp-cubatao-pereque', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.40735 -23.84942,-46.40419 -23.85356,-46.40712 -23.85547,-46.41158 -23.86182,-46.41412 -23.86451,-46.41534 -23.86486,-46.41585 -23.86539,-46.41571 -23.86597,-46.41447 -23.86641,-46.41303 -23.8677,-46.41138 -23.86681,-46.41054 -23.86689,-46.4103 -23.86936,-46.41077 -23.87041,-46.41004 -23.87171,-46.41113 -23.87436,-46.40971 -23.87686,-46.40833 -23.87787,-46.40669 -23.87816,-46.4063 -23.87861,-46.40648 -23.8802,-46.40509 -23.88154,-46.40455 -23.88265,-46.40477 -23.88326,-46.40835 -23.88295,-46.4104 -23.88159,-46.41064 -23.88177,-46.41146 -23.88095,-46.41162 -23.87777,-46.41422 -23.87175,-46.41776 -23.8679,-46.41839 -23.86614,-46.41898 -23.86616,-46.41888 -23.86175,-46.42353 -23.8617,-46.42409 -23.85914,-46.42243 -23.85851,-46.42186 -23.85752,-46.42131 -23.85621,-46.42234 -23.85441,-46.4182 -23.84876,-46.41767 -23.84759,-46.41793 -23.84534,-46.41654 -23.84403,-46.41495 -23.8438,-46.4141 -23.84214,-46.41482 -23.84111,-46.41986 -23.84051,-46.41766 -23.83948,-46.4172 -23.83883,-46.41593 -23.83937,-46.41524 -23.83863,-46.41385 -23.83871,-46.41212 -23.83793,-46.41224 -23.83954,-46.4114 -23.84025,-46.41149 -23.8428,-46.41245 -23.84442,-46.41187 -23.84591,-46.41316 -23.84617,-46.41412 -23.84689,-46.41417 -23.84736,-46.41279 -23.84796,-46.41363 -23.84876,-46.41464 -23.85092,-46.41211 -23.85062,-46.41073 -23.84968,-46.40994 -23.85064,-46.40962 -23.85051,-46.40909 -23.8487,-46.40735 -23.84942)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'pereque'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Piaçaguera', 'piacaguera', 'sp-cubatao-piacaguera', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36682 -23.856,-46.3675 -23.8577,-46.3695 -23.85982,-46.36894 -23.86177,-46.36941 -23.86381,-46.37053 -23.86549,-46.37483 -23.86818,-46.37551 -23.87088,-46.37899 -23.87097,-46.38112 -23.87212,-46.38156 -23.87405,-46.38121 -23.87473,-46.37906 -23.87361,-46.37736 -23.87615,-46.37768 -23.87894,-46.3772 -23.88358,-46.37759 -23.88496,-46.37732 -23.88552,-46.37747 -23.8875,-46.37793 -23.88774,-46.37828 -23.88897,-46.38044 -23.89022,-46.38168 -23.8902,-46.38278 -23.89262,-46.38329 -23.89518,-46.38177 -23.89805,-46.38166 -23.89875,-46.38225 -23.89957,-46.38565 -23.89761,-46.38798 -23.89726,-46.38878 -23.8952,-46.38991 -23.89369,-46.3939 -23.8922,-46.39431 -23.89156,-46.39451 -23.88958,-46.39324 -23.88714,-46.39324 -23.88611,-46.39489 -23.88497,-46.39681 -23.88497,-46.39757 -23.88524,-46.39816 -23.8864,-46.39858 -23.88636,-46.40118 -23.88257,-46.40096 -23.88043,-46.40126 -23.87989,-46.40299 -23.87968,-46.40422 -23.87904,-46.40612 -23.87891,-46.40669 -23.87816,-46.40465 -23.87698,-46.40336 -23.87534,-46.39872 -23.86399,-46.39766 -23.86274,-46.39489 -23.86058,-46.39437 -23.85917,-46.39527 -23.856,-46.39474 -23.8535,-46.38994 -23.84833,-46.38632 -23.8496,-46.37538 -23.84818,-46.36858 -23.84788,-46.36882 -23.85035,-46.36796 -23.85362,-46.36682 -23.856)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'piacaguera'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Pinhal do Miranda', 'pinhal-do-miranda', 'sp-cubatao-pinhal-do-miranda', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45523 -23.88225,-46.45303 -23.88445,-46.45449 -23.88639,-46.45562 -23.88579,-46.45919 -23.88608,-46.46056 -23.88642,-46.4608 -23.887,-46.46212 -23.88725,-46.46358 -23.88678,-46.46308 -23.88505,-46.46263 -23.88344,-46.46054 -23.88104,-46.46201 -23.88033,-46.45961 -23.87822,-46.45892 -23.87849,-46.45523 -23.88225)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'pinhal-do-miranda'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Raiz da Serra', 'raiz-da-serra', 'sp-cubatao-raiz-da-serra', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34097 -23.80358,-46.34129 -23.804,-46.34108 -23.80459,-46.34226 -23.80461,-46.34269 -23.80528,-46.3434 -23.80515,-46.34383 -23.80574,-46.34568 -23.80625,-46.34626 -23.80716,-46.34759 -23.80707,-46.34736 -23.80832,-46.34943 -23.8108,-46.34986 -23.81207,-46.3492 -23.81248,-46.34918 -23.81397,-46.34995 -23.81359,-46.3504 -23.81399,-46.35031 -23.81491,-46.35235 -23.81615,-46.35323 -23.81836,-46.353 -23.82109,-46.35362 -23.8224,-46.35497 -23.82303,-46.35612 -23.82481,-46.35624 -23.82692,-46.35726 -23.82692,-46.35814 -23.82886,-46.35915 -23.82974,-46.35913 -23.83076,-46.35869 -23.83108,-46.36013 -23.83137,-46.35987 -23.83238,-46.36049 -23.83333,-46.35974 -23.83404,-46.36025 -23.83493,-46.36136 -23.83514,-46.36147 -23.83635,-46.36337 -23.83748,-46.3633 -23.83815,-46.3655 -23.84011,-46.36529 -23.84069,-46.3658 -23.84097,-46.36578 -23.84224,-46.36648 -23.84336,-46.36812 -23.84477,-46.36858 -23.84788,-46.37538 -23.84818,-46.38632 -23.8496,-46.38994 -23.84833,-46.39412 -23.85263,-46.39654 -23.84969,-46.39776 -23.84975,-46.40419 -23.85356,-46.40735 -23.84942,-46.40689 -23.84887,-46.40702 -23.84775,-46.40631 -23.84769,-46.40507 -23.84633,-46.40537 -23.8458,-46.40455 -23.84541,-46.40358 -23.84417,-46.40249 -23.84165,-46.40188 -23.84219,-46.40111 -23.8418,-46.40027 -23.84197,-46.3998 -23.84082,-46.39735 -23.83971,-46.39741 -23.83832,-46.39612 -23.83714,-46.3972 -23.83637,-46.39765 -23.83519,-46.39861 -23.8345,-46.39679 -23.83449,-46.39595 -23.83508,-46.39528 -23.83486,-46.39515 -23.83337,-46.39419 -23.83195,-46.39505 -23.8304,-46.39275 -23.8312,-46.39212 -23.83009,-46.39123 -23.83038,-46.38964 -23.82988,-46.38915 -23.829,-46.38854 -23.82929,-46.3879 -23.82899,-46.38785 -23.82978,-46.38731 -23.82976,-46.38677 -23.82921,-46.38779 -23.82803,-46.38769 -23.82751,-46.38512 -23.82753,-46.38304 -23.82804,-46.38084 -23.82562,-46.37901 -23.82519,-46.37913 -23.82432,-46.377 -23.82393,-46.37689 -23.82289,-46.37621 -23.82353,-46.37502 -23.82153,-46.3738 -23.82041,-46.37113 -23.8204,-46.36985 -23.81968,-46.3681 -23.81943,-46.36751 -23.81822,-46.36811 -23.81642,-46.36676 -23.81546,-46.36722 -23.81455,-46.36698 -23.81426,-46.36362 -23.81566,-46.36372 -23.81671,-46.36292 -23.81741,-46.36237 -23.81913,-46.36097 -23.81778,-46.35981 -23.81735,-46.35944 -23.81652,-46.35735 -23.81461,-46.35719 -23.81389,-46.35616 -23.8127,-46.35847 -23.80951,-46.36319 -23.80749,-46.36361 -23.80558,-46.3623 -23.80599,-46.36045 -23.80789,-46.35785 -23.80841,-46.35702 -23.80894,-46.35568 -23.81114,-46.35373 -23.81198,-46.35244 -23.80882,-46.3504 -23.80743,-46.34964 -23.80567,-46.34893 -23.80578,-46.34798 -23.80492,-46.34462 -23.80346,-46.34379 -23.80359,-46.34281 -23.80442,-46.34281 -23.80383,-46.34237 -23.80343,-46.34097 -23.80358)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'raiz-da-serra'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Santa Rosa', 'santa-rosa', 'sp-cubatao-santa-rosa', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4233 -23.89154,-46.43215 -23.89335,-46.4326 -23.89535,-46.43586 -23.89206,-46.43543 -23.89116,-46.43221 -23.88784,-46.42183 -23.88993,-46.41987 -23.88971,-46.42014 -23.89105,-46.4233 -23.89154)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'santa-rosa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Serra do Mogi', 'serra-do-mogi', 'sp-cubatao-serra-do-mogi', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32029 -23.78519,-46.32024 -23.78722,-46.32193 -23.78772,-46.32507 -23.79018,-46.3262 -23.79349,-46.32679 -23.79304,-46.32757 -23.79314,-46.32847 -23.7938,-46.32893 -23.79522,-46.33092 -23.79721,-46.33645 -23.79975,-46.34097 -23.80358,-46.3448 -23.80151,-46.34626 -23.79986,-46.34676 -23.80086,-46.34773 -23.80097,-46.34884 -23.80169,-46.35088 -23.80176,-46.35078 -23.80247,-46.35152 -23.80328,-46.35219 -23.80303,-46.35269 -23.80352,-46.35339 -23.80462,-46.35363 -23.80588,-46.35625 -23.80476,-46.35594 -23.80297,-46.35682 -23.80247,-46.35617 -23.80201,-46.35642 -23.80107,-46.35936 -23.80116,-46.35851 -23.7989,-46.36075 -23.79934,-46.36284 -23.79876,-46.36341 -23.79912,-46.36398 -23.79837,-46.36437 -23.79876,-46.3652 -23.79844,-46.3674 -23.79853,-46.36603 -23.79981,-46.36611 -23.80059,-46.36801 -23.80084,-46.37109 -23.79565,-46.37461 -23.79206,-46.37281 -23.79073,-46.37228 -23.78967,-46.37053 -23.79105,-46.36912 -23.79133,-46.36856 -23.79211,-46.36743 -23.79249,-46.36239 -23.7912,-46.36107 -23.79247,-46.35995 -23.79203,-46.35875 -23.79217,-46.35659 -23.79072,-46.35623 -23.79066,-46.3558 -23.79134,-46.35419 -23.79138,-46.35355 -23.79039,-46.35377 -23.78867,-46.3519 -23.78781,-46.34911 -23.78716,-46.34841 -23.78783,-46.34517 -23.78746,-46.34324 -23.78453,-46.33819 -23.78153,-46.33178 -23.78126,-46.33133 -23.78212,-46.32943 -23.78238,-46.32869 -23.78344,-46.32755 -23.78334,-46.3268 -23.78403,-46.32527 -23.78423,-46.32496 -23.78471,-46.3234 -23.78538,-46.32029 -23.78519)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'serra-do-mogi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Serra do Morrão', 'serra-do-morrao', 'sp-cubatao-serra-do-morrao', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32029 -23.8031,-46.32359 -23.8036,-46.32815 -23.80572,-46.32937 -23.80716,-46.32958 -23.80838,-46.33085 -23.80913,-46.33104 -23.8107,-46.33234 -23.81274,-46.33729 -23.81758,-46.34355 -23.82478,-46.34421 -23.82982,-46.34486 -23.83096,-46.34832 -23.83461,-46.34958 -23.83933,-46.35099 -23.84176,-46.35614 -23.84489,-46.35841 -23.8457,-46.36088 -23.84861,-46.36294 -23.84939,-46.36399 -23.85004,-46.3656 -23.85199,-46.36682 -23.856,-46.36796 -23.85362,-46.36893 -23.84977,-46.36812 -23.84477,-46.36648 -23.84336,-46.36578 -23.84224,-46.3658 -23.84097,-46.36529 -23.84069,-46.3655 -23.84011,-46.3633 -23.83815,-46.36337 -23.83748,-46.36147 -23.83635,-46.36136 -23.83514,-46.36025 -23.83493,-46.35974 -23.83404,-46.36049 -23.83333,-46.35987 -23.83238,-46.36013 -23.83137,-46.35869 -23.83108,-46.35913 -23.83076,-46.35915 -23.82974,-46.35814 -23.82886,-46.35726 -23.82692,-46.35624 -23.82692,-46.35612 -23.82481,-46.35497 -23.82303,-46.35362 -23.8224,-46.353 -23.82109,-46.35323 -23.81836,-46.35235 -23.81615,-46.35031 -23.81491,-46.3504 -23.81399,-46.34995 -23.81359,-46.34918 -23.81397,-46.3492 -23.81248,-46.34986 -23.81207,-46.34943 -23.8108,-46.34736 -23.80832,-46.34759 -23.80707,-46.34626 -23.80716,-46.34568 -23.80625,-46.34383 -23.80574,-46.3434 -23.80515,-46.34269 -23.80528,-46.34226 -23.80461,-46.34108 -23.80459,-46.34129 -23.804,-46.34097 -23.80358,-46.33645 -23.79975,-46.33092 -23.79721,-46.32893 -23.79522,-46.32847 -23.7938,-46.32757 -23.79314,-46.32679 -23.79304,-46.3262 -23.79349,-46.32507 -23.79018,-46.32193 -23.78772,-46.32024 -23.78722,-46.32029 -23.8031)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'serra-do-morrao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Serra do Poço do Meio', 'serra-do-poco-do-meio', 'sp-cubatao-serra-do-poco-do-meio', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34143 -23.80333,-46.34237 -23.80343,-46.34281 -23.80383,-46.34281 -23.80442,-46.34379 -23.80359,-46.34462 -23.80346,-46.34798 -23.80492,-46.34893 -23.80578,-46.34964 -23.80567,-46.3504 -23.80743,-46.35244 -23.80882,-46.35373 -23.81198,-46.35568 -23.81114,-46.35702 -23.80894,-46.35785 -23.80841,-46.36045 -23.80789,-46.3623 -23.80599,-46.36361 -23.80558,-46.36319 -23.80749,-46.35847 -23.80951,-46.35616 -23.8127,-46.35719 -23.81389,-46.35735 -23.81461,-46.35944 -23.81652,-46.35981 -23.81735,-46.36097 -23.81778,-46.36237 -23.81913,-46.36292 -23.81741,-46.36372 -23.81671,-46.36362 -23.81566,-46.36698 -23.81426,-46.36722 -23.81455,-46.36676 -23.81546,-46.36811 -23.81642,-46.36751 -23.81822,-46.3681 -23.81943,-46.36985 -23.81968,-46.37113 -23.8204,-46.3738 -23.82041,-46.37502 -23.82153,-46.37621 -23.82353,-46.37689 -23.82289,-46.377 -23.82393,-46.37913 -23.82432,-46.37901 -23.82519,-46.38084 -23.82562,-46.38304 -23.82804,-46.38512 -23.82753,-46.38769 -23.82751,-46.38779 -23.82803,-46.38677 -23.82921,-46.38731 -23.82976,-46.38785 -23.82978,-46.3879 -23.82899,-46.38854 -23.82929,-46.38915 -23.829,-46.38964 -23.82988,-46.39123 -23.83038,-46.39212 -23.83009,-46.39275 -23.8312,-46.39505 -23.8304,-46.39419 -23.83195,-46.39515 -23.83337,-46.39528 -23.83486,-46.39595 -23.83508,-46.39785 -23.83428,-46.39861 -23.8345,-46.39765 -23.83519,-46.3972 -23.83637,-46.39631 -23.83683,-46.39617 -23.83739,-46.39741 -23.83832,-46.39735 -23.83971,-46.3998 -23.84082,-46.40027 -23.84197,-46.40111 -23.8418,-46.40188 -23.84219,-46.40249 -23.84165,-46.40237 -23.84116,-46.40289 -23.84073,-46.40303 -23.83788,-46.40791 -23.8406,-46.40727 -23.8387,-46.40785 -23.83718,-46.40674 -23.83467,-46.40695 -23.83396,-46.40802 -23.83381,-46.40845 -23.83307,-46.40995 -23.83409,-46.41137 -23.83374,-46.41238 -23.83456,-46.41391 -23.83395,-46.41451 -23.83512,-46.41715 -23.83482,-46.41776 -23.8352,-46.41822 -23.83504,-46.41888 -23.8363,-46.42005 -23.83669,-46.42143 -23.83786,-46.42198 -23.83776,-46.42291 -23.83674,-46.42331 -23.83751,-46.42439 -23.8378,-46.42406 -23.83792,-46.42616 -23.83821,-46.42938 -23.83497,-46.4339 -23.83268,-46.4373 -23.82924,-46.43729 -23.82851,-46.43827 -23.82773,-46.43746 -23.82589,-46.43417 -23.82405,-46.43366 -23.82424,-46.43378 -23.82548,-46.43125 -23.82604,-46.4268 -23.82532,-46.42592 -23.82475,-46.42422 -23.82393,-46.42081 -23.82031,-46.41919 -23.81917,-46.41514 -23.81702,-46.41487 -23.8171,-46.41499 -23.81791,-46.41442 -23.81797,-46.41174 -23.81673,-46.4103 -23.81538,-46.40877 -23.81507,-46.40765 -23.81295,-46.40408 -23.81188,-46.40325 -23.81225,-46.40231 -23.81174,-46.39759 -23.81205,-46.39605 -23.81178,-46.39433 -23.81436,-46.39274 -23.81208,-46.38939 -23.80991,-46.38629 -23.80928,-46.38507 -23.80976,-46.38331 -23.80959,-46.38251 -23.80889,-46.38231 -23.80752,-46.38166 -23.80767,-46.38082 -23.8068,-46.38068 -23.80611,-46.37768 -23.80428,-46.37677 -23.8017,-46.37546 -23.80013,-46.37496 -23.79826,-46.37333 -23.79546,-46.37367 -23.79489,-46.37441 -23.79464,-46.37692 -23.79505,-46.37724 -23.79481,-46.37702 -23.79346,-46.37612 -23.79334,-46.37461 -23.79206,-46.37109 -23.79565,-46.36801 -23.80084,-46.36611 -23.80059,-46.36603 -23.79981,-46.3674 -23.79853,-46.3652 -23.79844,-46.36437 -23.79876,-46.36398 -23.79837,-46.36341 -23.79912,-46.36284 -23.79876,-46.36075 -23.79934,-46.35851 -23.7989,-46.35936 -23.80116,-46.35642 -23.80107,-46.35617 -23.80201,-46.35682 -23.80247,-46.35594 -23.80297,-46.35625 -23.80476,-46.35484 -23.8052,-46.35432 -23.80576,-46.35363 -23.80588,-46.35339 -23.80462,-46.35269 -23.80352,-46.35219 -23.80303,-46.35152 -23.80328,-46.35078 -23.80247,-46.35088 -23.80176,-46.34884 -23.80169,-46.34773 -23.80097,-46.34676 -23.80086,-46.34626 -23.79986,-46.3448 -23.80151,-46.34143 -23.80333)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'serra-do-poco-do-meio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Serra Pilões-Zanzalá', 'serra-piloes-zanzala', 'sp-cubatao-serra-piloes-zanzala', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49287 -23.89412,-46.493 -23.89192,-46.49262 -23.89039,-46.48981 -23.88779,-46.48788 -23.8847,-46.48538 -23.88343,-46.48356 -23.88403,-46.48458 -23.88507,-46.48444 -23.88567,-46.48328 -23.88593,-46.48242 -23.88555,-46.48017 -23.88215,-46.47913 -23.88119,-46.47807 -23.87919,-46.47701 -23.87938,-46.47525 -23.87881,-46.47443 -23.87778,-46.47434 -23.8766,-46.47342 -23.87597,-46.47283 -23.87458,-46.47176 -23.87424,-46.47104 -23.87337,-46.46995 -23.87339,-46.46938 -23.87293,-46.46878 -23.8714,-46.46772 -23.87069,-46.46724 -23.86781,-46.46049 -23.86928,-46.45938 -23.87043,-46.45601 -23.86983,-46.45434 -23.86999,-46.45348 -23.86901,-46.45355 -23.86772,-46.45278 -23.86626,-46.45006 -23.86572,-46.44986 -23.86512,-46.45036 -23.86357,-46.44769 -23.8627,-46.44759 -23.86174,-46.44834 -23.86099,-46.45052 -23.86055,-46.45103 -23.85973,-46.44966 -23.85966,-46.44931 -23.8583,-46.44851 -23.85836,-46.44845 -23.85787,-46.44764 -23.85783,-46.44678 -23.85713,-46.44648 -23.85832,-46.4461 -23.85829,-46.44584 -23.85746,-46.44422 -23.85749,-46.44267 -23.85812,-46.44228 -23.85872,-46.44122 -23.85893,-46.44035 -23.85965,-46.43927 -23.85928,-46.43854 -23.85962,-46.43817 -23.86047,-46.4373 -23.86024,-46.43778 -23.86236,-46.43578 -23.86295,-46.4374 -23.86319,-46.43896 -23.86194,-46.4398 -23.863,-46.44092 -23.86278,-46.44124 -23.86355,-46.4428 -23.8628,-46.4428 -23.86326,-46.44344 -23.86354,-46.44266 -23.86413,-46.44001 -23.86442,-46.44121 -23.86572,-46.4428 -23.86639,-46.44348 -23.86711,-46.4436 -23.86892,-46.44586 -23.86853,-46.44581 -23.87025,-46.44663 -23.87043,-46.44928 -23.86968,-46.44962 -23.87033,-46.44915 -23.87118,-46.45056 -23.87273,-46.45049 -23.87318,-46.45255 -23.87351,-46.45396 -23.87434,-46.45491 -23.87446,-46.45606 -23.87331,-46.45675 -23.87318,-46.45704 -23.87412,-46.45634 -23.87578,-46.45653 -23.87649,-46.45729 -23.87687,-46.45713 -23.87888,-46.45822 -23.87921,-46.45961 -23.87822,-46.46201 -23.88033,-46.46054 -23.88104,-46.46263 -23.88344,-46.46358 -23.88678,-46.46193 -23.88724,-46.45919 -23.88608,-46.45562 -23.88579,-46.45484 -23.88607,-46.45686 -23.88792,-46.45955 -23.88902,-46.4632 -23.89245,-46.46306 -23.89489,-46.46351 -23.8954,-46.46115 -23.89746,-46.46234 -23.89797,-46.46536 -23.90077,-46.46732 -23.90142,-46.46866 -23.90105,-46.47045 -23.9012,-46.48101 -23.90818,-46.48322 -23.91104,-46.48621 -23.91168,-46.49284 -23.90644,-46.49328 -23.90562,-46.49313 -23.90212,-46.49235 -23.90034,-46.49386 -23.90032,-46.49621 -23.89956,-46.49615 -23.89913,-46.49326 -23.89621,-46.49287 -23.89412),(-46.48018 -23.89186,-46.47824 -23.89359,-46.478 -23.89455,-46.47378 -23.89414,-46.47369 -23.89507,-46.47257 -23.89516,-46.47194 -23.8941,-46.47266 -23.89331,-46.46922 -23.89165,-46.46851 -23.88938,-46.46879 -23.88925,-46.46918 -23.89043,-46.46938 -23.88949,-46.47005 -23.88945,-46.46998 -23.88876,-46.4713 -23.88792,-46.47179 -23.88844,-46.47201 -23.88982,-46.47515 -23.8895,-46.47675 -23.89054,-46.47674 -23.89124,-46.47908 -23.89093,-46.48018 -23.89186)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'serra-piloes-zanzala'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Sítio Cafezal', 'sitio-cafezal', 'sp-cubatao-sitio-cafezal', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41335 -23.87421,-46.41502 -23.87395,-46.41696 -23.87469,-46.41897 -23.8766,-46.42121 -23.87808,-46.42212 -23.8799,-46.42512 -23.87681,-46.42381 -23.87397,-46.41815 -23.86681,-46.41748 -23.86825,-46.41448 -23.87126,-46.41335 -23.87421)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'sitio-cafezal'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Vale Verde', 'vale-verde', 'sp-cubatao-vale-verde', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46178 -23.91072,-46.46047 -23.91198,-46.4632 -23.91528,-46.46777 -23.91651,-46.46844 -23.91577,-46.46949 -23.91597,-46.46991 -23.91551,-46.46838 -23.91367,-46.46817 -23.91221,-46.4677 -23.9117,-46.46243 -23.91,-46.46178 -23.91072)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'vale-verde'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Vila Couto', 'vila-couto', 'sp-cubatao-vila-couto', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42541 -23.88923,-46.43221 -23.88784,-46.42863 -23.88461,-46.42669 -23.88035,-46.42431 -23.8813,-46.42226 -23.88985,-46.42541 -23.88923)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'vila-couto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Vila dos Pescadores', 'vila-dos-pescadores', 'sp-cubatao-vila-dos-pescadores', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39888 -23.92535,-46.39723 -23.9258,-46.39548 -23.92691,-46.39209 -23.92784,-46.39754 -23.9283,-46.39999 -23.92799,-46.40324 -23.92695,-46.4157 -23.91861,-46.41492 -23.91786,-46.40972 -23.92085,-46.40875 -23.92176,-46.40786 -23.9207,-46.40773 -23.91967,-46.40594 -23.92043,-46.40569 -23.92074,-46.40608 -23.92126,-46.40548 -23.92189,-46.40358 -23.91981,-46.40411 -23.92169,-46.40353 -23.92342,-46.40273 -23.9233,-46.40076 -23.92464,-46.39888 -23.92535)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'vila-dos-pescadores'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Vila Elizabeth', 'vila-elizabeth', 'sp-cubatao-vila-elizabeth', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42512 -23.87681,-46.42212 -23.8799,-46.42232 -23.88078,-46.42276 -23.88142,-46.42349 -23.88158,-46.42675 -23.88033,-46.4287 -23.87967,-46.4287 -23.87934,-46.42793 -23.87899,-46.4275 -23.87778,-46.42603 -23.87576,-46.42512 -23.87681)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'vila-elizabeth'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Vila Esperança', 'vila-esperanca', 'sp-cubatao-vila-esperanca', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43892 -23.89838,-46.43708 -23.89867,-46.43748 -23.89894,-46.43714 -23.89967,-46.43766 -23.89966,-46.4378 -23.90065,-46.43856 -23.90169,-46.44044 -23.90149,-46.44179 -23.90209,-46.44205 -23.9031,-46.44147 -23.90421,-46.4416 -23.90485,-46.44277 -23.90467,-46.44347 -23.9035,-46.44417 -23.90364,-46.44445 -23.90458,-46.4445 -23.90368,-46.44709 -23.90307,-46.44854 -23.90333,-46.4505 -23.90259,-46.45136 -23.9033,-46.44983 -23.90444,-46.44931 -23.90498,-46.44954 -23.90569,-46.45178 -23.90424,-46.45601 -23.9034,-46.458 -23.90431,-46.45813 -23.9057,-46.45878 -23.90626,-46.46028 -23.90631,-46.46146 -23.90515,-46.46029 -23.90403,-46.45569 -23.90223,-46.45776 -23.90229,-46.44909 -23.89815,-46.44181 -23.89743,-46.43881 -23.89805,-46.43892 -23.89838)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'vila-esperanca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Vila Fabril', 'vila-fabril', 'sp-cubatao-vila-fabril', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45553 -23.88194,-46.45709 -23.88031,-46.45614 -23.87944,-46.45509 -23.87911,-46.45166 -23.8794,-46.4491 -23.88119,-46.44868 -23.88181,-46.45289 -23.8848,-46.45553 -23.88194)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'vila-fabril'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Vila Light', 'vila-light', 'sp-cubatao-vila-light', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.44127 -23.8682,-46.44172 -23.8695,-46.44007 -23.87003,-46.4402 -23.8715,-46.44074 -23.87153,-46.44172 -23.87521,-46.44391 -23.87498,-46.44599 -23.87598,-46.44743 -23.87777,-46.44676 -23.87889,-46.44658 -23.88084,-46.44757 -23.88086,-46.44853 -23.88163,-46.45134 -23.87952,-46.4539 -23.87914,-46.45577 -23.87927,-46.45709 -23.88031,-46.45757 -23.88005,-46.45822 -23.87921,-46.45713 -23.87888,-46.45729 -23.87687,-46.4564 -23.87608,-46.45704 -23.87412,-46.45675 -23.87318,-46.45606 -23.87331,-46.45491 -23.87446,-46.45396 -23.87434,-46.45255 -23.87351,-46.45049 -23.87318,-46.45056 -23.87273,-46.44915 -23.87118,-46.44962 -23.87033,-46.44928 -23.86968,-46.44695 -23.87042,-46.44581 -23.87025,-46.44586 -23.86853,-46.4436 -23.86892,-46.44348 -23.86711,-46.44127 -23.8682)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'vila-light'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Vila Natal', 'vila-natal', 'sp-cubatao-vila-natal', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43274 -23.89576,-46.4326 -23.89535,-46.42751 -23.90065,-46.43045 -23.90174,-46.4328 -23.90149,-46.43404 -23.90281,-46.43731 -23.90412,-46.43815 -23.90355,-46.43825 -23.9032,-46.43787 -23.90323,-46.43853 -23.90198,-46.43794 -23.90067,-46.43766 -23.89966,-46.43714 -23.89967,-46.43748 -23.89894,-46.43708 -23.89867,-46.43892 -23.89838,-46.43881 -23.89805,-46.43689 -23.89814,-46.43547 -23.89744,-46.43474 -23.8963,-46.43448 -23.89469,-46.43274 -23.89576)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'vila-natal'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Vila Nova', 'vila-nova', 'sp-cubatao-vila-nova', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42609 -23.90023,-46.42675 -23.89957,-46.42713 -23.89982,-46.42628 -23.90152,-46.42719 -23.90118,-46.42869 -23.89917,-46.4326 -23.89535,-46.43215 -23.89335,-46.42162 -23.89128,-46.42014 -23.89105,-46.41987 -23.88971,-46.41918 -23.88966,-46.42289 -23.90248,-46.42609 -23.90023)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'vila-nova'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Cubatão', 'cubatao', 'Vila São José', 'vila-sao-jose', 'sp-cubatao-vila-sao-jose', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'cubatao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42484 -23.90758,-46.42719 -23.90118,-46.42628 -23.90152,-46.42713 -23.89982,-46.42675 -23.89957,-46.42289 -23.90248,-46.4231 -23.90846,-46.42183 -23.91104,-46.41864 -23.91563,-46.41492 -23.91786,-46.4157 -23.91861,-46.41918 -23.91614,-46.42173 -23.91363,-46.42375 -23.91048,-46.42484 -23.90758)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'cubatao' AND n.slug = 'vila-sao-jose'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Diadema (3513801) — 11 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'diadema', 'Diadema', '/maps/sp-diadema.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Campanário', 'campanario', 'sp-diadema-campanario', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.62438 -23.6759,-46.62757 -23.67487,-46.63055 -23.6725,-46.63004 -23.67175,-46.6285 -23.67087,-46.62817 -23.66981,-46.62704 -23.66844,-46.62632 -23.65945,-46.62507 -23.65929,-46.62278 -23.66131,-46.62237 -23.66053,-46.62097 -23.65977,-46.62088 -23.66085,-46.62031 -23.66162,-46.62 -23.6628,-46.62116 -23.66542,-46.61912 -23.66649,-46.61629 -23.66955,-46.6134 -23.67081,-46.61416 -23.67234,-46.61458 -23.67739,-46.6145 -23.67806,-46.61421 -23.67788,-46.61255 -23.67892,-46.61285 -23.67931,-46.61448 -23.67839,-46.61446 -23.67878,-46.61617 -23.67802,-46.62438 -23.6759)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'campanario'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Canhema', 'canhema', 'sp-diadema-canhema', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.59897 -23.68452,-46.60004 -23.68529,-46.60668 -23.68668,-46.61003 -23.68184,-46.61234 -23.67966,-46.61141 -23.67836,-46.61184 -23.67785,-46.6113 -23.6781,-46.61036 -23.6767,-46.60886 -23.67764,-46.60779 -23.67727,-46.60539 -23.67229,-46.6021 -23.67308,-46.60226 -23.67266,-46.60182 -23.67275,-46.60034 -23.67064,-46.59125 -23.67738,-46.59279 -23.6788,-46.59603 -23.68027,-46.5955 -23.68127,-46.59897 -23.68452)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'canhema'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Casa Grande', 'casa-grande', 'sp-diadema-casa-grande', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.58981 -23.70245,-46.59088 -23.70501,-46.59031 -23.70598,-46.59077 -23.70689,-46.59351 -23.70911,-46.59699 -23.71084,-46.59795 -23.71217,-46.59928 -23.71283,-46.60049 -23.71535,-46.60029 -23.71572,-46.60064 -23.71642,-46.60197 -23.71739,-46.60382 -23.71803,-46.60422 -23.71785,-46.60488 -23.71846,-46.60505 -23.72023,-46.60622 -23.72394,-46.60613 -23.72697,-46.60703 -23.72796,-46.60725 -23.72677,-46.60776 -23.72671,-46.60778 -23.72543,-46.60699 -23.72234,-46.60697 -23.72047,-46.60582 -23.71938,-46.60209 -23.70208,-46.60229 -23.6985,-46.60376 -23.69243,-46.59657 -23.6969,-46.59343 -23.69617,-46.59074 -23.69614,-46.59122 -23.69568,-46.58875 -23.69517,-46.58738 -23.69359,-46.584 -23.69237,-46.58364 -23.69253,-46.58396 -23.69367,-46.58512 -23.69514,-46.58688 -23.69698,-46.58794 -23.6973,-46.58876 -23.69847,-46.58842 -23.69972,-46.58984 -23.70092,-46.58981 -23.70245)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'casa-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Centro', 'centro', 'sp-diadema-centro', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.62001 -23.67711,-46.61446 -23.67878,-46.61448 -23.67839,-46.61234 -23.67966,-46.61003 -23.68184,-46.60668 -23.68668,-46.61468 -23.68876,-46.62118 -23.69323,-46.62251 -23.69238,-46.62339 -23.69258,-46.62533 -23.69356,-46.62827 -23.69709,-46.62915 -23.69766,-46.63018 -23.69743,-46.63172 -23.6964,-46.63165 -23.69375,-46.63251 -23.6932,-46.63262 -23.69167,-46.63513 -23.69133,-46.63563 -23.69058,-46.63566 -23.68995,-46.63499 -23.6888,-46.63386 -23.68802,-46.63322 -23.68619,-46.63301 -23.68451,-46.63357 -23.68285,-46.63346 -23.68183,-46.6323 -23.68068,-46.63059 -23.67994,-46.63044 -23.67726,-46.63105 -23.67673,-46.63079 -23.67535,-46.63111 -23.67299,-46.63078 -23.67241,-46.62875 -23.67416,-46.62658 -23.67531,-46.62001 -23.67711)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Conceição', 'conceicao', 'sp-diadema-conceicao', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60515 -23.69255,-46.6067 -23.69528,-46.60766 -23.69619,-46.60837 -23.69885,-46.61229 -23.69947,-46.61432 -23.70026,-46.61566 -23.70157,-46.61703 -23.70492,-46.62115 -23.70538,-46.62437 -23.70521,-46.62387 -23.70354,-46.62396 -23.70248,-46.6246 -23.70252,-46.62503 -23.70207,-46.62627 -23.70288,-46.62724 -23.70113,-46.62865 -23.70011,-46.62915 -23.69766,-46.62827 -23.69709,-46.62533 -23.69356,-46.62251 -23.69238,-46.62118 -23.69323,-46.61468 -23.68876,-46.60668 -23.68668,-46.60495 -23.68919,-46.60406 -23.69121,-46.60515 -23.69255)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'conceicao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Eldorado', 'eldorado', 'sp-diadema-eldorado', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60824 -23.72114,-46.60697 -23.72047,-46.60682 -23.72084,-46.60776 -23.72671,-46.60725 -23.72677,-46.6065 -23.72961,-46.60549 -23.73128,-46.6076 -23.73351,-46.60834 -23.73312,-46.60934 -23.73395,-46.61138 -23.73737,-46.61268 -23.73789,-46.61621 -23.73818,-46.61736 -23.73754,-46.61924 -23.73905,-46.62093 -23.73838,-46.62464 -23.73596,-46.62608 -23.73739,-46.62645 -23.73683,-46.62758 -23.73683,-46.62861 -23.73549,-46.62913 -23.73533,-46.63037 -23.73559,-46.63101 -23.73509,-46.63411 -23.73616,-46.636 -23.73383,-46.6385 -23.73383,-46.63985 -23.73168,-46.64284 -23.73219,-46.64421 -23.7318,-46.64658 -23.73204,-46.64949 -23.73145,-46.65129 -23.73101,-46.64914 -23.7297,-46.64027 -23.72728,-46.63655 -23.72525,-46.6322 -23.72093,-46.63056 -23.72001,-46.62844 -23.71717,-46.62799 -23.71718,-46.62778 -23.71635,-46.62307 -23.71603,-46.61819 -23.71271,-46.61765 -23.7118,-46.61479 -23.71214,-46.61326 -23.71425,-46.61326 -23.71506,-46.61229 -23.7165,-46.61423 -23.71662,-46.61521 -23.71715,-46.61595 -23.71856,-46.61736 -23.71888,-46.61936 -23.72036,-46.61941 -23.71939,-46.62054 -23.72042,-46.61927 -23.72141,-46.61644 -23.72251,-46.61483 -23.72207,-46.61287 -23.72262,-46.6124 -23.72169,-46.61282 -23.72134,-46.61277 -23.72065,-46.60992 -23.72011,-46.60824 -23.72114)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'eldorado'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Inamar', 'inamar', 'sp-diadema-inamar', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60464 -23.71054,-46.60417 -23.70936,-46.60372 -23.70963,-46.60586 -23.7195,-46.60738 -23.72078,-46.60824 -23.72114,-46.60992 -23.72011,-46.61277 -23.72065,-46.61282 -23.72134,-46.6124 -23.72169,-46.61312 -23.72265,-46.61483 -23.72207,-46.61617 -23.72249,-46.61708 -23.72234,-46.61927 -23.72141,-46.62054 -23.72042,-46.61941 -23.71939,-46.61943 -23.72032,-46.61736 -23.71888,-46.61595 -23.71856,-46.61521 -23.71715,-46.61423 -23.71662,-46.61229 -23.7165,-46.61326 -23.71506,-46.61326 -23.71425,-46.61479 -23.71214,-46.61664 -23.71174,-46.61362 -23.71091,-46.61098 -23.71127,-46.60953 -23.71222,-46.60909 -23.71113,-46.60746 -23.71128,-46.60464 -23.71054)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'inamar'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Piraporinha', 'piraporinha', 'sp-diadema-piraporinha', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.58838 -23.69246,-46.58915 -23.69107,-46.59006 -23.69055,-46.59074 -23.68879,-46.59368 -23.68476,-46.59603 -23.68027,-46.59279 -23.6788,-46.59067 -23.67685,-46.58805 -23.67621,-46.58647 -23.67411,-46.5856 -23.67356,-46.58303 -23.67248,-46.57875 -23.67276,-46.57751 -23.67198,-46.57926 -23.67585,-46.5804 -23.67658,-46.58064 -23.67721,-46.57937 -23.67843,-46.57862 -23.68018,-46.57995 -23.68321,-46.58019 -23.68485,-46.5791 -23.68747,-46.57868 -23.68921,-46.57887 -23.69031,-46.5811 -23.69256,-46.58396 -23.69367,-46.58359 -23.69263,-46.584 -23.69237,-46.58758 -23.69369,-46.58838 -23.69246)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'piraporinha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Serraria', 'serraria', 'sp-diadema-serraria', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60981 -23.69911,-46.60837 -23.69885,-46.60766 -23.69619,-46.6067 -23.69528,-46.6055 -23.69296,-46.60406 -23.69121,-46.60205 -23.70034,-46.60229 -23.70329,-46.60372 -23.70963,-46.60417 -23.70936,-46.60464 -23.71054,-46.60519 -23.71071,-46.60746 -23.71128,-46.60923 -23.71119,-46.60953 -23.71222,-46.61098 -23.71127,-46.61398 -23.71095,-46.61765 -23.7118,-46.6163 -23.71033,-46.61704 -23.70839,-46.61854 -23.70735,-46.62119 -23.70723,-46.62287 -23.70544,-46.62356 -23.70591,-46.62437 -23.70521,-46.62115 -23.70538,-46.61703 -23.70492,-46.61566 -23.70157,-46.61432 -23.70026,-46.61229 -23.69947,-46.60981 -23.69911)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'serraria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Taboão', 'taboao', 'sp-diadema-taboao', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60034 -23.67064,-46.60182 -23.67275,-46.60226 -23.67266,-46.6021 -23.67308,-46.60539 -23.67229,-46.60799 -23.67757,-46.60891 -23.67763,-46.61036 -23.6767,-46.6113 -23.6781,-46.61184 -23.67785,-46.61141 -23.67836,-46.61234 -23.67966,-46.61285 -23.67931,-46.61255 -23.67892,-46.61421 -23.67788,-46.6145 -23.67806,-46.61416 -23.67234,-46.6134 -23.67081,-46.61629 -23.66955,-46.61912 -23.66649,-46.62116 -23.66542,-46.61998 -23.66268,-46.62 -23.66194,-46.62088 -23.66085,-46.62097 -23.65977,-46.61996 -23.65931,-46.61971 -23.65844,-46.61723 -23.65734,-46.61634 -23.65797,-46.61633 -23.65949,-46.61482 -23.66224,-46.61372 -23.66294,-46.61304 -23.66356,-46.6133 -23.66566,-46.61304 -23.66642,-46.60909 -23.66951,-46.60585 -23.6674,-46.60487 -23.66554,-46.60169 -23.66278,-46.59983 -23.66258,-46.59894 -23.66319,-46.59633 -23.66343,-46.59814 -23.66709,-46.59911 -23.66829,-46.59901 -23.66907,-46.60006 -23.67077,-46.60034 -23.67064)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'taboao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Vila Nogueira', 'vila-nogueira', 'sp-diadema-vila-nogueira', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.59482 -23.68247,-46.59223 -23.68702,-46.59074 -23.68879,-46.59006 -23.69055,-46.58915 -23.69107,-46.58758 -23.69369,-46.58875 -23.69517,-46.59122 -23.69568,-46.59074 -23.69614,-46.59601 -23.69657,-46.59657 -23.6969,-46.5971 -23.69652,-46.59727 -23.69674,-46.60376 -23.69243,-46.60495 -23.68919,-46.60668 -23.68668,-46.60004 -23.68529,-46.59541 -23.68121,-46.59482 -23.68247)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'vila-nogueira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Embu das Artes (3515004) — 114 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'embu-das-artes', 'Embu das Artes', '/maps/sp-embu-das-artes.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Água Espraiada', 'agua-espraiada', 'sp-embu-das-artes-agua-espraiada', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85556 -23.66845,-46.85663 -23.6751,-46.85841 -23.67978,-46.86009 -23.67966,-46.86059 -23.67721,-46.86169 -23.6774,-46.86272 -23.67706,-46.86301 -23.67648,-46.86372 -23.67623,-46.86429 -23.67484,-46.86342 -23.67369,-46.86406 -23.67206,-46.8647 -23.67142,-46.86265 -23.66706,-46.8618 -23.66597,-46.86053 -23.66549,-46.85995 -23.6661,-46.85922 -23.66607,-46.85885 -23.66656,-46.85569 -23.66761,-46.85592 -23.66829,-46.85556 -23.66845)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'agua-espraiada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Água Morna', 'agua-morna', 'sp-embu-das-artes-agua-morna', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.84082 -23.64548,-46.84203 -23.64679,-46.8422 -23.64638,-46.84283 -23.64698,-46.8431 -23.64544,-46.84439 -23.64272,-46.84184 -23.64133,-46.84005 -23.64073,-46.83609 -23.64053,-46.84082 -23.64548)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'agua-morna'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Bosque Capuava', 'bosque-capuava', 'sp-embu-das-artes-bosque-capuava', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87796 -23.62134,-46.87302 -23.62168,-46.87164 -23.62229,-46.86995 -23.62412,-46.86927 -23.62359,-46.8677 -23.62563,-46.86824 -23.62637,-46.8687 -23.62876,-46.8698 -23.62961,-46.87217 -23.62974,-46.87488 -23.62926,-46.87486 -23.62732,-46.8786 -23.62851,-46.88129 -23.62761,-46.88146 -23.62686,-46.8843 -23.62429,-46.88668 -23.6241,-46.88778 -23.62446,-46.88744 -23.62348,-46.88593 -23.62192,-46.88571 -23.61994,-46.88016 -23.61919,-46.87934 -23.61963,-46.87887 -23.62065,-46.87796 -23.62134)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'bosque-capuava'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Bosque do Embu', 'bosque-do-embu', 'sp-embu-das-artes-bosque-do-embu', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85918 -23.64539,-46.85706 -23.64605,-46.85516 -23.64606,-46.85335 -23.64766,-46.85408 -23.64886,-46.85633 -23.64859,-46.85729 -23.65035,-46.85816 -23.65035,-46.85848 -23.64972,-46.85944 -23.6493,-46.86004 -23.64994,-46.86043 -23.64968,-46.86099 -23.64896,-46.86072 -23.64825,-46.86121 -23.648,-46.86064 -23.64513,-46.85918 -23.64539)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'bosque-do-embu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Caminho do Índio', 'caminho-do-indio', 'sp-embu-das-artes-caminho-do-indio', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88162 -23.6524,-46.88097 -23.65312,-46.88146 -23.65454,-46.88266 -23.6558,-46.88282 -23.657,-46.88183 -23.65808,-46.88579 -23.6613,-46.88435 -23.66338,-46.88209 -23.66519,-46.88191 -23.66601,-46.88652 -23.66525,-46.88789 -23.66428,-46.89025 -23.66274,-46.89075 -23.66118,-46.89207 -23.65996,-46.89362 -23.65755,-46.8922 -23.65658,-46.89246 -23.65579,-46.8914 -23.6554,-46.89143 -23.65488,-46.89271 -23.65337,-46.89279 -23.65258,-46.89191 -23.65298,-46.89034 -23.65481,-46.88942 -23.65502,-46.88936 -23.65561,-46.886 -23.65222,-46.88439 -23.65248,-46.88377 -23.65121,-46.88332 -23.65176,-46.88162 -23.6524)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'caminho-do-indio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Capuava', 'capuava', 'sp-embu-das-artes-capuava', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88909 -23.63192,-46.88989 -23.63075,-46.89087 -23.62778,-46.89009 -23.62751,-46.88928 -23.6266,-46.88828 -23.6264,-46.8881 -23.62544,-46.88875 -23.62508,-46.88778 -23.62446,-46.88668 -23.6241,-46.8843 -23.62429,-46.88296 -23.6258,-46.88178 -23.62651,-46.88088 -23.62781,-46.87688 -23.62973,-46.87621 -23.63341,-46.87525 -23.63467,-46.87808 -23.63471,-46.87983 -23.63675,-46.88172 -23.63396,-46.88222 -23.63252,-46.88652 -23.63391,-46.88772 -23.63252,-46.88909 -23.63192)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'capuava'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Centro', 'centro', 'sp-embu-das-artes-centro', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85745 -23.6546,-46.85877 -23.65157,-46.85869 -23.65108,-46.85743 -23.6507,-46.8566 -23.64866,-46.85466 -23.64885,-46.85392 -23.64878,-46.85311 -23.64742,-46.85155 -23.64822,-46.85042 -23.64756,-46.85016 -23.64785,-46.85041 -23.64892,-46.84995 -23.64974,-46.85029 -23.65051,-46.85243 -23.65166,-46.85407 -23.65392,-46.85454 -23.65346,-46.85615 -23.65443,-46.85745 -23.6546)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Cercado Grande', 'cercado-grande', 'sp-embu-das-artes-cercado-grande', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85042 -23.64756,-46.85155 -23.64822,-46.85199 -23.64804,-46.85075 -23.64584,-46.85034 -23.64596,-46.85026 -23.64453,-46.84959 -23.64412,-46.84835 -23.64168,-46.84808 -23.64236,-46.84836 -23.64305,-46.84732 -23.64299,-46.84679 -23.64322,-46.84626 -23.64418,-46.84686 -23.64703,-46.84604 -23.64677,-46.84657 -23.64843,-46.84952 -23.64849,-46.84981 -23.64898,-46.84952 -23.64951,-46.84995 -23.64974,-46.85041 -23.64892,-46.85016 -23.64785,-46.85042 -23.64756)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'cercado-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Chácaras Ana Lúcia', 'chacaras-ana-lucia', 'sp-embu-das-artes-chacaras-ana-lucia', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87785 -23.65031,-46.88016 -23.64935,-46.88044 -23.64833,-46.88089 -23.64813,-46.88135 -23.64866,-46.88335 -23.64735,-46.88401 -23.64522,-46.88308 -23.64513,-46.88114 -23.64318,-46.88048 -23.64327,-46.88001 -23.64382,-46.87924 -23.6436,-46.87896 -23.6431,-46.87715 -23.64295,-46.87703 -23.64196,-46.87646 -23.64118,-46.87513 -23.64172,-46.8741 -23.64075,-46.87126 -23.64207,-46.87118 -23.64278,-46.87069 -23.64322,-46.87217 -23.64365,-46.87272 -23.64473,-46.86909 -23.64689,-46.86767 -23.64797,-46.86356 -23.64855,-46.86343 -23.65247,-46.86289 -23.65329,-46.86244 -23.6528,-46.86283 -23.6519,-46.86221 -23.65191,-46.86074 -23.65292,-46.85877 -23.65157,-46.85755 -23.65452,-46.8616 -23.65647,-46.86238 -23.65571,-46.86947 -23.65394,-46.8708 -23.65322,-46.87594 -23.65185,-46.87785 -23.65031)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'chacaras-ana-lucia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Chacaras Aurora', 'chacaras-aurora', 'sp-embu-das-artes-chacaras-aurora', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87594 -23.65185,-46.8708 -23.65322,-46.86947 -23.65394,-46.86238 -23.65571,-46.8616 -23.65647,-46.86482 -23.65829,-46.86496 -23.65802,-46.86584 -23.6583,-46.86641 -23.65909,-46.86663 -23.66034,-46.86709 -23.66042,-46.86793 -23.66171,-46.86887 -23.6623,-46.87079 -23.65847,-46.87151 -23.65816,-46.87176 -23.6591,-46.87386 -23.65987,-46.87548 -23.65844,-46.87647 -23.65829,-46.87821 -23.65872,-46.87871 -23.66134,-46.88299 -23.66405,-46.88435 -23.66338,-46.8853 -23.66219,-46.88579 -23.6613,-46.88558 -23.66091,-46.88183 -23.65808,-46.88278 -23.6571,-46.88266 -23.6558,-46.88146 -23.65454,-46.88096 -23.65312,-46.87994 -23.65236,-46.87948 -23.65064,-46.87836 -23.65028,-46.87594 -23.65185)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'chacaras-aurora'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Chacaras Bartira', 'chacaras-bartira', 'sp-embu-das-artes-chacaras-bartira', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.89137 -23.63847,-46.88942 -23.6381,-46.88699 -23.63849,-46.87896 -23.6431,-46.87924 -23.6436,-46.88001 -23.64382,-46.88048 -23.64327,-46.88114 -23.64318,-46.88336 -23.64533,-46.88588 -23.64548,-46.88638 -23.64669,-46.88891 -23.64709,-46.88964 -23.64805,-46.89056 -23.64811,-46.89137 -23.64725,-46.89302 -23.64694,-46.89419 -23.64829,-46.89412 -23.64878,-46.89331 -23.64909,-46.89324 -23.64967,-46.89401 -23.65048,-46.89581 -23.6509,-46.89628 -23.65053,-46.89623 -23.64933,-46.89773 -23.64572,-46.89775 -23.64164,-46.89137 -23.63847)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'chacaras-bartira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Chácaras Caxingui', 'chacaras-caxingui', 'sp-embu-das-artes-chacaras-caxingui', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80886 -23.66727,-46.80897 -23.66795,-46.8095 -23.66823,-46.81014 -23.6672,-46.81203 -23.66558,-46.81104 -23.66428,-46.80982 -23.66434,-46.80837 -23.66231,-46.80833 -23.66164,-46.80506 -23.66355,-46.80624 -23.66464,-46.80666 -23.6665,-46.80642 -23.66672,-46.80767 -23.66849,-46.80886 -23.66727)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'chacaras-caxingui'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Chácaras Lydia', 'chacaras-lydia', 'sp-embu-das-artes-chacaras-lydia', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86832 -23.66775,-46.86914 -23.66676,-46.8694 -23.66572,-46.86906 -23.66422,-46.86938 -23.66251,-46.86793 -23.66171,-46.86709 -23.66042,-46.86663 -23.66034,-46.86601 -23.65846,-46.86496 -23.65802,-46.86545 -23.65989,-46.86565 -23.66056,-46.86474 -23.66091,-46.86402 -23.6618,-46.86277 -23.66521,-46.86285 -23.66768,-46.8647 -23.67142,-46.86406 -23.67206,-46.86342 -23.67369,-46.86428 -23.67499,-46.865 -23.67403,-46.86723 -23.67344,-46.86904 -23.67239,-46.86941 -23.67145,-46.86801 -23.67069,-46.86832 -23.66775)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'chacaras-lydia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Chácaras São Cristóvão', 'chacaras-sao-cristovao', 'sp-embu-das-artes-chacaras-sao-cristovao', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88522 -23.63338,-46.88222 -23.63252,-46.88172 -23.63396,-46.87983 -23.63675,-46.88251 -23.63805,-46.88359 -23.63958,-46.88524 -23.63747,-46.88658 -23.63584,-46.88959 -23.63418,-46.88822 -23.63217,-46.88652 -23.63391,-46.88522 -23.63338)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'chacaras-sao-cristovao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Cooperativa', 'cooperativa', 'sp-embu-das-artes-cooperativa', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8543 -23.66665,-46.85479 -23.66645,-46.85282 -23.66207,-46.85148 -23.66022,-46.84892 -23.66033,-46.84571 -23.65954,-46.84451 -23.6587,-46.84451 -23.66008,-46.84276 -23.66243,-46.84348 -23.66365,-46.84451 -23.66441,-46.8477 -23.66605,-46.84876 -23.66927,-46.84983 -23.66854,-46.85253 -23.66796,-46.8543 -23.66665)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'cooperativa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Embu Colonial', 'embu-colonial', 'sp-embu-das-artes-embu-colonial', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88288 -23.67161,-46.88448 -23.67152,-46.88728 -23.66797,-46.88684 -23.66794,-46.88751 -23.66658,-46.88735 -23.66466,-46.88652 -23.66525,-46.88191 -23.66601,-46.88209 -23.66519,-46.88321 -23.66407,-46.87871 -23.66134,-46.87842 -23.65908,-46.87745 -23.65842,-46.87548 -23.65844,-46.87386 -23.65987,-46.87308 -23.6594,-46.87238 -23.65954,-46.87176 -23.6591,-46.87151 -23.65816,-46.87112 -23.65823,-46.86928 -23.66101,-46.86931 -23.66159,-46.86881 -23.66233,-46.87292 -23.66323,-46.87444 -23.66435,-46.8762 -23.66621,-46.87663 -23.668,-46.87733 -23.66832,-46.8763 -23.66893,-46.87547 -23.67149,-46.87738 -23.6772,-46.88046 -23.67548,-46.8819 -23.67267,-46.88288 -23.67161)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'embu-colonial'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Embu-Mirim', 'embu-mirim', 'sp-embu-das-artes-embu-mirim', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8425 -23.67197,-46.84472 -23.67056,-46.84633 -23.67102,-46.84747 -23.67186,-46.84874 -23.67004,-46.84855 -23.66817,-46.8477 -23.66605,-46.84451 -23.66441,-46.84348 -23.66365,-46.84276 -23.66243,-46.84171 -23.66283,-46.84023 -23.66426,-46.83685 -23.66504,-46.83614 -23.66375,-46.83705 -23.66314,-46.83701 -23.6622,-46.83564 -23.66132,-46.83369 -23.66192,-46.83298 -23.6608,-46.82971 -23.66222,-46.83246 -23.67086,-46.83536 -23.67103,-46.83678 -23.67178,-46.83867 -23.67218,-46.84112 -23.67151,-46.8425 -23.67197)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'embu-mirim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Embuema', 'embuema', 'sp-embu-das-artes-embuema', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.84604 -23.64677,-46.84686 -23.64703,-46.84624 -23.64441,-46.84693 -23.6431,-46.84676 -23.6427,-46.84537 -23.64327,-46.84439 -23.64272,-46.84387 -23.64379,-46.84283 -23.64698,-46.8422 -23.64638,-46.84203 -23.64679,-46.84336 -23.64814,-46.84555 -23.64757,-46.84657 -23.64843,-46.84604 -23.64677)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'embuema'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Engenho Velho', 'engenho-velho', 'sp-embu-das-artes-engenho-velho', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85927 -23.6616,-46.85879 -23.66293,-46.85953 -23.66417,-46.8618 -23.66597,-46.86285 -23.66768,-46.86277 -23.66521,-46.86334 -23.66397,-46.86402 -23.6618,-46.86474 -23.66091,-46.86565 -23.66056,-46.86482 -23.65829,-46.86345 -23.65764,-46.86312 -23.65929,-46.86238 -23.66017,-46.86237 -23.66166,-46.85936 -23.66123,-46.85927 -23.6616)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'engenho-velho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Esplanada', 'esplanada', 'sp-embu-das-artes-esplanada', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81075 -23.62612,-46.81282 -23.62903,-46.81266 -23.63016,-46.81384 -23.63014,-46.81708 -23.62907,-46.81825 -23.62812,-46.81834 -23.6276,-46.81333 -23.62171,-46.80997 -23.61947,-46.81012 -23.62104,-46.81165 -23.62261,-46.81206 -23.62402,-46.80942 -23.62594,-46.8099 -23.6264,-46.81075 -23.62612)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'esplanada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Estância de Embuarama', 'estancia-de-embuarama', 'sp-embu-das-artes-estancia-de-embuarama', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.84655 -23.63724,-46.846 -23.63848,-46.84536 -23.63887,-46.84484 -23.64043,-46.8458 -23.64048,-46.84621 -23.63944,-46.84733 -23.64027,-46.84723 -23.63981,-46.85036 -23.64103,-46.85142 -23.64181,-46.85181 -23.64168,-46.8518 -23.64062,-46.85274 -23.64026,-46.85287 -23.63973,-46.84987 -23.63839,-46.84901 -23.63899,-46.84802 -23.63823,-46.84686 -23.63864,-46.84765 -23.63736,-46.84689 -23.63679,-46.84655 -23.63724)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'estancia-de-embuarama'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Gramado', 'gramado', 'sp-embu-das-artes-gramado', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.83882 -23.64333,-46.83607 -23.64052,-46.83386 -23.64103,-46.83233 -23.64435,-46.83224 -23.64688,-46.83187 -23.64758,-46.83216 -23.64837,-46.83277 -23.64832,-46.83279 -23.64893,-46.83498 -23.64948,-46.83659 -23.65071,-46.83874 -23.65155,-46.83946 -23.6526,-46.84308 -23.65264,-46.84329 -23.65323,-46.84493 -23.65323,-46.84586 -23.65163,-46.84687 -23.65116,-46.84336 -23.64814,-46.83882 -23.64333)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'gramado'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Granja Nossa Senhora Aparecida', 'granja-nossa-senhora-aparecida', 'sp-embu-das-artes-granja-nossa-senhora-aparecida', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.83 -23.65752,-46.83203 -23.65771,-46.83323 -23.65847,-46.83461 -23.65878,-46.83663 -23.66016,-46.83794 -23.65884,-46.83656 -23.65783,-46.83711 -23.65729,-46.83721 -23.65601,-46.83996 -23.65804,-46.84036 -23.65776,-46.84063 -23.65552,-46.83501 -23.65144,-46.83149 -23.64965,-46.83059 -23.65028,-46.83074 -23.65441,-46.83 -23.65752)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'granja-nossa-senhora-aparecida'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Independência-Casa Branca', 'independencia-casa-branca', 'sp-embu-das-artes-independencia-casa-branca', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.7959 -23.65108,-46.79496 -23.6488,-46.79356 -23.64962,-46.79232 -23.6491,-46.79252 -23.64975,-46.79413 -23.65137,-46.79474 -23.65386,-46.79611 -23.65351,-46.79686 -23.65279,-46.7959 -23.65108)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'independencia-casa-branca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Invernada', 'invernada', 'sp-embu-das-artes-invernada', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88097 -23.64211,-46.8847 -23.63968,-46.88466 -23.63805,-46.88359 -23.63958,-46.88251 -23.63805,-46.87978 -23.63672,-46.87808 -23.63471,-46.87525 -23.63467,-46.87323 -23.63651,-46.87235 -23.63743,-46.87095 -23.63777,-46.87019 -23.63901,-46.87094 -23.64042,-46.87222 -23.64141,-46.8741 -23.64075,-46.87513 -23.64172,-46.87646 -23.64118,-46.87703 -23.64196,-46.87715 -23.64295,-46.87771 -23.64316,-46.87946 -23.64297,-46.88097 -23.64211)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'invernada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Itatuba', 'itatuba', 'sp-embu-das-artes-itatuba', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.91006 -23.65842,-46.91061 -23.65813,-46.91099 -23.65851,-46.91466 -23.65848,-46.91826 -23.65788,-46.91829 -23.65682,-46.9174 -23.65489,-46.915 -23.65242,-46.91557 -23.64956,-46.912 -23.64536,-46.91171 -23.64526,-46.91095 -23.64632,-46.90996 -23.64611,-46.90823 -23.64657,-46.90757 -23.64624,-46.90713 -23.64504,-46.90621 -23.64541,-46.90397 -23.6452,-46.90313 -23.64471,-46.90193 -23.64538,-46.90076 -23.64479,-46.90104 -23.64646,-46.90246 -23.64757,-46.90283 -23.64892,-46.90244 -23.65227,-46.90292 -23.65525,-46.90184 -23.65818,-46.90429 -23.65826,-46.90697 -23.65761,-46.91006 -23.65842)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'itatuba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Ângela', 'jardim-angela', 'sp-embu-das-artes-jardim-angela', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79987 -23.68154,-46.80156 -23.68494,-46.80261 -23.68258,-46.80428 -23.68144,-46.80383 -23.68073,-46.80384 -23.67947,-46.80428 -23.67528,-46.80334 -23.67531,-46.80158 -23.67642,-46.79906 -23.67672,-46.80003 -23.6786,-46.79963 -23.68121,-46.79987 -23.68154)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-angela'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Batista', 'jardim-batista', 'sp-embu-das-artes-jardim-batista', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80549 -23.68322,-46.80491 -23.6841,-46.80584 -23.68493,-46.80593 -23.68553,-46.80559 -23.68575,-46.80933 -23.6873,-46.81228 -23.6873,-46.81424 -23.68821,-46.81549 -23.6879,-46.81658 -23.68698,-46.81783 -23.68739,-46.81866 -23.68705,-46.81935 -23.68289,-46.8232 -23.6756,-46.82143 -23.67527,-46.81918 -23.67543,-46.81684 -23.67585,-46.81627 -23.67633,-46.81516 -23.67624,-46.81303 -23.67725,-46.81243 -23.67818,-46.80946 -23.67744,-46.80597 -23.67992,-46.80676 -23.68035,-46.8065 -23.68099,-46.80701 -23.68224,-46.80549 -23.68322)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-batista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Casa Branca', 'jardim-casa-branca', 'sp-embu-das-artes-jardim-casa-branca', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79516 -23.64612,-46.79271 -23.64708,-46.79232 -23.6491,-46.79356 -23.64962,-46.79496 -23.6488,-46.7959 -23.65108,-46.7981 -23.65057,-46.79903 -23.65006,-46.80015 -23.65072,-46.8006 -23.65047,-46.79963 -23.64925,-46.79998 -23.649,-46.79939 -23.64825,-46.79849 -23.64783,-46.79754 -23.64809,-46.79863 -23.6472,-46.79775 -23.64512,-46.79516 -23.64612)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-casa-branca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Castilho', 'jardim-castilho', 'sp-embu-das-artes-jardim-castilho', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80974 -23.64171,-46.813 -23.64003,-46.82011 -23.63991,-46.82009 -23.63883,-46.82053 -23.6385,-46.81959 -23.63737,-46.81843 -23.63711,-46.81263 -23.63937,-46.80516 -23.64222,-46.80733 -23.64361,-46.80835 -23.64384,-46.80855 -23.64351,-46.80803 -23.64334,-46.80974 -23.64171)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-castilho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Colibri', 'jardim-colibri', 'sp-embu-das-artes-jardim-colibri', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85491 -23.618,-46.85608 -23.61999,-46.85726 -23.62042,-46.85886 -23.62185,-46.86133 -23.6223,-46.86372 -23.62217,-46.86403 -23.62187,-46.8639 -23.62114,-46.86333 -23.62023,-46.86416 -23.61945,-46.86482 -23.61786,-46.86456 -23.61676,-46.86074 -23.61447,-46.85865 -23.61263,-46.85696 -23.61238,-46.85606 -23.61311,-46.85491 -23.618)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-colibri'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim da Luz', 'jardim-da-luz', 'sp-embu-das-artes-jardim-da-luz', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80487 -23.67561,-46.80428 -23.67528,-46.80432 -23.67691,-46.80377 -23.67811,-46.80383 -23.68073,-46.80428 -23.68131,-46.80435 -23.68056,-46.80769 -23.67891,-46.80946 -23.67744,-46.81243 -23.67818,-46.81303 -23.67725,-46.81537 -23.67618,-46.81627 -23.67633,-46.81684 -23.67585,-46.81918 -23.67543,-46.82143 -23.67527,-46.8232 -23.6756,-46.82402 -23.6741,-46.82231 -23.67285,-46.81729 -23.67084,-46.81574 -23.67074,-46.81467 -23.66947,-46.81403 -23.66942,-46.81257 -23.67053,-46.8117 -23.67046,-46.81096 -23.66974,-46.81036 -23.66971,-46.81051 -23.66927,-46.80926 -23.66894,-46.80962 -23.66819,-46.80905 -23.66805,-46.80886 -23.66727,-46.80588 -23.67068,-46.80458 -23.67412,-46.80487 -23.67561)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-da-luz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim de Lourdes', 'jardim-de-lourdes', 'sp-embu-das-artes-jardim-de-lourdes', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8401 -23.64007,-46.83876 -23.63772,-46.8393 -23.63679,-46.83774 -23.6362,-46.83698 -23.63641,-46.8378 -23.63548,-46.83706 -23.6348,-46.83624 -23.63553,-46.83618 -23.63701,-46.83623 -23.63795,-46.83477 -23.63892,-46.83609 -23.64053,-46.83986 -23.64071,-46.8401 -23.64007)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-de-lourdes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim do Colégio', 'jardim-do-colegio', 'sp-embu-das-artes-jardim-do-colegio', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81998 -23.65306,-46.81825 -23.65242,-46.81655 -23.65256,-46.81627 -23.65396,-46.81442 -23.65619,-46.81496 -23.65766,-46.81788 -23.65722,-46.82026 -23.65749,-46.81972 -23.65813,-46.81948 -23.65836,-46.82017 -23.65898,-46.82161 -23.65769,-46.82322 -23.65832,-46.82391 -23.6567,-46.82304 -23.65615,-46.82275 -23.65532,-46.82146 -23.6556,-46.82054 -23.65259,-46.81998 -23.65306)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-do-colegio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Dom José', 'jardim-dom-jose', 'sp-embu-das-artes-jardim-dom-jose', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80291 -23.66604,-46.80094 -23.6663,-46.79983 -23.66534,-46.79977 -23.6659,-46.80263 -23.66894,-46.80359 -23.67102,-46.80343 -23.67377,-46.80471 -23.67553,-46.80458 -23.67412,-46.80588 -23.67068,-46.80777 -23.66853,-46.80642 -23.66672,-46.80479 -23.66721,-46.80418 -23.66563,-46.80291 -23.66604)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-dom-jose'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim dos Ipês', 'jardim-dos-ipes', 'sp-embu-das-artes-jardim-dos-ipes', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.90582 -23.63093,-46.90516 -23.63114,-46.90542 -23.63254,-46.90463 -23.63323,-46.90287 -23.63315,-46.90174 -23.63452,-46.89832 -23.63625,-46.89741 -23.63794,-46.89756 -23.64158,-46.89886 -23.64186,-46.89997 -23.64328,-46.90055 -23.64278,-46.90146 -23.6429,-46.90246 -23.64171,-46.90337 -23.64213,-46.90339 -23.64294,-46.90492 -23.6419,-46.90631 -23.64274,-46.90773 -23.64217,-46.90783 -23.64134,-46.90856 -23.6415,-46.90922 -23.63897,-46.90696 -23.63278,-46.9079 -23.63078,-46.90582 -23.63093)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-dos-ipes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim dos Moraes', 'jardim-dos-moraes', 'sp-embu-das-artes-jardim-dos-moraes', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81999 -23.65879,-46.81948 -23.65836,-46.82026 -23.65749,-46.81788 -23.65722,-46.81724 -23.65754,-46.81776 -23.65934,-46.81703 -23.6595,-46.81815 -23.65989,-46.81781 -23.65995,-46.81816 -23.66115,-46.8192 -23.66089,-46.82103 -23.66134,-46.82234 -23.66023,-46.82407 -23.66005,-46.82456 -23.65867,-46.82161 -23.65769,-46.82017 -23.65898,-46.81999 -23.65879)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-dos-moraes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim dos Oliveiras', 'jardim-dos-oliveiras', 'sp-embu-das-artes-jardim-dos-oliveiras', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8164 -23.63457,-46.81657 -23.63508,-46.81798 -23.63553,-46.81857 -23.63633,-46.82012 -23.63564,-46.82162 -23.63586,-46.81843 -23.63711,-46.81959 -23.63737,-46.82053 -23.6385,-46.82009 -23.63883,-46.82026 -23.63994,-46.82258 -23.63861,-46.82324 -23.63532,-46.82381 -23.63499,-46.82348 -23.63377,-46.81834 -23.6276,-46.81732 -23.62897,-46.8131 -23.63015,-46.81566 -23.63191,-46.8164 -23.63457)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-dos-oliveiras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Elisa', 'jardim-elisa', 'sp-embu-das-artes-jardim-elisa', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.83184 -23.64925,-46.83149 -23.64965,-46.83501 -23.65144,-46.83591 -23.65022,-46.83498 -23.64948,-46.83305 -23.64909,-46.83277 -23.64832,-46.83204 -23.64838,-46.83184 -23.64925)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-elisa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Emílio Carlos', 'jardim-emilio-carlos', 'sp-embu-das-artes-jardim-emilio-carlos', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79592 -23.66281,-46.79508 -23.66127,-46.79492 -23.66259,-46.79432 -23.66303,-46.79456 -23.66405,-46.79548 -23.66529,-46.79535 -23.66606,-46.79493 -23.66709,-46.7951 -23.66765,-46.796 -23.66709,-46.79793 -23.66828,-46.79811 -23.66808,-46.79684 -23.6673,-46.79728 -23.66676,-46.79728 -23.66639,-46.79695 -23.66644,-46.79682 -23.66276,-46.79592 -23.66281)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-emilio-carlos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Fabiana', 'jardim-fabiana', 'sp-embu-das-artes-jardim-fabiana', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79188 -23.65202,-46.79316 -23.65528,-46.79387 -23.65404,-46.79474 -23.65386,-46.79376 -23.65081,-46.79242 -23.64976,-46.79188 -23.65202)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-fabiana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Ferreira', 'jardim-ferreira', 'sp-embu-das-artes-jardim-ferreira', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.83178 -23.6291,-46.8325 -23.63033,-46.83174 -23.63135,-46.83434 -23.63275,-46.8346 -23.6335,-46.83383 -23.6344,-46.83491 -23.63601,-46.83586 -23.63673,-46.83623 -23.63795,-46.83624 -23.63553,-46.83706 -23.6348,-46.8378 -23.63548,-46.83993 -23.6335,-46.83954 -23.63311,-46.83979 -23.63133,-46.8395 -23.63049,-46.83984 -23.6295,-46.83835 -23.62963,-46.83834 -23.62792,-46.83665 -23.62772,-46.83585 -23.62575,-46.83504 -23.62751,-46.83178 -23.6291)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-ferreira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Flórida', 'jardim-florida', 'sp-embu-das-artes-jardim-florida', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8061 -23.64281,-46.80516 -23.64222,-46.80178 -23.64354,-46.80602 -23.64591,-46.80669 -23.6461,-46.80685 -23.64676,-46.808 -23.64791,-46.80826 -23.64779,-46.80857 -23.64588,-46.80835 -23.64384,-46.8061 -23.64281)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-florida'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Indaiá', 'jardim-indaia', 'sp-embu-das-artes-jardim-indaia', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86801 -23.63727,-46.86869 -23.63782,-46.87007 -23.63746,-46.87117 -23.6378,-46.8726 -23.63726,-46.8761 -23.63359,-46.87715 -23.62955,-46.87452 -23.62921,-46.87217 -23.62974,-46.8698 -23.62961,-46.8687 -23.62876,-46.86836 -23.62773,-46.86824 -23.62637,-46.8677 -23.62563,-46.86679 -23.6265,-46.86303 -23.62795,-46.86241 -23.62876,-46.86323 -23.63001,-46.86309 -23.6317,-46.86383 -23.63352,-46.8639 -23.63515,-46.86256 -23.63826,-46.86181 -23.63878,-46.86192 -23.63942,-46.86082 -23.641,-46.86492 -23.63983,-46.86665 -23.63796,-46.86801 -23.63727)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-indaia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Irene', 'jardim-irene', 'sp-embu-das-artes-jardim-irene', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79508 -23.66127,-46.79576 -23.66213,-46.79573 -23.66279,-46.79649 -23.66279,-46.79573 -23.65835,-46.79407 -23.65901,-46.79438 -23.65979,-46.794 -23.66023,-46.79453 -23.66178,-46.79432 -23.66303,-46.79492 -23.66259,-46.79508 -23.66127)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-irene'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Itatiaia', 'jardim-itatiaia', 'sp-embu-das-artes-jardim-itatiaia', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88735 -23.66466,-46.88751 -23.66658,-46.88684 -23.66794,-46.88965 -23.66721,-46.89211 -23.66814,-46.89295 -23.66939,-46.89385 -23.66963,-46.89837 -23.66876,-46.9008 -23.66946,-46.90156 -23.66928,-46.90261 -23.66735,-46.90255 -23.6655,-46.90231 -23.66504,-46.90159 -23.66495,-46.89981 -23.66546,-46.89904 -23.66297,-46.89788 -23.66219,-46.89658 -23.65967,-46.89362 -23.65755,-46.89207 -23.65996,-46.89075 -23.66118,-46.89025 -23.66274,-46.88735 -23.66466)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-itatiaia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Julia', 'jardim-julia', 'sp-embu-das-artes-jardim-julia', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79474 -23.65386,-46.79387 -23.65404,-46.7938 -23.65461,-46.79291 -23.65524,-46.79335 -23.65819,-46.79373 -23.65868,-46.79417 -23.65902,-46.7961 -23.65826,-46.79761 -23.66018,-46.79901 -23.65989,-46.79921 -23.65828,-46.79814 -23.65623,-46.7993 -23.65672,-46.79991 -23.65602,-46.79683 -23.65353,-46.79686 -23.65279,-46.79611 -23.65351,-46.79474 -23.65386)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-julia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Jurema', 'jardim-jurema', 'sp-embu-das-artes-jardim-jurema', true, 48)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80751 -23.65808,-46.80771 -23.65761,-46.80531 -23.65607,-46.80494 -23.65652,-46.80458 -23.65629,-46.80398 -23.65715,-46.80381 -23.65746,-46.80431 -23.6576,-46.80491 -23.65866,-46.80668 -23.65967,-46.80858 -23.65904,-46.80738 -23.65836,-46.80751 -23.65808)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-jurema'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Laila', 'jardim-laila', 'sp-embu-das-artes-jardim-laila', true, 49)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80424 -23.65414,-46.80318 -23.65249,-46.80208 -23.6529,-46.80167 -23.65235,-46.80094 -23.65295,-46.80063 -23.6538,-46.80313 -23.65536,-46.80361 -23.65511,-46.80431 -23.65542,-46.80468 -23.65426,-46.80424 -23.65414)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-laila'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Lavorato', 'jardim-lavorato', 'sp-embu-das-artes-jardim-lavorato', true, 50)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.83185 -23.63966,-46.83139 -23.63942,-46.83146 -23.63786,-46.82988 -23.63831,-46.82799 -23.63762,-46.82781 -23.63883,-46.8286 -23.63969,-46.8294 -23.64009,-46.82899 -23.64055,-46.82892 -23.64364,-46.82991 -23.6442,-46.8314 -23.6425,-46.83147 -23.64025,-46.83214 -23.63999,-46.83185 -23.63966)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-lavorato'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Magaly', 'jardim-magaly', 'sp-embu-das-artes-jardim-magaly', true, 51)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.84329 -23.65323,-46.84308 -23.65264,-46.83946 -23.6526,-46.83874 -23.65155,-46.83591 -23.65022,-46.83501 -23.65144,-46.84063 -23.65552,-46.84064 -23.65704,-46.83996 -23.65804,-46.84029 -23.65841,-46.84016 -23.65913,-46.84136 -23.66002,-46.84269 -23.66174,-46.84162 -23.66247,-46.84171 -23.66283,-46.84198 -23.6627,-46.84348 -23.66178,-46.84461 -23.65995,-46.84451 -23.6587,-46.84397 -23.65795,-46.84484 -23.65646,-46.84482 -23.65563,-46.84435 -23.65547,-46.84464 -23.65475,-46.84502 -23.65483,-46.84594 -23.65353,-46.84744 -23.6527,-46.84853 -23.65451,-46.84879 -23.6544,-46.84687 -23.65116,-46.84586 -23.65163,-46.84493 -23.65323,-46.84329 -23.65323)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-magaly'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Marina', 'jardim-marina', 'sp-embu-das-artes-jardim-marina', true, 52)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79979 -23.65616,-46.7993 -23.65672,-46.8011 -23.65677,-46.80381 -23.65746,-46.80458 -23.65629,-46.80494 -23.65652,-46.80531 -23.65607,-46.80474 -23.65575,-46.80361 -23.65511,-46.79979 -23.65616)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-marina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Mimas', 'jardim-mimas', 'sp-embu-das-artes-jardim-mimas', true, 53)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.82296 -23.61924,-46.82164 -23.61812,-46.81904 -23.61363,-46.81564 -23.61261,-46.81406 -23.61109,-46.81017 -23.61011,-46.81271 -23.61337,-46.8112 -23.61615,-46.80939 -23.61806,-46.80997 -23.61947,-46.81333 -23.62171,-46.8175 -23.62662,-46.81971 -23.62524,-46.82031 -23.62434,-46.82142 -23.62394,-46.82514 -23.62353,-46.82558 -23.62373,-46.82545 -23.62412,-46.8266 -23.62414,-46.82646 -23.62563,-46.82806 -23.62603,-46.82914 -23.62411,-46.82855 -23.62334,-46.83029 -23.62365,-46.83166 -23.62338,-46.82969 -23.62279,-46.82654 -23.62068,-46.82296 -23.61924)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-mimas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Nayara', 'jardim-nayara', 'sp-embu-das-artes-jardim-nayara', true, 54)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81489 -23.64333,-46.81141 -23.64508,-46.8128 -23.64585,-46.81563 -23.64585,-46.81516 -23.64457,-46.81525 -23.64342,-46.81489 -23.64333)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-nayara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Nossa Senhora de Fátima', 'jardim-nossa-senhora-de-fatima', 'sp-embu-das-artes-jardim-nossa-senhora-de-fatima', true, 55)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81525 -23.64342,-46.81516 -23.64457,-46.81563 -23.64585,-46.8126 -23.64596,-46.81321 -23.64654,-46.81466 -23.64688,-46.81812 -23.64642,-46.82068 -23.64554,-46.82123 -23.64676,-46.82208 -23.64729,-46.8228 -23.64651,-46.8226 -23.64397,-46.82174 -23.64385,-46.82137 -23.64346,-46.82147 -23.64266,-46.82006 -23.64153,-46.81766 -23.64207,-46.81564 -23.64208,-46.81525 -23.64342)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-nossa-senhora-de-fatima'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Novo Campo Limpo', 'jardim-novo-campo-limpo', 'sp-embu-das-artes-jardim-novo-campo-limpo', true, 56)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79928 -23.66122,-46.80217 -23.66619,-46.80291 -23.66604,-46.80482 -23.66314,-46.80448 -23.66245,-46.80297 -23.66139,-46.8019 -23.66106,-46.80114 -23.65938,-46.80018 -23.65854,-46.79941 -23.65931,-46.79903 -23.66135,-46.79928 -23.66122)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-novo-campo-limpo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Novo Embu', 'jardim-novo-embu', 'sp-embu-das-artes-jardim-novo-embu', true, 57)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86004 -23.64994,-46.85944 -23.6493,-46.85848 -23.64972,-46.85816 -23.65035,-46.85729 -23.65035,-46.85743 -23.6507,-46.85854 -23.65095,-46.8596 -23.65232,-46.86074 -23.65292,-46.86221 -23.65191,-46.86283 -23.6519,-46.86244 -23.6528,-46.86289 -23.65329,-46.86343 -23.65247,-46.86356 -23.64855,-46.86107 -23.6489,-46.86004 -23.64994)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-novo-embu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Pinheirinho', 'jardim-pinheirinho', 'sp-embu-das-artes-jardim-pinheirinho', true, 58)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85311 -23.68323,-46.85485 -23.68273,-46.85897 -23.68334,-46.85795 -23.67833,-46.85688 -23.67625,-46.85661 -23.67718,-46.85563 -23.6777,-46.85551 -23.67709,-46.85188 -23.67685,-46.85048 -23.67744,-46.85048 -23.67711,-46.84991 -23.67631,-46.84928 -23.67845,-46.84585 -23.68087,-46.84729 -23.68199,-46.84848 -23.68483,-46.84904 -23.68521,-46.85013 -23.68498,-46.85311 -23.68323)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-pinheirinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Pinheiros', 'jardim-pinheiros', 'sp-embu-das-artes-jardim-pinheiros', true, 59)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85583 -23.66942,-46.85465 -23.66635,-46.85253 -23.66796,-46.84919 -23.66879,-46.84993 -23.66923,-46.84985 -23.66998,-46.85306 -23.6724,-46.85612 -23.67129,-46.85583 -23.66942)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-pinheiros'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Presidente Kennedy', 'jardim-presidente-kennedy', 'sp-embu-das-artes-jardim-presidente-kennedy', true, 60)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79729 -23.65951,-46.7961 -23.65826,-46.79573 -23.65835,-46.79649 -23.66279,-46.79682 -23.66276,-46.79698 -23.66382,-46.79668 -23.66386,-46.79695 -23.66644,-46.79728 -23.66639,-46.79728 -23.66676,-46.79684 -23.6673,-46.79773 -23.6679,-46.7986 -23.66667,-46.79951 -23.66632,-46.8002 -23.66723,-46.80024 -23.66642,-46.79977 -23.6659,-46.79987 -23.66474,-46.79923 -23.66404,-46.79906 -23.66317,-46.79774 -23.66216,-46.79729 -23.65951)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-presidente-kennedy'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Recanto da Fonte', 'jardim-recanto-da-fonte', 'sp-embu-das-artes-jardim-recanto-da-fonte', true, 61)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85274 -23.64026,-46.8518 -23.64062,-46.85181 -23.64168,-46.85529 -23.64522,-46.85754 -23.64376,-46.85387 -23.64082,-46.85334 -23.63956,-46.85274 -23.64026)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-recanto-da-fonte'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Sadie', 'jardim-sadie', 'sp-embu-das-artes-jardim-sadie', true, 62)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.84482 -23.6558,-46.84484 -23.65646,-46.84397 -23.65795,-46.84451 -23.6587,-46.84618 -23.65968,-46.84972 -23.66046,-46.85148 -23.66022,-46.8506 -23.65753,-46.8499 -23.656,-46.8475 -23.6527,-46.84594 -23.65353,-46.84502 -23.65483,-46.84464 -23.65475,-46.84435 -23.65547,-46.84482 -23.6558)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-sadie'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Santa Bárbara', 'jardim-santa-barbara', 'sp-embu-das-artes-jardim-santa-barbara', true, 63)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.82147 -23.64266,-46.82137 -23.64346,-46.82222 -23.64413,-46.8226 -23.64397,-46.82281 -23.64636,-46.82142 -23.64863,-46.82304 -23.64891,-46.82812 -23.64785,-46.83216 -23.64837,-46.83186 -23.64747,-46.83224 -23.64688,-46.83248 -23.64394,-46.83393 -23.64093,-46.83535 -23.64053,-46.83607 -23.64052,-46.8326 -23.63641,-46.83135 -23.63595,-46.82679 -23.6357,-46.82473 -23.63485,-46.82348 -23.63377,-46.82381 -23.63499,-46.82302 -23.63556,-46.82258 -23.63861,-46.82062 -23.63992,-46.81925 -23.63981,-46.81994 -23.64145,-46.82147 -23.64266),(-46.82792 -23.63907,-46.82799 -23.63762,-46.82988 -23.63831,-46.83146 -23.63786,-46.83139 -23.63942,-46.83214 -23.63999,-46.83194 -23.64029,-46.83147 -23.64025,-46.8314 -23.6425,-46.82991 -23.6442,-46.82925 -23.64404,-46.8288 -23.64224,-46.82899 -23.64055,-46.8294 -23.64009,-46.82792 -23.63907)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-santa-barbara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Santa Clara', 'jardim-santa-clara', 'sp-embu-das-artes-jardim-santa-clara', true, 64)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86267 -23.68159,-46.86334 -23.68216,-46.86643 -23.68271,-46.86751 -23.68251,-46.86694 -23.68114,-46.8646 -23.67874,-46.86331 -23.6802,-46.86189 -23.68021,-46.86059 -23.6803,-46.86009 -23.67966,-46.85841 -23.67978,-46.85897 -23.68334,-46.8605 -23.68331,-46.86109 -23.68191,-46.86267 -23.68159)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-santa-clara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Santa Emília', 'jardim-santa-emilia', 'sp-embu-das-artes-jardim-santa-emilia', true, 65)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79903 -23.66135,-46.79945 -23.65919,-46.80032 -23.65835,-46.79921 -23.65828,-46.79901 -23.65989,-46.79808 -23.6601,-46.79761 -23.66018,-46.7979 -23.66246,-46.79906 -23.66317,-46.79983 -23.66534,-46.80083 -23.66623,-46.80217 -23.66619,-46.80135 -23.66436,-46.79928 -23.66122,-46.79903 -23.66135)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-santa-emilia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Santa Luzia', 'jardim-santa-luzia', 'sp-embu-das-artes-jardim-santa-luzia', true, 66)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85291 -23.63847,-46.85368 -23.64061,-46.85709 -23.64351,-46.8592 -23.64179,-46.85871 -23.64141,-46.85773 -23.64088,-46.85532 -23.63762,-46.85401 -23.63704,-46.85391 -23.63659,-46.85292 -23.63676,-46.85265 -23.63826,-46.85291 -23.63847)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-santa-luzia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Santa Maria', 'jardim-santa-maria', 'sp-embu-das-artes-jardim-santa-maria', true, 67)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.84176 -23.63803,-46.84312 -23.63735,-46.84465 -23.63767,-46.84655 -23.63724,-46.84713 -23.63652,-46.84631 -23.63498,-46.84481 -23.63472,-46.84372 -23.63384,-46.84423 -23.63292,-46.84405 -23.63195,-46.84284 -23.63006,-46.84125 -23.63022,-46.83984 -23.6295,-46.83956 -23.63035,-46.83979 -23.63133,-46.83954 -23.63311,-46.83993 -23.6335,-46.83698 -23.63641,-46.83774 -23.6362,-46.8393 -23.63679,-46.83876 -23.63772,-46.84014 -23.64015,-46.84087 -23.63853,-46.84176 -23.63803)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-santa-maria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Santa Rita', 'jardim-santa-rita', 'sp-embu-das-artes-jardim-santa-rita', true, 68)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80538 -23.68317,-46.80701 -23.68224,-46.8065 -23.68099,-46.80676 -23.68035,-46.80597 -23.67992,-46.80435 -23.68056,-46.80428 -23.68144,-46.80261 -23.68258,-46.80228 -23.68341,-46.80154 -23.68537,-46.80199 -23.68565,-46.80328 -23.68503,-46.8043 -23.68575,-46.80699 -23.68637,-46.80559 -23.68575,-46.80593 -23.68553,-46.80584 -23.68493,-46.80491 -23.6841,-46.80538 -23.68317)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-santa-rita'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Santa Tereza', 'jardim-santa-tereza', 'sp-embu-das-artes-jardim-santa-tereza', true, 69)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.804 -23.64875,-46.80158 -23.65209,-46.80208 -23.6529,-46.80318 -23.65249,-46.80424 -23.65414,-46.80467 -23.65417,-46.80507 -23.65348,-46.80471 -23.65244,-46.80782 -23.65242,-46.80771 -23.65199,-46.809 -23.65293,-46.80877 -23.65357,-46.80854 -23.65427,-46.80917 -23.65427,-46.8111 -23.65344,-46.81089 -23.65299,-46.81132 -23.65276,-46.81102 -23.65226,-46.81012 -23.65265,-46.80833 -23.64914,-46.8085 -23.64845,-46.80787 -23.64842,-46.80713 -23.64698,-46.80685 -23.64676,-46.80531 -23.64752,-46.80304 -23.64777,-46.804 -23.64875)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-santa-tereza'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Santo Antônio', 'jardim-santo-antonio', 'sp-embu-das-artes-jardim-santo-antonio', true, 70)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.84747 -23.67186,-46.84633 -23.67102,-46.84472 -23.67056,-46.84259 -23.67206,-46.84409 -23.67537,-46.84383 -23.67606,-46.84447 -23.67642,-46.8447 -23.67729,-46.84649 -23.67841,-46.84767 -23.67808,-46.84928 -23.67845,-46.84897 -23.67639,-46.8492 -23.67571,-46.85063 -23.67389,-46.85303 -23.673,-46.85276 -23.67262,-46.85311 -23.67248,-46.8524 -23.67166,-46.8517 -23.67162,-46.85021 -23.67041,-46.84985 -23.66998,-46.84993 -23.66923,-46.84904 -23.66892,-46.84869 -23.67013,-46.84747 -23.67186)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-santo-antonio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Santo Eduardo', 'jardim-santo-eduardo', 'sp-embu-das-artes-jardim-santo-eduardo', true, 71)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79573 -23.6675,-46.7951 -23.66765,-46.79502 -23.66817,-46.79545 -23.67016,-46.7967 -23.67302,-46.79785 -23.67448,-46.7985 -23.67506,-46.79887 -23.67686,-46.80158 -23.67642,-46.80334 -23.67531,-46.80428 -23.67528,-46.80343 -23.67377,-46.80359 -23.67102,-46.80263 -23.66894,-46.80024 -23.66642,-46.8002 -23.66723,-46.79951 -23.66632,-46.7986 -23.66667,-46.79773 -23.6679,-46.79811 -23.66808,-46.79793 -23.66828,-46.796 -23.66709,-46.79573 -23.6675)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-santo-eduardo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim São Francisco', 'jardim-sao-francisco', 'sp-embu-das-artes-jardim-sao-francisco', true, 72)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.82364 -23.66004,-46.82234 -23.66023,-46.82103 -23.66134,-46.8192 -23.66089,-46.81649 -23.66164,-46.81199 -23.66572,-46.81351 -23.66769,-46.81403 -23.66942,-46.81467 -23.66947,-46.81558 -23.67063,-46.82017 -23.67181,-46.82402 -23.6741,-46.81981 -23.68174,-46.81893 -23.68444,-46.81866 -23.68705,-46.81958 -23.68707,-46.81994 -23.68766,-46.82029 -23.6875,-46.8201 -23.68707,-46.82077 -23.6873,-46.82034 -23.68668,-46.82038 -23.6858,-46.82128 -23.68572,-46.8218 -23.68456,-46.82234 -23.68446,-46.82205 -23.68411,-46.82275 -23.68333,-46.82241 -23.6819,-46.82311 -23.68082,-46.8229 -23.68027,-46.8232 -23.68007,-46.82287 -23.68005,-46.82343 -23.67883,-46.82274 -23.67866,-46.82284 -23.67797,-46.82355 -23.67731,-46.8257 -23.67667,-46.82681 -23.67579,-46.82864 -23.67624,-46.83092 -23.67444,-46.83208 -23.67264,-46.83243 -23.67022,-46.82971 -23.66222,-46.82943 -23.66036,-46.83063 -23.6555,-46.83059 -23.65028,-46.83177 -23.64941,-46.83204 -23.64838,-46.83007 -23.64804,-46.82844 -23.65249,-46.82664 -23.65516,-46.82638 -23.65494,-46.82573 -23.65558,-46.82421 -23.65847,-46.82456 -23.65867,-46.82407 -23.66005,-46.82364 -23.66004)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-sao-francisco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim São Luiz', 'jardim-sao-luiz', 'sp-embu-das-artes-jardim-sao-luiz', true, 73)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81134 -23.6409,-46.80932 -23.64181,-46.80803 -23.64334,-46.80845 -23.64366,-46.80936 -23.64319,-46.8102 -23.64354,-46.81057 -23.64311,-46.81013 -23.64274,-46.81129 -23.64215,-46.81178 -23.6426,-46.81384 -23.64259,-46.81359 -23.64383,-46.81525 -23.64342,-46.81564 -23.64208,-46.81766 -23.64207,-46.82006 -23.64153,-46.81925 -23.63981,-46.8158 -23.64019,-46.813 -23.64003,-46.81134 -23.6409)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-sao-luiz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim São Marcos', 'jardim-sao-marcos', 'sp-embu-das-artes-jardim-sao-marcos', true, 74)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8133 -23.66464,-46.81638 -23.6617,-46.81816 -23.66115,-46.81781 -23.65995,-46.81815 -23.65989,-46.81703 -23.6595,-46.81776 -23.65934,-46.81724 -23.65754,-46.81496 -23.65766,-46.81342 -23.65452,-46.81258 -23.65565,-46.81134 -23.65642,-46.81062 -23.65655,-46.81025 -23.65608,-46.80808 -23.65689,-46.80738 -23.65836,-46.80858 -23.65904,-46.80668 -23.65967,-46.80824 -23.66107,-46.80857 -23.66285,-46.80982 -23.66434,-46.81104 -23.66428,-46.81203 -23.66558,-46.8133 -23.66464)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-sao-marcos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim São Vicente', 'jardim-sao-vicente', 'sp-embu-das-artes-jardim-sao-vicente', true, 75)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80584 -23.65927,-46.80388 -23.65754,-46.8024 -23.66107,-46.80461 -23.6626,-46.80506 -23.66355,-46.80778 -23.66155,-46.80717 -23.66109,-46.80668 -23.65967,-46.80584 -23.65927)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-sao-vicente'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Silvia', 'jardim-silvia', 'sp-embu-das-artes-jardim-silvia', true, 76)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85142 -23.64181,-46.84793 -23.64004,-46.84815 -23.64127,-46.84788 -23.64145,-46.84835 -23.64168,-46.84959 -23.64412,-46.85026 -23.64453,-46.85034 -23.64596,-46.85075 -23.64584,-46.8512 -23.64675,-46.85199 -23.64804,-46.85291 -23.64737,-46.85335 -23.64766,-46.85505 -23.6462,-46.85531 -23.64543,-46.85268 -23.64226,-46.85181 -23.64168,-46.85142 -23.64181)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-silvia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Taima', 'jardim-taima', 'sp-embu-das-artes-jardim-taima', true, 77)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80418 -23.66563,-46.80479 -23.66721,-46.80585 -23.66689,-46.80665 -23.66656,-46.80617 -23.66493,-46.80418 -23.66563)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-taima'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Tome', 'jardim-tome', 'sp-embu-das-artes-jardim-tome', true, 78)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8469 -23.62234,-46.84788 -23.6226,-46.85016 -23.62224,-46.8503 -23.6219,-46.84899 -23.62039,-46.84854 -23.6197,-46.84751 -23.62019,-46.84619 -23.62115,-46.84605 -23.6224,-46.84409 -23.62311,-46.84611 -23.6241,-46.8469 -23.62234)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-tome'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Valo Verde', 'jardim-valo-verde', 'sp-embu-das-artes-jardim-valo-verde', true, 79)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.808 -23.65701,-46.81025 -23.65608,-46.81062 -23.65655,-46.81134 -23.65642,-46.81258 -23.65565,-46.81342 -23.65452,-46.81306 -23.65396,-46.81124 -23.65344,-46.80854 -23.65427,-46.809 -23.65293,-46.80771 -23.65199,-46.80782 -23.65242,-46.80471 -23.65244,-46.80507 -23.65348,-46.80427 -23.65551,-46.80771 -23.65761,-46.808 -23.65701)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-valo-verde'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Vazame', 'jardim-vazame', 'sp-embu-das-artes-jardim-vazame', true, 80)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80589 -23.66273,-46.80596 -23.66306,-46.80833 -23.66164,-46.80788 -23.66078,-46.80689 -23.65995,-46.80717 -23.66109,-46.80778 -23.66155,-46.80589 -23.66273)),((-46.7995 -23.6568,-46.79814 -23.65623,-46.79907 -23.65817,-46.80032 -23.65835,-46.80069 -23.65897,-46.80226 -23.66118,-46.80388 -23.65754,-46.8011 -23.65677,-46.7995 -23.6568)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-vazame'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Vista Alegre', 'jardim-vista-alegre', 'sp-embu-das-artes-jardim-vista-alegre', true, 81)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.82238 -23.62389,-46.82031 -23.62434,-46.82032 -23.62472,-46.81932 -23.62561,-46.8175 -23.62662,-46.82403 -23.63431,-46.82748 -23.63586,-46.83109 -23.63592,-46.83235 -23.63628,-46.83477 -23.63892,-46.83623 -23.63795,-46.83586 -23.63673,-46.83491 -23.63601,-46.83383 -23.6344,-46.8346 -23.6335,-46.83434 -23.63275,-46.83174 -23.63135,-46.8325 -23.63033,-46.8317 -23.62919,-46.83504 -23.62751,-46.83594 -23.62561,-46.83571 -23.62538,-46.83305 -23.62339,-46.83029 -23.62365,-46.82855 -23.62334,-46.82914 -23.62411,-46.82806 -23.62603,-46.82646 -23.62563,-46.8266 -23.62414,-46.82545 -23.62412,-46.82558 -23.62373,-46.82514 -23.62353,-46.82238 -23.62389)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-vista-alegre'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Jardim Vitória', 'jardim-vitoria', 'sp-embu-das-artes-jardim-vitoria', true, 82)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79772 -23.65432,-46.80022 -23.65623,-46.80091 -23.65567,-46.80313 -23.65536,-46.80063 -23.6538,-46.80117 -23.65279,-46.80024 -23.65116,-46.80023 -23.65072,-46.79903 -23.65006,-46.7959 -23.65108,-46.79686 -23.65279,-46.79672 -23.65336,-46.79772 -23.65432)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'jardim-vitoria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Maranhão', 'maranhao', 'sp-embu-das-artes-maranhao', true, 83)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8881 -23.62544,-46.88828 -23.6264,-46.88928 -23.6266,-46.89009 -23.62751,-46.89093 -23.62783,-46.89236 -23.62976,-46.89342 -23.63123,-46.89584 -23.63277,-46.89549 -23.62996,-46.89588 -23.6286,-46.89406 -23.62677,-46.89175 -23.62569,-46.88875 -23.62508,-46.8881 -23.62544)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'maranhao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Maria Auxiliadora', 'maria-auxiliadora', 'sp-embu-das-artes-maria-auxiliadora', true, 84)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86035 -23.65608,-46.85755 -23.65452,-46.85678 -23.65452,-46.8585 -23.65919,-46.8585 -23.66085,-46.85906 -23.66128,-46.85927 -23.6616,-46.85936 -23.66123,-46.86237 -23.66166,-46.86238 -23.66017,-46.86312 -23.65929,-46.86345 -23.65764,-46.86035 -23.65608)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'maria-auxiliadora'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Maria Imaculada', 'maria-imaculada', 'sp-embu-das-artes-maria-imaculada', true, 85)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86495 -23.67891,-46.86694 -23.68114,-46.86747 -23.68267,-46.86831 -23.68239,-46.87059 -23.68325,-46.8718 -23.68311,-46.87238 -23.68025,-46.87379 -23.67854,-46.87314 -23.67782,-46.87296 -23.67613,-46.87243 -23.67529,-46.86884 -23.67418,-46.86811 -23.67328,-46.86793 -23.67299,-46.865 -23.67403,-46.86372 -23.67623,-46.86301 -23.67648,-46.86272 -23.67706,-46.86169 -23.6774,-46.86059 -23.67721,-46.86003 -23.67922,-46.86046 -23.6802,-46.86154 -23.68039,-46.86331 -23.6802,-46.8646 -23.67874,-46.86495 -23.67891)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'maria-imaculada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Moinho Real', 'moinho-real', 'sp-embu-das-artes-moinho-real', true, 86)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86679 -23.6265,-46.86927 -23.62359,-46.868 -23.62027,-46.86494 -23.61739,-46.86416 -23.61945,-46.86333 -23.62023,-46.8639 -23.62114,-46.86403 -23.62187,-46.86372 -23.62217,-46.86133 -23.6223,-46.85886 -23.62185,-46.85726 -23.62042,-46.85608 -23.61999,-46.85491 -23.618,-46.85388 -23.61986,-46.85043 -23.61928,-46.84854 -23.6197,-46.85019 -23.62174,-46.85194 -23.62113,-46.85303 -23.62298,-46.85332 -23.62543,-46.85419 -23.62643,-46.85953 -23.6272,-46.86022 -23.62785,-46.86241 -23.62876,-46.8632 -23.62786,-46.86679 -23.6265)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'moinho-real'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Moinho Velho', 'moinho-velho', 'sp-embu-das-artes-moinho-velho', true, 87)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85437 -23.63601,-46.8544 -23.635,-46.85259 -23.63244,-46.85216 -23.63081,-46.85073 -23.63126,-46.8486 -23.63051,-46.84932 -23.62796,-46.8474 -23.62661,-46.8473 -23.62495,-46.84688 -23.62449,-46.84409 -23.62311,-46.84056 -23.62524,-46.83988 -23.62724,-46.83639 -23.62607,-46.83594 -23.62561,-46.83665 -23.62772,-46.83834 -23.62792,-46.83835 -23.62963,-46.83949 -23.6294,-46.84125 -23.63022,-46.84301 -23.63004,-46.8471 -23.63401,-46.84876 -23.63312,-46.84952 -23.63444,-46.85156 -23.63485,-46.85385 -23.63633,-46.85437 -23.63601)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'moinho-velho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Paranapanema', 'paranapanema', 'sp-embu-das-artes-paranapanema', true, 88)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80594 -23.66438,-46.80556 -23.6637,-46.80462 -23.66344,-46.80291 -23.66604,-46.8063 -23.6649,-46.80594 -23.66438)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'paranapanema'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Parque das Chácaras', 'parque-das-chacaras', 'sp-embu-das-artes-parque-das-chacaras', true, 89)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81051 -23.66927,-46.81036 -23.66971,-46.81257 -23.67053,-46.81397 -23.66966,-46.81377 -23.66828,-46.8119 -23.6656,-46.81014 -23.6672,-46.80926 -23.66894,-46.81051 -23.66927)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'parque-das-chacaras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Parque dos Caetes', 'parque-dos-caetes', 'sp-embu-das-artes-parque-dos-caetes', true, 90)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.90288 -23.63036,-46.90132 -23.62978,-46.90027 -23.62796,-46.8968 -23.62882,-46.89588 -23.6286,-46.89558 -23.62908,-46.89564 -23.63217,-46.89606 -23.633,-46.89738 -23.63386,-46.90085 -23.63438,-46.90147 -23.63421,-46.90174 -23.63452,-46.903 -23.63311,-46.90463 -23.63323,-46.90542 -23.63254,-46.90516 -23.63114,-46.90682 -23.63068,-46.90586 -23.63034,-46.90438 -23.63089,-46.90288 -23.63036)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'parque-dos-caetes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Parque Francisco Rizzo', 'parque-francisco-rizzo', 'sp-embu-das-artes-parque-francisco-rizzo', true, 91)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85219 -23.6588,-46.85127 -23.65979,-46.85303 -23.66252,-46.85606 -23.66208,-46.85687 -23.66291,-46.85879 -23.66293,-46.85916 -23.66155,-46.8585 -23.66085,-46.8585 -23.65919,-46.85678 -23.65452,-46.85564 -23.65455,-46.85189 -23.65702,-46.85219 -23.6588)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'parque-francisco-rizzo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Parque Industrial do Pinheirinho', 'parque-industrial-do-pinheirinho', 'sp-embu-das-artes-parque-industrial-do-pinheirinho', true, 92)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85563 -23.6777,-46.85661 -23.67718,-46.85671 -23.67632,-46.85702 -23.67634,-46.85612 -23.67129,-46.85306 -23.6724,-46.85276 -23.67262,-46.85303 -23.673,-46.85051 -23.67405,-46.84898 -23.67628,-46.84929 -23.67827,-46.84991 -23.67631,-46.85042 -23.67666,-46.85048 -23.67744,-46.85188 -23.67685,-46.85551 -23.67709,-46.85563 -23.6777)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'parque-industrial-do-pinheirinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Parque Luiza', 'parque-luiza', 'sp-embu-das-artes-parque-luiza', true, 93)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81812 -23.64642,-46.81466 -23.64688,-46.81321 -23.64654,-46.81456 -23.64772,-46.81624 -23.64714,-46.818 -23.64702,-46.82142 -23.64863,-46.8221 -23.64731,-46.82123 -23.64676,-46.82068 -23.64554,-46.81812 -23.64642)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'parque-luiza'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Parque Pirajussara', 'parque-pirajussara', 'sp-embu-das-artes-parque-pirajussara', true, 94)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81605 -23.65432,-46.81638 -23.65269,-46.81821 -23.65246,-46.81856 -23.65098,-46.81982 -23.65078,-46.82037 -23.64887,-46.82094 -23.64847,-46.81755 -23.64693,-46.81456 -23.64772,-46.81141 -23.64508,-46.80899 -23.64393,-46.80835 -23.64384,-46.80838 -23.6442,-46.80857 -23.64588,-46.80826 -23.64779,-46.80733 -23.64727,-46.80787 -23.64842,-46.8085 -23.64845,-46.80833 -23.64914,-46.81012 -23.65265,-46.81102 -23.65226,-46.81132 -23.65276,-46.81089 -23.65299,-46.8111 -23.65344,-46.81317 -23.65403,-46.81442 -23.65619,-46.81605 -23.65432)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'parque-pirajussara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Parque São Leonardo', 'parque-sao-leonardo', 'sp-embu-das-artes-parque-sao-leonardo', true, 95)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.90076 -23.64479,-46.9011 -23.64522,-46.90214 -23.64541,-46.90313 -23.64471,-46.90409 -23.64526,-46.90526 -23.64537,-46.90713 -23.64504,-46.90757 -23.64624,-46.90823 -23.64657,-46.90996 -23.64611,-46.91095 -23.64632,-46.91171 -23.64526,-46.90973 -23.64424,-46.90867 -23.64241,-46.90856 -23.6415,-46.90783 -23.64134,-46.90773 -23.64217,-46.90605 -23.64261,-46.90492 -23.6419,-46.90339 -23.64294,-46.90337 -23.64213,-46.90246 -23.64171,-46.90146 -23.6429,-46.90055 -23.64278,-46.90015 -23.64334,-46.89886 -23.64186,-46.89775 -23.64164,-46.89773 -23.64572,-46.89713 -23.64676,-46.89942 -23.6476,-46.89881 -23.64599,-46.89912 -23.64551,-46.89975 -23.64559,-46.90104 -23.64646,-46.90076 -23.64479)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'parque-sao-leonardo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Pataxós', 'pataxos', 'sp-embu-das-artes-pataxos', true, 96)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.83 -23.65752,-46.82947 -23.65957,-46.82971 -23.66222,-46.83298 -23.6608,-46.83369 -23.66192,-46.83564 -23.66132,-46.83701 -23.6622,-46.83705 -23.66314,-46.83614 -23.66375,-46.83685 -23.66504,-46.8403 -23.66421,-46.84124 -23.66349,-46.84162 -23.66247,-46.84269 -23.66174,-46.84136 -23.66002,-46.84016 -23.65913,-46.84029 -23.65841,-46.83996 -23.65804,-46.83741 -23.65605,-46.83709 -23.65621,-46.83711 -23.65729,-46.83656 -23.65783,-46.83794 -23.65884,-46.83663 -23.66016,-46.83461 -23.65878,-46.83323 -23.65847,-46.83203 -23.65771,-46.83 -23.65752)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'pataxos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Pedreira', 'pedreira', 'sp-embu-das-artes-pedreira', true, 97)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.89912 -23.64551,-46.89881 -23.64599,-46.89942 -23.6476,-46.89713 -23.64676,-46.89614 -23.64963,-46.89628 -23.65053,-46.89581 -23.6509,-46.89527 -23.65069,-46.89143 -23.65488,-46.8914 -23.6554,-46.89246 -23.65579,-46.8922 -23.65658,-46.89558 -23.65871,-46.89755 -23.6604,-46.89952 -23.65994,-46.90161 -23.65853,-46.90288 -23.65561,-46.90244 -23.65227,-46.90285 -23.64998,-46.90258 -23.64778,-46.89998 -23.64567,-46.89912 -23.64551)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'pedreira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Perove', 'perove', 'sp-embu-das-artes-perove', true, 98)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88909 -23.63192,-46.88822 -23.63217,-46.88959 -23.63418,-46.88588 -23.63646,-46.88466 -23.63805,-46.8847 -23.63968,-46.88742 -23.63833,-46.8902 -23.63815,-46.89756 -23.64158,-46.89737 -23.63818,-46.89814 -23.63652,-46.89949 -23.6354,-46.90174 -23.63452,-46.90147 -23.63421,-46.89961 -23.63426,-46.89711 -23.63376,-46.89342 -23.63123,-46.89087 -23.62778,-46.88989 -23.63075,-46.88909 -23.63192)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'perove'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Pindorama', 'pindorama', 'sp-embu-das-artes-pindorama', true, 99)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8723 -23.66311,-46.86938 -23.66251,-46.86906 -23.66422,-46.8694 -23.66572,-46.86914 -23.66676,-46.86832 -23.66775,-46.86801 -23.67069,-46.86941 -23.67145,-46.86904 -23.67239,-46.86793 -23.67299,-46.86884 -23.67418,-46.87243 -23.67529,-46.87303 -23.67637,-46.87314 -23.67782,-46.87379 -23.67854,-46.87457 -23.67797,-46.87646 -23.67781,-46.87738 -23.6772,-46.87547 -23.67149,-46.8763 -23.66893,-46.87733 -23.66832,-46.8766 -23.66795,-46.87633 -23.66648,-46.87534 -23.66512,-46.8723 -23.66311)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'pindorama'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Ponta Porã', 'ponta-pora', 'sp-embu-das-artes-ponta-pora', true, 100)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87488 -23.62926,-46.87648 -23.62957,-46.87787 -23.6292,-46.87913 -23.62881,-46.87923 -23.62848,-46.87486 -23.62732,-46.87488 -23.62926)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'ponta-pora'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Prado Rangel', 'prado-rangel', 'sp-embu-das-artes-prado-rangel', true, 101)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85265 -23.63826,-46.85292 -23.63676,-46.85391 -23.63659,-46.85385 -23.63633,-46.85156 -23.63485,-46.84952 -23.63444,-46.84876 -23.63312,-46.8471 -23.63401,-46.84391 -23.63072,-46.84284 -23.63006,-46.84405 -23.63195,-46.84423 -23.63292,-46.84372 -23.63384,-46.84481 -23.63472,-46.84574 -23.63477,-46.84631 -23.63498,-46.84713 -23.63652,-46.84689 -23.63679,-46.84765 -23.63736,-46.84686 -23.63864,-46.84802 -23.63823,-46.84901 -23.63899,-46.84934 -23.63853,-46.85029 -23.63849,-46.85287 -23.63973,-46.85274 -23.64026,-46.85334 -23.63956,-46.85265 -23.63826)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'prado-rangel'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Quinhaú', 'quinhau', 'sp-embu-das-artes-quinhau', true, 102)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85322 -23.66249,-46.85556 -23.66845,-46.85592 -23.66829,-46.85569 -23.66761,-46.85885 -23.66656,-46.85922 -23.66607,-46.85995 -23.6661,-46.8609 -23.6651,-46.85953 -23.66417,-46.85879 -23.66293,-46.85687 -23.66291,-46.85606 -23.66208,-46.85322 -23.66249)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'quinhau'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Quinta do morro', 'quinta-do-morro', 'sp-embu-das-artes-quinta-do-morro', true, 103)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8371 -23.67902,-46.84242 -23.68102,-46.8437 -23.68112,-46.84604 -23.6808,-46.84747 -23.67944,-46.84917 -23.6785,-46.84767 -23.67808,-46.84649 -23.67841,-46.8447 -23.67729,-46.84447 -23.67642,-46.84383 -23.67606,-46.84412 -23.67548,-46.84316 -23.67292,-46.8421 -23.67167,-46.84126 -23.67152,-46.83867 -23.67218,-46.83678 -23.67178,-46.83536 -23.67103,-46.83246 -23.67089,-46.83148 -23.67379,-46.82864 -23.67624,-46.832 -23.6777,-46.83289 -23.67852,-46.8371 -23.67902)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'quinta-do-morro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Ressaca', 'ressaca', 'sp-embu-das-artes-ressaca', true, 104)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.9086 -23.66389,-46.91148 -23.66322,-46.91307 -23.66187,-46.91455 -23.66216,-46.91537 -23.66138,-46.91573 -23.66026,-46.91769 -23.65995,-46.91826 -23.65788,-46.91284 -23.65853,-46.91099 -23.65851,-46.91061 -23.65813,-46.91006 -23.65842,-46.90697 -23.65761,-46.90483 -23.6581,-46.90184 -23.65818,-46.90058 -23.65945,-46.89799 -23.66041,-46.89658 -23.65967,-46.89788 -23.66219,-46.89904 -23.66297,-46.89981 -23.66546,-46.90203 -23.665,-46.90263 -23.66576,-46.90381 -23.66461,-46.90714 -23.66457,-46.9086 -23.66389)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'ressaca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Santa Rosa', 'santa-rosa', 'sp-embu-das-artes-santa-rosa', true, 105)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79881 -23.64711,-46.80045 -23.64495,-46.80031 -23.64411,-46.79986 -23.64429,-46.79774 -23.64511,-46.79881 -23.64711)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'santa-rosa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Tingidor', 'tingidor', 'sp-embu-das-artes-tingidor', true, 106)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85189 -23.65702,-46.85615 -23.65443,-46.85454 -23.65346,-46.85407 -23.65392,-46.85373 -23.65367,-46.85243 -23.65166,-46.85016 -23.65038,-46.85021 -23.64989,-46.84952 -23.64951,-46.84981 -23.64898,-46.84952 -23.64849,-46.84769 -23.64853,-46.8469 -23.64859,-46.84555 -23.64757,-46.84336 -23.64814,-46.84744 -23.65179,-46.85027 -23.65667,-46.85127 -23.65979,-46.85219 -23.6588,-46.85189 -23.65702)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'tingidor'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Vale do Sol', 'vale-do-sol', 'sp-embu-das-artes-vale-do-sol', true, 107)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87069 -23.64322,-46.87118 -23.64278,-46.87126 -23.64207,-46.87222 -23.64141,-46.87094 -23.64042,-46.87019 -23.63901,-46.87095 -23.63777,-46.87007 -23.63746,-46.86869 -23.63782,-46.86773 -23.63728,-46.86719 -23.63791,-46.86665 -23.63796,-46.8655 -23.63951,-46.86053 -23.64125,-46.8585 -23.64384,-46.8584 -23.64467,-46.85889 -23.64532,-46.86064 -23.64513,-46.86121 -23.648,-46.86072 -23.64825,-46.86075 -23.6489,-46.86756 -23.64799,-46.87062 -23.64577,-46.87272 -23.64473,-46.87217 -23.64365,-46.87069 -23.64322)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'vale-do-sol'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Vila Bonfim', 'vila-bonfim', 'sp-embu-das-artes-vila-bonfim', true, 108)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.84676 -23.6427,-46.84693 -23.6431,-46.84836 -23.64305,-46.84788 -23.64145,-46.84815 -23.64127,-46.84797 -23.64013,-46.84726 -23.63981,-46.84746 -23.64017,-46.8471 -23.64024,-46.84621 -23.63944,-46.8458 -23.64048,-46.8449 -23.64049,-46.84556 -23.63869,-46.846 -23.63848,-46.84655 -23.63724,-46.84465 -23.63767,-46.84369 -23.63732,-46.84234 -23.63754,-46.84087 -23.63853,-46.83986 -23.64071,-46.84205 -23.64141,-46.84537 -23.64327,-46.84676 -23.6427)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'vila-bonfim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Vila Isis Cristina', 'vila-isis-cristina', 'sp-embu-das-artes-vila-isis-cristina', true, 109)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81982 -23.65078,-46.81856 -23.65098,-46.81825 -23.65242,-46.82006 -23.65306,-46.82054 -23.65259,-46.82146 -23.6556,-46.82275 -23.65532,-46.82304 -23.65615,-46.82391 -23.6567,-46.82336 -23.65826,-46.82421 -23.65847,-46.82573 -23.65558,-46.82638 -23.65494,-46.82664 -23.65516,-46.82811 -23.65303,-46.83007 -23.64804,-46.82763 -23.6479,-46.82304 -23.64891,-46.82094 -23.64847,-46.82037 -23.64887,-46.81982 -23.65078)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'vila-isis-cristina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Vila Olinda', 'vila-olinda', 'sp-embu-das-artes-vila-olinda', true, 110)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80065 -23.64756,-46.80453 -23.64767,-46.8069 -23.64669,-46.80669 -23.6461,-46.8019 -23.64372,-46.80031 -23.64411,-46.80045 -23.64495,-46.7991 -23.64697,-46.80065 -23.64756)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'vila-olinda'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Vila Perequê', 'vila-pereque', 'sp-embu-das-artes-vila-pereque', true, 111)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8102 -23.64354,-46.80936 -23.64319,-46.80835 -23.64384,-46.81141 -23.64508,-46.81237 -23.64441,-46.81359 -23.64383,-46.81384 -23.64259,-46.81178 -23.6426,-46.8112 -23.64217,-46.81013 -23.64274,-46.81057 -23.64311,-46.8102 -23.64354)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'vila-pereque'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Vila Real', 'vila-real', 'sp-embu-das-artes-vila-real', true, 112)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8507 -23.63108,-46.85216 -23.63081,-46.85259 -23.63244,-46.8544 -23.635,-46.85437 -23.63601,-46.85385 -23.63633,-46.85401 -23.63704,-46.85532 -23.63762,-46.85773 -23.64088,-46.8592 -23.64179,-46.85709 -23.64351,-46.85754 -23.64376,-46.85529 -23.64522,-46.85516 -23.64606,-46.85706 -23.64605,-46.85918 -23.64539,-46.85846 -23.64484,-46.8585 -23.64384,-46.85948 -23.64297,-46.86192 -23.63942,-46.86181 -23.63878,-46.86256 -23.63826,-46.86307 -23.63654,-46.86383 -23.63546,-46.8639 -23.63389,-46.86309 -23.6317,-46.86323 -23.63001,-46.86241 -23.62876,-46.86022 -23.62785,-46.85953 -23.6272,-46.85419 -23.62643,-46.85332 -23.62543,-46.85303 -23.62298,-46.85194 -23.62113,-46.85019 -23.62174,-46.85016 -23.62224,-46.84788 -23.6226,-46.8469 -23.62234,-46.84611 -23.6241,-46.84719 -23.62466,-46.8474 -23.62661,-46.84932 -23.62796,-46.8486 -23.63051,-46.8507 -23.63108)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'vila-real'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Vila Regina', 'vila-regina', 'sp-embu-das-artes-vila-regina', true, 113)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80188 -23.65162,-46.804 -23.64875,-46.80304 -23.64777,-46.79914 -23.64705,-46.79773 -23.64799,-46.79875 -23.64791,-46.79998 -23.649,-46.79963 -23.64925,-46.8006 -23.65047,-46.80006 -23.65092,-46.80117 -23.65279,-46.80188 -23.65162)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'vila-regina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Embu das Artes', 'embu-das-artes', 'Votorantim', 'votorantim', 'sp-embu-das-artes-votorantim', true, 114)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'embu-das-artes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88401 -23.64522,-46.88335 -23.64735,-46.88135 -23.64866,-46.88089 -23.64813,-46.88044 -23.64833,-46.88016 -23.64935,-46.8785 -23.64987,-46.87793 -23.65049,-46.87836 -23.65028,-46.87948 -23.65064,-46.87994 -23.65236,-46.88097 -23.65312,-46.88214 -23.65198,-46.88332 -23.65176,-46.88377 -23.65121,-46.88439 -23.65248,-46.886 -23.65222,-46.88919 -23.65527,-46.88936 -23.65561,-46.88934 -23.65509,-46.89049 -23.6547,-46.89191 -23.65298,-46.89279 -23.65258,-46.89284 -23.65303,-46.89489 -23.65131,-46.89527 -23.65069,-46.89401 -23.65048,-46.89324 -23.64967,-46.89331 -23.64909,-46.89412 -23.64878,-46.89419 -23.64829,-46.89277 -23.64689,-46.89137 -23.64725,-46.89056 -23.64811,-46.88984 -23.64815,-46.88891 -23.64709,-46.88638 -23.64669,-46.88588 -23.64548,-46.88401 -23.64522)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'embu-das-artes' AND n.slug = 'votorantim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Guaratinguetá (3518404) — 39 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'guaratingueta', 'Guaratinguetá', '/maps/sp-guaratingueta.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Aeronáutica', 'aeronautica', 'sp-guaratingueta-aeronautica', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.22423 -22.79258,-45.22807 -22.79384,-45.23132 -22.79371,-45.23302 -22.79342,-45.23376 -22.79274,-45.23686 -22.79189,-45.24068 -22.79138,-45.24096 -22.79211,-45.24313 -22.79205,-45.2471 -22.78982,-45.24942 -22.78931,-45.24924 -22.78837,-45.24685 -22.78846,-45.24553 -22.78892,-45.24467 -22.78332,-45.24482 -22.78221,-45.24438 -22.7813,-45.24545 -22.77951,-45.246 -22.77742,-45.2477 -22.77573,-45.24862 -22.77411,-45.24781 -22.7745,-45.24461 -22.77446,-45.24211 -22.77376,-45.22582 -22.75634,-45.22528 -22.75668,-45.22517 -22.75727,-45.22611 -22.75927,-45.22535 -22.75983,-45.2238 -22.75989,-45.22416 -22.76135,-45.2252 -22.76211,-45.22404 -22.76205,-45.22398 -22.76291,-45.22353 -22.76315,-45.22402 -22.76343,-45.22397 -22.76409,-45.22277 -22.76478,-45.2222 -22.76641,-45.22134 -22.76615,-45.22104 -22.7693,-45.22059 -22.76922,-45.22039 -22.7697,-45.22028 -22.76896,-45.21972 -22.76866,-45.22041 -22.76831,-45.22063 -22.76766,-45.21987 -22.76705,-45.22068 -22.76663,-45.2201 -22.76663,-45.21955 -22.76576,-45.21936 -22.76668,-45.21833 -22.76709,-45.21662 -22.76993,-45.21743 -22.77259,-45.21663 -22.77259,-45.21667 -22.7731,-45.2162 -22.773,-45.21624 -22.77383,-45.2159 -22.77399,-45.2157 -22.77503,-45.21521 -22.77479,-45.21499 -22.77506,-45.2159 -22.77558,-45.21501 -22.77539,-45.21492 -22.77567,-45.21609 -22.7762,-45.21455 -22.77616,-45.21526 -22.77723,-45.21472 -22.77729,-45.21377 -22.7786,-45.21454 -22.77971,-45.2132 -22.77991,-45.21337 -22.78048,-45.21271 -22.78105,-45.21307 -22.78129,-45.21252 -22.78112,-45.21246 -22.7814,-45.21348 -22.7821,-45.21265 -22.78225,-45.21325 -22.78283,-45.21335 -22.78394,-45.21309 -22.78667,-45.21335 -22.78706,-45.21291 -22.78928,-45.21322 -22.79027,-45.21278 -22.79074,-45.21348 -22.79249,-45.21184 -22.79544,-45.21047 -22.797,-45.21085 -22.79804,-45.21062 -22.79855,-45.20968 -22.79874,-45.20954 -22.79922,-45.21229 -22.79937,-45.21377 -22.8,-45.21504 -22.79972,-45.21596 -22.79665,-45.22015 -22.79631,-45.21967 -22.79343,-45.22004 -22.79309,-45.22261 -22.79342,-45.22377 -22.7931,-45.22423 -22.79258)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'aeronautica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Aeroporto', 'aeroporto', 'sp-guaratingueta-aeroporto', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.20729 -22.79904,-45.20831 -22.79938,-45.21046 -22.79874,-45.21085 -22.79804,-45.21047 -22.797,-45.21184 -22.79544,-45.21343 -22.79264,-45.21276 -22.79044,-45.21322 -22.79027,-45.21291 -22.78928,-45.21335 -22.78706,-45.21309 -22.78667,-45.21335 -22.78394,-45.20699 -22.78443,-45.20693 -22.78172,-45.20297 -22.78174,-45.20296 -22.78204,-45.20051 -22.78216,-45.20082 -22.7854,-45.20295 -22.79465,-45.20246 -22.79598,-45.20256 -22.79874,-45.20501 -22.80111,-45.20729 -22.79904)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'aeroporto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Alto Jardim do Vale', 'alto-jardim-do-vale', 'sp-guaratingueta-alto-jardim-do-vale', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.19097 -22.77435,-45.19396 -22.77371,-45.19404 -22.76797,-45.18494 -22.77199,-45.18647 -22.77592,-45.18691 -22.7758,-45.18748 -22.77717,-45.187 -22.78353,-45.19054 -22.78372,-45.19083 -22.77953,-45.19044 -22.77949,-45.19097 -22.77435)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'alto-jardim-do-vale'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Alto Pedregulho', 'alto-pedregulho', 'sp-guaratingueta-alto-pedregulho', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.19799 -22.8034,-45.20251 -22.79896,-45.20259 -22.79628,-45.20197 -22.79496,-45.20029 -22.79659,-45.19779 -22.79435,-45.19691 -22.79518,-45.19821 -22.79634,-45.19788 -22.79667,-45.19601 -22.79807,-45.19489 -22.79704,-45.19439 -22.80113,-45.19464 -22.80213,-45.19676 -22.80429,-45.19799 -22.8034)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'alto-pedregulho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Beira Rio', 'beira-rio', 'sp-guaratingueta-beira-rio', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.1845 -22.79722,-45.18633 -22.79695,-45.18625 -22.79008,-45.18277 -22.78987,-45.18261 -22.79032,-45.18237 -22.79001,-45.1801 -22.78975,-45.17966 -22.78962,-45.17973 -22.79011,-45.17909 -22.79032,-45.1796 -22.79703,-45.18238 -22.79743,-45.18263 -22.79703,-45.1845 -22.79722)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'beira-rio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Bela Vista', 'bela-vista', 'sp-guaratingueta-bela-vista', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.19779 -22.79435,-45.20029 -22.79659,-45.20197 -22.79496,-45.20246 -22.79598,-45.20295 -22.79465,-45.20136 -22.78779,-45.19541 -22.78775,-45.19545 -22.78745,-45.19499 -22.78733,-45.19278 -22.78771,-45.19206 -22.78883,-45.19255 -22.78955,-45.19249 -22.79085,-45.1914 -22.79264,-45.19139 -22.79354,-45.19262 -22.7949,-45.19333 -22.79517,-45.19447 -22.79478,-45.19481 -22.7952,-45.19489 -22.79704,-45.19601 -22.79807,-45.19821 -22.79634,-45.19691 -22.79518,-45.19779 -22.79435)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'bela-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Campo do Galvão', 'campo-do-galvao', 'sp-guaratingueta-campo-do-galvao', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.20088 -22.80803,-45.19877 -22.808,-45.19509 -22.81122,-45.19628 -22.81296,-45.19552 -22.81507,-45.20372 -22.82086,-45.21056 -22.82688,-45.21432 -22.82903,-45.21331 -22.82494,-45.21367 -22.82303,-45.21138 -22.81635,-45.21091 -22.81367,-45.21178 -22.81126,-45.21367 -22.80986,-45.2121 -22.80922,-45.20088 -22.80803)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'campo-do-galvao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Centro Histórico', 'centro-historico', 'sp-guaratingueta-centro-historico', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.18844 -22.81573,-45.18918 -22.81823,-45.18819 -22.82011,-45.18892 -22.82066,-45.18882 -22.82123,-45.19127 -22.82286,-45.19373 -22.82305,-45.19887 -22.82132,-45.19883 -22.82039,-45.19993 -22.81818,-45.19552 -22.81507,-45.19628 -22.81296,-45.19509 -22.81122,-45.19423 -22.81175,-45.19113 -22.81245,-45.18794 -22.81257,-45.18844 -22.81573)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'centro-historico'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Clube dos 500', 'clube-dos-500', 'sp-guaratingueta-clube-dos-500', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.15363 -22.78562,-45.1357 -22.7729,-45.13553 -22.77444,-45.13472 -22.77582,-45.1509 -22.78783,-45.14905 -22.78969,-45.14802 -22.78942,-45.14581 -22.79085,-45.14584 -22.79247,-45.14635 -22.79243,-45.14652 -22.79334,-45.14634 -22.79391,-45.14813 -22.79501,-45.15016 -22.79501,-45.15181 -22.79569,-45.15483 -22.79512,-45.15544 -22.79541,-45.15639 -22.79713,-45.15483 -22.79751,-45.1524 -22.79893,-45.15137 -22.80038,-45.15078 -22.8006,-45.15029 -22.80259,-45.15071 -22.80384,-45.15041 -22.80492,-45.15092 -22.80517,-45.15119 -22.80621,-45.15565 -22.80904,-45.16338 -22.79888,-45.1649 -22.80008,-45.16784 -22.8006,-45.16982 -22.80195,-45.17024 -22.80179,-45.16487 -22.79376,-45.15363 -22.78562)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'clube-dos-500'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Cohab', 'cohab', 'sp-guaratingueta-cohab', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.18137 -22.80387,-45.18234 -22.8044,-45.18159 -22.8019,-45.18378 -22.80066,-45.1849 -22.80048,-45.18513 -22.79867,-45.18644 -22.79745,-45.18537 -22.79723,-45.18263 -22.79703,-45.18238 -22.79743,-45.1796 -22.79703,-45.17749 -22.8052,-45.17884 -22.80517,-45.18137 -22.80387)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'cohab'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Engenheiro Neiva', 'engenheiro-neiva', 'sp-guaratingueta-engenheiro-neiva', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.16274 -22.7784,-45.16591 -22.78637,-45.16836 -22.78554,-45.16937 -22.78791,-45.17073 -22.7873,-45.17166 -22.7874,-45.17191 -22.78884,-45.17162 -22.79063,-45.17315 -22.79099,-45.17729 -22.79081,-45.17909 -22.79032,-45.17379 -22.78322,-45.17391 -22.78252,-45.17772 -22.778,-45.17902 -22.77589,-45.17959 -22.7738,-45.17975 -22.77085,-45.17914 -22.76879,-45.17808 -22.76703,-45.17794 -22.76364,-45.17755 -22.76283,-45.17446 -22.76134,-45.17035 -22.75973,-45.16233 -22.76134,-45.16004 -22.76057,-45.15825 -22.75934,-45.15794 -22.75874,-45.15659 -22.75968,-45.15795 -22.76142,-45.15787 -22.76221,-45.15652 -22.76334,-45.15465 -22.76604,-45.15748 -22.76785,-45.15919 -22.77029,-45.16274 -22.7784)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'engenheiro-neiva'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Figueira', 'figueira', 'sp-guaratingueta-figueira', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.20585 -22.82273,-45.19993 -22.81818,-45.19883 -22.82039,-45.19887 -22.82132,-45.202 -22.82247,-45.20489 -22.82656,-45.21059 -22.82921,-45.21016 -22.83026,-45.21196 -22.83105,-45.21417 -22.82916,-45.2095 -22.8261,-45.20585 -22.82273)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'figueira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Jardim do Vale', 'jardim-do-vale', 'sp-guaratingueta-jardim-do-vale', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.18213 -22.77293,-45.17959 -22.7738,-45.17902 -22.77589,-45.17772 -22.778,-45.17434 -22.78208,-45.17525 -22.78281,-45.1821 -22.78321,-45.18686 -22.78379,-45.18752 -22.77925,-45.18736 -22.7767,-45.18685 -22.77574,-45.18647 -22.77592,-45.18494 -22.77199,-45.18213 -22.77293)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'jardim-do-vale'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Jardim Esperança', 'jardim-esperanca', 'sp-guaratingueta-jardim-esperanca', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.17966 -22.78962,-45.18243 -22.78991,-45.18133 -22.78341,-45.1808 -22.78312,-45.17525 -22.78281,-45.17434 -22.78208,-45.17379 -22.78322,-45.17909 -22.79032,-45.17973 -22.79011,-45.17966 -22.78962)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'jardim-esperanca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;
COMMIT;
