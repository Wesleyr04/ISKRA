-- =============================================================================
-- ISKRA v4.4 — Bairros IBGE CD2022 (SP) · Lote 05
-- Pré-requisito: migration 202612200004_iskra_v4_territory_boundaries_uniqueness.sql
-- Idempotente (ON CONFLICT) · PostGIS qualificado em `extensions` · EPSG:4326
-- =============================================================================

BEGIN;
INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Satélite', 'satelite', 'sp-itanhaem-satelite', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.77758 -24.17356,-46.77547 -24.17262,-46.76912 -24.17721,-46.77368 -24.17969,-46.77993 -24.17465,-46.77758 -24.17356)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'satelite'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Savoy', 'savoy', 'sp-itanhaem-savoy', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.77541 -24.16507,-46.76915 -24.16958,-46.77474 -24.17229,-46.77715 -24.16996,-46.78343 -24.16413,-46.78208 -24.16027,-46.77541 -24.16507)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'savoy'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Suarão', 'suarao', 'sp-itanhaem-suarao', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.75276 -24.16107,-46.74892 -24.15912,-46.74556 -24.16451,-46.75612 -24.17022,-46.75707 -24.16853,-46.7589 -24.16565,-46.7601 -24.16487,-46.75276 -24.16107)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'suarao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Tropical', 'tropical', 'sp-itanhaem-tropical', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78538 -24.15648,-46.7939 -24.15005,-46.79392 -24.14973,-46.79217 -24.15005,-46.7905 -24.14962,-46.78871 -24.14765,-46.78615 -24.14587,-46.78631 -24.1441,-46.78517 -24.14329,-46.7792 -24.14247,-46.77894 -24.14231,-46.77652 -24.14409,-46.78319 -24.16346,-46.78511 -24.16201,-46.78538 -24.15648)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'tropical'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Tupy', 'tupy', 'sp-itanhaem-tupy', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.83996 -24.21569,-46.84874 -24.22099,-46.86287 -24.21072,-46.85154 -24.20391,-46.84289 -24.21017,-46.84346 -24.21046,-46.84318 -24.21078,-46.838 -24.21455,-46.83996 -24.21569)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'tupy'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Umuarama', 'umuarama', 'sp-itanhaem-umuarama', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.82102 -24.18032,-46.82374 -24.17971,-46.82825 -24.17656,-46.8311 -24.1799,-46.83816 -24.1748,-46.83703 -24.17464,-46.8366 -24.17323,-46.83527 -24.17228,-46.83493 -24.17147,-46.83362 -24.17167,-46.83304 -24.17219,-46.83 -24.17114,-46.82582 -24.17066,-46.82539 -24.16961,-46.82581 -24.16887,-46.82532 -24.16815,-46.82586 -24.16735,-46.82298 -24.16681,-46.82227 -24.16558,-46.82279 -24.16503,-46.82272 -24.16425,-46.82214 -24.1638,-46.82121 -24.16418,-46.81926 -24.16317,-46.81839 -24.16342,-46.8188 -24.15906,-46.81796 -24.15756,-46.81811 -24.15715,-46.81616 -24.15539,-46.81498 -24.15475,-46.81394 -24.15503,-46.81347 -24.15657,-46.81172 -24.15791,-46.811 -24.15716,-46.81122 -24.15675,-46.81074 -24.15613,-46.80892 -24.15637,-46.80823 -24.15766,-46.80662 -24.15876,-46.80494 -24.15919,-46.80528 -24.16105,-46.80464 -24.16679,-46.80341 -24.16937,-46.80078 -24.17263,-46.80345 -24.17181,-46.80658 -24.17232,-46.80739 -24.1729,-46.80964 -24.17609,-46.81136 -24.17662,-46.81339 -24.17625,-46.81557 -24.17825,-46.81535 -24.1788,-46.81735 -24.17974,-46.81878 -24.18101,-46.82102 -24.18032)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'umuarama'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Verde Mar', 'verde-mar', 'sp-itanhaem-verde-mar', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.73581 -24.14056,-46.73499 -24.13999,-46.73308 -24.14106,-46.72517 -24.1468,-46.73501 -24.15191,-46.74751 -24.1433,-46.74737 -24.14311,-46.74944 -24.14153,-46.74697 -24.14157,-46.7448 -24.14076,-46.74292 -24.1407,-46.74084 -24.14152,-46.73693 -24.14102,-46.73581 -24.14056)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'verde-mar'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Vila São Paulo', 'vila-sao-paulo', 'sp-itanhaem-vila-sao-paulo', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78169 -24.17544,-46.77993 -24.17465,-46.77736 -24.17656,-46.78519 -24.18078,-46.7877 -24.18209,-46.78514 -24.17722,-46.78169 -24.17544)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'vila-sao-paulo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Itapira (3522604) — 28 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'itapira', 'Itapira', '/maps/sp-itapira.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Bela Vista', 'bela-vista', 'sp-itapira-bela-vista', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.83233 -22.43059,-46.83166 -22.43135,-46.83204 -22.43162,-46.83203 -22.4345,-46.83471 -22.4332,-46.83509 -22.43205,-46.83618 -22.42913,-46.83479 -22.43047,-46.83233 -22.43059)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'bela-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Boa Vista', 'boa-vista', 'sp-itapira-boa-vista', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.82738 -22.44071,-46.8313 -22.44423,-46.83278 -22.44298,-46.83261 -22.44114,-46.83247 -22.43943,-46.83166 -22.43931,-46.83182 -22.43863,-46.83064 -22.43851,-46.82967 -22.43845,-46.82738 -22.44071)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'boa-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Centro', 'centro', 'sp-itapira-centro', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.82403 -22.4347,-46.82273 -22.43322,-46.81892 -22.43671,-46.82114 -22.43869,-46.82056 -22.43948,-46.82085 -22.44095,-46.82024 -22.44223,-46.82044 -22.44252,-46.82524 -22.43809,-46.82404 -22.437,-46.82452 -22.4365,-46.82403 -22.4347)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Cubatão', 'cubatao', 'sp-itapira-cubatao', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81781 -22.44445,-46.81854 -22.44418,-46.81842 -22.44117,-46.81935 -22.43927,-46.81918 -22.43834,-46.81989 -22.43758,-46.81892 -22.43671,-46.82324 -22.43276,-46.82304 -22.43255,-46.82108 -22.43179,-46.82019 -22.43435,-46.81774 -22.43646,-46.81842 -22.43722,-46.81813 -22.43751,-46.81735 -22.43826,-46.81481 -22.4363,-46.81346 -22.43428,-46.81321 -22.43435,-46.81242 -22.43524,-46.81158 -22.43808,-46.81268 -22.43825,-46.81244 -22.4393,-46.81197 -22.43924,-46.81172 -22.44019,-46.80935 -22.44016,-46.80949 -22.44166,-46.80835 -22.44295,-46.81347 -22.44541,-46.81781 -22.44445)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'cubatao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Jardim Bonfim', 'jardim-bonfim', 'sp-itapira-jardim-bonfim', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81198 -22.42877,-46.8108 -22.42697,-46.809 -22.42543,-46.80797 -22.42633,-46.80866 -22.42687,-46.80858 -22.42762,-46.80913 -22.42781,-46.80656 -22.43165,-46.80793 -22.43204,-46.80926 -22.43259,-46.81242 -22.43524,-46.81349 -22.43418,-46.81329 -22.43211,-46.81198 -22.42877)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'jardim-bonfim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Jardim Ivete', 'jardim-ivete', 'sp-itapira-jardim-ivete', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8188 -22.42682,-46.81772 -22.42611,-46.81552 -22.43018,-46.81997 -22.43414,-46.82019 -22.43435,-46.8222 -22.42944,-46.8188 -22.42682)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'jardim-ivete'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Jardim Magali', 'jardim-magali', 'sp-itapira-jardim-magali', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81599 -22.4306,-46.81552 -22.43018,-46.81346 -22.43428,-46.81481 -22.4363,-46.81735 -22.43826,-46.81842 -22.43722,-46.81774 -22.43652,-46.82019 -22.43435,-46.81599 -22.4306)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'jardim-magali'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Jardim Rachel', 'jardim-rachel', 'sp-itapira-jardim-rachel', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80695 -22.43172,-46.80101 -22.42754,-46.80102 -22.4178,-46.80075 -22.41787,-46.7936 -22.42437,-46.79527 -22.4257,-46.79785 -22.42674,-46.79915 -22.42795,-46.79981 -22.42952,-46.79915 -22.43345,-46.80051 -22.43441,-46.80196 -22.43473,-46.80334 -22.43418,-46.80404 -22.43533,-46.80865 -22.43669,-46.8085 -22.43721,-46.8096 -22.43768,-46.80957 -22.43797,-46.81158 -22.43808,-46.81246 -22.43527,-46.80926 -22.43259,-46.80695 -22.43172)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'jardim-rachel'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Macucos', 'macucos', 'sp-itapira-macucos', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81559 -22.45673,-46.81868 -22.4551,-46.81801 -22.45354,-46.81722 -22.45296,-46.81582 -22.45323,-46.81432 -22.45189,-46.81367 -22.45063,-46.81213 -22.44994,-46.81065 -22.45198,-46.81045 -22.45398,-46.81057 -22.45493,-46.81106 -22.45548,-46.80946 -22.45621,-46.8106 -22.4587,-46.81136 -22.46168,-46.81066 -22.46512,-46.81313 -22.46538,-46.81403 -22.46338,-46.81511 -22.46327,-46.81602 -22.45712,-46.81559 -22.45673)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'macucos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Macumbé', 'macumbe', 'sp-itapira-macumbe', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79868 -22.43772,-46.80055 -22.44225,-46.80144 -22.4423,-46.8016 -22.44175,-46.80302 -22.4413,-46.80473 -22.44017,-46.80501 -22.44037,-46.80512 -22.44002,-46.80571 -22.44008,-46.80681 -22.44117,-46.80712 -22.44067,-46.80805 -22.43915,-46.80643 -22.43777,-46.80401 -22.43665,-46.80421 -22.43618,-46.80716 -22.43777,-46.80957 -22.43797,-46.8096 -22.43768,-46.8085 -22.43721,-46.80865 -22.43669,-46.80404 -22.43533,-46.80334 -22.43418,-46.80196 -22.43473,-46.80051 -22.43441,-46.79915 -22.43345,-46.79958 -22.43151,-46.79879 -22.43173,-46.79859 -22.43058,-46.79608 -22.4317,-46.79602 -22.43343,-46.79603 -22.4338,-46.79739 -22.43454,-46.7964 -22.43576,-46.79868 -22.43772)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'macumbe'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Nova Itapira', 'nova-itapira', 'sp-itapira-nova-itapira', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.83745 -22.4359,-46.83885 -22.43216,-46.83667 -22.43232,-46.83365 -22.43378,-46.83205 -22.4345,-46.83233 -22.43484,-46.83215 -22.43667,-46.83663 -22.43774,-46.83745 -22.4359)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'nova-itapira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Pinheiros', 'pinheiros', 'sp-itapira-pinheiros', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.82277 -22.44885,-46.81743 -22.45335,-46.81834 -22.45391,-46.81868 -22.4551,-46.82315 -22.45364,-46.82479 -22.45262,-46.82606 -22.44967,-46.82508 -22.44783,-46.82277 -22.44885)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'pinheiros'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Pires', 'pires', 'sp-itapira-pires', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.84312 -22.42638,-46.8447 -22.42302,-46.84159 -22.41869,-46.83878 -22.41804,-46.83889 -22.42087,-46.83689 -22.42548,-46.83563 -22.43069,-46.83471 -22.4332,-46.83691 -22.43225,-46.84105 -22.4317,-46.84406 -22.43011,-46.84442 -22.42869,-46.84312 -22.42638)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'pires'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Prados', 'prados', 'sp-itapira-prados', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81586 -22.44672,-46.81919 -22.44519,-46.81911 -22.44315,-46.82024 -22.44223,-46.82092 -22.44109,-46.82053 -22.43979,-46.82114 -22.43869,-46.81989 -22.43758,-46.81918 -22.43834,-46.81935 -22.43927,-46.81842 -22.44117,-46.81854 -22.44418,-46.81347 -22.44541,-46.81197 -22.44478,-46.80713 -22.4426,-46.80841 -22.44463,-46.81137 -22.44727,-46.81188 -22.44972,-46.81367 -22.45063,-46.81432 -22.45189,-46.81628 -22.45337,-46.81727 -22.45285,-46.81719 -22.45194,-46.81605 -22.45072,-46.81729 -22.44828,-46.81586 -22.44672)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'prados'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Salgados', 'salgados', 'sp-itapira-salgados', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.84581 -22.44195,-46.84628 -22.4411,-46.8413 -22.43829,-46.83993 -22.43683,-46.84068 -22.4357,-46.83889 -22.43434,-46.83807 -22.43415,-46.83663 -22.43774,-46.83298 -22.43672,-46.8317 -22.43889,-46.83166 -22.43931,-46.83247 -22.43943,-46.83284 -22.44254,-46.83377 -22.44382,-46.83569 -22.44355,-46.83801 -22.44307,-46.83875 -22.4438,-46.83953 -22.44527,-46.84029 -22.45032,-46.84295 -22.45171,-46.84746 -22.45034,-46.84633 -22.44611,-46.84473 -22.44452,-46.84581 -22.44195)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'salgados'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Santa Bárbara', 'santa-barbara', 'sp-itapira-santa-barbara', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.84999 -22.45089,-46.84682 -22.45039,-46.84269 -22.45171,-46.84029 -22.45032,-46.83953 -22.44527,-46.83801 -22.44307,-46.83377 -22.44382,-46.83284 -22.44254,-46.83268 -22.44312,-46.8313 -22.44423,-46.83245 -22.44596,-46.83269 -22.44766,-46.83495 -22.44816,-46.83902 -22.45063,-46.84235 -22.45437,-46.8452 -22.45482,-46.84579 -22.45594,-46.84571 -22.45727,-46.84703 -22.45756,-46.84705 -22.45525,-46.84753 -22.45509,-46.84753 -22.45445,-46.84911 -22.4544,-46.84931 -22.45167,-46.84999 -22.45089)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'santa-barbara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Santa Cruz', 'santa-cruz', 'sp-itapira-santa-cruz', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.82967 -22.43845,-46.83182 -22.43863,-46.83298 -22.43672,-46.83215 -22.43667,-46.83204 -22.43162,-46.83177 -22.43142,-46.8311 -22.43254,-46.82974 -22.43232,-46.82565 -22.43267,-46.82501 -22.43355,-46.82543 -22.43487,-46.82409 -22.43471,-46.82452 -22.4365,-46.82404 -22.437,-46.82524 -22.43809,-46.82476 -22.43836,-46.82738 -22.44071,-46.82967 -22.43845)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'santa-cruz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Santa Fé', 'santa-fe', 'sp-itapira-santa-fe', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.83885 -22.43216,-46.83807 -22.43415,-46.83889 -22.43434,-46.84068 -22.4357,-46.83993 -22.43683,-46.8413 -22.43829,-46.84637 -22.44113,-46.84641 -22.4386,-46.84514 -22.43792,-46.84441 -22.43764,-46.84414 -22.43701,-46.84516 -22.43559,-46.84485 -22.43396,-46.8433 -22.43198,-46.84421 -22.43001,-46.84164 -22.4315,-46.83885 -22.43216)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'santa-fe'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Santa Terezinha', 'santa-terezinha', 'sp-itapira-santa-terezinha', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80473 -22.45942,-46.8107 -22.45907,-46.80946 -22.45621,-46.81106 -22.45548,-46.81057 -22.45493,-46.8105 -22.45258,-46.81129 -22.45075,-46.81213 -22.44994,-46.8116 -22.44926,-46.81159 -22.44762,-46.80792 -22.44408,-46.8069 -22.44208,-46.80703 -22.44121,-46.80557 -22.44002,-46.8016 -22.44175,-46.80144 -22.4423,-46.80111 -22.44205,-46.79975 -22.44248,-46.79898 -22.44317,-46.79822 -22.44316,-46.79825 -22.44459,-46.79812 -22.44514,-46.79775 -22.44492,-46.7953 -22.44716,-46.79462 -22.44747,-46.79398 -22.44724,-46.79329 -22.44995,-46.794 -22.45127,-46.79517 -22.45161,-46.7955 -22.45388,-46.79634 -22.45414,-46.7975 -22.45553,-46.79777 -22.45673,-46.79651 -22.45738,-46.79714 -22.45827,-46.79708 -22.45998,-46.80473 -22.45942)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'santa-terezinha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Santo Antônio', 'santo-antonio', 'sp-itapira-santo-antonio', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.82642 -22.44159,-46.82738 -22.44071,-46.82476 -22.43836,-46.82248 -22.44056,-46.82309 -22.44111,-46.82421 -22.44493,-46.82473 -22.44454,-46.82631 -22.44452,-46.82693 -22.44412,-46.82688 -22.44314,-46.82564 -22.44234,-46.82642 -22.44159)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'santo-antonio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'São Benedito', 'sao-benedito', 'sp-itapira-sao-benedito', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.82565 -22.43267,-46.8283 -22.43257,-46.82832 -22.43115,-46.8273 -22.43122,-46.82667 -22.42674,-46.82748 -22.42261,-46.82308 -22.42819,-46.82108 -22.43179,-46.82304 -22.43255,-46.82324 -22.43276,-46.82273 -22.43322,-46.82414 -22.43473,-46.82543 -22.43487,-46.82501 -22.43355,-46.82565 -22.43267)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'sao-benedito'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'São Vicente', 'sao-vicente', 'sp-itapira-sao-vicente', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.82706 -22.44385,-46.82654 -22.44445,-46.82501 -22.44449,-46.82421 -22.44493,-46.82507 -22.4478,-46.82606 -22.44967,-46.82506 -22.45224,-46.82364 -22.45345,-46.8242 -22.45402,-46.82534 -22.45305,-46.82603 -22.45164,-46.8272 -22.45103,-46.82877 -22.44896,-46.83025 -22.44839,-46.83271 -22.44851,-46.83233 -22.44569,-46.83089 -22.44375,-46.82738 -22.44071,-46.82564 -22.44234,-46.82667 -22.44292,-46.82706 -22.44385)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'sao-vicente'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Vila Bazani', 'vila-bazani', 'sp-itapira-vila-bazani', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.82262 -22.44573,-46.82117 -22.44612,-46.82067 -22.44695,-46.82277 -22.44885,-46.82349 -22.44843,-46.82508 -22.44783,-46.82421 -22.44493,-46.82262 -22.44573)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'vila-bazani'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Vila Esperança', 'vila-esperanca', 'sp-itapira-vila-esperanca', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.83233 -22.43059,-46.83479 -22.43047,-46.83618 -22.42913,-46.83689 -22.42548,-46.83889 -22.42087,-46.83878 -22.41804,-46.83727 -22.41668,-46.83633 -22.41245,-46.83423 -22.41223,-46.83323 -22.41289,-46.82771 -22.4132,-46.82749 -22.41657,-46.82859 -22.41809,-46.82884 -22.42133,-46.82748 -22.42261,-46.82669 -22.42623,-46.8273 -22.43122,-46.82832 -22.43115,-46.8283 -22.43257,-46.82947 -22.43232,-46.83081 -22.4326,-46.8315 -22.43225,-46.83168 -22.43126,-46.83233 -22.43059)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'vila-esperanca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Vila Ilze', 'vila-ilze', 'sp-itapira-vila-ilze', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81127 -22.42764,-46.81329 -22.43211,-46.81352 -22.43416,-46.81636 -22.4286,-46.81369 -22.42735,-46.81222 -22.42616,-46.81108 -22.42738,-46.81127 -22.42764)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'vila-ilze'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Vila Isaura', 'vila-isaura', 'sp-itapira-vila-isaura', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80821 -22.42612,-46.809 -22.42543,-46.81108 -22.42738,-46.81222 -22.42616,-46.81369 -22.42735,-46.81636 -22.4286,-46.8178 -22.42608,-46.8222 -22.42944,-46.82635 -22.42373,-46.82875 -22.42146,-46.82845 -22.41892,-46.82874 -22.4189,-46.8287 -22.41851,-46.82749 -22.41657,-46.82743 -22.41453,-46.82932 -22.40429,-46.81219 -22.4135,-46.80643 -22.41726,-46.80522 -22.41921,-46.80345 -22.41786,-46.80332 -22.41644,-46.80225 -22.41668,-46.80102 -22.4178,-46.80101 -22.42754,-46.80656 -22.43165,-46.80913 -22.42781,-46.80858 -22.42762,-46.80866 -22.42687,-46.80797 -22.42633,-46.80821 -22.42612)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'vila-isaura'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Vila Maria', 'vila-maria', 'sp-itapira-vila-maria', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80703 -22.44121,-46.80713 -22.4426,-46.80835 -22.44295,-46.80949 -22.44166,-46.80935 -22.44016,-46.81172 -22.44019,-46.81197 -22.43924,-46.81244 -22.4393,-46.81268 -22.43825,-46.81087 -22.43804,-46.80716 -22.43777,-46.80421 -22.43618,-46.80401 -22.43665,-46.80643 -22.43777,-46.80805 -22.43915,-46.80703 -22.44121)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'vila-maria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itapira', 'itapira', 'Vila Pereira', 'vila-pereira', 'sp-itapira-vila-pereira', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itapira', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.82262 -22.44573,-46.82421 -22.44493,-46.82309 -22.44111,-46.82248 -22.44056,-46.82044 -22.44252,-46.81984 -22.44232,-46.81911 -22.44315,-46.81919 -22.44519,-46.81889 -22.44554,-46.81586 -22.44672,-46.81729 -22.44828,-46.81605 -22.45072,-46.81719 -22.45194,-46.81743 -22.45335,-46.82277 -22.44885,-46.82067 -22.44695,-46.82117 -22.44612,-46.82262 -22.44573)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itapira' AND n.slug = 'vila-pereira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Itaquaquecetuba (3523107) — 24 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'itaquaquecetuba', 'Itaquaquecetuba', '/maps/sp-itaquaquecetuba.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Açafrão', 'acafrao', 'sp-itaquaquecetuba-acafrao', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36168 -23.50952,-46.3654 -23.5119,-46.3664 -23.51216,-46.36574 -23.5079,-46.36527 -23.50629,-46.36062 -23.50719,-46.35925 -23.50818,-46.36168 -23.50952)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'acafrao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Aracaré', 'aracare', 'sp-itaquaquecetuba-aracare', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34676 -23.49915,-46.34043 -23.49866,-46.34063 -23.49631,-46.34318 -23.49651,-46.34332 -23.49448,-46.33817 -23.49446,-46.33609 -23.49074,-46.33609 -23.4892,-46.33198 -23.49053,-46.33313 -23.49191,-46.33255 -23.49409,-46.33294 -23.49418,-46.33366 -23.49328,-46.33425 -23.49334,-46.33465 -23.4938,-46.33408 -23.49509,-46.33546 -23.49539,-46.33431 -23.4974,-46.33477 -23.49829,-46.33588 -23.49916,-46.33603 -23.50075,-46.33524 -23.50096,-46.33438 -23.5003,-46.3342 -23.50136,-46.33381 -23.50139,-46.33333 -23.49943,-46.33262 -23.49981,-46.33213 -23.50114,-46.33139 -23.50086,-46.33115 -23.5001,-46.3305 -23.50004,-46.33013 -23.50088,-46.33057 -23.50218,-46.32953 -23.50317,-46.32994 -23.50451,-46.32979 -23.50557,-46.33675 -23.50626,-46.33671 -23.50668,-46.34715 -23.50793,-46.35065 -23.50767,-46.35363 -23.50481,-46.35667 -23.50706,-46.35925 -23.50818,-46.36062 -23.50719,-46.3654 -23.5063,-46.36508 -23.50398,-46.36555 -23.5028,-46.3653 -23.50265,-46.34998 -23.50069,-46.34865 -23.5004,-46.34871 -23.49929,-46.34676 -23.49915)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'aracare'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Campo da Venda', 'campo-da-venda', 'sp-itaquaquecetuba-campo-da-venda', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33612 -23.46479,-46.33603 -23.4657,-46.33436 -23.46643,-46.33678 -23.46921,-46.33898 -23.47047,-46.34057 -23.47073,-46.34219 -23.47214,-46.344 -23.47309,-46.34433 -23.47471,-46.34387 -23.47734,-46.34445 -23.47795,-46.34522 -23.4784,-46.34638 -23.47843,-46.3482 -23.47801,-46.34928 -23.47733,-46.34966 -23.47679,-46.34742 -23.47502,-46.34705 -23.47392,-46.34746 -23.47337,-46.3487 -23.47337,-46.34942 -23.47181,-46.34424 -23.46822,-46.34404 -23.46839,-46.3425 -23.46689,-46.34272 -23.46672,-46.33681 -23.46115,-46.33395 -23.46389,-46.33612 -23.46479)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'campo-da-venda'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Campo Limpo', 'campo-limpo', 'sp-itaquaquecetuba-campo-limpo', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.3211 -23.47582,-46.32296 -23.47562,-46.32426 -23.47458,-46.32689 -23.47393,-46.32875 -23.473,-46.32828 -23.46981,-46.32852 -23.46954,-46.33018 -23.47009,-46.33128 -23.47091,-46.33306 -23.46859,-46.33173 -23.46743,-46.33296 -23.46658,-46.33603 -23.4657,-46.336 -23.46468,-46.33395 -23.46389,-46.33681 -23.46115,-46.33232 -23.45706,-46.33082 -23.45854,-46.33092 -23.45913,-46.33057 -23.45869,-46.32798 -23.45995,-46.32738 -23.46099,-46.32671 -23.46069,-46.32699 -23.4596,-46.32645 -23.4568,-46.32345 -23.45327,-46.32071 -23.45473,-46.32052 -23.45548,-46.3189 -23.45529,-46.31711 -23.4557,-46.31669 -23.45772,-46.31604 -23.4576,-46.31582 -23.4585,-46.31616 -23.46251,-46.31253 -23.46366,-46.31176 -23.46357,-46.30993 -23.46244,-46.30787 -23.46095,-46.30629 -23.46063,-46.30525 -23.45924,-46.30396 -23.45967,-46.3031 -23.45919,-46.30286 -23.45954,-46.30268 -23.46177,-46.30123 -23.46545,-46.30152 -23.46636,-46.30015 -23.46716,-46.2995 -23.46857,-46.29954 -23.47344,-46.29924 -23.47357,-46.3001 -23.47854,-46.30054 -23.4792,-46.30303 -23.48083,-46.30658 -23.4813,-46.30643 -23.47556,-46.30695 -23.47473,-46.3081 -23.47518,-46.30994 -23.47505,-46.31076 -23.47579,-46.3144 -23.47432,-46.31481 -23.47477,-46.31571 -23.47445,-46.31864 -23.47486,-46.31837 -23.47612,-46.3211 -23.47582)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'campo-limpo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Centro', 'centro', 'sp-itaquaquecetuba-centro', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35381 -23.46875,-46.35197 -23.46701,-46.35049 -23.46719,-46.35028 -23.4698,-46.34912 -23.47269,-46.3487 -23.47337,-46.34737 -23.4734,-46.34709 -23.47439,-46.34963 -23.47709,-46.35123 -23.47821,-46.35249 -23.48044,-46.3516 -23.48145,-46.35051 -23.48396,-46.34902 -23.4852,-46.34955 -23.48577,-46.3502 -23.48504,-46.35145 -23.48601,-46.35476 -23.48654,-46.35608 -23.48616,-46.35605 -23.48535,-46.35544 -23.48325,-46.35534 -23.48072,-46.35584 -23.48008,-46.3556 -23.47968,-46.35732 -23.47759,-46.35704 -23.47692,-46.35777 -23.47596,-46.35729 -23.47421,-46.35883 -23.47275,-46.35724 -23.47172,-46.35617 -23.47011,-46.35381 -23.46875)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Cidade Kemel', 'cidade-kemel', 'sp-itaquaquecetuba-cidade-kemel', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36151 -23.49463,-46.36224 -23.49357,-46.36098 -23.49294,-46.35549 -23.49774,-46.35343 -23.49844,-46.35072 -23.5008,-46.36555 -23.5028,-46.36886 -23.49808,-46.36955 -23.49707,-46.36994 -23.49502,-46.37135 -23.49328,-46.3709 -23.49307,-46.36903 -23.49344,-46.36887 -23.49395,-46.36587 -23.49426,-46.36345 -23.49512,-46.36379 -23.49481,-46.36214 -23.49406,-46.36197 -23.49465,-46.36151 -23.49463)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'cidade-kemel'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Corredor', 'corredor', 'sp-itaquaquecetuba-corredor', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34897 -23.4649,-46.34923 -23.4646,-46.35093 -23.46453,-46.35165 -23.46481,-46.35245 -23.46437,-46.35364 -23.46202,-46.3532 -23.45896,-46.35473 -23.4595,-46.3587 -23.45901,-46.35815 -23.45706,-46.35885 -23.45675,-46.35752 -23.45461,-46.35915 -23.45361,-46.3601 -23.45207,-46.36074 -23.44859,-46.36137 -23.44847,-46.36328 -23.4528,-46.36663 -23.45272,-46.36688 -23.45429,-46.36769 -23.45454,-46.36755 -23.45224,-46.36642 -23.44811,-46.3667 -23.44726,-46.36887 -23.44599,-46.36999 -23.44568,-46.37095 -23.44591,-46.37084 -23.44553,-46.37241 -23.44541,-46.37485 -23.44236,-46.37484 -23.44178,-46.37222 -23.44005,-46.37193 -23.44074,-46.37054 -23.44174,-46.36872 -23.4398,-46.36891 -23.43659,-46.36759 -23.43744,-46.36629 -23.43755,-46.36534 -23.4359,-46.36398 -23.43518,-46.36238 -23.43552,-46.35952 -23.43861,-46.35895 -23.43836,-46.35743 -23.43475,-46.35789 -23.42997,-46.35742 -23.42892,-46.35527 -23.4269,-46.35512 -23.4274,-46.35442 -23.42704,-46.35233 -23.42704,-46.3516 -23.42737,-46.35149 -23.42708,-46.34876 -23.42702,-46.34821 -23.4282,-46.34681 -23.42822,-46.34594 -23.4287,-46.34572 -23.42838,-46.34344 -23.42973,-46.34096 -23.43065,-46.3405 -23.43051,-46.34015 -23.43245,-46.33688 -23.43288,-46.33455 -23.43085,-46.33283 -23.43042,-46.33021 -23.42839,-46.33086 -23.43065,-46.32822 -23.43331,-46.3279 -23.43321,-46.32485 -23.44164,-46.32486 -23.44428,-46.32571 -23.44527,-46.32581 -23.44677,-46.3284 -23.44665,-46.33003 -23.44874,-46.33697 -23.45505,-46.33598 -23.45682,-46.33321 -23.45783,-46.34272 -23.46672,-46.3425 -23.46689,-46.34404 -23.46839,-46.34424 -23.46822,-46.34942 -23.47181,-46.35028 -23.4698,-46.35029 -23.46759,-46.34934 -23.46722,-46.34835 -23.46567,-46.34897 -23.4649)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'corredor'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Cuiabá', 'cuiaba', 'sp-itaquaquecetuba-cuiaba', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.30452 -23.43149,-46.30509 -23.43211,-46.30504 -23.43398,-46.30673 -23.43373,-46.30717 -23.43836,-46.31009 -23.43893,-46.31446 -23.43859,-46.31519 -23.44057,-46.31484 -23.44077,-46.31484 -23.44153,-46.31541 -23.44262,-46.31685 -23.44388,-46.31749 -23.44538,-46.32545 -23.44711,-46.32529 -23.44676,-46.32604 -23.44695,-46.32555 -23.44487,-46.32486 -23.44428,-46.32486 -23.44156,-46.3279 -23.43321,-46.32442 -23.4317,-46.3221 -23.43009,-46.3206 -23.42767,-46.32079 -23.4269,-46.32013 -23.42503,-46.3187 -23.42466,-46.31729 -23.42373,-46.31659 -23.41995,-46.31534 -23.41902,-46.31407 -23.41654,-46.31293 -23.41613,-46.31192 -23.4168,-46.31157 -23.41751,-46.31178 -23.41941,-46.31128 -23.42315,-46.31006 -23.42397,-46.30867 -23.42372,-46.30299 -23.42458,-46.3024 -23.4262,-46.30106 -23.42664,-46.30134 -23.43095,-46.30248 -23.43046,-46.30403 -23.43183,-46.30452 -23.43149)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'cuiaba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Estação', 'estacao', 'sp-itaquaquecetuba-estacao', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33678 -23.48809,-46.33881 -23.4872,-46.34395 -23.48834,-46.34513 -23.48802,-46.34653 -23.48697,-46.34708 -23.48839,-46.34803 -23.48839,-46.34955 -23.48577,-46.34902 -23.4852,-46.35051 -23.48396,-46.3516 -23.48145,-46.35249 -23.48044,-46.35123 -23.47821,-46.34963 -23.47709,-46.3482 -23.47801,-46.34561 -23.47846,-46.34387 -23.47734,-46.34407 -23.47522,-46.34267 -23.47562,-46.34242 -23.4764,-46.34269 -23.47729,-46.34221 -23.47931,-46.34141 -23.47987,-46.33851 -23.48023,-46.33805 -23.47924,-46.33683 -23.47918,-46.33571 -23.47962,-46.33476 -23.47892,-46.32922 -23.48286,-46.33031 -23.48531,-46.33091 -23.48857,-46.33198 -23.49053,-46.33609 -23.4892,-46.33678 -23.48809)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'estacao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Jaguari', 'jaguari', 'sp-itaquaquecetuba-jaguari', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.30931 -23.49161,-46.31055 -23.49254,-46.31314 -23.49262,-46.31299 -23.49013,-46.31079 -23.49056,-46.31186 -23.48284,-46.31058 -23.48197,-46.30658 -23.4813,-46.30546 -23.48107,-46.3055 -23.48521,-46.3046 -23.48402,-46.30522 -23.49504,-46.30582 -23.49445,-46.30645 -23.49253,-46.30775 -23.49264,-46.30931 -23.49161)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'jaguari'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Mandi', 'mandi', 'sp-itaquaquecetuba-mandi', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.31686 -23.49167,-46.31801 -23.49194,-46.32031 -23.49177,-46.32232 -23.49085,-46.32434 -23.49048,-46.32853 -23.48861,-46.33111 -23.48895,-46.33039 -23.48683,-46.33031 -23.48531,-46.32922 -23.48286,-46.32944 -23.4826,-46.33476 -23.47892,-46.33571 -23.47962,-46.33683 -23.47918,-46.33805 -23.47924,-46.33851 -23.48023,-46.34075 -23.48015,-46.34221 -23.47931,-46.34269 -23.47729,-46.34245 -23.47586,-46.34428 -23.47507,-46.344 -23.47309,-46.34219 -23.47214,-46.34057 -23.47073,-46.33898 -23.47047,-46.33678 -23.46921,-46.33444 -23.46643,-46.33286 -23.4667,-46.33173 -23.46743,-46.33306 -23.46859,-46.33128 -23.47091,-46.33018 -23.47009,-46.32852 -23.46954,-46.32828 -23.46981,-46.32875 -23.473,-46.32689 -23.47393,-46.32426 -23.47458,-46.32296 -23.47562,-46.31837 -23.47612,-46.31864 -23.47486,-46.31571 -23.47445,-46.31481 -23.47477,-46.3144 -23.47432,-46.31076 -23.47579,-46.30994 -23.47505,-46.3081 -23.47518,-46.30695 -23.47473,-46.30643 -23.47556,-46.30658 -23.4813,-46.31058 -23.48197,-46.31186 -23.48284,-46.31079 -23.49056,-46.31299 -23.49013,-46.31314 -23.49262,-46.31378 -23.49211,-46.31415 -23.49278,-46.31543 -23.49195,-46.31613 -23.49226,-46.31686 -23.49167)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'mandi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Monte Belo', 'monte-belo', 'sp-itaquaquecetuba-monte-belo', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36171 -23.49219,-46.3609 -23.49288,-46.36224 -23.49357,-46.36151 -23.49463,-46.36197 -23.49465,-46.36214 -23.49406,-46.36379 -23.49481,-46.36345 -23.49512,-46.36587 -23.49426,-46.36887 -23.49395,-46.36903 -23.49344,-46.3709 -23.49307,-46.37135 -23.49328,-46.37176 -23.49209,-46.37363 -23.48994,-46.37734 -23.48411,-46.37852 -23.48131,-46.37857 -23.47897,-46.37981 -23.47805,-46.38133 -23.47523,-46.38173 -23.47209,-46.38135 -23.47171,-46.38107 -23.47107,-46.38002 -23.47129,-46.37929 -23.47101,-46.37921 -23.47041,-46.38012 -23.4698,-46.38007 -23.46941,-46.37752 -23.4697,-46.37708 -23.47024,-46.37848 -23.47261,-46.37804 -23.4735,-46.37726 -23.47336,-46.37763 -23.47179,-46.37687 -23.47112,-46.37584 -23.47158,-46.37685 -23.47259,-46.37665 -23.47317,-46.37442 -23.47317,-46.37475 -23.47164,-46.37422 -23.47122,-46.37336 -23.47164,-46.37336 -23.47291,-46.3722 -23.47376,-46.37342 -23.47499,-46.37349 -23.47544,-46.37298 -23.47583,-46.37211 -23.47603,-46.37118 -23.47573,-46.37096 -23.47356,-46.36898 -23.47394,-46.36939 -23.47566,-46.36789 -23.47676,-46.36544 -23.48174,-46.36593 -23.48198,-46.36391 -23.48548,-46.36244 -23.48478,-46.36102 -23.48751,-46.35908 -23.4893,-46.36265 -23.49104,-46.36171 -23.49219)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'monte-belo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Morro Branco', 'morro-branco', 'sp-itaquaquecetuba-morro-branco', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34328 -23.49501,-46.34318 -23.49651,-46.34063 -23.49631,-46.34043 -23.49866,-46.34871 -23.49929,-46.34865 -23.5004,-46.35072 -23.5008,-46.35343 -23.49844,-46.35461 -23.4981,-46.35485 -23.49545,-46.35454 -23.49508,-46.35298 -23.49541,-46.35216 -23.49471,-46.35237 -23.49417,-46.3516 -23.4941,-46.35169 -23.49347,-46.35088 -23.49332,-46.35129 -23.49209,-46.35035 -23.49106,-46.34869 -23.49089,-46.34887 -23.48999,-46.34803 -23.48839,-46.34708 -23.48839,-46.34653 -23.48697,-46.34513 -23.48802,-46.34395 -23.48834,-46.34328 -23.49501)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'morro-branco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Pedreira', 'pedreira', 'sp-itaquaquecetuba-pedreira', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34084 -23.49425,-46.34332 -23.49448,-46.34395 -23.48834,-46.34143 -23.48773,-46.33959 -23.48723,-46.33805 -23.48733,-46.33647 -23.48842,-46.33597 -23.48996,-46.33817 -23.49446,-46.34079 -23.49461,-46.34084 -23.49425)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'pedreira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Perobal', 'perobal', 'sp-itaquaquecetuba-perobal', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34809 -23.42811,-46.34876 -23.42702,-46.34989 -23.42684,-46.35156 -23.4271,-46.3516 -23.42737,-46.35303 -23.42699,-46.35512 -23.4274,-46.35446 -23.42266,-46.35247 -23.4209,-46.349 -23.41997,-46.34784 -23.42011,-46.34735 -23.42057,-46.34585 -23.42062,-46.34167 -23.42205,-46.34093 -23.42244,-46.34011 -23.42359,-46.33892 -23.42309,-46.33688 -23.42291,-46.33327 -23.42398,-46.32814 -23.42473,-46.32708 -23.42419,-46.32696 -23.42346,-46.3257 -23.42383,-46.32535 -23.42505,-46.32229 -23.42474,-46.32232 -23.42551,-46.32088 -23.42471,-46.3175 -23.42386,-46.3187 -23.42466,-46.32013 -23.42503,-46.32091 -23.42664,-46.3206 -23.42767,-46.3221 -23.43009,-46.32442 -23.4317,-46.32822 -23.43331,-46.33086 -23.43065,-46.33021 -23.42839,-46.33283 -23.43042,-46.33455 -23.43085,-46.33688 -23.43288,-46.34015 -23.43245,-46.3405 -23.43051,-46.34096 -23.43065,-46.34344 -23.42973,-46.34572 -23.42838,-46.34594 -23.4287,-46.34809 -23.42811)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'perobal'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Pinheirinho', 'pinheirinho', 'sp-itaquaquecetuba-pinheirinho', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.30504 -23.43398,-46.30509 -23.43211,-46.30448 -23.43141,-46.30403 -23.43183,-46.30248 -23.43046,-46.30134 -23.43095,-46.30106 -23.42664,-46.29869 -23.42782,-46.29755 -23.43088,-46.29582 -23.43108,-46.2938 -23.42981,-46.29274 -23.43025,-46.29278 -23.43116,-46.2923 -23.43195,-46.29369 -23.43259,-46.29542 -23.43427,-46.29865 -23.43534,-46.29908 -23.43662,-46.29719 -23.43841,-46.29588 -23.43845,-46.29568 -23.4389,-46.29481 -23.43879,-46.29558 -23.44276,-46.29509 -23.44482,-46.29568 -23.44525,-46.29515 -23.44512,-46.29398 -23.44572,-46.292 -23.44556,-46.29204 -23.45008,-46.29423 -23.44908,-46.29601 -23.44951,-46.29644 -23.4503,-46.29822 -23.45143,-46.29949 -23.45107,-46.3009 -23.45122,-46.30362 -23.45245,-46.30365 -23.45445,-46.30638 -23.45599,-46.30637 -23.45795,-46.30688 -23.45956,-46.30787 -23.46095,-46.31046 -23.46281,-46.31253 -23.46366,-46.31616 -23.46251,-46.31582 -23.4585,-46.31604 -23.4576,-46.31669 -23.45772,-46.31714 -23.45607,-46.31606 -23.45209,-46.32443 -23.44689,-46.31749 -23.44538,-46.31685 -23.44388,-46.31541 -23.44262,-46.31484 -23.44153,-46.31484 -23.44077,-46.31519 -23.44057,-46.31446 -23.43859,-46.31009 -23.43893,-46.30717 -23.43836,-46.30673 -23.43373,-46.30504 -23.43398)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'pinheirinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Pium', 'pium', 'sp-itaquaquecetuba-pium', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.28789 -23.47683,-46.29054 -23.47539,-46.29319 -23.47528,-46.29578 -23.47618,-46.29925 -23.47842,-46.3001 -23.47854,-46.29924 -23.47357,-46.29954 -23.47344,-46.2995 -23.46857,-46.30015 -23.46716,-46.30152 -23.46636,-46.30123 -23.46545,-46.30268 -23.46177,-46.30272 -23.45983,-46.3031 -23.45919,-46.30396 -23.45967,-46.3051 -23.4592,-46.30629 -23.46063,-46.30787 -23.46095,-46.30654 -23.45876,-46.30638 -23.45599,-46.30365 -23.45445,-46.30362 -23.45245,-46.3009 -23.45122,-46.29949 -23.45107,-46.29822 -23.45143,-46.29673 -23.45074,-46.29601 -23.44951,-46.29444 -23.44911,-46.29182 -23.45007,-46.28972 -23.4496,-46.28886 -23.44862,-46.28715 -23.44965,-46.28686 -23.44885,-46.28565 -23.44865,-46.2856 -23.44832,-46.28621 -23.44815,-46.28566 -23.44747,-46.28545 -23.44725,-46.28412 -23.4479,-46.28272 -23.44758,-46.28013 -23.44557,-46.27964 -23.44327,-46.27837 -23.44353,-46.27719 -23.44437,-46.27372 -23.44528,-46.27587 -23.44655,-46.2742 -23.44781,-46.27488 -23.44869,-46.27476 -23.44947,-46.27409 -23.45013,-46.2752 -23.45073,-46.27617 -23.45201,-46.27789 -23.45291,-46.27839 -23.45496,-46.27956 -23.45688,-46.28054 -23.45752,-46.2826 -23.4578,-46.28388 -23.45922,-46.28524 -23.459,-46.28701 -23.46001,-46.28622 -23.46093,-46.28614 -23.46616,-46.28488 -23.46922,-46.28354 -23.46996,-46.28344 -23.47088,-46.2823 -23.47311,-46.28236 -23.47446,-46.28149 -23.47591,-46.28137 -23.48,-46.28187 -23.47974,-46.28265 -23.4809,-46.28368 -23.48048,-46.28369 -23.48007,-46.28588 -23.47839,-46.28696 -23.47802,-46.28789 -23.47683)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'pium'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Ribeiro', 'ribeiro', 'sp-itaquaquecetuba-ribeiro', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.27509 -23.43683,-46.27322 -23.4376,-46.27268 -23.43901,-46.27305 -23.44003,-46.27266 -23.44188,-46.27306 -23.44335,-46.27361 -23.44395,-46.27328 -23.44496,-46.27372 -23.44528,-46.27719 -23.44437,-46.27837 -23.44353,-46.27964 -23.44327,-46.28013 -23.44557,-46.28272 -23.44758,-46.28412 -23.4479,-46.28545 -23.44725,-46.28621 -23.44804,-46.2856 -23.44832,-46.28565 -23.44865,-46.28686 -23.44885,-46.28715 -23.44965,-46.28911 -23.44862,-46.28972 -23.4496,-46.29204 -23.45008,-46.292 -23.44556,-46.29398 -23.44572,-46.29515 -23.44512,-46.29568 -23.44525,-46.29509 -23.44482,-46.29558 -23.44276,-46.29481 -23.43879,-46.29568 -23.4389,-46.29588 -23.43845,-46.29719 -23.43841,-46.29908 -23.43662,-46.29865 -23.43534,-46.29705 -23.43495,-46.29542 -23.43427,-46.29369 -23.43259,-46.29226 -23.43191,-46.29046 -23.43285,-46.28915 -23.43435,-46.28858 -23.43451,-46.28746 -23.43397,-46.28465 -23.43527,-46.28078 -23.43406,-46.2795 -23.43436,-46.27818 -23.43315,-46.2769 -23.43434,-46.27546 -23.43382,-46.27487 -23.43316,-46.27375 -23.43293,-46.2741 -23.43202,-46.27292 -23.43223,-46.27309 -23.4346,-46.27509 -23.43683)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'ribeiro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Rio Abaixo', 'rio-abaixo', 'sp-itaquaquecetuba-rio-abaixo', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.38911 -23.46719,-46.38955 -23.46557,-46.39111 -23.46365,-46.39234 -23.461,-46.39196 -23.45892,-46.39295 -23.45819,-46.39326 -23.45719,-46.39266 -23.45587,-46.39256 -23.45419,-46.39541 -23.45156,-46.39628 -23.44914,-46.39727 -23.4478,-46.39727 -23.44645,-46.39636 -23.44609,-46.39488 -23.4466,-46.3942 -23.4472,-46.39417 -23.44813,-46.39347 -23.44878,-46.39091 -23.44887,-46.38949 -23.44839,-46.38901 -23.44767,-46.3892 -23.44615,-46.38879 -23.44518,-46.38552 -23.44566,-46.3836 -23.44453,-46.38405 -23.44036,-46.38474 -23.43964,-46.38715 -23.43916,-46.38801 -23.43825,-46.38792 -23.437,-46.38736 -23.43623,-46.38383 -23.43479,-46.38275 -23.43313,-46.37974 -23.43406,-46.37805 -23.43298,-46.37617 -23.43287,-46.37581 -23.43218,-46.3732 -23.43315,-46.37205 -23.43272,-46.37152 -23.43378,-46.37014 -23.43399,-46.36891 -23.43659,-46.36872 -23.4398,-46.37054 -23.44174,-46.37193 -23.44074,-46.37222 -23.44005,-46.37484 -23.44178,-46.37485 -23.44236,-46.37241 -23.44541,-46.37084 -23.44553,-46.37095 -23.44591,-46.36999 -23.44568,-46.36887 -23.44599,-46.3667 -23.44726,-46.36642 -23.44811,-46.36755 -23.45224,-46.36769 -23.45454,-46.36688 -23.45429,-46.36663 -23.45272,-46.36328 -23.4528,-46.36137 -23.44847,-46.36074 -23.44859,-46.3601 -23.45207,-46.35915 -23.45361,-46.35752 -23.45461,-46.35885 -23.45675,-46.35815 -23.45706,-46.3587 -23.45901,-46.35473 -23.4595,-46.3532 -23.45896,-46.35364 -23.46202,-46.35245 -23.46437,-46.35165 -23.46481,-46.34923 -23.4646,-46.34835 -23.46567,-46.34954 -23.46732,-46.35029 -23.46759,-46.35126 -23.46687,-46.35225 -23.46718,-46.35438 -23.46932,-46.35624 -23.47017,-46.35762 -23.47201,-46.35883 -23.47275,-46.35722 -23.47447,-46.35761 -23.47568,-46.35816 -23.47615,-46.36042 -23.47694,-46.36249 -23.47604,-46.36432 -23.4763,-46.36639 -23.47518,-46.36688 -23.47405,-46.36733 -23.47384,-46.36806 -23.47477,-46.36733 -23.47645,-46.36822 -23.47676,-46.36939 -23.47566,-46.36886 -23.47418,-46.36961 -23.47362,-46.37111 -23.47366,-46.371 -23.47534,-46.37129 -23.47583,-46.37239 -23.476,-46.3734 -23.47557,-46.37326 -23.47476,-46.37218 -23.47385,-46.37336 -23.47291,-46.37336 -23.47164,-46.37394 -23.47128,-46.37475 -23.47164,-46.37442 -23.47317,-46.37631 -23.47329,-46.37685 -23.47259,-46.3759 -23.47139,-46.37706 -23.47116,-46.37763 -23.47179,-46.37726 -23.47336,-46.37815 -23.47344,-46.37844 -23.47234,-46.37707 -23.46994,-46.38001 -23.46938,-46.38012 -23.4698,-46.37921 -23.47041,-46.37929 -23.47101,-46.38002 -23.47129,-46.38107 -23.47107,-46.38173 -23.47209,-46.38168 -23.47311,-46.38194 -23.47209,-46.38305 -23.47272,-46.3843 -23.47423,-46.38321 -23.47471,-46.38319 -23.47512,-46.38375 -23.47558,-46.38447 -23.47559,-46.38534 -23.47527,-46.38601 -23.4745,-46.38704 -23.47452,-46.3871 -23.47408,-46.38635 -23.47317,-46.38912 -23.47094,-46.38846 -23.47029,-46.38911 -23.46719)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'rio-abaixo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'São Bento', 'sao-bento', 'sp-itaquaquecetuba-sao-bento', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.27225 -23.42923,-46.27151 -23.42988,-46.2706 -23.42988,-46.27081 -23.43245,-46.27123 -23.43285,-46.27202 -23.4364,-46.27322 -23.4376,-46.2742 -23.4372,-46.27509 -23.43683,-46.27309 -23.4346,-46.27292 -23.43223,-46.2741 -23.43202,-46.27319 -23.4295,-46.27253 -23.42905,-46.27225 -23.42923)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'sao-bento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Sítio Mato Dentro', 'sitio-mato-dentro', 'sp-itaquaquecetuba-sitio-mato-dentro', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.29539 -23.47602,-46.29319 -23.47528,-46.29054 -23.47539,-46.28773 -23.47688,-46.28696 -23.47802,-46.28588 -23.47839,-46.28369 -23.48007,-46.28368 -23.48048,-46.28265 -23.4809,-46.28187 -23.47974,-46.28137 -23.48,-46.28118 -23.48121,-46.28151 -23.48173,-46.28603 -23.48169,-46.28746 -23.48355,-46.28947 -23.48494,-46.28994 -23.48617,-46.2897 -23.48751,-46.28813 -23.48965,-46.29034 -23.49087,-46.29057 -23.49158,-46.29199 -23.49242,-46.2946 -23.49463,-46.29724 -23.49521,-46.29858 -23.49638,-46.29952 -23.49567,-46.30101 -23.49623,-46.30227 -23.4952,-46.30319 -23.49525,-46.30381 -23.49571,-46.30522 -23.49504,-46.3046 -23.48402,-46.3055 -23.48521,-46.30546 -23.48107,-46.30255 -23.48059,-46.30054 -23.4792,-46.30033 -23.47868,-46.29925 -23.47842,-46.29539 -23.47602)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'sitio-mato-dentro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Tipóia', 'tipoia', 'sp-itaquaquecetuba-tipoia', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36153 -23.4866,-46.36244 -23.48478,-46.36391 -23.48548,-46.36577 -23.48229,-46.36593 -23.48198,-46.36544 -23.48174,-46.36789 -23.47676,-46.36734 -23.47634,-46.36806 -23.47461,-46.36715 -23.47383,-46.36651 -23.47508,-46.36446 -23.47626,-46.36249 -23.47604,-46.36063 -23.47694,-46.35923 -23.47642,-46.35777 -23.47596,-46.35733 -23.47622,-46.35704 -23.47692,-46.35732 -23.47759,-46.3556 -23.47968,-46.35584 -23.48008,-46.35534 -23.48072,-46.35525 -23.48184,-46.35609 -23.48489,-46.35609 -23.48747,-46.35743 -23.48989,-46.35874 -23.48958,-46.36003 -23.48867,-46.36153 -23.4866)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'tipoia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Una', 'una', 'sp-itaquaquecetuba-una', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33082 -23.45854,-46.33232 -23.45706,-46.33321 -23.45783,-46.33598 -23.45682,-46.33697 -23.45505,-46.33003 -23.44874,-46.3284 -23.44665,-46.32422 -23.44702,-46.31606 -23.45209,-46.31711 -23.4557,-46.3189 -23.45529,-46.32052 -23.45548,-46.32071 -23.45473,-46.32345 -23.45327,-46.32645 -23.4568,-46.32699 -23.4596,-46.32671 -23.46069,-46.32738 -23.46099,-46.32798 -23.45995,-46.33057 -23.45869,-46.33092 -23.45913,-46.33082 -23.45854)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'una'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itaquaquecetuba', 'itaquaquecetuba', 'Vila Virgínia', 'vila-virginia', 'sp-itaquaquecetuba-vila-virginia', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itaquaquecetuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35699 -23.49626,-46.36098 -23.49294,-46.36265 -23.49104,-46.35908 -23.4893,-46.35743 -23.48989,-46.35624 -23.48791,-46.35608 -23.48616,-46.35476 -23.48654,-46.35145 -23.48601,-46.3502 -23.48504,-46.34808 -23.48801,-46.34887 -23.48999,-46.34869 -23.49089,-46.35035 -23.49106,-46.35129 -23.49209,-46.35088 -23.49332,-46.35169 -23.49347,-46.3516 -23.4941,-46.35237 -23.49417,-46.35203 -23.49449,-46.35298 -23.49541,-46.35454 -23.49508,-46.35485 -23.49545,-46.35461 -23.4981,-46.35549 -23.49774,-46.35699 -23.49626)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itaquaquecetuba' AND n.slug = 'vila-virginia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Itararé (3523206) — 45 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'itarare', 'Itararé', '/maps/sp-itarare.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Área Não Urbanizada 1', 'area-nao-urbanizada-1', 'sp-itarare-area-nao-urbanizada-1', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.35164 -24.11355,-49.35211 -24.11383,-49.35343 -24.11338,-49.35389 -24.11375,-49.35386 -24.11433,-49.36057 -24.11449,-49.3607 -24.11412,-49.36034 -24.11435,-49.3568 -24.11234,-49.35343 -24.11232,-49.35209 -24.11172,-49.35164 -24.11355)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'area-nao-urbanizada-1'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Área Não Urbanizada 10', 'area-nao-urbanizada-10', 'sp-itarare-area-nao-urbanizada-10', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.31749 -24.11689,-49.31854 -24.11734,-49.31923 -24.11848,-49.32031 -24.11625,-49.32072 -24.11536,-49.31839 -24.11465,-49.31749 -24.11689)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'area-nao-urbanizada-10'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Área Não Urbanizada 2', 'area-nao-urbanizada-2', 'sp-itarare-area-nao-urbanizada-2', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.34467 -24.1107,-49.34404 -24.11314,-49.34988 -24.11299,-49.35048 -24.11348,-49.35164 -24.11355,-49.35209 -24.11172,-49.35149 -24.11027,-49.35141 -24.1089,-49.35067 -24.10793,-49.34723 -24.10716,-49.34613 -24.10999,-49.34525 -24.11002,-49.34467 -24.1107)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'area-nao-urbanizada-2'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Área Não Urbanizada 3', 'area-nao-urbanizada-3', 'sp-itarare-area-nao-urbanizada-3', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.33237 -24.09774,-49.32898 -24.1024,-49.33078 -24.10211,-49.33095 -24.10457,-49.33142 -24.10555,-49.33274 -24.10567,-49.33349 -24.10183,-49.33655 -24.10295,-49.33719 -24.10176,-49.34184 -24.1044,-49.34201 -24.09958,-49.34258 -24.09787,-49.34452 -24.09474,-49.34584 -24.09208,-49.34862 -24.08442,-49.34555 -24.08383,-49.34113 -24.08487,-49.34112 -24.08544,-49.33954 -24.08712,-49.33828 -24.08963,-49.33237 -24.09774)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'area-nao-urbanizada-3'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Área Não Urbanizada 4', 'area-nao-urbanizada-4', 'sp-itarare-area-nao-urbanizada-4', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.31289 -24.10043,-49.30331 -24.10065,-49.30681 -24.10709,-49.30312 -24.11595,-49.30989 -24.11331,-49.31392 -24.111,-49.31609 -24.1107,-49.31793 -24.11096,-49.3182 -24.10968,-49.31498 -24.10922,-49.31531 -24.10795,-49.31745 -24.10805,-49.31608 -24.10648,-49.31289 -24.10043)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'area-nao-urbanizada-4'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Área Não Urbanizada 5', 'area-nao-urbanizada-5', 'sp-itarare-area-nao-urbanizada-5', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.32844 -24.12104,-49.32857 -24.12055,-49.32652 -24.12006,-49.32682 -24.11908,-49.32885 -24.11953,-49.32902 -24.11804,-49.32589 -24.11743,-49.3246 -24.11754,-49.32061 -24.11937,-49.3197 -24.11907,-49.31854 -24.11734,-49.31744 -24.11688,-49.30973 -24.118,-49.30856 -24.11765,-49.30724 -24.11639,-49.30613 -24.1159,-49.30513 -24.1159,-49.30306 -24.1167,-49.30277 -24.11679,-49.3028 -24.12043,-49.31946 -24.12381,-49.32649 -24.12433,-49.33155 -24.12343,-49.33195 -24.12176,-49.33167 -24.1217,-49.3313 -24.12307,-49.32785 -24.12226,-49.32844 -24.12104)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'area-nao-urbanizada-5'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Área Não Urbanizada 6', 'area-nao-urbanizada-6', 'sp-itarare-area-nao-urbanizada-6', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.34466 -24.12417,-49.34684 -24.12669,-49.34715 -24.12587,-49.34565 -24.12339,-49.34518 -24.12324,-49.34504 -24.12429,-49.34466 -24.12417)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'area-nao-urbanizada-6'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Área Não Urbanizada 7', 'area-nao-urbanizada-7', 'sp-itarare-area-nao-urbanizada-7', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.34919 -24.11763,-49.34924 -24.11789,-49.35055 -24.11766,-49.3527 -24.11557,-49.35323 -24.11499,-49.35062 -24.11546,-49.3507 -24.11575,-49.34974 -24.11633,-49.35024 -24.11701,-49.34919 -24.11763)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'area-nao-urbanizada-7'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Área Não Urbanizada 9', 'area-nao-urbanizada-9', 'sp-itarare-area-nao-urbanizada-9', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.32644 -24.09712,-49.32664 -24.10002,-49.32616 -24.10018,-49.32682 -24.10244,-49.32706 -24.10233,-49.32776 -24.10331,-49.32859 -24.10273,-49.33237 -24.09774,-49.33039 -24.09717,-49.32644 -24.09712)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'area-nao-urbanizada-9'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Bairro Velho', 'bairro-velho', 'sp-itarare-bairro-velho', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.34341 -24.11955,-49.34638 -24.119,-49.34619 -24.11753,-49.34215 -24.11664,-49.34173 -24.11851,-49.34038 -24.11818,-49.34034 -24.11843,-49.34341 -24.11955)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'bairro-velho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'CDHU Alberto Bandoni', 'cdhu-alberto-bandoni', 'sp-itarare-cdhu-alberto-bandoni', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.32844 -24.12104,-49.32785 -24.12226,-49.33136 -24.12284,-49.33179 -24.12125,-49.32857 -24.12055,-49.32844 -24.12104)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'cdhu-alberto-bandoni'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'CDHU Ângelo Augusto Ghizzi', 'cdhu-angelo-augusto-ghizzi', 'sp-itarare-cdhu-angelo-augusto-ghizzi', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.31289 -24.11328,-49.31392 -24.111,-49.31077 -24.11282,-49.30989 -24.11331,-49.3124 -24.1158,-49.313 -24.11548,-49.31289 -24.11328)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'cdhu-angelo-augusto-ghizzi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'CDHU Dilermando Marques Camargo', 'cdhu-dilermando-marques-camargo', 'sp-itarare-cdhu-dilermando-marques-camargo', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.31289 -24.10043,-49.31301 -24.09987,-49.31239 -24.0995,-49.31265 -24.0973,-49.31014 -24.09297,-49.3098 -24.09237,-49.3087 -24.09323,-49.30673 -24.09576,-49.31228 -24.09861,-49.31225 -24.09964,-49.31283 -24.09979,-49.31289 -24.10043)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'cdhu-dilermando-marques-camargo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Centro', 'centro', 'sp-itarare-centro', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.33349 -24.11125,-49.33395 -24.10918,-49.33087 -24.10907,-49.33053 -24.11062,-49.32612 -24.10962,-49.32569 -24.11122,-49.32316 -24.11072,-49.32301 -24.11152,-49.31957 -24.11122,-49.31896 -24.11304,-49.32064 -24.11338,-49.32082 -24.11235,-49.32514 -24.11325,-49.32473 -24.11489,-49.32648 -24.11295,-49.3299 -24.11369,-49.32933 -24.11653,-49.33023 -24.11671,-49.33071 -24.11765,-49.33469 -24.11764,-49.34019 -24.11927,-49.34038 -24.11818,-49.34173 -24.11851,-49.34215 -24.11664,-49.34575 -24.11736,-49.34627 -24.11525,-49.34363 -24.11474,-49.34404 -24.11314,-49.34098 -24.11281,-49.33528 -24.11129,-49.33349 -24.11125)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Condomínio dos Professores (AFEMI)', 'condominio-dos-professores-afemi', 'sp-itarare-condominio-dos-professores-afemi', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.3182 -24.10968,-49.3182 -24.10862,-49.31684 -24.10788,-49.31531 -24.10795,-49.31498 -24.10922,-49.3182 -24.10968)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'condominio-dos-professores-afemi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Conjunto Habitacional Clóvis Machado', 'conjunto-habitacional-clovis-machado', 'sp-itarare-conjunto-habitacional-clovis-machado', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.34946 -24.12173,-49.35498 -24.11941,-49.35456 -24.1188,-49.35047 -24.12076,-49.34833 -24.12163,-49.34533 -24.12196,-49.34518 -24.12324,-49.34946 -24.12173)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'conjunto-habitacional-clovis-machado'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Cruzeiro', 'cruzeiro', 'sp-itarare-cruzeiro', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.34457 -24.10597,-49.3418 -24.10448,-49.34065 -24.10972,-49.34287 -24.10973,-49.34273 -24.11038,-49.34352 -24.11051,-49.34467 -24.1107,-49.34525 -24.11002,-49.34613 -24.10999,-49.34723 -24.10716,-49.34457 -24.10597)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'cruzeiro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Ginásio', 'ginasio', 'sp-itarare-ginasio', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.33835 -24.10872,-49.33745 -24.11186,-49.33811 -24.11219,-49.34404 -24.11314,-49.34435 -24.11173,-49.34467 -24.1107,-49.34273 -24.11038,-49.34287 -24.10973,-49.34065 -24.10972,-49.34101 -24.10826,-49.33823 -24.10772,-49.33802 -24.10865,-49.33835 -24.10872)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'ginasio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Jardim Alvorada', 'jardim-alvorada', 'sp-itarare-jardim-alvorada', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.32175 -24.10526,-49.3242 -24.10463,-49.32398 -24.09774,-49.32287 -24.09821,-49.31809 -24.10001,-49.32022 -24.10575,-49.32175 -24.10526)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'jardim-alvorada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Jardim Bela Vista', 'jardim-bela-vista', 'sp-itarare-jardim-bela-vista', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.31983 -24.10946,-49.32034 -24.10761,-49.32079 -24.10753,-49.31911 -24.10269,-49.31512 -24.10468,-49.3164 -24.107,-49.31754 -24.10811,-49.31836 -24.10886,-49.31793 -24.11096,-49.31957 -24.11122,-49.31983 -24.10946)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'jardim-bela-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Jardim Bequinha', 'jardim-bequinha', 'sp-itarare-jardim-bequinha', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.31677 -24.11693,-49.31749 -24.11689,-49.31839 -24.11465,-49.31666 -24.11473,-49.313 -24.11548,-49.31314 -24.11744,-49.31677 -24.11693)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'jardim-bequinha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Jardim Claudina', 'jardim-claudina', 'sp-itarare-jardim-claudina', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.32729 -24.11312,-49.32648 -24.11295,-49.32342 -24.11641,-49.32424 -24.11598,-49.32736 -24.11659,-49.33033 -24.11689,-49.32933 -24.11653,-49.3299 -24.11369,-49.32729 -24.11312)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'jardim-claudina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Jardim Comodoro', 'jardim-comodoro', 'sp-itarare-jardim-comodoro', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.31906 -24.11273,-49.31957 -24.11122,-49.31734 -24.11087,-49.31647 -24.11384,-49.31622 -24.11472,-49.31839 -24.11465,-49.31906 -24.11273)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'jardim-comodoro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Jardim Diva', 'jardim-diva', 'sp-itarare-jardim-diva', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.3442 -24.12183,-49.34408 -24.12041,-49.34313 -24.12052,-49.34281 -24.12022,-49.34243 -24.12065,-49.34312 -24.12099,-49.34302 -24.12138,-49.34265 -24.12268,-49.34409 -24.123,-49.34398 -24.1239,-49.34504 -24.12429,-49.34533 -24.12196,-49.3442 -24.12183)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'jardim-diva'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Jardim Dona Anésia', 'jardim-dona-anesia', 'sp-itarare-jardim-dona-anesia', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.32071 -24.1056,-49.32022 -24.10575,-49.32079 -24.10753,-49.32372 -24.10824,-49.32421 -24.1055,-49.3242 -24.10463,-49.32071 -24.1056)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'jardim-dona-anesia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Jardim Fronteira', 'jardim-fronteira', 'sp-itarare-jardim-fronteira', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.32652 -24.0996,-49.32644 -24.09712,-49.32398 -24.09774,-49.32423 -24.10536,-49.32556 -24.10452,-49.32776 -24.10331,-49.32706 -24.10233,-49.32682 -24.10243,-49.32616 -24.10018,-49.32664 -24.10002,-49.32652 -24.0996)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'jardim-fronteira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Jardim Pauliceia', 'jardim-pauliceia', 'sp-itarare-jardim-pauliceia', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.31125 -24.1177,-49.31314 -24.11744,-49.313 -24.11548,-49.3124 -24.1158,-49.30989 -24.11331,-49.30278 -24.11597,-49.30277 -24.11679,-49.30374 -24.11643,-49.30613 -24.1159,-49.30909 -24.11791,-49.31125 -24.1177)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'jardim-pauliceia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Jardim Regiane', 'jardim-regiane', 'sp-itarare-jardim-regiane', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.34575 -24.11736,-49.34619 -24.11753,-49.34638 -24.119,-49.34854 -24.11815,-49.34919 -24.11763,-49.34589 -24.11677,-49.34575 -24.11736)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'jardim-regiane'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Jardim Regina', 'jardim-regina', 'sp-itarare-jardim-regina', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.33719 -24.10754,-49.34101 -24.10826,-49.34184 -24.1044,-49.33719 -24.10176,-49.33655 -24.10295,-49.33349 -24.10183,-49.33254 -24.10666,-49.33719 -24.10754)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'jardim-regina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Jardim Santa Terezinha', 'jardim-santa-terezinha', 'sp-itarare-jardim-santa-terezinha', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.33263 -24.11794,-49.33225 -24.1194,-49.33121 -24.11917,-49.33071 -24.12102,-49.33179 -24.12125,-49.33167 -24.1217,-49.34333 -24.12434,-49.34343 -24.12391,-49.34398 -24.1239,-49.34409 -24.123,-49.34265 -24.12268,-49.34285 -24.12187,-49.34312 -24.12099,-49.34243 -24.12065,-49.34302 -24.12004,-49.33469 -24.11764,-49.33272 -24.11752,-49.33263 -24.11794)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'jardim-santa-terezinha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Jardim São Paulo', 'jardim-sao-paulo', 'sp-itarare-jardim-sao-paulo', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.34938 -24.12126,-49.35456 -24.1188,-49.35397 -24.11793,-49.35151 -24.11897,-49.35055 -24.11766,-49.34532 -24.1193,-49.343 -24.11955,-49.34034 -24.11843,-49.34019 -24.11927,-49.34302 -24.12004,-49.34313 -24.12052,-49.34408 -24.12041,-49.3442 -24.12183,-49.34688 -24.12184,-49.34938 -24.12126)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'jardim-sao-paulo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Jardim São Pedro', 'jardim-sao-pedro', 'sp-itarare-jardim-sao-pedro', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.31303 -24.10043,-49.31302 -24.10119,-49.31402 -24.10224,-49.31512 -24.10468,-49.31911 -24.10269,-49.31809 -24.10001,-49.31303 -24.10043)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'jardim-sao-pedro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Jardim São Pedro Horigome', 'jardim-sao-pedro-horigome', 'sp-itarare-jardim-sao-pedro-horigome', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.31289 -24.11281,-49.313 -24.11548,-49.31622 -24.11472,-49.31718 -24.11143,-49.31734 -24.11087,-49.31404 -24.11096,-49.31289 -24.11281)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'jardim-sao-pedro-horigome'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Jardim Sinhá', 'jardim-sinha', 'sp-itarare-jardim-sinha', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.32873 -24.10279,-49.32748 -24.10469,-49.33104 -24.10525,-49.33095 -24.10457,-49.33078 -24.10211,-49.32898 -24.1024,-49.32873 -24.10279)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'jardim-sinha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'João Adolfo', 'joao-adolfo', 'sp-itarare-joao-adolfo', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.33778 -24.11069,-49.33835 -24.10872,-49.33802 -24.10865,-49.33823 -24.10772,-49.33536 -24.10719,-49.33503 -24.10845,-49.33486 -24.10908,-49.33395 -24.10918,-49.33349 -24.11125,-49.33745 -24.11186,-49.33778 -24.11069)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'joao-adolfo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Parque Centenário', 'parque-centenario', 'sp-itarare-parque-centenario', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.32251 -24.11821,-49.32356 -24.11625,-49.32034 -24.11505,-49.32072 -24.11536,-49.31923 -24.11848,-49.31942 -24.1188,-49.32018 -24.11931,-49.32115 -24.11927,-49.32227 -24.11874,-49.32251 -24.11821)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'parque-centenario'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Parque das Nações', 'parque-das-nacoes', 'sp-itarare-parque-das-nacoes', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.32342 -24.11641,-49.32227 -24.11874,-49.32525 -24.11744,-49.32831 -24.11809,-49.33044 -24.11777,-49.33065 -24.11748,-49.33033 -24.11689,-49.32424 -24.11598,-49.32342 -24.11641)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'parque-das-nacoes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Residencial Alto dos Pinheiros', 'residencial-alto-dos-pinheiros', 'sp-itarare-residencial-alto-dos-pinheiros', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.34989 -24.12552,-49.35277 -24.12535,-49.35413 -24.12474,-49.35543 -24.12251,-49.35416 -24.12204,-49.34799 -24.12447,-49.34671 -24.12387,-49.34629 -24.12428,-49.34715 -24.12587,-49.34989 -24.12552)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'residencial-alto-dos-pinheiros'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Vale do Itararé', 'vale-do-itarare', 'sp-itarare-vale-do-itarare', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.35722 -24.11863,-49.34534 -24.12327,-49.34629 -24.12428,-49.34671 -24.12387,-49.34799 -24.12447,-49.35416 -24.12204,-49.35539 -24.12242,-49.35445 -24.12445,-49.35277 -24.12535,-49.34715 -24.12587,-49.34684 -24.12669,-49.34707 -24.13063,-49.34769 -24.13116,-49.3517 -24.12802,-49.35461 -24.12771,-49.35743 -24.12637,-49.36134 -24.12264,-49.36194 -24.12161,-49.36112 -24.12098,-49.36094 -24.11891,-49.36231 -24.11647,-49.36207 -24.11534,-49.3604 -24.11479,-49.35722 -24.11863)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'vale-do-itarare'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Vila Beca', 'vila-beca', 'sp-itarare-vila-beca', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.31877 -24.11353,-49.31839 -24.11465,-49.32344 -24.1162,-49.32473 -24.11489,-49.32514 -24.11325,-49.32082 -24.11235,-49.32064 -24.11338,-49.31896 -24.11304,-49.31877 -24.11353)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'vila-beca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Vila Jurandir', 'vila-jurandir', 'sp-itarare-vila-jurandir', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.35162 -24.11361,-49.35048 -24.11348,-49.34988 -24.11299,-49.34404 -24.11314,-49.34363 -24.11474,-49.34627 -24.11525,-49.34589 -24.11677,-49.34706 -24.11717,-49.34919 -24.11763,-49.35024 -24.11701,-49.34974 -24.11633,-49.3507 -24.11575,-49.35062 -24.11546,-49.35323 -24.11499,-49.35386 -24.11433,-49.35389 -24.11375,-49.35343 -24.11338,-49.35211 -24.11383,-49.35162 -24.11361)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'vila-jurandir'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Vila Novo Horizonte', 'vila-novo-horizonte', 'sp-itarare-vila-novo-horizonte', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.35715 -24.11852,-49.36051 -24.11465,-49.35461 -24.11422,-49.35386 -24.11433,-49.3527 -24.11557,-49.35055 -24.11766,-49.35151 -24.11897,-49.35397 -24.11793,-49.35498 -24.11941,-49.35715 -24.11852)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'vila-novo-horizonte'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Vila Osório', 'vila-osorio', 'sp-itarare-vila-osorio', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.32705 -24.10983,-49.33053 -24.11062,-49.33087 -24.10907,-49.33205 -24.10931,-49.33486 -24.10908,-49.33536 -24.10719,-49.33254 -24.10666,-49.33274 -24.10567,-49.33142 -24.10555,-49.33095 -24.10457,-49.33104 -24.10525,-49.32748 -24.10469,-49.32883 -24.10264,-49.3277 -24.10335,-49.32423 -24.10536,-49.32355 -24.10902,-49.32705 -24.10983)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'vila-osorio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Vila São João', 'vila-sao-joao', 'sp-itarare-vila-sao-joao', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.33263 -24.11794,-49.33272 -24.11752,-49.33077 -24.1178,-49.33065 -24.11748,-49.32956 -24.11797,-49.32902 -24.11804,-49.32885 -24.11953,-49.32682 -24.11908,-49.32652 -24.12006,-49.33071 -24.12102,-49.33121 -24.11917,-49.33225 -24.1194,-49.33263 -24.11794)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'vila-sao-joao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itararé', 'itarare', 'Vila Tonico Adolfo', 'vila-tonico-adolfo', 'sp-itarare-vila-tonico-adolfo', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itarare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.32316 -24.11072,-49.32569 -24.11122,-49.32612 -24.10962,-49.32355 -24.10902,-49.32372 -24.10824,-49.32149 -24.10776,-49.32034 -24.10761,-49.31948 -24.11111,-49.32301 -24.11152,-49.32316 -24.11072)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itarare' AND n.slug = 'vila-tonico-adolfo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Itatinga (3523503) — 16 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'itatinga', 'Itatinga', '/maps/sp-itatinga.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itatinga', 'itatinga', 'Centro', 'centro', 'sp-itatinga-centro', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itatinga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.61504 -23.10802,-48.61997 -23.10665,-48.61782 -23.10192,-48.61754 -23.10043,-48.61674 -23.09926,-48.61832 -23.09883,-48.61845 -23.09468,-48.6196 -23.09401,-48.61707 -23.09427,-48.6154 -23.0954,-48.61353 -23.09582,-48.61494 -23.10071,-48.61401 -23.10092,-48.61375 -23.1,-48.61088 -23.10065,-48.61137 -23.10253,-48.6104 -23.10278,-48.61056 -23.1033,-48.60716 -23.10655,-48.60797 -23.10784,-48.61055 -23.10718,-48.611 -23.10904,-48.61504 -23.10802)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itatinga' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itatinga', 'itatinga', 'Chácara Horizonte', 'chacara-horizonte', 'sp-itatinga-chacara-horizonte', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itatinga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.62112 -23.09812,-48.6214 -23.09907,-48.62244 -23.09881,-48.62216 -23.09788,-48.62112 -23.09812)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itatinga' AND n.slug = 'chacara-horizonte'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itatinga', 'itatinga', 'Conjunto Habitacional Mário Covas', 'conjunto-habitacional-mario-covas', 'sp-itatinga-conjunto-habitacional-mario-covas', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itatinga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.60919 -23.11469,-48.60834 -23.11244,-48.60768 -23.11197,-48.60569 -23.11049,-48.6046 -23.11298,-48.60919 -23.11469)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itatinga' AND n.slug = 'conjunto-habitacional-mario-covas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itatinga', 'itatinga', 'Jardim Cidade Serrana', 'jardim-cidade-serrana', 'sp-itatinga-jardim-cidade-serrana', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itatinga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.61143 -23.09731,-48.61039 -23.09857,-48.61088 -23.10065,-48.61375 -23.1,-48.61301 -23.09749,-48.6126 -23.09615,-48.61143 -23.09731)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itatinga' AND n.slug = 'jardim-cidade-serrana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itatinga', 'itatinga', 'Jardim Parenti', 'jardim-parenti', 'sp-itatinga-jardim-parenti', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itatinga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.6104 -23.10278,-48.61137 -23.10253,-48.61039 -23.09857,-48.6087 -23.10061,-48.6072 -23.10204,-48.60764 -23.10249,-48.60678 -23.10365,-48.6104 -23.10278)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itatinga' AND n.slug = 'jardim-parenti'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itatinga', 'itatinga', 'Jardim Parenti II', 'jardim-parenti-ii', 'sp-itatinga-jardim-parenti-ii', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itatinga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.60679 -23.10233,-48.60548 -23.10383,-48.60487 -23.10712,-48.60548 -23.10703,-48.60716 -23.10655,-48.61056 -23.1033,-48.6104 -23.10278,-48.60678 -23.10365,-48.60764 -23.10249,-48.6072 -23.10204,-48.60679 -23.10233)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itatinga' AND n.slug = 'jardim-parenti-ii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itatinga', 'itatinga', 'Jardim Pedra Branca', 'jardim-pedra-branca', 'sp-itatinga-jardim-pedra-branca', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itatinga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.6135 -23.11201,-48.61289 -23.11441,-48.61681 -23.11175,-48.61734 -23.11135,-48.61572 -23.11043,-48.61408 -23.11215,-48.6135 -23.11201)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itatinga' AND n.slug = 'jardim-pedra-branca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itatinga', 'itatinga', 'Nova América', 'nova-america', 'sp-itatinga-nova-america', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itatinga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.62112 -23.09812,-48.62216 -23.09788,-48.62244 -23.09881,-48.62426 -23.09831,-48.62426 -23.09782,-48.62119 -23.09695,-48.62082 -23.09714,-48.62112 -23.09812)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itatinga' AND n.slug = 'nova-america'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itatinga', 'itatinga', 'Parque Industrial', 'parque-industrial', 'sp-itatinga-parque-industrial', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itatinga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.61143 -23.09731,-48.6126 -23.09615,-48.61401 -23.10092,-48.61494 -23.10071,-48.61403 -23.0972,-48.6132 -23.0941,-48.61105 -23.09002,-48.609 -23.09119,-48.61143 -23.09731)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itatinga' AND n.slug = 'parque-industrial'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itatinga', 'itatinga', 'Residencial Nunes', 'residencial-nunes', 'sp-itatinga-residencial-nunes', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itatinga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.61841 -23.1032,-48.62001 -23.10635,-48.61781 -23.10942,-48.61694 -23.11092,-48.61734 -23.11135,-48.62372 -23.10797,-48.62323 -23.10694,-48.62643 -23.1055,-48.62436 -23.10432,-48.62509 -23.10302,-48.62371 -23.10163,-48.62125 -23.10179,-48.62093 -23.10235,-48.61841 -23.1032)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itatinga' AND n.slug = 'residencial-nunes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itatinga', 'itatinga', 'Vila Canaã', 'vila-canaa', 'sp-itatinga-vila-canaa', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itatinga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.60679 -23.10233,-48.60909 -23.10017,-48.60853 -23.10021,-48.60667 -23.09998,-48.60388 -23.09803,-48.60229 -23.10078,-48.60594 -23.10345,-48.60679 -23.10233)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itatinga' AND n.slug = 'vila-canaa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itatinga', 'itatinga', 'Vila Nova Itatinga', 'vila-nova-itatinga', 'sp-itatinga-vila-nova-itatinga', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itatinga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.60988 -23.10933,-48.611 -23.10904,-48.61055 -23.10718,-48.60797 -23.10784,-48.60739 -23.10726,-48.60764 -23.10703,-48.60686 -23.10642,-48.60609 -23.107,-48.60487 -23.10712,-48.60361 -23.10875,-48.60475 -23.10961,-48.60577 -23.10877,-48.61154 -23.11382,-48.61241 -23.11171,-48.61187 -23.11075,-48.6104 -23.111,-48.60988 -23.10933)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itatinga' AND n.slug = 'vila-nova-itatinga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itatinga', 'itatinga', 'Vila Prete', 'vila-prete', 'sp-itatinga-vila-prete', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itatinga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.62112 -23.09812,-48.62082 -23.09714,-48.62119 -23.09695,-48.62441 -23.09785,-48.62448 -23.09586,-48.62334 -23.09581,-48.6196 -23.09401,-48.61845 -23.09468,-48.61829 -23.09849,-48.61832 -23.09883,-48.61674 -23.09926,-48.61754 -23.10043,-48.61841 -23.1032,-48.62093 -23.10235,-48.62125 -23.10179,-48.62428 -23.10157,-48.62328 -23.0986,-48.6214 -23.09907,-48.62112 -23.09812)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itatinga' AND n.slug = 'vila-prete'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itatinga', 'itatinga', 'Vila São Domingos', 'vila-sao-domingos', 'sp-itatinga-vila-sao-domingos', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itatinga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.61371 -23.1113,-48.61504 -23.10802,-48.60988 -23.10933,-48.6104 -23.111,-48.6113 -23.11088,-48.61187 -23.11075,-48.61209 -23.11158,-48.61264 -23.11175,-48.61161 -23.11488,-48.61282 -23.11461,-48.61371 -23.1113)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itatinga' AND n.slug = 'vila-sao-domingos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itatinga', 'itatinga', 'Vila São João', 'vila-sao-joao', 'sp-itatinga-vila-sao-joao', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itatinga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.61601 -23.10778,-48.61504 -23.10802,-48.6135 -23.11201,-48.61408 -23.11215,-48.61572 -23.11043,-48.61637 -23.11067,-48.61694 -23.11092,-48.61716 -23.11008,-48.61997 -23.10665,-48.61601 -23.10778)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itatinga' AND n.slug = 'vila-sao-joao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itatinga', 'itatinga', 'Vila União', 'vila-uniao', 'sp-itatinga-vila-uniao', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itatinga', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.61016 -23.11275,-48.60577 -23.10877,-48.60475 -23.10961,-48.60834 -23.11244,-48.60895 -23.11394,-48.60919 -23.11469,-48.61218 -23.11784,-48.61282 -23.11461,-48.61161 -23.11488,-48.61264 -23.11175,-48.61154 -23.11382,-48.61016 -23.11275)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itatinga' AND n.slug = 'vila-uniao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Jaboticabal (3524303) — 10 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'jaboticabal', 'Jaboticabal', '/maps/sp-jaboticabal.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jaboticabal', 'jaboticabal', 'Alto', 'alto', 'sp-jaboticabal-alto', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jaboticabal', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.33121 -21.25491,-48.32782 -21.2572,-48.3294 -21.25915,-48.33135 -21.26022,-48.34314 -21.26447,-48.35391 -21.23844,-48.35264 -21.23822,-48.34804 -21.23945,-48.34545 -21.24139,-48.34386 -21.23614,-48.34014 -21.23944,-48.33262 -21.24498,-48.33354 -21.24721,-48.32915 -21.24995,-48.32971 -21.25131,-48.32916 -21.25152,-48.33121 -21.25491)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jaboticabal' AND n.slug = 'alto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jaboticabal', 'jaboticabal', 'Aparecida', 'aparecida', 'sp-jaboticabal-aparecida', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jaboticabal', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.30307 -21.24869,-48.30175 -21.25031,-48.30625 -21.25136,-48.3113 -21.25352,-48.31078 -21.25619,-48.31516 -21.25468,-48.31667 -21.25453,-48.31933 -21.25267,-48.32404 -21.25056,-48.32954 -21.24986,-48.33354 -21.24721,-48.33262 -21.24498,-48.32911 -21.24731,-48.32656 -21.2479,-48.32418 -21.24758,-48.32327 -21.24559,-48.32027 -21.24714,-48.31525 -21.2408,-48.31543 -21.24029,-48.31798 -21.23982,-48.31762 -21.23806,-48.31638 -21.23743,-48.31501 -21.23788,-48.31464 -21.23643,-48.31055 -21.23733,-48.30991 -21.2349,-48.30928 -21.23458,-48.30812 -21.23641,-48.30747 -21.23662,-48.30881 -21.23794,-48.30672 -21.2389,-48.30448 -21.23779,-48.29927 -21.24159,-48.30076 -21.24578,-48.30477 -21.24629,-48.30307 -21.24869)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jaboticabal' AND n.slug = 'aparecida'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jaboticabal', 'jaboticabal', 'Barreiro', 'barreiro', 'sp-jaboticabal-barreiro', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jaboticabal', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.31798 -21.23982,-48.31543 -21.24029,-48.31525 -21.2408,-48.32027 -21.24714,-48.32327 -21.24559,-48.32418 -21.24758,-48.32538 -21.24789,-48.32911 -21.24731,-48.33668 -21.24197,-48.33872 -21.24039,-48.33509 -21.23692,-48.33828 -21.23478,-48.3381 -21.23437,-48.32563 -21.23428,-48.32402 -21.23135,-48.31548 -21.2329,-48.31541 -21.23471,-48.30991 -21.2349,-48.31055 -21.23733,-48.31464 -21.23643,-48.31501 -21.23788,-48.31638 -21.23743,-48.31762 -21.23806,-48.31798 -21.23982)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jaboticabal' AND n.slug = 'barreiro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jaboticabal', 'jaboticabal', 'Cachoeira dos Mendes', 'cachoeira-dos-mendes', 'sp-jaboticabal-cachoeira-dos-mendes', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jaboticabal', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.29944 -21.26673,-48.30321 -21.26322,-48.30653 -21.26099,-48.30548 -21.25956,-48.30551 -21.25911,-48.30673 -21.25877,-48.30644 -21.25818,-48.31078 -21.25619,-48.31138 -21.25368,-48.30625 -21.25136,-48.30295 -21.25046,-48.29717 -21.24962,-48.29483 -21.25156,-48.29542 -21.25319,-48.29428 -21.25437,-48.29381 -21.25396,-48.2919 -21.25615,-48.29517 -21.25807,-48.29147 -21.25967,-48.29245 -21.26211,-48.29045 -21.26477,-48.28888 -21.26403,-48.28791 -21.26522,-48.29566 -21.27023,-48.29944 -21.26673)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jaboticabal' AND n.slug = 'cachoeira-dos-mendes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jaboticabal', 'jaboticabal', 'Centro', 'centro', 'sp-jaboticabal-centro', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jaboticabal', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.32007 -21.26123,-48.32726 -21.25645,-48.32782 -21.2572,-48.33121 -21.25491,-48.32916 -21.25152,-48.32971 -21.25131,-48.32915 -21.24995,-48.32404 -21.25056,-48.32055 -21.25202,-48.31772 -21.25385,-48.31611 -21.25473,-48.31516 -21.25468,-48.31078 -21.25619,-48.31237 -21.25767,-48.31421 -21.26131,-48.31612 -21.2639,-48.32007 -21.26123)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jaboticabal' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jaboticabal', 'jaboticabal', 'Cerradinho', 'cerradinho', 'sp-jaboticabal-cerradinho', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jaboticabal', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.31968 -21.26832,-48.3173 -21.2662,-48.31571 -21.26331,-48.31526 -21.26338,-48.31555 -21.26448,-48.31176 -21.27767,-48.33274 -21.28533,-48.33424 -21.28588,-48.33804 -21.27676,-48.3341 -21.27693,-48.32634 -21.27349,-48.32453 -21.27256,-48.31968 -21.26832)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jaboticabal' AND n.slug = 'cerradinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jaboticabal', 'jaboticabal', 'Nova Jaboticabal', 'nova-jaboticabal', 'sp-jaboticabal-nova-jaboticabal', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jaboticabal', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.30673 -21.25877,-48.30551 -21.25911,-48.30548 -21.25956,-48.30653 -21.26099,-48.30584 -21.26147,-48.31348 -21.27169,-48.31548 -21.26473,-48.31561 -21.26384,-48.31526 -21.26338,-48.31557 -21.26316,-48.31421 -21.26131,-48.31237 -21.25767,-48.31078 -21.25619,-48.30644 -21.25818,-48.30673 -21.25877)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jaboticabal' AND n.slug = 'nova-jaboticabal'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jaboticabal', 'jaboticabal', 'Santa Isabel', 'santa-isabel', 'sp-jaboticabal-santa-isabel', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jaboticabal', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.30947 -21.26613,-48.30584 -21.26147,-48.30321 -21.26322,-48.29692 -21.26888,-48.29566 -21.27023,-48.29655 -21.27077,-48.30454 -21.27492,-48.31176 -21.27767,-48.31348 -21.27169,-48.30947 -21.26613)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jaboticabal' AND n.slug = 'santa-isabel'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jaboticabal', 'jaboticabal', 'São Roque', 'sao-roque', 'sp-jaboticabal-sao-roque', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jaboticabal', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.32861 -21.26591,-48.32675 -21.26714,-48.32728 -21.26788,-48.3265 -21.26843,-48.32944 -21.27225,-48.32843 -21.2723,-48.32853 -21.27427,-48.3341 -21.27693,-48.33804 -21.27676,-48.34182 -21.26763,-48.34314 -21.26447,-48.34271 -21.26415,-48.33135 -21.26022,-48.3294 -21.25915,-48.32875 -21.26227,-48.32633 -21.26184,-48.32575 -21.26223,-48.32861 -21.26591)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jaboticabal' AND n.slug = 'sao-roque'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jaboticabal', 'jaboticabal', 'Sorocabano', 'sorocabano', 'sp-jaboticabal-sorocabano', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jaboticabal', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.32675 -21.26714,-48.32861 -21.26591,-48.32575 -21.26223,-48.32633 -21.26184,-48.32875 -21.26227,-48.3294 -21.25915,-48.32726 -21.25645,-48.31791 -21.2627,-48.31612 -21.2639,-48.3173 -21.2662,-48.32453 -21.27256,-48.32871 -21.27453,-48.32843 -21.2723,-48.32944 -21.27225,-48.3265 -21.26843,-48.32728 -21.26788,-48.32675 -21.26714)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jaboticabal' AND n.slug = 'sorocabano'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Jundiaí (3525904) — 73 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'jundiai', 'Jundiaí', '/maps/sp-jundiai.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Aeroporto', 'aeroporto', 'sp-jundiai-aeroporto', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.95112 -23.17443,-46.94816 -23.17272,-46.94548 -23.17188,-46.94231 -23.17165,-46.93847 -23.17218,-46.93657 -23.17552,-46.9329 -23.18602,-46.93546 -23.18652,-46.93897 -23.18657,-46.94468 -23.18891,-46.94663 -23.19037,-46.95057 -23.19118,-46.95498 -23.19093,-46.95606 -23.18568,-46.95564 -23.18366,-46.95599 -23.18306,-46.95492 -23.18201,-46.95471 -23.18116,-46.95982 -23.18154,-46.9597 -23.17989,-46.96005 -23.1798,-46.95112 -23.17443)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'aeroporto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Agapeama', 'agapeama', 'sp-jundiai-agapeama', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85921 -23.21218,-46.86249 -23.20935,-46.86325 -23.2075,-46.86295 -23.20744,-46.86418 -23.20672,-46.8638 -23.20653,-46.86366 -23.20273,-46.86131 -23.20411,-46.85903 -23.20449,-46.84751 -23.20285,-46.84555 -23.2029,-46.84782 -23.20583,-46.84835 -23.20582,-46.84988 -23.20714,-46.8499 -23.20793,-46.8532 -23.20728,-46.85442 -23.20714,-46.85401 -23.20792,-46.8537 -23.21049,-46.8554 -23.2176,-46.85582 -23.21772,-46.85575 -23.21582,-46.85668 -23.21422,-46.85821 -23.2133,-46.85921 -23.21218)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'agapeama'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Água Doce', 'agua-doce', 'sp-jundiai-agua-doce', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.94562 -23.14883,-46.94156 -23.15068,-46.94272 -23.15188,-46.94508 -23.15317,-46.94984 -23.15204,-46.95123 -23.15245,-46.95335 -23.15553,-46.9534 -23.15626,-46.95455 -23.15632,-46.96102 -23.14919,-46.96289 -23.14754,-46.96638 -23.14533,-46.96581 -23.14499,-46.96686 -23.14431,-46.96723 -23.14352,-46.96452 -23.1437,-46.96201 -23.14254,-46.96094 -23.14283,-46.96038 -23.13949,-46.95905 -23.13888,-46.95917 -23.13774,-46.95865 -23.13779,-46.95153 -23.12897,-46.9421 -23.13946,-46.94015 -23.14257,-46.93772 -23.1481,-46.94337 -23.14534,-46.94562 -23.14883)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'agua-doce'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Alvorada', 'alvorada', 'sp-jundiai-alvorada', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.92087 -23.18811,-46.92192 -23.18402,-46.92305 -23.18144,-46.93227 -23.18591,-46.93223 -23.18004,-46.93134 -23.17704,-46.92423 -23.17792,-46.92397 -23.17857,-46.92328 -23.17822,-46.92351 -23.17878,-46.92316 -23.17891,-46.92262 -23.17847,-46.92232 -23.17956,-46.92139 -23.17917,-46.91972 -23.17738,-46.91997 -23.17615,-46.91613 -23.17789,-46.91573 -23.17754,-46.91283 -23.17985,-46.90993 -23.18294,-46.90976 -23.1826,-46.9091 -23.18339,-46.90649 -23.18859,-46.91015 -23.18841,-46.91156 -23.18767,-46.91284 -23.19058,-46.91514 -23.18936,-46.91627 -23.19297,-46.91756 -23.19413,-46.91786 -23.19503,-46.91918 -23.1954,-46.91894 -23.19612,-46.9229 -23.19705,-46.92301 -23.1964,-46.92249 -23.19546,-46.92286 -23.193,-46.92073 -23.18884,-46.92087 -23.18811)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'alvorada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Anhangabaú', 'anhangabau', 'sp-jundiai-anhangabau', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8918 -23.20055,-46.89358 -23.20468,-46.89499 -23.20623,-46.89488 -23.20654,-46.89619 -23.20842,-46.89776 -23.20736,-46.89989 -23.20536,-46.90184 -23.20234,-46.90688 -23.18867,-46.90649 -23.18859,-46.90561 -23.18958,-46.90589 -23.18964,-46.90564 -23.19019,-46.90467 -23.19068,-46.90254 -23.18964,-46.90005 -23.18945,-46.90015 -23.18829,-46.89975 -23.18764,-46.89747 -23.18725,-46.89027 -23.18957,-46.88993 -23.19011,-46.88942 -23.19586,-46.88981 -23.19721,-46.8918 -23.20055)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'anhangabau'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Bom Jardim', 'bom-jardim', 'sp-jundiai-bom-jardim', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.98116 -23.12971,-46.9808 -23.12972,-46.98026 -23.13086,-46.97754 -23.13813,-46.97448 -23.14088,-46.97125 -23.14265,-46.9723 -23.14333,-46.9725 -23.14261,-46.97313 -23.14243,-46.97504 -23.1436,-46.97497 -23.14506,-46.97672 -23.14594,-46.978 -23.14379,-46.98011 -23.14343,-46.98259 -23.14186,-46.98274 -23.14138,-46.98162 -23.1388,-46.98336 -23.13751,-46.98439 -23.13603,-46.98478 -23.13612,-46.98515 -23.13728,-46.98642 -23.13669,-46.98739 -23.13702,-46.98927 -23.1369,-46.98956 -23.13542,-46.99229 -23.1361,-46.9935 -23.13686,-46.9962 -23.13706,-46.99731 -23.1364,-46.99991 -23.13756,-47.00111 -23.13697,-47.00169 -23.13607,-47.00268 -23.13616,-47.00328 -23.13541,-47.00377 -23.13539,-47.00456 -23.13559,-47.00655 -23.13478,-47.00846 -23.13629,-47.01014 -23.13633,-47.0103 -23.13718,-47.01081 -23.13755,-47.01085 -23.13909,-47.01212 -23.13902,-47.01525 -23.14439,-47.02081 -23.1477,-47.02187 -23.1478,-47.02249 -23.14736,-47.02072 -23.14532,-47.02032 -23.14111,-47.01977 -23.14017,-47.01864 -23.13913,-47.01589 -23.1378,-47.01484 -23.13648,-47.01483 -23.13387,-47.01433 -23.13248,-47.01313 -23.13166,-47.01041 -23.13187,-47.00904 -23.13117,-47.00862 -23.13065,-47.0088 -23.12931,-47.0085 -23.12866,-47.00607 -23.12783,-47.0044 -23.12617,-47.00414 -23.12476,-47.00641 -23.12204,-47.00655 -23.12086,-47.00559 -23.11884,-47.00324 -23.11744,-47.00112 -23.11718,-46.99849 -23.1175,-46.99676 -23.11644,-46.99554 -23.11648,-46.99444 -23.11746,-46.99355 -23.11942,-46.99278 -23.11993,-46.992 -23.1196,-46.98292 -23.12764,-46.98116 -23.12971)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'bom-jardim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Bonfiglioli', 'bonfiglioli', 'sp-jundiai-bonfiglioli', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.89057 -23.21189,-46.89619 -23.20842,-46.89488 -23.20654,-46.89499 -23.20623,-46.89358 -23.20468,-46.89262 -23.20251,-46.89173 -23.20316,-46.89029 -23.20256,-46.89006 -23.20287,-46.88552 -23.2028,-46.88559 -23.20351,-46.88474 -23.20234,-46.88198 -23.20122,-46.88117 -23.20018,-46.87919 -23.20168,-46.87829 -23.20243,-46.87868 -23.20285,-46.87826 -23.20431,-46.87886 -23.2044,-46.87889 -23.20504,-46.87946 -23.20502,-46.87954 -23.20581,-46.88033 -23.20596,-46.88076 -23.20409,-46.88485 -23.20661,-46.88493 -23.20842,-46.88619 -23.2111,-46.88834 -23.21327,-46.89057 -23.21189)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'bonfiglioli'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Campo Verde', 'campo-verde', 'sp-jundiai-campo-verde', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81548 -23.15503,-46.8177 -23.1537,-46.81944 -23.15144,-46.82187 -23.14948,-46.81953 -23.14792,-46.8109 -23.14455,-46.81006 -23.14475,-46.80771 -23.14667,-46.80611 -23.14671,-46.80566 -23.14705,-46.8053 -23.14861,-46.80248 -23.14651,-46.80133 -23.14657,-46.80102 -23.14767,-46.80247 -23.15038,-46.80152 -23.1514,-46.80002 -23.1516,-46.79678 -23.15426,-46.79485 -23.15307,-46.79455 -23.15068,-46.79391 -23.15013,-46.79096 -23.14983,-46.7895 -23.15047,-46.78781 -23.15256,-46.78643 -23.15323,-46.78692 -23.15399,-46.78851 -23.15388,-46.79065 -23.15432,-46.79177 -23.15538,-46.79185 -23.15795,-46.79002 -23.16068,-46.79192 -23.16492,-46.7927 -23.16954,-46.79317 -23.17031,-46.79586 -23.16886,-46.79692 -23.16868,-46.79922 -23.16571,-46.80037 -23.16233,-46.80143 -23.16198,-46.80239 -23.16228,-46.8046 -23.16394,-46.80661 -23.16622,-46.80848 -23.16759,-46.80866 -23.16638,-46.80692 -23.16364,-46.80698 -23.163,-46.80939 -23.16284,-46.81094 -23.16339,-46.81154 -23.16319,-46.81156 -23.16071,-46.81289 -23.1568,-46.81421 -23.15557,-46.81548 -23.15503)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'campo-verde'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Casa Branca', 'casa-branca', 'sp-jundiai-casa-branca', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.91573 -23.17754,-46.91613 -23.17789,-46.91997 -23.17615,-46.91972 -23.17738,-46.92139 -23.17917,-46.92232 -23.17956,-46.92262 -23.17847,-46.92316 -23.17891,-46.92351 -23.17878,-46.92328 -23.17822,-46.92397 -23.17857,-46.92423 -23.17792,-46.93134 -23.17704,-46.9319 -23.17839,-46.93234 -23.18192,-46.93227 -23.18591,-46.9329 -23.18602,-46.93657 -23.17552,-46.93847 -23.17218,-46.92753 -23.17369,-46.92608 -23.17317,-46.92372 -23.17129,-46.91573 -23.17754)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'casa-branca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Castanho', 'castanho', 'sp-jundiai-castanho', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85286 -23.24338,-46.85904 -23.24795,-46.8609 -23.25001,-46.86055 -23.25051,-46.86144 -23.25036,-46.86389 -23.24894,-46.86341 -23.25023,-46.8655 -23.25004,-46.86592 -23.2503,-46.86615 -23.2482,-46.86884 -23.24238,-46.86949 -23.23834,-46.86819 -23.237,-46.8672 -23.23658,-46.86803 -23.23576,-46.86799 -23.23341,-46.869 -23.2318,-46.8684 -23.23083,-46.86663 -23.23103,-46.86502 -23.2304,-46.86355 -23.2312,-46.86257 -23.23296,-46.86212 -23.23323,-46.86113 -23.23289,-46.86069 -23.23222,-46.85923 -23.23184,-46.8605 -23.23138,-46.85706 -23.22862,-46.85682 -23.22803,-46.85579 -23.22838,-46.85525 -23.22641,-46.85551 -23.2241,-46.85382 -23.2244,-46.85422 -23.22332,-46.85319 -23.22275,-46.8531 -23.22147,-46.85264 -23.22217,-46.85187 -23.22216,-46.85175 -23.22182,-46.85209 -23.22461,-46.85213 -23.22789,-46.85271 -23.22982,-46.85211 -23.23072,-46.85034 -23.23179,-46.85047 -23.23349,-46.85096 -23.23408,-46.85064 -23.23506,-46.84971 -23.23544,-46.8491 -23.23651,-46.8484 -23.24006,-46.84767 -23.24022,-46.84592 -23.23954,-46.84477 -23.23979,-46.84267 -23.24304,-46.83807 -23.2467,-46.83722 -23.2469,-46.8341 -23.2459,-46.8328 -23.24679,-46.83717 -23.25284,-46.83873 -23.24994,-46.83961 -23.24916,-46.84208 -23.24872,-46.84663 -23.24555,-46.84898 -23.24522,-46.85138 -23.24416,-46.85169 -23.24299,-46.85248 -23.24364,-46.85286 -23.24338)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'castanho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Caxambu', 'caxambu', 'sp-jundiai-caxambu', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.84668 -23.17328,-46.84929 -23.17106,-46.85071 -23.17086,-46.85158 -23.17025,-46.85171 -23.16989,-46.84985 -23.16823,-46.8521 -23.16826,-46.85289 -23.16766,-46.85275 -23.16568,-46.85179 -23.16455,-46.85164 -23.16345,-46.85253 -23.16171,-46.8523 -23.16039,-46.85413 -23.15931,-46.85515 -23.15639,-46.85645 -23.15625,-46.85536 -23.15296,-46.85738 -23.15308,-46.85874 -23.15367,-46.86098 -23.15362,-46.86388 -23.15216,-46.86317 -23.14858,-46.86372 -23.14818,-46.86437 -23.14841,-46.86498 -23.14814,-46.86609 -23.14858,-46.86511 -23.14535,-46.86249 -23.14571,-46.86249 -23.14345,-46.85822 -23.1429,-46.85941 -23.1398,-46.85759 -23.13858,-46.85817 -23.13615,-46.85438 -23.1354,-46.85335 -23.13572,-46.85211 -23.13685,-46.85134 -23.13823,-46.85005 -23.1392,-46.84955 -23.14045,-46.84876 -23.13967,-46.84836 -23.1379,-46.84322 -23.13738,-46.83545 -23.13574,-46.83435 -23.13738,-46.83456 -23.13891,-46.83562 -23.14074,-46.83577 -23.14266,-46.83733 -23.14446,-46.83804 -23.14683,-46.83891 -23.14749,-46.83905 -23.14911,-46.83749 -23.14922,-46.83761 -23.1498,-46.83728 -23.14982,-46.83679 -23.15388,-46.8397 -23.15484,-46.83901 -23.15547,-46.84176 -23.15594,-46.8423 -23.15731,-46.84367 -23.1578,-46.84345 -23.15962,-46.84385 -23.16067,-46.84372 -23.16179,-46.84002 -23.16389,-46.83935 -23.16537,-46.83653 -23.16929,-46.83893 -23.17022,-46.84317 -23.16981,-46.84435 -23.17053,-46.8446 -23.1726,-46.84581 -23.17386,-46.84685 -23.1743,-46.84668 -23.17328)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'caxambu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Cecap', 'cecap', 'sp-jundiai-cecap', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.91733 -23.1531,-46.9213 -23.15177,-46.92513 -23.15099,-46.92825 -23.14894,-46.93087 -23.14829,-46.93425 -23.14782,-46.93665 -23.14793,-46.93719 -23.14845,-46.93711 -23.14954,-46.93961 -23.14366,-46.94156 -23.14022,-46.93899 -23.13987,-46.93834 -23.14016,-46.93682 -23.13926,-46.93473 -23.13727,-46.93374 -23.13546,-46.93106 -23.13452,-46.92961 -23.13125,-46.92707 -23.13133,-46.92521 -23.12933,-46.92312 -23.13101,-46.92165 -23.13572,-46.91694 -23.14043,-46.91485 -23.14384,-46.91495 -23.14822,-46.91255 -23.15451,-46.91299 -23.15478,-46.91514 -23.15367,-46.91733 -23.1531)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'cecap'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Centro', 'centro', 'sp-jundiai-centro', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88447 -23.1942,-46.8862 -23.19442,-46.88595 -23.19246,-46.88779 -23.19352,-46.88905 -23.19143,-46.88905 -23.19068,-46.88987 -23.1911,-46.88985 -23.18955,-46.89139 -23.18739,-46.89414 -23.18481,-46.8932 -23.18479,-46.89427 -23.18385,-46.89442 -23.18322,-46.89409 -23.18343,-46.88787 -23.17786,-46.88745 -23.17749,-46.88153 -23.18123,-46.87862 -23.18613,-46.87454 -23.19189,-46.8806 -23.19557,-46.8804 -23.19499,-46.88115 -23.19479,-46.88218 -23.19295,-46.88447 -23.1942)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Chácara Urbana', 'chacara-urbana', 'sp-jundiai-chacara-urbana', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.89902 -23.18463,-46.90265 -23.18102,-46.90567 -23.17968,-46.90559 -23.1781,-46.90637 -23.17646,-46.90627 -23.17534,-46.90189 -23.17601,-46.89859 -23.17539,-46.89705 -23.1787,-46.89322 -23.18267,-46.89409 -23.18343,-46.89442 -23.18322,-46.89427 -23.18385,-46.8932 -23.18479,-46.89414 -23.18481,-46.89191 -23.18674,-46.88981 -23.18982,-46.89016 -23.19006,-46.89027 -23.18957,-46.89747 -23.18725,-46.89902 -23.18463)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'chacara-urbana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Champirra', 'champirra', 'sp-jundiai-champirra', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87357 -23.08384,-46.8706 -23.07995,-46.8687 -23.07893,-46.86713 -23.07654,-46.86669 -23.07643,-46.86533 -23.07638,-46.86406 -23.07796,-46.86213 -23.07867,-46.86115 -23.08027,-46.85843 -23.08069,-46.85779 -23.08133,-46.8575 -23.08237,-46.85676 -23.0829,-46.85461 -23.08288,-46.85237 -23.08652,-46.85167 -23.08963,-46.84924 -23.09299,-46.84686 -23.09761,-46.84607 -23.0982,-46.84576 -23.09972,-46.84596 -23.10097,-46.84853 -23.10536,-46.84928 -23.10847,-46.85653 -23.10755,-46.85997 -23.10868,-46.85978 -23.10659,-46.86025 -23.10528,-46.86706 -23.10824,-46.87029 -23.11023,-46.87232 -23.10848,-46.87324 -23.10636,-46.87537 -23.10583,-46.87548 -23.10453,-46.87866 -23.09999,-46.87893 -23.10013,-46.88497 -23.10332,-46.88673 -23.10116,-46.88824 -23.10157,-46.8896 -23.10251,-46.89027 -23.09985,-46.89203 -23.09753,-46.8924 -23.09535,-46.89124 -23.094,-46.88986 -23.09322,-46.88864 -23.09329,-46.8879 -23.09457,-46.88611 -23.09366,-46.88516 -23.09364,-46.88338 -23.0926,-46.88257 -23.09253,-46.88203 -23.09343,-46.88139 -23.09361,-46.88019 -23.09273,-46.87839 -23.09228,-46.87748 -23.08969,-46.87585 -23.08889,-46.87542 -23.08831,-46.87532 -23.08671,-46.87357 -23.08384)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'champirra'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Colônia', 'colonia', 'sp-jundiai-colonia', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85109 -23.18748,-46.85349 -23.18522,-46.85773 -23.18343,-46.85655 -23.18261,-46.85784 -23.18151,-46.85913 -23.18148,-46.86003 -23.18091,-46.86064 -23.17822,-46.85994 -23.17747,-46.85821 -23.1767,-46.85839 -23.17364,-46.85752 -23.17176,-46.8567 -23.17118,-46.85614 -23.17009,-46.85426 -23.16921,-46.85305 -23.16714,-46.85229 -23.16821,-46.84983 -23.16824,-46.85171 -23.16989,-46.85163 -23.17016,-46.85071 -23.17086,-46.84929 -23.17106,-46.8477 -23.17261,-46.84668 -23.17328,-46.84685 -23.1743,-46.84581 -23.17386,-46.8446 -23.1726,-46.84435 -23.17053,-46.84325 -23.16985,-46.83893 -23.17022,-46.83653 -23.16929,-46.83506 -23.17164,-46.83439 -23.17433,-46.83532 -23.17647,-46.83556 -23.17877,-46.83641 -23.17932,-46.83623 -23.18059,-46.83778 -23.18085,-46.84041 -23.18288,-46.8438 -23.1847,-46.84597 -23.18546,-46.84695 -23.18519,-46.84693 -23.18601,-46.84801 -23.18828,-46.85109 -23.18748)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'colonia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Cristais', 'cristais', 'sp-jundiai-cristais', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86834 -23.27138,-46.86826 -23.26717,-46.86608 -23.26254,-46.85903 -23.26728,-46.85408 -23.27306,-46.8537 -23.27274,-46.85304 -23.2729,-46.85145 -23.27126,-46.84754 -23.26884,-46.84607 -23.26672,-46.84143 -23.26677,-46.83906 -23.26072,-46.83685 -23.25884,-46.83593 -23.25734,-46.83604 -23.2543,-46.83717 -23.25284,-46.8328 -23.24679,-46.83261 -23.24864,-46.83217 -23.2494,-46.82751 -23.25045,-46.82515 -23.25403,-46.82452 -23.25599,-46.82303 -23.25681,-46.82197 -23.25858,-46.82062 -23.2594,-46.81863 -23.25952,-46.8169 -23.26102,-46.81616 -23.26094,-46.81541 -23.25954,-46.81066 -23.25567,-46.80761 -23.2555,-46.80726 -23.25509,-46.80657 -23.25578,-46.8028 -23.25695,-46.80251 -23.25742,-46.80261 -23.25905,-46.8034 -23.26344,-46.80254 -23.26531,-46.80286 -23.26657,-46.80361 -23.26744,-46.80311 -23.2706,-46.80599 -23.27261,-46.80545 -23.27467,-46.8066 -23.2752,-46.80972 -23.27463,-46.81063 -23.27588,-46.81241 -23.276,-46.81375 -23.27668,-46.81425 -23.27792,-46.8135 -23.28019,-46.81424 -23.28211,-46.81649 -23.28261,-46.81941 -23.28086,-46.82295 -23.28016,-46.82711 -23.28007,-46.83187 -23.27899,-46.83424 -23.28009,-46.83468 -23.28063,-46.83408 -23.2848,-46.83449 -23.28623,-46.83718 -23.28706,-46.83826 -23.28792,-46.83987 -23.28683,-46.84254 -23.28324,-46.84437 -23.28201,-46.84633 -23.28224,-46.84688 -23.28451,-46.8485 -23.28549,-46.84994 -23.28562,-46.85147 -23.28443,-46.85275 -23.28451,-46.86097 -23.28179,-46.86165 -23.28114,-46.86254 -23.2785,-46.86479 -23.27968,-46.86606 -23.27923,-46.86681 -23.27809,-46.86746 -23.27794,-46.86833 -23.27836,-46.86918 -23.27968,-46.8693 -23.28173,-46.86964 -23.28218,-46.87054 -23.28257,-46.87278 -23.28241,-46.87294 -23.28066,-46.87191 -23.277,-46.86909 -23.27329,-46.86834 -23.27138)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'cristais'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Currupira', 'currupira', 'sp-jundiai-currupira', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.92521 -23.12933,-46.92707 -23.13133,-46.92983 -23.13139,-46.93076 -23.13423,-46.93213 -23.13503,-46.93668 -23.12545,-46.93492 -23.12534,-46.93508 -23.12366,-46.93433 -23.12363,-46.93688 -23.11998,-46.94026 -23.11629,-46.94272 -23.1094,-46.94292 -23.106,-46.94221 -23.10396,-46.94243 -23.10234,-46.94172 -23.09963,-46.93951 -23.09777,-46.93833 -23.09606,-46.93561 -23.09616,-46.93256 -23.09753,-46.92919 -23.09734,-46.92619 -23.09847,-46.92387 -23.09752,-46.92268 -23.09861,-46.91906 -23.09995,-46.91651 -23.10199,-46.91314 -23.10086,-46.91492 -23.10185,-46.91578 -23.10345,-46.91562 -23.10457,-46.91452 -23.10552,-46.91432 -23.10614,-46.91523 -23.10742,-46.91509 -23.10984,-46.91237 -23.11468,-46.91204 -23.11845,-46.90925 -23.11977,-46.90819 -23.12068,-46.90733 -23.12447,-46.90738 -23.12614,-46.9084 -23.12664,-46.90752 -23.1281,-46.90893 -23.13336,-46.90896 -23.1357,-46.90996 -23.13741,-46.90991 -23.13797,-46.90879 -23.1392,-46.90909 -23.13942,-46.9105 -23.13806,-46.91322 -23.13698,-46.91579 -23.1348,-46.91774 -23.13375,-46.92086 -23.13669,-46.92212 -23.13483,-46.92302 -23.13117,-46.92521 -23.12933)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'currupira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Distrito Industrial', 'distrito-industrial', 'sp-jundiai-distrito-industrial', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.95455 -23.15632,-46.9534 -23.15626,-46.95335 -23.15553,-46.9518 -23.15293,-46.9506 -23.15219,-46.94844 -23.15222,-46.94508 -23.15317,-46.94193 -23.15127,-46.94156 -23.15068,-46.94562 -23.14883,-46.94337 -23.14534,-46.94287 -23.14555,-46.93772 -23.1481,-46.93406 -23.15665,-46.93138 -23.16135,-46.92793 -23.16683,-46.92372 -23.17129,-46.92608 -23.17317,-46.92771 -23.1737,-46.94231 -23.17165,-46.94641 -23.17209,-46.94891 -23.17309,-46.95982 -23.17956,-46.96332 -23.18111,-46.96388 -23.17969,-46.96524 -23.17795,-46.96582 -23.17594,-46.96267 -23.17455,-46.9625 -23.17389,-46.96094 -23.17628,-46.95957 -23.17164,-46.96373 -23.17054,-46.96479 -23.16977,-46.96523 -23.16905,-46.96496 -23.16712,-46.96546 -23.16563,-46.965 -23.1655,-46.96484 -23.16401,-46.9626 -23.16444,-46.9611 -23.16384,-46.95819 -23.16185,-46.95704 -23.15978,-46.95744 -23.15935,-46.95697 -23.15842,-46.95455 -23.15632)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'distrito-industrial'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Eloy Chaves', 'eloy-chaves', 'sp-jundiai-eloy-chaves', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.95572 -23.18473,-46.95594 -23.1867,-46.95537 -23.18798,-46.95498 -23.19093,-46.95791 -23.19104,-46.96064 -23.19293,-46.9618 -23.19329,-46.96346 -23.19061,-46.96399 -23.19097,-46.9644 -23.1905,-46.96486 -23.18977,-46.96437 -23.18943,-46.96458 -23.18916,-46.96512 -23.18949,-46.96624 -23.18806,-46.96868 -23.1881,-46.96904 -23.18683,-46.96858 -23.18408,-46.96926 -23.18401,-46.96972 -23.18343,-46.95982 -23.17956,-46.95982 -23.18154,-46.95471 -23.18116,-46.95492 -23.18201,-46.95599 -23.18306,-46.95564 -23.18366,-46.95572 -23.18473)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'eloy-chaves'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Engordadouro', 'engordadouro', 'sp-jundiai-engordadouro', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.9219 -23.17018,-46.92372 -23.17129,-46.92793 -23.16683,-46.93406 -23.15665,-46.93711 -23.14954,-46.93721 -23.14857,-46.93665 -23.14793,-46.93461 -23.14781,-46.92959 -23.1487,-46.92825 -23.14894,-46.92513 -23.15099,-46.9213 -23.15177,-46.91768 -23.153,-46.91843 -23.15457,-46.91809 -23.15529,-46.92106 -23.16342,-46.91901 -23.16394,-46.91651 -23.16782,-46.9219 -23.17018)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'engordadouro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Ermida', 'ermida', 'sp-jundiai-ermida', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.96868 -23.1881,-46.96621 -23.18806,-46.96512 -23.18949,-46.96458 -23.18916,-46.96437 -23.18943,-46.96486 -23.18977,-46.9644 -23.1905,-46.96399 -23.19097,-46.96346 -23.19061,-46.9618 -23.19329,-46.96875 -23.20021,-46.97148 -23.20353,-46.97676 -23.20378,-46.9789 -23.20438,-46.97978 -23.20321,-46.98245 -23.203,-46.98276 -23.2025,-46.98191 -23.20131,-46.98419 -23.19898,-46.9896 -23.19986,-46.99468 -23.20199,-46.9941 -23.19525,-46.98965 -23.19137,-46.98704 -23.18968,-46.96972 -23.18343,-46.96926 -23.18401,-46.96858 -23.18408,-46.96904 -23.18683,-46.96868 -23.1881)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'ermida'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Fazenda Conceição', 'fazenda-conceicao', 'sp-jundiai-fazenda-conceicao', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81703 -23.10626,-46.81626 -23.10707,-46.81863 -23.10984,-46.81856 -23.11068,-46.81909 -23.11139,-46.81895 -23.11246,-46.81993 -23.11377,-46.82241 -23.11425,-46.82348 -23.11579,-46.82345 -23.11633,-46.82558 -23.11674,-46.82824 -23.12044,-46.82925 -23.1213,-46.83107 -23.12202,-46.83449 -23.12683,-46.8356 -23.12646,-46.83896 -23.12717,-46.83992 -23.12647,-46.84206 -23.12368,-46.84541 -23.12525,-46.84565 -23.12396,-46.85033 -23.11913,-46.85075 -23.11922,-46.85162 -23.11798,-46.85274 -23.11552,-46.85342 -23.11551,-46.85043 -23.11229,-46.84853 -23.10536,-46.84596 -23.10097,-46.84576 -23.09972,-46.84607 -23.0982,-46.84509 -23.09871,-46.84364 -23.0987,-46.84182 -23.09984,-46.84044 -23.09919,-46.83749 -23.09912,-46.83646 -23.1001,-46.83572 -23.10022,-46.83481 -23.09963,-46.83528 -23.09786,-46.83474 -23.09721,-46.83061 -23.09844,-46.82757 -23.09672,-46.82298 -23.09748,-46.81953 -23.09928,-46.81945 -23.10329,-46.81856 -23.1046,-46.81678 -23.10601,-46.81703 -23.10626)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'fazenda-conceicao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Fazenda Grande', 'fazenda-grande', 'sp-jundiai-fazenda-grande', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.96479 -23.16977,-46.96373 -23.17054,-46.95957 -23.17164,-46.96094 -23.17628,-46.9625 -23.17389,-46.96267 -23.17455,-46.96582 -23.17594,-46.96524 -23.17795,-46.96388 -23.17969,-46.96332 -23.18111,-46.96972 -23.18343,-46.97083 -23.18104,-46.97227 -23.17985,-46.99111 -23.17335,-46.9927 -23.15312,-46.9878 -23.15316,-46.98774 -23.14954,-46.98989 -23.14953,-46.99045 -23.14731,-46.98739 -23.14657,-46.98945 -23.14331,-46.98663 -23.14324,-46.98546 -23.14383,-46.98171 -23.14689,-46.98093 -23.14806,-46.9803 -23.14767,-46.97981 -23.14831,-46.9768 -23.14579,-46.97563 -23.14716,-46.97459 -23.1504,-46.97492 -23.15161,-46.97375 -23.15307,-46.97075 -23.15543,-46.96942 -23.16121,-46.96484 -23.16401,-46.965 -23.1655,-46.96546 -23.16563,-46.96496 -23.16712,-46.96523 -23.16905,-46.96479 -23.16977)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'fazenda-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Fernandes', 'fernandes', 'sp-jundiai-fernandes', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.94785 -23.13326,-46.95081 -23.13001,-46.95257 -23.12717,-46.95645 -23.11574,-46.96018 -23.10946,-46.95925 -23.10945,-46.95577 -23.10791,-46.9545 -23.1078,-46.95279 -23.10851,-46.95025 -23.11073,-46.94779 -23.11124,-46.94649 -23.11108,-46.94496 -23.11003,-46.94366 -23.1075,-46.94243 -23.10234,-46.94216 -23.10359,-46.94286 -23.10543,-46.94286 -23.10878,-46.94094 -23.11485,-46.94001 -23.1167,-46.93688 -23.11998,-46.93433 -23.12363,-46.93508 -23.12366,-46.93492 -23.12534,-46.93668 -23.12545,-46.93213 -23.13503,-46.93374 -23.13546,-46.93473 -23.13727,-46.93682 -23.13926,-46.93834 -23.14016,-46.93899 -23.13987,-46.94156 -23.14022,-46.94785 -23.13326)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'fernandes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Gramadão', 'gramadao', 'sp-jundiai-gramadao', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.93047 -23.19326,-46.9329 -23.18602,-46.93147 -23.18562,-46.92843 -23.18383,-46.92667 -23.18333,-46.92348 -23.18144,-46.92277 -23.18161,-46.92075 -23.18857,-46.92135 -23.19034,-46.92286 -23.193,-46.92249 -23.19546,-46.92301 -23.1964,-46.9229 -23.19705,-46.92131 -23.19666,-46.92008 -23.20012,-46.92085 -23.20094,-46.91875 -23.20176,-46.91813 -23.20337,-46.91743 -23.20325,-46.91661 -23.20528,-46.91844 -23.20821,-46.91927 -23.21117,-46.92048 -23.21323,-46.92373 -23.20979,-46.92593 -23.20608,-46.93047 -23.19326)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'gramadao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Horto Florestal', 'horto-florestal', 'sp-jundiai-horto-florestal', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.90151 -23.16735,-46.90396 -23.16147,-46.89485 -23.15762,-46.89235 -23.15702,-46.89194 -23.15738,-46.89184 -23.15887,-46.89057 -23.16215,-46.8877 -23.16323,-46.88668 -23.16472,-46.88673 -23.1659,-46.88744 -23.16617,-46.88819 -23.16717,-46.88765 -23.16817,-46.89108 -23.1682,-46.89291 -23.16895,-46.89427 -23.17004,-46.89238 -23.17125,-46.89508 -23.17408,-46.89735 -23.17293,-46.90151 -23.16735)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'horto-florestal'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Hortolândia', 'hortolandia', 'sp-jundiai-hortolandia', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.91021 -23.1742,-46.91617 -23.173,-46.92022 -23.16942,-46.91594 -23.16757,-46.90866 -23.16303,-46.9023 -23.17195,-46.9019 -23.17252,-46.90169 -23.17218,-46.90083 -23.17388,-46.89859 -23.17539,-46.90189 -23.17601,-46.90655 -23.1753,-46.91021 -23.1742)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'hortolandia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Ivoturucaia', 'ivoturucaia', 'sp-jundiai-ivoturucaia', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80203 -23.18583,-46.80458 -23.18916,-46.80571 -23.18984,-46.80722 -23.19003,-46.80784 -23.18985,-46.81015 -23.18685,-46.81095 -23.18679,-46.81261 -23.18822,-46.81347 -23.18851,-46.81522 -23.18701,-46.81782 -23.18605,-46.81795 -23.18398,-46.82049 -23.18295,-46.82165 -23.18142,-46.82232 -23.18144,-46.82334 -23.1823,-46.82497 -23.18183,-46.8269 -23.18359,-46.82797 -23.18296,-46.82941 -23.18448,-46.83043 -23.18436,-46.82958 -23.18432,-46.82891 -23.18376,-46.82851 -23.18158,-46.82868 -23.18001,-46.82773 -23.17929,-46.82608 -23.17675,-46.82419 -23.17237,-46.82078 -23.16828,-46.81386 -23.16362,-46.81154 -23.16319,-46.81094 -23.16339,-46.80939 -23.16284,-46.80698 -23.163,-46.80692 -23.16364,-46.80866 -23.16638,-46.80848 -23.16759,-46.80239 -23.16228,-46.80143 -23.16198,-46.80037 -23.16233,-46.79922 -23.16571,-46.79697 -23.16864,-46.79586 -23.16886,-46.79317 -23.17031,-46.79338 -23.17161,-46.79284 -23.17443,-46.79395 -23.17614,-46.79279 -23.17873,-46.79315 -23.18058,-46.79273 -23.18122,-46.79101 -23.18176,-46.79066 -23.18276,-46.79224 -23.18665,-46.79707 -23.18702,-46.79916 -23.18795,-46.80046 -23.18633,-46.80203 -23.18583)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'ivoturucaia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Jardim Botânico', 'jardim-botanico', 'sp-jundiai-jardim-botanico', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.90151 -23.16735,-46.89735 -23.17293,-46.89508 -23.17408,-46.89859 -23.17539,-46.90083 -23.17388,-46.90169 -23.17218,-46.90179 -23.17253,-46.90228 -23.17228,-46.90243 -23.17149,-46.90866 -23.16303,-46.90396 -23.16147,-46.90151 -23.16735)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'jardim-botanico'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Jardim do Lago', 'jardim-do-lago', 'sp-jundiai-jardim-do-lago', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85417 -23.22322,-46.85382 -23.2244,-46.85551 -23.2241,-46.85525 -23.22641,-46.85579 -23.22838,-46.85682 -23.22803,-46.85706 -23.22862,-46.8605 -23.23138,-46.86385 -23.22953,-46.87001 -23.22235,-46.8703 -23.22153,-46.87021 -23.21866,-46.87191 -23.21753,-46.87224 -23.21688,-46.873 -23.21361,-46.87303 -23.21059,-46.8715 -23.20982,-46.8717 -23.20961,-46.87098 -23.20899,-46.87011 -23.2093,-46.86961 -23.2104,-46.86874 -23.21108,-46.86637 -23.20839,-46.86488 -23.20681,-46.86398 -23.20749,-46.86319 -23.20753,-46.86249 -23.20935,-46.85821 -23.2133,-46.85668 -23.21422,-46.85575 -23.21582,-46.85582 -23.21772,-46.8554 -23.2176,-46.8552 -23.21807,-46.85242 -23.21969,-46.85185 -23.22059,-46.85187 -23.22216,-46.8527 -23.22215,-46.8531 -23.22147,-46.85319 -23.22275,-46.85417 -23.22322)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'jardim-do-lago'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Jardim Pacaembu', 'jardim-pacaembu', 'sp-jundiai-jardim-pacaembu', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86166 -23.19035,-46.86554 -23.18879,-46.86841 -23.18866,-46.86934 -23.18827,-46.87005 -23.18694,-46.86902 -23.18583,-46.8696 -23.18595,-46.86981 -23.18482,-46.86602 -23.18456,-46.86626 -23.18424,-46.86698 -23.18435,-46.86734 -23.18135,-46.86627 -23.1814,-46.86419 -23.1793,-46.86343 -23.17913,-46.86064 -23.17822,-46.86003 -23.18091,-46.85913 -23.18148,-46.85784 -23.18151,-46.85655 -23.18261,-46.85773 -23.18343,-46.85426 -23.18504,-46.85463 -23.18712,-46.85681 -23.19004,-46.85796 -23.191,-46.86074 -23.19106,-46.86166 -23.19035)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'jardim-pacaembu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Jundiaí Mirim', 'jundiai-mirim', 'sp-jundiai-jundiai-mirim', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87274 -23.1529,-46.86853 -23.15435,-46.86939 -23.15631,-46.86746 -23.15711,-46.86679 -23.15681,-46.86623 -23.15759,-46.87024 -23.15954,-46.87259 -23.16175,-46.87462 -23.16009,-46.87692 -23.15979,-46.87758 -23.15606,-46.8774 -23.15189,-46.87906 -23.15008,-46.87832 -23.14945,-46.87706 -23.15053,-46.87366 -23.14411,-46.87329 -23.13938,-46.87177 -23.13924,-46.87102 -23.13699,-46.86717 -23.13564,-46.8663 -23.13546,-46.86512 -23.13456,-46.86259 -23.13444,-46.86055 -23.13553,-46.8601 -23.13613,-46.85817 -23.13615,-46.85759 -23.13858,-46.85941 -23.1398,-46.85822 -23.1429,-46.86249 -23.14345,-46.86249 -23.14571,-46.86511 -23.14535,-46.86609 -23.14858,-46.86498 -23.14814,-46.86437 -23.14841,-46.86372 -23.14818,-46.86317 -23.14858,-46.86388 -23.15216,-46.86655 -23.1519,-46.8695 -23.1507,-46.87131 -23.15144,-46.87274 -23.1529)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'jundiai-mirim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Malota', 'malota', 'sp-jundiai-malota', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.90552 -23.22455,-46.92048 -23.21323,-46.91927 -23.21117,-46.91844 -23.20821,-46.91619 -23.2044,-46.91218 -23.20702,-46.90979 -23.20802,-46.90872 -23.20607,-46.90796 -23.20627,-46.90749 -23.20762,-46.90753 -23.20859,-46.90504 -23.20814,-46.90428 -23.20898,-46.90279 -23.20814,-46.9013 -23.21023,-46.89788 -23.20726,-46.89619 -23.20842,-46.8995 -23.21226,-46.89785 -23.21452,-46.89594 -23.21434,-46.8949 -23.21876,-46.8974 -23.22039,-46.89711 -23.22162,-46.89623 -23.22274,-46.89722 -23.22363,-46.89807 -23.22369,-46.89895 -23.22501,-46.89884 -23.22574,-46.9011 -23.22564,-46.90241 -23.22688,-46.90552 -23.22455)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'malota'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Marco Leite', 'marco-leite', 'sp-jundiai-marco-leite', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88875 -23.15566,-46.87747 -23.15335,-46.87758 -23.15606,-46.8767 -23.16127,-46.87821 -23.16529,-46.87787 -23.16633,-46.87799 -23.16818,-46.88059 -23.1703,-46.88209 -23.16967,-46.88376 -23.17106,-46.88482 -23.17137,-46.88521 -23.17084,-46.8882 -23.16746,-46.88748 -23.16621,-46.88671 -23.16586,-46.8867 -23.16456,-46.88735 -23.16354,-46.89057 -23.16215,-46.89184 -23.15887,-46.8921 -23.15707,-46.89485 -23.15762,-46.89181 -23.15632,-46.88875 -23.15566)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'marco-leite'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Maringá', 'maringa', 'sp-jundiai-maringa', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87764 -23.22971,-46.87794 -23.23053,-46.88406 -23.23147,-46.88422 -23.23312,-46.88597 -23.23507,-46.88787 -23.23824,-46.89419 -23.23304,-46.8922 -23.233,-46.89 -23.23215,-46.88889 -23.22897,-46.8875 -23.22908,-46.88622 -23.22865,-46.88607 -23.22798,-46.88677 -23.22572,-46.88808 -23.22367,-46.88919 -23.22294,-46.89314 -23.21561,-46.89547 -23.2119,-46.89288 -23.21047,-46.88575 -23.2149,-46.88344 -23.21675,-46.87609 -23.22505,-46.87416 -23.22872,-46.8746 -23.22918,-46.874 -23.23074,-46.87556 -23.22937,-46.87639 -23.23016,-46.87764 -23.22971)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'maringa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Mato Dentro', 'mato-dentro', 'sp-jundiai-mato-dentro', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86512 -23.13456,-46.8663 -23.13546,-46.87102 -23.13699,-46.87177 -23.13924,-46.87329 -23.13938,-46.87335 -23.13529,-46.87473 -23.13105,-46.87376 -23.1261,-46.87251 -23.12315,-46.87104 -23.12247,-46.86952 -23.12114,-46.86508 -23.12076,-46.86247 -23.11899,-46.85863 -23.11782,-46.85338 -23.11542,-46.85274 -23.11552,-46.85075 -23.11922,-46.85033 -23.11913,-46.84985 -23.11993,-46.84946 -23.11985,-46.84852 -23.12109,-46.84565 -23.12396,-46.84541 -23.12525,-46.84206 -23.12368,-46.83992 -23.12647,-46.83896 -23.12717,-46.8356 -23.12646,-46.83449 -23.12683,-46.83466 -23.12842,-46.83415 -23.13103,-46.83545 -23.1328,-46.83545 -23.13574,-46.84322 -23.13738,-46.84836 -23.1379,-46.84876 -23.13967,-46.84955 -23.14045,-46.85005 -23.1392,-46.85134 -23.13823,-46.85211 -23.13685,-46.854 -23.13545,-46.85487 -23.13539,-46.85723 -23.13611,-46.86005 -23.13614,-46.86215 -23.13451,-46.86512 -23.13456)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'mato-dentro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Medeiros', 'medeiros', 'sp-jundiai-medeiros', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.997 -23.19207,-46.99776 -23.19072,-46.99913 -23.18996,-46.99945 -23.18936,-47.00088 -23.18918,-47.00284 -23.18822,-47.00369 -23.18718,-47.00597 -23.18724,-47.00646 -23.18693,-47.00813 -23.18736,-47.00866 -23.18685,-47.00863 -23.1861,-47.00969 -23.1857,-47.01046 -23.18592,-47.01043 -23.18629,-47.01107 -23.18556,-47.01203 -23.18557,-47.01208 -23.18454,-47.01264 -23.18493,-47.01285 -23.18454,-47.01325 -23.1846,-47.0133 -23.18385,-47.01389 -23.18303,-47.01511 -23.18243,-47.0151 -23.18107,-47.01428 -23.1809,-47.01415 -23.17939,-47.01378 -23.17912,-47.01404 -23.17847,-47.01355 -23.17783,-47.01429 -23.17758,-47.01341 -23.17653,-47.01416 -23.17611,-47.01397 -23.17546,-47.01317 -23.17529,-47.01295 -23.1744,-47.01334 -23.17365,-47.01318 -23.17258,-47.01373 -23.17189,-47.01305 -23.17156,-47.0135 -23.17076,-47.0127 -23.17059,-47.01305 -23.16905,-47.01344 -23.16911,-47.0141 -23.16847,-47.01412 -23.16754,-47.01367 -23.16704,-47.01452 -23.16694,-47.01442 -23.16626,-47.015 -23.16531,-47.0151 -23.16606,-47.01554 -23.16595,-47.01576 -23.16451,-47.01666 -23.16452,-47.01901 -23.16324,-47.01968 -23.16347,-47.01999 -23.16253,-47.02142 -23.16233,-47.02148 -23.16178,-47.01251 -23.16408,-46.99778 -23.1711,-46.97245 -23.17978,-46.97098 -23.18084,-46.96972 -23.18343,-46.98704 -23.18968,-46.98965 -23.19137,-46.99406 -23.19522,-46.99424 -23.19473,-46.99458 -23.19477,-46.99468 -23.194,-46.997 -23.19207)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'medeiros'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Moisés', 'moises', 'sp-jundiai-moises', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.90796 -23.20627,-46.90872 -23.20607,-46.90979 -23.20802,-46.91218 -23.20702,-46.91619 -23.2044,-46.9158 -23.2037,-46.91294 -23.20215,-46.91069 -23.20034,-46.9093 -23.1986,-46.90869 -23.1972,-46.90623 -23.19426,-46.90716 -23.19207,-46.90683 -23.1917,-46.90625 -23.19214,-46.90566 -23.19197,-46.90159 -23.20285,-46.89989 -23.20536,-46.89788 -23.20726,-46.9013 -23.21023,-46.90279 -23.20814,-46.90428 -23.20898,-46.90504 -23.20814,-46.90753 -23.20859,-46.90749 -23.20745,-46.90796 -23.20627)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'moises'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Nambi', 'nambi', 'sp-jundiai-nambi', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87377 -23.18979,-46.87426 -23.18966,-46.87406 -23.18932,-46.8693 -23.18827,-46.86749 -23.18892,-46.86554 -23.18879,-46.86411 -23.18915,-46.86074 -23.19106,-46.85841 -23.19105,-46.85542 -23.192,-46.85412 -23.19143,-46.85238 -23.19222,-46.8498 -23.19576,-46.85106 -23.19837,-46.85422 -23.20086,-46.8529 -23.20096,-46.85023 -23.20235,-46.84241 -23.20161,-46.84159 -23.20215,-46.84145 -23.20285,-46.84751 -23.20285,-46.85903 -23.20449,-46.86131 -23.20411,-46.86822 -23.19971,-46.87001 -23.19815,-46.87454 -23.19189,-46.87376 -23.19129,-46.87377 -23.18979)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'nambi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Nova Odessa', 'nova-odessa', 'sp-jundiai-nova-odessa', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.82431 -23.16126,-46.82687 -23.16115,-46.82828 -23.16031,-46.82994 -23.15997,-46.83038 -23.1583,-46.83157 -23.15644,-46.83363 -23.15432,-46.83337 -23.15338,-46.83509 -23.15384,-46.83525 -23.15309,-46.83679 -23.15388,-46.83749 -23.14922,-46.83905 -23.14911,-46.83891 -23.14749,-46.8378 -23.14672,-46.8352 -23.14723,-46.83438 -23.14705,-46.83349 -23.1479,-46.83264 -23.14816,-46.83262 -23.14857,-46.83164 -23.14818,-46.83135 -23.14745,-46.82936 -23.14716,-46.82867 -23.14665,-46.82876 -23.14629,-46.82791 -23.14645,-46.82674 -23.14775,-46.82457 -23.14857,-46.82445 -23.14939,-46.82402 -23.14938,-46.82376 -23.15001,-46.8226 -23.14908,-46.82167 -23.14919,-46.82187 -23.14948,-46.81944 -23.15144,-46.8177 -23.1537,-46.81317 -23.15646,-46.81218 -23.15834,-46.81159 -23.16057,-46.81154 -23.16319,-46.81386 -23.16362,-46.81758 -23.16596,-46.81955 -23.16403,-46.82104 -23.16359,-46.82431 -23.16126)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'nova-odessa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Novo Horizonte', 'novo-horizonte', 'sp-jundiai-novo-horizonte', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.97839 -23.14709,-46.97981 -23.14831,-46.9803 -23.14767,-46.98093 -23.14806,-46.98171 -23.14689,-46.98586 -23.14359,-46.98663 -23.14324,-46.98925 -23.14327,-46.98741 -23.14631,-46.98745 -23.14679,-46.99272 -23.14758,-46.99578 -23.14756,-47.00448 -23.14605,-47.00568 -23.14689,-47.00685 -23.14891,-47.00711 -23.14874,-47.01153 -23.15171,-47.01375 -23.15244,-47.01621 -23.15101,-47.01723 -23.14899,-47.02038 -23.14941,-47.02342 -23.14844,-47.02249 -23.14736,-47.02187 -23.1478,-47.02081 -23.1477,-47.01557 -23.14468,-47.01212 -23.13902,-47.01085 -23.13909,-47.01081 -23.13755,-47.0103 -23.13718,-47.01014 -23.13633,-47.00846 -23.13629,-47.00655 -23.13478,-47.00456 -23.13559,-47.00328 -23.13541,-47.00268 -23.13616,-47.00169 -23.13607,-47.00111 -23.13697,-46.99991 -23.13756,-46.99731 -23.1364,-46.9962 -23.13706,-46.9935 -23.13686,-46.99229 -23.1361,-46.98956 -23.13542,-46.98927 -23.1369,-46.98739 -23.13702,-46.98642 -23.13669,-46.98515 -23.13728,-46.9845 -23.136,-46.98336 -23.13751,-46.98162 -23.1388,-46.98274 -23.14138,-46.98259 -23.14186,-46.98011 -23.14343,-46.97842 -23.14354,-46.97763 -23.14411,-46.9768 -23.14579,-46.97839 -23.14709)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'novo-horizonte'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Parque Centenário', 'parque-centenario', 'sp-jundiai-parque-centenario', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.91694 -23.14043,-46.92086 -23.13669,-46.91774 -23.13375,-46.91579 -23.1348,-46.91351 -23.1368,-46.9105 -23.13806,-46.90949 -23.13888,-46.9057 -23.14463,-46.90501 -23.14957,-46.90305 -23.15253,-46.9026 -23.15391,-46.91255 -23.15451,-46.91495 -23.14822,-46.91477 -23.14403,-46.91694 -23.14043)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'parque-centenario'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Parque Industrial', 'parque-industrial', 'sp-jundiai-parque-industrial', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.00524 -23.16766,-47.01372 -23.16364,-47.02148 -23.16178,-47.02186 -23.16066,-47.0215 -23.15959,-47.02219 -23.15893,-47.02229 -23.15813,-47.02333 -23.15764,-47.02309 -23.15688,-47.02365 -23.15547,-47.02326 -23.15488,-47.02349 -23.1539,-47.02314 -23.15383,-47.0233 -23.15329,-47.02293 -23.153,-47.02318 -23.15201,-47.02386 -23.15206,-47.0236 -23.15112,-47.02435 -23.15086,-47.02436 -23.1505,-47.02366 -23.15017,-47.02342 -23.14844,-47.02038 -23.14941,-47.01723 -23.14899,-47.01678 -23.15034,-47.01375 -23.15244,-47.01153 -23.15171,-47.00711 -23.14874,-47.00685 -23.14891,-47.00568 -23.14689,-47.00448 -23.14605,-46.99627 -23.14753,-46.99045 -23.14731,-46.98989 -23.14953,-46.98774 -23.14954,-46.9878 -23.15316,-46.9927 -23.15312,-46.99111 -23.17335,-46.99822 -23.17092,-47.00524 -23.16766)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'parque-industrial'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Pinheirinho', 'pinheirinho', 'sp-jundiai-pinheirinho', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.90872 -23.13254,-46.90791 -23.12979,-46.90314 -23.1287,-46.89845 -23.12479,-46.89562 -23.12711,-46.89252 -23.12566,-46.89245 -23.1261,-46.89068 -23.1264,-46.89024 -23.12634,-46.89017 -23.12577,-46.88912 -23.12589,-46.88623 -23.12769,-46.88443 -23.12945,-46.88259 -23.12892,-46.88018 -23.12574,-46.87806 -23.12784,-46.87539 -23.12635,-46.87376 -23.1261,-46.87473 -23.1312,-46.87335 -23.13529,-46.87356 -23.14377,-46.87706 -23.15053,-46.87832 -23.14945,-46.87906 -23.15008,-46.8774 -23.15189,-46.87747 -23.15335,-46.89181 -23.15632,-46.90175 -23.1607,-46.90866 -23.16303,-46.90981 -23.16115,-46.91255 -23.15451,-46.9026 -23.15391,-46.90305 -23.15253,-46.90522 -23.14905,-46.9057 -23.14463,-46.90909 -23.13942,-46.90883 -23.13911,-46.90993 -23.13791,-46.90987 -23.13709,-46.90896 -23.1357,-46.90872 -23.13254)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'pinheirinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Ponte Alta', 'ponte-alta', 'sp-jundiai-ponte-alta', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.83522 -23.17129,-46.83935 -23.16537,-46.8399 -23.16403,-46.84339 -23.16214,-46.84386 -23.16092,-46.84345 -23.15962,-46.84367 -23.1578,-46.8423 -23.15731,-46.84176 -23.15594,-46.83901 -23.15547,-46.8397 -23.15484,-46.83525 -23.15309,-46.83509 -23.15384,-46.83337 -23.15338,-46.83363 -23.15432,-46.83157 -23.15644,-46.83038 -23.1583,-46.82979 -23.16008,-46.82828 -23.16031,-46.82687 -23.16115,-46.82431 -23.16126,-46.82104 -23.16359,-46.81993 -23.16382,-46.819 -23.16477,-46.81867 -23.16469,-46.81758 -23.16596,-46.82038 -23.16802,-46.82383 -23.17175,-46.82608 -23.17675,-46.82773 -23.17929,-46.82864 -23.17992,-46.8287 -23.18316,-46.82967 -23.18435,-46.83177 -23.18405,-46.83316 -23.18427,-46.83667 -23.18278,-46.83768 -23.18115,-46.83619 -23.18055,-46.83641 -23.17932,-46.83556 -23.17877,-46.83532 -23.17647,-46.83457 -23.1752,-46.83441 -23.17417,-46.83522 -23.17129)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'ponte-alta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Ponte São João', 'ponte-sao-joao', 'sp-jundiai-ponte-sao-joao', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87087 -23.17312,-46.87042 -23.1758,-46.86996 -23.17649,-46.87082 -23.1777,-46.86984 -23.17899,-46.87041 -23.1794,-46.87054 -23.18196,-46.8702 -23.18189,-46.86964 -23.18426,-46.86898 -23.18451,-46.86899 -23.18489,-46.86981 -23.18482,-46.8696 -23.18595,-46.86902 -23.18583,-46.87005 -23.18694,-46.8692 -23.18817,-46.87412 -23.18938,-46.8737 -23.19107,-46.87454 -23.19189,-46.87862 -23.18613,-46.88104 -23.18178,-46.88272 -23.18028,-46.88616 -23.17823,-46.88344 -23.17924,-46.88009 -23.17761,-46.87939 -23.17762,-46.87855 -23.17709,-46.8789 -23.17617,-46.87578 -23.17506,-46.87713 -23.17267,-46.87461 -23.17111,-46.87214 -23.17088,-46.87087 -23.17312)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'ponte-sao-joao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Poste', 'poste', 'sp-jundiai-poste', true, 48)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.97477 -23.14067,-46.97754 -23.13813,-46.9808 -23.12972,-46.97866 -23.13001,-46.97681 -23.132,-46.97561 -23.13051,-46.97355 -23.12954,-46.97179 -23.12955,-46.9713 -23.13066,-46.97082 -23.13089,-46.96829 -23.13108,-46.96774 -23.12933,-46.96603 -23.12652,-46.96449 -23.12574,-46.96391 -23.12503,-46.96257 -23.12472,-46.96171 -23.12509,-46.96054 -23.12569,-46.95728 -23.12566,-46.95453 -23.12737,-46.95279 -23.1267,-46.95153 -23.12897,-46.95865 -23.13779,-46.95917 -23.13774,-46.95905 -23.13888,-46.96038 -23.13949,-46.96087 -23.14281,-46.96201 -23.14254,-46.96452 -23.1437,-46.96723 -23.14352,-46.96686 -23.14431,-46.96581 -23.14499,-46.96638 -23.14533,-46.97477 -23.14067)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'poste'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Pracatú', 'pracatu', 'sp-jundiai-pracatu', true, 49)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.90241 -23.22688,-46.9011 -23.22564,-46.89884 -23.22574,-46.89895 -23.22501,-46.89807 -23.22369,-46.89722 -23.22363,-46.89623 -23.22274,-46.89711 -23.22162,-46.8974 -23.22039,-46.8949 -23.21876,-46.89557 -23.21519,-46.89594 -23.21434,-46.89785 -23.21452,-46.8995 -23.21226,-46.89619 -23.20842,-46.89288 -23.21047,-46.89547 -23.2119,-46.88919 -23.22294,-46.88801 -23.22376,-46.88606 -23.22719,-46.88622 -23.22865,-46.8875 -23.22908,-46.88889 -23.22897,-46.89 -23.23215,-46.8922 -23.233,-46.89419 -23.23304,-46.90241 -23.22688)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'pracatu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Retiro', 'retiro', 'sp-jundiai-retiro', true, 50)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.90596 -23.18922,-46.90976 -23.1826,-46.90993 -23.18294,-46.91337 -23.17939,-46.92372 -23.17129,-46.92022 -23.16942,-46.91617 -23.173,-46.90627 -23.17534,-46.90637 -23.17646,-46.90559 -23.1781,-46.90567 -23.17968,-46.90239 -23.18123,-46.89877 -23.18491,-46.89747 -23.18725,-46.89975 -23.18764,-46.90015 -23.18829,-46.90005 -23.18945,-46.90254 -23.18964,-46.90462 -23.19067,-46.90564 -23.19019,-46.90596 -23.18922)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'retiro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Rio Acima', 'rio-acima', 'sp-jundiai-rio-acima', true, 51)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.89263 -23.10915,-46.89145 -23.10776,-46.89028 -23.10529,-46.8896 -23.10251,-46.88849 -23.10171,-46.88673 -23.10116,-46.88497 -23.10332,-46.87866 -23.09999,-46.87548 -23.10453,-46.87537 -23.10583,-46.87324 -23.10636,-46.87232 -23.10848,-46.87029 -23.11023,-46.86706 -23.10824,-46.86025 -23.10528,-46.85978 -23.10659,-46.85997 -23.10868,-46.85653 -23.10755,-46.84928 -23.10847,-46.85065 -23.11272,-46.85368 -23.11563,-46.85863 -23.11782,-46.86247 -23.11899,-46.86523 -23.12081,-46.86963 -23.12119,-46.87104 -23.12247,-46.87265 -23.12327,-46.87376 -23.1261,-46.87539 -23.12635,-46.87806 -23.12784,-46.88018 -23.12574,-46.88259 -23.12892,-46.88443 -23.12945,-46.88623 -23.12769,-46.88912 -23.12589,-46.89017 -23.12577,-46.89024 -23.12634,-46.89068 -23.1264,-46.89245 -23.1261,-46.89252 -23.12566,-46.89562 -23.12711,-46.89845 -23.12479,-46.90314 -23.1287,-46.90756 -23.12969,-46.90791 -23.12979,-46.90754 -23.12773,-46.9084 -23.12671,-46.90742 -23.12621,-46.90728 -23.12536,-46.90814 -23.12083,-46.90925 -23.11977,-46.91204 -23.11845,-46.91237 -23.11468,-46.91025 -23.11577,-46.90732 -23.11416,-46.90504 -23.11652,-46.90332 -23.1175,-46.90172 -23.11735,-46.89942 -23.11806,-46.89909 -23.11769,-46.89922 -23.11531,-46.89875 -23.11436,-46.8971 -23.11605,-46.89592 -23.11643,-46.8965 -23.11566,-46.89644 -23.11457,-46.89353 -23.11099,-46.89263 -23.10915)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'rio-acima'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Rio das Pedras', 'rio-das-pedras', 'sp-jundiai-rio-das-pedras', true, 52)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.00894 -23.20361,-47.01852 -23.21467,-47.02339 -23.21929,-47.02418 -23.21789,-47.02353 -23.21681,-47.02386 -23.21645,-47.02373 -23.21589,-47.02431 -23.21539,-47.02422 -23.21406,-47.02505 -23.21273,-47.02462 -23.21096,-47.02507 -23.20934,-47.02554 -23.20799,-47.02607 -23.20758,-47.02739 -23.20791,-47.02826 -23.20711,-47.02865 -23.20541,-47.02819 -23.20505,-47.02822 -23.2045,-47.02864 -23.2044,-47.0285 -23.20386,-47.02887 -23.20332,-47.02775 -23.20244,-47.02771 -23.20181,-47.02718 -23.20196,-47.02734 -23.2013,-47.02684 -23.2013,-47.02684 -23.20088,-47.02608 -23.20097,-47.02497 -23.20024,-47.02581 -23.19943,-47.0252 -23.19889,-47.0248 -23.19733,-47.02415 -23.19759,-47.02383 -23.19653,-47.02322 -23.19638,-47.02316 -23.19495,-47.02129 -23.19206,-47.02148 -23.19135,-47.01866 -23.19236,-47.01816 -23.19215,-47.01788 -23.19259,-47.01751 -23.19208,-47.01605 -23.19209,-47.01564 -23.19175,-47.01537 -23.19233,-47.0148 -23.19213,-47.01423 -23.19256,-47.01394 -23.19206,-47.01389 -23.1913,-47.01178 -23.19191,-47.01173 -23.1914,-47.01103 -23.19124,-47.01134 -23.19072,-47.01069 -23.19084,-47.01034 -23.19026,-47.00872 -23.18989,-47.00811 -23.1878,-47.00866 -23.18685,-47.0078 -23.18738,-47.00646 -23.18693,-47.00597 -23.18724,-47.00405 -23.18703,-47.00284 -23.18822,-47.00088 -23.18918,-46.99945 -23.18936,-46.99913 -23.18996,-46.99776 -23.19072,-46.99723 -23.192,-46.99534 -23.19331,-46.99465 -23.19404,-46.99458 -23.19477,-46.99424 -23.19473,-46.99406 -23.19522,-46.99819 -23.19875,-47.00642 -23.20192,-47.00894 -23.20361)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'rio-das-pedras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Roseira', 'roseira', 'sp-jundiai-roseira', true, 53)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79508 -23.1221,-46.79624 -23.12436,-46.79793 -23.12485,-46.79852 -23.12542,-46.79969 -23.12921,-46.79974 -23.1313,-46.8029 -23.13246,-46.80413 -23.13448,-46.80568 -23.13496,-46.80835 -23.13843,-46.80628 -23.14436,-46.80616 -23.14577,-46.80662 -23.14658,-46.80771 -23.14667,-46.81006 -23.14475,-46.8109 -23.14455,-46.81953 -23.14792,-46.82167 -23.14919,-46.8226 -23.14908,-46.82376 -23.15001,-46.82402 -23.14938,-46.82445 -23.14939,-46.82457 -23.14857,-46.82674 -23.14775,-46.82791 -23.14645,-46.82708 -23.14634,-46.82715 -23.14548,-46.82626 -23.14535,-46.82625 -23.1425,-46.82686 -23.14027,-46.8262 -23.13936,-46.8258 -23.13768,-46.82347 -23.13651,-46.82342 -23.13524,-46.82288 -23.1346,-46.82119 -23.1347,-46.81957 -23.13133,-46.81669 -23.12745,-46.81466 -23.12597,-46.81464 -23.12545,-46.81553 -23.12509,-46.81653 -23.12403,-46.81613 -23.12359,-46.81672 -23.12217,-46.81908 -23.1217,-46.81971 -23.11985,-46.82239 -23.11766,-46.82348 -23.11579,-46.82241 -23.11425,-46.81993 -23.11377,-46.81895 -23.11246,-46.81909 -23.11139,-46.81856 -23.11068,-46.81863 -23.10984,-46.81626 -23.10707,-46.81703 -23.10626,-46.81678 -23.10601,-46.81622 -23.10638,-46.81455 -23.10612,-46.8125 -23.10682,-46.81181 -23.10663,-46.81073 -23.10428,-46.80697 -23.10274,-46.80488 -23.10097,-46.80312 -23.10108,-46.80142 -23.10226,-46.79921 -23.10257,-46.79594 -23.1008,-46.79438 -23.10117,-46.7926 -23.10284,-46.79263 -23.10326,-46.79526 -23.10666,-46.79552 -23.10771,-46.79528 -23.10957,-46.79656 -23.11044,-46.79685 -23.11109,-46.79351 -23.11152,-46.79193 -23.11239,-46.79139 -23.11362,-46.79222 -23.11633,-46.79239 -23.11855,-46.79461 -23.12086,-46.79508 -23.1221)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'roseira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Samambaia', 'samambaia', 'sp-jundiai-samambaia', true, 54)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.91275 -23.19036,-46.91156 -23.18767,-46.91015 -23.18841,-46.90688 -23.18867,-46.90566 -23.19197,-46.90625 -23.19214,-46.90677 -23.19169,-46.90715 -23.19194,-46.90623 -23.19426,-46.90869 -23.1972,-46.90918 -23.19841,-46.91058 -23.20025,-46.91294 -23.20215,-46.9158 -23.2037,-46.91661 -23.20528,-46.91743 -23.20325,-46.91813 -23.20337,-46.91875 -23.20176,-46.92085 -23.20094,-46.92008 -23.20012,-46.92131 -23.19666,-46.91894 -23.19612,-46.91918 -23.1954,-46.91773 -23.1949,-46.91756 -23.19413,-46.91627 -23.19297,-46.91514 -23.18936,-46.91284 -23.19058,-46.91275 -23.19036)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'samambaia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Santa Gertrudes', 'santa-gertrudes', 'sp-jundiai-santa-gertrudes', true, 55)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.84956 -23.2496,-46.84989 -23.25089,-46.85138 -23.25268,-46.852 -23.25433,-46.85429 -23.25588,-46.85541 -23.25573,-46.85608 -23.25789,-46.85702 -23.25728,-46.8584 -23.25717,-46.8588 -23.25466,-46.86178 -23.25372,-46.86212 -23.25224,-46.86314 -23.25185,-46.86285 -23.2512,-46.86405 -23.24917,-46.86383 -23.24896,-46.86186 -23.25002,-46.86055 -23.25051,-46.8609 -23.25001,-46.85904 -23.24795,-46.85286 -23.24338,-46.85248 -23.24364,-46.85178 -23.24298,-46.85135 -23.24346,-46.85138 -23.24416,-46.84858 -23.24531,-46.84956 -23.2496)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'santa-gertrudes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'São Camilo', 'sao-camilo', 'sp-jundiai-sao-camilo', true, 56)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86932 -23.17335,-46.86917 -23.17288,-46.86798 -23.17219,-46.86548 -23.17245,-46.86444 -23.17083,-46.86225 -23.17058,-46.86032 -23.17104,-46.86 -23.17058,-46.8579 -23.17085,-46.85625 -23.17009,-46.85839 -23.17364,-46.85821 -23.1767,-46.85994 -23.17747,-46.86098 -23.17848,-46.86419 -23.1793,-46.86627 -23.1814,-46.86699 -23.18126,-46.86734 -23.18135,-46.86698 -23.18435,-46.86626 -23.18424,-46.86602 -23.18456,-46.86899 -23.18489,-46.86902 -23.18436,-46.86964 -23.18426,-46.8702 -23.18189,-46.87054 -23.18196,-46.87041 -23.1794,-46.86984 -23.17899,-46.87082 -23.1777,-46.86996 -23.17649,-46.87071 -23.17465,-46.8707 -23.17314,-46.87018 -23.17283,-46.86977 -23.17357,-46.86932 -23.17335)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'sao-camilo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'São José da Pedra Santa', 'sao-jose-da-pedra-santa', 'sp-jundiai-sao-jose-da-pedra-santa', true, 57)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.91475 -23.11027,-46.91536 -23.10858,-46.91526 -23.10753,-46.91432 -23.10614,-46.91573 -23.10432,-46.9155 -23.10272,-46.91477 -23.10173,-46.91122 -23.10002,-46.9102 -23.09874,-46.90982 -23.09671,-46.90924 -23.0957,-46.90861 -23.09539,-46.90566 -23.09523,-46.90431 -23.09594,-46.90004 -23.096,-46.89892 -23.09732,-46.89873 -23.09918,-46.89791 -23.09983,-46.89283 -23.09885,-46.89236 -23.09807,-46.89244 -23.09552,-46.89203 -23.09753,-46.89021 -23.09999,-46.88963 -23.10276,-46.89028 -23.10529,-46.89145 -23.10776,-46.89589 -23.11424,-46.89644 -23.11457,-46.8965 -23.11566,-46.89592 -23.11643,-46.8971 -23.11605,-46.89875 -23.11436,-46.89922 -23.11531,-46.8993 -23.11803,-46.90172 -23.11735,-46.90332 -23.1175,-46.90504 -23.11652,-46.90732 -23.11416,-46.90946 -23.11507,-46.91007 -23.11572,-46.91094 -23.11565,-46.91237 -23.11468,-46.91475 -23.11027)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'sao-jose-da-pedra-santa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Tamoio', 'tamoio', 'sp-jundiai-tamoio', true, 58)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85101 -23.19405,-46.85238 -23.19222,-46.85412 -23.19143,-46.85542 -23.192,-46.85832 -23.19124,-46.85681 -23.19004,-46.85463 -23.18712,-46.85426 -23.18504,-46.85336 -23.18531,-46.85156 -23.18728,-46.84801 -23.18828,-46.84693 -23.18601,-46.84695 -23.18519,-46.84597 -23.18546,-46.8438 -23.1847,-46.84041 -23.18288,-46.83813 -23.18116,-46.83778 -23.18085,-46.83667 -23.18278,-46.83276 -23.18438,-46.83637 -23.18966,-46.84023 -23.19309,-46.84223 -23.19321,-46.84594 -23.1919,-46.84683 -23.19246,-46.84811 -23.19474,-46.8498 -23.19576,-46.85101 -23.19405)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'tamoio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Tarumã', 'taruma', 'sp-jundiai-taruma', true, 59)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87018 -23.17283,-46.87087 -23.17312,-46.87177 -23.172,-46.8724 -23.17005,-46.87295 -23.17038,-46.87298 -23.16984,-46.87256 -23.16952,-46.87293 -23.16835,-46.87787 -23.16653,-46.87821 -23.16529,-46.87674 -23.16163,-46.87692 -23.15979,-46.87462 -23.16009,-46.87259 -23.16175,-46.86935 -23.15906,-46.86569 -23.15732,-46.8652 -23.15809,-46.86469 -23.15895,-46.86308 -23.16543,-46.86238 -23.16669,-46.8598 -23.16679,-46.8604 -23.16854,-46.86004 -23.17094,-46.86225 -23.17058,-46.864 -23.17074,-46.8647 -23.17113,-46.86548 -23.17245,-46.86687 -23.17212,-46.86843 -23.1723,-46.86977 -23.17357,-46.87018 -23.17283)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'taruma'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Terra Nova', 'terra-nova', 'sp-jundiai-terra-nova', true, 60)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87777 -23.24823,-46.88309 -23.24215,-46.88777 -23.23807,-46.88597 -23.23507,-46.88422 -23.23312,-46.88396 -23.23139,-46.87794 -23.23053,-46.87764 -23.22971,-46.87639 -23.23016,-46.87556 -23.22937,-46.87407 -23.23082,-46.8746 -23.22918,-46.87416 -23.22872,-46.86971 -23.23752,-46.86865 -23.243,-46.86609 -23.24838,-46.86585 -23.25026,-46.8673 -23.25558,-46.86717 -23.25809,-46.86855 -23.25694,-46.8708 -23.25378,-46.87265 -23.25267,-46.87777 -23.24823)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'terra-nova'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Tijuco Preto', 'tijuco-preto', 'sp-jundiai-tijuco-preto', true, 61)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86561 -23.26156,-46.86667 -23.25957,-46.86739 -23.2565,-46.86585 -23.25026,-46.8655 -23.25004,-46.86341 -23.25023,-46.86285 -23.2512,-46.86314 -23.25185,-46.86212 -23.25224,-46.86178 -23.25372,-46.8588 -23.25466,-46.8584 -23.25717,-46.85702 -23.25728,-46.85608 -23.25789,-46.85541 -23.25573,-46.85429 -23.25588,-46.852 -23.25433,-46.85138 -23.25268,-46.84989 -23.25089,-46.84872 -23.24648,-46.84879 -23.24531,-46.84663 -23.24555,-46.84208 -23.24872,-46.83961 -23.24916,-46.83873 -23.24994,-46.83778 -23.25185,-46.83611 -23.25407,-46.83593 -23.25734,-46.83685 -23.25884,-46.83906 -23.26072,-46.84137 -23.2667,-46.84607 -23.26672,-46.84754 -23.26884,-46.85145 -23.27126,-46.85314 -23.27294,-46.8537 -23.27274,-46.85408 -23.27306,-46.85903 -23.26728,-46.86608 -23.26254,-46.86561 -23.26156)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'tijuco-preto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Toca', 'toca', 'sp-jundiai-toca', true, 62)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.83349 -23.14789,-46.83449 -23.14701,-46.8352 -23.14723,-46.83806 -23.14662,-46.83733 -23.14446,-46.83577 -23.14266,-46.83562 -23.14074,-46.83453 -23.13881,-46.83435 -23.13738,-46.8354 -23.13594,-46.83557 -23.13444,-46.83539 -23.1326,-46.83415 -23.13103,-46.83474 -23.12731,-46.83403 -23.12612,-46.83303 -23.12519,-46.83107 -23.12202,-46.82925 -23.1213,-46.82824 -23.12044,-46.82558 -23.11674,-46.82337 -23.1161,-46.82239 -23.11766,-46.81971 -23.11985,-46.81908 -23.1217,-46.81672 -23.12217,-46.81613 -23.12359,-46.81653 -23.12403,-46.81553 -23.12509,-46.81464 -23.12545,-46.81466 -23.12597,-46.81669 -23.12745,-46.81957 -23.13133,-46.82098 -23.13461,-46.82152 -23.13486,-46.82288 -23.1346,-46.82342 -23.13524,-46.82347 -23.13651,-46.8258 -23.13768,-46.8262 -23.13936,-46.82686 -23.14027,-46.82625 -23.1425,-46.82626 -23.14535,-46.82715 -23.14548,-46.82708 -23.14634,-46.82876 -23.14629,-46.82867 -23.14665,-46.82936 -23.14716,-46.83135 -23.14745,-46.83164 -23.14818,-46.83262 -23.14857,-46.83264 -23.14816,-46.83349 -23.14789)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'toca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Torres de São José', 'torres-de-sao-jose', 'sp-jundiai-torres-de-sao-jose', true, 63)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.91297 -23.16567,-46.91651 -23.16782,-46.91901 -23.16394,-46.92106 -23.16342,-46.91809 -23.15529,-46.91843 -23.15457,-46.91768 -23.153,-46.91514 -23.15367,-46.91299 -23.15478,-46.91255 -23.15451,-46.90981 -23.16115,-46.90866 -23.16303,-46.91297 -23.16567)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'torres-de-sao-jose'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Traviú', 'traviu', 'sp-jundiai-traviu', true, 64)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.96391 -23.12503,-46.96626 -23.12675,-46.96774 -23.12933,-46.96829 -23.13108,-46.97082 -23.13089,-46.9713 -23.13066,-46.97179 -23.12955,-46.97355 -23.12954,-46.97561 -23.13051,-46.97681 -23.132,-46.97866 -23.13001,-46.98116 -23.12971,-46.98292 -23.12764,-46.992 -23.1196,-46.98924 -23.11845,-46.98716 -23.11982,-46.98527 -23.1201,-46.98469 -23.1212,-46.98408 -23.12137,-46.98227 -23.12108,-46.97884 -23.11939,-46.97773 -23.11974,-46.97562 -23.11914,-46.97552 -23.11758,-46.97593 -23.11628,-46.9757 -23.11527,-46.97477 -23.11418,-46.97424 -23.11241,-46.9737 -23.11187,-46.97078 -23.11127,-46.96711 -23.10974,-46.9633 -23.10994,-46.96177 -23.10932,-46.96018 -23.10946,-46.95645 -23.11574,-46.95279 -23.1267,-46.95453 -23.12737,-46.95728 -23.12566,-46.96054 -23.12569,-46.96257 -23.12472,-46.96391 -23.12503)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'traviu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Tulipas', 'tulipas', 'sp-jundiai-tulipas', true, 65)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.95744 -23.15935,-46.95704 -23.15978,-46.95836 -23.162,-46.96185 -23.16416,-46.96396 -23.1643,-46.96942 -23.16121,-46.97007 -23.15746,-46.97096 -23.15513,-46.97375 -23.15307,-46.97492 -23.15161,-46.97459 -23.1504,-46.97542 -23.14746,-46.97672 -23.14594,-46.97497 -23.14506,-46.97504 -23.1436,-46.97297 -23.14234,-46.9723 -23.14333,-46.97125 -23.14265,-46.96638 -23.14533,-46.96289 -23.14754,-46.96102 -23.14919,-46.95455 -23.15632,-46.95678 -23.15819,-46.95744 -23.15935)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'tulipas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Vale Azul', 'vale-azul', 'sp-jundiai-vale-azul', true, 66)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86353 -23.16362,-46.86469 -23.15895,-46.86569 -23.15732,-46.86623 -23.15759,-46.86679 -23.15681,-46.86746 -23.15711,-46.86939 -23.15631,-46.86853 -23.15435,-46.87274 -23.1529,-46.87131 -23.15144,-46.8695 -23.1507,-46.86655 -23.1519,-46.86389 -23.15216,-46.86098 -23.15362,-46.85874 -23.15367,-46.85738 -23.15308,-46.85536 -23.15296,-46.85594 -23.15544,-46.85646 -23.15608,-46.85547 -23.15628,-46.85463 -23.1573,-46.85413 -23.15931,-46.8523 -23.16039,-46.85253 -23.16171,-46.85162 -23.1636,-46.85184 -23.16463,-46.85268 -23.16546,-46.85327 -23.16776,-46.85442 -23.16937,-46.85623 -23.17016,-46.85637 -23.16992,-46.8579 -23.17085,-46.86 -23.17058,-46.8604 -23.16854,-46.8598 -23.16679,-46.86238 -23.16669,-46.86353 -23.16362)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'vale-azul'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Vianelo', 'vianelo', 'sp-jundiai-vianelo', true, 67)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88777 -23.20275,-46.89006 -23.20287,-46.89029 -23.20256,-46.89173 -23.20316,-46.89262 -23.20251,-46.88947 -23.19611,-46.88996 -23.19113,-46.88905 -23.19068,-46.88905 -23.19143,-46.88779 -23.19352,-46.88595 -23.19246,-46.8862 -23.19442,-46.88343 -23.19387,-46.88218 -23.19295,-46.88115 -23.19479,-46.88034 -23.19511,-46.88067 -23.19906,-46.88144 -23.19993,-46.88117 -23.20018,-46.88215 -23.20139,-46.88474 -23.20234,-46.88532 -23.20341,-46.88559 -23.20351,-46.88552 -23.2028,-46.88777 -23.20275)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'vianelo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Vila Arens', 'vila-arens', 'sp-jundiai-vila-arens', true, 68)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87487 -23.19208,-46.87454 -23.19189,-46.87001 -23.19815,-46.86539 -23.20159,-46.86555 -23.20187,-46.86653 -23.20147,-46.86782 -23.20397,-46.86988 -23.20321,-46.87246 -23.20034,-46.87425 -23.20233,-46.87456 -23.20358,-46.87561 -23.20343,-46.87579 -23.20427,-46.87654 -23.20372,-46.8768 -23.205,-46.87745 -23.20426,-46.87826 -23.20431,-46.87868 -23.20285,-46.87829 -23.20243,-46.88144 -23.19993,-46.88067 -23.19906,-46.8806 -23.19557,-46.87487 -23.19208)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'vila-arens'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Vila Militar', 'vila-militar', 'sp-jundiai-vila-militar', true, 69)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87162 -23.23371,-46.87416 -23.22872,-46.87328 -23.2282,-46.87366 -23.22752,-46.87354 -23.22562,-46.87485 -23.22376,-46.87507 -23.22249,-46.87428 -23.22028,-46.87154 -23.22057,-46.87088 -23.2186,-46.87031 -23.21847,-46.87027 -23.22174,-46.86365 -23.22972,-46.85923 -23.23184,-46.86069 -23.23222,-46.86113 -23.23289,-46.86212 -23.23323,-46.86426 -23.23067,-46.86528 -23.23038,-46.86663 -23.23103,-46.8684 -23.23083,-46.869 -23.2318,-46.86799 -23.23341,-46.86803 -23.23576,-46.8672 -23.23658,-46.86819 -23.237,-46.86949 -23.23834,-46.87162 -23.23371)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'vila-militar'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Vila Municipal', 'vila-municipal', 'sp-jundiai-vila-municipal', true, 70)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88787 -23.17786,-46.89322 -23.18267,-46.89705 -23.1787,-46.89782 -23.17714,-46.89859 -23.17539,-46.89508 -23.17408,-46.89142 -23.17525,-46.88745 -23.17749,-46.88787 -23.17786)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'vila-municipal'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Vila Progresso', 'vila-progresso', 'sp-jundiai-vila-progresso', true, 71)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86418 -23.20672,-46.86295 -23.20744,-46.8639 -23.20752,-46.86495 -23.20683,-46.86874 -23.21108,-46.86961 -23.2104,-46.87011 -23.2093,-46.87098 -23.20899,-46.8717 -23.20961,-46.8715 -23.20982,-46.87303 -23.21059,-46.87391 -23.2103,-46.87391 -23.21126,-46.87466 -23.21144,-46.87612 -23.20989,-46.87865 -23.2086,-46.8799 -23.20748,-46.87964 -23.20751,-46.88033 -23.20596,-46.87954 -23.20581,-46.87946 -23.20502,-46.87889 -23.20504,-46.87886 -23.2044,-46.87745 -23.20426,-46.8768 -23.205,-46.87654 -23.20372,-46.87579 -23.20427,-46.87561 -23.20343,-46.87461 -23.20364,-46.87425 -23.20233,-46.87246 -23.20034,-46.86988 -23.20321,-46.86782 -23.20397,-46.86653 -23.20147,-46.86555 -23.20187,-46.86539 -23.20159,-46.86366 -23.20273,-46.8638 -23.20653,-46.86418 -23.20672)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'vila-progresso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Vila Rami', 'vila-rami', 'sp-jundiai-vila-rami', true, 72)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87981 -23.22077,-46.88344 -23.21675,-46.88834 -23.21327,-46.88619 -23.2111,-46.88493 -23.20842,-46.88498 -23.20672,-46.88076 -23.20409,-46.87958 -23.20798,-46.87612 -23.20989,-46.87466 -23.21144,-46.87391 -23.21126,-46.87391 -23.2103,-46.87306 -23.21054,-46.87288 -23.2143,-46.87207 -23.21733,-46.87031 -23.21847,-46.87088 -23.2186,-46.87154 -23.22057,-46.87428 -23.22028,-46.87498 -23.2221,-46.87498 -23.22349,-46.87356 -23.22551,-46.87338 -23.22835,-46.87416 -23.22872,-46.87609 -23.22505,-46.87981 -23.22077)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'vila-rami'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Jundiaí', 'jundiai', 'Vila Rio Branco', 'vila-rio-branco', 'sp-jundiai-vila-rio-branco', true, 73)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'jundiai', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88431 -23.1789,-46.88616 -23.17823,-46.89142 -23.17525,-46.89508 -23.17408,-46.89238 -23.17125,-46.89427 -23.17004,-46.89291 -23.16895,-46.89108 -23.1682,-46.88765 -23.16817,-46.88482 -23.17137,-46.88308 -23.17059,-46.88209 -23.16967,-46.88103 -23.17032,-46.88038 -23.17017,-46.87806 -23.16829,-46.87787 -23.16653,-46.87293 -23.16835,-46.87256 -23.16952,-46.87298 -23.16984,-46.87295 -23.17038,-46.8724 -23.17005,-46.87214 -23.17088,-46.87461 -23.17111,-46.87713 -23.17267,-46.87578 -23.17506,-46.8789 -23.17617,-46.87855 -23.17709,-46.88344 -23.17924,-46.88431 -23.1789)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'jundiai' AND n.slug = 'vila-rio-branco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Mauá (3529401) — 14 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'maua', 'Mauá', '/maps/sp-maua.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP1 (Regiões de Planejamento)', 'rp1-regioes-de-planejamento', 'sp-maua-rp1-regioes-de-planejamento', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45068 -23.67351,-46.45521 -23.67268,-46.4566 -23.67114,-46.45657 -23.67247,-46.45962 -23.66937,-46.46845 -23.66367,-46.46825 -23.6629,-46.46551 -23.66387,-46.46364 -23.66236,-46.46227 -23.66215,-46.46072 -23.66238,-46.45817 -23.66417,-46.45569 -23.66467,-46.45389 -23.66437,-46.45243 -23.66253,-46.45139 -23.66245,-46.45061 -23.66321,-46.44934 -23.66356,-46.45014 -23.6644,-46.4466 -23.66543,-46.44618 -23.66691,-46.44749 -23.66997,-46.44717 -23.67461,-46.44804 -23.6746,-46.4487 -23.67405,-46.45068 -23.67351)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp1-regioes-de-planejamento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP10 (Regiões de Planejamento)', 'rp10-regioes-de-planejamento', 'sp-maua-rp10-regioes-de-planejamento', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43726 -23.68671,-46.43943 -23.68554,-46.43975 -23.6845,-46.44081 -23.68415,-46.4433 -23.6803,-46.44804 -23.6746,-46.44717 -23.67461,-46.44749 -23.66997,-46.44618 -23.66691,-46.44678 -23.66553,-46.44377 -23.66515,-46.44134 -23.66572,-46.44137 -23.66508,-46.43694 -23.66493,-46.43697 -23.66135,-46.43786 -23.65877,-46.43738 -23.65779,-46.43553 -23.65965,-46.43502 -23.6585,-46.43377 -23.65812,-46.43402 -23.65631,-46.43331 -23.65665,-46.43288 -23.65786,-46.43335 -23.65944,-46.43201 -23.65906,-46.43076 -23.66049,-46.43052 -23.66167,-46.43143 -23.66452,-46.43487 -23.6654,-46.43291 -23.66622,-46.43275 -23.6705,-46.43209 -23.67335,-46.43232 -23.67457,-46.43291 -23.67528,-46.4306 -23.6769,-46.43172 -23.67748,-46.43137 -23.67774,-46.43179 -23.67831,-46.43101 -23.67885,-46.42917 -23.67892,-46.42859 -23.67859,-46.4279 -23.6791,-46.43004 -23.68018,-46.43072 -23.68229,-46.43037 -23.68417,-46.43068 -23.68488,-46.43209 -23.68539,-46.43502 -23.68507,-46.43551 -23.68535,-46.43627 -23.68742,-46.43726 -23.68671)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp10-regioes-de-planejamento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP11 (Regiões de Planejamento)', 'rp11-regioes-de-planejamento', 'sp-maua-rp11-regioes-de-planejamento', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42316 -23.64571,-46.42291 -23.645,-46.4235 -23.64436,-46.42138 -23.64377,-46.42269 -23.64459,-46.42128 -23.6457,-46.41891 -23.6462,-46.41812 -23.64674,-46.41674 -23.64648,-46.41634 -23.64742,-46.414 -23.64888,-46.41462 -23.65101,-46.41436 -23.65175,-46.41516 -23.65248,-46.41309 -23.65372,-46.41048 -23.65396,-46.4093 -23.6547,-46.40912 -23.65553,-46.41297 -23.65683,-46.41508 -23.6585,-46.41493 -23.65897,-46.41941 -23.66188,-46.42176 -23.66093,-46.42261 -23.66136,-46.42297 -23.66019,-46.42357 -23.66022,-46.42642 -23.66209,-46.42715 -23.66261,-46.42912 -23.66287,-46.42977 -23.66181,-46.4294 -23.66095,-46.42994 -23.66115,-46.42991 -23.66243,-46.43115 -23.66474,-46.43164 -23.66471,-46.43048 -23.66093,-46.43201 -23.65906,-46.43335 -23.65944,-46.43288 -23.65786,-46.43319 -23.65689,-46.4349 -23.65543,-46.43315 -23.65422,-46.43308 -23.65342,-46.4324 -23.6546,-46.4305 -23.65254,-46.4289 -23.6531,-46.42785 -23.65305,-46.42514 -23.65202,-46.4239 -23.64998,-46.42316 -23.64571)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp11-regioes-de-planejamento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP12 (Regiões de Planejamento)', 'rp12-regioes-de-planejamento', 'sp-maua-rp12-regioes-de-planejamento', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41541 -23.67334,-46.41495 -23.67388,-46.41611 -23.67574,-46.41847 -23.67525,-46.41968 -23.67598,-46.41956 -23.67634,-46.42215 -23.67847,-46.42277 -23.67842,-46.42371 -23.67908,-46.4244 -23.67895,-46.426 -23.67764,-46.42712 -23.67768,-46.4279 -23.6791,-46.42859 -23.67859,-46.42917 -23.67892,-46.43101 -23.67885,-46.43179 -23.67831,-46.43137 -23.67774,-46.43172 -23.67748,-46.4306 -23.6769,-46.43291 -23.67528,-46.43232 -23.67457,-46.43209 -23.67335,-46.43275 -23.6705,-46.43291 -23.66622,-46.43487 -23.6654,-46.43115 -23.66474,-46.43026 -23.66297,-46.42991 -23.66243,-46.42994 -23.66115,-46.4294 -23.66095,-46.42974 -23.66199,-46.42902 -23.66287,-46.42715 -23.66261,-46.42357 -23.66022,-46.4229 -23.6602,-46.42266 -23.66133,-46.42176 -23.66093,-46.4212 -23.66133,-46.41964 -23.66434,-46.42031 -23.6661,-46.42002 -23.66624,-46.41962 -23.66564,-46.41846 -23.66581,-46.41951 -23.66727,-46.41597 -23.66512,-46.4151 -23.66531,-46.41652 -23.66608,-46.4145 -23.66815,-46.41438 -23.6708,-46.4149 -23.67199,-46.41468 -23.67261,-46.41541 -23.67334)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp12-regioes-de-planejamento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP13 (Regiões de Planejamento)', 'rp13-regioes-de-planejamento', 'sp-maua-rp13-regioes-de-planejamento', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41591 -23.68284,-46.41741 -23.68155,-46.41936 -23.68145,-46.4205 -23.67988,-46.42215 -23.67847,-46.41956 -23.67634,-46.41968 -23.67598,-46.41847 -23.67525,-46.41611 -23.67574,-46.41495 -23.67388,-46.41541 -23.67334,-46.41472 -23.67274,-46.4149 -23.67199,-46.41438 -23.6708,-46.4145 -23.66815,-46.41652 -23.66608,-46.4151 -23.66531,-46.41597 -23.66512,-46.41951 -23.66727,-46.41846 -23.66581,-46.41962 -23.66564,-46.42002 -23.66624,-46.42031 -23.6661,-46.41959 -23.66458,-46.4212 -23.66133,-46.41941 -23.66188,-46.41493 -23.65897,-46.41508 -23.6585,-46.41297 -23.65683,-46.41057 -23.65625,-46.4096 -23.65796,-46.41022 -23.66028,-46.41128 -23.66147,-46.41152 -23.66234,-46.40996 -23.66213,-46.40938 -23.6614,-46.40721 -23.66183,-46.4046 -23.66077,-46.40409 -23.66122,-46.4038 -23.66242,-46.40222 -23.66313,-46.40119 -23.66102,-46.39729 -23.65863,-46.39607 -23.66027,-46.39541 -23.66188,-46.39545 -23.66272,-46.39454 -23.66436,-46.39281 -23.66632,-46.39295 -23.66857,-46.39192 -23.6692,-46.39285 -23.67031,-46.39355 -23.67203,-46.39411 -23.67208,-46.39641 -23.67093,-46.39828 -23.67352,-46.39926 -23.67364,-46.40141 -23.67473,-46.40317 -23.67613,-46.40491 -23.67563,-46.40682 -23.67921,-46.40997 -23.68026,-46.4118 -23.68171,-46.41217 -23.68461,-46.41532 -23.68367,-46.41591 -23.68284)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp13-regioes-de-planejamento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP14 (Regiões de Planejamento)', 'rp14-regioes-de-planejamento', 'sp-maua-rp14-regioes-de-planejamento', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.40502 -23.6608,-46.40721 -23.66183,-46.40938 -23.6614,-46.40996 -23.66213,-46.41152 -23.66234,-46.41128 -23.66147,-46.41022 -23.66028,-46.4096 -23.65796,-46.41057 -23.65625,-46.40912 -23.65553,-46.40917 -23.65489,-46.41075 -23.65385,-46.41309 -23.65372,-46.41516 -23.65248,-46.41436 -23.65175,-46.41462 -23.65101,-46.414 -23.64888,-46.41634 -23.64742,-46.41674 -23.64648,-46.41812 -23.64674,-46.41891 -23.6462,-46.42128 -23.6457,-46.42269 -23.64459,-46.42105 -23.64362,-46.42127 -23.64236,-46.42037 -23.64099,-46.41814 -23.6414,-46.41589 -23.64045,-46.41449 -23.63918,-46.4138 -23.63597,-46.41179 -23.63547,-46.4106 -23.63417,-46.40875 -23.63351,-46.40832 -23.63287,-46.40712 -23.63242,-46.40644 -23.62978,-46.40745 -23.62868,-46.40803 -23.62705,-46.40664 -23.62364,-46.40545 -23.62312,-46.40354 -23.62371,-46.40114 -23.62218,-46.40022 -23.62035,-46.39816 -23.61901,-46.39777 -23.61593,-46.39555 -23.6144,-46.39536 -23.61308,-46.39478 -23.61252,-46.38993 -23.6123,-46.38899 -23.61331,-46.38461 -23.61532,-46.38455 -23.61671,-46.38389 -23.61772,-46.38552 -23.61974,-46.38787 -23.62141,-46.38826 -23.62289,-46.38997 -23.62546,-46.39092 -23.62552,-46.39205 -23.6265,-46.39202 -23.62758,-46.39263 -23.62818,-46.39223 -23.62932,-46.39404 -23.63062,-46.39415 -23.63242,-46.3937 -23.63304,-46.39455 -23.63471,-46.39436 -23.63707,-46.39618 -23.63854,-46.39913 -23.64269,-46.40004 -23.64475,-46.40001 -23.64582,-46.39946 -23.64679,-46.39956 -23.64793,-46.39913 -23.64838,-46.39946 -23.64907,-46.39868 -23.64965,-46.39841 -23.65073,-46.39902 -23.65352,-46.39849 -23.65515,-46.39733 -23.6562,-46.39729 -23.65863,-46.40119 -23.66102,-46.40222 -23.66313,-46.40372 -23.6625,-46.40419 -23.66106,-46.40502 -23.6608)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp14-regioes-de-planejamento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP2 (Regiões de Planejamento)', 'rp2-regioes-de-planejamento', 'sp-maua-rp2-regioes-de-planejamento', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48383 -23.71123,-46.48981 -23.71139,-46.49162 -23.70928,-46.49147 -23.70805,-46.48905 -23.70671,-46.49089 -23.70527,-46.49105 -23.70364,-46.49025 -23.69996,-46.49118 -23.69807,-46.48915 -23.69492,-46.4861 -23.69382,-46.48529 -23.68904,-46.47763 -23.68305,-46.47714 -23.68136,-46.47761 -23.6771,-46.47676 -23.67444,-46.46964 -23.67594,-46.46946 -23.68219,-46.46859 -23.6822,-46.46879 -23.68351,-46.46685 -23.68571,-46.46704 -23.68646,-46.46285 -23.69097,-46.45998 -23.6957,-46.45993 -23.6989,-46.45844 -23.70247,-46.45826 -23.70459,-46.45861 -23.70579,-46.4583 -23.70655,-46.45922 -23.70678,-46.45983 -23.70606,-46.46093 -23.7066,-46.46133 -23.70698,-46.46207 -23.70966,-46.46582 -23.7103,-46.46799 -23.71231,-46.4686 -23.71248,-46.46838 -23.71416,-46.4693 -23.7163,-46.47414 -23.71613,-46.47613 -23.71644,-46.47498 -23.71829,-46.47651 -23.71948,-46.47897 -23.7194,-46.48137 -23.71816,-46.48334 -23.71619,-46.48312 -23.71192,-46.48383 -23.71123)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp2-regioes-de-planejamento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP3 (Regiões de Planejamento)', 'rp3-regioes-de-planejamento', 'sp-maua-rp3-regioes-de-planejamento', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4701 -23.67547,-46.47011 -23.67588,-46.47676 -23.67444,-46.47761 -23.6771,-46.47714 -23.68136,-46.47763 -23.68305,-46.48294 -23.68704,-46.48365 -23.68605,-46.48333 -23.68502,-46.48136 -23.68277,-46.48028 -23.68072,-46.48102 -23.67367,-46.48163 -23.67181,-46.48257 -23.67074,-46.48424 -23.67016,-46.4852 -23.66933,-46.48581 -23.66682,-46.48685 -23.6652,-46.48918 -23.66421,-46.48999 -23.66172,-46.49257 -23.66095,-46.49259 -23.66025,-46.49331 -23.65996,-46.49724 -23.66106,-46.49726 -23.6604,-46.48647 -23.65734,-46.48405 -23.65709,-46.48033 -23.65799,-46.47133 -23.66193,-46.46845 -23.66367,-46.46893 -23.66521,-46.46997 -23.66622,-46.46931 -23.66836,-46.4701 -23.67547)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp3-regioes-de-planejamento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP4 (Regiões de Planejamento)', 'rp4-regioes-de-planejamento', 'sp-maua-rp4-regioes-de-planejamento', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45437 -23.67518,-46.45188 -23.68557,-46.44957 -23.69063,-46.44633 -23.69511,-46.44465 -23.69571,-46.44271 -23.69586,-46.4431 -23.69676,-46.44516 -23.69766,-46.44587 -23.699,-46.44745 -23.69943,-46.44884 -23.7005,-46.44955 -23.70128,-46.44984 -23.70275,-46.45179 -23.7039,-46.45597 -23.70485,-46.4583 -23.70655,-46.45861 -23.70579,-46.45826 -23.70459,-46.45844 -23.70247,-46.45921 -23.70108,-46.45914 -23.70036,-46.45993 -23.6989,-46.45979 -23.69676,-46.46028 -23.69498,-46.46141 -23.69377,-46.46346 -23.69004,-46.46704 -23.68646,-46.46685 -23.68571,-46.46879 -23.68351,-46.46859 -23.6822,-46.46946 -23.68219,-46.46959 -23.68173,-46.46964 -23.67594,-46.47011 -23.67588,-46.46931 -23.66836,-46.46998 -23.66631,-46.46893 -23.66521,-46.46845 -23.66367,-46.45962 -23.66937,-46.45437 -23.67518)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp4-regioes-de-planejamento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP5 (Regiões de Planejamento)', 'rp5-regioes-de-planejamento', 'sp-maua-rp5-regioes-de-planejamento', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49102 -23.65866,-46.49726 -23.6604,-46.49948 -23.65666,-46.49798 -23.65699,-46.49589 -23.6562,-46.49381 -23.65297,-46.49184 -23.65085,-46.48873 -23.64994,-46.48682 -23.6488,-46.48483 -23.64947,-46.48329 -23.6492,-46.48242 -23.6495,-46.48149 -23.64827,-46.48345 -23.646,-46.4842 -23.64371,-46.48635 -23.6401,-46.48405 -23.63219,-46.48287 -23.63038,-46.48083 -23.63033,-46.48054 -23.63143,-46.47632 -23.63829,-46.47552 -23.63856,-46.47366 -23.6364,-46.47367 -23.63726,-46.47234 -23.63882,-46.471 -23.63857,-46.4671 -23.63888,-46.46675 -23.63843,-46.466 -23.63883,-46.4653 -23.63839,-46.46318 -23.63878,-46.45824 -23.64186,-46.4565 -23.64134,-46.45702 -23.64233,-46.45777 -23.64597,-46.46074 -23.64988,-46.46268 -23.6512,-46.46661 -23.65246,-46.46921 -23.65421,-46.47111 -23.65611,-46.47171 -23.65822,-46.47212 -23.65788,-46.47368 -23.6609,-46.48033 -23.65799,-46.48313 -23.65715,-46.48557 -23.65715,-46.49102 -23.65866)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp5-regioes-de-planejamento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP6 (Regiões de Planejamento)', 'rp6-regioes-de-planejamento', 'sp-maua-rp6-regioes-de-planejamento', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.47677 -23.63751,-46.48054 -23.63143,-46.48083 -23.63033,-46.48287 -23.63038,-46.48286 -23.62801,-46.48364 -23.62575,-46.48463 -23.62476,-46.48485 -23.62348,-46.48545 -23.62298,-46.4847 -23.62296,-46.48437 -23.62381,-46.48217 -23.62374,-46.4803 -23.62481,-46.47726 -23.62599,-46.47678 -23.62897,-46.47543 -23.63088,-46.47566 -23.63118,-46.47537 -23.63384,-46.47366 -23.6364,-46.47552 -23.63856,-46.47632 -23.63829,-46.47677 -23.63751)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp6-regioes-de-planejamento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP7 (Regiões de Planejamento)', 'rp7-regioes-de-planejamento', 'sp-maua-rp7-regioes-de-planejamento', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45933 -23.66332,-46.46072 -23.66238,-46.46227 -23.66215,-46.46364 -23.66236,-46.46551 -23.66387,-46.46825 -23.6629,-46.46845 -23.66367,-46.47368 -23.6609,-46.47212 -23.65788,-46.47171 -23.65822,-46.47111 -23.65611,-46.46921 -23.65421,-46.46661 -23.65246,-46.46268 -23.6512,-46.46074 -23.64988,-46.45777 -23.64597,-46.45702 -23.64233,-46.4565 -23.64134,-46.4543 -23.64087,-46.4538 -23.64124,-46.45242 -23.64248,-46.45113 -23.64248,-46.44831 -23.64363,-46.44848 -23.64528,-46.44733 -23.64808,-46.44783 -23.6483,-46.44814 -23.64754,-46.45114 -23.64862,-46.45099 -23.64824,-46.45141 -23.6481,-46.45174 -23.6495,-46.45038 -23.65135,-46.44937 -23.65192,-46.44776 -23.65382,-46.44761 -23.65475,-46.44845 -23.65605,-46.44853 -23.65746,-46.44943 -23.65881,-46.44961 -23.66096,-46.45122 -23.66236,-46.45243 -23.66253,-46.45362 -23.66424,-46.45569 -23.66467,-46.45817 -23.66417,-46.45933 -23.66332)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp7-regioes-de-planejamento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP8 (Regiões de Planejamento)', 'rp8-regioes-de-planejamento', 'sp-maua-rp8-regioes-de-planejamento', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43375 -23.65464,-46.4349 -23.65543,-46.43402 -23.65631,-46.43377 -23.65812,-46.43502 -23.6585,-46.43553 -23.65965,-46.43738 -23.65779,-46.43786 -23.65877,-46.43697 -23.66135,-46.43694 -23.66493,-46.44137 -23.66508,-46.44134 -23.66572,-46.44169 -23.66573,-46.44377 -23.66515,-46.4466 -23.66543,-46.4503 -23.66425,-46.44934 -23.66356,-46.45061 -23.66321,-46.45139 -23.66245,-46.44961 -23.66096,-46.44943 -23.65881,-46.44853 -23.65746,-46.44845 -23.65605,-46.4476 -23.65468,-46.44794 -23.6536,-46.45169 -23.64978,-46.45169 -23.64859,-46.45141 -23.6481,-46.45099 -23.64824,-46.45114 -23.64862,-46.44814 -23.64754,-46.44783 -23.6483,-46.44733 -23.64808,-46.44848 -23.64528,-46.44824 -23.64404,-46.44855 -23.64338,-46.44643 -23.64406,-46.44535 -23.64369,-46.44311 -23.64393,-46.44262 -23.64367,-46.44152 -23.64252,-46.44001 -23.64187,-46.43827 -23.64195,-46.43596 -23.64133,-46.43434 -23.64186,-46.43289 -23.64178,-46.43152 -23.6411,-46.43136 -23.64042,-46.43194 -23.6387,-46.43176 -23.6376,-46.43011 -23.63613,-46.42921 -23.63678,-46.42784 -23.6371,-46.42458 -23.64008,-46.42434 -23.64347,-46.42291 -23.645,-46.42443 -23.65117,-46.42514 -23.65202,-46.42785 -23.65305,-46.4289 -23.6531,-46.4305 -23.65254,-46.4324 -23.6546,-46.43308 -23.65342,-46.43302 -23.65408,-46.43375 -23.65464)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp8-regioes-de-planejamento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP9 (Regiões de Planejamento)', 'rp9-regioes-de-planejamento', 'sp-maua-rp9-regioes-de-planejamento', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.44588 -23.69531,-46.44799 -23.6932,-46.45175 -23.68595,-46.45328 -23.68061,-46.45384 -23.67647,-46.45483 -23.67441,-46.45657 -23.67247,-46.4566 -23.67114,-46.45491 -23.67279,-46.45332 -23.67281,-46.4485 -23.67415,-46.44398 -23.6795,-46.44081 -23.68415,-46.43975 -23.6845,-46.43943 -23.68554,-46.43627 -23.68742,-46.44216 -23.69237,-46.44311 -23.69389,-46.4427 -23.69568,-46.44465 -23.69571,-46.44588 -23.69531)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp9-regioes-de-planejamento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Mirassol (3530300) — 13 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'mirassol', 'Mirassol', '/maps/sp-mirassol.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mirassol', 'mirassol', 'Aeroporto', 'aeroporto', 'sp-mirassol-aeroporto', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mirassol', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.49633 -20.81455,-49.4978 -20.81413,-49.49737 -20.814,-49.49658 -20.81006,-49.49141 -20.81088,-49.49005 -20.80946,-49.48936 -20.81009,-49.48147 -20.8023,-49.48028 -20.80324,-49.48079 -20.80372,-49.48905 -20.81134,-49.48709 -20.81176,-49.48686 -20.8142,-49.49409 -20.81478,-49.49398 -20.81527,-49.49633 -20.81455)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mirassol' AND n.slug = 'aeroporto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mirassol', 'mirassol', 'Centro', 'centro', 'sp-mirassol-centro', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mirassol', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.51405 -20.82154,-49.51953 -20.82127,-49.51911 -20.81385,-49.51698 -20.81421,-49.51173 -20.81223,-49.50975 -20.81277,-49.50503 -20.81563,-49.50524 -20.82088,-49.50852 -20.82076,-49.50858 -20.82272,-49.51038 -20.82256,-49.51073 -20.82165,-49.51405 -20.82154)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mirassol' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mirassol', 'mirassol', 'Colina', 'colina', 'sp-mirassol-colina', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mirassol', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.50062 -20.84032,-49.50021 -20.83943,-49.49734 -20.83726,-49.4989 -20.83633,-49.50091 -20.83648,-49.5049 -20.8338,-49.50387 -20.83345,-49.50354 -20.83263,-49.49984 -20.83509,-49.49698 -20.836,-49.49627 -20.83587,-49.49571 -20.83837,-49.49833 -20.8416,-49.50062 -20.84032)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mirassol' AND n.slug = 'colina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mirassol', 'mirassol', 'Fartura', 'fartura', 'sp-mirassol-fartura', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mirassol', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.51405 -20.82154,-49.51073 -20.82165,-49.51053 -20.82319,-49.51222 -20.82342,-49.5122 -20.82244,-49.51515 -20.82232,-49.51531 -20.82358,-49.51652 -20.82354,-49.52038 -20.82324,-49.52037 -20.82222,-49.51967 -20.82226,-49.51953 -20.82127,-49.51405 -20.82154)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mirassol' AND n.slug = 'fartura'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mirassol', 'mirassol', 'Grota', 'grota', 'sp-mirassol-grota', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mirassol', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.50542 -20.82398,-49.50545 -20.82469,-49.50587 -20.82467,-49.50586 -20.82417,-49.50742 -20.82417,-49.50741 -20.82319,-49.50533 -20.82322,-49.50542 -20.82398)),((-49.50312 -20.79942,-49.50149 -20.79706,-49.49966 -20.7974,-49.50037 -20.7987,-49.49646 -20.79943,-49.49721 -20.8008,-49.49732 -20.8017,-49.50356 -20.80053,-49.50312 -20.79942)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mirassol' AND n.slug = 'grota'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mirassol', 'mirassol', 'Moreira', 'moreira', 'sp-mirassol-moreira', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mirassol', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.52039 -20.81234,-49.52193 -20.80853,-49.52305 -20.80705,-49.52425 -20.80638,-49.52571 -20.80616,-49.52821 -20.80672,-49.52733 -20.80441,-49.5113 -20.80729,-49.50694 -20.80805,-49.51004 -20.81263,-49.5122 -20.81229,-49.51604 -20.81392,-49.51803 -20.81422,-49.51911 -20.81385,-49.52039 -20.81234)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mirassol' AND n.slug = 'moreira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mirassol', 'mirassol', 'Nossa Senhora Aparecida', 'nossa-senhora-aparecida', 'sp-mirassol-nossa-senhora-aparecida', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mirassol', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.4968 -20.83006,-49.49996 -20.82856,-49.50402 -20.83012,-49.50505 -20.8294,-49.50442 -20.82874,-49.50252 -20.82797,-49.50326 -20.82741,-49.50421 -20.82545,-49.50588 -20.82545,-49.50533 -20.82322,-49.50741 -20.82319,-49.50858 -20.82272,-49.50852 -20.82076,-49.49673 -20.8213,-49.4968 -20.82074,-49.49515 -20.82179,-49.49434 -20.82233,-49.49427 -20.82287,-49.50013 -20.82284,-49.50014 -20.82452,-49.49913 -20.82458,-49.49912 -20.82548,-49.4945 -20.82551,-49.4917 -20.82749,-49.491 -20.82809,-49.49095 -20.83228,-49.49628 -20.83562,-49.49616 -20.83056,-49.4968 -20.83006)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mirassol' AND n.slug = 'nossa-senhora-aparecida'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mirassol', 'mirassol', 'Portal', 'portal', 'sp-mirassol-portal', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mirassol', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.49537 -20.81027,-49.50694 -20.80805,-49.50568 -20.80621,-49.50552 -20.80499,-49.49719 -20.80651,-49.49184 -20.80749,-49.49186 -20.8081,-49.49116 -20.80817,-49.48978 -20.80739,-49.48726 -20.80804,-49.48936 -20.81009,-49.49005 -20.80946,-49.49141 -20.81088,-49.49537 -20.81027)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mirassol' AND n.slug = 'portal'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mirassol', 'mirassol', 'Santa Casa', 'santa-casa', 'sp-mirassol-santa-casa', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mirassol', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.50848 -20.81356,-49.51004 -20.81263,-49.50694 -20.80805,-49.50302 -20.80882,-49.50325 -20.81013,-49.50272 -20.81027,-49.50288 -20.81141,-49.50312 -20.81293,-49.50263 -20.81302,-49.50279 -20.81544,-49.50484 -20.81575,-49.50848 -20.81356)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mirassol' AND n.slug = 'santa-casa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mirassol', 'mirassol', 'Santa Cruz', 'santa-cruz', 'sp-mirassol-santa-cruz', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mirassol', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.50142 -20.82104,-49.50524 -20.82088,-49.50503 -20.81563,-49.50139 -20.8179,-49.4968 -20.82074,-49.49673 -20.8213,-49.50142 -20.82104)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mirassol' AND n.slug = 'santa-cruz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mirassol', 'mirassol', 'São José', 'sao-jose', 'sp-mirassol-sao-jose', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mirassol', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.51931 -20.81719,-49.51956 -20.82198,-49.52037 -20.82222,-49.52067 -20.8232,-49.52128 -20.82895,-49.52397 -20.82859,-49.52382 -20.82754,-49.52539 -20.82534,-49.52608 -20.82562,-49.52797 -20.82443,-49.52728 -20.81454,-49.52692 -20.80977,-49.52567 -20.81046,-49.52343 -20.80679,-49.52225 -20.80794,-49.52039 -20.81234,-49.51911 -20.81385,-49.51931 -20.81719)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mirassol' AND n.slug = 'sao-jose'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mirassol', 'mirassol', 'São Pedro', 'sao-pedro', 'sp-mirassol-sao-pedro', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mirassol', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.51334 -20.80692,-49.52798 -20.80432,-49.52652 -20.80348,-49.5264 -20.80191,-49.52543 -20.80212,-49.52469 -20.80091,-49.5199 -20.80097,-49.51763 -20.80099,-49.5166 -20.79923,-49.51409 -20.80023,-49.51461 -20.80103,-49.51408 -20.80115,-49.51464 -20.80249,-49.51264 -20.80399,-49.51177 -20.80299,-49.50545 -20.80437,-49.50568 -20.80621,-49.50694 -20.80805,-49.51334 -20.80692)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mirassol' AND n.slug = 'sao-pedro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mirassol', 'mirassol', 'Souza', 'souza', 'sp-mirassol-souza', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mirassol', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.49388 -20.81632,-49.49379 -20.81748,-49.49436 -20.81752,-49.49432 -20.8181,-49.49813 -20.8185,-49.49807 -20.81912,-49.49948 -20.81906,-49.50484 -20.81575,-49.50279 -20.81544,-49.50263 -20.81302,-49.50312 -20.81293,-49.50272 -20.81027,-49.50325 -20.81013,-49.50302 -20.80882,-49.49658 -20.81006,-49.49737 -20.814,-49.4978 -20.81413,-49.49398 -20.81527,-49.49388 -20.81632)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mirassol' AND n.slug = 'souza'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Mococa (3530508) — 32 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'mococa', 'Mococa', '/maps/sp-mococa.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Aparecida', 'aparecida', 'sp-mococa-aparecida', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.99411 -21.47296,-46.99476 -21.47387,-46.99491 -21.47334,-46.99616 -21.47367,-46.99631 -21.47318,-46.99759 -21.47338,-46.99779 -21.47272,-46.99907 -21.47306,-46.99937 -21.47161,-46.99762 -21.47143,-46.99614 -21.46944,-46.99077 -21.47295,-46.99178 -21.47379,-46.99411 -21.47296)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'aparecida'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Braz', 'braz', 'sp-mococa-braz', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.99614 -21.46944,-46.99772 -21.47152,-46.99937 -21.47161,-46.99932 -21.47246,-47.00095 -21.47255,-47.00061 -21.47018,-47.00047 -21.46936,-46.99886 -21.46763,-46.99614 -21.46944)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'braz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Cecap', 'cecap', 'sp-mococa-cecap', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.00864 -21.46107,-47.00999 -21.46271,-47.01379 -21.46026,-47.01289 -21.45942,-47.01206 -21.45864,-47.01154 -21.45902,-47.00984 -21.45774,-47.00921 -21.46,-47.00822 -21.46056,-47.00864 -21.46107)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'cecap'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Centro', 'centro', 'sp-mococa-centro', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.00405 -21.46329,-47.0035 -21.46257,-47.00174 -21.46337,-47.00143 -21.46285,-46.99945 -21.46261,-46.99779 -21.46577,-46.99862 -21.46734,-47.00047 -21.46936,-47.0007 -21.4709,-47.00105 -21.47391,-47.00381 -21.47212,-47.00386 -21.47258,-47.00702 -21.47162,-47.00925 -21.46969,-47.00778 -21.46794,-47.00849 -21.46742,-47.00469 -21.46287,-47.00405 -21.46329)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Chácara Bela Vista', 'chacara-bela-vista', 'sp-mococa-chacara-bela-vista', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.01 -21.48136,-47.01007 -21.48275,-47.00952 -21.48279,-47.00969 -21.4839,-47.00901 -21.48412,-47.00955 -21.48669,-47.01073 -21.48892,-47.01135 -21.48911,-47.01176 -21.49032,-47.01218 -21.49045,-47.01273 -21.4889,-47.017 -21.48267,-47.01341 -21.48197,-47.0135 -21.4809,-47.01134 -21.47994,-47.01141 -21.48103,-47.01 -21.48136)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'chacara-bela-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Chácara São Domingos', 'chacara-sao-domingos', 'sp-mococa-chacara-sao-domingos', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.01057 -21.45459,-47.01107 -21.45172,-47.01422 -21.45408,-47.01566 -21.45024,-47.01161 -21.44714,-47.01062 -21.44689,-47.00987 -21.44705,-47.00895 -21.44797,-47.00522 -21.44791,-47.00485 -21.45033,-47.00591 -21.44971,-47.00821 -21.45264,-47.00487 -21.4549,-47.00474 -21.45608,-47.00452 -21.45579,-47.00418 -21.45503,-47.00351 -21.46081,-47.00281 -21.4617,-47.00405 -21.46329,-47.00623 -21.4619,-47.00666 -21.46245,-47.00864 -21.46107,-47.00822 -21.46056,-47.00921 -21.46,-47.01057 -21.45459)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'chacara-sao-domingos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Chácaras do Vale', 'chacaras-do-vale', 'sp-mococa-chacaras-do-vale', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.98196 -21.48242,-46.97817 -21.48497,-46.98347 -21.48998,-46.98339 -21.49038,-46.98534 -21.48975,-46.98631 -21.4875,-46.98728 -21.48675,-46.99016 -21.48585,-46.98996 -21.48502,-46.98871 -21.48546,-46.98833 -21.48322,-46.98787 -21.48372,-46.98696 -21.48404,-46.98679 -21.48378,-46.98607 -21.48455,-46.98484 -21.4824,-46.98431 -21.48334,-46.98196 -21.48242)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'chacaras-do-vale'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Conjunto Habitacional " Nenê Pereira Lima"', 'conjunto-habitacional-nene-pereira-lima', 'sp-mococa-conjunto-habitacional-nene-pereira-lima', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.02116 -21.45737,-47.02349 -21.45625,-47.02257 -21.45226,-47.02183 -21.4526,-47.01927 -21.4524,-47.01813 -21.45499,-47.01656 -21.45926,-47.01845 -21.45968,-47.02116 -21.45737)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'conjunto-habitacional-nene-pereira-lima'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Conjunto Habitacional Ary Estevão', 'conjunto-habitacional-ary-estevao', 'sp-mococa-conjunto-habitacional-ary-estevao', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.9887 -21.45894,-46.9901 -21.46103,-46.99097 -21.46034,-46.99139 -21.46093,-46.99271 -21.45962,-46.99302 -21.46,-46.9936 -21.45966,-46.99148 -21.45691,-46.9887 -21.45894)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'conjunto-habitacional-ary-estevao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Conjunto Habitacional Doutor Gabriel do ó - Cohab I', 'conjunto-habitacional-doutor-gabriel-do-o-cohab-i', 'sp-mococa-conjunto-habitacional-doutor-gabriel-do-o-cohab-i', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.01349 -21.45599,-47.01422 -21.45408,-47.01107 -21.45172,-47.01032 -21.45596,-47.00984 -21.45774,-47.01129 -21.45883,-47.01349 -21.45599)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'conjunto-habitacional-doutor-gabriel-do-o-cohab-i'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Conjunto Habitacional DR. Gilberto Rossetti - Cohab II', 'conjunto-habitacional-dr-gilberto-rossetti-cohab-ii', 'sp-mococa-conjunto-habitacional-dr-gilberto-rossetti-cohab-ii', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.01082 -21.49826,-47.01134 -21.49871,-47.0118 -21.49839,-47.01257 -21.49955,-47.0157 -21.49847,-47.01144 -21.4902,-47.01135 -21.48911,-47.01073 -21.48892,-47.00958 -21.48674,-47.00865 -21.48947,-47.00854 -21.49363,-47.00732 -21.49627,-47.0074 -21.49738,-47.00679 -21.49961,-47.00559 -21.50159,-47.00644 -21.50192,-47.01082 -21.49826)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'conjunto-habitacional-dr-gilberto-rossetti-cohab-ii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Descanso', 'descanso', 'sp-mococa-descanso', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.99693 -21.46615,-46.99509 -21.46596,-46.99466 -21.46629,-46.99492 -21.46671,-46.99356 -21.46765,-46.99483 -21.46908,-46.99554 -21.46862,-46.99614 -21.46944,-46.99886 -21.46763,-46.99784 -21.46567,-46.99693 -21.46615)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'descanso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Distrito Industrial I', 'distrito-industrial-i', 'sp-mococa-distrito-industrial-i', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.00239 -21.44792,-47.00135 -21.45375,-47.00436 -21.45379,-47.00418 -21.45525,-47.00474 -21.45608,-47.00487 -21.4549,-47.00821 -21.45264,-47.00591 -21.44971,-47.00485 -21.45033,-47.00522 -21.44791,-47.00239 -21.44792)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'distrito-industrial-i'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Distrito Industrial II', 'distrito-industrial-ii', 'sp-mococa-distrito-industrial-ii', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.03287 -21.46244,-47.03301 -21.46282,-47.0315 -21.46297,-47.02959 -21.46485,-47.02838 -21.46457,-47.02549 -21.46569,-47.02604 -21.46872,-47.02572 -21.46995,-47.02435 -21.47199,-47.02576 -21.47348,-47.02779 -21.474,-47.02933 -21.47644,-47.03944 -21.47407,-47.03621 -21.46884,-47.03579 -21.46651,-47.03612 -21.46363,-47.03581 -21.46245,-47.03524 -21.46203,-47.03518 -21.4602,-47.03444 -21.4603,-47.03287 -21.46244)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'distrito-industrial-ii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Gatolândia', 'gatolandia', 'sp-mococa-gatolandia', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.02438 -21.46042,-47.02349 -21.45625,-47.02079 -21.4576,-47.0195 -21.45866,-47.02375 -21.46513,-47.02527 -21.46464,-47.02438 -21.46042)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'gatolandia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;
COMMIT;
