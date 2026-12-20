-- =============================================================================
-- ISKRA v4.4 — Bairros IBGE CD2022 (SP) · Lote 06
-- Pré-requisito: migration 202612200004_iskra_v4_territory_boundaries_uniqueness.sql
-- Idempotente (ON CONFLICT) · PostGIS qualificado em `extensions` · EPSG:4326
-- =============================================================================

BEGIN;
INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Jardim Alvorada', 'jardim-alvorada', 'sp-mococa-jardim-alvorada', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.0181 -21.45184,-47.01566 -21.45024,-47.01342 -21.45614,-47.01129 -21.45883,-47.01154 -21.45902,-47.01206 -21.45864,-47.01289 -21.45942,-47.01531 -21.45721,-47.01773 -21.45554,-47.01895 -21.45357,-47.01933 -21.4525,-47.0181 -21.45184)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'jardim-alvorada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Jardim Chico Piscina', 'jardim-chico-piscina', 'sp-mococa-jardim-chico-piscina', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.00364 -21.47839,-47.00233 -21.47753,-47.00282 -21.48068,-47.0046 -21.48565,-47.00659 -21.48197,-47.00534 -21.47732,-47.00527 -21.47937,-47.00475 -21.4795,-47.00438 -21.47822,-47.00364 -21.47839)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'jardim-chico-piscina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Jardim Lavínia', 'jardim-lavinia', 'sp-mococa-jardim-lavinia', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.00693 -21.47165,-47.00386 -21.47258,-47.00379 -21.4749,-47.00256 -21.47499,-47.002 -21.47561,-47.0045 -21.47737,-47.00364 -21.47839,-47.00438 -21.47822,-47.00475 -21.4795,-47.00527 -21.47937,-47.00534 -21.47732,-47.00659 -21.48197,-47.00636 -21.48259,-47.00744 -21.48293,-47.00718 -21.4839,-47.00849 -21.48413,-47.00969 -21.4839,-47.00952 -21.48279,-47.01007 -21.48275,-47.00986 -21.47828,-47.00821 -21.47481,-47.00786 -21.47173,-47.00757 -21.47123,-47.00693 -21.47165)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'jardim-lavinia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Jardim Morro Azul', 'jardim-morro-azul', 'sp-mococa-jardim-morro-azul', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.01001 -21.46913,-47.00757 -21.47123,-47.0082 -21.47466,-47.00906 -21.47455,-47.0116 -21.47286,-47.01243 -21.47276,-47.01199 -21.47306,-47.01277 -21.47336,-47.01449 -21.47205,-47.01554 -21.47197,-47.01592 -21.47136,-47.01457 -21.4691,-47.01255 -21.46979,-47.01201 -21.4681,-47.01134 -21.46814,-47.01001 -21.46913)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'jardim-morro-azul'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Jardim Primavera', 'jardim-primavera', 'sp-mococa-jardim-primavera', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.02176 -21.46951,-47.02224 -21.47172,-47.02149 -21.47401,-47.02225 -21.47504,-47.02558 -21.47019,-47.02602 -21.46901,-47.02528 -21.46571,-47.02392 -21.4669,-47.02323 -21.46672,-47.0222 -21.46754,-47.02163 -21.46861,-47.02176 -21.46951)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'jardim-primavera'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Jardim Santa Maria', 'jardim-santa-maria', 'sp-mococa-jardim-santa-maria', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.01303 -21.4593,-47.01379 -21.46026,-47.01049 -21.46237,-47.01247 -21.46479,-47.0137 -21.46525,-47.01482 -21.46504,-47.0158 -21.46401,-47.01845 -21.45968,-47.01769 -21.45949,-47.01656 -21.45926,-47.01796 -21.45525,-47.01303 -21.4593)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'jardim-santa-maria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Jardim São Francisco', 'jardim-sao-francisco', 'sp-mococa-jardim-sao-francisco', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.99666 -21.45708,-46.9949 -21.4547,-46.99404 -21.45521,-46.99511 -21.45681,-46.99277 -21.45844,-46.99433 -21.46052,-46.99765 -21.4585,-46.99666 -21.45708)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'jardim-sao-francisco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Jardim São Luiz', 'jardim-sao-luiz', 'sp-mococa-jardim-sao-luiz', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.99238 -21.4672,-46.98909 -21.47264,-46.98976 -21.47415,-46.99178 -21.47379,-46.99077 -21.47295,-46.99385 -21.47094,-46.99614 -21.46944,-46.99554 -21.46862,-46.99471 -21.46909,-46.99285 -21.46683,-46.99238 -21.4672)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'jardim-sao-luiz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Mocoquinha', 'mocoquinha', 'sp-mococa-mocoquinha', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.99533 -21.4599,-46.99424 -21.46055,-46.99469 -21.46109,-46.99429 -21.46136,-46.99693 -21.46615,-46.99784 -21.46567,-46.99827 -21.46473,-46.99937 -21.46315,-46.9996 -21.46131,-46.99798 -21.46112,-46.99808 -21.46076,-46.99755 -21.46102,-46.99692 -21.46008,-46.9982 -21.45899,-46.9978 -21.4584,-46.99533 -21.4599)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'mocoquinha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Naufel', 'naufel', 'sp-mococa-naufel', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.99693 -21.46615,-46.99485 -21.46219,-46.9942 -21.46256,-46.99461 -21.46333,-46.99324 -21.46412,-46.99426 -21.46547,-46.99693 -21.46615)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'naufel'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Santa Cecília', 'santa-cecilia', 'sp-mococa-santa-cecilia', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.00281 -21.4617,-47.00351 -21.46081,-47.00436 -21.45379,-47.00135 -21.45375,-46.99998 -21.45862,-46.99945 -21.46261,-47.00143 -21.46285,-47.00174 -21.46337,-47.0035 -21.46257,-47.00281 -21.4617)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'santa-cecilia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Sardim Santa Clara', 'sardim-santa-clara', 'sp-mococa-sardim-santa-clara', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.99538 -21.47671,-46.99669 -21.47592,-47.0006 -21.4763,-47.00107 -21.47427,-47.00095 -21.47255,-46.99932 -21.47246,-46.99907 -21.47306,-46.99779 -21.47272,-46.99759 -21.47338,-46.99631 -21.47318,-46.99616 -21.47367,-46.99491 -21.47334,-46.99476 -21.47387,-46.99411 -21.47296,-46.99206 -21.47369,-46.99416 -21.4767,-46.99446 -21.47655,-46.99474 -21.47704,-46.99538 -21.47671)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'sardim-santa-clara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Vila Carvalho', 'vila-carvalho', 'sp-mococa-vila-carvalho', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.9969 -21.47947,-47.00104 -21.47831,-47.0006 -21.4763,-46.99669 -21.47592,-46.99474 -21.47704,-46.99446 -21.47655,-46.99345 -21.47719,-46.99216 -21.47825,-46.99338 -21.47911,-46.9924 -21.48061,-46.99279 -21.48166,-46.99627 -21.47988,-46.99643 -21.48019,-46.99693 -21.47995,-46.9969 -21.47947)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'vila-carvalho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Vila Lambari', 'vila-lambari', 'sp-mococa-vila-lambari', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.01318 -21.46957,-47.01457 -21.4691,-47.01418 -21.46795,-47.0147 -21.46791,-47.01352 -21.46521,-47.01283 -21.46505,-47.00938 -21.46572,-47.01134 -21.46814,-47.01201 -21.4681,-47.01255 -21.46979,-47.01318 -21.46957)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'vila-lambari'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Vila Mariana', 'vila-mariana', 'sp-mococa-vila-mariana', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.01131 -21.4634,-47.01049 -21.46237,-47.00999 -21.46271,-47.00864 -21.46107,-47.00666 -21.46245,-47.00623 -21.4619,-47.00469 -21.46287,-47.007 -21.46564,-47.00849 -21.46742,-47.00778 -21.46794,-47.00925 -21.46969,-47.01134 -21.46814,-47.00938 -21.46572,-47.01283 -21.46505,-47.01131 -21.4634)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'vila-mariana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Vila Quintino', 'vila-quintino', 'sp-mococa-vila-quintino', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.00105 -21.47391,-47.00059 -21.47573,-47.00102 -21.47821,-47.00134 -21.47801,-47.00236 -21.47871,-47.00233 -21.47753,-47.00355 -21.47842,-47.0045 -21.47737,-47.002 -21.47561,-47.00256 -21.47499,-47.00379 -21.4749,-47.00381 -21.47212,-47.00105 -21.47391)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'vila-quintino'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mococa', 'mococa', 'Vila Santa Rosa', 'vila-santa-rosa', 'sp-mococa-vila-santa-rosa', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mococa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.01903 -21.47065,-47.02163 -21.4698,-47.02163 -21.46861,-47.0222 -21.46754,-47.02323 -21.46672,-47.02392 -21.4669,-47.02549 -21.46569,-47.02527 -21.46464,-47.02375 -21.46513,-47.02057 -21.46028,-47.0195 -21.45866,-47.01831 -21.45986,-47.01563 -21.46425,-47.01482 -21.46504,-47.0137 -21.46525,-47.0147 -21.46791,-47.01418 -21.46795,-47.01457 -21.4691,-47.01592 -21.47136,-47.01638 -21.47107,-47.01678 -21.47169,-47.01755 -21.47154,-47.01903 -21.47065)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mococa' AND n.slug = 'vila-santa-rosa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Mongaguá (3531100) — 12 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'mongagua', 'Mongaguá', '/maps/sp-mongagua.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mongaguá', 'mongagua', 'Agenor de Campos', 'agenor-de-campos', 'sp-mongagua-agenor-de-campos', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mongagua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.70135 -24.12373,-46.70335 -24.12425,-46.70435 -24.1236,-46.70522 -24.12465,-46.70832 -24.12259,-46.70749 -24.12155,-46.7304 -24.10618,-46.73301 -24.10402,-46.73273 -24.10355,-46.73146 -24.10342,-46.73165 -24.10263,-46.73039 -24.10222,-46.73027 -24.10162,-46.73129 -24.101,-46.73078 -24.10031,-46.73095 -24.09995,-46.73228 -24.10045,-46.73282 -24.1,-46.73298 -24.10076,-46.73344 -24.10044,-46.73356 -24.09916,-46.73264 -24.09803,-46.73336 -24.09613,-46.73442 -24.09591,-46.73408 -24.09455,-46.73311 -24.09406,-46.73247 -24.09425,-46.73217 -24.09364,-46.73247 -24.09307,-46.73149 -24.0925,-46.73016 -24.09257,-46.70771 -24.10777,-46.70714 -24.10859,-46.7065 -24.1087,-46.68334 -24.12509,-46.69246 -24.12982,-46.70135 -24.12373)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mongagua' AND n.slug = 'agenor-de-campos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mongaguá', 'mongagua', 'Centro', 'centro', 'sp-mongagua-centro', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mongagua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.61885 -24.09674,-46.6313 -24.10265,-46.63333 -24.09927,-46.62241 -24.09313,-46.61994 -24.09175,-46.61578 -24.09027,-46.61353 -24.09415,-46.61885 -24.09674)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mongagua' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mongaguá', 'mongagua', 'Flórida Mirim', 'florida-mirim', 'sp-mongagua-florida-mirim', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mongagua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.71371 -24.14086,-46.72517 -24.1323,-46.72384 -24.13176,-46.72328 -24.1325,-46.72166 -24.13335,-46.72161 -24.13211,-46.72103 -24.13137,-46.72156 -24.13148,-46.72323 -24.13066,-46.72341 -24.13025,-46.72148 -24.12714,-46.72072 -24.12682,-46.71887 -24.12739,-46.71695 -24.12583,-46.72005 -24.12284,-46.71863 -24.12135,-46.71665 -24.12112,-46.71272 -24.12488,-46.71058 -24.12693,-46.71256 -24.12832,-46.713 -24.12815,-46.7137 -24.1289,-46.71259 -24.13025,-46.71121 -24.12882,-46.71086 -24.12941,-46.70975 -24.1293,-46.70957 -24.12894,-46.70151 -24.13451,-46.70429 -24.13595,-46.70018 -24.13894,-46.70939 -24.14414,-46.71371 -24.14086)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mongagua' AND n.slug = 'florida-mirim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mongaguá', 'mongagua', 'Itaguaí', 'itaguai', 'sp-mongagua-itaguai', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mongagua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.69607 -24.12725,-46.69246 -24.12982,-46.70151 -24.13451,-46.70957 -24.12894,-46.70858 -24.12822,-46.70761 -24.12895,-46.70706 -24.12837,-46.70717 -24.12716,-46.70672 -24.12614,-46.70521 -24.12579,-46.70326 -24.12418,-46.70135 -24.12373,-46.69607 -24.12725)),((-46.71058 -24.12693,-46.71665 -24.12112,-46.71367 -24.11742,-46.71206 -24.1185,-46.70749 -24.12155,-46.70832 -24.12259,-46.70664 -24.12371,-46.70813 -24.1255,-46.71058 -24.12693)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mongagua' AND n.slug = 'itaguai'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mongaguá', 'mongagua', 'Itaóca', 'itaoca', 'sp-mongagua-itaoca', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mongagua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.67051 -24.11279,-46.66593 -24.11611,-46.66471 -24.11548,-46.66116 -24.11801,-46.66552 -24.11986,-46.66798 -24.11805,-46.66856 -24.11836,-46.66919 -24.11779,-46.67754 -24.12211,-46.68302 -24.11822,-46.67845 -24.11581,-46.67881 -24.11516,-46.68221 -24.11308,-46.68642 -24.1095,-46.69301 -24.10685,-46.69666 -24.10356,-46.70271 -24.10544,-46.70364 -24.10335,-46.70476 -24.10277,-46.70564 -24.10146,-46.70593 -24.10025,-46.70542 -24.09882,-46.70554 -24.09781,-46.70995 -24.096,-46.71866 -24.08864,-46.71908 -24.08742,-46.71774 -24.08693,-46.71841 -24.08651,-46.7178 -24.08532,-46.71638 -24.08464,-46.70586 -24.09219,-46.70447 -24.09171,-46.70369 -24.09002,-46.7035 -24.08831,-46.70241 -24.08855,-46.70167 -24.08923,-46.70093 -24.09113,-46.69959 -24.0922,-46.69914 -24.09308,-46.69937 -24.09513,-46.70077 -24.0959,-46.69124 -24.10268,-46.68887 -24.0994,-46.67345 -24.11032,-46.67051 -24.11279)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mongagua' AND n.slug = 'itaoca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mongaguá', 'mongagua', 'Jardim Praia Grande', 'jardim-praia-grande', 'sp-mongagua-jardim-praia-grande', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mongagua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.65595 -24.11095,-46.65408 -24.1125,-46.65325 -24.11208,-46.65345 -24.11303,-46.65291 -24.11363,-46.66116 -24.11801,-46.66471 -24.11548,-46.66593 -24.11611,-46.67345 -24.11032,-46.68887 -24.0994,-46.68595 -24.09513,-46.68775 -24.09409,-46.68775 -24.09325,-46.68932 -24.0928,-46.69126 -24.09289,-46.69134 -24.09209,-46.69089 -24.09164,-46.69205 -24.09051,-46.69224 -24.09012,-46.69143 -24.08937,-46.68957 -24.08942,-46.68928 -24.08894,-46.69193 -24.08663,-46.69199 -24.0858,-46.69269 -24.08516,-46.69233 -24.08277,-46.68909 -24.0818,-46.65883 -24.10302,-46.66033 -24.1047,-46.65856 -24.10603,-46.65884 -24.10636,-46.6539 -24.10989,-46.65595 -24.11095)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mongagua' AND n.slug = 'jardim-praia-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mongaguá', 'mongagua', 'Jussara', 'jussara', 'sp-mongagua-jussara', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mongagua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.69316 -24.11815,-46.7065 -24.1087,-46.70714 -24.10859,-46.70771 -24.10777,-46.73016 -24.09257,-46.72981 -24.09182,-46.72831 -24.09237,-46.72817 -24.09214,-46.72891 -24.09173,-46.72821 -24.0912,-46.72754 -24.09124,-46.72765 -24.09185,-46.72647 -24.09141,-46.72662 -24.09089,-46.72758 -24.09057,-46.72621 -24.09012,-46.72591 -24.08933,-46.72502 -24.09008,-46.72393 -24.08968,-46.72466 -24.09142,-46.72403 -24.0926,-46.72368 -24.09253,-46.72346 -24.09182,-46.7231 -24.09233,-46.72205 -24.0932,-46.723 -24.09399,-46.72247 -24.09407,-46.72141 -24.09348,-46.72138 -24.09408,-46.72044 -24.09408,-46.72067 -24.09552,-46.71969 -24.09548,-46.70202 -24.10814,-46.70129 -24.10741,-46.69988 -24.10684,-46.69846 -24.10758,-46.69077 -24.11317,-46.69102 -24.11347,-46.68978 -24.11436,-46.69012 -24.11472,-46.68148 -24.12091,-46.68023 -24.12177,-46.67915 -24.12095,-46.67754 -24.12211,-46.68334 -24.12509,-46.69316 -24.11815)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mongagua' AND n.slug = 'jussara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mongaguá', 'mongagua', 'Pedreira', 'pedreira', 'sp-mongagua-pedreira', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mongagua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.62276 -24.09332,-46.62668 -24.09551,-46.62654 -24.09508,-46.63035 -24.09248,-46.62954 -24.09076,-46.62942 -24.08964,-46.63002 -24.08822,-46.62935 -24.08624,-46.62715 -24.08411,-46.62452 -24.08343,-46.62406 -24.08289,-46.61809 -24.08316,-46.61653 -24.08218,-46.61378 -24.08019,-46.61427 -24.08185,-46.6177 -24.08407,-46.62116 -24.08798,-46.6213 -24.08965,-46.62058 -24.09063,-46.62254 -24.09015,-46.62253 -24.09161,-46.6208 -24.09222,-46.62276 -24.09332)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mongagua' AND n.slug = 'pedreira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mongaguá', 'mongagua', 'Plataforma', 'plataforma', 'sp-mongagua-plataforma', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mongagua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.69485 -24.13105,-46.68994 -24.12852,-46.68935 -24.12853,-46.68572 -24.13129,-46.68783 -24.13246,-46.69349 -24.13538,-46.69384 -24.13342,-46.69418 -24.13321,-46.6949 -24.13362,-46.69564 -24.13309,-46.69501 -24.13267,-46.69626 -24.13178,-46.69485 -24.13105)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mongagua' AND n.slug = 'plataforma'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mongaguá', 'mongagua', 'Vera Cruz', 'vera-cruz', 'sp-mongagua-vera-cruz', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mongagua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.63453 -24.10421,-46.63665 -24.10528,-46.63977 -24.10345,-46.64441 -24.10594,-46.6455 -24.10519,-46.64082 -24.10274,-46.65818 -24.09064,-46.65741 -24.08959,-46.65583 -24.08903,-46.65336 -24.08716,-46.65188 -24.08672,-46.64714 -24.08887,-46.64702 -24.08811,-46.64747 -24.08743,-46.64466 -24.08702,-46.64528 -24.08532,-46.64439 -24.08507,-46.64496 -24.084,-46.6447 -24.08347,-46.64394 -24.08378,-46.64292 -24.08342,-46.64199 -24.08428,-46.64135 -24.08384,-46.64146 -24.08333,-46.63914 -24.08237,-46.63989 -24.08177,-46.63918 -24.08107,-46.63851 -24.08102,-46.63837 -24.08013,-46.63794 -24.08014,-46.63756 -24.08084,-46.63667 -24.08058,-46.63726 -24.07984,-46.63566 -24.07789,-46.63681 -24.07745,-46.63563 -24.07648,-46.63622 -24.07615,-46.63599 -24.07457,-46.63546 -24.07379,-46.63583 -24.0732,-46.6353 -24.07319,-46.63461 -24.07206,-46.63408 -24.07204,-46.63428 -24.07091,-46.63488 -24.07055,-46.63593 -24.06714,-46.63695 -24.06549,-46.63513 -24.06421,-46.6337 -24.06341,-46.63067 -24.05793,-46.63097 -24.05671,-46.63034 -24.05558,-46.63028 -24.05355,-46.62996 -24.05307,-46.63031 -24.05201,-46.62925 -24.05187,-46.62979 -24.05131,-46.62928 -24.05077,-46.6298 -24.05043,-46.62978 -24.04998,-46.62864 -24.04912,-46.62835 -24.04816,-46.62712 -24.04725,-46.62645 -24.04621,-46.62671 -24.04567,-46.62762 -24.04582,-46.62804 -24.04407,-46.62751 -24.0436,-46.62783 -24.04313,-46.62755 -24.03911,-46.6258 -24.03828,-46.62122 -24.03876,-46.62219 -24.04147,-46.62215 -24.04325,-46.62081 -24.04422,-46.61863 -24.04422,-46.61725 -24.04573,-46.61916 -24.04669,-46.61985 -24.04802,-46.62133 -24.04891,-46.62126 -24.04929,-46.62052 -24.04935,-46.62044 -24.05017,-46.62159 -24.05262,-46.62356 -24.05514,-46.62232 -24.05694,-46.62435 -24.05812,-46.62647 -24.06007,-46.62692 -24.06217,-46.62682 -24.06369,-46.62794 -24.06487,-46.62854 -24.06501,-46.6291 -24.06715,-46.62996 -24.06823,-46.63001 -24.06868,-46.62923 -24.0694,-46.63031 -24.07126,-46.62968 -24.0725,-46.6299 -24.07349,-46.62925 -24.07469,-46.62796 -24.07482,-46.629 -24.07602,-46.62782 -24.07686,-46.62761 -24.07781,-46.62803 -24.07865,-46.6274 -24.07969,-46.63273 -24.08033,-46.63482 -24.08324,-46.63728 -24.08481,-46.63763 -24.08549,-46.63751 -24.0862,-46.63651 -24.0873,-46.63697 -24.08911,-46.63582 -24.09055,-46.63639 -24.09312,-46.63433 -24.0936,-46.63294 -24.09565,-46.63035 -24.09248,-46.62654 -24.09508,-46.62668 -24.09551,-46.63333 -24.09927,-46.6313 -24.10265,-46.63453 -24.10421)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mongagua' AND n.slug = 'vera-cruz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mongaguá', 'mongagua', 'Vila Atlântica', 'vila-atlantica', 'sp-mongagua-vila-atlantica', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mongagua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.65253 -24.10918,-46.6539 -24.10989,-46.65884 -24.10636,-46.65856 -24.10603,-46.66033 -24.1047,-46.65883 -24.10302,-46.68909 -24.0818,-46.68758 -24.07888,-46.68693 -24.07668,-46.68632 -24.07682,-46.68615 -24.07754,-46.68423 -24.07699,-46.68343 -24.07729,-46.68355 -24.07881,-46.683 -24.08033,-46.6816 -24.08146,-46.68043 -24.08374,-46.6793 -24.08322,-46.67861 -24.08332,-46.67634 -24.08486,-46.67589 -24.08624,-46.67423 -24.08688,-46.67354 -24.08655,-46.67191 -24.08627,-46.67024 -24.08713,-46.66984 -24.08782,-46.66806 -24.08792,-46.66738 -24.08883,-46.66622 -24.08925,-46.66405 -24.08841,-46.66113 -24.08907,-46.65976 -24.08852,-46.65935 -24.08913,-46.65929 -24.09086,-46.65818 -24.09064,-46.64082 -24.10274,-46.6455 -24.10519,-46.64441 -24.10594,-46.63977 -24.10345,-46.63665 -24.10528,-46.64893 -24.11157,-46.64984 -24.11075,-46.64948 -24.11033,-46.65077 -24.10935,-46.65202 -24.11002,-46.65253 -24.10918)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mongagua' AND n.slug = 'vila-atlantica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mongaguá', 'mongagua', 'Vila São Paulo', 'vila-sao-paulo', 'sp-mongagua-vila-sao-paulo', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'mongagua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60862 -24.09174,-46.61353 -24.09415,-46.61578 -24.09027,-46.61338 -24.08938,-46.61089 -24.08802,-46.61002 -24.08934,-46.60957 -24.08913,-46.60803 -24.09146,-46.60862 -24.09174)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'mongagua' AND n.slug = 'vila-sao-paulo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Nova Odessa (3533403) — 17 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'nova-odessa', 'Nova Odessa', '/maps/sp-nova-odessa.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Nova Odessa', 'nova-odessa', 'Região Administrativa 01', 'regiao-administrativa-01', 'sp-nova-odessa-regiao-administrativa-01', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'nova-odessa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.34868 -22.81488,-47.35415 -22.81429,-47.35406 -22.81241,-47.35569 -22.81049,-47.35247 -22.80759,-47.35027 -22.80547,-47.34909 -22.80571,-47.34965 -22.80827,-47.34941 -22.81129,-47.34975 -22.81262,-47.3496 -22.81378,-47.34868 -22.81488)),((-47.34344 -22.80928,-47.34444 -22.80951,-47.34466 -22.80575,-47.34141 -22.80103,-47.34157 -22.80268,-47.34113 -22.8053,-47.33937 -22.8083,-47.34344 -22.80928)),((-47.32394 -22.79937,-47.32655 -22.8034,-47.32832 -22.80212,-47.32557 -22.79842,-47.32394 -22.79937)),((-47.33052 -22.81169,-47.32764 -22.81288,-47.32933 -22.81752,-47.33181 -22.81675,-47.33261 -22.81607,-47.33159 -22.81345,-47.33497 -22.81066,-47.33433 -22.80978,-47.33052 -22.81169)),((-47.32669 -22.82528,-47.32903 -22.83148,-47.33005 -22.83063,-47.33042 -22.83005,-47.33097 -22.82423,-47.32669 -22.82528)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'nova-odessa' AND n.slug = 'regiao-administrativa-01'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Nova Odessa', 'nova-odessa', 'Região Administrativa 02', 'regiao-administrativa-02', 'sp-nova-odessa-regiao-administrativa-02', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'nova-odessa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.31614 -22.80361,-47.31215 -22.80514,-47.3136 -22.80938,-47.31053 -22.81058,-47.31069 -22.81095,-47.31123 -22.81232,-47.32016 -22.80878,-47.3178 -22.80286,-47.31614 -22.80361)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'nova-odessa' AND n.slug = 'regiao-administrativa-02'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Nova Odessa', 'nova-odessa', 'Região Administrativa 03', 'regiao-administrativa-03', 'sp-nova-odessa-regiao-administrativa-03', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'nova-odessa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.30802 -22.77706,-47.30448 -22.7809,-47.30535 -22.78074,-47.30748 -22.7823,-47.3108 -22.78621,-47.31319 -22.78472,-47.31605 -22.78756,-47.31702 -22.78672,-47.31755 -22.78625,-47.3143 -22.78319,-47.31718 -22.78061,-47.32347 -22.77698,-47.32307 -22.77598,-47.32521 -22.77533,-47.32567 -22.77261,-47.32112 -22.77281,-47.31784 -22.77085,-47.3175 -22.77057,-47.31958 -22.76805,-47.31775 -22.76663,-47.30802 -22.77706)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'nova-odessa' AND n.slug = 'regiao-administrativa-03'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Nova Odessa', 'nova-odessa', 'Região Administrativa 04', 'regiao-administrativa-04', 'sp-nova-odessa-regiao-administrativa-04', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'nova-odessa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.30162 -22.78652,-47.30369 -22.78914,-47.31411 -22.79418,-47.31488 -22.79529,-47.31771 -22.79447,-47.31741 -22.79105,-47.31335 -22.7914,-47.31337 -22.79068,-47.31177 -22.79167,-47.3106 -22.79147,-47.30974 -22.79027,-47.31078 -22.78861,-47.31062 -22.78782,-47.31118 -22.78777,-47.31072 -22.78636,-47.31015 -22.7851,-47.30784 -22.78263,-47.30535 -22.78074,-47.3049 -22.78074,-47.30068 -22.78521,-47.30162 -22.78652)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'nova-odessa' AND n.slug = 'regiao-administrativa-04'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Nova Odessa', 'nova-odessa', 'Região Administrativa 05', 'regiao-administrativa-05', 'sp-nova-odessa-regiao-administrativa-05', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'nova-odessa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.31153 -22.79293,-47.30514 -22.78985,-47.30299 -22.79262,-47.30171 -22.79679,-47.30421 -22.79729,-47.30403 -22.79794,-47.30933 -22.79919,-47.30975 -22.79979,-47.31051 -22.79928,-47.31116 -22.79945,-47.31192 -22.80029,-47.31595 -22.79809,-47.31457 -22.79461,-47.31153 -22.79293)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'nova-odessa' AND n.slug = 'regiao-administrativa-05'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Nova Odessa', 'nova-odessa', 'Região Administrativa 06', 'regiao-administrativa-06', 'sp-nova-odessa-regiao-administrativa-06', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'nova-odessa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.31137 -22.80546,-47.31693 -22.80332,-47.3178 -22.80286,-47.31769 -22.80252,-47.31595 -22.79809,-47.31192 -22.80029,-47.31116 -22.79945,-47.31051 -22.79928,-47.30975 -22.79979,-47.30939 -22.79926,-47.30926 -22.79894,-47.30437 -22.79797,-47.30572 -22.8017,-47.30681 -22.80194,-47.30667 -22.80249,-47.30878 -22.80615,-47.31137 -22.80546)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'nova-odessa' AND n.slug = 'regiao-administrativa-06'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Nova Odessa', 'nova-odessa', 'Região Administrativa 07', 'regiao-administrativa-07', 'sp-nova-odessa-regiao-administrativa-07', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'nova-odessa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.30576 -22.81154,-47.30767 -22.81087,-47.30767 -22.80819,-47.31093 -22.80708,-47.31084 -22.80565,-47.30878 -22.80615,-47.30466 -22.80684,-47.30089 -22.80666,-47.303 -22.8133,-47.30604 -22.81229,-47.30576 -22.81154)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'nova-odessa' AND n.slug = 'regiao-administrativa-07'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Nova Odessa', 'nova-odessa', 'Região Administrativa 08', 'regiao-administrativa-08', 'sp-nova-odessa-regiao-administrativa-08', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'nova-odessa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.3007 -22.79818,-47.29641 -22.79933,-47.29285 -22.79892,-47.29263 -22.80096,-47.29454 -22.80103,-47.296 -22.80032,-47.29778 -22.80625,-47.30273 -22.80689,-47.30878 -22.80615,-47.30667 -22.80249,-47.30681 -22.80194,-47.30572 -22.8017,-47.30437 -22.79797,-47.30403 -22.79794,-47.30421 -22.79729,-47.30099 -22.79655,-47.30125 -22.798,-47.3007 -22.79818)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'nova-odessa' AND n.slug = 'regiao-administrativa-08'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Nova Odessa', 'nova-odessa', 'Região Administrativa 09', 'regiao-administrativa-09', 'sp-nova-odessa-regiao-administrativa-09', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'nova-odessa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.30267 -22.77654,-47.30337 -22.77748,-47.30392 -22.77718,-47.30589 -22.7795,-47.31544 -22.76897,-47.31386 -22.76761,-47.31417 -22.76735,-47.31125 -22.76808,-47.30902 -22.76795,-47.30768 -22.77114,-47.30756 -22.77276,-47.30635 -22.77239,-47.3007 -22.77323,-47.30193 -22.77586,-47.30267 -22.77654)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'nova-odessa' AND n.slug = 'regiao-administrativa-09'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Nova Odessa', 'nova-odessa', 'Região Administrativa 10', 'regiao-administrativa-10', 'sp-nova-odessa-regiao-administrativa-10', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'nova-odessa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.28689 -22.78666,-47.28611 -22.78813,-47.2861 -22.79052,-47.28847 -22.79091,-47.28867 -22.7903,-47.29013 -22.79053,-47.29101 -22.79025,-47.29588 -22.79121,-47.30448 -22.7809,-47.30577 -22.7794,-47.30392 -22.77718,-47.30219 -22.77836,-47.3011 -22.77745,-47.29241 -22.77575,-47.29306 -22.77294,-47.29379 -22.77209,-47.29499 -22.77155,-47.29487 -22.77126,-47.29319 -22.77239,-47.2921 -22.7737,-47.28988 -22.7833,-47.28689 -22.78666)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'nova-odessa' AND n.slug = 'regiao-administrativa-10'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Nova Odessa', 'nova-odessa', 'Região Administrativa 11', 'regiao-administrativa-11', 'sp-nova-odessa-regiao-administrativa-11', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'nova-odessa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.3027 -22.79352,-47.30317 -22.79228,-47.30514 -22.78985,-47.30337 -22.7889,-47.30068 -22.78521,-47.29131 -22.79717,-47.29051 -22.79821,-47.29502 -22.79925,-47.29728 -22.79921,-47.30062 -22.79821,-47.30125 -22.798,-47.30099 -22.79655,-47.30171 -22.79679,-47.3027 -22.79352)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'nova-odessa' AND n.slug = 'regiao-administrativa-11'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Nova Odessa', 'nova-odessa', 'Região Administrativa 12', 'regiao-administrativa-12', 'sp-nova-odessa-regiao-administrativa-12', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'nova-odessa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.29263 -22.80096,-47.29285 -22.79892,-47.2905 -22.79819,-47.29015 -22.79863,-47.28807 -22.79931,-47.28836 -22.79836,-47.2888 -22.79841,-47.28962 -22.79766,-47.28926 -22.79703,-47.2884 -22.79698,-47.28813 -22.79396,-47.28697 -22.79229,-47.28666 -22.79223,-47.28736 -22.79487,-47.28728 -22.79622,-47.28541 -22.79563,-47.28493 -22.79683,-47.28326 -22.80096,-47.28413 -22.80223,-47.29229 -22.80289,-47.29181 -22.80141,-47.29324 -22.80128,-47.29328 -22.80102,-47.29263 -22.80096)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'nova-odessa' AND n.slug = 'regiao-administrativa-12'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Nova Odessa', 'nova-odessa', 'Região Administrativa 13', 'regiao-administrativa-13', 'sp-nova-odessa-regiao-administrativa-13', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'nova-odessa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.2946 -22.76996,-47.29499 -22.77155,-47.29319 -22.77272,-47.29241 -22.77575,-47.3011 -22.77745,-47.30219 -22.77836,-47.30337 -22.77748,-47.30193 -22.77586,-47.3007 -22.77323,-47.30337 -22.77264,-47.3011 -22.76903,-47.2999 -22.76951,-47.29974 -22.76854,-47.29535 -22.76528,-47.29421 -22.76481,-47.2946 -22.76996)),((-47.22849 -22.78751,-47.2293 -22.78672,-47.22994 -22.78681,-47.23056 -22.78934,-47.23106 -22.78982,-47.23228 -22.79056,-47.23354 -22.78552,-47.22992 -22.78469,-47.22849 -22.78751)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'nova-odessa' AND n.slug = 'regiao-administrativa-13'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Nova Odessa', 'nova-odessa', 'Região Administrativa 14', 'regiao-administrativa-14', 'sp-nova-odessa-regiao-administrativa-14', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'nova-odessa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.29274 -22.77293,-47.29487 -22.77126,-47.29454 -22.77062,-47.29484 -22.77045,-47.29437 -22.76858,-47.29421 -22.76481,-47.28965 -22.76504,-47.28866 -22.76612,-47.28754 -22.7713,-47.28774 -22.77269,-47.28716 -22.77549,-47.28794 -22.77832,-47.2879 -22.78091,-47.29034 -22.78151,-47.29198 -22.77394,-47.29274 -22.77293)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'nova-odessa' AND n.slug = 'regiao-administrativa-14'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Nova Odessa', 'nova-odessa', 'Região Administrativa 15', 'regiao-administrativa-15', 'sp-nova-odessa-regiao-administrativa-15', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'nova-odessa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.28343 -22.7841,-47.2803 -22.7848,-47.27858 -22.78443,-47.27662 -22.7866,-47.2775 -22.7889,-47.27737 -22.78985,-47.27776 -22.79023,-47.28367 -22.79073,-47.28533 -22.79152,-47.28568 -22.7923,-47.28632 -22.79229,-47.28597 -22.78935,-47.28616 -22.78796,-47.28689 -22.78666,-47.28957 -22.78383,-47.29034 -22.78151,-47.2879 -22.78091,-47.2876 -22.78443,-47.28672 -22.78544,-47.28598 -22.78533,-47.28455 -22.78405,-47.28343 -22.7841)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'nova-odessa' AND n.slug = 'regiao-administrativa-15'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Nova Odessa', 'nova-odessa', 'Região Administrativa 16', 'regiao-administrativa-16', 'sp-nova-odessa-regiao-administrativa-16', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'nova-odessa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.27867 -22.77878,-47.27878 -22.78259,-47.27995 -22.78406,-47.27965 -22.78464,-47.28039 -22.78479,-47.28425 -22.78397,-47.28644 -22.7855,-47.28748 -22.78467,-47.28794 -22.77832,-47.28716 -22.77549,-47.28769 -22.77237,-47.28455 -22.77265,-47.27824 -22.7698,-47.27867 -22.77878)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'nova-odessa' AND n.slug = 'regiao-administrativa-16'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Nova Odessa', 'nova-odessa', 'Região Administrativa 17', 'regiao-administrativa-17', 'sp-nova-odessa-regiao-administrativa-17', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'nova-odessa', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.21835 -22.7959,-47.22189 -22.79653,-47.2235 -22.79629,-47.22438 -22.79576,-47.22618 -22.79238,-47.22614 -22.79134,-47.22721 -22.79024,-47.22738 -22.78816,-47.22849 -22.78751,-47.2356 -22.7738,-47.23776 -22.77148,-47.24654 -22.76443,-47.25064 -22.76056,-47.24262 -22.75908,-47.24105 -22.75826,-47.24015 -22.75743,-47.23817 -22.75427,-47.23631 -22.75337,-47.23519 -22.75211,-47.23416 -22.74957,-47.23154 -22.74774,-47.23107 -22.7452,-47.22975 -22.74249,-47.22995 -22.74036,-47.22861 -22.7329,-47.22776 -22.73174,-47.22694 -22.73138,-47.22431 -22.73149,-47.22195 -22.73232,-47.21227 -22.74078,-47.21096 -22.74251,-47.21096 -22.74812,-47.2107 -22.74867,-47.21113 -22.74982,-47.21051 -22.75213,-47.21202 -22.75375,-47.21166 -22.75461,-47.21263 -22.75609,-47.21291 -22.75733,-47.21351 -22.75813,-47.21418 -22.7579,-47.21565 -22.75826,-47.21588 -22.75932,-47.21705 -22.76085,-47.21637 -22.76569,-47.21759 -22.76828,-47.21723 -22.76949,-47.21777 -22.76981,-47.21776 -22.77081,-47.217 -22.77191,-47.21719 -22.77234,-47.21474 -22.7755,-47.21528 -22.77855,-47.21647 -22.7807,-47.21698 -22.78339,-47.21743 -22.78389,-47.21729 -22.78534,-47.21798 -22.78778,-47.21756 -22.78847,-47.21317 -22.79192,-47.21115 -22.79471,-47.21267 -22.79552,-47.21835 -22.7959)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'nova-odessa' AND n.slug = 'regiao-administrativa-17'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Osasco (3534401) — 60 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'osasco', 'Osasco', '/maps/sp-osasco.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Adalgisa', 'adalgisa', 'sp-osasco-adalgisa', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76498 -23.56298,-46.76542 -23.56352,-46.76642 -23.5638,-46.76751 -23.56261,-46.76869 -23.56264,-46.77041 -23.56473,-46.77192 -23.56505,-46.77247 -23.56851,-46.77305 -23.56928,-46.77313 -23.57018,-46.77741 -23.57085,-46.77762 -23.56931,-46.77598 -23.56927,-46.77623 -23.56734,-46.7751 -23.56715,-46.77557 -23.56339,-46.77611 -23.56242,-46.77319 -23.56225,-46.77342 -23.56169,-46.77269 -23.56127,-46.77434 -23.55669,-46.77473 -23.55652,-46.77092 -23.55544,-46.76943 -23.55438,-46.77135 -23.55229,-46.7717 -23.55192,-46.76981 -23.55041,-46.77023 -23.55003,-46.77007 -23.54976,-46.76908 -23.55005,-46.76851 -23.54943,-46.76791 -23.55023,-46.7664 -23.55025,-46.76604 -23.55063,-46.76682 -23.55222,-46.76603 -23.55237,-46.76457 -23.55375,-46.76244 -23.55492,-46.7607 -23.55542,-46.76223 -23.55676,-46.7624 -23.55817,-46.76351 -23.55946,-46.7636 -23.56096,-46.76468 -23.5614,-46.76498 -23.56298)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'adalgisa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Aliança', 'alianca', 'sp-osasco-alianca', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78444 -23.51003,-46.78829 -23.5118,-46.78837 -23.50877,-46.78884 -23.50702,-46.78837 -23.50544,-46.79027 -23.50279,-46.78952 -23.50297,-46.78949 -23.50259,-46.78745 -23.50202,-46.78718 -23.50101,-46.78663 -23.50166,-46.78635 -23.50366,-46.78464 -23.50257,-46.78362 -23.50261,-46.78304 -23.50423,-46.78391 -23.50502,-46.78334 -23.50594,-46.78224 -23.50644,-46.78082 -23.50651,-46.77957 -23.50748,-46.78074 -23.50999,-46.78258 -23.51185,-46.78444 -23.51003)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'alianca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Ayrosa', 'ayrosa', 'sp-osasco-ayrosa', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.75895 -23.51491,-46.75931 -23.51775,-46.75984 -23.51738,-46.76193 -23.5178,-46.76175 -23.51847,-46.76714 -23.51908,-46.76956 -23.51994,-46.76926 -23.52081,-46.77263 -23.52175,-46.77465 -23.52171,-46.77546 -23.52113,-46.77603 -23.5188,-46.77515 -23.51542,-46.77368 -23.51328,-46.77278 -23.5112,-46.76846 -23.51015,-46.76823 -23.50916,-46.76762 -23.50873,-46.76474 -23.50946,-46.7629 -23.50902,-46.76244 -23.50856,-46.76108 -23.50952,-46.76196 -23.50972,-46.76199 -23.5102,-46.76028 -23.51092,-46.75895 -23.51491)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'ayrosa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Bandeiras', 'bandeiras', 'sp-osasco-bandeiras', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81089 -23.55663,-46.80893 -23.5581,-46.80678 -23.55816,-46.80628 -23.55896,-46.80646 -23.55968,-46.80601 -23.5601,-46.80607 -23.56072,-46.80923 -23.56154,-46.8094 -23.56105,-46.81309 -23.56151,-46.8135 -23.56233,-46.81678 -23.56259,-46.81818 -23.56159,-46.82061 -23.55882,-46.82069 -23.55801,-46.82005 -23.55714,-46.81998 -23.55403,-46.82077 -23.55282,-46.82062 -23.55215,-46.82183 -23.54887,-46.8206 -23.54692,-46.81959 -23.54721,-46.81989 -23.54827,-46.81938 -23.54955,-46.81511 -23.55046,-46.81392 -23.55189,-46.81251 -23.55283,-46.8123 -23.55487,-46.8117 -23.55605,-46.81089 -23.55663)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'bandeiras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Baronesa', 'baronesa', 'sp-osasco-baronesa', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78698 -23.50114,-46.7884 -23.49881,-46.7923 -23.49596,-46.79302 -23.49493,-46.79222 -23.49224,-46.78927 -23.49113,-46.78856 -23.49072,-46.78778 -23.49195,-46.78502 -23.49392,-46.78204 -23.49523,-46.78405 -23.49901,-46.78363 -23.50254,-46.78464 -23.50257,-46.78635 -23.50366,-46.78698 -23.50114)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'baronesa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Bela Vista', 'bela-vista', 'sp-osasco-bela-vista', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78211 -23.55655,-46.7833 -23.55644,-46.79026 -23.55338,-46.78935 -23.55146,-46.78698 -23.55286,-46.7862 -23.554,-46.78584 -23.5521,-46.78232 -23.54512,-46.78143 -23.54437,-46.77963 -23.54461,-46.77779 -23.54418,-46.77622 -23.54525,-46.77567 -23.54495,-46.77556 -23.54411,-46.77517 -23.54479,-46.7751 -23.54685,-46.77541 -23.54731,-46.77512 -23.54762,-46.77602 -23.54838,-46.77741 -23.55182,-46.78046 -23.55447,-46.78141 -23.55657,-46.78211 -23.55655)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'bela-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Bonança', 'bonanca', 'sp-osasco-bonanca', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79724 -23.49171,-46.80008 -23.4907,-46.80016 -23.49106,-46.80552 -23.48898,-46.80433 -23.48595,-46.80204 -23.48506,-46.80084 -23.48545,-46.79961 -23.48488,-46.79854 -23.48521,-46.79701 -23.4871,-46.79587 -23.48706,-46.79568 -23.48616,-46.79335 -23.48572,-46.79341 -23.48469,-46.79222 -23.48445,-46.79262 -23.48387,-46.79051 -23.48518,-46.78989 -23.48597,-46.78995 -23.48646,-46.78732 -23.4872,-46.78688 -23.48775,-46.78735 -23.48907,-46.78876 -23.49091,-46.79197 -23.49224,-46.79547 -23.49157,-46.79656 -23.49194,-46.79724 -23.49171)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'bonanca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Bonfim', 'bonfim', 'sp-osasco-bonfim', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.77588 -23.52291,-46.77353 -23.52253,-46.77341 -23.5228,-46.77406 -23.52752,-46.77373 -23.52936,-46.77993 -23.52528,-46.78709 -23.5231,-46.78885 -23.52336,-46.79178 -23.52582,-46.79589 -23.52568,-46.79587 -23.52256,-46.79346 -23.52269,-46.78791 -23.52173,-46.77952 -23.52312,-46.77588 -23.52291)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'bonfim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Bussocaba', 'bussocaba', 'sp-osasco-bussocaba', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79064 -23.56849,-46.79148 -23.56888,-46.79337 -23.56795,-46.79351 -23.56676,-46.79524 -23.56449,-46.79797 -23.56297,-46.79586 -23.56272,-46.79583 -23.56224,-46.79544 -23.5622,-46.79531 -23.56156,-46.79441 -23.56072,-46.79333 -23.56048,-46.79246 -23.56466,-46.79215 -23.56502,-46.79136 -23.56483,-46.79109 -23.56543,-46.79059 -23.5655,-46.79041 -23.56466,-46.78754 -23.56314,-46.7832 -23.56193,-46.78342 -23.56577,-46.78385 -23.56538,-46.7842 -23.56557,-46.78595 -23.56681,-46.78605 -23.56729,-46.7897 -23.56969,-46.79064 -23.56849)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'bussocaba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Castelo Branco', 'castelo-branco', 'sp-osasco-castelo-branco', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80164 -23.51248,-46.80922 -23.5106,-46.80739 -23.50935,-46.8044 -23.50885,-46.80498 -23.506,-46.80295 -23.50487,-46.80184 -23.50475,-46.79987 -23.50568,-46.79902 -23.50712,-46.79849 -23.50736,-46.79693 -23.50537,-46.79683 -23.50495,-46.79307 -23.50428,-46.79307 -23.50302,-46.79277 -23.50289,-46.79156 -23.50352,-46.79243 -23.50378,-46.79159 -23.50486,-46.79092 -23.50506,-46.79074 -23.50462,-46.78838 -23.50539,-46.78878 -23.50735,-46.79147 -23.50998,-46.79119 -23.51048,-46.79141 -23.51249,-46.79328 -23.51208,-46.79458 -23.51237,-46.79424 -23.51427,-46.79243 -23.51501,-46.7928 -23.51582,-46.80164 -23.51248)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'castelo-branco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Centro', 'centro', 'sp-osasco-centro', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.7797 -23.5395,-46.78236 -23.53814,-46.78476 -23.53415,-46.78664 -23.53211,-46.78654 -23.53162,-46.78827 -23.5328,-46.78995 -23.53162,-46.79202 -23.52629,-46.7953 -23.52675,-46.79904 -23.52635,-46.79898 -23.52579,-46.8008 -23.52551,-46.80067 -23.52518,-46.79221 -23.52594,-46.79097 -23.52541,-46.78921 -23.52357,-46.7902 -23.52527,-46.78902 -23.52558,-46.78757 -23.52957,-46.78176 -23.52876,-46.77993 -23.52528,-46.77509 -23.52828,-46.77373 -23.52936,-46.77361 -23.52995,-46.77304 -23.53308,-46.77274 -23.53839,-46.77184 -23.53907,-46.77228 -23.53921,-46.77196 -23.53955,-46.77266 -23.53966,-46.77258 -23.54228,-46.77204 -23.54474,-46.77277 -23.5468,-46.77512 -23.54762,-46.77541 -23.54731,-46.7751 -23.54685,-46.77517 -23.54479,-46.77586 -23.54323,-46.77829 -23.5417,-46.7797 -23.5395)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Cidade das Flores', 'cidade-das-flores', 'sp-osasco-cidade-das-flores', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8049 -23.53794,-46.80466 -23.54006,-46.80501 -23.54138,-46.80543 -23.5416,-46.80532 -23.54225,-46.8073 -23.54215,-46.80836 -23.54318,-46.80943 -23.54197,-46.80965 -23.54154,-46.81025 -23.5416,-46.80996 -23.5407,-46.81024 -23.53918,-46.81009 -23.53303,-46.80554 -23.53216,-46.8049 -23.53794)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'cidade-das-flores'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Cidade de Deus', 'cidade-de-deus', 'sp-osasco-cidade-de-deus', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76777 -23.54536,-46.76737 -23.54592,-46.76543 -23.54666,-46.76569 -23.547,-46.76546 -23.54734,-46.7664 -23.54768,-46.76669 -23.54741,-46.76764 -23.549,-46.76908 -23.55005,-46.76993 -23.54973,-46.773 -23.55051,-46.77391 -23.54992,-46.77564 -23.55055,-46.77512 -23.54762,-46.77277 -23.5468,-46.77204 -23.54474,-46.77102 -23.54502,-46.77018 -23.54578,-46.77064 -23.54419,-46.76943 -23.54536,-46.76777 -23.54536)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'cidade-de-deus'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Cipava', 'cipava', 'sp-osasco-cipava', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78487 -23.55007,-46.78592 -23.55231,-46.7862 -23.554,-46.78698 -23.55286,-46.78935 -23.55146,-46.79026 -23.55338,-46.79248 -23.55288,-46.79033 -23.5476,-46.78826 -23.54278,-46.78489 -23.54423,-46.78558 -23.54312,-46.78553 -23.54251,-46.78372 -23.54385,-46.78143 -23.54437,-46.78261 -23.54541,-46.78487 -23.55007)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'cipava'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'City Bussocaba', 'city-bussocaba', 'sp-osasco-city-bussocaba', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.7842 -23.56557,-46.78385 -23.56538,-46.78342 -23.56577,-46.78327 -23.56531,-46.78334 -23.5627,-46.78238 -23.56306,-46.78285 -23.5642,-46.78237 -23.5644,-46.78372 -23.56885,-46.78329 -23.56952,-46.78163 -23.56877,-46.78037 -23.57047,-46.78009 -23.57184,-46.78183 -23.57475,-46.78514 -23.57417,-46.78668 -23.57527,-46.78903 -23.57472,-46.78996 -23.57414,-46.79082 -23.57438,-46.79048 -23.57026,-46.78605 -23.56729,-46.78595 -23.56681,-46.7842 -23.56557)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'city-bussocaba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Helena Maria', 'helena-maria', 'sp-osasco-helena-maria', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79626 -23.50036,-46.79977 -23.4991,-46.80184 -23.49758,-46.80253 -23.49645,-46.80416 -23.49628,-46.80585 -23.4933,-46.80633 -23.49365,-46.8069 -23.49303,-46.80409 -23.49359,-46.80082 -23.49368,-46.79839 -23.49495,-46.79513 -23.49405,-46.79293 -23.49495,-46.7923 -23.49596,-46.78832 -23.49889,-46.78712 -23.50158,-46.78745 -23.50202,-46.78949 -23.50259,-46.78952 -23.50297,-46.79444 -23.50084,-46.79533 -23.5012,-46.79626 -23.50036)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'helena-maria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Iapi', 'iapi', 'sp-osasco-iapi', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78653 -23.51831,-46.7928 -23.51582,-46.79243 -23.51501,-46.79424 -23.51427,-46.79455 -23.51339,-46.79451 -23.51233,-46.79328 -23.51208,-46.79141 -23.51249,-46.79119 -23.51048,-46.79147 -23.50998,-46.78878 -23.50735,-46.78837 -23.50877,-46.78829 -23.51156,-46.7879 -23.51176,-46.78444 -23.51003,-46.78258 -23.51185,-46.78439 -23.51445,-46.78553 -23.51857,-46.78653 -23.51831)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'iapi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Industrial Altino', 'industrial-altino', 'sp-osasco-industrial-altino', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.75643 -23.52498,-46.75699 -23.52639,-46.76018 -23.52936,-46.76031 -23.53034,-46.76174 -23.52839,-46.77013 -23.52148,-46.7675 -23.5215,-46.76528 -23.52212,-46.75643 -23.52498)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'industrial-altino'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Industrial Anhanguera', 'industrial-anhanguera', 'sp-osasco-industrial-anhanguera', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76829 -23.49596,-46.76926 -23.49362,-46.77366 -23.4934,-46.77629 -23.4938,-46.78325 -23.49389,-46.78306 -23.49336,-46.78076 -23.4929,-46.78083 -23.4918,-46.78493 -23.49227,-46.78558 -23.49257,-46.78492 -23.49332,-46.78569 -23.49344,-46.78778 -23.49195,-46.78845 -23.49081,-46.78647 -23.49065,-46.78585 -23.49172,-46.78479 -23.49125,-46.78186 -23.49169,-46.78064 -23.4913,-46.78494 -23.49095,-46.78538 -23.4906,-46.78688 -23.48775,-46.78615 -23.48575,-46.78706 -23.48449,-46.78624 -23.48442,-46.78588 -23.48385,-46.78661 -23.48114,-46.78507 -23.48034,-46.78385 -23.48063,-46.7832 -23.48003,-46.78316 -23.47915,-46.7841 -23.47763,-46.78392 -23.47728,-46.78272 -23.47655,-46.78255 -23.47581,-46.77938 -23.47596,-46.77949 -23.47487,-46.78013 -23.47413,-46.78008 -23.47238,-46.77952 -23.47069,-46.7789 -23.47034,-46.779 -23.46913,-46.77791 -23.46639,-46.77803 -23.46498,-46.77696 -23.46506,-46.77643 -23.4647,-46.77397 -23.46186,-46.7735 -23.46048,-46.77225 -23.45892,-46.76984 -23.45798,-46.76924 -23.45864,-46.77098 -23.45952,-46.77206 -23.46115,-46.77198 -23.462,-46.77267 -23.46294,-46.77482 -23.46444,-46.7758 -23.46858,-46.77499 -23.4706,-46.77508 -23.47183,-46.7738 -23.47244,-46.77314 -23.4734,-46.77172 -23.47363,-46.77003 -23.47574,-46.76981 -23.47733,-46.77046 -23.47993,-46.77003 -23.48114,-46.77011 -23.48357,-46.76768 -23.48713,-46.76633 -23.49129,-46.76385 -23.4926,-46.76388 -23.49296,-46.76493 -23.49294,-46.76529 -23.49352,-46.76614 -23.49353,-46.76535 -23.49442,-46.76528 -23.49503,-46.76743 -23.49646,-46.76823 -23.49801,-46.76869 -23.49805,-46.7689 -23.49728,-46.76829 -23.49596)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'industrial-anhanguera'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Industrial Autonomistas', 'industrial-autonomistas', 'sp-osasco-industrial-autonomistas', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76143 -23.53767,-46.76159 -23.53909,-46.76098 -23.53923,-46.76102 -23.54077,-46.7617 -23.54092,-46.7618 -23.54136,-46.76204 -23.54545,-46.7688 -23.54042,-46.77222 -23.53944,-46.77224 -23.53912,-46.77184 -23.53907,-46.77274 -23.53839,-46.77292 -23.5351,-46.77373 -23.52936,-46.77086 -23.53124,-46.76554 -23.53313,-46.76365 -23.53266,-46.76071 -23.52978,-46.75994 -23.53267,-46.76047 -23.5365,-46.76143 -23.53767)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'industrial-autonomistas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Industrial Centro', 'industrial-centro', 'sp-osasco-industrial-centro', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.77993 -23.52528,-46.78176 -23.52876,-46.78757 -23.52957,-46.78902 -23.52558,-46.78964 -23.52521,-46.7902 -23.52527,-46.78921 -23.52357,-46.78764 -23.52305,-46.77993 -23.52528)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'industrial-centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Industrial Mazzei', 'industrial-mazzei', 'sp-osasco-industrial-mazzei', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.77281 -23.49702,-46.77166 -23.49864,-46.77167 -23.49957,-46.77303 -23.49955,-46.77413 -23.5004,-46.77475 -23.49984,-46.77545 -23.5005,-46.77582 -23.49943,-46.77652 -23.49925,-46.77778 -23.50032,-46.77673 -23.50158,-46.77723 -23.50236,-46.77739 -23.5027,-46.7766 -23.50322,-46.77665 -23.50363,-46.7801 -23.50328,-46.78304 -23.50423,-46.78361 -23.50265,-46.78405 -23.49901,-46.78131 -23.49384,-46.77483 -23.49362,-46.77281 -23.49702)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'industrial-mazzei'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Industrial Remédios', 'industrial-remedios', 'sp-osasco-industrial-remedios', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.75954 -23.52331,-46.76748 -23.52088,-46.76926 -23.52081,-46.76956 -23.51994,-46.76693 -23.51903,-46.76175 -23.51847,-46.76193 -23.5178,-46.75974 -23.51736,-46.75825 -23.51829,-46.75734 -23.51946,-46.75688 -23.5195,-46.75702 -23.52361,-46.75643 -23.52381,-46.7564 -23.5235,-46.75379 -23.52369,-46.75354 -23.52149,-46.75227 -23.52142,-46.75224 -23.52032,-46.75083 -23.52077,-46.74742 -23.5204,-46.74921 -23.52376,-46.7514 -23.52504,-46.75444 -23.52496,-46.75954 -23.52331)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'industrial-remedios'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Jaguaribe', 'jaguaribe', 'sp-osasco-jaguaribe', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78215 -23.55826,-46.7832 -23.56193,-46.78754 -23.56314,-46.79041 -23.56466,-46.79082 -23.56557,-46.79136 -23.56483,-46.79227 -23.56499,-46.79249 -23.56367,-46.79395 -23.55727,-46.79355 -23.55521,-46.79248 -23.55288,-46.78968 -23.55357,-46.78313 -23.55649,-46.78141 -23.55657,-46.78107 -23.55582,-46.78036 -23.55594,-46.78078 -23.55715,-46.77866 -23.55817,-46.77928 -23.55917,-46.78006 -23.55934,-46.78148 -23.55841,-46.78126 -23.55797,-46.78196 -23.55774,-46.78215 -23.55826)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'jaguaribe'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Jardim Conceição', 'jardim-conceicao', 'sp-osasco-jardim-conceicao', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79717 -23.58285,-46.79798 -23.5837,-46.79874 -23.58301,-46.80079 -23.58333,-46.8019 -23.58247,-46.80264 -23.58357,-46.8052 -23.5841,-46.80706 -23.57368,-46.80767 -23.57376,-46.80848 -23.57296,-46.80831 -23.57138,-46.80931 -23.5705,-46.80779 -23.57003,-46.80763 -23.5704,-46.8072 -23.57101,-46.80496 -23.57069,-46.80333 -23.57099,-46.79849 -23.57486,-46.79627 -23.57569,-46.79482 -23.57563,-46.79168 -23.57736,-46.79156 -23.57821,-46.79268 -23.58032,-46.79458 -23.58123,-46.79489 -23.58238,-46.79717 -23.58285)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'jardim-conceicao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Jardim D''Abril', 'jardim-d-abril', 'sp-osasco-jardim-d-abril', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.77928 -23.55917,-46.77866 -23.55817,-46.77587 -23.55944,-46.77456 -23.55903,-46.77425 -23.56126,-46.77319 -23.56225,-46.77611 -23.56242,-46.77557 -23.56339,-46.7751 -23.56715,-46.77623 -23.56734,-46.77598 -23.56927,-46.77762 -23.56931,-46.77741 -23.57085,-46.7796 -23.57077,-46.78008 -23.57218,-46.78033 -23.5706,-46.78163 -23.56877,-46.78329 -23.56952,-46.78372 -23.56885,-46.78237 -23.5644,-46.78285 -23.5642,-46.78238 -23.56306,-46.78334 -23.5627,-46.78196 -23.55774,-46.78126 -23.55797,-46.78148 -23.55841,-46.78006 -23.55934,-46.77928 -23.55917)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'jardim-d-abril'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Jardim das Flores', 'jardim-das-flores', 'sp-osasco-jardim-das-flores', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.7948 -23.54101,-46.79657 -23.5403,-46.79993 -23.54013,-46.80033 -23.53601,-46.79986 -23.53595,-46.79949 -23.53392,-46.79906 -23.53405,-46.79825 -23.53333,-46.79154 -23.53261,-46.78982 -23.53248,-46.78896 -23.53314,-46.78827 -23.5328,-46.78758 -23.53431,-46.78825 -23.53896,-46.78872 -23.5387,-46.79119 -23.53963,-46.78951 -23.53992,-46.78952 -23.54107,-46.79027 -23.54127,-46.79019 -23.54221,-46.78963 -23.54232,-46.79041 -23.54283,-46.78942 -23.54292,-46.78886 -23.54247,-46.78826 -23.54278,-46.78885 -23.54385,-46.79173 -23.54336,-46.79355 -23.54438,-46.79342 -23.54344,-46.79504 -23.54337,-46.79465 -23.54238,-46.7948 -23.54101)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'jardim-das-flores'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Jardim Elvira', 'jardim-elvira', 'sp-osasco-jardim-elvira', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78946 -23.50394,-46.78862 -23.50509,-46.79074 -23.50462,-46.79092 -23.50506,-46.79159 -23.50486,-46.79243 -23.50378,-46.79156 -23.50352,-46.79277 -23.50289,-46.79307 -23.50302,-46.79307 -23.50428,-46.79683 -23.50495,-46.79673 -23.50538,-46.79773 -23.50655,-46.79813 -23.50657,-46.79812 -23.50615,-46.79931 -23.50664,-46.79987 -23.50568,-46.80179 -23.50499,-46.80148 -23.50428,-46.80171 -23.50263,-46.8003 -23.502,-46.80061 -23.50119,-46.80172 -23.5007,-46.80093 -23.49994,-46.80026 -23.50022,-46.79999 -23.49966,-46.80049 -23.49933,-46.80008 -23.49888,-46.79626 -23.50036,-46.79533 -23.5012,-46.79444 -23.50084,-46.7921 -23.50175,-46.79027 -23.50279,-46.78946 -23.50394)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'jardim-elvira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Jardim Novo Osasco', 'jardim-novo-osasco', 'sp-osasco-jardim-novo-osasco', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79482 -23.57563,-46.79627 -23.57569,-46.79849 -23.57486,-46.80333 -23.57099,-46.80058 -23.56869,-46.7974 -23.56735,-46.797 -23.56584,-46.79622 -23.56539,-46.7954 -23.56437,-46.7936 -23.56661,-46.79337 -23.56795,-46.79148 -23.56888,-46.79064 -23.56849,-46.7897 -23.56969,-46.79062 -23.57054,-46.79082 -23.57438,-46.78996 -23.57414,-46.78903 -23.57472,-46.78668 -23.57527,-46.78731 -23.57673,-46.78801 -23.57735,-46.78905 -23.57759,-46.79009 -23.57736,-46.7913 -23.57775,-46.79156 -23.57821,-46.79168 -23.57736,-46.79482 -23.57563)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'jardim-novo-osasco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Jardim Roberto', 'jardim-roberto', 'sp-osasco-jardim-roberto', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8047 -23.55268,-46.80896 -23.54871,-46.80937 -23.54714,-46.8106 -23.54586,-46.81118 -23.54456,-46.81122 -23.54369,-46.80965 -23.54154,-46.80836 -23.54318,-46.8073 -23.54215,-46.80532 -23.54225,-46.80529 -23.54279,-46.80303 -23.5427,-46.80051 -23.54427,-46.80051 -23.54538,-46.799 -23.54652,-46.80008 -23.54959,-46.79975 -23.55107,-46.80201 -23.5556,-46.80252 -23.55455,-46.8047 -23.55268)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'jardim-roberto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Km 18', 'km-18', 'sp-osasco-km-18', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79939 -23.53391,-46.79956 -23.5326,-46.79901 -23.53254,-46.79872 -23.53146,-46.80554 -23.53216,-46.80654 -23.52278,-46.80484 -23.52317,-46.80067 -23.52518,-46.8008 -23.52551,-46.79898 -23.52579,-46.79904 -23.52635,-46.79558 -23.52675,-46.79267 -23.52653,-46.79188 -23.52651,-46.78995 -23.53162,-46.78827 -23.5328,-46.78896 -23.53314,-46.78982 -23.53248,-46.79154 -23.53261,-46.79825 -23.53333,-46.79906 -23.53405,-46.79939 -23.53391)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'km-18'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Metalúrgicos', 'metalurgicos', 'sp-osasco-metalurgicos', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81669 -23.56782,-46.81816 -23.56554,-46.8178 -23.5623,-46.81818 -23.56159,-46.81678 -23.56259,-46.81424 -23.56242,-46.8137 -23.56288,-46.81175 -23.56291,-46.80938 -23.56382,-46.80976 -23.56499,-46.80938 -23.5657,-46.80939 -23.56691,-46.80867 -23.56688,-46.80921 -23.56956,-46.8079 -23.56953,-46.80779 -23.57003,-46.80938 -23.56971,-46.81192 -23.5685,-46.81457 -23.56932,-46.81669 -23.56782)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'metalurgicos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Munhoz Júnior', 'munhoz-junior', 'sp-osasco-munhoz-junior', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80721 -23.49338,-46.8069 -23.49303,-46.80633 -23.49365,-46.80585 -23.4933,-46.80425 -23.49621,-46.80253 -23.49645,-46.80184 -23.49758,-46.80008 -23.49888,-46.80049 -23.49933,-46.79999 -23.49966,-46.80026 -23.50022,-46.80093 -23.49994,-46.80172 -23.5007,-46.80061 -23.50119,-46.8003 -23.502,-46.80171 -23.50263,-46.80163 -23.50464,-46.80295 -23.50487,-46.80498 -23.506,-46.80438 -23.50872,-46.80464 -23.50896,-46.80707 -23.50925,-46.80845 -23.50995,-46.80821 -23.50676,-46.81029 -23.50417,-46.81106 -23.50229,-46.81199 -23.50179,-46.81236 -23.50063,-46.81194 -23.49821,-46.81122 -23.49711,-46.80948 -23.49571,-46.80904 -23.4946,-46.80721 -23.49338)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'munhoz-junior'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Mutinga', 'mutinga', 'sp-osasco-mutinga', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76709 -23.5061,-46.76522 -23.50668,-46.76441 -23.50793,-46.76268 -23.50855,-46.76277 -23.5089,-46.76488 -23.50946,-46.76762 -23.50873,-46.76823 -23.50916,-46.76854 -23.51018,-46.77212 -23.51111,-46.77297 -23.51097,-46.77466 -23.50949,-46.77557 -23.5072,-46.77589 -23.50438,-46.77739 -23.5027,-46.77707 -23.50222,-46.77574 -23.50179,-46.77349 -23.50202,-46.77219 -23.50299,-46.77008 -23.50348,-46.76953 -23.50467,-46.76709 -23.5061)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'mutinga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Padroeira', 'padroeira', 'sp-osasco-padroeira', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8092 -23.5579,-46.8117 -23.55605,-46.8123 -23.55487,-46.81251 -23.55283,-46.81392 -23.55189,-46.81483 -23.55064,-46.81903 -23.54975,-46.81954 -23.54938,-46.81989 -23.54827,-46.81977 -23.54771,-46.81829 -23.54829,-46.81493 -23.54845,-46.81378 -23.5489,-46.81091 -23.55001,-46.81058 -23.55061,-46.80896 -23.54871,-46.80252 -23.55455,-46.80214 -23.55558,-46.80057 -23.55742,-46.80176 -23.55836,-46.8032 -23.55848,-46.80491 -23.55923,-46.80631 -23.55815,-46.80738 -23.55833,-46.8092 -23.5579)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'padroeira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Paiva Ramos', 'paiva-ramos', 'sp-osasco-paiva-ramos', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78992 -23.48235,-46.79256 -23.4837,-46.79363 -23.4824,-46.79497 -23.48154,-46.79571 -23.48148,-46.79587 -23.48179,-46.79628 -23.48128,-46.79771 -23.4823,-46.79884 -23.48201,-46.80026 -23.48258,-46.8012 -23.48222,-46.80173 -23.48097,-46.80129 -23.47859,-46.80046 -23.47777,-46.79881 -23.47702,-46.79975 -23.47413,-46.79971 -23.47197,-46.7988 -23.47045,-46.79707 -23.4698,-46.79645 -23.46711,-46.79672 -23.46519,-46.79613 -23.46308,-46.79489 -23.46284,-46.79201 -23.46148,-46.79119 -23.46239,-46.78922 -23.46336,-46.78686 -23.46577,-46.78948 -23.4696,-46.78916 -23.47031,-46.78807 -23.47107,-46.7872 -23.47286,-46.78798 -23.47571,-46.78671 -23.47747,-46.78724 -23.47799,-46.78985 -23.47859,-46.79067 -23.47921,-46.7918 -23.47899,-46.79177 -23.47995,-46.78992 -23.48235)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'paiva-ramos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Parque Continental', 'parque-continental', 'sp-osasco-parque-continental', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76041 -23.53675,-46.75964 -23.53871,-46.76071 -23.54557,-46.75891 -23.54885,-46.76108 -23.54784,-46.76258 -23.54532,-46.76201 -23.54535,-46.7617 -23.54092,-46.76102 -23.54077,-46.76098 -23.53923,-46.76159 -23.53909,-46.76143 -23.53767,-46.76047 -23.5365,-46.76041 -23.53675)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'parque-continental'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Pestana', 'pestana', 'sp-osasco-pestana', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80188 -23.54354,-46.80311 -23.54268,-46.80529 -23.54279,-46.80543 -23.5416,-46.80499 -23.54133,-46.80464 -23.53985,-46.80554 -23.53216,-46.79872 -23.53146,-46.79901 -23.53254,-46.79956 -23.5326,-46.79987 -23.53557,-46.79986 -23.53595,-46.80033 -23.53601,-46.79993 -23.54013,-46.79713 -23.54022,-46.79507 -23.54083,-46.79699 -23.54211,-46.79692 -23.54335,-46.79767 -23.54552,-46.799 -23.54652,-46.80051 -23.54538,-46.80051 -23.54427,-46.80188 -23.54354)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'pestana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Piratininga', 'piratininga', 'sp-osasco-piratininga', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80066 -23.51956,-46.80298 -23.51658,-46.80564 -23.51431,-46.80788 -23.51369,-46.81323 -23.51379,-46.8103 -23.51247,-46.80922 -23.5106,-46.80288 -23.51207,-46.7856 -23.51868,-46.78594 -23.52023,-46.7868 -23.52117,-46.79499 -23.52208,-46.79836 -23.52129,-46.80066 -23.51956)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'piratininga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Platina', 'platina', 'sp-osasco-platina', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76286 -23.50203,-46.76565 -23.50118,-46.76445 -23.50103,-46.76444 -23.50038,-46.76524 -23.49995,-46.7658 -23.49811,-46.76664 -23.49781,-46.76619 -23.49883,-46.76806 -23.49951,-46.76935 -23.49927,-46.76981 -23.49957,-46.76955 -23.49803,-46.7689 -23.49728,-46.76869 -23.49805,-46.76823 -23.49801,-46.76743 -23.49646,-46.76528 -23.49503,-46.76535 -23.49442,-46.76614 -23.49353,-46.76529 -23.49352,-46.76493 -23.49294,-46.76388 -23.49296,-46.76385 -23.4926,-46.76322 -23.49255,-46.76158 -23.49335,-46.76049 -23.49332,-46.75928 -23.49335,-46.75856 -23.49437,-46.75614 -23.49492,-46.7555 -23.49645,-46.75624 -23.49668,-46.75723 -23.49775,-46.75745 -23.49976,-46.7598 -23.49995,-46.76028 -23.50096,-46.76146 -23.50162,-46.76181 -23.5024,-46.76286 -23.50203)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'platina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Portal D''Oeste', 'portal-d-oeste', 'sp-osasco-portal-d-oeste', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80145 -23.49359,-46.80409 -23.49359,-46.80692 -23.49304,-46.80542 -23.49015,-46.80552 -23.48898,-46.79657 -23.49204,-46.79538 -23.49247,-46.79448 -23.49223,-46.79229 -23.4925,-46.79302 -23.49493,-46.79513 -23.49405,-46.79839 -23.49495,-46.80145 -23.49359)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'portal-d-oeste'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Presidente Altino', 'presidente-altino', 'sp-osasco-presidente-altino', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76647 -23.53288,-46.77086 -23.53124,-46.77373 -23.52936,-46.77406 -23.52752,-46.77331 -23.52362,-46.7735 -23.5226,-46.77013 -23.52148,-46.76174 -23.52839,-46.76071 -23.52978,-46.76378 -23.53274,-46.7654 -23.53312,-46.76647 -23.53288)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'presidente-altino'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Quintaúna', 'quintauna', 'sp-osasco-quintauna', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81303 -23.53385,-46.81745 -23.53381,-46.81733 -23.53037,-46.81656 -23.52861,-46.81669 -23.52458,-46.8175 -23.52333,-46.81219 -23.52367,-46.80992 -23.52315,-46.8101 -23.53448,-46.81088 -23.53376,-46.81303 -23.53385)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'quintauna'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Raposo Tavares', 'raposo-tavares', 'sp-osasco-raposo-tavares', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80668 -23.58458,-46.80738 -23.58582,-46.80562 -23.5873,-46.80508 -23.58878,-46.80652 -23.59156,-46.80664 -23.59368,-46.80747 -23.5943,-46.80752 -23.59573,-46.809 -23.59865,-46.80891 -23.5999,-46.80759 -23.60205,-46.80917 -23.60278,-46.80803 -23.60382,-46.80752 -23.60488,-46.8081 -23.60628,-46.80744 -23.60836,-46.80777 -23.60907,-46.81037 -23.60494,-46.81175 -23.60488,-46.81303 -23.60467,-46.81596 -23.60314,-46.81795 -23.60023,-46.81765 -23.59893,-46.81461 -23.59548,-46.81326 -23.59324,-46.81352 -23.59105,-46.81328 -23.58879,-46.81648 -23.58821,-46.81671 -23.58778,-46.81629 -23.5866,-46.81219 -23.58637,-46.81115 -23.58602,-46.81007 -23.58485,-46.80668 -23.58458)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'raposo-tavares'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Remédios', 'remedios', 'sp-osasco-remedios', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.75688 -23.5195,-46.75762 -23.51936,-46.75825 -23.51829,-46.75931 -23.51775,-46.7589 -23.51523,-46.75986 -23.51243,-46.75797 -23.5131,-46.75799 -23.51382,-46.75746 -23.51395,-46.75773 -23.51438,-46.75782 -23.51564,-46.7575 -23.51606,-46.75466 -23.51655,-46.75297 -23.51725,-46.75317 -23.5196,-46.75224 -23.52032,-46.75227 -23.52142,-46.75354 -23.52149,-46.75379 -23.52369,-46.75702 -23.52361,-46.75688 -23.5195)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'remedios'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Rochdale', 'rochdale', 'sp-osasco-rochdale', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78158 -23.52211,-46.7868 -23.52117,-46.78589 -23.52012,-46.78439 -23.51445,-46.78285 -23.51214,-46.78074 -23.50999,-46.77957 -23.50748,-46.7809 -23.50648,-46.78325 -23.50604,-46.78389 -23.50495,-46.78188 -23.50369,-46.7801 -23.50328,-46.77687 -23.50357,-46.77619 -23.50393,-46.7758 -23.50468,-46.77555 -23.5073,-46.77466 -23.50949,-46.77268 -23.51119,-46.77515 -23.51542,-46.77603 -23.5188,-46.77546 -23.52113,-46.77402 -23.52186,-46.77858 -23.52266,-46.77853 -23.5224,-46.78158 -23.52211)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'rochdale'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Santa Fé', 'santa-fe', 'sp-osasco-santa-fe', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78255 -23.47581,-46.78272 -23.47655,-46.7841 -23.47757,-46.7835 -23.47875,-46.78445 -23.478,-46.78625 -23.4777,-46.78761 -23.4766,-46.78798 -23.47563,-46.7872 -23.47286,-46.78807 -23.47107,-46.78916 -23.47031,-46.78948 -23.4696,-46.78719 -23.46605,-46.78686 -23.46577,-46.78502 -23.46619,-46.78333 -23.46584,-46.78241 -23.46414,-46.7816 -23.46382,-46.78083 -23.46395,-46.78027 -23.46513,-46.778 -23.46501,-46.77787 -23.4662,-46.779 -23.46913,-46.7789 -23.47034,-46.77952 -23.47069,-46.78012 -23.47258,-46.78015 -23.47408,-46.77949 -23.47487,-46.77938 -23.47596,-46.78255 -23.47581)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'santa-fe'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Santa Maria', 'santa-maria', 'sp-osasco-santa-maria', true, 48)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80666 -23.57665,-46.8052 -23.5841,-46.80641 -23.58397,-46.80668 -23.58458,-46.80733 -23.58486,-46.81007 -23.58485,-46.81164 -23.58624,-46.81535 -23.58666,-46.81629 -23.5866,-46.81631 -23.58511,-46.81686 -23.58441,-46.81656 -23.58315,-46.81801 -23.58081,-46.8173 -23.58004,-46.81723 -23.57854,-46.81559 -23.57652,-46.81578 -23.57614,-46.8151 -23.57449,-46.81549 -23.574,-46.81537 -23.57316,-46.81463 -23.5724,-46.815 -23.57099,-46.81441 -23.56981,-46.81457 -23.56932,-46.81192 -23.5685,-46.80938 -23.56971,-46.80779 -23.57003,-46.80931 -23.5705,-46.80831 -23.57138,-46.80848 -23.57296,-46.80767 -23.57376,-46.80706 -23.57368,-46.80666 -23.57665)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'santa-maria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Santo Antônio', 'santo-antonio', 'sp-osasco-santo-antonio', true, 49)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.7952 -23.55228,-46.79339 -23.55241,-46.79248 -23.55288,-46.79355 -23.55521,-46.79395 -23.55727,-46.79314 -23.56053,-46.79382 -23.56044,-46.79453 -23.56093,-46.79531 -23.56156,-46.79544 -23.5622,-46.79583 -23.56224,-46.79586 -23.56272,-46.79797 -23.56297,-46.79895 -23.56161,-46.79995 -23.55818,-46.80201 -23.5556,-46.79973 -23.55089,-46.79752 -23.55212,-46.7952 -23.55228)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'santo-antonio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'São Pedro', 'sao-pedro', 'sp-osasco-sao-pedro', true, 50)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8123 -23.54951,-46.81455 -23.54851,-46.81837 -23.54828,-46.81977 -23.54771,-46.81959 -23.54721,-46.8206 -23.54692,-46.82129 -23.5453,-46.82075 -23.54382,-46.8186 -23.54236,-46.81774 -23.54178,-46.81733 -23.53997,-46.81745 -23.53381,-46.81095 -23.53375,-46.8101 -23.53448,-46.81023 -23.53989,-46.80996 -23.5407,-46.81025 -23.5416,-46.80989 -23.5417,-46.81122 -23.54369,-46.81118 -23.54456,-46.8106 -23.54586,-46.80937 -23.54714,-46.80896 -23.54871,-46.81058 -23.55061,-46.81091 -23.55001,-46.8123 -23.54951)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'sao-pedro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Setor Militar', 'setor-militar', 'sp-osasco-setor-militar', true, 51)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79587 -23.52256,-46.79589 -23.52568,-46.80067 -23.52518,-46.80484 -23.52317,-46.80654 -23.52278,-46.81219 -23.52367,-46.8175 -23.52333,-46.81723 -23.52172,-46.81755 -23.51967,-46.81709 -23.51816,-46.81633 -23.5168,-46.81407 -23.51442,-46.80736 -23.51436,-46.80528 -23.51547,-46.8004 -23.52079,-46.79883 -23.52183,-46.79587 -23.52256)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'setor-militar'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Três Montanhas', 'tres-montanhas', 'sp-osasco-tres-montanhas', true, 52)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78805 -23.47811,-46.78724 -23.47799,-46.7867 -23.47742,-46.78435 -23.47804,-46.78316 -23.47915,-46.7832 -23.48003,-46.7837 -23.48056,-46.78507 -23.48034,-46.78661 -23.48114,-46.78588 -23.48385,-46.78624 -23.48442,-46.78706 -23.48449,-46.78615 -23.48575,-46.78688 -23.48775,-46.78771 -23.48704,-46.78716 -23.48596,-46.78777 -23.48556,-46.78885 -23.4859,-46.7907 -23.48411,-46.79068 -23.48366,-46.78987 -23.48296,-46.78981 -23.48219,-46.79106 -23.48111,-46.79184 -23.47973,-46.79178 -23.47898,-46.79084 -23.47925,-46.78985 -23.47859,-46.78805 -23.47811)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'tres-montanhas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Umuarama', 'umuarama', 'sp-osasco-umuarama', true, 53)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.77322 -23.55599,-46.77473 -23.55652,-46.77422 -23.55862,-46.77567 -23.55948,-46.78078 -23.55715,-46.78036 -23.55594,-46.78107 -23.55582,-46.78059 -23.5547,-46.77741 -23.55182,-46.77597 -23.5483,-46.77512 -23.54762,-46.77564 -23.55055,-46.77391 -23.54992,-46.773 -23.55051,-46.77007 -23.54976,-46.77023 -23.55003,-46.7698 -23.55036,-46.7717 -23.55192,-46.76943 -23.55438,-46.77092 -23.55544,-46.77322 -23.55599)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'umuarama'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Veloso', 'veloso', 'sp-osasco-veloso', true, 54)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.804 -23.55896,-46.8032 -23.55848,-46.80176 -23.55836,-46.80057 -23.55742,-46.79946 -23.55927,-46.79893 -23.56165,-46.79754 -23.56347,-46.79555 -23.56429,-46.79575 -23.56501,-46.797 -23.56584,-46.7974 -23.56735,-46.80058 -23.56869,-46.80342 -23.57101,-46.80496 -23.57069,-46.80747 -23.5709,-46.80784 -23.56956,-46.80921 -23.56956,-46.80888 -23.56688,-46.80939 -23.56691,-46.80939 -23.56533,-46.80976 -23.56499,-46.80938 -23.56382,-46.81175 -23.56291,-46.8137 -23.56288,-46.81416 -23.56246,-46.81343 -23.56229,-46.81309 -23.56151,-46.8094 -23.56105,-46.80923 -23.56154,-46.80607 -23.56072,-46.80601 -23.5601,-46.80646 -23.55968,-46.80628 -23.55896,-46.80674 -23.55815,-46.80611 -23.55824,-46.80491 -23.55923,-46.804 -23.55896)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'veloso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Vila Campesina', 'vila-campesina', 'sp-osasco-vila-campesina', true, 55)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76777 -23.54536,-46.76943 -23.54536,-46.77064 -23.54419,-46.77018 -23.54578,-46.77102 -23.54502,-46.77204 -23.54474,-46.77262 -23.54187,-46.77246 -23.53964,-46.7688 -23.54042,-46.7631 -23.54447,-46.76267 -23.54519,-46.7638 -23.54497,-46.76543 -23.54666,-46.76737 -23.54592,-46.76777 -23.54536)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'vila-campesina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Vila Menck', 'vila-menck', 'sp-osasco-vila-menck', true, 56)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.77008 -23.50348,-46.77219 -23.50299,-46.77367 -23.50197,-46.77681 -23.50204,-46.77683 -23.50139,-46.77778 -23.50032,-46.77647 -23.49923,-46.77569 -23.49959,-46.77545 -23.5005,-46.77475 -23.49984,-46.77413 -23.5004,-46.77303 -23.49955,-46.77165 -23.49954,-46.77166 -23.49864,-46.77483 -23.49362,-46.76926 -23.49362,-46.76828 -23.49619,-46.76955 -23.49803,-46.76981 -23.49957,-46.76935 -23.49927,-46.76825 -23.49952,-46.76619 -23.49883,-46.76664 -23.49781,-46.7658 -23.49811,-46.76524 -23.49995,-46.76444 -23.50038,-46.76445 -23.50103,-46.7656 -23.50124,-46.76181 -23.5024,-46.76401 -23.50615,-46.76244 -23.50856,-46.76436 -23.50796,-46.76528 -23.50664,-46.76841 -23.5056,-46.76988 -23.5043,-46.77008 -23.50348)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'vila-menck'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Vila Militar', 'vila-militar', 'sp-osasco-vila-militar', true, 57)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80654 -23.52278,-46.80554 -23.53216,-46.81009 -23.53303,-46.80992 -23.52315,-46.80654 -23.52278)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'vila-militar'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Vila Osasco', 'vila-osasco', 'sp-osasco-vila-osasco', true, 58)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78561 -23.54266,-46.78489 -23.54423,-46.78886 -23.54247,-46.78942 -23.54292,-46.79041 -23.54283,-46.78963 -23.54232,-46.79019 -23.54221,-46.79027 -23.54127,-46.78952 -23.54107,-46.78951 -23.53992,-46.79134 -23.53957,-46.78872 -23.5387,-46.78825 -23.53896,-46.78758 -23.53431,-46.78827 -23.5328,-46.78654 -23.53162,-46.78664 -23.53211,-46.78476 -23.53415,-46.78249 -23.53779,-46.7797 -23.5395,-46.77829 -23.5417,-46.77601 -23.54302,-46.77556 -23.54411,-46.77567 -23.54495,-46.77643 -23.54522,-46.77773 -23.54419,-46.77984 -23.54462,-46.78295 -23.54413,-46.78561 -23.54266)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'vila-osasco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Vila Yara', 'vila-yara', 'sp-osasco-vila-yara', true, 59)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76404 -23.55405,-46.76603 -23.55237,-46.76682 -23.55222,-46.76609 -23.55056,-46.7664 -23.55025,-46.76782 -23.55028,-46.76851 -23.54943,-46.76764 -23.549,-46.76669 -23.54741,-46.7664 -23.54768,-46.76546 -23.54734,-46.76569 -23.547,-46.764 -23.54511,-46.76267 -23.54519,-46.76108 -23.54784,-46.75879 -23.54897,-46.75999 -23.54985,-46.75933 -23.55266,-46.76041 -23.55519,-46.7607 -23.55542,-46.7618 -23.55513,-46.76404 -23.55405)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'vila-yara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Vila Yolanda', 'vila-yolanda', 'sp-osasco-vila-yolanda', true, 60)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79339 -23.55241,-46.79833 -23.55184,-46.7997 -23.55096,-46.80009 -23.54973,-46.799 -23.54652,-46.79767 -23.54552,-46.79692 -23.54335,-46.79687 -23.54197,-46.79507 -23.54083,-46.79464 -23.54222,-46.79504 -23.54337,-46.79368 -23.54338,-46.79325 -23.54368,-46.79355 -23.54438,-46.79173 -23.54336,-46.78885 -23.54385,-46.79243 -23.5528,-46.7928 -23.55291,-46.79339 -23.55241)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'vila-yolanda'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Ouro Verde (3534807) — 5 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'ouro-verde', 'Ouro Verde', '/maps/sp-ouro-verde.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ouro Verde', 'ouro-verde', 'Centro', 'centro', 'sp-ouro-verde-centro', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ouro-verde', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-51.70094 -21.49073,-51.70413 -21.49069,-51.70405 -21.4877,-51.70303 -21.48772,-51.70302 -21.48675,-51.702 -21.48677,-51.69982 -21.48679,-51.69983 -21.48776,-51.69881 -21.48777,-51.69889 -21.49076,-51.70094 -21.49073)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ouro-verde' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ouro Verde', 'ouro-verde', 'Industrial', 'industrial', 'sp-ouro-verde-industrial', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ouro-verde', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-51.71017 -21.48569,-51.70981 -21.48315,-51.70176 -21.48294,-51.7018 -21.48388,-51.70186 -21.48677,-51.70302 -21.48675,-51.70303 -21.48772,-51.70405 -21.4877,-51.70409 -21.48877,-51.71021 -21.48856,-51.71017 -21.48569)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ouro-verde' AND n.slug = 'industrial'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ouro Verde', 'ouro-verde', 'Nova Esperança', 'nova-esperanca', 'sp-ouro-verde-nova-esperanca', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ouro-verde', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-51.7011 -21.49631,-51.70221 -21.49586,-51.7021 -21.49071,-51.69889 -21.49076,-51.69883 -21.48885,-51.69371 -21.48891,-51.69372 -21.4899,-51.69382 -21.49658,-51.69799 -21.49652,-51.6981 -21.50013,-51.69861 -21.50006,-51.69859 -21.49717,-51.7011 -21.49631)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ouro-verde' AND n.slug = 'nova-esperanca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ouro Verde', 'ouro-verde', 'Paraíso', 'paraiso', 'sp-ouro-verde-paraiso', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ouro-verde', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-51.7063 -21.49437,-51.71029 -21.49268,-51.71021 -21.48856,-51.7082 -21.48869,-51.70409 -21.48877,-51.70413 -21.49069,-51.7021 -21.49071,-51.70221 -21.49586,-51.7063 -21.49437)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ouro-verde' AND n.slug = 'paraiso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ouro Verde', 'ouro-verde', 'Primavera', 'primavera', 'sp-ouro-verde-primavera', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ouro-verde', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-51.69777 -21.48886,-51.69883 -21.48885,-51.69881 -21.48777,-51.69983 -21.48776,-51.69982 -21.48679,-51.70186 -21.48677,-51.70176 -21.48294,-51.6966 -21.48299,-51.69358 -21.48301,-51.69371 -21.48891,-51.69777 -21.48886)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ouro-verde' AND n.slug = 'primavera'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Paulínia (3536505) — 38 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'paulinia', 'Paulínia', '/maps/sp-paulinia.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Alto de Pinheiros', 'alto-de-pinheiros', 'sp-paulinia-alto-de-pinheiros', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.17998 -22.74523,-47.18079 -22.74592,-47.18249 -22.74426,-47.18218 -22.74321,-47.18437 -22.73968,-47.18403 -22.73891,-47.18445 -22.73872,-47.18562 -22.73913,-47.1857 -22.73752,-47.18362 -22.73687,-47.18017 -22.73843,-47.17464 -22.73647,-47.17424 -22.73732,-47.17274 -22.7364,-47.1702 -22.73804,-47.16917 -22.73828,-47.16698 -22.73711,-47.16645 -22.73587,-47.1655 -22.73411,-47.16408 -22.73507,-47.16277 -22.73624,-47.16143 -22.73863,-47.16168 -22.73885,-47.16024 -22.74096,-47.16056 -22.74171,-47.16432 -22.74515,-47.1647 -22.7454,-47.16631 -22.74479,-47.17401 -22.74103,-47.17361 -22.74509,-47.17405 -22.74509,-47.17406 -22.74552,-47.17939 -22.74659,-47.17959 -22.74638,-47.17918 -22.74601,-47.17998 -22.74523)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'alto-de-pinheiros'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Balneário Tropical', 'balneario-tropical', 'sp-paulinia-balneario-tropical', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.18402 -22.75293,-47.1832 -22.75139,-47.18053 -22.75508,-47.17966 -22.75687,-47.1794 -22.75984,-47.17897 -22.76081,-47.17519 -22.76264,-47.17268 -22.76166,-47.17239 -22.76012,-47.16843 -22.76176,-47.16752 -22.76179,-47.16555 -22.76863,-47.16764 -22.76863,-47.16889 -22.76935,-47.16919 -22.76994,-47.17214 -22.77124,-47.17276 -22.76959,-47.17337 -22.76908,-47.18096 -22.76432,-47.18705 -22.75673,-47.18453 -22.75266,-47.18402 -22.75293)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'balneario-tropical'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Bela Vista', 'bela-vista', 'sp-paulinia-bela-vista', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.1598 -22.74155,-47.16037 -22.74376,-47.15951 -22.74587,-47.1623 -22.74624,-47.16299 -22.7478,-47.16352 -22.75094,-47.16315 -22.75258,-47.16132 -22.75318,-47.16182 -22.75524,-47.1615 -22.7596,-47.16261 -22.76148,-47.16485 -22.76216,-47.16966 -22.76131,-47.1699 -22.75322,-47.16449 -22.75432,-47.16652 -22.75063,-47.16641 -22.74868,-47.16463 -22.74532,-47.16028 -22.74132,-47.1598 -22.74155)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'bela-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Belvedere do Lago', 'belvedere-do-lago', 'sp-paulinia-belvedere-do-lago', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.19462 -22.75844,-47.19298 -22.75934,-47.19347 -22.76038,-47.19503 -22.76022,-47.19647 -22.76086,-47.19843 -22.75997,-47.19669 -22.75996,-47.19662 -22.75764,-47.19723 -22.75755,-47.19943 -22.75501,-47.19941 -22.75061,-47.19976 -22.75058,-47.19845 -22.7469,-47.19115 -22.74631,-47.18741 -22.74803,-47.18889 -22.74951,-47.19354 -22.75678,-47.1941 -22.75695,-47.19486 -22.75798,-47.19462 -22.75844)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'belvedere-do-lago'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Betel', 'betel', 'sp-paulinia-betel', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.10086 -22.78562,-47.1016 -22.78665,-47.10168 -22.7894,-47.10296 -22.79227,-47.10276 -22.79559,-47.10302 -22.79668,-47.10472 -22.79827,-47.10857 -22.79946,-47.10999 -22.80067,-47.10986 -22.80522,-47.11068 -22.80817,-47.10925 -22.81163,-47.10884 -22.81702,-47.11994 -22.81027,-47.12149 -22.81328,-47.12219 -22.81374,-47.12481 -22.81364,-47.12729 -22.81078,-47.1289 -22.81094,-47.12829 -22.80761,-47.12975 -22.80756,-47.12886 -22.80306,-47.12898 -22.79363,-47.12831 -22.78513,-47.12795 -22.76526,-47.12819 -22.76405,-47.12914 -22.76242,-47.13319 -22.75794,-47.13012 -22.75777,-47.12932 -22.7581,-47.12893 -22.75752,-47.12872 -22.75773,-47.11712 -22.76189,-47.11619 -22.76189,-47.11372 -22.7634,-47.10703 -22.76891,-47.10558 -22.76871,-47.10079 -22.76573,-47.09919 -22.76603,-47.09597 -22.76986,-47.09638 -22.77295,-47.09449 -22.77661,-47.09554 -22.78039,-47.10086 -22.78562)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'betel'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Boa Esperança', 'boa-esperanca', 'sp-paulinia-boa-esperanca', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.14219 -22.76177,-47.1448 -22.75763,-47.14656 -22.75565,-47.1484 -22.75429,-47.15424 -22.75118,-47.15951 -22.74587,-47.15867 -22.7457,-47.15572 -22.7468,-47.1521 -22.74524,-47.14927 -22.74602,-47.14681 -22.74705,-47.14511 -22.74826,-47.14486 -22.74927,-47.14408 -22.74986,-47.14298 -22.7497,-47.14108 -22.74868,-47.12914 -22.76242,-47.12819 -22.76405,-47.12795 -22.76526,-47.12812 -22.77695,-47.12842 -22.77694,-47.12845 -22.77618,-47.12938 -22.77495,-47.13177 -22.77372,-47.13246 -22.77351,-47.13459 -22.7743,-47.14219 -22.76177)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'boa-esperanca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Bonfim', 'bonfim', 'sp-paulinia-bonfim', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.12743 -22.74114,-47.13128 -22.73984,-47.13523 -22.74023,-47.13713 -22.74314,-47.13526 -22.74512,-47.13559 -22.74589,-47.13612 -22.74648,-47.14343 -22.74986,-47.14477 -22.7494,-47.14498 -22.74837,-47.14681 -22.74705,-47.1521 -22.74524,-47.15572 -22.7468,-47.15867 -22.7457,-47.15951 -22.74587,-47.16037 -22.74369,-47.15969 -22.74139,-47.14588 -22.72694,-47.14473 -22.72518,-47.14248 -22.7178,-47.14358 -22.70719,-47.14507 -22.70379,-47.15085 -22.6964,-47.14957 -22.69471,-47.14922 -22.6924,-47.15034 -22.68893,-47.15042 -22.68754,-47.1495 -22.68551,-47.14842 -22.68445,-47.14767 -22.68442,-47.14731 -22.68498,-47.14715 -22.68852,-47.14622 -22.69073,-47.14554 -22.69134,-47.14392 -22.69144,-47.14331 -22.69099,-47.14169 -22.68482,-47.14053 -22.68337,-47.13893 -22.68341,-47.13843 -22.68397,-47.13692 -22.68817,-47.13426 -22.69108,-47.13394 -22.69194,-47.13401 -22.69436,-47.13097 -22.69471,-47.12858 -22.69382,-47.12664 -22.69377,-47.1262 -22.69432,-47.12572 -22.69691,-47.12507 -22.69755,-47.12419 -22.69777,-47.12338 -22.69727,-47.12215 -22.6951,-47.1222 -22.69402,-47.12789 -22.68778,-47.12816 -22.68682,-47.12758 -22.68563,-47.12112 -22.68263,-47.11671 -22.68201,-47.11203 -22.68654,-47.11026 -22.69003,-47.10753 -22.69003,-47.10412 -22.69063,-47.10206 -22.6879,-47.10073 -22.68785,-47.09963 -22.68942,-47.09813 -22.68923,-47.09772 -22.68847,-47.09859 -22.68622,-47.09741 -22.68547,-47.09624 -22.68573,-47.0953 -22.68718,-47.0945 -22.68768,-47.09334 -22.68768,-47.09239 -22.68717,-47.09135 -22.68544,-47.09052 -22.68549,-47.09005 -22.68622,-47.08909 -22.68622,-47.08848 -22.68762,-47.08727 -22.68822,-47.08297 -22.68708,-47.08195 -22.68576,-47.07386 -22.68032,-47.07222 -22.67997,-47.07118 -22.68044,-47.07077 -22.68158,-47.0692 -22.683,-47.06478 -22.68491,-47.06399 -22.68665,-47.06134 -22.69002,-47.06128 -22.6911,-47.05965 -22.69549,-47.05993 -22.69771,-47.06122 -22.70018,-47.06703 -22.70316,-47.06857 -22.70354,-47.07311 -22.70359,-47.08091 -22.70271,-47.0827 -22.70546,-47.08456 -22.71333,-47.08584 -22.71396,-47.09023 -22.71478,-47.09109 -22.7157,-47.09238 -22.71847,-47.09345 -22.71966,-47.09456 -22.72007,-47.09951 -22.72046,-47.10258 -22.72395,-47.10261 -22.72782,-47.10188 -22.73007,-47.10114 -22.73138,-47.09965 -22.73249,-47.09959 -22.733,-47.09966 -22.73441,-47.10107 -22.73666,-47.10197 -22.73992,-47.10195 -22.74207,-47.10118 -22.74615,-47.10164 -22.74899,-47.10129 -22.75042,-47.1078 -22.75415,-47.1094 -22.75467,-47.11163 -22.75744,-47.11221 -22.75733,-47.11236 -22.75687,-47.11209 -22.75573,-47.1114 -22.75517,-47.11124 -22.75408,-47.11142 -22.753,-47.11221 -22.75212,-47.11266 -22.75231,-47.11277 -22.7536,-47.11323 -22.7539,-47.11483 -22.75391,-47.11831 -22.75552,-47.11929 -22.75537,-47.1207 -22.75432,-47.12222 -22.75414,-47.12134 -22.74945,-47.12447 -22.74676,-47.12641 -22.74251,-47.12743 -22.74114)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'bonfim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Cascata', 'cascata', 'sp-paulinia-cascata', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.15584 -22.71752,-47.1511 -22.71517,-47.15317 -22.71143,-47.14797 -22.70895,-47.14549 -22.7092,-47.14418 -22.71155,-47.14298 -22.71129,-47.1425 -22.71806,-47.14506 -22.72589,-47.1598 -22.74155,-47.16026 -22.74129,-47.16277 -22.73624,-47.1655 -22.73411,-47.16687 -22.737,-47.16933 -22.73829,-47.17254 -22.73655,-47.17529 -22.734,-47.1724 -22.73103,-47.17339 -22.73013,-47.16832 -22.7249,-47.16653 -22.72725,-47.15821 -22.71868,-47.15584 -22.71752)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'cascata'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Dona Edith de Campos Favaro', 'dona-edith-de-campos-favaro', 'sp-paulinia-dona-edith-de-campos-favaro', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.18373 -22.74606,-47.18277 -22.74512,-47.18249 -22.74426,-47.18079 -22.74592,-47.17998 -22.74523,-47.17918 -22.74601,-47.17981 -22.74659,-47.1772 -22.74953,-47.17856 -22.75093,-47.17799 -22.75137,-47.17857 -22.75187,-47.17864 -22.75247,-47.18009 -22.75337,-47.18213 -22.75305,-47.18338 -22.75116,-47.18489 -22.74973,-47.18424 -22.74881,-47.18373 -22.74606)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'dona-edith-de-campos-favaro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Jardim América', 'jardim-america', 'sp-paulinia-jardim-america', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.14767 -22.77445,-47.14793 -22.77417,-47.14877 -22.77437,-47.14964 -22.77383,-47.15001 -22.77429,-47.15104 -22.77363,-47.15055 -22.77248,-47.15105 -22.7722,-47.14752 -22.77088,-47.14719 -22.7709,-47.14552 -22.77408,-47.14163 -22.78337,-47.14443 -22.78486,-47.14398 -22.78693,-47.14804 -22.78481,-47.15274 -22.78447,-47.15271 -22.78048,-47.15092 -22.77594,-47.14767 -22.77445)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'jardim-america'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Jardim de Itapoan', 'jardim-de-itapoan', 'sp-paulinia-jardim-de-itapoan', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.14137 -22.76916,-47.14486 -22.766,-47.14595 -22.76642,-47.1471 -22.76773,-47.14535 -22.76958,-47.14745 -22.77027,-47.14907 -22.76643,-47.15046 -22.7646,-47.1481 -22.76367,-47.14317 -22.76022,-47.13463 -22.77424,-47.13559 -22.77461,-47.14137 -22.76916)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'jardim-de-itapoan'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Jardim dos Calegaris', 'jardim-dos-calegaris', 'sp-paulinia-jardim-dos-calegaris', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.15556 -22.75707,-47.15319 -22.75185,-47.14753 -22.75486,-47.15335 -22.7609,-47.15455 -22.76217,-47.15678 -22.76068,-47.15854 -22.75865,-47.15842 -22.75792,-47.15715 -22.75676,-47.15606 -22.75749,-47.15556 -22.75707)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'jardim-dos-calegaris'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Jardim Flamboyant', 'jardim-flamboyant', 'sp-paulinia-jardim-flamboyant', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.17592 -22.78124,-47.17796 -22.78064,-47.17686 -22.77864,-47.16573 -22.7802,-47.1666 -22.78179,-47.1741 -22.78366,-47.17449 -22.78197,-47.17592 -22.78124)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'jardim-flamboyant'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Jardim Fortaleza', 'jardim-fortaleza', 'sp-paulinia-jardim-fortaleza', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.15327 -22.75206,-47.15556 -22.75707,-47.15606 -22.75749,-47.15715 -22.75676,-47.15842 -22.75792,-47.15854 -22.75865,-47.15797 -22.75928,-47.15889 -22.75902,-47.16154 -22.75693,-47.16187 -22.75466,-47.16132 -22.75318,-47.16207 -22.75278,-47.16301 -22.7527,-47.16344 -22.75196,-47.16299 -22.7478,-47.16217 -22.74611,-47.16064 -22.74582,-47.15951 -22.74587,-47.15327 -22.75206)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'jardim-fortaleza'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Jardim Harmonia', 'jardim-harmonia', 'sp-paulinia-jardim-harmonia', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.2096 -22.75446,-47.20922 -22.75565,-47.2081 -22.75666,-47.20844 -22.76024,-47.20792 -22.76104,-47.20459 -22.76,-47.20394 -22.76012,-47.20242 -22.76304,-47.20036 -22.76348,-47.201 -22.76672,-47.20259 -22.76907,-47.20304 -22.77446,-47.20252 -22.77892,-47.20338 -22.78107,-47.20374 -22.78926,-47.20502 -22.79205,-47.21115 -22.79471,-47.21317 -22.79192,-47.21792 -22.788,-47.21729 -22.78534,-47.21743 -22.78389,-47.21698 -22.78339,-47.21647 -22.7807,-47.21528 -22.77855,-47.21474 -22.7755,-47.21592 -22.77361,-47.21688 -22.7728,-47.21715 -22.77184,-47.21764 -22.7712,-47.21777 -22.76981,-47.21723 -22.76949,-47.21759 -22.76828,-47.2171 -22.76691,-47.21646 -22.76642,-47.21635 -22.76433,-47.21691 -22.76322,-47.21667 -22.7621,-47.21701 -22.76074,-47.21588 -22.75932,-47.2156 -22.75822,-47.21393 -22.75788,-47.21351 -22.75813,-47.21296 -22.75772,-47.21263 -22.75609,-47.21166 -22.75461,-47.21202 -22.75375,-47.21101 -22.75288,-47.21057 -22.75193,-47.21018 -22.7522,-47.2096 -22.75446)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'jardim-harmonia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Jardim Nossa Sra. Aparecida', 'jardim-nossa-sra-aparecida', 'sp-paulinia-jardim-nossa-sra-aparecida', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.14853 -22.7744,-47.14793 -22.77417,-47.14767 -22.77445,-47.15077 -22.77575,-47.15186 -22.77818,-47.15274 -22.78059,-47.15274 -22.78447,-47.15519 -22.78427,-47.15822 -22.78268,-47.15808 -22.7822,-47.15502 -22.78038,-47.15401 -22.77885,-47.15292 -22.77401,-47.15206 -22.77276,-47.15101 -22.7721,-47.15055 -22.77248,-47.15104 -22.77363,-47.15001 -22.77429,-47.14964 -22.77383,-47.14853 -22.7744)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'jardim-nossa-sra-aparecida'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Jardim Planalto', 'jardim-planalto', 'sp-paulinia-jardim-planalto', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.1751 -22.74571,-47.17361 -22.74509,-47.17401 -22.74103,-47.1647 -22.7454,-47.16665 -22.74976,-47.16641 -22.75094,-47.16449 -22.75432,-47.16779 -22.75366,-47.17487 -22.752,-47.17511 -22.75548,-47.17866 -22.75532,-47.18108 -22.7545,-47.18213 -22.75305,-47.18009 -22.75337,-47.17864 -22.75247,-47.17857 -22.75187,-47.17799 -22.75137,-47.17856 -22.75093,-47.17709 -22.74959,-47.17981 -22.74659,-47.1751 -22.74571)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'jardim-planalto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Jardim Vista Alegre', 'jardim-vista-alegre', 'sp-paulinia-jardim-vista-alegre', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.15 -22.75747,-47.14753 -22.75486,-47.1452 -22.7571,-47.14317 -22.76022,-47.14443 -22.76084,-47.14467 -22.76133,-47.14806 -22.76364,-47.15046 -22.7646,-47.15455 -22.76217,-47.15 -22.75747)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'jardim-vista-alegre'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Jardim Ypê', 'jardim-ype', 'sp-paulinia-jardim-ype', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.15512 -22.78046,-47.16713 -22.78821,-47.1689 -22.78711,-47.17287 -22.78572,-47.17368 -22.785,-47.1741 -22.78366,-47.1666 -22.78179,-47.16521 -22.77885,-47.16461 -22.77872,-47.16439 -22.77933,-47.16398 -22.77973,-47.16376 -22.77921,-47.16227 -22.77967,-47.16075 -22.77814,-47.1602 -22.77679,-47.16054 -22.77362,-47.15264 -22.77343,-47.15398 -22.77878,-47.15512 -22.78046)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'jardim-ype'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'João Aranha', 'joao-aranha', 'sp-paulinia-joao-aranha', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.18753 -22.71875,-47.18459 -22.71794,-47.17943 -22.71522,-47.17972 -22.71078,-47.17801 -22.70863,-47.17363 -22.70478,-47.1716 -22.69921,-47.16936 -22.69493,-47.16864 -22.69576,-47.16709 -22.69595,-47.16521 -22.69476,-47.16366 -22.69484,-47.16274 -22.69691,-47.16159 -22.69822,-47.15836 -22.69938,-47.1549 -22.69947,-47.15371 -22.69908,-47.15085 -22.6964,-47.14896 -22.69866,-47.14422 -22.70525,-47.14351 -22.70756,-47.14315 -22.71129,-47.14418 -22.71155,-47.14549 -22.7092,-47.14797 -22.70895,-47.15317 -22.71143,-47.1511 -22.71517,-47.15821 -22.71868,-47.16653 -22.72725,-47.16832 -22.7249,-47.17339 -22.73013,-47.1724 -22.73103,-47.17518 -22.7341,-47.17274 -22.7364,-47.17424 -22.73732,-47.17464 -22.73647,-47.18017 -22.73843,-47.18618 -22.73565,-47.1869 -22.73467,-47.18582 -22.73513,-47.18446 -22.73453,-47.18328 -22.7301,-47.18179 -22.72736,-47.18221 -22.72633,-47.18526 -22.72518,-47.18669 -22.7251,-47.18834 -22.72345,-47.18915 -22.72205,-47.18918 -22.72055,-47.18753 -22.71875)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'joao-aranha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Morumbi', 'morumbi', 'sp-paulinia-morumbi', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.14578 -22.77382,-47.14719 -22.7709,-47.14699 -22.7705,-47.14535 -22.76958,-47.1471 -22.76773,-47.14595 -22.76642,-47.14486 -22.766,-47.13559 -22.77461,-47.14397 -22.77778,-47.14578 -22.77382)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'morumbi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Nova Paulínia', 'nova-paulinia', 'sp-paulinia-nova-paulinia', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.15233 -22.76372,-47.15204 -22.76352,-47.15096 -22.76419,-47.14947 -22.76577,-47.14745 -22.77027,-47.147 -22.77047,-47.14748 -22.7709,-47.14768 -22.77071,-47.15073 -22.77206,-47.15265 -22.77076,-47.15411 -22.76712,-47.15272 -22.76542,-47.15233 -22.76372)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'nova-paulinia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Nova Veneza', 'nova-veneza', 'sp-paulinia-nova-veneza', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.18941 -22.76673,-47.19678 -22.76101,-47.19503 -22.76022,-47.19342 -22.76033,-47.19298 -22.75934,-47.19492 -22.7583,-47.19488 -22.75802,-47.19419 -22.75704,-47.19354 -22.75678,-47.18889 -22.74951,-47.18741 -22.74803,-47.18382 -22.75073,-47.1832 -22.75139,-47.18402 -22.75293,-47.18453 -22.75266,-47.18705 -22.75673,-47.18126 -22.76402,-47.17953 -22.76525,-47.17971 -22.76579,-47.18067 -22.76644,-47.18227 -22.76644,-47.18305 -22.76843,-47.18788 -22.76789,-47.18941 -22.76673)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'nova-veneza'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Parque Bom Retiro', 'parque-bom-retiro', 'sp-paulinia-parque-bom-retiro', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.18891 -22.79698,-47.18981 -22.79674,-47.1906 -22.79713,-47.19224 -22.79697,-47.19361 -22.79276,-47.19578 -22.78973,-47.1935 -22.78896,-47.19276 -22.78618,-47.19365 -22.78332,-47.18865 -22.78551,-47.18789 -22.78443,-47.18784 -22.78229,-47.17961 -22.78071,-47.17878 -22.78081,-47.17864 -22.78179,-47.17796 -22.78064,-47.17488 -22.78153,-47.17375 -22.78488,-47.17264 -22.78581,-47.1689 -22.78711,-47.16713 -22.78821,-47.17028 -22.7906,-47.17745 -22.80378,-47.18114 -22.80194,-47.18175 -22.79901,-47.18254 -22.79722,-47.18395 -22.79678,-47.18648 -22.79675,-47.18773 -22.79734,-47.18891 -22.79698)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'parque-bom-retiro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Parque Brasil 500', 'parque-brasil-500', 'sp-paulinia-parque-brasil-500', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.1303 -22.80112,-47.12886 -22.80228,-47.12975 -22.80756,-47.13745 -22.80723,-47.13868 -22.80793,-47.14093 -22.80821,-47.14263 -22.8097,-47.14594 -22.8092,-47.15038 -22.80999,-47.15242 -22.80964,-47.15622 -22.80781,-47.15564 -22.80966,-47.15746 -22.80797,-47.15954 -22.80497,-47.16086 -22.80433,-47.16246 -22.80555,-47.16393 -22.80543,-47.16386 -22.80622,-47.16442 -22.80616,-47.16462 -22.80662,-47.1663 -22.80643,-47.16691 -22.80733,-47.16726 -22.80712,-47.16794 -22.80772,-47.1684 -22.80746,-47.16859 -22.80786,-47.16891 -22.80765,-47.1695 -22.80808,-47.17056 -22.80815,-47.17185 -22.8087,-47.17414 -22.80777,-47.17402 -22.80699,-47.17549 -22.80592,-47.17594 -22.80488,-47.17722 -22.80476,-47.17708 -22.80402,-47.17745 -22.80378,-47.17006 -22.79035,-47.16678 -22.78788,-47.15822 -22.78268,-47.15488 -22.78435,-47.14947 -22.78456,-47.14733 -22.78502,-47.14212 -22.78805,-47.14018 -22.7887,-47.13981 -22.79127,-47.13916 -22.79147,-47.13943 -22.7919,-47.13874 -22.79209,-47.1303 -22.80112)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'parque-brasil-500'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Parque da Represa', 'parque-da-represa', 'sp-paulinia-parque-da-represa', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.20036 -22.76348,-47.20242 -22.76304,-47.20394 -22.76012,-47.20459 -22.76,-47.20792 -22.76104,-47.20839 -22.76042,-47.2081 -22.75666,-47.20926 -22.75558,-47.21113 -22.74982,-47.2107 -22.74867,-47.21096 -22.74812,-47.21078 -22.74414,-47.20924 -22.74527,-47.20796 -22.74774,-47.20662 -22.74844,-47.20352 -22.74857,-47.19858 -22.74693,-47.19976 -22.75058,-47.19941 -22.75061,-47.19943 -22.75501,-47.19723 -22.75755,-47.19662 -22.75764,-47.19669 -22.75996,-47.19843 -22.75997,-47.19647 -22.76086,-47.19678 -22.76101,-47.18788 -22.76789,-47.18305 -22.76843,-47.18262 -22.76795,-47.18262 -22.76722,-47.18227 -22.76644,-47.18067 -22.76644,-47.17953 -22.76525,-47.17271 -22.76968,-47.17449 -22.77487,-47.17864 -22.78179,-47.17878 -22.78081,-47.17961 -22.78071,-47.18767 -22.78236,-47.18974 -22.78169,-47.19358 -22.78262,-47.19362 -22.78418,-47.19276 -22.78618,-47.1935 -22.78896,-47.19578 -22.78973,-47.19917 -22.78742,-47.19984 -22.78737,-47.20095 -22.78801,-47.20273 -22.79109,-47.20502 -22.79205,-47.20367 -22.78892,-47.20338 -22.78107,-47.20252 -22.77892,-47.20304 -22.77446,-47.20259 -22.76907,-47.201 -22.76672,-47.20036 -22.76348)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'parque-da-represa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Parque Figueira', 'parque-figueira', 'sp-paulinia-parque-figueira', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.13918 -22.79164,-47.13933 -22.79126,-47.13981 -22.79127,-47.14005 -22.78884,-47.14398 -22.78693,-47.14443 -22.78486,-47.14163 -22.78337,-47.13989 -22.78671,-47.13952 -22.78827,-47.13773 -22.79021,-47.13536 -22.7906,-47.13547 -22.79403,-47.13395 -22.79722,-47.13874 -22.79209,-47.13943 -22.7919,-47.13918 -22.79164)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'parque-figueira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Recanto dos Pássaros', 'recanto-dos-passaros', 'sp-paulinia-recanto-dos-passaros', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.10829 -22.75437,-47.10531 -22.7586,-47.10573 -22.76433,-47.105 -22.76497,-47.10203 -22.7651,-47.10057 -22.7658,-47.10621 -22.76892,-47.10786 -22.76851,-47.11365 -22.76344,-47.11621 -22.76188,-47.11712 -22.76189,-47.12893 -22.75752,-47.12912 -22.75805,-47.1297 -22.75794,-47.13319 -22.75794,-47.14108 -22.74868,-47.13612 -22.74648,-47.13558 -22.74588,-47.13526 -22.74512,-47.13713 -22.74308,-47.13568 -22.74059,-47.13489 -22.74009,-47.13102 -22.73987,-47.1272 -22.74132,-47.12447 -22.74675,-47.12134 -22.74945,-47.12222 -22.75414,-47.1207 -22.75432,-47.11929 -22.75537,-47.11831 -22.75552,-47.11483 -22.75391,-47.11323 -22.7539,-47.11277 -22.7536,-47.11266 -22.75231,-47.11221 -22.75212,-47.11142 -22.753,-47.11124 -22.75408,-47.1114 -22.75517,-47.11209 -22.75573,-47.11236 -22.75687,-47.11221 -22.75733,-47.11163 -22.75744,-47.11 -22.75513,-47.10829 -22.75437)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'recanto-dos-passaros'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Saltinho', 'saltinho', 'sp-paulinia-saltinho', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.1926 -22.73022,-47.18871 -22.73224,-47.18618 -22.73565,-47.18362 -22.73687,-47.1857 -22.73752,-47.18556 -22.73917,-47.1885 -22.74048,-47.18954 -22.7425,-47.18849 -22.74513,-47.1886 -22.74633,-47.18969 -22.74702,-47.19024 -22.74664,-47.19189 -22.74631,-47.19845 -22.7469,-47.20277 -22.74838,-47.20537 -22.74868,-47.20796 -22.74774,-47.20924 -22.74527,-47.21078 -22.74414,-47.21089 -22.74185,-47.21049 -22.7404,-47.20769 -22.73879,-47.20624 -22.73598,-47.20092 -22.73034,-47.19928 -22.73006,-47.1952 -22.73111,-47.19421 -22.72979,-47.1926 -22.73022)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'saltinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Santa Cecília', 'santa-cecilia', 'sp-paulinia-santa-cecilia', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.16048 -22.76676,-47.1619 -22.76544,-47.16378 -22.76204,-47.16261 -22.76148,-47.16177 -22.76036,-47.16154 -22.75693,-47.15889 -22.75902,-47.15797 -22.75928,-47.15589 -22.76136,-47.15204 -22.76352,-47.1523 -22.7643,-47.15272 -22.76542,-47.15406 -22.76686,-47.15386 -22.76831,-47.15559 -22.76893,-47.15709 -22.76867,-47.15748 -22.76923,-47.16048 -22.76676)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'santa-cecilia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Santa Terezinha', 'santa-terezinha', 'sp-paulinia-santa-terezinha', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.14184 -22.78287,-47.14397 -22.77778,-47.13246 -22.77351,-47.12954 -22.77484,-47.1285 -22.77609,-47.12812 -22.77721,-47.12898 -22.79363,-47.12886 -22.80228,-47.13301 -22.79825,-47.13475 -22.796,-47.13558 -22.79335,-47.13536 -22.7906,-47.1376 -22.79028,-47.13956 -22.78842,-47.13989 -22.78671,-47.14184 -22.78287)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'santa-terezinha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'São Bento', 'sao-bento', 'sp-paulinia-sao-bento', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.18974 -22.78169,-47.18784 -22.78229,-47.18791 -22.78448,-47.18865 -22.78551,-47.19365 -22.78332,-47.19358 -22.78262,-47.18974 -22.78169)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'sao-bento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'São Domingos', 'sao-domingos', 'sp-paulinia-sao-domingos', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.18399 -22.73989,-47.18218 -22.74375,-47.18277 -22.74512,-47.18367 -22.74581,-47.18424 -22.74881,-47.18489 -22.74973,-47.18512 -22.74954,-47.18969 -22.74702,-47.1886 -22.74633,-47.18849 -22.74513,-47.18954 -22.7425,-47.1885 -22.74048,-47.18707 -22.73964,-47.18445 -22.73872,-47.18403 -22.73891,-47.18438 -22.73963,-47.18399 -22.73989)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'sao-domingos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'São Luiz', 'sao-luiz', 'sp-paulinia-sao-luiz', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.17224 -22.75256,-47.1699 -22.75322,-47.16966 -22.76131,-47.17239 -22.76012,-47.17253 -22.76155,-47.17429 -22.76254,-47.17519 -22.76264,-47.17907 -22.76071,-47.17966 -22.75687,-47.1808 -22.75479,-47.17866 -22.75532,-47.17511 -22.75548,-47.17487 -22.752,-47.17224 -22.75256)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'sao-luiz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Vila Bressani', 'vila-bressani', 'sp-paulinia-vila-bressani', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.1606 -22.7724,-47.16066 -22.77053,-47.15778 -22.76972,-47.15709 -22.76867,-47.15583 -22.76897,-47.15386 -22.76831,-47.15248 -22.77098,-47.15086 -22.77202,-47.15264 -22.77343,-47.16054 -22.77362,-47.1606 -22.7724)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'vila-bressani'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Vila José Paulino Nogueira', 'vila-jose-paulino-nogueira', 'sp-paulinia-vila-jose-paulino-nogueira', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.16466 -22.77256,-47.1648 -22.77014,-47.16564 -22.76887,-47.16752 -22.76179,-47.16597 -22.76202,-47.16378 -22.76204,-47.1619 -22.76544,-47.16048 -22.76676,-47.16054 -22.77362,-47.16195 -22.77367,-47.16208 -22.77328,-47.16429 -22.77354,-47.16466 -22.77256)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'vila-jose-paulino-nogueira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Vila Monte Alegre', 'vila-monte-alegre', 'sp-paulinia-vila-monte-alegre', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.17238 -22.7792,-47.17686 -22.77864,-47.17449 -22.77487,-47.17277 -22.77017,-47.17214 -22.77124,-47.16919 -22.76994,-47.16889 -22.76935,-47.16764 -22.76863,-47.16555 -22.76863,-47.1648 -22.77014,-47.16429 -22.77354,-47.16208 -22.77328,-47.16195 -22.77367,-47.16054 -22.77362,-47.16029 -22.77727,-47.16227 -22.77967,-47.16376 -22.77921,-47.16398 -22.77973,-47.16471 -22.77871,-47.16521 -22.77885,-47.16567 -22.78005,-47.17238 -22.7792)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'vila-monte-alegre'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Paulínia', 'paulinia', 'Vila Presidente Médici', 'vila-presidente-medici', 'sp-paulinia-vila-presidente-medici', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'paulinia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.15748 -22.76923,-47.15778 -22.76972,-47.16066 -22.77053,-47.16072 -22.7671,-47.16048 -22.76676,-47.15748 -22.76923)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'paulinia' AND n.slug = 'vila-presidente-medici'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Piracicaba (3538709) — 71 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'piracicaba', 'Piracicaba', '/maps/sp-piracicaba.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Agronomia', 'agronomia', 'sp-piracicaba-agronomia', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.62372 -22.71748,-47.62581 -22.71642,-47.63161 -22.71504,-47.63534 -22.71097,-47.63624 -22.71226,-47.64422 -22.70839,-47.64564 -22.70901,-47.64714 -22.70569,-47.64487 -22.70509,-47.64165 -22.70237,-47.63599 -22.69905,-47.63484 -22.69726,-47.63472 -22.6936,-47.63219 -22.69292,-47.62156 -22.69802,-47.62019 -22.69832,-47.61553 -22.69826,-47.61242 -22.7004,-47.60941 -22.70126,-47.6115 -22.70482,-47.61165 -22.70779,-47.6103 -22.71092,-47.6062 -22.71591,-47.606 -22.7175,-47.60654 -22.71988,-47.6056 -22.72132,-47.60453 -22.72185,-47.61794 -22.72031,-47.62141 -22.71897,-47.62372 -22.71748)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'agronomia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Água Branca', 'agua-branca', 'sp-piracicaba-agua-branca', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.61473 -22.7573,-47.61302 -22.75922,-47.61193 -22.76141,-47.6112 -22.76416,-47.61183 -22.7655,-47.61184 -22.7667,-47.61066 -22.76841,-47.60981 -22.77098,-47.60848 -22.77159,-47.61231 -22.77568,-47.61755 -22.77304,-47.61905 -22.77335,-47.62077 -22.77433,-47.62252 -22.774,-47.62213 -22.77171,-47.62147 -22.77124,-47.62084 -22.76975,-47.6231 -22.76768,-47.6214 -22.76552,-47.62038 -22.76492,-47.62114 -22.76416,-47.62269 -22.76605,-47.62431 -22.76732,-47.6229 -22.76947,-47.62347 -22.77114,-47.62784 -22.77599,-47.6305 -22.77788,-47.63805 -22.78174,-47.64444 -22.78207,-47.64304 -22.77841,-47.64697 -22.77745,-47.64742 -22.77909,-47.65111 -22.77821,-47.65171 -22.7796,-47.65184 -22.77921,-47.65619 -22.77949,-47.65759 -22.77795,-47.65697 -22.77622,-47.65598 -22.77537,-47.65385 -22.77488,-47.65237 -22.77378,-47.65128 -22.77359,-47.65068 -22.77293,-47.64992 -22.77313,-47.64905 -22.77347,-47.6484 -22.77204,-47.6433 -22.77167,-47.63977 -22.76912,-47.6366 -22.7606,-47.63694 -22.75682,-47.63758 -22.75534,-47.63673 -22.75418,-47.63674 -22.75274,-47.63486 -22.75485,-47.63108 -22.75233,-47.63339 -22.74763,-47.62944 -22.74703,-47.62962 -22.74634,-47.62664 -22.74502,-47.62696 -22.74656,-47.62467 -22.74703,-47.6218 -22.74871,-47.62146 -22.75042,-47.61799 -22.75351,-47.61473 -22.7573)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'agua-branca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Água das Pedras', 'agua-das-pedras', 'sp-piracicaba-agua-das-pedras', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.67466 -22.77904,-47.67257 -22.78149,-47.67337 -22.7821,-47.67408 -22.78163,-47.67295 -22.78293,-47.67262 -22.78271,-47.67204 -22.78338,-47.67725 -22.78599,-47.68138 -22.7888,-47.68266 -22.78916,-47.68393 -22.7883,-47.68314 -22.7868,-47.68274 -22.78461,-47.68462 -22.78236,-47.68793 -22.78052,-47.68904 -22.7792,-47.6913 -22.77361,-47.69259 -22.76912,-47.6932 -22.76799,-47.6957 -22.76544,-47.69775 -22.76164,-47.69475 -22.75782,-47.69335 -22.75545,-47.69163 -22.75417,-47.69073 -22.75609,-47.69112 -22.75853,-47.68897 -22.76309,-47.68464 -22.76603,-47.68062 -22.77028,-47.67962 -22.77246,-47.67527 -22.77708,-47.67578 -22.77782,-47.67466 -22.77904)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'agua-das-pedras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Água Santa', 'agua-santa', 'sp-piracicaba-agua-santa', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.60734 -22.6989,-47.61166 -22.69804,-47.61194 -22.695,-47.61526 -22.69486,-47.61549 -22.69253,-47.61325 -22.69086,-47.61361 -22.68702,-47.61427 -22.68518,-47.6135 -22.68487,-47.6155 -22.68009,-47.61287 -22.67954,-47.61025 -22.68054,-47.60855 -22.68041,-47.60462 -22.67928,-47.59965 -22.67649,-47.59735 -22.67199,-47.59704 -22.67067,-47.59734 -22.66906,-47.59949 -22.66566,-47.59971 -22.66332,-47.60027 -22.66122,-47.60297 -22.65829,-47.60356 -22.65638,-47.59985 -22.65306,-47.59937 -22.6513,-47.59474 -22.64907,-47.58983 -22.64791,-47.5825 -22.64788,-47.58063 -22.64716,-47.57948 -22.64846,-47.57442 -22.65037,-47.55937 -22.65913,-47.55281 -22.66594,-47.55311 -22.66986,-47.56942 -22.68141,-47.57117 -22.68203,-47.57748 -22.68275,-47.58067 -22.68504,-47.58259 -22.68536,-47.58307 -22.6849,-47.58321 -22.6837,-47.58561 -22.6825,-47.58667 -22.68065,-47.58734 -22.68024,-47.59067 -22.68075,-47.5937 -22.67947,-47.59493 -22.68042,-47.59487 -22.6819,-47.59577 -22.68391,-47.60036 -22.69199,-47.59967 -22.69278,-47.59992 -22.69434,-47.60239 -22.6999,-47.60734 -22.6989)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'agua-santa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Algodoal', 'algodoal', 'sp-piracicaba-algodoal', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66776 -22.68893,-47.66137 -22.69659,-47.66203 -22.69738,-47.66266 -22.6973,-47.6629 -22.6986,-47.66137 -22.69906,-47.66196 -22.69985,-47.6633 -22.69958,-47.6653 -22.70135,-47.66814 -22.70152,-47.66892 -22.70053,-47.66923 -22.6991,-47.67055 -22.6995,-47.67142 -22.69657,-47.67373 -22.69584,-47.67489 -22.69438,-47.67629 -22.69077,-47.67556 -22.69051,-47.67451 -22.69088,-47.67235 -22.69028,-47.6717 -22.69067,-47.67195 -22.69113,-47.67172 -22.69178,-47.66983 -22.69177,-47.66928 -22.69091,-47.66934 -22.689,-47.66818 -22.68855,-47.66776 -22.68893)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'algodoal'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Areião', 'areiao', 'sp-piracicaba-areiao', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.65388 -22.70366,-47.65469 -22.70438,-47.65483 -22.70565,-47.65733 -22.7031,-47.65751 -22.70224,-47.65153 -22.69633,-47.64025 -22.68722,-47.63461 -22.69352,-47.63484 -22.69726,-47.63561 -22.69877,-47.64165 -22.70237,-47.64487 -22.70509,-47.64714 -22.70569,-47.64855 -22.70273,-47.65388 -22.70366)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'areiao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Bairro Verde', 'bairro-verde', 'sp-piracicaba-bairro-verde', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.64424 -22.74924,-47.64426 -22.74517,-47.64578 -22.74224,-47.64501 -22.74201,-47.64357 -22.74376,-47.64029 -22.74426,-47.63973 -22.74505,-47.63968 -22.74591,-47.63876 -22.74611,-47.63764 -22.74892,-47.63668 -22.75308,-47.63696 -22.75469,-47.63823 -22.75577,-47.64339 -22.75739,-47.64433 -22.75715,-47.64338 -22.75584,-47.64313 -22.75457,-47.64423 -22.75055,-47.64424 -22.74924)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'bairro-verde'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Campestre', 'campestre', 'sp-piracicaba-campestre', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.65913 -22.76021,-47.65716 -22.75805,-47.65637 -22.7589,-47.65571 -22.75821,-47.65357 -22.75998,-47.6538 -22.76026,-47.65327 -22.76068,-47.65077 -22.75802,-47.65109 -22.75774,-47.64787 -22.75367,-47.64614 -22.75785,-47.64588 -22.75827,-47.6456 -22.75815,-47.64485 -22.76352,-47.64905 -22.77347,-47.65068 -22.77293,-47.65128 -22.77359,-47.65237 -22.77378,-47.65385 -22.77488,-47.65598 -22.77537,-47.65697 -22.77622,-47.65773 -22.77816,-47.66758 -22.7852,-47.66835 -22.78546,-47.66944 -22.78494,-47.6712 -22.78307,-47.67204 -22.78338,-47.67262 -22.78271,-47.67295 -22.78293,-47.67408 -22.78163,-47.67337 -22.7821,-47.67257 -22.78149,-47.6757 -22.77802,-47.67582 -22.77753,-47.67527 -22.77708,-47.67962 -22.77246,-47.68044 -22.77049,-47.68175 -22.76943,-47.6784 -22.76629,-47.67784 -22.76676,-47.67701 -22.76591,-47.67668 -22.76621,-47.67504 -22.7638,-47.67398 -22.76295,-47.67393 -22.76223,-47.67334 -22.7621,-47.67247 -22.76091,-47.67155 -22.76045,-47.67138 -22.75886,-47.66875 -22.75625,-47.66817 -22.75314,-47.66366 -22.75703,-47.65913 -22.76021)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'campestre'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Capim Fino', 'capim-fino', 'sp-piracicaba-capim-fino', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.61966 -22.66524,-47.61611 -22.66223,-47.6099 -22.65201,-47.60769 -22.65645,-47.60537 -22.65459,-47.60469 -22.65449,-47.60356 -22.65638,-47.60297 -22.65829,-47.60027 -22.66122,-47.59949 -22.66566,-47.59734 -22.66906,-47.59704 -22.67067,-47.5988 -22.67502,-47.60034 -22.67705,-47.60592 -22.67968,-47.60943 -22.68061,-47.61287 -22.67954,-47.6155 -22.68009,-47.61836 -22.67769,-47.62584 -22.67383,-47.62527 -22.67314,-47.6277 -22.67157,-47.61966 -22.66524)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'capim-fino'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Castelinho', 'castelinho', 'sp-piracicaba-castelinho', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66437 -22.7341,-47.6684 -22.73245,-47.67059 -22.7325,-47.67223 -22.73166,-47.67203 -22.72651,-47.67025 -22.72437,-47.66964 -22.72471,-47.66933 -22.72575,-47.66848 -22.72656,-47.66558 -22.72887,-47.66461 -22.73067,-47.66348 -22.7318,-47.65888 -22.7335,-47.66037 -22.73486,-47.66231 -22.73519,-47.66437 -22.7341)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'castelinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'CECAP', 'cecap', 'sp-piracicaba-cecap', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.5975 -22.77611,-47.59958 -22.7752,-47.60054 -22.77437,-47.60141 -22.77274,-47.60095 -22.77103,-47.6022 -22.77019,-47.59753 -22.76733,-47.59509 -22.76598,-47.59435 -22.76884,-47.59184 -22.77431,-47.59338 -22.77412,-47.59229 -22.77467,-47.59179 -22.77587,-47.59241 -22.77678,-47.59375 -22.7771,-47.5975 -22.77611)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'cecap'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Centro', 'centro', 'sp-piracicaba-centro', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.6512 -22.73707,-47.66021 -22.73287,-47.66348 -22.7318,-47.66461 -22.73067,-47.66558 -22.72887,-47.6665 -22.72817,-47.66573 -22.72847,-47.66078 -22.72736,-47.65769 -22.72735,-47.65567 -22.72442,-47.65339 -22.72006,-47.65267 -22.72043,-47.65014 -22.71605,-47.64964 -22.71521,-47.64819 -22.71483,-47.64624 -22.71586,-47.64576 -22.7171,-47.6464 -22.71906,-47.6452 -22.71992,-47.64555 -22.72067,-47.645 -22.72089,-47.64485 -22.72147,-47.64543 -22.7228,-47.64488 -22.72305,-47.64685 -22.72705,-47.64674 -22.72861,-47.64804 -22.7344,-47.64767 -22.73706,-47.64682 -22.73849,-47.64688 -22.73923,-47.6512 -22.73707)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Chicó', 'chico', 'sp-piracicaba-chico', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.62029 -22.76475,-47.6214 -22.76552,-47.6231 -22.76768,-47.62279 -22.76826,-47.62104 -22.76931,-47.62083 -22.76992,-47.62147 -22.77124,-47.62213 -22.77171,-47.62242 -22.77375,-47.62313 -22.7752,-47.62416 -22.77584,-47.62438 -22.77798,-47.62488 -22.77852,-47.62428 -22.77952,-47.62447 -22.78032,-47.62352 -22.78281,-47.62464 -22.7833,-47.62462 -22.78455,-47.62523 -22.78518,-47.62736 -22.78397,-47.62867 -22.78429,-47.62999 -22.78396,-47.63093 -22.78452,-47.63202 -22.78444,-47.63273 -22.78534,-47.63161 -22.78551,-47.63181 -22.78633,-47.6308 -22.78694,-47.63149 -22.78745,-47.63092 -22.78814,-47.62999 -22.78836,-47.63005 -22.78887,-47.63166 -22.78895,-47.6339 -22.78999,-47.6352 -22.79152,-47.6354 -22.79232,-47.63605 -22.79274,-47.63714 -22.79202,-47.63817 -22.79233,-47.63914 -22.79166,-47.64055 -22.79134,-47.64183 -22.79195,-47.64279 -22.7932,-47.64354 -22.79307,-47.64419 -22.79362,-47.64575 -22.79351,-47.64755 -22.79571,-47.65007 -22.79579,-47.65098 -22.79665,-47.65037 -22.79753,-47.65061 -22.79789,-47.6528 -22.79861,-47.65334 -22.79917,-47.65433 -22.79913,-47.65587 -22.79752,-47.65788 -22.79944,-47.65892 -22.79935,-47.65994 -22.79853,-47.65111 -22.77821,-47.64742 -22.77909,-47.64697 -22.77745,-47.64304 -22.77841,-47.64444 -22.78207,-47.63805 -22.78174,-47.6305 -22.77788,-47.62784 -22.77599,-47.62347 -22.77114,-47.6229 -22.76947,-47.62431 -22.76732,-47.62269 -22.76605,-47.62114 -22.76416,-47.62029 -22.76475)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'chico'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Cidade Alta', 'cidade-alta', 'sp-piracicaba-cidade-alta', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.63555 -22.72838,-47.64083 -22.73793,-47.64258 -22.73813,-47.64784 -22.73558,-47.64804 -22.7344,-47.64674 -22.72861,-47.64694 -22.72741,-47.64563 -22.72477,-47.64488 -22.72305,-47.64543 -22.7228,-47.64485 -22.72147,-47.645 -22.72089,-47.64555 -22.72067,-47.6452 -22.71992,-47.64447 -22.72216,-47.64323 -22.72272,-47.64147 -22.71969,-47.64035 -22.71969,-47.64083 -22.7205,-47.63323 -22.72412,-47.63555 -22.72838)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'cidade-alta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Cidade Jardim', 'cidade-jardim', 'sp-piracicaba-cidade-jardim', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.6452 -22.71992,-47.6464 -22.71906,-47.64576 -22.71702,-47.64624 -22.71586,-47.64751 -22.71496,-47.64754 -22.71363,-47.64625 -22.71472,-47.6453 -22.71625,-47.64354 -22.71754,-47.64271 -22.71752,-47.64032 -22.71345,-47.63758 -22.71478,-47.6404 -22.71969,-47.64147 -22.71969,-47.64323 -22.72272,-47.64447 -22.72216,-47.6452 -22.71992)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'cidade-jardim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Cidade Judiciária', 'cidade-judiciaria', 'sp-piracicaba-cidade-judiciaria', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.59084 -22.77623,-47.5862 -22.77329,-47.5815 -22.76683,-47.58066 -22.76469,-47.5764 -22.7631,-47.57195 -22.75947,-47.57107 -22.75926,-47.56566 -22.76119,-47.56655 -22.76276,-47.56626 -22.76571,-47.56771 -22.76878,-47.5685 -22.76953,-47.57029 -22.77265,-47.57118 -22.77716,-47.57238 -22.78036,-47.57307 -22.78071,-47.57329 -22.78151,-47.57453 -22.78272,-47.58178 -22.78728,-47.58479 -22.78701,-47.59084 -22.77623)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'cidade-judiciaria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Clube de Campo', 'clube-de-campo', 'sp-piracicaba-clube-de-campo', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.64677 -22.70677,-47.64614 -22.7074,-47.64562 -22.70888,-47.64752 -22.71332,-47.64747 -22.7149,-47.64958 -22.71521,-47.65166 -22.71438,-47.65107 -22.71162,-47.65138 -22.70901,-47.65111 -22.70692,-47.65048 -22.70605,-47.64947 -22.70565,-47.64714 -22.70569,-47.64677 -22.70677)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'clube-de-campo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Conceição', 'conceicao', 'sp-piracicaba-conceicao', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.55784 -22.73538,-47.55819 -22.73642,-47.55809 -22.73806,-47.55961 -22.73997,-47.55978 -22.7412,-47.55952 -22.74268,-47.55736 -22.74442,-47.55758 -22.74633,-47.55949 -22.74893,-47.56252 -22.75193,-47.56297 -22.75419,-47.56519 -22.75752,-47.5658 -22.7596,-47.56566 -22.76119,-47.57107 -22.75926,-47.57166 -22.75937,-47.5764 -22.7631,-47.5781 -22.76399,-47.58043 -22.76454,-47.58105 -22.76549,-47.58227 -22.76382,-47.58296 -22.76405,-47.58347 -22.76354,-47.58046 -22.76227,-47.58349 -22.76019,-47.58216 -22.75994,-47.58198 -22.75946,-47.58056 -22.75883,-47.57898 -22.75729,-47.57988 -22.75432,-47.58129 -22.75206,-47.58114 -22.74978,-47.58168 -22.74619,-47.58413 -22.74429,-47.5852 -22.742,-47.58488 -22.7417,-47.58583 -22.7411,-47.58356 -22.7387,-47.58326 -22.73526,-47.58218 -22.7315,-47.58268 -22.72998,-47.58257 -22.72908,-47.58198 -22.72849,-47.58171 -22.72719,-47.57919 -22.72445,-47.5792 -22.72329,-47.5772 -22.71622,-47.57709 -22.71319,-47.57626 -22.71019,-47.57486 -22.70925,-47.57377 -22.70706,-47.574 -22.70407,-47.57474 -22.70374,-47.57487 -22.70181,-47.57573 -22.70061,-47.57218 -22.69231,-47.56712 -22.69261,-47.56472 -22.69558,-47.56427 -22.69726,-47.56254 -22.70021,-47.56104 -22.70415,-47.55916 -22.706,-47.56034 -22.70971,-47.55872 -22.7141,-47.56095 -22.71583,-47.56009 -22.71962,-47.55852 -22.72118,-47.55764 -22.72505,-47.557 -22.73251,-47.55784 -22.73538)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'conceicao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Dois Córregos', 'dois-corregos', 'sp-piracicaba-dois-corregos', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.59867 -22.7501,-47.60324 -22.75289,-47.60497 -22.75166,-47.61054 -22.74981,-47.61274 -22.75161,-47.61528 -22.74939,-47.61654 -22.74893,-47.62138 -22.74546,-47.61789 -22.74168,-47.61575 -22.74253,-47.61138 -22.74143,-47.6073 -22.7343,-47.60386 -22.73547,-47.59761 -22.73685,-47.58845 -22.73939,-47.58488 -22.7417,-47.5852 -22.742,-47.58413 -22.74429,-47.58168 -22.74619,-47.58143 -22.7489,-47.59247 -22.74978,-47.5929 -22.75054,-47.59483 -22.75045,-47.59617 -22.75144,-47.59604 -22.75236,-47.59788 -22.75372,-47.59867 -22.7501)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'dois-corregos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Dona Antônia', 'dona-antonia', 'sp-piracicaba-dona-antonia', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.69089 -22.79207,-47.68664 -22.78961,-47.68138 -22.7888,-47.67621 -22.7855,-47.6761 -22.78641,-47.67491 -22.7865,-47.67513 -22.78705,-47.67436 -22.78759,-47.67327 -22.79026,-47.66845 -22.78638,-47.66784 -22.7857,-47.66832 -22.78544,-47.66712 -22.78512,-47.65759 -22.77795,-47.65619 -22.77949,-47.65175 -22.77926,-47.65994 -22.79853,-47.66209 -22.7975,-47.6627 -22.7984,-47.66489 -22.79906,-47.66557 -22.79839,-47.66589 -22.79899,-47.66727 -22.79896,-47.66768 -22.79938,-47.66939 -22.79983,-47.67154 -22.79985,-47.67312 -22.80098,-47.67647 -22.80443,-47.67704 -22.80742,-47.68206 -22.8116,-47.6833 -22.81338,-47.68589 -22.81926,-47.68804 -22.81772,-47.68806 -22.81703,-47.68931 -22.81616,-47.68952 -22.81509,-47.691 -22.81532,-47.69228 -22.81498,-47.69018 -22.81206,-47.70127 -22.80797,-47.70341 -22.80452,-47.70285 -22.80423,-47.70262 -22.80262,-47.70181 -22.80226,-47.70076 -22.80236,-47.69984 -22.80145,-47.69605 -22.79519,-47.69089 -22.79207)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'dona-antonia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Glebas Califórnia', 'glebas-california', 'sp-piracicaba-glebas-california', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.6714 -22.72352,-47.67395 -22.7241,-47.67723 -22.72377,-47.67983 -22.72153,-47.68187 -22.72099,-47.68136 -22.7285,-47.6834 -22.72921,-47.68311 -22.72985,-47.6852 -22.72974,-47.69336 -22.73241,-47.69269 -22.72826,-47.6915 -22.72714,-47.69069 -22.72719,-47.68907 -22.7261,-47.68865 -22.72486,-47.68974 -22.72347,-47.69197 -22.72315,-47.6915 -22.72114,-47.6918 -22.72067,-47.6889 -22.71925,-47.68649 -22.71914,-47.68678 -22.7177,-47.68509 -22.71736,-47.68035 -22.71777,-47.68014 -22.71648,-47.67822 -22.7169,-47.67666 -22.71769,-47.67351 -22.72043,-47.67072 -22.7233,-47.6714 -22.72352)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'glebas-california'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Guamium', 'guamium', 'sp-piracicaba-guamium', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.62503 -22.66927,-47.63291 -22.67631,-47.64015 -22.68712,-47.64578 -22.69174,-47.65473 -22.69092,-47.6533 -22.68233,-47.65173 -22.6651,-47.65022 -22.66419,-47.64892 -22.662,-47.64092 -22.66553,-47.639 -22.66577,-47.63712 -22.66436,-47.63598 -22.66558,-47.63567 -22.66457,-47.63385 -22.66393,-47.6337 -22.66268,-47.63238 -22.66119,-47.63018 -22.65838,-47.62892 -22.6578,-47.62596 -22.65851,-47.62518 -22.65975,-47.62335 -22.65928,-47.62306 -22.65986,-47.62237 -22.65936,-47.62218 -22.65826,-47.62123 -22.6576,-47.62015 -22.65741,-47.61985 -22.65641,-47.61858 -22.65609,-47.61845 -22.65539,-47.61776 -22.65527,-47.61791 -22.65445,-47.61673 -22.65321,-47.61594 -22.6517,-47.61115 -22.65397,-47.61678 -22.66302,-47.62503 -22.66927)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'guamium'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Higienópolis', 'higienopolis', 'sp-piracicaba-higienopolis', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.64688 -22.73923,-47.64677 -22.73863,-47.64767 -22.73706,-47.64784 -22.73558,-47.64258 -22.73813,-47.64083 -22.73793,-47.64134 -22.74088,-47.64031 -22.74319,-47.63917 -22.74589,-47.63968 -22.74591,-47.63973 -22.74505,-47.64046 -22.74415,-47.64357 -22.74376,-47.64501 -22.74201,-47.64585 -22.74222,-47.64684 -22.74024,-47.64688 -22.73923)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'higienopolis'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Itaperu', 'itaperu', 'sp-piracicaba-itaperu', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.74319 -22.67473,-47.73557 -22.68077,-47.7373 -22.68216,-47.7358 -22.68305,-47.73469 -22.68481,-47.73428 -22.68826,-47.73232 -22.68937,-47.7339 -22.69139,-47.73555 -22.70061,-47.73614 -22.70145,-47.73958 -22.7039,-47.742 -22.7044,-47.74435 -22.70428,-47.75049 -22.7037,-47.75398 -22.70136,-47.75563 -22.69893,-47.75648 -22.6953,-47.75435 -22.69102,-47.75398 -22.68771,-47.75337 -22.68661,-47.74982 -22.68365,-47.74886 -22.68177,-47.74879 -22.68062,-47.74916 -22.67976,-47.75427 -22.67336,-47.74319 -22.67473)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'itaperu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Jaraguá', 'jaragua', 'sp-piracicaba-jaragua', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66859 -22.74102,-47.669 -22.73903,-47.66786 -22.73707,-47.66799 -22.73631,-47.66871 -22.73519,-47.67211 -22.73218,-47.67223 -22.73166,-47.67045 -22.73251,-47.6684 -22.73245,-47.66331 -22.73485,-47.66546 -22.73872,-47.66523 -22.73986,-47.66464 -22.73969,-47.66396 -22.74016,-47.66637 -22.74092,-47.66789 -22.74197,-47.66859 -22.74102)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'jaragua'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Jardim Abaeté', 'jardim-abaete', 'sp-piracicaba-jardim-abaete', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.6068 -22.72161,-47.60308 -22.73049,-47.60179 -22.73597,-47.6062 -22.7348,-47.60928 -22.73313,-47.61147 -22.73185,-47.61061 -22.73136,-47.61078 -22.73008,-47.61426 -22.72086,-47.6068 -22.72161)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'jardim-abaete'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Jardim Califórnia', 'jardim-california', 'sp-piracicaba-jardim-california', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.64484 -22.76278,-47.64561 -22.75873,-47.64543 -22.7578,-47.643 -22.75733,-47.63758 -22.75534,-47.63694 -22.75682,-47.63665 -22.76087,-47.63977 -22.76912,-47.6433 -22.77167,-47.64843 -22.77204,-47.64489 -22.76366,-47.64484 -22.76278)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'jardim-california'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Jardim Caxambu', 'jardim-caxambu', 'sp-piracicaba-jardim-caxambu', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.63697 -22.75111,-47.63782 -22.74835,-47.63986 -22.74404,-47.63573 -22.74696,-47.63346 -22.7477,-47.63108 -22.75233,-47.63486 -22.75485,-47.63674 -22.75274,-47.63697 -22.75111)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'jardim-caxambu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Jardim Elite', 'jardim-elite', 'sp-piracicaba-jardim-elite', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.64122 -22.74146,-47.64135 -22.74032,-47.64074 -22.7387,-47.64081 -22.73775,-47.63887 -22.73429,-47.6374 -22.73507,-47.63702 -22.73594,-47.63732 -22.73923,-47.63372 -22.7472,-47.63387 -22.74762,-47.63573 -22.74696,-47.63986 -22.74404,-47.64122 -22.74146)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'jardim-elite'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Jardim Itapuã', 'jardim-itapua', 'sp-piracicaba-jardim-itapua', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66399 -22.75665,-47.668 -22.7533,-47.66644 -22.75213,-47.66605 -22.75054,-47.66185 -22.75139,-47.659 -22.75116,-47.65917 -22.75153,-47.65759 -22.75155,-47.657 -22.75233,-47.65646 -22.75189,-47.65659 -22.7515,-47.65608 -22.75186,-47.66197 -22.75818,-47.66399 -22.75665)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'jardim-itapua'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Jardim Jupiá', 'jardim-jupia', 'sp-piracicaba-jardim-jupia', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.68014 -22.71648,-47.68035 -22.71777,-47.6828 -22.71735,-47.68678 -22.7177,-47.68649 -22.71914,-47.6889 -22.71925,-47.6918 -22.72067,-47.69202 -22.71964,-47.69171 -22.7193,-47.69244 -22.7185,-47.69288 -22.71846,-47.69376 -22.71939,-47.69563 -22.71884,-47.69535 -22.7181,-47.69588 -22.71664,-47.69647 -22.71441,-47.69706 -22.71423,-47.69534 -22.71432,-47.6943 -22.71257,-47.69395 -22.7101,-47.69284 -22.70931,-47.69139 -22.70644,-47.69157 -22.70534,-47.68853 -22.70254,-47.68689 -22.70421,-47.68637 -22.70729,-47.68516 -22.7065,-47.68151 -22.71067,-47.67625 -22.70685,-47.6772 -22.71516,-47.67666 -22.71769,-47.68014 -22.71648)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'jardim-jupia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Jardim Monumento', 'jardim-monumento', 'sp-piracicaba-jardim-monumento', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66279 -22.70895,-47.66618 -22.71528,-47.67043 -22.71339,-47.66927 -22.71124,-47.66899 -22.71069,-47.67172 -22.70817,-47.67138 -22.70617,-47.67049 -22.70534,-47.66955 -22.70599,-47.66755 -22.7042,-47.6651 -22.7065,-47.66448 -22.70624,-47.66231 -22.70823,-47.66279 -22.70895)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'jardim-monumento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Jardim Planalto', 'jardim-planalto', 'sp-piracicaba-jardim-planalto', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.67406 -22.74842,-47.67626 -22.74662,-47.67851 -22.74543,-47.67744 -22.74342,-47.67624 -22.74202,-47.67352 -22.74231,-47.6694 -22.74019,-47.66941 -22.73922,-47.67006 -22.73903,-47.67069 -22.73939,-47.67183 -22.73737,-47.67332 -22.73623,-47.6691 -22.73493,-47.66786 -22.73685,-47.669 -22.73903,-47.66872 -22.74114,-47.67012 -22.74482,-47.66907 -22.74531,-47.67023 -22.74693,-47.66933 -22.74817,-47.66716 -22.74938,-47.66605 -22.75054,-47.66644 -22.75213,-47.668 -22.7533,-47.67406 -22.74842)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'jardim-planalto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Jardim Primavera', 'jardim-primavera', 'sp-piracicaba-jardim-primavera', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.64664 -22.69242,-47.65153 -22.69633,-47.65751 -22.70224,-47.66137 -22.69659,-47.66017 -22.69581,-47.66097 -22.69425,-47.65979 -22.69288,-47.65915 -22.69248,-47.65663 -22.69233,-47.65473 -22.69092,-47.64578 -22.69174,-47.64664 -22.69242)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'jardim-primavera'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Jardim São Francisco', 'jardim-sao-francisco', 'sp-piracicaba-jardim-sao-francisco', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.59181 -22.77429,-47.59435 -22.76884,-47.59618 -22.76153,-47.5959 -22.76038,-47.59466 -22.76185,-47.59369 -22.76395,-47.5925 -22.76386,-47.59189 -22.76426,-47.59167 -22.76369,-47.58977 -22.76289,-47.58349 -22.76019,-47.58046 -22.76227,-47.58347 -22.76354,-47.58296 -22.76405,-47.58227 -22.76382,-47.58105 -22.76549,-47.5815 -22.76683,-47.5862 -22.77329,-47.5908 -22.77617,-47.59181 -22.77429)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'jardim-sao-francisco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Mário Dedini', 'mario-dedini', 'sp-piracicaba-mario-dedini', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.65393 -22.66453,-47.6541 -22.66547,-47.65173 -22.6651,-47.6533 -22.68233,-47.65369 -22.68311,-47.6556 -22.68212,-47.65782 -22.68207,-47.6557 -22.68394,-47.65682 -22.68472,-47.65619 -22.68568,-47.65649 -22.687,-47.65969 -22.68709,-47.6602 -22.68547,-47.66077 -22.68496,-47.65922 -22.68399,-47.66114 -22.68145,-47.66143 -22.68163,-47.66807 -22.67518,-47.66808 -22.67214,-47.67031 -22.67045,-47.67575 -22.66474,-47.67713 -22.6624,-47.67824 -22.65839,-47.678 -22.65593,-47.67966 -22.65293,-47.67691 -22.65289,-47.67538 -22.65548,-47.67195 -22.65915,-47.66794 -22.66024,-47.6645 -22.65984,-47.66145 -22.66346,-47.66017 -22.66363,-47.65834 -22.66304,-47.65653 -22.66317,-47.65738 -22.66226,-47.65728 -22.66146,-47.65806 -22.6617,-47.65454 -22.65904,-47.65396 -22.65954,-47.65412 -22.66076,-47.65504 -22.66134,-47.6565 -22.66148,-47.65664 -22.66246,-47.65624 -22.6631,-47.65368 -22.66282,-47.65393 -22.66453)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'mario-dedini'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Monte Alegre', 'monte-alegre', 'sp-piracicaba-monte-alegre', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.56916 -22.68524,-47.56712 -22.69261,-47.57218 -22.69231,-47.57573 -22.70061,-47.57487 -22.70181,-47.57474 -22.70374,-47.574 -22.70407,-47.57377 -22.70553,-47.57377 -22.70706,-47.57547 -22.70978,-47.57626 -22.71019,-47.57981 -22.71026,-47.60575 -22.70762,-47.60727 -22.7114,-47.60653 -22.7153,-47.61066 -22.71037,-47.61165 -22.70779,-47.61164 -22.70561,-47.61104 -22.70363,-47.60941 -22.70126,-47.604 -22.70157,-47.60002 -22.70301,-47.59559 -22.70243,-47.59259 -22.69983,-47.58976 -22.69417,-47.58121 -22.68779,-47.57351 -22.68581,-47.56916 -22.68524)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'monte-alegre'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Monte Líbano', 'monte-libano', 'sp-piracicaba-monte-libano', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.65571 -22.75821,-47.65637 -22.7589,-47.65716 -22.75805,-47.65913 -22.76021,-47.66197 -22.75818,-47.65616 -22.75205,-47.65636 -22.75149,-47.657 -22.75233,-47.65759 -22.75155,-47.65917 -22.75153,-47.6582 -22.74975,-47.65747 -22.74988,-47.65745 -22.75047,-47.65658 -22.74927,-47.65572 -22.74976,-47.65528 -22.74932,-47.64787 -22.75367,-47.65109 -22.75774,-47.65077 -22.75802,-47.65327 -22.76068,-47.6538 -22.76026,-47.65357 -22.75998,-47.65571 -22.75821)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'monte-libano'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Morato', 'morato', 'sp-piracicaba-morato', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.67223 -22.73166,-47.67211 -22.73218,-47.6691 -22.73493,-47.67332 -22.73623,-47.67183 -22.73737,-47.67069 -22.73939,-47.67006 -22.73903,-47.66941 -22.73922,-47.6694 -22.74019,-47.67352 -22.74231,-47.67624 -22.74202,-47.67744 -22.74342,-47.67813 -22.74509,-47.67885 -22.74556,-47.68486 -22.74325,-47.68556 -22.74336,-47.68635 -22.74425,-47.68703 -22.74445,-47.69085 -22.74329,-47.69306 -22.7434,-47.69366 -22.74199,-47.69292 -22.7418,-47.69261 -22.74107,-47.69053 -22.73963,-47.69172 -22.73727,-47.69191 -22.73612,-47.69263 -22.73436,-47.69256 -22.73327,-47.69336 -22.73241,-47.6852 -22.72974,-47.68311 -22.72985,-47.6834 -22.72921,-47.68132 -22.72846,-47.68187 -22.72099,-47.67983 -22.72153,-47.67723 -22.72377,-47.67377 -22.72409,-47.67072 -22.7233,-47.66966 -22.72401,-47.67043 -22.72443,-47.67214 -22.72678,-47.67223 -22.73166)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'morato'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Morumbi', 'morumbi', 'sp-piracicaba-morumbi', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.62048 -22.74056,-47.62569 -22.73884,-47.62931 -22.73855,-47.63016 -22.738,-47.62936 -22.73673,-47.62851 -22.73281,-47.62737 -22.7309,-47.62711 -22.72633,-47.62644 -22.725,-47.62523 -22.72593,-47.61496 -22.7297,-47.6073 -22.7343,-47.61138 -22.74143,-47.61583 -22.74253,-47.62048 -22.74056)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'morumbi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Nhô Quim', 'nho-quim', 'sp-piracicaba-nho-quim', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66448 -22.70624,-47.6651 -22.7065,-47.66755 -22.7042,-47.66964 -22.70598,-47.67269 -22.70363,-47.67098 -22.7015,-47.67055 -22.6995,-47.66923 -22.6991,-47.66892 -22.70053,-47.66814 -22.70152,-47.66553 -22.7014,-47.6647 -22.70097,-47.66353 -22.69967,-47.66264 -22.69956,-47.66196 -22.69985,-47.66105 -22.7016,-47.65906 -22.70181,-47.65833 -22.70235,-47.66231 -22.70823,-47.66448 -22.70624)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'nho-quim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Nova América', 'nova-america', 'sp-piracicaba-nova-america', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.63468 -22.74529,-47.63732 -22.73923,-47.63702 -22.73594,-47.6374 -22.73507,-47.63887 -22.73429,-47.63704 -22.73102,-47.63649 -22.73166,-47.63557 -22.73177,-47.63457 -22.73254,-47.63194 -22.73646,-47.6305 -22.7379,-47.63086 -22.73853,-47.63156 -22.73999,-47.63048 -22.74233,-47.63097 -22.74396,-47.62928 -22.74679,-47.63364 -22.74774,-47.63468 -22.74529)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'nova-america'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Nova Piracicaba', 'nova-piracicaba', 'sp-piracicaba-nova-piracicaba', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66618 -22.7252,-47.67034 -22.7236,-47.67682 -22.71725,-47.6772 -22.71516,-47.67618 -22.70659,-47.67533 -22.70509,-47.67269 -22.70363,-47.67049 -22.70534,-47.67138 -22.70617,-47.67172 -22.70817,-47.66899 -22.71069,-47.67043 -22.71339,-47.66998 -22.7136,-47.66618 -22.71528,-47.66473 -22.71252,-47.65963 -22.7146,-47.65885 -22.71588,-47.6578 -22.71528,-47.65575 -22.71616,-47.65593 -22.71654,-47.65441 -22.71728,-47.65722 -22.72317,-47.65851 -22.72444,-47.66139 -22.72525,-47.66618 -22.7252)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'nova-piracicaba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Novo Horizonte', 'novo-horizonte', 'sp-piracicaba-novo-horizonte', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.67107 -22.75084,-47.66817 -22.75314,-47.66875 -22.75625,-47.6712 -22.75859,-47.67155 -22.76045,-47.67247 -22.76091,-47.67334 -22.7621,-47.67393 -22.76223,-47.67398 -22.76295,-47.67504 -22.7638,-47.67668 -22.76621,-47.67701 -22.76591,-47.67784 -22.76676,-47.67811 -22.76654,-47.6784 -22.76629,-47.68175 -22.76943,-47.68464 -22.76603,-47.68885 -22.76327,-47.69112 -22.75853,-47.69073 -22.75609,-47.69163 -22.75417,-47.68875 -22.75236,-47.68443 -22.75066,-47.67917 -22.74728,-47.67822 -22.74579,-47.67626 -22.74662,-47.67107 -22.75084)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'novo-horizonte'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Ondas', 'ondas', 'sp-piracicaba-ondas', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.68396 -22.69282,-47.67944 -22.68696,-47.67746 -22.68782,-47.67439 -22.69533,-47.6734 -22.696,-47.67165 -22.69638,-47.67069 -22.6982,-47.67062 -22.70032,-47.67121 -22.70189,-47.67269 -22.70363,-47.67466 -22.70475,-47.6757 -22.70554,-47.67625 -22.70685,-47.68151 -22.71067,-47.68516 -22.7065,-47.68637 -22.70729,-47.68696 -22.70405,-47.68929 -22.70136,-47.69028 -22.70095,-47.68828 -22.69836,-47.68727 -22.6983,-47.68687 -22.69754,-47.68565 -22.69392,-47.6853 -22.69147,-47.68396 -22.69282)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'ondas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Ondinhas', 'ondinhas', 'sp-piracicaba-ondinhas', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.6853 -22.69147,-47.68565 -22.69392,-47.68687 -22.69754,-47.68727 -22.6983,-47.68828 -22.69836,-47.69028 -22.70095,-47.68929 -22.70136,-47.68853 -22.70254,-47.69157 -22.70534,-47.69139 -22.70644,-47.69284 -22.70931,-47.69395 -22.7101,-47.6943 -22.71257,-47.69534 -22.71432,-47.69718 -22.71407,-47.69615 -22.71392,-47.69593 -22.71326,-47.70007 -22.71307,-47.70046 -22.71257,-47.7019 -22.71272,-47.70234 -22.71212,-47.70336 -22.7122,-47.70393 -22.71165,-47.70321 -22.70771,-47.70614 -22.70776,-47.70679 -22.70728,-47.70712 -22.70794,-47.70795 -22.70727,-47.70705 -22.70635,-47.70652 -22.70485,-47.7077 -22.69902,-47.70764 -22.69577,-47.70716 -22.69456,-47.70309 -22.69029,-47.70228 -22.68991,-47.69437 -22.68894,-47.69037 -22.6888,-47.68578 -22.68928,-47.68155 -22.6871,-47.67944 -22.68696,-47.68396 -22.69282,-47.6853 -22.69147)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'ondinhas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Parque da Rua do Porto', 'parque-da-rua-do-porto', 'sp-piracicaba-parque-da-rua-do-porto', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.65654 -22.72188,-47.65441 -22.71728,-47.65166 -22.71438,-47.64964 -22.71521,-47.65267 -22.72043,-47.65339 -22.72006,-47.65603 -22.72503,-47.65787 -22.72745,-47.66078 -22.72736,-47.66588 -22.72846,-47.66933 -22.72575,-47.67009 -22.72439,-47.66966 -22.72401,-47.66526 -22.72536,-47.66065 -22.72517,-47.658 -22.7241,-47.65654 -22.72188)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'parque-da-rua-do-porto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Parque Residencial Piracicaba', 'parque-residencial-piracicaba', 'sp-piracicaba-parque-residencial-piracicaba', true, 48)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.69662 -22.6812,-47.70349 -22.6798,-47.7229 -22.67741,-47.72255 -22.67558,-47.72122 -22.67556,-47.72073 -22.67371,-47.72021 -22.67315,-47.71831 -22.67306,-47.71664 -22.67141,-47.71257 -22.6693,-47.71121 -22.66928,-47.71095 -22.66898,-47.71127 -22.66863,-47.71055 -22.66826,-47.70891 -22.66843,-47.70682 -22.66964,-47.70717 -22.67206,-47.70632 -22.6733,-47.70143 -22.67469,-47.69969 -22.67464,-47.69989 -22.67505,-47.69094 -22.67771,-47.6913 -22.67865,-47.69045 -22.67953,-47.68796 -22.67902,-47.68719 -22.68304,-47.69662 -22.6812)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'parque-residencial-piracicaba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Paulicéia', 'pauliceia', 'sp-piracicaba-pauliceia', true, 49)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.64796 -22.75348,-47.65382 -22.75015,-47.65263 -22.74784,-47.6554 -22.74669,-47.65652 -22.74583,-47.65214 -22.73663,-47.64695 -22.73919,-47.64698 -22.7397,-47.64426 -22.74517,-47.64423 -22.75055,-47.64313 -22.75457,-47.64338 -22.75584,-47.64432 -22.75708,-47.64407 -22.75741,-47.64535 -22.75774,-47.64588 -22.75827,-47.64796 -22.75348)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'pauliceia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Paulista', 'paulista', 'sp-piracicaba-paulista', true, 50)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66037 -22.73486,-47.65888 -22.7335,-47.65214 -22.73663,-47.65643 -22.74552,-47.65935 -22.74363,-47.66158 -22.74291,-47.66118 -22.74218,-47.66464 -22.73969,-47.66523 -22.73986,-47.66546 -22.73872,-47.66334 -22.73472,-47.66231 -22.73519,-47.66037 -22.73486)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'paulista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Piracicamirim', 'piracicamirim', 'sp-piracicaba-piracicamirim', true, 51)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.62696 -22.74656,-47.62664 -22.74502,-47.62962 -22.74634,-47.63097 -22.74396,-47.63048 -22.74233,-47.63152 -22.73966,-47.63073 -22.73804,-47.63007 -22.73807,-47.62931 -22.73855,-47.62448 -22.73919,-47.61789 -22.74168,-47.62234 -22.74658,-47.6218 -22.74871,-47.62467 -22.74703,-47.62696 -22.74656)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'piracicamirim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Pompéia', 'pompeia', 'sp-piracicaba-pompeia', true, 52)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.61193 -22.76141,-47.61331 -22.75886,-47.61799 -22.75351,-47.62146 -22.75042,-47.62234 -22.74658,-47.62138 -22.74546,-47.61654 -22.74893,-47.61546 -22.74927,-47.61274 -22.75161,-47.61054 -22.74981,-47.60497 -22.75166,-47.60324 -22.75289,-47.59867 -22.7501,-47.59509 -22.76598,-47.6022 -22.77019,-47.60898 -22.77155,-47.60981 -22.77098,-47.61066 -22.76841,-47.61184 -22.7667,-47.61183 -22.7655,-47.6112 -22.76416,-47.61193 -22.76141)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'pompeia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Santa Cecília', 'santa-cecilia', 'sp-piracicaba-santa-cecilia', true, 53)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.62008 -22.72782,-47.62523 -22.72593,-47.62644 -22.725,-47.62564 -22.72442,-47.62497 -22.7232,-47.62476 -22.72004,-47.62379 -22.71859,-47.62377 -22.71777,-47.62372 -22.71748,-47.61897 -22.72,-47.61426 -22.72086,-47.61078 -22.73008,-47.61061 -22.73136,-47.61145 -22.7318,-47.61496 -22.7297,-47.62008 -22.72782)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'santa-cecilia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Santa Helena', 'santa-helena', 'sp-piracicaba-santa-helena', true, 54)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.67338 -22.78389,-47.6712 -22.78307,-47.66944 -22.78494,-47.66784 -22.7857,-47.67016 -22.78797,-47.67327 -22.79026,-47.67436 -22.78759,-47.67513 -22.78705,-47.67491 -22.7865,-47.6761 -22.78641,-47.67621 -22.7855,-47.67338 -22.78389)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'santa-helena'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Santa Rita', 'santa-rita', 'sp-piracicaba-santa-rita', true, 55)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.59604 -22.75236,-47.59617 -22.75144,-47.59495 -22.75049,-47.5929 -22.75054,-47.59247 -22.74978,-47.58143 -22.7489,-47.58114 -22.74978,-47.58129 -22.75206,-47.57988 -22.75432,-47.57898 -22.75729,-47.58056 -22.75883,-47.58198 -22.75946,-47.58216 -22.75994,-47.58296 -22.75996,-47.59167 -22.76369,-47.59189 -22.76426,-47.5925 -22.76386,-47.59369 -22.76395,-47.59466 -22.76185,-47.5959 -22.76038,-47.59618 -22.76153,-47.59788 -22.75372,-47.59604 -22.75236)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'santa-rita'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Santa Rosa', 'santa-rosa', 'sp-piracicaba-santa-rosa', true, 56)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.63516 -22.69291,-47.64025 -22.68722,-47.63337 -22.67687,-47.6277 -22.67157,-47.62527 -22.67314,-47.62584 -22.67383,-47.61836 -22.67769,-47.6155 -22.68009,-47.6135 -22.68487,-47.61427 -22.68518,-47.61361 -22.68702,-47.61325 -22.69086,-47.61379 -22.69117,-47.61552 -22.69259,-47.61526 -22.69486,-47.61194 -22.695,-47.61166 -22.69804,-47.60734 -22.6989,-47.60963 -22.70122,-47.61242 -22.7004,-47.61553 -22.69826,-47.62019 -22.69832,-47.62156 -22.69802,-47.63115 -22.69316,-47.6328 -22.69295,-47.63461 -22.69352,-47.63516 -22.69291)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'santa-rosa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Santa Terezinha', 'santa-terezinha', 'sp-piracicaba-santa-terezinha', true, 57)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.68329 -22.68362,-47.68719 -22.68304,-47.6879 -22.67853,-47.68727 -22.66579,-47.68941 -22.65784,-47.68458 -22.65645,-47.68397 -22.659,-47.67793 -22.65923,-47.67729 -22.66209,-47.67575 -22.66474,-47.67031 -22.67045,-47.66808 -22.67214,-47.66798 -22.67498,-47.6703 -22.67803,-47.67117 -22.67877,-47.67193 -22.67829,-47.67588 -22.67207,-47.67723 -22.67149,-47.67921 -22.67175,-47.67986 -22.67225,-47.6809 -22.67421,-47.68082 -22.67528,-47.67928 -22.67617,-47.67532 -22.67718,-47.67554 -22.68263,-47.67682 -22.68513,-47.68329 -22.68362)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'santa-terezinha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'São Dimas', 'sao-dimas', 'sp-piracicaba-sao-dimas', true, 58)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.64032 -22.71345,-47.64271 -22.71752,-47.64386 -22.71741,-47.6444 -22.71665,-47.6453 -22.71625,-47.64625 -22.71472,-47.64754 -22.71363,-47.64638 -22.71044,-47.64564 -22.70901,-47.64519 -22.70896,-47.64408 -22.70844,-47.63619 -22.71228,-47.63758 -22.71478,-47.64032 -22.71345)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'sao-dimas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'São Jorge', 'sao-jorge', 'sp-piracicaba-sao-jorge', true, 59)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.69378 -22.74498,-47.69291 -22.74452,-47.69306 -22.7434,-47.69085 -22.74329,-47.68703 -22.74445,-47.68635 -22.74425,-47.68556 -22.74336,-47.68486 -22.74325,-47.67961 -22.74552,-47.67815 -22.74562,-47.67917 -22.74728,-47.68443 -22.75066,-47.68875 -22.75236,-47.69277 -22.75489,-47.69775 -22.76164,-47.69993 -22.75904,-47.70352 -22.75629,-47.7029 -22.7557,-47.70381 -22.75499,-47.70308 -22.75435,-47.70247 -22.7538,-47.70256 -22.75292,-47.70112 -22.75292,-47.70173 -22.752,-47.70059 -22.75099,-47.70082 -22.75019,-47.69979 -22.74872,-47.69855 -22.74806,-47.69858 -22.74763,-47.69761 -22.74677,-47.69727 -22.7477,-47.69607 -22.74555,-47.69574 -22.74541,-47.69516 -22.74591,-47.69417 -22.74483,-47.69378 -22.74498)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'sao-jorge'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'São Judas', 'sao-judas', 'sp-piracicaba-sao-judas', true, 60)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.63294 -22.71908,-47.63323 -22.72412,-47.64083 -22.7205,-47.63712 -22.71395,-47.6353 -22.71099,-47.63272 -22.71385,-47.63294 -22.71908)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'sao-judas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Taquaral', 'taquaral', 'sp-piracicaba-taquaral', true, 61)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.59241 -22.77678,-47.59185 -22.77616,-47.59184 -22.77547,-47.59325 -22.7739,-47.59181 -22.77429,-47.58479 -22.78701,-47.58695 -22.78679,-47.59664 -22.79585,-47.607 -22.79702,-47.61121 -22.79638,-47.62827 -22.79058,-47.63005 -22.78887,-47.62999 -22.78836,-47.63124 -22.78788,-47.63149 -22.78724,-47.6308 -22.78694,-47.63181 -22.78633,-47.63161 -22.78551,-47.63273 -22.78534,-47.63202 -22.78444,-47.63075 -22.78454,-47.62999 -22.78396,-47.62867 -22.78429,-47.62736 -22.78397,-47.62523 -22.78518,-47.62462 -22.78455,-47.62464 -22.7833,-47.62389 -22.78294,-47.62352 -22.78281,-47.6235 -22.78223,-47.62411 -22.78143,-47.62447 -22.78032,-47.62428 -22.77952,-47.6249 -22.77863,-47.62438 -22.77798,-47.62416 -22.77584,-47.62343 -22.77565,-47.62252 -22.774,-47.62077 -22.77433,-47.6181 -22.77307,-47.61737 -22.7731,-47.61231 -22.77568,-47.60894 -22.77183,-47.6025 -22.77012,-47.60095 -22.77103,-47.60136 -22.77296,-47.59981 -22.77507,-47.59614 -22.77666,-47.594 -22.77709,-47.59241 -22.77678)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'taquaral'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Unileste', 'unileste', 'sp-piracicaba-unileste', true, 62)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.60453 -22.72185,-47.6056 -22.72132,-47.60654 -22.71988,-47.60596 -22.717,-47.60727 -22.7114,-47.60575 -22.70762,-47.57981 -22.71026,-47.57626 -22.71019,-47.57709 -22.71319,-47.5772 -22.71622,-47.5792 -22.72329,-47.57919 -22.72445,-47.58171 -22.72719,-47.58198 -22.72849,-47.58257 -22.72908,-47.58268 -22.72998,-47.58218 -22.7315,-47.58283 -22.73373,-47.58288 -22.7346,-47.58348 -22.73552,-47.58324 -22.73743,-47.58356 -22.7387,-47.58583 -22.7411,-47.58857 -22.73935,-47.60179 -22.73597,-47.60308 -22.73049,-47.6068 -22.72161,-47.60453 -22.72185)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'unileste'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Unisul', 'unisul', 'sp-piracicaba-unisul', true, 63)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.61559 -22.80212,-47.61532 -22.80274,-47.61223 -22.80173,-47.61148 -22.80267,-47.61008 -22.80269,-47.6099 -22.80133,-47.60499 -22.79985,-47.60294 -22.79669,-47.59664 -22.79585,-47.59602 -22.79864,-47.59459 -22.79993,-47.5926 -22.80049,-47.59115 -22.80142,-47.59013 -22.80275,-47.58994 -22.80465,-47.59025 -22.80531,-47.59453 -22.80848,-47.60051 -22.81029,-47.60507 -22.80994,-47.60677 -22.8106,-47.60854 -22.81191,-47.60964 -22.81211,-47.61133 -22.8111,-47.61737 -22.8048,-47.61928 -22.80186,-47.62392 -22.79934,-47.62483 -22.79789,-47.62664 -22.79287,-47.62827 -22.79058,-47.61436 -22.79534,-47.61485 -22.79665,-47.61466 -22.79763,-47.61379 -22.79967,-47.61236 -22.80062,-47.61401 -22.8011,-47.61385 -22.80158,-47.61559 -22.80212)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'unisul'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Vale do Sol', 'vale-do-sol', 'sp-piracicaba-vale-do-sol', true, 64)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.70034 -22.68048,-47.68976 -22.68256,-47.68898 -22.68382,-47.68968 -22.68534,-47.68979 -22.68758,-47.68867 -22.68898,-47.69512 -22.68899,-47.70157 -22.68979,-47.70309 -22.69029,-47.70751 -22.6953,-47.70756 -22.70055,-47.70662 -22.70341,-47.70652 -22.70485,-47.70705 -22.70635,-47.70863 -22.70767,-47.71032 -22.70776,-47.71231 -22.70595,-47.71231 -22.70466,-47.71113 -22.70197,-47.71134 -22.70096,-47.71211 -22.6997,-47.71526 -22.6975,-47.71799 -22.6958,-47.72235 -22.69028,-47.72705 -22.68797,-47.72943 -22.68783,-47.731 -22.6884,-47.72967 -22.68613,-47.72979 -22.68498,-47.72902 -22.6841,-47.72945 -22.68271,-47.7294 -22.68104,-47.72698 -22.67765,-47.72616 -22.67801,-47.72549 -22.67777,-47.72496 -22.67847,-47.72374 -22.67822,-47.7229 -22.67741,-47.70349 -22.6798,-47.70034 -22.68048)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'vale-do-sol'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Vila Cristina', 'vila-cristina', 'sp-piracicaba-vila-cristina', true, 65)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66347 -22.75097,-47.66645 -22.75045,-47.66679 -22.74972,-47.66933 -22.74817,-47.67023 -22.74693,-47.66907 -22.74531,-47.67012 -22.74482,-47.66877 -22.74066,-47.66789 -22.74197,-47.66555 -22.74057,-47.66396 -22.74016,-47.66118 -22.74218,-47.66158 -22.74291,-47.65963 -22.7434,-47.65643 -22.74552,-47.65652 -22.74583,-47.6554 -22.74669,-47.65263 -22.74784,-47.65382 -22.75015,-47.65528 -22.74932,-47.65572 -22.74976,-47.65658 -22.74927,-47.65741 -22.75046,-47.65768 -22.75022,-47.65747 -22.74988,-47.6582 -22.74975,-47.659 -22.75116,-47.6615 -22.75145,-47.66347 -22.75097)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'vila-cristina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Vila Fátima', 'vila-fatima', 'sp-piracicaba-vila-fatima', true, 66)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.65674 -22.68448,-47.6557 -22.68394,-47.65779 -22.68232,-47.65754 -22.68186,-47.6556 -22.68212,-47.65356 -22.68308,-47.65467 -22.69108,-47.65663 -22.69233,-47.65915 -22.69248,-47.65979 -22.69288,-47.66097 -22.69425,-47.66019 -22.69589,-47.66137 -22.69659,-47.66571 -22.69135,-47.66818 -22.68855,-47.66694 -22.68788,-47.66472 -22.68842,-47.66416 -22.688,-47.66375 -22.68683,-47.66325 -22.68663,-47.66227 -22.68733,-47.6605 -22.68669,-47.65976 -22.68708,-47.65649 -22.687,-47.65619 -22.68568,-47.6568 -22.68506,-47.65674 -22.68448)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'vila-fatima'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Vila Independência', 'vila-independencia', 'sp-piracicaba-vila-independencia', true, 67)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.62869 -22.71585,-47.62581 -22.71642,-47.62372 -22.71748,-47.62379 -22.71859,-47.62476 -22.72004,-47.62497 -22.7232,-47.62564 -22.72442,-47.62641 -22.72498,-47.62695 -22.72568,-47.62817 -22.72589,-47.63376 -22.7252,-47.63324 -22.72419,-47.63272 -22.71385,-47.63161 -22.71504,-47.62869 -22.71585)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'vila-independencia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Vila Industrial', 'vila-industrial', 'sp-piracicaba-vila-industrial', true, 68)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66159 -22.68147,-47.66114 -22.68145,-47.65922 -22.68399,-47.66077 -22.68496,-47.6602 -22.68547,-47.65969 -22.68709,-47.6605 -22.68669,-47.66227 -22.68733,-47.66331 -22.68664,-47.66472 -22.68842,-47.66694 -22.68788,-47.66914 -22.68882,-47.66944 -22.68934,-47.66937 -22.69134,-47.66983 -22.69177,-47.67172 -22.69178,-47.67195 -22.69113,-47.6717 -22.69067,-47.67235 -22.69028,-47.67451 -22.69088,-47.67556 -22.69051,-47.67629 -22.69077,-47.67675 -22.68895,-47.67746 -22.68782,-47.6793 -22.68698,-47.68155 -22.6871,-47.68521 -22.68912,-47.68696 -22.68934,-47.68867 -22.68898,-47.68951 -22.68804,-47.68979 -22.68758,-47.68972 -22.68559,-47.68898 -22.68382,-47.68976 -22.68256,-47.67682 -22.68513,-47.67554 -22.68263,-47.67532 -22.67718,-47.67928 -22.67617,-47.68082 -22.67528,-47.6809 -22.67421,-47.67986 -22.67225,-47.67854 -22.6715,-47.67692 -22.67156,-47.67561 -22.67231,-47.67349 -22.67609,-47.67133 -22.67873,-47.67057 -22.67833,-47.66807 -22.67518,-47.66159 -22.68147)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'vila-industrial'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Vila Monteiro', 'vila-monteiro', 'sp-piracicaba-vila-monteiro', true, 69)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.62817 -22.72589,-47.62695 -22.72568,-47.62737 -22.7309,-47.62851 -22.73281,-47.62936 -22.73673,-47.63014 -22.73796,-47.63089 -22.7377,-47.63194 -22.73646,-47.63474 -22.73235,-47.63557 -22.73177,-47.63649 -22.73166,-47.63704 -22.73102,-47.63376 -22.7252,-47.62817 -22.72589)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'vila-monteiro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Vila Resende', 'vila-resende', 'sp-piracicaba-vila-resende', true, 70)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.65963 -22.7146,-47.66473 -22.71252,-47.66311 -22.7094,-47.65833 -22.70235,-47.65906 -22.70181,-47.66113 -22.70153,-47.66196 -22.69985,-47.66137 -22.69906,-47.6629 -22.6986,-47.66266 -22.6973,-47.66203 -22.69738,-47.66137 -22.69659,-47.65764 -22.70178,-47.65726 -22.70305,-47.65483 -22.70565,-47.65469 -22.70438,-47.65402 -22.70372,-47.64855 -22.70273,-47.64714 -22.70569,-47.64947 -22.70565,-47.65086 -22.70643,-47.65138 -22.70901,-47.65112 -22.71222,-47.65168 -22.71445,-47.65441 -22.71728,-47.65593 -22.71654,-47.65575 -22.71616,-47.6578 -22.71528,-47.65885 -22.71588,-47.65963 -22.7146)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'vila-resende'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Piracicaba', 'piracicaba', 'Vila Sônia', 'vila-sonia', 'sp-piracicaba-vila-sonia', true, 71)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'piracicaba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.69969 -22.67464,-47.70143 -22.67469,-47.70632 -22.6733,-47.70717 -22.67206,-47.70682 -22.66964,-47.70707 -22.66922,-47.70937 -22.66824,-47.71055 -22.66826,-47.71127 -22.66863,-47.71095 -22.66898,-47.71121 -22.66928,-47.71257 -22.6693,-47.71675 -22.67131,-47.71713 -22.66977,-47.7162 -22.66885,-47.7161 -22.66747,-47.71703 -22.66664,-47.71748 -22.66517,-47.71715 -22.66362,-47.71596 -22.66243,-47.71541 -22.65895,-47.71469 -22.65947,-47.71298 -22.66083,-47.71099 -22.65975,-47.71026 -22.66065,-47.7061 -22.65996,-47.69823 -22.6525,-47.69575 -22.65291,-47.69411 -22.65375,-47.69282 -22.65537,-47.69002 -22.65682,-47.68955 -22.65737,-47.68727 -22.66579,-47.68782 -22.67918,-47.68839 -22.6789,-47.69045 -22.67953,-47.6913 -22.67865,-47.69094 -22.67771,-47.69989 -22.67505,-47.69969 -22.67464)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'piracicaba' AND n.slug = 'vila-sonia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Praia Grande (3541000) — 32 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'praia-grande', 'Praia Grande', '/maps/sp-praia-grande.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Andaraguá', 'andaragua', 'sp-praia-grande-andaragua', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49643 -23.99629,-46.50503 -24.02261,-46.52177 -24.01089,-46.52025 -24.01148,-46.51822 -24.01167,-46.51787 -24.01121,-46.51851 -24.00937,-46.51821 -24.00901,-46.51683 -24.00966,-46.51626 -24.00914,-46.51605 -24.00824,-46.51752 -24.00607,-46.51717 -24.00373,-46.51667 -24.0035,-46.5156 -24.00423,-46.5152 -24.00412,-46.515 -24.00373,-46.5155 -24.00228,-46.51413 -24.00009,-46.51287 -24.00042,-46.51247 -23.99903,-46.51025 -23.99689,-46.51004 -23.99591,-46.51129 -23.99508,-46.51103 -23.99405,-46.50963 -23.99408,-46.50805 -23.99509,-46.50779 -23.99732,-46.50688 -23.99745,-46.50587 -23.9947,-46.50404 -23.99298,-46.50461 -23.99249,-46.50589 -23.99239,-46.50604 -23.99012,-46.49643 -23.99629)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'andaragua'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Anhanguera', 'anhanguera', 'sp-praia-grande-anhanguera', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48319 -24.02214,-46.48897 -24.02399,-46.49472 -24.01978,-46.49103 -24.0166,-46.48825 -24.01408,-46.4791 -24.02081,-46.48319 -24.02214)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'anhanguera'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Antártica', 'antartica', 'sp-praia-grande-antartica', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4563 -23.99902,-46.45391 -24.0009,-46.45128 -24.00119,-46.45074 -24.00782,-46.44277 -24.00571,-46.44055 -24.0096,-46.44774 -24.01208,-46.46041 -24.01518,-46.4618 -24.01217,-46.4636 -24.01072,-46.46518 -24.00975,-46.46527 -24.0076,-46.46586 -24.00694,-46.46749 -24.00666,-46.47055 -24.00804,-46.47434 -24.00591,-46.47615 -24.0053,-46.47561 -24.00518,-46.4735 -24.00221,-46.47269 -24.00197,-46.46934 -24.00264,-46.46846 -24.0024,-46.46813 -24.00184,-46.4704 -23.99694,-46.47057 -23.99547,-46.46947 -23.99506,-46.46618 -23.99828,-46.46435 -23.99888,-46.46395 -23.99958,-46.46329 -23.99954,-46.46201 -23.99787,-46.45904 -23.99599,-46.4576 -23.9969,-46.45687 -23.99862,-46.4563 -23.99902)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'antartica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Aviação', 'aviacao', 'sp-praia-grande-aviacao', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.44458 -24.01105,-46.43813 -24.00871,-46.4338 -24.01633,-46.44068 -24.01824,-46.45113 -24.02137,-46.45173 -24.02029,-46.4538 -24.01638,-46.45333 -24.0162,-46.45466 -24.01379,-46.44458 -24.01105)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'aviacao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Boqueirão', 'boqueirao', 'sp-praia-grande-boqueirao', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41485 -24.01352,-46.41734 -24.01348,-46.41794 -24.01116,-46.41845 -24.0109,-46.41815 -24.01033,-46.42031 -24.00213,-46.41571 -24.00038,-46.41155 -23.99816,-46.41237 -24.00014,-46.41216 -24.00041,-46.41123 -23.99963,-46.40946 -23.99929,-46.41045 -24.0137,-46.41485 -24.01352)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'boqueirao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Caiçara', 'caicara', 'sp-praia-grande-caicara', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52121 -24.04922,-46.53943 -24.05742,-46.54582 -24.05287,-46.53771 -24.04848,-46.5191 -24.0384,-46.51076 -24.04444,-46.52121 -24.04922)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'caicara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Canto do Forte', 'canto-do-forte', 'sp-praia-grande-canto-do-forte', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4046 -24.01488,-46.41045 -24.0137,-46.40946 -23.99929,-46.40807 -23.9999,-46.40727 -24.00091,-46.4027 -24.00186,-46.40007 -24.00182,-46.39923 -24.00267,-46.39698 -24.00541,-46.39622 -24.00548,-46.39567 -24.00624,-46.39526 -24.00605,-46.39475 -24.00664,-46.393 -24.00996,-46.40015 -24.01679,-46.40068 -24.01617,-46.4046 -24.01488)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'canto-do-forte'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Cidade da Criança', 'cidade-da-crianca', 'sp-praia-grande-cidade-da-crianca', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.59035 -24.07674,-46.60622 -24.08537,-46.6075 -24.08596,-46.60844 -24.08585,-46.60924 -24.08458,-46.61021 -24.084,-46.60982 -24.0823,-46.60902 -24.08134,-46.60842 -24.08141,-46.60823 -24.08083,-46.60644 -24.08092,-46.60569 -24.07994,-46.6059 -24.07865,-46.60492 -24.07863,-46.60363 -24.0779,-46.60376 -24.07637,-46.60331 -24.07493,-46.6009 -24.07407,-46.59903 -24.07448,-46.59719 -24.07333,-46.59613 -24.07176,-46.59631 -24.07127,-46.59502 -24.07037,-46.59422 -24.06896,-46.59355 -24.06858,-46.5939 -24.06784,-46.5928 -24.06702,-46.59323 -24.0656,-46.59239 -24.06532,-46.59178 -24.0656,-46.59097 -24.06612,-46.59045 -24.0671,-46.58995 -24.06679,-46.58649 -24.06695,-46.58412 -24.06623,-46.5817 -24.06363,-46.57995 -24.06019,-46.57784 -24.05832,-46.56878 -24.06478,-46.56871 -24.06513,-46.59035 -24.07674)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'cidade-da-crianca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Esmeralda', 'esmeralda', 'sp-praia-grande-esmeralda', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52211 -24.031,-46.53273 -24.02314,-46.53306 -24.02208,-46.53273 -24.02014,-46.53202 -24.02053,-46.53174 -24.0215,-46.53078 -24.02207,-46.5298 -24.02219,-46.52883 -24.02182,-46.53165 -24.01928,-46.53173 -24.0179,-46.53218 -24.01751,-46.53262 -24.01685,-46.50956 -24.03294,-46.51473 -24.03608,-46.52211 -24.031)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'esmeralda'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Flórida', 'florida', 'sp-praia-grande-florida', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56643 -24.06674,-46.5637 -24.06867,-46.57754 -24.07532,-46.58357 -24.07818,-46.58762 -24.07528,-46.56871 -24.06513,-46.56643 -24.06674)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'florida'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Glória', 'gloria', 'sp-praia-grande-gloria', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43651 -24.00413,-46.43556 -24.00318,-46.42884 -24.00198,-46.4274 -24.00476,-46.4312 -24.00617,-46.44055 -24.0096,-46.44277 -24.00571,-46.43651 -24.00413)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'gloria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Guilhermina', 'guilhermina', 'sp-praia-grande-guilhermina', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41842 -24.0094,-46.41815 -24.01033,-46.41845 -24.0109,-46.41794 -24.01116,-46.41734 -24.01348,-46.41956 -24.01357,-46.41992 -24.01324,-46.42017 -24.01358,-46.42208 -24.01368,-46.43121 -24.0157,-46.4338 -24.01633,-46.43813 -24.00871,-46.42031 -24.00213,-46.41842 -24.0094)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'guilhermina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Imperador', 'imperador', 'sp-praia-grande-imperador', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53193 -24.0417,-46.52913 -24.04382,-46.55319 -24.05676,-46.56451 -24.04868,-46.56363 -24.048,-46.56371 -24.04739,-46.56333 -24.04694,-46.56371 -24.04645,-46.5633 -24.04573,-46.56281 -24.04615,-46.56143 -24.04453,-46.56081 -24.04489,-46.55991 -24.04463,-46.55989 -24.04507,-46.55872 -24.04501,-46.5574 -24.04427,-46.55747 -24.04357,-46.55676 -24.04302,-46.55686 -24.04147,-46.55565 -24.04104,-46.5551 -24.04126,-46.55478 -24.04083,-46.55448 -24.04117,-46.55323 -24.0411,-46.55336 -24.04009,-46.55278 -24.0392,-46.55237 -24.03915,-46.55233 -24.03867,-46.55147 -24.03913,-46.54979 -24.03923,-46.54964 -24.03873,-46.55089 -24.03817,-46.55061 -24.03725,-46.54967 -24.03747,-46.54924 -24.03692,-46.54871 -24.03692,-46.54827 -24.03747,-46.54632 -24.03685,-46.54538 -24.03799,-46.54505 -24.03738,-46.5442 -24.03744,-46.54331 -24.03581,-46.54412 -24.03558,-46.54405 -24.03396,-46.54467 -24.034,-46.54432 -24.03359,-46.54454 -24.03301,-46.54411 -24.03276,-46.53193 -24.0417)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'imperador'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Maracanã', 'maracana', 'sp-praia-grande-maracana', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50285 -24.04098,-46.51076 -24.04444,-46.5191 -24.0384,-46.51001 -24.03323,-46.50463 -24.03053,-46.49471 -24.03761,-46.50285 -24.04098)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'maracana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Melvi', 'melvi', 'sp-praia-grande-melvi', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53317 -24.04078,-46.54411 -24.03276,-46.54334 -24.03277,-46.54326 -24.03223,-46.54258 -24.03199,-46.54261 -24.03077,-46.54159 -24.03133,-46.54084 -24.03045,-46.54085 -24.02992,-46.54031 -24.02961,-46.53997 -24.02989,-46.53971 -24.02886,-46.53926 -24.029,-46.5376 -24.02829,-46.5218 -24.03984,-46.52913 -24.04382,-46.53317 -24.04078)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'melvi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Militar', 'militar', 'sp-praia-grande-militar', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39986 -24.01653,-46.393 -24.00996,-46.39475 -24.00664,-46.39526 -24.00605,-46.39567 -24.00624,-46.39622 -24.00548,-46.39363 -24.00427,-46.3892 -24.00476,-46.38885 -24.0055,-46.39171 -24.00712,-46.39225 -24.00795,-46.39221 -24.01023,-46.39171 -24.0115,-46.39123 -24.01176,-46.39116 -24.01298,-46.3904 -24.01344,-46.38859 -24.01317,-46.38711 -24.01451,-46.3865 -24.01459,-46.38638 -24.01528,-46.38543 -24.01608,-46.38434 -24.01645,-46.38357 -24.01786,-46.38374 -24.0185,-46.3849 -24.0189,-46.38678 -24.01738,-46.38773 -24.01744,-46.38879 -24.01678,-46.39013 -24.01701,-46.39103 -24.01809,-46.39152 -24.01948,-46.39116 -24.02074,-46.39157 -24.02153,-46.39053 -24.02209,-46.39067 -24.02327,-46.39025 -24.02333,-46.39027 -24.02383,-46.39177 -24.02498,-46.39195 -24.02591,-46.39338 -24.02753,-46.3944 -24.02788,-46.39447 -24.02851,-46.39611 -24.02962,-46.39621 -24.0307,-46.39787 -24.03142,-46.39891 -24.03352,-46.40004 -24.03357,-46.40172 -24.03217,-46.39947 -24.02868,-46.3991 -24.02656,-46.39953 -24.02294,-46.39941 -24.01918,-46.4014 -24.01802,-46.39986 -24.01653)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'militar'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Mirim', 'mirim', 'sp-praia-grande-mirim', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48562 -24.02818,-46.4806 -24.03184,-46.48654 -24.03399,-46.49471 -24.03761,-46.5044 -24.03071,-46.50463 -24.03053,-46.49778 -24.027,-46.49061 -24.02453,-46.48562 -24.02818)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'mirim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Nova Mirim', 'nova-mirim', 'sp-praia-grande-nova-mirim', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49275 -24.02519,-46.49778 -24.027,-46.50707 -24.03193,-46.50915 -24.03259,-46.50786 -24.03063,-46.50371 -24.01861,-46.50271 -24.01552,-46.50235 -24.01573,-46.50207 -24.01499,-46.50123 -24.01502,-46.48897 -24.02399,-46.49275 -24.02519)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'nova-mirim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Ocian', 'ocian', 'sp-praia-grande-ocian', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46947 -24.02784,-46.4806 -24.03184,-46.49061 -24.02453,-46.48977 -24.02424,-46.47499 -24.01951,-46.4654 -24.02642,-46.46947 -24.02784)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'ocian'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Princesa', 'princesa', 'sp-praia-grande-princesa', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55479 -24.05565,-46.55319 -24.05676,-46.56871 -24.06513,-46.57784 -24.05832,-46.57573 -24.05729,-46.57458 -24.05721,-46.57191 -24.05561,-46.5714 -24.0548,-46.57095 -24.05479,-46.57075 -24.05349,-46.57028 -24.05303,-46.56984 -24.05313,-46.56923 -24.05242,-46.5687 -24.05255,-46.56843 -24.05217,-46.5674 -24.05251,-46.56716 -24.05201,-46.56677 -24.05218,-46.56596 -24.05139,-46.56557 -24.05175,-46.56529 -24.0509,-46.56497 -24.05088,-46.56521 -24.04959,-46.56455 -24.04939,-46.56451 -24.04868,-46.55479 -24.05565)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'princesa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Quietude', 'quietude', 'sp-praia-grande-quietude', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.475 -24.01485,-46.47431 -24.01756,-46.47267 -24.01878,-46.4791 -24.02081,-46.48825 -24.01408,-46.48728 -24.01369,-46.48449 -24.01354,-46.48225 -24.01243,-46.47873 -24.00758,-46.47762 -24.00928,-46.47574 -24.01063,-46.475 -24.01485)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'quietude'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Real', 'real', 'sp-praia-grande-real', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5504 -24.06244,-46.5637 -24.06867,-46.56871 -24.06513,-46.55647 -24.05854,-46.54582 -24.05287,-46.53943 -24.05742,-46.5504 -24.06244)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'real'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Ribeirópolis', 'ribeiropolis', 'sp-praia-grande-ribeiropolis', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51256 -24.03078,-46.53262 -24.01685,-46.53259 -24.01613,-46.53173 -24.01531,-46.53131 -24.01529,-46.53061 -24.01668,-46.5301 -24.01689,-46.52796 -24.01492,-46.53062 -24.01382,-46.53111 -24.01297,-46.53079 -24.012,-46.52763 -24.01277,-46.52576 -24.0108,-46.52523 -24.01078,-46.52504 -24.01115,-46.52576 -24.0125,-46.52536 -24.01321,-46.52153 -24.01272,-46.52104 -24.01239,-46.522 -24.01127,-46.52177 -24.01089,-46.50503 -24.02261,-46.50795 -24.03086,-46.50915 -24.03259,-46.50956 -24.03294,-46.51256 -24.03078)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'ribeiropolis'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Samambaia', 'samambaia', 'sp-praia-grande-samambaia', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52598 -24.03683,-46.5376 -24.02829,-46.53802 -24.0277,-46.53786 -24.02685,-46.53712 -24.02671,-46.53588 -24.02766,-46.53664 -24.02635,-46.53603 -24.02582,-46.53543 -24.02645,-46.53498 -24.02631,-46.53485 -24.02572,-46.53536 -24.02535,-46.53656 -24.02511,-46.53485 -24.02471,-46.53387 -24.02393,-46.53306 -24.02429,-46.53273 -24.02314,-46.51473 -24.03608,-46.5218 -24.03984,-46.52598 -24.03683)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'samambaia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Santa Marina', 'santa-marina', 'sp-praia-grande-santa-marina', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48974 -24.01545,-46.49472 -24.01978,-46.50123 -24.01502,-46.50207 -24.01499,-46.50235 -24.01573,-46.50271 -24.01552,-46.49632 -23.99635,-46.49546 -23.99667,-46.49503 -23.9976,-46.49501 -23.99917,-46.49636 -23.99959,-46.49506 -24.00048,-46.49496 -24.00092,-46.49611 -24.00177,-46.49601 -24.00214,-46.49222 -24.00359,-46.4914 -24.00177,-46.49019 -24.00077,-46.48941 -24.00071,-46.48993 -24.00198,-46.48946 -24.00232,-46.48883 -24.00201,-46.48667 -23.99988,-46.48576 -23.99952,-46.48524 -24.00065,-46.48571 -24.00192,-46.48367 -24.00245,-46.48395 -24.0039,-46.48455 -24.0047,-46.48363 -24.00645,-46.48305 -24.00658,-46.48248 -24.00607,-46.4818 -24.00451,-46.47874 -24.00529,-46.47719 -24.00532,-46.48161 -24.01195,-46.48449 -24.01354,-46.48781 -24.01379,-46.48974 -24.01545)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'santa-marina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Serra do Mar', 'serra-do-mar', 'sp-praia-grande-serra-do-mar', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51326 -23.97337,-46.51346 -23.97492,-46.51244 -23.97687,-46.51058 -23.97746,-46.50875 -23.97993,-46.51039 -23.98287,-46.51003 -23.98372,-46.51025 -23.985,-46.50899 -23.98589,-46.50927 -23.98777,-46.50832 -23.98868,-46.50614 -23.9898,-46.50589 -23.99239,-46.50461 -23.99249,-46.50404 -23.99298,-46.50587 -23.9947,-46.50688 -23.99745,-46.50779 -23.99732,-46.50805 -23.99509,-46.50963 -23.99408,-46.51103 -23.99405,-46.51129 -23.99508,-46.51004 -23.99591,-46.51025 -23.99689,-46.51247 -23.99903,-46.51287 -24.00042,-46.51413 -24.00009,-46.5155 -24.00228,-46.515 -24.00373,-46.5152 -24.00412,-46.5156 -24.00423,-46.51667 -24.0035,-46.51717 -24.00373,-46.51752 -24.00607,-46.51605 -24.00824,-46.5161 -24.00878,-46.51683 -24.00966,-46.51821 -24.00901,-46.51851 -24.00937,-46.51787 -24.01121,-46.51822 -24.01167,-46.52025 -24.01148,-46.52177 -24.01089,-46.522 -24.01127,-46.52104 -24.01239,-46.52153 -24.01272,-46.52536 -24.01321,-46.52576 -24.0125,-46.52504 -24.01115,-46.52546 -24.01073,-46.52763 -24.01277,-46.53088 -24.01209,-46.53111 -24.01297,-46.53062 -24.01382,-46.52796 -24.01492,-46.5301 -24.01689,-46.53061 -24.01668,-46.53155 -24.01523,-46.53272 -24.0166,-46.53253 -24.01725,-46.53173 -24.0179,-46.53165 -24.01928,-46.52883 -24.02182,-46.5298 -24.02219,-46.53078 -24.02207,-46.53174 -24.0215,-46.53202 -24.02053,-46.53273 -24.02014,-46.53306 -24.02208,-46.53273 -24.02284,-46.53286 -24.02417,-46.53387 -24.02393,-46.53485 -24.02471,-46.53656 -24.02511,-46.53617 -24.02541,-46.53551 -24.02523,-46.53485 -24.02572,-46.53517 -24.02642,-46.53603 -24.02582,-46.53664 -24.02635,-46.53588 -24.02766,-46.53712 -24.02671,-46.53786 -24.02685,-46.53802 -24.0277,-46.53766 -24.02841,-46.53971 -24.02886,-46.53997 -24.02989,-46.54031 -24.02961,-46.54085 -24.02992,-46.54084 -24.03045,-46.54159 -24.03133,-46.54252 -24.03071,-46.54258 -24.03199,-46.54326 -24.03223,-46.54334 -24.03277,-46.54454 -24.03301,-46.54432 -24.03359,-46.54467 -24.034,-46.54405 -24.03396,-46.54412 -24.03558,-46.54331 -24.03581,-46.5442 -24.03744,-46.54505 -24.03738,-46.54538 -24.03799,-46.54632 -24.03685,-46.54827 -24.03747,-46.54871 -24.03692,-46.54924 -24.03692,-46.54967 -24.03747,-46.55061 -24.03725,-46.55089 -24.03817,-46.54964 -24.03873,-46.54979 -24.03923,-46.55147 -24.03913,-46.55233 -24.03867,-46.55237 -24.03915,-46.55278 -24.0392,-46.55336 -24.04009,-46.55323 -24.0411,-46.55448 -24.04117,-46.55478 -24.04083,-46.5551 -24.04126,-46.55565 -24.04104,-46.55686 -24.04147,-46.55676 -24.04302,-46.55747 -24.04357,-46.5574 -24.04427,-46.55963 -24.0451,-46.55991 -24.04463,-46.56081 -24.04489,-46.56143 -24.04453,-46.56281 -24.04615,-46.5633 -24.04573,-46.56371 -24.04645,-46.56333 -24.04694,-46.56371 -24.04739,-46.56349 -24.04763,-46.56473 -24.04875,-46.56455 -24.04939,-46.56521 -24.04959,-46.56497 -24.05088,-46.56529 -24.0509,-46.56557 -24.05175,-46.56596 -24.05139,-46.56677 -24.05218,-46.56716 -24.05201,-46.5674 -24.05251,-46.56843 -24.05217,-46.5687 -24.05255,-46.56939 -24.05249,-46.56949 -24.053,-46.57028 -24.05303,-46.57075 -24.05349,-46.57095 -24.05479,-46.5714 -24.0548,-46.57191 -24.05561,-46.57504 -24.05727,-46.57759 -24.05816,-46.57944 -24.05964,-46.5817 -24.06363,-46.58412 -24.06623,-46.58649 -24.06695,-46.58995 -24.06679,-46.59045 -24.0671,-46.59097 -24.06612,-46.59178 -24.0656,-46.59239 -24.06532,-46.59323 -24.0656,-46.5928 -24.06702,-46.5939 -24.06784,-46.59355 -24.06858,-46.59422 -24.06896,-46.59502 -24.07037,-46.59631 -24.07127,-46.59613 -24.07176,-46.59719 -24.07333,-46.59903 -24.07448,-46.6009 -24.07407,-46.60331 -24.07493,-46.60376 -24.07637,-46.60363 -24.0779,-46.60492 -24.07863,-46.6059 -24.07865,-46.60569 -24.07994,-46.60644 -24.08092,-46.60823 -24.08083,-46.60842 -24.08141,-46.60902 -24.08134,-46.60982 -24.0823,-46.61021 -24.084,-46.61074 -24.08356,-46.61099 -24.08238,-46.61178 -24.0812,-46.61007 -24.07697,-46.6077 -24.07371,-46.60769 -24.07277,-46.60625 -24.07079,-46.60483 -24.06721,-46.60162 -24.06542,-46.60304 -24.06311,-46.60253 -24.06233,-46.60288 -24.06134,-46.60199 -24.06031,-46.60322 -24.05942,-46.60135 -24.05648,-46.60201 -24.05397,-46.60354 -24.05304,-46.60241 -24.05248,-46.60167 -24.05121,-46.60246 -24.04882,-46.59853 -24.04438,-46.60041 -24.0438,-46.60069 -24.04295,-46.60153 -24.04245,-46.60274 -24.04268,-46.60404 -24.04237,-46.60606 -24.04081,-46.60775 -24.03842,-46.60893 -24.03785,-46.60533 -24.0329,-46.60418 -24.02941,-46.60424 -24.02743,-46.60378 -24.02646,-46.60519 -24.02524,-46.6053 -24.02418,-46.60331 -24.02279,-46.60203 -24.02116,-46.59953 -24.0194,-46.59941 -24.01841,-46.59722 -24.01693,-46.59472 -24.01411,-46.58919 -24.00983,-46.58947 -24.00674,-46.59112 -24.00599,-46.59153 -24.00535,-46.59101 -24.00254,-46.59164 -24.00008,-46.59311 -23.99703,-46.59249 -23.99417,-46.59135 -23.99287,-46.59026 -23.9923,-46.58828 -23.98902,-46.58406 -23.98573,-46.5788 -23.98524,-46.57588 -23.98274,-46.57543 -23.98204,-46.57571 -23.97993,-46.57527 -23.9796,-46.57335 -23.97963,-46.57313 -23.97873,-46.57342 -23.9768,-46.57173 -23.97497,-46.57098 -23.9734,-46.56975 -23.97252,-46.56908 -23.97043,-46.56813 -23.96944,-46.5658 -23.96872,-46.5641 -23.96716,-46.56099 -23.96701,-46.55765 -23.96605,-46.55464 -23.96253,-46.55246 -23.96123,-46.54849 -23.95665,-46.54654 -23.95578,-46.54145 -23.95478,-46.53785 -23.95178,-46.53541 -23.9506,-46.53424 -23.9495,-46.52682 -23.94642,-46.52409 -23.94781,-46.51956 -23.94848,-46.51796 -23.951,-46.51735 -23.95341,-46.52141 -23.95678,-46.52189 -23.95746,-46.52191 -23.95847,-46.51789 -23.96256,-46.51526 -23.96394,-46.51421 -23.96511,-46.51419 -23.96668,-46.51333 -23.9682,-46.5134 -23.96956,-46.51264 -23.97069,-46.51372 -23.97255,-46.51326 -23.97337)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'serra-do-mar'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Sítio do Campo', 'sitio-do-campo', 'sp-praia-grande-sitio-do-campo', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43302 -23.99557,-46.43329 -23.99443,-46.43281 -23.9923,-46.43022 -23.99089,-46.42912 -23.98884,-46.43034 -23.98495,-46.43013 -23.98401,-46.42862 -23.98163,-46.4264 -23.98071,-46.42594 -23.97859,-46.42292 -23.97745,-46.42159 -23.97827,-46.41786 -23.98324,-46.41254 -23.9866,-46.4085 -23.98798,-46.40451 -23.98686,-46.40131 -23.98466,-46.40076 -23.98462,-46.39974 -23.9856,-46.39882 -23.98698,-46.39882 -23.98791,-46.41073 -23.99764,-46.41571 -24.00038,-46.4274 -24.00476,-46.42884 -24.00198,-46.43413 -24.00297,-46.4341 -24.00132,-46.43285 -24,-46.43328 -23.99774,-46.43302 -23.99557)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'sitio-do-campo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Solemar', 'solemar', 'sp-praia-grande-solemar', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.59269 -24.07797,-46.58762 -24.07528,-46.58357 -24.07818,-46.59815 -24.08526,-46.60525 -24.08864,-46.6075 -24.08596,-46.59269 -24.07797)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'solemar'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;
COMMIT;
