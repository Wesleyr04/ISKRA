-- =============================================================================
-- ISKRA v4.4 — Bairros IBGE CD2022 (SP) · Lote 04
-- Pré-requisito: migration 202612200004_iskra_v4_territory_boundaries_uniqueness.sql
-- Idempotente (ON CONFLICT) · PostGIS qualificado em `extensions` · EPSG:4326
-- =============================================================================

BEGIN;
INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Jardim Rony', 'jardim-rony', 'sp-guaratingueta-jardim-rony', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.21153 -22.80538,-45.21173 -22.80442,-45.21247 -22.80357,-45.21426 -22.80275,-45.2179 -22.80303,-45.221 -22.80378,-45.22254 -22.80109,-45.21569 -22.79956,-45.21389 -22.80001,-45.21186 -22.79936,-45.20986 -22.79927,-45.20928 -22.80168,-45.2084 -22.80178,-45.20814 -22.8028,-45.20739 -22.80362,-45.20753 -22.80772,-45.20581 -22.80876,-45.20842 -22.80894,-45.20862 -22.80667,-45.20978 -22.80744,-45.21153 -22.80538)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'jardim-rony'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Nova Guará', 'nova-guara', 'sp-guaratingueta-nova-guara', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.18261 -22.8055,-45.18234 -22.8044,-45.18137 -22.80387,-45.17884 -22.80517,-45.17749 -22.8052,-45.17713 -22.8069,-45.17739 -22.80803,-45.17928 -22.80945,-45.18411 -22.81207,-45.18442 -22.80967,-45.18576 -22.80916,-45.18398 -22.8064,-45.1862 -22.80534,-45.18579 -22.80408,-45.18442 -22.80502,-45.18261 -22.8055)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'nova-guara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Parque do Sol', 'parque-do-sol', 'sp-guaratingueta-parque-do-sol', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.18448 -22.79003,-45.18832 -22.79014,-45.18888 -22.78965,-45.18944 -22.78805,-45.19545 -22.78745,-45.19625 -22.78371,-45.19483 -22.78368,-45.19475 -22.78495,-45.194 -22.78537,-45.19114 -22.78556,-45.19094 -22.78373,-45.18778 -22.78368,-45.18128 -22.78334,-45.18238 -22.79018,-45.18278 -22.79025,-45.18277 -22.78987,-45.18448 -22.79003)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'parque-do-sol'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Pedregulho', 'pedregulho', 'sp-guaratingueta-pedregulho', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.20189 -22.80417,-45.20501 -22.80111,-45.20256 -22.79874,-45.19713 -22.80421,-45.19659 -22.80394,-45.19418 -22.80516,-45.1945 -22.80573,-45.19562 -22.80698,-45.19561 -22.80766,-45.19603 -22.80768,-45.19701 -22.80892,-45.20189 -22.80417)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'pedregulho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Pedreira', 'pedreira', 'sp-guaratingueta-pedreira', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.19066 -22.83051,-45.1912 -22.82997,-45.192 -22.8261,-45.19313 -22.82371,-45.19291 -22.82319,-45.19127 -22.82286,-45.18765 -22.82048,-45.18767 -22.82266,-45.18712 -22.82424,-45.18733 -22.82597,-45.18637 -22.82945,-45.18583 -22.83044,-45.18587 -22.83127,-45.18406 -22.83096,-45.18338 -22.83176,-45.18467 -22.83195,-45.18331 -22.83298,-45.18697 -22.83188,-45.18815 -22.83036,-45.19066 -22.83051)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'pedreira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Piagui', 'piagui', 'sp-guaratingueta-piagui', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.20436 -22.77213,-45.20411 -22.77154,-45.20794 -22.76741,-45.21017 -22.76082,-45.20135 -22.75501,-45.20125 -22.75661,-45.19984 -22.75809,-45.20035 -22.75942,-45.19875 -22.7643,-45.19988 -22.76944,-45.20001 -22.77177,-45.19942 -22.77352,-45.1998 -22.77475,-45.20488 -22.77411,-45.20436 -22.77213)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'piagui'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Piedade', 'piedade', 'sp-guaratingueta-piedade', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.18206 -22.82606,-45.1867 -22.82766,-45.18721 -22.8268,-45.18712 -22.82424,-45.18769 -22.82173,-45.18765 -22.82048,-45.18375 -22.81917,-45.18206 -22.81775,-45.18051 -22.81574,-45.17899 -22.81753,-45.17688 -22.81861,-45.17497 -22.81741,-45.17288 -22.81666,-45.17133 -22.81667,-45.16885 -22.81751,-45.16731 -22.8174,-45.1658 -22.81806,-45.16382 -22.81768,-45.16343 -22.81682,-45.1621 -22.81697,-45.16106 -22.81762,-45.16071 -22.81881,-45.16205 -22.82168,-45.16448 -22.82492,-45.16641 -22.82655,-45.16854 -22.82758,-45.17253 -22.82796,-45.17685 -22.82719,-45.18145 -22.82585,-45.18206 -22.82606)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'piedade'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Pingo de Ouro', 'pingo-de-ouro', 'sp-guaratingueta-pingo-de-ouro', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.24988 -22.78923,-45.25508 -22.78804,-45.25671 -22.78714,-45.25854 -22.78705,-45.25844 -22.78618,-45.25815 -22.78391,-45.25937 -22.77779,-45.25958 -22.7728,-45.25817 -22.77424,-45.25516 -22.77618,-45.25078 -22.77749,-45.25231 -22.77207,-45.25109 -22.77205,-45.24862 -22.77411,-45.2477 -22.77573,-45.246 -22.77742,-45.24545 -22.77951,-45.24438 -22.7813,-45.24482 -22.78221,-45.24467 -22.78332,-45.24553 -22.78892,-45.24685 -22.78846,-45.24924 -22.78837,-45.24942 -22.78931,-45.24988 -22.78923)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'pingo-de-ouro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Pinheiral', 'pinheiral', 'sp-guaratingueta-pinheiral', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.13478 -22.78869,-45.13446 -22.79,-45.13566 -22.79269,-45.13678 -22.79402,-45.13715 -22.79613,-45.13576 -22.7984,-45.13478 -22.79895,-45.13483 -22.80009,-45.13394 -22.802,-45.13183 -22.80343,-45.13164 -22.81185,-45.13191 -22.81277,-45.13281 -22.8138,-45.13215 -22.8166,-45.13118 -22.81834,-45.13195 -22.82033,-45.12996 -22.82221,-45.12997 -22.82391,-45.1279 -22.82678,-45.12794 -22.82813,-45.12879 -22.82894,-45.12876 -22.82945,-45.12416 -22.83113,-45.12184 -22.83398,-45.12031 -22.83767,-45.11859 -22.83883,-45.11898 -22.84029,-45.11884 -22.84249,-45.12045 -22.84306,-45.12142 -22.84393,-45.12077 -22.84727,-45.12022 -22.8483,-45.12095 -22.84907,-45.12099 -22.84982,-45.11943 -22.85195,-45.11968 -22.85481,-45.11872 -22.85565,-45.11835 -22.85731,-45.11672 -22.85796,-45.11548 -22.86165,-45.1124 -22.86513,-45.11159 -22.86803,-45.10954 -22.86881,-45.10705 -22.87216,-45.10439 -22.87366,-45.10354 -22.87558,-45.10253 -22.87657,-45.10058 -22.87746,-45.0987 -22.87771,-45.09466 -22.87731,-45.0935 -22.87772,-45.09173 -22.87911,-45.08929 -22.87894,-45.08591 -22.87955,-45.08284 -22.88135,-45.07948 -22.88198,-45.07906 -22.88276,-45.07929 -22.88386,-45.08005 -22.88494,-45.08163 -22.88613,-45.08156 -22.88683,-45.08604 -22.89213,-45.09071 -22.89413,-45.09206 -22.89555,-45.09515 -22.90083,-45.09627 -22.90235,-45.09754 -22.90318,-45.09625 -22.90585,-45.09616 -22.90723,-45.09709 -22.90827,-45.09995 -22.91014,-45.10024 -22.91083,-45.10007 -22.91285,-45.09838 -22.91437,-45.10024 -22.91795,-45.09673 -22.92057,-45.10015 -22.92049,-45.10398 -22.9181,-45.10867 -22.9162,-45.10978 -22.91649,-45.11054 -22.91785,-45.11138 -22.91774,-45.11167 -22.91558,-45.11369 -22.91268,-45.11273 -22.9111,-45.1123 -22.90951,-45.11279 -22.90879,-45.11402 -22.90832,-45.1142 -22.90781,-45.11285 -22.90703,-45.11251 -22.90612,-45.11288 -22.90444,-45.1136 -22.90343,-45.11328 -22.90185,-45.11403 -22.9005,-45.11366 -22.89888,-45.11554 -22.89626,-45.11501 -22.89336,-45.11627 -22.89208,-45.11784 -22.89212,-45.11826 -22.89377,-45.11886 -22.89425,-45.12192 -22.89335,-45.12323 -22.89471,-45.12547 -22.89478,-45.12686 -22.89619,-45.12827 -22.89512,-45.12921 -22.89499,-45.1323 -22.89712,-45.13787 -22.89905,-45.13965 -22.89855,-45.14106 -22.89715,-45.14193 -22.89681,-45.14603 -22.89737,-45.15052 -22.8957,-45.15242 -22.89342,-45.1556 -22.89152,-45.1583 -22.88751,-45.15903 -22.88515,-45.15881 -22.88353,-45.15912 -22.88279,-45.16123 -22.88194,-45.16467 -22.87818,-45.17166 -22.8758,-45.17268 -22.87507,-45.1756 -22.86978,-45.17634 -22.86654,-45.17802 -22.86225,-45.18012 -22.86015,-45.18124 -22.8576,-45.18512 -22.85417,-45.18573 -22.85074,-45.18508 -22.84615,-45.18431 -22.84495,-45.18152 -22.84247,-45.18061 -22.83917,-45.18151 -22.83706,-45.18296 -22.83536,-45.18345 -22.83263,-45.18467 -22.83195,-45.18339 -22.83174,-45.18406 -22.83096,-45.18587 -22.83127,-45.1867 -22.82766,-45.18145 -22.82585,-45.17685 -22.82719,-45.17253 -22.82796,-45.17047 -22.82796,-45.16854 -22.82758,-45.16641 -22.82655,-45.16448 -22.82492,-45.16205 -22.82168,-45.16071 -22.81881,-45.16106 -22.81762,-45.1621 -22.81697,-45.16343 -22.81682,-45.16382 -22.81768,-45.1658 -22.81806,-45.16731 -22.8174,-45.16885 -22.81751,-45.17041 -22.81685,-45.17288 -22.81666,-45.17497 -22.81741,-45.17688 -22.81861,-45.17899 -22.81753,-45.18051 -22.81574,-45.17207 -22.80474,-45.17024 -22.80179,-45.16982 -22.80195,-45.16784 -22.8006,-45.1649 -22.80008,-45.16346 -22.7989,-45.15565 -22.80904,-45.15119 -22.80621,-45.15092 -22.80517,-45.15041 -22.80492,-45.15071 -22.80384,-45.15032 -22.80294,-45.15045 -22.80138,-45.1524 -22.79893,-45.15483 -22.79751,-45.15639 -22.79713,-45.1556 -22.79565,-45.15498 -22.79512,-45.15215 -22.79572,-45.15016 -22.79501,-45.1484 -22.79508,-45.14634 -22.79391,-45.14652 -22.79334,-45.14635 -22.79243,-45.14584 -22.79247,-45.14581 -22.79085,-45.14802 -22.78942,-45.14905 -22.78969,-45.1509 -22.78783,-45.13472 -22.77582,-45.1346 -22.77749,-45.13393 -22.77839,-45.13358 -22.7798,-45.13382 -22.78189,-45.13352 -22.7826,-45.13501 -22.78545,-45.13485 -22.78653,-45.13534 -22.78775,-45.13478 -22.78869)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'pinheiral'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Portal das Colinas', 'portal-das-colinas', 'sp-guaratingueta-portal-das-colinas', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.18995 -22.80058,-45.19294 -22.79829,-45.19301 -22.79763,-45.19361 -22.79717,-45.19489 -22.79704,-45.19481 -22.7952,-45.19447 -22.79478,-45.19333 -22.79517,-45.19262 -22.7949,-45.19139 -22.79354,-45.1914 -22.79264,-45.19249 -22.79085,-45.19255 -22.78955,-45.19206 -22.78883,-45.19278 -22.78771,-45.18959 -22.78799,-45.18845 -22.79008,-45.18625 -22.79008,-45.18646 -22.79333,-45.18614 -22.79742,-45.18644 -22.79745,-45.185 -22.79894,-45.1849 -22.80048,-45.18378 -22.80066,-45.18159 -22.8019,-45.18261 -22.8055,-45.18553 -22.80437,-45.18618 -22.80348,-45.18995 -22.80058)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'portal-das-colinas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Retiro', 'retiro', 'sp-guaratingueta-retiro', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.27134 -22.80025,-45.27321 -22.80002,-45.27065 -22.78742,-45.26787 -22.78772,-45.26686 -22.78696,-45.26533 -22.78673,-45.26183 -22.78779,-45.25963 -22.78707,-45.25671 -22.78714,-45.25508 -22.78804,-45.24746 -22.78968,-45.24333 -22.792,-45.24077 -22.79214,-45.2395 -22.79271,-45.23887 -22.79362,-45.23887 -22.79491,-45.23668 -22.79621,-45.23896 -22.79631,-45.23952 -22.79693,-45.24206 -22.79803,-45.24294 -22.79969,-45.24487 -22.79949,-45.24755 -22.80114,-45.24958 -22.80146,-45.251 -22.80283,-45.25616 -22.80254,-45.27134 -22.80025)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'retiro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Rio Comprido', 'rio-comprido', 'sp-guaratingueta-rio-comprido', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.1482 -22.76648,-45.1414 -22.76947,-45.1382 -22.76995,-45.13614 -22.77125,-45.1357 -22.7729,-45.16427 -22.79331,-45.1642 -22.79282,-45.16453 -22.79261,-45.16762 -22.79133,-45.16747 -22.79055,-45.16768 -22.79069,-45.16968 -22.7924,-45.16997 -22.79215,-45.16674 -22.78832,-45.15963 -22.77119,-45.15748 -22.76785,-45.15465 -22.76604,-45.15242 -22.76579,-45.1482 -22.76648)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'rio-comprido'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Santa Clara', 'santa-clara', 'sp-guaratingueta-santa-clara', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.22686 -22.79347,-45.22423 -22.79258,-45.22377 -22.7931,-45.22261 -22.79342,-45.22004 -22.79309,-45.21967 -22.79343,-45.22016 -22.79693,-45.22237 -22.79878,-45.22767 -22.80112,-45.2288 -22.80148,-45.2307 -22.80068,-45.23264 -22.79908,-45.23431 -22.79849,-45.23512 -22.79715,-45.23875 -22.79505,-45.23898 -22.79335,-45.23968 -22.79258,-45.24096 -22.79211,-45.24068 -22.79138,-45.23686 -22.79189,-45.23376 -22.79274,-45.23302 -22.79342,-45.23132 -22.79371,-45.22807 -22.79384,-45.22686 -22.79347)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'santa-clara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Santa Edwiges', 'santa-edwiges', 'sp-guaratingueta-santa-edwiges', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.19978 -22.76866,-45.19875 -22.7643,-45.20035 -22.75942,-45.19984 -22.75809,-45.20125 -22.75661,-45.20135 -22.75501,-45.19755 -22.75245,-45.19479 -22.75451,-45.19157 -22.75864,-45.19293 -22.76101,-45.19312 -22.76403,-45.19318 -22.76593,-45.1941 -22.76826,-45.19403 -22.77539,-45.1998 -22.77475,-45.19942 -22.77352,-45.20004 -22.77147,-45.19978 -22.76866)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'santa-edwiges'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Santa Luzia', 'santa-luzia', 'sp-guaratingueta-santa-luzia', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.24157 -22.81123,-45.24515 -22.80763,-45.24826 -22.80348,-45.25099 -22.80279,-45.24958 -22.80146,-45.24755 -22.80114,-45.24487 -22.79949,-45.24294 -22.79969,-45.24206 -22.79803,-45.23952 -22.79693,-45.2389 -22.79629,-45.23649 -22.79631,-45.235 -22.79724,-45.23419 -22.79859,-45.23264 -22.79908,-45.23091 -22.80058,-45.229 -22.80143,-45.22254 -22.80109,-45.221 -22.80378,-45.22487 -22.8054,-45.22708 -22.80585,-45.23057 -22.80785,-45.23568 -22.80925,-45.2414 -22.81146,-45.24157 -22.81123)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'santa-luzia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Santa Rita', 'santa-rita', 'sp-guaratingueta-santa-rita', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.18157 -22.81081,-45.17976 -22.80981,-45.17897 -22.81092,-45.17913 -22.81209,-45.17841 -22.81262,-45.18063 -22.81455,-45.1823 -22.81512,-45.18534 -22.81603,-45.18552 -22.81353,-45.18818 -22.81373,-45.18794 -22.81257,-45.18522 -22.81245,-45.18157 -22.81081)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'santa-rita'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'São Benedito', 'sao-benedito', 'sp-guaratingueta-sao-benedito', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.18819 -22.82011,-45.18918 -22.81823,-45.18818 -22.81373,-45.18552 -22.81353,-45.18534 -22.81603,-45.18199 -22.81507,-45.18063 -22.81455,-45.17823 -22.81276,-45.18305 -22.81877,-45.1873 -22.8203,-45.18882 -22.82123,-45.18892 -22.82066,-45.18819 -22.82011)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'sao-benedito'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'São Bento', 'sao-bento', 'sp-guaratingueta-sao-bento', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.17421 -22.79783,-45.1721 -22.79362,-45.17004 -22.79209,-45.16968 -22.7924,-45.16747 -22.79055,-45.16762 -22.79133,-45.16453 -22.79261,-45.16426 -22.79318,-45.16623 -22.79538,-45.17207 -22.80474,-45.17823 -22.81276,-45.17913 -22.81209,-45.17713 -22.8099,-45.17609 -22.80799,-45.17493 -22.8,-45.17523 -22.80004,-45.17421 -22.79783)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'sao-bento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'São Dimas', 'sao-dimas', 'sp-guaratingueta-sao-dimas', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.2006 -22.78318,-45.20051 -22.78216,-45.20539 -22.78174,-45.20488 -22.77411,-45.19403 -22.77539,-45.19396 -22.77371,-45.19097 -22.77435,-45.19044 -22.77949,-45.19083 -22.77953,-45.19054 -22.78372,-45.19108 -22.78389,-45.19114 -22.78556,-45.194 -22.78537,-45.19475 -22.78495,-45.19483 -22.78368,-45.19625 -22.78371,-45.19541 -22.78775,-45.20136 -22.78779,-45.2006 -22.78318)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'sao-dimas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'São Francisco', 'sao-francisco', 'sp-guaratingueta-sao-francisco', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.21665 -22.79977,-45.2227 -22.80116,-45.2288 -22.80148,-45.22477 -22.79995,-45.22175 -22.79836,-45.22029 -22.79712,-45.22015 -22.79631,-45.21596 -22.79665,-45.21504 -22.79972,-45.21665 -22.79977)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'sao-francisco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'São Manoel', 'sao-manoel', 'sp-guaratingueta-sao-manoel', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.21164 -22.78069,-45.213 -22.77848,-45.21306 -22.77599,-45.2145 -22.77227,-45.21456 -22.76965,-45.21497 -22.7688,-45.21572 -22.76772,-45.20794 -22.76741,-45.20411 -22.77154,-45.20503 -22.77381,-45.20539 -22.78174,-45.20693 -22.78172,-45.20699 -22.78443,-45.20988 -22.78442,-45.21134 -22.78226,-45.21164 -22.78069)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'sao-manoel'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Tamandaré', 'tamandare', 'sp-guaratingueta-tamandare', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.19639 -22.83206,-45.19716 -22.83205,-45.19748 -22.82711,-45.19731 -22.82562,-45.19603 -22.82215,-45.19291 -22.82319,-45.19314 -22.82376,-45.19284 -22.82416,-45.192 -22.8261,-45.19109 -22.83017,-45.19032 -22.83059,-45.18815 -22.83036,-45.18734 -22.83142,-45.19006 -22.83311,-45.19639 -22.83206)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'tamandare'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Vila Brasil', 'vila-brasil', 'sp-guaratingueta-vila-brasil', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.17444 -22.7947,-45.17504 -22.79676,-45.17478 -22.79686,-45.17387 -22.79414,-45.17263 -22.79453,-45.17523 -22.80004,-45.17493 -22.8,-45.17543 -22.80178,-45.17597 -22.80762,-45.17754 -22.81042,-45.17899 -22.81174,-45.17893 -22.81124,-45.17976 -22.80981,-45.17773 -22.80845,-45.17713 -22.8069,-45.1796 -22.79703,-45.17909 -22.79032,-45.17729 -22.79081,-45.17315 -22.79099,-45.17321 -22.7922,-45.1735 -22.79303,-45.17388 -22.79293,-45.17444 -22.7947)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'vila-brasil'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Vila Conselheiro Rodrigues Alves', 'vila-conselheiro-rodrigues-alves', 'sp-guaratingueta-vila-conselheiro-rodrigues-alves', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.20759 -22.80758,-45.20739 -22.80362,-45.20814 -22.8028,-45.2084 -22.80178,-45.20928 -22.80168,-45.20986 -22.79927,-45.20798 -22.79937,-45.20726 -22.79906,-45.19701 -22.80892,-45.19733 -22.80928,-45.1992 -22.80789,-45.20581 -22.80876,-45.20759 -22.80758)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'vila-conselheiro-rodrigues-alves'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guaratinguetá', 'guaratingueta', 'Vila Paraíba', 'vila-paraiba', 'sp-guaratingueta-vila-paraiba', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaratingueta', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.19421 -22.80557,-45.19418 -22.80516,-45.19659 -22.80394,-45.19446 -22.80178,-45.19489 -22.79704,-45.19361 -22.79717,-45.19301 -22.79763,-45.19294 -22.79829,-45.18618 -22.80348,-45.18579 -22.80408,-45.1862 -22.80534,-45.18422 -22.80636,-45.184 -22.80669,-45.18576 -22.80916,-45.18442 -22.80967,-45.18411 -22.81207,-45.18589 -22.81252,-45.18985 -22.81256,-45.19423 -22.81175,-45.19617 -22.81052,-45.19733 -22.80928,-45.19603 -22.80768,-45.19561 -22.80766,-45.1956 -22.80694,-45.19421 -22.80557)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaratingueta' AND n.slug = 'vila-paraiba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Guarujá (3518701) — 39 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'guaruja', 'Guarujá', '/maps/sp-guaruja.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Acapulco', 'acapulco', 'sp-guaruja-acapulco', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.18666 -23.94383,-46.18387 -23.94706,-46.1828 -23.9476,-46.18319 -23.95193,-46.18613 -23.95519,-46.19229 -23.95924,-46.19416 -23.96157,-46.19405 -23.96396,-46.19502 -23.96566,-46.19586 -23.96661,-46.19723 -23.96676,-46.20417 -23.96413,-46.20947 -23.96362,-46.20929 -23.96143,-46.18867 -23.94133,-46.18666 -23.94383)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'acapulco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Astúrias', 'asturias', 'sp-guaruja-asturias', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.27007 -24.01085,-46.27097 -24.0098,-46.27513 -24.00805,-46.27366 -24.00477,-46.27432 -23.99749,-46.26556 -24.00454,-46.2669 -24.00635,-46.26752 -24.00813,-46.26744 -24.00907,-46.26575 -24.00974,-46.26528 -24.01006,-46.26444 -24.012,-46.26322 -24.01259,-46.26298 -24.01408,-46.26462 -24.0139,-46.26526 -24.01435,-46.26717 -24.01227,-46.26569 -24.01292,-46.26675 -24.01185,-46.26782 -24.01178,-46.26815 -24.01089,-46.26951 -24.0113,-46.27007 -24.01085)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'asturias'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Barra Grande', 'barra-grande', 'sp-guaruja-barra-grande', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32457 -24.00808,-46.32349 -24.00847,-46.3244 -24.0094,-46.32544 -24.0093,-46.32506 -24.00816,-46.32457 -24.00808)),((-46.31556 -23.99821,-46.31465 -23.99854,-46.31328 -23.99826,-46.31106 -23.99614,-46.30834 -23.99574,-46.30787 -23.99498,-46.30652 -23.99434,-46.3062 -23.99519,-46.30678 -23.9965,-46.30832 -23.99657,-46.30976 -23.99803,-46.31127 -23.99846,-46.31201 -24.00083,-46.31196 -24.00291,-46.31167 -24.00321,-46.30808 -24.00261,-46.30958 -24.004,-46.308 -24.00868,-46.31238 -24.01385,-46.31698 -24.0143,-46.31975 -24.0196,-46.32408 -24.02261,-46.32474 -24.02126,-46.32328 -24.01833,-46.32287 -24.01633,-46.32308 -24.01548,-46.32285 -24.01365,-46.32359 -24.01306,-46.32359 -24.01203,-46.32233 -24.00953,-46.32328 -24.00966,-46.32347 -24.0091,-46.32183 -24.00671,-46.32117 -24.00415,-46.32015 -24.003,-46.32067 -24.00077,-46.32193 -24.00078,-46.32213 -24.00034,-46.3212 -23.99879,-46.31936 -23.99727,-46.31748 -23.99784,-46.31604 -23.99699,-46.31555 -23.99724,-46.31556 -23.99821)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'barra-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Boa Esperança', 'boa-esperanca', 'sp-guaruja-boa-esperanca', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.28317 -23.96461,-46.29156 -23.95451,-46.28144 -23.95394,-46.28001 -23.95629,-46.27912 -23.95615,-46.27534 -23.95547,-46.27122 -23.96672,-46.27438 -23.96776,-46.27595 -23.96889,-46.27919 -23.96957,-46.28317 -23.96461)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'boa-esperanca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Bocaina', 'bocaina', 'sp-guaruja-bocaina', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.30429 -23.9339,-46.30641 -23.93883,-46.30659 -23.94019,-46.30754 -23.93961,-46.30869 -23.93932,-46.3095 -23.93677,-46.30721 -23.93605,-46.30672 -23.93465,-46.30615 -23.93451,-46.30559 -23.93343,-46.30429 -23.9339)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'bocaina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Cachoeira', 'cachoeira', 'sp-guaruja-cachoeira', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.2641 -23.98458,-46.26436 -23.98481,-46.26492 -23.98446,-46.26663 -23.97966,-46.26624 -23.97903,-46.26647 -23.97749,-46.26592 -23.97698,-46.26399 -23.97705,-46.2627 -23.97826,-46.26201 -23.97746,-46.26124 -23.97724,-46.26129 -23.97626,-46.26044 -23.97627,-46.26005 -23.97555,-46.25916 -23.97569,-46.25821 -23.97534,-46.25832 -23.97482,-46.2572 -23.97381,-46.25474 -23.97404,-46.254 -23.97458,-46.25418 -23.97504,-46.25383 -23.97526,-46.24997 -23.97717,-46.24847 -23.97724,-46.24525 -23.97616,-46.24318 -23.97495,-46.24179 -23.97286,-46.23978 -23.97132,-46.23956 -23.96989,-46.23766 -23.97107,-46.24124 -23.97668,-46.24464 -23.97755,-46.24772 -23.97889,-46.25015 -23.98047,-46.25542 -23.98226,-46.25665 -23.9852,-46.25711 -23.98834,-46.26065 -23.9892,-46.2641 -23.98458)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'cachoeira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Cidade Atlântica', 'cidade-atlantica', 'sp-guaruja-cidade-atlantica', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.21989 -23.98115,-46.21901 -23.985,-46.22134 -23.98574,-46.22645 -23.98643,-46.22758 -23.98118,-46.23097 -23.96619,-46.22871 -23.96482,-46.22587 -23.96183,-46.22447 -23.96102,-46.21989 -23.98115)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'cidade-atlantica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Conceiçãozinha', 'conceicaozinha', 'sp-guaruja-conceicaozinha', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.2756 -23.974,-46.27919 -23.96957,-46.27595 -23.96889,-46.27438 -23.96776,-46.27137 -23.96679,-46.26815 -23.97531,-46.26821 -23.97602,-46.27249 -23.97769,-46.2756 -23.974)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'conceicaozinha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Enseada', 'enseada', 'sp-guaruja-enseada', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.23071 -23.98711,-46.24555 -23.99122,-46.24967 -23.99346,-46.25005 -23.9926,-46.24993 -23.99134,-46.25139 -23.98929,-46.25078 -23.98777,-46.25283 -23.98658,-46.25454 -23.98497,-46.25545 -23.9823,-46.25015 -23.98047,-46.24772 -23.97889,-46.24535 -23.97789,-46.24124 -23.97668,-46.23766 -23.97107,-46.23277 -23.96685,-46.23097 -23.96619,-46.22645 -23.98643,-46.23071 -23.98711)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'enseada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Guaiúba', 'guaiuba', 'sp-guaruja-guaiuba', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.29113 -24.02049,-46.29082 -24.01971,-46.29135 -24.01892,-46.29497 -24.01599,-46.2993 -24.01603,-46.30219 -24.01854,-46.30483 -24.01975,-46.30633 -24.02165,-46.30627 -24.02248,-46.30781 -24.02462,-46.30931 -24.0259,-46.3109 -24.02836,-46.31155 -24.02735,-46.3108 -24.025,-46.30992 -24.02383,-46.30866 -24.02075,-46.30777 -24.01974,-46.30066 -24.01457,-46.29787 -24.01373,-46.29549 -24.0124,-46.29253 -24.01225,-46.29176 -24.01171,-46.28428 -24.01035,-46.28201 -24.01109,-46.27868 -24.01081,-46.2772 -24.01288,-46.27841 -24.01534,-46.27806 -24.0159,-46.27686 -24.01577,-46.27626 -24.01609,-46.27608 -24.0158,-46.27554 -24.01743,-46.27639 -24.01903,-46.27795 -24.0199,-46.27989 -24.02225,-46.28003 -24.023,-46.27948 -24.02371,-46.27938 -24.02461,-46.28031 -24.02597,-46.28022 -24.02713,-46.2796 -24.02844,-46.27887 -24.02879,-46.27855 -24.02996,-46.27774 -24.03027,-46.27782 -24.03466,-46.27811 -24.03639,-46.27979 -24.03749,-46.28157 -24.03794,-46.28196 -24.03838,-46.28167 -24.03938,-46.28184 -24.03998,-46.2815 -24.04036,-46.28261 -24.04171,-46.28262 -24.04303,-46.28536 -24.04386,-46.28731 -24.04502,-46.28835 -24.0448,-46.28915 -24.04508,-46.28927 -24.04464,-46.28767 -24.04304,-46.28758 -24.04245,-46.28844 -24.04125,-46.28971 -24.0407,-46.28982 -24.03981,-46.28908 -24.03877,-46.28697 -24.0386,-46.28684 -24.03826,-46.28892 -24.03751,-46.28915 -24.03669,-46.28758 -24.03605,-46.28813 -24.03531,-46.28802 -24.03442,-46.28472 -24.03239,-46.28451 -24.02933,-46.28581 -24.02855,-46.28515 -24.02732,-46.28408 -24.02647,-46.28484 -24.02525,-46.28614 -24.0242,-46.28855 -24.02554,-46.28961 -24.02553,-46.28994 -24.02425,-46.29165 -24.0235,-46.29255 -24.02238,-46.29113 -24.02049)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'guaiuba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Guararu', 'guararu', 'sp-guaruja-guararu', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.16355 -23.87927,-46.16275 -23.87823,-46.16148 -23.87748,-46.15923 -23.87452,-46.15819 -23.87193,-46.15679 -23.87036,-46.15391 -23.86514,-46.15236 -23.86313,-46.14015 -23.85983,-46.13807 -23.85991,-46.13462 -23.85889,-46.13064 -23.85696,-46.12704 -23.85668,-46.12511 -23.85742,-46.12516 -23.85876,-46.12383 -23.86077,-46.12579 -23.86166,-46.12752 -23.86306,-46.12878 -23.86334,-46.13045 -23.86265,-46.13302 -23.86434,-46.13494 -23.86612,-46.13633 -23.86811,-46.13646 -23.87105,-46.13736 -23.87235,-46.13829 -23.87272,-46.13904 -23.87426,-46.13942 -23.87599,-46.13901 -23.87654,-46.13755 -23.87676,-46.13755 -23.8772,-46.14035 -23.87935,-46.14086 -23.88153,-46.14015 -23.88294,-46.13949 -23.88278,-46.13903 -23.8832,-46.13912 -23.8845,-46.1379 -23.88489,-46.13745 -23.88554,-46.13847 -23.88896,-46.13806 -23.88907,-46.13824 -23.89026,-46.13906 -23.89123,-46.14084 -23.89211,-46.14415 -23.89314,-46.14784 -23.89356,-46.14942 -23.8951,-46.1512 -23.89821,-46.15225 -23.90239,-46.15184 -23.90438,-46.15058 -23.90585,-46.14714 -23.90482,-46.1469 -23.90519,-46.14605 -23.90511,-46.14618 -23.90579,-46.14696 -23.90634,-46.14885 -23.90656,-46.15089 -23.90817,-46.15247 -23.90785,-46.15573 -23.90926,-46.15659 -23.90913,-46.15598 -23.90784,-46.15651 -23.90702,-46.15825 -23.90735,-46.15995 -23.90639,-46.16065 -23.90651,-46.16536 -23.90955,-46.16778 -23.91174,-46.1686 -23.91365,-46.16859 -23.91509,-46.16975 -23.91545,-46.16998 -23.91634,-46.17055 -23.91682,-46.17216 -23.91707,-46.17197 -23.91819,-46.17317 -23.91923,-46.17423 -23.92137,-46.1756 -23.92238,-46.17744 -23.92285,-46.179 -23.92415,-46.179 -23.92202,-46.18121 -23.92004,-46.18112 -23.91597,-46.18008 -23.91416,-46.18694 -23.91136,-46.18733 -23.91356,-46.19057 -23.91749,-46.19614 -23.91991,-46.19927 -23.92234,-46.20158 -23.92835,-46.20377 -23.93112,-46.20562 -23.93082,-46.20656 -23.93026,-46.21115 -23.92456,-46.21103 -23.92387,-46.20989 -23.92277,-46.20616 -23.92103,-46.20589 -23.92035,-46.20624 -23.91884,-46.20467 -23.91709,-46.20509 -23.91703,-46.20465 -23.91527,-46.20412 -23.91488,-46.20211 -23.91493,-46.20047 -23.91397,-46.20027 -23.91309,-46.1993 -23.91201,-46.19632 -23.91034,-46.19215 -23.90873,-46.19162 -23.90782,-46.19182 -23.90744,-46.19099 -23.90661,-46.19068 -23.90427,-46.19088 -23.90315,-46.19156 -23.90263,-46.19081 -23.89795,-46.19029 -23.89789,-46.18921 -23.89614,-46.19013 -23.89487,-46.18928 -23.89402,-46.18799 -23.8932,-46.18772 -23.89362,-46.18641 -23.89369,-46.1851 -23.89331,-46.17741 -23.88979,-46.17257 -23.8886,-46.17157 -23.88803,-46.16981 -23.88608,-46.16964 -23.88499,-46.1657 -23.88142,-46.16511 -23.88035,-46.16355 -23.87927)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'guararu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Helena Maria', 'helena-maria', 'sp-guaruja-helena-maria', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.27711 -23.99418,-46.28083 -23.991,-46.27261 -23.99226,-46.26666 -23.99072,-46.26065 -23.9892,-46.2618 -23.99197,-46.26248 -23.99211,-46.26301 -23.99294,-46.26756 -23.99474,-46.26774 -23.99685,-46.26731 -23.9987,-46.27033 -24.0006,-46.27432 -23.99749,-46.27435 -23.9964,-46.27711 -23.99418)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'helena-maria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Itapema', 'itapema', 'sp-guaruja-itapema', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.29085 -23.93867,-46.29657 -23.93909,-46.3025 -23.95034,-46.30238 -23.95292,-46.30285 -23.95276,-46.30578 -23.94781,-46.30679 -23.94151,-46.30685 -23.94005,-46.30659 -23.94019,-46.30641 -23.93883,-46.30429 -23.9339,-46.30559 -23.93343,-46.30536 -23.93298,-46.30605 -23.93235,-46.30572 -23.9322,-46.30642 -23.92876,-46.30819 -23.92464,-46.30681 -23.92336,-46.30422 -23.9223,-46.30149 -23.91869,-46.29973 -23.91776,-46.29648 -23.91776,-46.29593 -23.92008,-46.29479 -23.92221,-46.29403 -23.92303,-46.29233 -23.92372,-46.29248 -23.92401,-46.29421 -23.92411,-46.29484 -23.92474,-46.2948 -23.9252,-46.291 -23.92691,-46.2904 -23.92779,-46.29201 -23.92918,-46.29394 -23.92925,-46.29423 -23.93091,-46.29397 -23.93126,-46.29286 -23.93009,-46.29199 -23.92974,-46.29148 -23.92998,-46.29235 -23.93174,-46.2916 -23.93441,-46.2888 -23.9385,-46.29085 -23.93867)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'itapema'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Jardim Progresso', 'jardim-progresso', 'sp-guaruja-jardim-progresso', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.28231 -23.93564,-46.28119 -23.93888,-46.28695 -23.94099,-46.2916 -23.93441,-46.29235 -23.93174,-46.29155 -23.92984,-46.29286 -23.93009,-46.29381 -23.93119,-46.29418 -23.93113,-46.29394 -23.92925,-46.29276 -23.92928,-46.29201 -23.92918,-46.2904 -23.92779,-46.291 -23.92691,-46.2948 -23.9252,-46.29466 -23.92445,-46.29339 -23.92386,-46.29168 -23.92402,-46.29117 -23.92322,-46.28861 -23.92371,-46.2867 -23.92232,-46.28231 -23.93564)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'jardim-progresso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Las Palmas', 'las-palmas', 'sp-guaruja-las-palmas', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.27519 -24.00815,-46.27656 -24.0108,-46.27804 -24.01158,-46.28103 -24.00776,-46.28347 -24.00322,-46.27993 -24.00194,-46.2773 -24.00026,-46.27709 -23.99925,-46.27436 -23.99744,-46.27366 -24.00477,-46.27519 -24.00815)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'las-palmas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Mar e Céu', 'mar-e-ceu', 'sp-guaruja-mar-e-ceu', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.20421 -23.9831,-46.20928 -23.97941,-46.21169 -23.9671,-46.2097 -23.96462,-46.20947 -23.96362,-46.20681 -23.96379,-46.19718 -23.97284,-46.19651 -23.97294,-46.19554 -23.97379,-46.1928 -23.9762,-46.19358 -23.9769,-46.19114 -23.97931,-46.19654 -23.98124,-46.19964 -23.98408,-46.20201 -23.98473,-46.20421 -23.9831)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'mar-e-ceu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Marinas', 'marinas', 'sp-guaruja-marinas', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.27973 -24.00944,-46.27868 -24.01081,-46.28201 -24.01109,-46.28428 -24.01035,-46.29176 -24.01171,-46.29253 -24.01225,-46.29549 -24.0124,-46.30207 -24.01537,-46.30866 -24.02075,-46.3116 -24.02713,-46.3109 -24.02836,-46.31118 -24.02866,-46.31185 -24.02856,-46.31266 -24.02704,-46.312 -24.02257,-46.31218 -24.02159,-46.313 -24.02081,-46.31527 -24.02026,-46.31671 -24.02144,-46.31772 -24.024,-46.31873 -24.02439,-46.32013 -24.02431,-46.32142 -24.02268,-46.3233 -24.02298,-46.32408 -24.02261,-46.31975 -24.0196,-46.31698 -24.0143,-46.31238 -24.01385,-46.308 -24.00868,-46.30958 -24.004,-46.30749 -24.00221,-46.30369 -24.00007,-46.30004 -23.99966,-46.29918 -23.99544,-46.29605 -23.99411,-46.29543 -23.99398,-46.29489 -23.99616,-46.29558 -23.99953,-46.29481 -23.99949,-46.2936 -23.99772,-46.29265 -23.99738,-46.29178 -23.99759,-46.29159 -23.99805,-46.29224 -23.99953,-46.29203 -24.00009,-46.2894 -23.99895,-46.287 -24.00114,-46.28646 -24.00084,-46.28655 -24.00051,-46.28443 -24.00113,-46.28469 -24.0016,-46.28542 -24.00146,-46.28633 -24.00245,-46.28595 -24.00282,-46.28454 -24.00196,-46.28378 -24.00323,-46.28473 -24.00333,-46.28438 -24.00453,-46.28347 -24.00322,-46.28103 -24.00776,-46.27973 -24.00944)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'marinas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Morrinhos', 'morrinhos', 'sp-guaruja-morrinhos', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.24504 -23.95705,-46.24397 -23.95662,-46.24362 -23.95737,-46.24258 -23.95705,-46.24245 -23.95771,-46.24296 -23.95865,-46.24255 -23.95915,-46.24123 -23.95814,-46.24055 -23.95852,-46.24149 -23.95884,-46.24185 -23.95991,-46.24269 -23.96067,-46.24288 -23.96271,-46.24403 -23.96432,-46.24337 -23.96485,-46.24341 -23.96554,-46.24405 -23.96661,-46.24403 -23.96806,-46.25418 -23.97486,-46.254 -23.97458,-46.25474 -23.97404,-46.25599 -23.97408,-46.25629 -23.97365,-46.26097 -23.96352,-46.24504 -23.95705)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'morrinhos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Pae Cará', 'pae-cara', 'sp-guaruja-pae-cara', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.29268 -23.94343,-46.28617 -23.94289,-46.28415 -23.94746,-46.2819 -23.94974,-46.28144 -23.95394,-46.28602 -23.95421,-46.29443 -23.95467,-46.30055 -23.95388,-46.30252 -23.95301,-46.3025 -23.95034,-46.29897 -23.94384,-46.29268 -23.94343)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'pae-cara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Parque Estuário', 'parque-estuario', 'sp-guaruja-parque-estuario', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.29085 -23.93867,-46.2888 -23.9385,-46.28695 -23.94099,-46.28617 -23.94289,-46.2904 -23.94327,-46.29897 -23.94384,-46.29657 -23.93909,-46.29085 -23.93867)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'parque-estuario'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Pedreira', 'pedreira', 'sp-guaruja-pedreira', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.21106 -23.96637,-46.22103 -23.9757,-46.22447 -23.96102,-46.22342 -23.95991,-46.2217 -23.95994,-46.22079 -23.95807,-46.21929 -23.95658,-46.21607 -23.95935,-46.21221 -23.95864,-46.20898 -23.9611,-46.2097 -23.96462,-46.21106 -23.96637)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'pedreira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Península', 'peninsula', 'sp-guaruja-peninsula', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.19356 -23.99219,-46.19664 -23.99439,-46.20036 -23.99511,-46.20086 -23.99659,-46.19969 -23.99767,-46.20148 -24.00036,-46.20541 -24.00057,-46.2068 -24.00016,-46.20777 -23.99898,-46.20764 -23.99843,-46.20486 -23.99525,-46.20271 -23.99413,-46.20192 -23.99415,-46.20188 -23.99301,-46.20301 -23.99006,-46.20818 -23.98591,-46.20928 -23.97941,-46.20201 -23.98473,-46.19964 -23.98408,-46.19654 -23.98124,-46.19012 -23.97899,-46.18935 -23.97785,-46.18901 -23.97478,-46.18705 -23.97299,-46.18663 -23.97363,-46.18577 -23.97496,-46.18707 -23.97653,-46.18721 -23.97765,-46.1867 -23.97804,-46.18532 -23.97802,-46.18481 -23.97881,-46.18554 -23.97934,-46.18533 -23.97968,-46.18569 -23.98063,-46.18676 -23.9822,-46.18642 -23.98284,-46.18456 -23.98255,-46.18421 -23.98296,-46.18605 -23.98452,-46.18627 -23.98709,-46.18436 -23.98747,-46.18383 -23.98877,-46.1818 -23.98906,-46.18214 -23.99092,-46.18298 -23.99155,-46.18504 -23.99217,-46.18716 -23.99116,-46.18789 -23.98994,-46.19106 -23.98989,-46.19356 -23.99219)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'peninsula'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Perequê', 'pereque', 'sp-guaruja-pereque', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.18821 -23.9419,-46.19194 -23.93748,-46.18871 -23.93426,-46.19303 -23.92614,-46.18927 -23.92324,-46.19057 -23.91749,-46.18733 -23.91356,-46.18694 -23.91136,-46.18008 -23.91416,-46.18112 -23.91597,-46.18121 -23.92004,-46.179 -23.92202,-46.17901 -23.92415,-46.17794 -23.92342,-46.17887 -23.92418,-46.18021 -23.92826,-46.18056 -23.93181,-46.18038 -23.9347,-46.17959 -23.93717,-46.17766 -23.93968,-46.1753 -23.9412,-46.17324 -23.94138,-46.17334 -23.94303,-46.17285 -23.9441,-46.17339 -23.94437,-46.17435 -23.94388,-46.17563 -23.94377,-46.17701 -23.94313,-46.17674 -23.94238,-46.17713 -23.94182,-46.17806 -23.94329,-46.17901 -23.94215,-46.17934 -23.94239,-46.17849 -23.94354,-46.17813 -23.94488,-46.17907 -23.94668,-46.1799 -23.94665,-46.18034 -23.94595,-46.18066 -23.94667,-46.18147 -23.94635,-46.18171 -23.94725,-46.1828 -23.9476,-46.18434 -23.94657,-46.18821 -23.9419)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'pereque'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Pernambuco', 'pernambuco', 'sp-guaruja-pernambuco', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.18965 -23.95751,-46.18613 -23.95519,-46.18339 -23.95229,-46.1828 -23.9476,-46.18171 -23.94725,-46.18147 -23.94635,-46.18066 -23.94667,-46.18034 -23.94595,-46.1799 -23.94665,-46.17907 -23.94668,-46.17813 -23.94488,-46.17849 -23.94354,-46.17934 -23.94239,-46.17874 -23.94217,-46.17806 -23.94329,-46.17713 -23.94182,-46.17674 -23.94238,-46.17701 -23.94313,-46.17334 -23.94436,-46.17285 -23.94408,-46.17334 -23.94303,-46.17356 -23.94049,-46.16976 -23.93757,-46.16852 -23.93767,-46.16725 -23.93834,-46.1674 -23.93927,-46.1666 -23.94135,-46.16581 -23.94215,-46.16597 -23.94333,-46.16559 -23.94416,-46.16307 -23.94445,-46.16041 -23.94552,-46.1614 -23.94617,-46.16357 -23.94585,-46.16599 -23.94636,-46.16758 -23.94758,-46.16804 -23.94919,-46.16935 -23.95055,-46.17134 -23.95398,-46.17157 -23.95571,-46.17257 -23.95787,-46.17479 -23.95909,-46.17673 -23.95965,-46.17771 -23.96053,-46.18116 -23.96123,-46.18156 -23.96104,-46.18275 -23.96191,-46.18506 -23.96631,-46.18522 -23.96917,-46.18463 -23.97143,-46.18681 -23.97249,-46.18901 -23.97478,-46.18959 -23.97838,-46.19012 -23.97899,-46.19114 -23.97931,-46.19358 -23.9769,-46.1928 -23.9762,-46.19358 -23.97542,-46.19651 -23.97294,-46.19718 -23.97284,-46.20681 -23.96379,-46.20357 -23.9643,-46.1979 -23.9666,-46.19605 -23.9667,-46.1942 -23.96446,-46.19416 -23.96157,-46.19229 -23.95924,-46.18965 -23.95751)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'pernambuco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Pitangueiras', 'pitangueiras', 'sp-guaruja-pitangueiras', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.26637 -24.00408,-46.26633 -24.00374,-46.27033 -24.0006,-46.26731 -23.9987,-46.26774 -23.99685,-46.26756 -23.99474,-46.26301 -23.99294,-46.26248 -23.99211,-46.2618 -23.99197,-46.26065 -23.9892,-46.25711 -23.98834,-46.25665 -23.9852,-46.25545 -23.9823,-46.25454 -23.98497,-46.25283 -23.98658,-46.25078 -23.98777,-46.25139 -23.98929,-46.24993 -23.99134,-46.25005 -23.9926,-46.24947 -23.99358,-46.24726 -23.99406,-46.24742 -23.99512,-46.24806 -23.99584,-46.25006 -23.99672,-46.25135 -23.99626,-46.25238 -23.99661,-46.25565 -23.99961,-46.25706 -23.99954,-46.25927 -24.00014,-46.26281 -24.00212,-46.26556 -24.00454,-46.26637 -24.00408)),((-46.25451 -24.00138,-46.25347 -24.00218,-46.25363 -24.00268,-46.25447 -24.00241,-46.25594 -24.00122,-46.25525 -24.00084,-46.25451 -24.00138)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'pitangueiras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Porto de Guarujá', 'porto-de-guaruja', 'sp-guaruja-porto-de-guaruja', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.2726 -23.97762,-46.26833 -23.9762,-46.26815 -23.97531,-46.26663 -23.97966,-46.26741 -23.98044,-46.26752 -23.98216,-46.26917 -23.98263,-46.27007 -23.98232,-46.27045 -23.98151,-46.27023 -23.97997,-46.27093 -23.97966,-46.27189 -23.98046,-46.27206 -23.98243,-46.2738 -23.98183,-46.27683 -23.98172,-46.27679 -23.98361,-46.27756 -23.98433,-46.2784 -23.98423,-46.27968 -23.98273,-46.28073 -23.98248,-46.2837 -23.9851,-46.28336 -23.987,-46.28397 -23.98783,-46.28696 -23.98669,-46.28673 -23.98466,-46.28605 -23.98213,-46.28692 -23.97456,-46.29054 -23.96716,-46.29911 -23.95851,-46.29858 -23.95721,-46.2989 -23.95665,-46.30065 -23.95499,-46.30257 -23.95423,-46.30429 -23.95244,-46.30696 -23.94747,-46.30722 -23.94422,-46.30869 -23.93932,-46.30685 -23.94005,-46.30596 -23.94726,-46.30328 -23.95234,-46.30185 -23.95343,-46.30055 -23.95388,-46.29443 -23.95467,-46.29156 -23.95451,-46.2726 -23.97762)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'porto-de-guaruja'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Retroporto', 'retroporto', 'sp-guaruja-retroporto', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.25833 -23.97493,-46.25845 -23.97554,-46.25968 -23.97583,-46.26 -23.97554,-46.26044 -23.97627,-46.26129 -23.97626,-46.26124 -23.97724,-46.26201 -23.97746,-46.2627 -23.97826,-46.2639 -23.97707,-46.26582 -23.97697,-46.26653 -23.97761,-46.26624 -23.97903,-46.26663 -23.97966,-46.28406 -23.93035,-46.27849 -23.92892,-46.2643 -23.96727,-46.26003 -23.96575,-46.25606 -23.97398,-46.2572 -23.97381,-46.25833 -23.97493)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'retroporto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Saco do Funil', 'saco-do-funil', 'sp-guaruja-saco-do-funil', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.21929 -23.95658,-46.22079 -23.95807,-46.2217 -23.95994,-46.22342 -23.95991,-46.22587 -23.96183,-46.22871 -23.96482,-46.23277 -23.96685,-46.23517 -23.969,-46.24234 -23.96202,-46.24287 -23.96188,-46.24235 -23.96143,-46.23397 -23.95495,-46.23299 -23.95318,-46.23147 -23.95263,-46.22919 -23.95084,-46.22632 -23.95008,-46.22363 -23.94841,-46.21967 -23.94883,-46.21804 -23.95544,-46.21929 -23.95658)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'saco-do-funil'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Santa Cruz dos Navegantes', 'santa-cruz-dos-navegantes', 'sp-guaruja-santa-cruz-dos-navegantes', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.30448 -23.99612,-46.29918 -23.99544,-46.30004 -23.99966,-46.30369 -24.00007,-46.30779 -24.00265,-46.31125 -24.00338,-46.3118 -24.00311,-46.31201 -24.00083,-46.31127 -23.99846,-46.30976 -23.99803,-46.30832 -23.99657,-46.30678 -23.9965,-46.30645 -23.99573,-46.30448 -23.99612)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'santa-cruz-dos-navegantes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Santa Maria', 'santa-maria', 'sp-guaruja-santa-maria', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.27602 -23.99171,-46.29077 -23.98939,-46.28991 -23.98874,-46.28957 -23.98895,-46.2894 -23.98827,-46.28975 -23.98814,-46.28938 -23.98759,-46.28767 -23.98663,-46.28381 -23.98778,-46.28334 -23.98679,-46.2837 -23.9851,-46.28073 -23.98248,-46.27968 -23.98273,-46.27817 -23.98432,-46.27731 -23.98422,-46.27679 -23.98361,-46.27132 -23.99211,-46.27261 -23.99226,-46.27602 -23.99171)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'santa-maria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Santa Rosa', 'santa-rosa', 'sp-guaruja-santa-rosa', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.27709 -23.99925,-46.2773 -24.00026,-46.27993 -24.00194,-46.28347 -24.00322,-46.28426 -24.00461,-46.28477 -24.00343,-46.28378 -24.00323,-46.28454 -24.00196,-46.28595 -24.00282,-46.28633 -24.00245,-46.28542 -24.00146,-46.28469 -24.0016,-46.28434 -24.00127,-46.28655 -24.00051,-46.28667 -23.99976,-46.28563 -23.99899,-46.28564 -23.99994,-46.28393 -23.9992,-46.2876 -23.99089,-46.28728 -23.98994,-46.28083 -23.991,-46.27435 -23.9964,-46.27436 -23.99744,-46.27709 -23.99925)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'santa-rosa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Santo Amaro', 'santo-amaro', 'sp-guaruja-santo-amaro', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.20377 -23.93112,-46.20158 -23.92835,-46.19927 -23.92234,-46.19614 -23.91991,-46.19057 -23.91749,-46.18927 -23.92324,-46.19303 -23.92614,-46.18871 -23.93426,-46.19194 -23.93748,-46.18867 -23.94133,-46.20898 -23.9611,-46.21221 -23.95864,-46.21607 -23.95935,-46.21929 -23.95658,-46.21804 -23.95544,-46.21967 -23.94883,-46.22363 -23.94841,-46.22632 -23.95008,-46.22919 -23.95084,-46.23147 -23.95263,-46.23299 -23.95318,-46.23397 -23.95495,-46.24289 -23.96184,-46.24269 -23.96067,-46.24185 -23.95991,-46.24155 -23.9589,-46.24054 -23.95865,-46.24112 -23.95811,-46.24264 -23.95909,-46.24296 -23.95865,-46.24252 -23.95713,-46.24362 -23.95737,-46.24411 -23.95615,-46.2448 -23.95577,-46.24477 -23.95519,-46.24428 -23.95498,-46.24331 -23.9559,-46.24278 -23.95596,-46.24284 -23.95434,-46.24166 -23.95365,-46.24254 -23.95215,-46.24379 -23.95159,-46.24381 -23.95099,-46.24242 -23.95039,-46.24113 -23.95182,-46.24007 -23.95051,-46.2394 -23.95041,-46.2392 -23.95182,-46.23864 -23.95226,-46.23666 -23.95123,-46.23482 -23.94867,-46.23716 -23.94781,-46.23816 -23.94543,-46.23788 -23.94449,-46.2369 -23.94437,-46.23488 -23.9456,-46.23387 -23.94569,-46.22991 -23.94314,-46.22952 -23.94254,-46.2297 -23.94194,-46.23169 -23.94067,-46.23247 -23.93971,-46.23223 -23.9387,-46.23005 -23.93746,-46.22987 -23.93673,-46.2318 -23.93568,-46.23233 -23.93495,-46.233 -23.93129,-46.23411 -23.93066,-46.23859 -23.93021,-46.23944 -23.9291,-46.23974 -23.92753,-46.23836 -23.92705,-46.2381 -23.92792,-46.23013 -23.91514,-46.22824 -23.91395,-46.22302 -23.91333,-46.21983 -23.9137,-46.21827 -23.91562,-46.21547 -23.9172,-46.21106 -23.91816,-46.20557 -23.91697,-46.20467 -23.91709,-46.20624 -23.91884,-46.20589 -23.92035,-46.20616 -23.92103,-46.20989 -23.92277,-46.21121 -23.92434,-46.20656 -23.93026,-46.20562 -23.93082,-46.20377 -23.93112)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'santo-amaro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Santo Antônio', 'santo-antonio', 'sp-guaruja-santo-antonio', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.26655 -23.99069,-46.27132 -23.99211,-46.27679 -23.98361,-46.27696 -23.98205,-46.2767 -23.98162,-46.27361 -23.98186,-46.27212 -23.98245,-46.27196 -23.98067,-46.27124 -23.97974,-46.27044 -23.97977,-46.27018 -23.98021,-46.27037 -23.98193,-46.2699 -23.98244,-46.26898 -23.98261,-46.26752 -23.98216,-46.26741 -23.98044,-46.26663 -23.97966,-46.26492 -23.98446,-46.26436 -23.98481,-46.2641 -23.98458,-46.26065 -23.9892,-46.26655 -23.99069)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'santo-antonio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Tombo', 'tombo', 'sp-guaruja-tombo', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.27608 -24.0158,-46.27626 -24.01609,-46.27686 -24.01577,-46.27806 -24.0159,-46.27841 -24.01534,-46.2772 -24.01288,-46.27804 -24.01158,-46.27656 -24.0108,-46.27513 -24.00805,-46.27097 -24.0098,-46.27053 -24.01031,-46.26966 -24.01125,-46.26815 -24.01089,-46.26782 -24.01178,-46.26675 -24.01185,-46.26569 -24.01292,-46.26717 -24.01227,-46.26526 -24.01435,-46.26651 -24.01409,-46.26747 -24.0131,-46.26811 -24.01294,-46.27168 -24.01436,-46.27552 -24.01681,-46.27608 -24.0158)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'tombo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Vargem Grande', 'vargem-grande', 'sp-guaruja-vargem-grande', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.24428 -23.95498,-46.24487 -23.95558,-46.24397 -23.95662,-46.26097 -23.96352,-46.25988 -23.96583,-46.26122 -23.96601,-46.2643 -23.96727,-46.27849 -23.92892,-46.28406 -23.93035,-46.2868 -23.92197,-46.28484 -23.9209,-46.2808 -23.9199,-46.27993 -23.91889,-46.2795 -23.91715,-46.27873 -23.91668,-46.27342 -23.91805,-46.26424 -23.91861,-46.263 -23.91955,-46.2621 -23.92253,-46.26144 -23.923,-46.25795 -23.92073,-46.25747 -23.92073,-46.25681 -23.9214,-46.25646 -23.92326,-46.25593 -23.92399,-46.25503 -23.92388,-46.25414 -23.92313,-46.25417 -23.91975,-46.25102 -23.92017,-46.24831 -23.91952,-46.2473 -23.92035,-46.24703 -23.92384,-46.24599 -23.92497,-46.24269 -23.92457,-46.23977 -23.92343,-46.23967 -23.92836,-46.23859 -23.93021,-46.23411 -23.93066,-46.233 -23.93129,-46.23233 -23.93495,-46.2318 -23.93568,-46.22987 -23.93673,-46.23005 -23.93746,-46.23223 -23.9387,-46.23247 -23.93971,-46.22946 -23.94235,-46.22991 -23.94314,-46.23387 -23.94569,-46.23488 -23.9456,-46.2369 -23.94437,-46.23788 -23.94449,-46.23816 -23.94543,-46.23716 -23.94781,-46.23512 -23.94835,-46.23487 -23.9491,-46.23666 -23.95123,-46.23853 -23.95225,-46.2392 -23.95182,-46.23932 -23.95053,-46.23963 -23.95033,-46.24113 -23.95182,-46.24231 -23.95042,-46.24355 -23.95081,-46.2439 -23.9515,-46.24254 -23.95215,-46.24166 -23.95365,-46.24284 -23.95434,-46.24278 -23.95596,-46.24331 -23.9559,-46.24428 -23.95498)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'vargem-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Vila Áurea', 'vila-aurea', 'sp-guaruja-vila-aurea', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.28144 -23.95394,-46.2819 -23.94974,-46.28415 -23.94746,-46.28675 -23.94156,-46.28695 -23.94099,-46.28119 -23.93888,-46.27534 -23.95547,-46.28001 -23.95629,-46.28144 -23.95394)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'vila-aurea'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Vila Ligya', 'vila-ligya', 'sp-guaruja-vila-ligya', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.2876 -23.99089,-46.28393 -23.9992,-46.28578 -23.99993,-46.28568 -23.999,-46.28667 -23.99976,-46.28646 -24.00084,-46.28671 -24.00109,-46.28747 -24.00074,-46.2894 -23.99895,-46.29203 -24.00009,-46.29224 -23.99953,-46.29159 -23.99805,-46.29178 -23.99759,-46.29265 -23.99738,-46.2936 -23.99772,-46.29481 -23.99949,-46.29558 -23.99953,-46.29572 -23.99907,-46.29489 -23.99616,-46.29543 -23.99398,-46.29505 -23.99306,-46.29263 -23.9914,-46.29077 -23.98939,-46.28728 -23.98994,-46.2876 -23.99089)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'vila-ligya'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Vila Zilda', 'vila-zilda', 'sp-guaruja-vila-zilda', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.25027 -23.977,-46.25418 -23.97486,-46.24403 -23.96806,-46.24398 -23.96634,-46.24326 -23.96524,-46.24403 -23.96432,-46.24288 -23.96271,-46.24287 -23.96188,-46.24234 -23.96202,-46.23517 -23.969,-46.23766 -23.97107,-46.23956 -23.96989,-46.23978 -23.97132,-46.24179 -23.97286,-46.24254 -23.97434,-46.24401 -23.97554,-46.24847 -23.97724,-46.25027 -23.977)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'vila-zilda'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarujá', 'guaruja', 'Virgínia', 'virginia', 'sp-guaruja-virginia', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guaruja', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.21352 -23.98499,-46.21901 -23.985,-46.22103 -23.9757,-46.21169 -23.9671,-46.2105 -23.97305,-46.20807 -23.98574,-46.21352 -23.98499)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guaruja' AND n.slug = 'virginia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Guarulhos (3518800) — 47 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'guarulhos', 'Guarulhos', '/maps/sp-guarulhos.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Aeroporto Internacional', 'aeroporto-internacional', 'sp-guarulhos-aeroporto-internacional', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46937 -23.44274,-46.47196 -23.44784,-46.48024 -23.45107,-46.48218 -23.45139,-46.48539 -23.45308,-46.48604 -23.4541,-46.48609 -23.45548,-46.48691 -23.4567,-46.48922 -23.45812,-46.49129 -23.45841,-46.49086 -23.45621,-46.49104 -23.45446,-46.49474 -23.44663,-46.49571 -23.44279,-46.49565 -23.44055,-46.49488 -23.43782,-46.49338 -23.42681,-46.49275 -23.42493,-46.49224 -23.42413,-46.48854 -23.42114,-46.47664 -23.4178,-46.47387 -23.41741,-46.47124 -23.41846,-46.47045 -23.4192,-46.47 -23.4197,-46.46422 -23.42064,-46.46093 -23.4201,-46.45873 -23.42149,-46.45735 -23.42326,-46.45647 -23.4235,-46.45514 -23.42296,-46.44946 -23.41859,-46.44913 -23.41846,-46.44815 -23.42003,-46.44355 -23.41787,-46.43748 -23.42802,-46.44459 -23.43164,-46.44486 -23.4317,-46.44563 -23.43037,-46.4476 -23.43136,-46.44856 -23.43111,-46.44889 -23.43228,-46.44977 -23.43268,-46.4542 -23.43266,-46.45531 -23.43314,-46.45772 -23.4333,-46.45936 -23.43508,-46.46182 -23.43491,-46.46641 -23.43668,-46.46767 -23.43777,-46.46937 -23.44274)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'aeroporto-internacional'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Água Azul', 'agua-azul', 'sp-guarulhos-agua-azul', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.40124 -23.35194,-46.39976 -23.35239,-46.39978 -23.35372,-46.39876 -23.35464,-46.39883 -23.3556,-46.39797 -23.35744,-46.39576 -23.35856,-46.39354 -23.36098,-46.39303 -23.36065,-46.3931 -23.36163,-46.39224 -23.36381,-46.39241 -23.36454,-46.39319 -23.36525,-46.39602 -23.3663,-46.39639 -23.36862,-46.39558 -23.36945,-46.39447 -23.36942,-46.39437 -23.37033,-46.39542 -23.37098,-46.39325 -23.37078,-46.39287 -23.37106,-46.39461 -23.37198,-46.39482 -23.37249,-46.39049 -23.3735,-46.39039 -23.37398,-46.41437 -23.36802,-46.41356 -23.36672,-46.41388 -23.36475,-46.41314 -23.36445,-46.41242 -23.36335,-46.41268 -23.35849,-46.41124 -23.35713,-46.4104 -23.35497,-46.4078 -23.35417,-46.40694 -23.35278,-46.40458 -23.35101,-46.40426 -23.34758,-46.40195 -23.34838,-46.40124 -23.35194)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'agua-azul'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Água Chata', 'agua-chata', 'sp-guarulhos-agua-chata', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39528 -23.44638,-46.39686 -23.44612,-46.39728 -23.44647,-46.39718 -23.44707,-46.39857 -23.44628,-46.39974 -23.44736,-46.39902 -23.44068,-46.39943 -23.44053,-46.39981 -23.44138,-46.40566 -23.44219,-46.40632 -23.44237,-46.40606 -23.44279,-46.40788 -23.44297,-46.40702 -23.43764,-46.40556 -23.4354,-46.40521 -23.43366,-46.40556 -23.43082,-46.40633 -23.42901,-46.40808 -23.42752,-46.39918 -23.42397,-46.38397 -23.41967,-46.38269 -23.42541,-46.37391 -23.42805,-46.37519 -23.43158,-46.37974 -23.43406,-46.38275 -23.43313,-46.38369 -23.4347,-46.38704 -23.43604,-46.38792 -23.437,-46.38812 -23.43779,-46.38747 -23.43891,-46.38652 -23.43942,-46.38474 -23.43964,-46.38395 -23.44051,-46.38424 -23.44087,-46.38353 -23.44388,-46.3836 -23.44453,-46.38433 -23.44516,-46.38577 -23.44566,-46.38876 -23.44516,-46.3892 -23.44615,-46.38918 -23.44809,-46.39091 -23.44887,-46.39365 -23.44873,-46.39417 -23.44813,-46.3942 -23.4472,-46.39528 -23.44638)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'agua-chata'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Aracília', 'aracilia', 'sp-guarulhos-aracilia', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37011 -23.43409,-46.37152 -23.43378,-46.372 -23.43273,-46.3732 -23.43315,-46.37581 -23.43218,-46.37617 -23.43287,-46.37805 -23.43298,-46.37488 -23.43123,-46.37384 -23.42809,-46.38269 -23.42541,-46.38397 -23.41967,-46.37139 -23.41616,-46.37103 -23.41781,-46.37011 -23.41818,-46.36734 -23.42292,-46.36771 -23.42294,-46.36725 -23.42609,-46.36762 -23.42842,-46.36679 -23.43014,-46.36487 -23.43133,-46.35984 -23.43668,-46.35842 -23.43728,-46.35895 -23.43836,-46.35952 -23.43861,-46.36221 -23.43564,-46.36381 -23.43517,-46.36534 -23.4359,-46.36629 -23.43755,-46.36726 -23.43754,-46.36923 -23.43624,-46.37011 -23.43409)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'aracilia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Bananal', 'bananal', 'sp-guarulhos-bananal', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46188 -23.40727,-46.46109 -23.40779,-46.46215 -23.40871,-46.46343 -23.4092,-46.4633 -23.41037,-46.46479 -23.41106,-46.46479 -23.41168,-46.46542 -23.41224,-46.46719 -23.41268,-46.46807 -23.41353,-46.46952 -23.41311,-46.47194 -23.41413,-46.47353 -23.41436,-46.47663 -23.41619,-46.47796 -23.41814,-46.48776 -23.42084,-46.48878 -23.41911,-46.4876 -23.41703,-46.4877 -23.41559,-46.48718 -23.41414,-46.48553 -23.41282,-46.48562 -23.41223,-46.4849 -23.41143,-46.48481 -23.40875,-46.48082 -23.40841,-46.47977 -23.40342,-46.48527 -23.40419,-46.48536 -23.40454,-46.48563 -23.40423,-46.4859 -23.40326,-46.48528 -23.40253,-46.48506 -23.40149,-46.48253 -23.39971,-46.48225 -23.3991,-46.48391 -23.39708,-46.48383 -23.39249,-46.48334 -23.392,-46.48306 -23.39314,-46.4796 -23.39305,-46.47664 -23.39246,-46.47667 -23.38868,-46.47604 -23.3875,-46.47596 -23.38623,-46.4712 -23.38456,-46.47104 -23.3859,-46.46904 -23.38519,-46.46793 -23.38219,-46.46803 -23.38144,-46.4643 -23.38038,-46.46278 -23.37873,-46.4604 -23.3777,-46.46098 -23.37698,-46.45903 -23.37485,-46.45822 -23.37475,-46.45852 -23.37672,-46.45722 -23.37873,-46.45715 -23.38154,-46.45757 -23.38249,-46.45664 -23.38637,-46.45729 -23.38754,-46.45843 -23.38797,-46.45788 -23.38831,-46.45834 -23.38926,-46.45788 -23.39121,-46.45525 -23.39297,-46.45655 -23.39453,-46.45497 -23.39528,-46.4547 -23.39608,-46.45669 -23.40144,-46.45776 -23.40301,-46.45752 -23.40538,-46.45971 -23.40625,-46.46102 -23.40586,-46.46188 -23.40727)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'bananal'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Bela Vista', 'bela-vista', 'sp-guarulhos-bela-vista', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51386 -23.43982,-46.51503 -23.43887,-46.51833 -23.43767,-46.51633 -23.43269,-46.51616 -23.43071,-46.51263 -23.42687,-46.51212 -23.42709,-46.51249 -23.42753,-46.51112 -23.42836,-46.50996 -23.42793,-46.50886 -23.42801,-46.50896 -23.43208,-46.50857 -23.43438,-46.5053 -23.43515,-46.50772 -23.43885,-46.5078 -23.43983,-46.50988 -23.43969,-46.5124 -23.44148,-46.51386 -23.43982)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'bela-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Bom Clima', 'bom-clima', 'sp-guarulhos-bom-clima', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.513 -23.4536,-46.5127 -23.45349,-46.51199 -23.45519,-46.52013 -23.45699,-46.52043 -23.45757,-46.52127 -23.45665,-46.52142 -23.45403,-46.52195 -23.45347,-46.52317 -23.44907,-46.52083 -23.44931,-46.52098 -23.44812,-46.5201 -23.44564,-46.51947 -23.44581,-46.51854 -23.44488,-46.51774 -23.44489,-46.51774 -23.44422,-46.51454 -23.44421,-46.51478 -23.44548,-46.51443 -23.44977,-46.513 -23.4536)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'bom-clima'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Bonsucesso', 'bonsucesso', 'sp-guarulhos-bonsucesso', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41385 -23.43632,-46.41632 -23.43959,-46.4155 -23.44012,-46.4149 -23.43912,-46.41431 -23.43992,-46.41507 -23.44083,-46.41461 -23.44113,-46.41523 -23.44436,-46.41996 -23.44622,-46.42112 -23.44385,-46.42307 -23.44172,-46.42362 -23.44009,-46.42329 -23.43991,-46.42357 -23.43868,-46.42333 -23.43503,-46.42276 -23.43481,-46.42277 -23.43407,-46.42331 -23.43379,-46.42333 -23.4319,-46.42664 -23.43177,-46.42706 -23.43066,-46.42774 -23.43085,-46.42945 -23.42606,-46.42589 -23.42449,-46.42364 -23.42423,-46.42339 -23.41958,-46.42615 -23.41569,-46.42727 -23.41469,-46.43098 -23.41399,-46.4328 -23.41426,-46.43184 -23.41059,-46.43184 -23.4087,-46.43215 -23.40741,-46.43353 -23.4065,-46.42832 -23.40159,-46.42922 -23.39759,-46.4277 -23.3974,-46.42599 -23.39921,-46.42519 -23.40068,-46.42234 -23.39987,-46.42077 -23.39745,-46.41949 -23.39356,-46.41639 -23.391,-46.41589 -23.38967,-46.41304 -23.38746,-46.4109 -23.39038,-46.40933 -23.3936,-46.40769 -23.39759,-46.40713 -23.40011,-46.40581 -23.40125,-46.4033 -23.40013,-46.4019 -23.40051,-46.40068 -23.40135,-46.39973 -23.40057,-46.39838 -23.3973,-46.39739 -23.396,-46.39774 -23.39488,-46.39723 -23.39172,-46.39695 -23.39022,-46.3964 -23.39046,-46.39473 -23.38939,-46.39287 -23.38742,-46.39175 -23.38505,-46.38952 -23.38281,-46.39053 -23.38107,-46.39008 -23.37909,-46.38936 -23.37813,-46.3889 -23.37791,-46.38754 -23.38042,-46.38282 -23.38059,-46.37767 -23.37862,-46.37558 -23.37852,-46.37352 -23.37741,-46.37112 -23.37739,-46.37032 -23.37704,-46.37 -23.37875,-46.37126 -23.38134,-46.37037 -23.38211,-46.37038 -23.38322,-46.37126 -23.38454,-46.37265 -23.3854,-46.37285 -23.38601,-46.37055 -23.3874,-46.37058 -23.38926,-46.36936 -23.39063,-46.3687 -23.39251,-46.36858 -23.39422,-46.37054 -23.39474,-46.37273 -23.39328,-46.37547 -23.39269,-46.38169 -23.39365,-46.3819 -23.39433,-46.38422 -23.3948,-46.38427 -23.39798,-46.38541 -23.39985,-46.38715 -23.4005,-46.38838 -23.39999,-46.3891 -23.40184,-46.38841 -23.40392,-46.38835 -23.40567,-46.38509 -23.41451,-46.3819 -23.41906,-46.39629 -23.42304,-46.40808 -23.42752,-46.40647 -23.42876,-46.40556 -23.43082,-46.40521 -23.43366,-46.4059 -23.43595,-46.40813 -23.43531,-46.41385 -23.43632)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'bonsucesso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Cabuçu', 'cabucu', 'sp-guarulhos-cabucu', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54539 -23.43057,-46.54304 -23.43319,-46.54577 -23.4346,-46.54611 -23.43516,-46.54798 -23.43422,-46.54825 -23.43482,-46.5486 -23.43415,-46.55005 -23.4346,-46.55025 -23.4341,-46.55116 -23.43457,-46.5519 -23.43315,-46.55251 -23.43336,-46.55303 -23.43251,-46.55277 -23.43692,-46.55506 -23.43979,-46.55918 -23.44067,-46.55955 -23.44211,-46.56323 -23.44283,-46.56299 -23.44372,-46.56415 -23.444,-46.56433 -23.44335,-46.56557 -23.4435,-46.56613 -23.44189,-46.56531 -23.44151,-46.56531 -23.43881,-46.56477 -23.43589,-46.56656 -23.43501,-46.56743 -23.43317,-46.56827 -23.43285,-46.56846 -23.43241,-46.56728 -23.43087,-46.56699 -23.42932,-46.56563 -23.42694,-46.56627 -23.42531,-46.56574 -23.42427,-46.56643 -23.42371,-46.56674 -23.422,-46.5661 -23.41882,-46.56536 -23.41801,-46.5669 -23.41614,-46.566 -23.41472,-46.565 -23.41454,-46.56345 -23.41354,-46.56313 -23.41314,-46.56161 -23.41311,-46.56161 -23.41231,-46.56078 -23.41212,-46.55981 -23.41084,-46.5591 -23.41066,-46.55812 -23.41106,-46.55738 -23.41002,-46.55644 -23.40959,-46.55606 -23.40818,-46.55652 -23.40705,-46.55652 -23.40513,-46.55595 -23.40321,-46.55496 -23.4019,-46.55635 -23.39859,-46.55633 -23.39768,-46.5521 -23.39243,-46.5501 -23.39105,-46.54712 -23.38773,-46.54548 -23.38672,-46.54383 -23.38781,-46.54008 -23.39151,-46.53802 -23.39487,-46.5335 -23.39832,-46.53498 -23.40303,-46.53396 -23.40306,-46.53302 -23.40403,-46.53225 -23.40344,-46.53248 -23.40137,-46.53172 -23.39989,-46.52963 -23.39828,-46.52999 -23.3966,-46.52867 -23.39595,-46.52457 -23.38959,-46.52028 -23.38944,-46.51522 -23.39091,-46.51258 -23.3906,-46.50651 -23.39283,-46.50475 -23.39393,-46.50307 -23.39428,-46.49654 -23.39336,-46.49828 -23.39627,-46.50009 -23.3982,-46.50407 -23.40044,-46.50483 -23.40146,-46.50565 -23.40178,-46.50746 -23.40592,-46.50744 -23.40749,-46.50817 -23.40918,-46.50783 -23.41021,-46.52171 -23.41582,-46.52316 -23.41607,-46.52426 -23.41687,-46.52448 -23.4165,-46.52545 -23.41757,-46.52571 -23.41687,-46.52644 -23.41755,-46.53071 -23.41897,-46.53602 -23.41651,-46.5359 -23.41863,-46.53491 -23.42052,-46.5418 -23.42303,-46.54044 -23.42576,-46.54419 -23.42619,-46.54433 -23.42775,-46.5452 -23.42796,-46.54446 -23.42837,-46.54591 -23.42995,-46.54539 -23.43057)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'cabucu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Cabuçu de Cima', 'cabucu-de-cima', 'sp-guarulhos-cabucu-de-cima', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50675 -23.35264,-46.5046 -23.35202,-46.50236 -23.35205,-46.49991 -23.35147,-46.49769 -23.35017,-46.49594 -23.34823,-46.49423 -23.34838,-46.4937 -23.34887,-46.49271 -23.34869,-46.48988 -23.3498,-46.48852 -23.3498,-46.48736 -23.35076,-46.48677 -23.35415,-46.48709 -23.35637,-46.48646 -23.35835,-46.48228 -23.36017,-46.48084 -23.3621,-46.47928 -23.36182,-46.47954 -23.36336,-46.48185 -23.36455,-46.4826 -23.36455,-46.48328 -23.36526,-46.48303 -23.36834,-46.48215 -23.36994,-46.48183 -23.37287,-46.48448 -23.37558,-46.48754 -23.37639,-46.48778 -23.3789,-46.49006 -23.38229,-46.49311 -23.3826,-46.49452 -23.3845,-46.49639 -23.3861,-46.49617 -23.38842,-46.49532 -23.38897,-46.49406 -23.38873,-46.49342 -23.38939,-46.49369 -23.39165,-46.49535 -23.391,-46.49636 -23.39202,-46.49654 -23.39336,-46.50307 -23.39428,-46.50475 -23.39393,-46.50651 -23.39283,-46.51258 -23.3906,-46.51522 -23.39091,-46.52028 -23.38944,-46.52457 -23.38959,-46.52867 -23.39595,-46.52999 -23.3966,-46.52963 -23.39828,-46.53172 -23.39989,-46.53248 -23.40137,-46.53225 -23.40344,-46.53302 -23.40403,-46.53396 -23.40306,-46.53498 -23.40303,-46.5335 -23.39832,-46.53802 -23.39487,-46.54008 -23.39151,-46.54383 -23.38781,-46.54548 -23.38672,-46.54576 -23.38601,-46.54453 -23.38415,-46.54519 -23.37873,-46.54512 -23.3762,-46.54459 -23.37544,-46.54196 -23.37389,-46.53886 -23.37057,-46.53723 -23.36958,-46.53711 -23.36881,-46.53775 -23.36631,-46.53645 -23.36386,-46.53477 -23.36296,-46.53366 -23.36187,-46.53111 -23.36141,-46.52873 -23.35982,-46.52559 -23.35863,-46.52052 -23.35452,-46.51871 -23.35467,-46.51585 -23.35423,-46.51049 -23.35553,-46.50868 -23.35491,-46.50675 -23.35264)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'cabucu-de-cima'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Capelinha', 'capelinha', 'sp-guarulhos-capelinha', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.44007 -23.36383,-46.44267 -23.3632,-46.44451 -23.36401,-46.44626 -23.36387,-46.44769 -23.36292,-46.44498 -23.36023,-46.44423 -23.35643,-46.44501 -23.35421,-46.44833 -23.35062,-46.44846 -23.34972,-46.44659 -23.34695,-46.44502 -23.34554,-46.44459 -23.34403,-46.44376 -23.34323,-46.4443 -23.34083,-46.44317 -23.34051,-46.44121 -23.342,-46.43909 -23.34199,-46.43943 -23.34068,-46.43862 -23.33945,-46.4353 -23.33739,-46.43372 -23.33684,-46.43167 -23.33515,-46.42743 -23.33625,-46.42173 -23.33871,-46.41899 -23.3413,-46.41497 -23.34337,-46.40892 -23.34616,-46.40426 -23.34758,-46.40458 -23.35101,-46.40694 -23.35278,-46.4078 -23.35417,-46.4104 -23.35497,-46.41116 -23.357,-46.41215 -23.35819,-46.41271 -23.3586,-46.41242 -23.36335,-46.41314 -23.36445,-46.41386 -23.36471,-46.41361 -23.3669,-46.41397 -23.36775,-46.41486 -23.36841,-46.41569 -23.37027,-46.41429 -23.37162,-46.41447 -23.37366,-46.43548 -23.3805,-46.43629 -23.3802,-46.43411 -23.37595,-46.431 -23.37405,-46.43089 -23.37324,-46.43329 -23.36943,-46.43724 -23.3683,-46.43799 -23.3667,-46.43976 -23.36671,-46.44076 -23.36477,-46.44007 -23.36383)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'capelinha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Cecap', 'cecap', 'sp-guarulhos-cecap', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49547 -23.45886,-46.49795 -23.45584,-46.50177 -23.45727,-46.50255 -23.45369,-46.50363 -23.45164,-46.50385 -23.45031,-46.5022 -23.44926,-46.49905 -23.44969,-46.49431 -23.44836,-46.49398 -23.4483,-46.49104 -23.45446,-46.49086 -23.45621,-46.49129 -23.45841,-46.49101 -23.4585,-46.49055 -23.46181,-46.49615 -23.4639,-46.49746 -23.46246,-46.49773 -23.46151,-46.49812 -23.46143,-46.49694 -23.45988,-46.49547 -23.45886)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'cecap'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Centro', 'centro', 'sp-guarulhos-centro', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53417 -23.47596,-46.53351 -23.47378,-46.53766 -23.4711,-46.53842 -23.46976,-46.53857 -23.46717,-46.5382 -23.46723,-46.53602 -23.46512,-46.53833 -23.46215,-46.53882 -23.46003,-46.54064 -23.45834,-46.54161 -23.45611,-46.53882 -23.45496,-46.53976 -23.45416,-46.53823 -23.45338,-46.53728 -23.45439,-46.53779 -23.45528,-46.53749 -23.45577,-46.53654 -23.45541,-46.53612 -23.45498,-46.53639 -23.45387,-46.53459 -23.45354,-46.53406 -23.45418,-46.53319 -23.459,-46.5303 -23.46436,-46.53028 -23.46532,-46.527 -23.46329,-46.52663 -23.46436,-46.52441 -23.46637,-46.51767 -23.47137,-46.53219 -23.48007,-46.53297 -23.47899,-46.53327 -23.47655,-46.53433 -23.47629,-46.53417 -23.47596)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Cocaia', 'cocaia', 'sp-guarulhos-cocaia', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51783 -23.43648,-46.51833 -23.43767,-46.51503 -23.43887,-46.5133 -23.44055,-46.51438 -23.44083,-46.51453 -23.44125,-46.51454 -23.44421,-46.51774 -23.44422,-46.51774 -23.44489,-46.51854 -23.44488,-46.51947 -23.44581,-46.5201 -23.44564,-46.52098 -23.44812,-46.52083 -23.44931,-46.52495 -23.44885,-46.52547 -23.44767,-46.52497 -23.44572,-46.52571 -23.44505,-46.52572 -23.44394,-46.5263 -23.44215,-46.52571 -23.44076,-46.5264 -23.43957,-46.52301 -23.43948,-46.52386 -23.43648,-46.52544 -23.43451,-46.52609 -23.43429,-46.52565 -23.43336,-46.52451 -23.43474,-46.5224 -23.43433,-46.52196 -23.43423,-46.52143 -23.43118,-46.51746 -23.43161,-46.51624 -23.43211,-46.51783 -23.43648)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'cocaia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Cumbíca', 'cumbica', 'sp-guarulhos-cumbica', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48716 -23.47272,-46.4879 -23.46797,-46.48786 -23.46492,-46.49039 -23.46271,-46.49103 -23.45844,-46.48922 -23.45812,-46.48691 -23.4567,-46.48609 -23.45548,-46.48604 -23.4541,-46.48539 -23.45308,-46.48218 -23.45139,-46.48024 -23.45107,-46.47196 -23.44784,-46.46953 -23.44313,-46.46786 -23.43817,-46.46717 -23.43716,-46.46182 -23.43491,-46.45936 -23.43508,-46.45772 -23.4333,-46.45531 -23.43314,-46.4542 -23.43266,-46.45017 -23.43279,-46.44857 -23.4323,-46.44476 -23.43378,-46.44352 -23.43366,-46.4419 -23.43495,-46.43941 -23.43619,-46.43901 -23.43706,-46.43473 -23.43815,-46.43467 -23.43894,-46.43566 -23.44034,-46.43597 -23.44215,-46.43527 -23.44321,-46.43525 -23.4457,-46.43264 -23.44949,-46.43026 -23.4512,-46.43 -23.45222,-46.42869 -23.45363,-46.42872 -23.4544,-46.43088 -23.45442,-46.43416 -23.45669,-46.43855 -23.45723,-46.44005 -23.45937,-46.44089 -23.45993,-46.44274 -23.46024,-46.44216 -23.46044,-46.44158 -23.46129,-46.44274 -23.46279,-46.44292 -23.4644,-46.44016 -23.46451,-46.43846 -23.46567,-46.43903 -23.46933,-46.4416 -23.47241,-46.44205 -23.47357,-46.44178 -23.47463,-46.44105 -23.47468,-46.44088 -23.4764,-46.43783 -23.47987,-46.43956 -23.48008,-46.44055 -23.47953,-46.44197 -23.47945,-46.4464 -23.48077,-46.4562 -23.48264,-46.45829 -23.48249,-46.46082 -23.48304,-46.46327 -23.48283,-46.46844 -23.48145,-46.47485 -23.47838,-46.48 -23.47691,-46.48518 -23.47702,-46.4878 -23.47755,-46.48731 -23.47578,-46.48716 -23.47272)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'cumbica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Fátima', 'fatima', 'sp-guarulhos-fatima', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50616 -23.45305,-46.50289 -23.45263,-46.50177 -23.45727,-46.50479 -23.45783,-46.50499 -23.45899,-46.50448 -23.4609,-46.50534 -23.4608,-46.50571 -23.46159,-46.50497 -23.46199,-46.50589 -23.46302,-46.50648 -23.46321,-46.50662 -23.46268,-46.50834 -23.46316,-46.50748 -23.46446,-46.51049 -23.4654,-46.51281 -23.46478,-46.51358 -23.4652,-46.51379 -23.46473,-46.5127 -23.46209,-46.5134 -23.46084,-46.51185 -23.45592,-46.51387 -23.45115,-46.50983 -23.45291,-46.50616 -23.45305)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'fatima'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Fortaleza', 'fortaleza', 'sp-guarulhos-fortaleza', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4583 -23.38881,-46.45788 -23.38831,-46.45843 -23.38797,-46.45729 -23.38754,-46.45664 -23.38637,-46.45757 -23.38249,-46.45715 -23.38154,-46.45722 -23.37873,-46.45852 -23.37672,-46.45809 -23.37493,-46.45592 -23.3742,-46.45372 -23.37176,-46.45207 -23.37095,-46.45146 -23.36887,-46.45152 -23.36629,-46.45118 -23.36543,-46.45038 -23.36441,-46.44869 -23.36423,-46.44794 -23.36378,-46.44769 -23.36292,-46.44626 -23.36387,-46.44451 -23.36401,-46.44267 -23.3632,-46.44007 -23.36383,-46.44076 -23.36477,-46.43976 -23.36671,-46.43799 -23.3667,-46.43724 -23.3683,-46.43308 -23.3696,-46.43089 -23.37324,-46.431 -23.37405,-46.43411 -23.37595,-46.43629 -23.3802,-46.43533 -23.38043,-46.4363 -23.38356,-46.44047 -23.38638,-46.44211 -23.38829,-46.44268 -23.38953,-46.45258 -23.39374,-46.45332 -23.39416,-46.45386 -23.39582,-46.45651 -23.39467,-46.45525 -23.39297,-46.45788 -23.39121,-46.4583 -23.38881)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'fortaleza'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Gopoúva', 'gopouva', 'sp-guarulhos-gopouva', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5434 -23.4721,-46.54399 -23.47237,-46.54411 -23.47159,-46.54471 -23.4716,-46.54475 -23.47204,-46.54611 -23.47219,-46.54594 -23.47173,-46.54724 -23.47136,-46.54947 -23.47739,-46.55142 -23.4741,-46.55154 -23.47202,-46.55124 -23.47148,-46.55275 -23.47116,-46.55119 -23.46454,-46.55174 -23.46435,-46.55037 -23.46211,-46.54793 -23.46078,-46.54822 -23.45948,-46.54564 -23.45909,-46.54541 -23.45871,-46.54251 -23.45828,-46.54228 -23.45851,-46.54092 -23.45786,-46.53882 -23.46003,-46.53833 -23.46215,-46.53602 -23.46512,-46.5382 -23.46723,-46.53857 -23.46717,-46.53823 -23.47041,-46.53859 -23.47064,-46.53932 -23.47004,-46.5406 -23.47027,-46.54066 -23.47124,-46.54032 -23.47171,-46.54138 -23.47239,-46.54189 -23.47161,-46.5434 -23.4721)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'gopouva'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Invernada', 'invernada', 'sp-guarulhos-invernada', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49107 -23.41222,-46.49255 -23.41107,-46.49329 -23.40937,-46.49433 -23.40851,-46.4989 -23.40851,-46.50125 -23.40798,-46.50134 -23.40671,-46.50223 -23.40662,-46.5025 -23.40624,-46.50453 -23.40704,-46.50498 -23.40646,-46.50589 -23.40649,-46.50744 -23.40737,-46.50743 -23.40581,-46.50589 -23.40221,-46.50407 -23.40044,-46.50009 -23.3982,-46.49828 -23.39627,-46.49643 -23.39318,-46.4965 -23.39231,-46.49575 -23.3912,-46.49511 -23.39102,-46.49365 -23.39161,-46.49342 -23.38939,-46.49406 -23.38873,-46.49516 -23.38898,-46.496 -23.38869,-46.49646 -23.38627,-46.49452 -23.3845,-46.49311 -23.3826,-46.49089 -23.38256,-46.48976 -23.38199,-46.48778 -23.3789,-46.48754 -23.37639,-46.48413 -23.37523,-46.48302 -23.3764,-46.48241 -23.375,-46.48015 -23.37408,-46.47844 -23.3742,-46.47606 -23.37269,-46.47693 -23.37185,-46.47387 -23.36922,-46.47231 -23.36964,-46.47058 -23.36929,-46.4702 -23.37207,-46.47163 -23.37227,-46.47266 -23.37228,-46.47486 -23.37433,-46.47506 -23.37503,-46.47366 -23.37544,-46.47425 -23.37708,-46.47512 -23.37669,-46.47495 -23.37847,-46.47296 -23.38044,-46.47127 -23.38102,-46.47022 -23.38301,-46.46859 -23.38121,-46.46803 -23.38144,-46.46793 -23.38219,-46.46904 -23.38519,-46.47104 -23.3859,-46.4712 -23.38456,-46.47596 -23.38623,-46.47604 -23.3875,-46.47667 -23.38868,-46.47664 -23.39246,-46.4796 -23.39305,-46.48306 -23.39314,-46.48334 -23.392,-46.48387 -23.39249,-46.48395 -23.39695,-46.48366 -23.39765,-46.48238 -23.39875,-46.4823 -23.39941,-46.48506 -23.40149,-46.48587 -23.40341,-46.48536 -23.40454,-46.48527 -23.40419,-46.47977 -23.40342,-46.48019 -23.40614,-46.48082 -23.40841,-46.48481 -23.40875,-46.4849 -23.41143,-46.48562 -23.41223,-46.48553 -23.41282,-46.48718 -23.41414,-46.4877 -23.41559,-46.4876 -23.41703,-46.48878 -23.41911,-46.48776 -23.42084,-46.49042 -23.42255,-46.4902 -23.4213,-46.48814 -23.41708,-46.48859 -23.41634,-46.49068 -23.41492,-46.49107 -23.41222)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'invernada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Itaím', 'itaim', 'sp-guarulhos-itaim', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39535 -23.46341,-46.39146 -23.46261,-46.39095 -23.4639,-46.38955 -23.46557,-46.38846 -23.47019,-46.38912 -23.47094,-46.38635 -23.47317,-46.38713 -23.47413,-46.38631 -23.47563,-46.38705 -23.4768,-46.38631 -23.47958,-46.38761 -23.48182,-46.38856 -23.4823,-46.3919 -23.48056,-46.39495 -23.48249,-46.39689 -23.48429,-46.39754 -23.48424,-46.39897 -23.48294,-46.39973 -23.48316,-46.40144 -23.48526,-46.40234 -23.48479,-46.40304 -23.48536,-46.40384 -23.48486,-46.40473 -23.48606,-46.40602 -23.4859,-46.40655 -23.48507,-46.40663 -23.48396,-46.40616 -23.48155,-46.40449 -23.48142,-46.40395 -23.48094,-46.40568 -23.479,-46.40441 -23.4782,-46.40529 -23.47736,-46.40536 -23.47627,-46.40589 -23.47634,-46.40641 -23.4775,-46.40694 -23.47772,-46.40822 -23.47679,-46.40849 -23.47547,-46.40997 -23.47509,-46.41014 -23.47454,-46.40762 -23.47271,-46.40622 -23.47265,-46.40464 -23.47103,-46.4041 -23.47106,-46.40333 -23.4692,-46.4041 -23.46808,-46.4033 -23.46669,-46.4039 -23.46422,-46.40187 -23.46397,-46.39812 -23.46425,-46.39535 -23.46341)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'itaim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Itapegica', 'itapegica', 'sp-guarulhos-itapegica', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54824 -23.48123,-46.54768 -23.48208,-46.54732 -23.48396,-46.54644 -23.48427,-46.54576 -23.48559,-46.5447 -23.48608,-46.5436 -23.48764,-46.56208 -23.50002,-46.56205 -23.4992,-46.56054 -23.49649,-46.56002 -23.49378,-46.55995 -23.48947,-46.56087 -23.48822,-46.56119 -23.48694,-46.56145 -23.48444,-46.5612 -23.48334,-46.56131 -23.4792,-46.56077 -23.47671,-46.56163 -23.47469,-46.55985 -23.47374,-46.55863 -23.47219,-46.55599 -23.47208,-46.55487 -23.47343,-46.55299 -23.472,-46.55275 -23.47116,-46.55124 -23.47148,-46.55154 -23.47202,-46.55142 -23.4741,-46.54903 -23.47813,-46.54907 -23.47915,-46.54824 -23.48123)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'itapegica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Jardim Vila Galvão', 'jardim-vila-galvao', 'sp-guarulhos-jardim-vila-galvao', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55988 -23.4611,-46.55894 -23.46019,-46.55811 -23.45829,-46.55778 -23.45827,-46.55723 -23.45956,-46.55758 -23.46008,-46.55705 -23.46012,-46.55718 -23.4606,-46.55599 -23.46106,-46.55442 -23.46087,-46.55447 -23.46298,-46.55418 -23.46313,-46.55658 -23.47219,-46.55863 -23.47219,-46.55985 -23.47374,-46.56163 -23.47469,-46.56163 -23.47312,-46.56343 -23.47053,-46.56548 -23.46851,-46.56662 -23.46564,-46.56779 -23.46469,-46.5684 -23.46327,-46.56794 -23.46303,-46.56715 -23.46346,-46.55988 -23.4611)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'jardim-vila-galvao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Lavras', 'lavras', 'sp-guarulhos-lavras', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42867 -23.402,-46.43353 -23.4065,-46.43215 -23.40741,-46.43184 -23.4087,-46.43184 -23.41059,-46.4328 -23.41426,-46.43794 -23.41624,-46.43959 -23.41613,-46.4401 -23.41692,-46.44254 -23.41638,-46.44595 -23.41718,-46.44946 -23.41859,-46.45246 -23.42069,-46.45385 -23.41837,-46.45182 -23.41532,-46.452 -23.41471,-46.44889 -23.41411,-46.4493 -23.4137,-46.44649 -23.41178,-46.44385 -23.41008,-46.44163 -23.40764,-46.43618 -23.40545,-46.43719 -23.40095,-46.43833 -23.39989,-46.43862 -23.39904,-46.43466 -23.39734,-46.43545 -23.39298,-46.43398 -23.39285,-46.432 -23.39191,-46.43094 -23.39234,-46.43031 -23.39508,-46.42905 -23.39751,-46.42829 -23.40144,-46.42867 -23.402)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'lavras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Macedo', 'macedo', 'sp-guarulhos-macedo', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5131 -23.45982,-46.5134 -23.46108,-46.5127 -23.46209,-46.51379 -23.46473,-46.51358 -23.4652,-46.51281 -23.46478,-46.51223 -23.46495,-46.51068 -23.46783,-46.50934 -23.4677,-46.50919 -23.46848,-46.51767 -23.47137,-46.52032 -23.46945,-46.52638 -23.46465,-46.527 -23.46329,-46.5233 -23.46087,-46.52102 -23.4587,-46.52013 -23.45699,-46.51199 -23.45519,-46.51192 -23.45628,-46.5131 -23.45982)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'macedo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Maia', 'maia', 'sp-guarulhos-maia', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5319 -23.46148,-46.53319 -23.459,-46.53406 -23.45418,-46.53448 -23.45392,-46.53518 -23.45095,-46.53694 -23.44855,-46.53693 -23.44604,-46.53527 -23.44723,-46.53451 -23.44712,-46.53413 -23.44627,-46.53319 -23.4464,-46.52436 -23.46171,-46.53028 -23.46532,-46.5303 -23.46436,-46.5319 -23.46148)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'maia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Mato das Cobras', 'mato-das-cobras', 'sp-guarulhos-mato-das-cobras', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41304 -23.38746,-46.41589 -23.38967,-46.41639 -23.391,-46.41949 -23.39356,-46.42077 -23.39745,-46.42234 -23.39987,-46.42519 -23.40068,-46.42699 -23.39805,-46.42782 -23.39735,-46.42905 -23.39751,-46.42993 -23.3961,-46.43083 -23.3925,-46.43196 -23.392,-46.43182 -23.39138,-46.4327 -23.39,-46.43237 -23.38947,-46.433 -23.38878,-46.43268 -23.38853,-46.43212 -23.38943,-46.43056 -23.3874,-46.43311 -23.38472,-46.43363 -23.38225,-46.43479 -23.38136,-46.43533 -23.38043,-46.41447 -23.37346,-46.41429 -23.37162,-46.41569 -23.37027,-46.41437 -23.36802,-46.39039 -23.37398,-46.39031 -23.37433,-46.39212 -23.37447,-46.39352 -23.37645,-46.39235 -23.37731,-46.39195 -23.37625,-46.39134 -23.37578,-46.38978 -23.37579,-46.3889 -23.37791,-46.38986 -23.37862,-46.39051 -23.38088,-46.38952 -23.38281,-46.39175 -23.38505,-46.39287 -23.38742,-46.39473 -23.38939,-46.3964 -23.39046,-46.39695 -23.39022,-46.39774 -23.39488,-46.39739 -23.396,-46.39859 -23.39772,-46.39931 -23.4,-46.40068 -23.40135,-46.40303 -23.4001,-46.40581 -23.40125,-46.40713 -23.40011,-46.40769 -23.39759,-46.40933 -23.3936,-46.4109 -23.39038,-46.41304 -23.38746)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'mato-das-cobras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Monte Carmelo', 'monte-carmelo', 'sp-guarulhos-monte-carmelo', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51162 -23.44116,-46.50988 -23.43969,-46.5078 -23.43983,-46.50761 -23.44354,-46.50825 -23.44642,-46.51269 -23.44644,-46.51412 -23.44814,-46.51455 -23.44814,-46.5147 -23.44682,-46.51438 -23.44083,-46.5133 -23.44055,-46.51252 -23.44144,-46.51162 -23.44116)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'monte-carmelo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Morro Grande', 'morro-grande', 'sp-guarulhos-morro-grande', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.38978 -23.37579,-46.39134 -23.37578,-46.39195 -23.37625,-46.39235 -23.37731,-46.39352 -23.37645,-46.39212 -23.37447,-46.39031 -23.37433,-46.39049 -23.3735,-46.39482 -23.37249,-46.39461 -23.37198,-46.39286 -23.37089,-46.39533 -23.37103,-46.39546 -23.37081,-46.39437 -23.37033,-46.3945 -23.36936,-46.39552 -23.36948,-46.39636 -23.36891,-46.39602 -23.3663,-46.39319 -23.36525,-46.39241 -23.36454,-46.39224 -23.36381,-46.3931 -23.36163,-46.39303 -23.36065,-46.39354 -23.36098,-46.39576 -23.35856,-46.39797 -23.35744,-46.39883 -23.3556,-46.39876 -23.35464,-46.39978 -23.35372,-46.39976 -23.35239,-46.40124 -23.35194,-46.40195 -23.34838,-46.40892 -23.34616,-46.41899 -23.3413,-46.42173 -23.33871,-46.42743 -23.33625,-46.43167 -23.33515,-46.43266 -23.33413,-46.43385 -23.33125,-46.4333 -23.33033,-46.43105 -23.32943,-46.43042 -23.32879,-46.4288 -23.32468,-46.42764 -23.32349,-46.42688 -23.32328,-46.42596 -23.32366,-46.42546 -23.32339,-46.42428 -23.32035,-46.42292 -23.31932,-46.42373 -23.31726,-46.42328 -23.31641,-46.42171 -23.31546,-46.41867 -23.31638,-46.41715 -23.3151,-46.41627 -23.3133,-46.41392 -23.31023,-46.4135 -23.30832,-46.41093 -23.30648,-46.4105 -23.30579,-46.41031 -23.30431,-46.4121 -23.30272,-46.41199 -23.30167,-46.4083 -23.30029,-46.40508 -23.30097,-46.40274 -23.29912,-46.40263 -23.29839,-46.40344 -23.29615,-46.40114 -23.29585,-46.40064 -23.29532,-46.40075 -23.29157,-46.39997 -23.28878,-46.39824 -23.28771,-46.39625 -23.28582,-46.39497 -23.28593,-46.39033 -23.28752,-46.38742 -23.28693,-46.38653 -23.28507,-46.38469 -23.28379,-46.38421 -23.28117,-46.38179 -23.27828,-46.3814 -23.27806,-46.38007 -23.27856,-46.37609 -23.27833,-46.3717 -23.27567,-46.36932 -23.27501,-46.36716 -23.27517,-46.36549 -23.27385,-46.36416 -23.27408,-46.36238 -23.27599,-46.362 -23.27709,-46.36265 -23.27875,-46.36181 -23.28279,-46.35658 -23.28803,-46.35621 -23.28926,-46.35639 -23.28988,-46.35784 -23.29092,-46.35821 -23.2921,-46.35718 -23.29565,-46.35591 -23.29682,-46.35542 -23.29833,-46.35608 -23.29968,-46.35639 -23.30287,-46.35808 -23.30422,-46.35876 -23.30526,-46.35807 -23.30782,-46.35658 -23.30858,-46.35533 -23.31011,-46.35586 -23.31444,-46.35751 -23.31597,-46.35817 -23.31723,-46.35685 -23.32153,-46.35417 -23.32471,-46.35379 -23.3267,-46.35176 -23.32772,-46.35042 -23.329,-46.34538 -23.32936,-46.34012 -23.32866,-46.33678 -23.3291,-46.33587 -23.33025,-46.336 -23.33299,-46.33654 -23.33476,-46.33829 -23.33469,-46.33986 -23.33511,-46.33995 -23.33637,-46.3415 -23.33838,-46.34079 -23.33913,-46.34205 -23.33988,-46.34176 -23.34127,-46.34259 -23.34173,-46.34415 -23.34181,-46.34424 -23.34226,-46.3434 -23.34276,-46.34338 -23.34328,-46.34505 -23.34414,-46.34443 -23.34506,-46.34605 -23.34608,-46.34697 -23.34784,-46.34851 -23.34842,-46.34988 -23.3498,-46.35025 -23.34927,-46.35145 -23.34997,-46.35168 -23.35102,-46.35133 -23.35158,-46.35205 -23.35187,-46.35211 -23.35244,-46.35373 -23.35203,-46.35407 -23.35239,-46.35502 -23.35241,-46.35589 -23.35317,-46.35593 -23.35366,-46.35782 -23.35541,-46.35748 -23.3556,-46.3574 -23.35709,-46.35839 -23.35781,-46.35824 -23.3585,-46.35888 -23.35843,-46.35967 -23.35928,-46.36143 -23.35989,-46.36287 -23.35947,-46.36329 -23.36013,-46.36296 -23.36065,-46.36315 -23.36132,-46.36463 -23.36267,-46.36617 -23.36371,-46.36736 -23.36386,-46.36996 -23.36508,-46.37095 -23.367,-46.37204 -23.3674,-46.37229 -23.37008,-46.36995 -23.37478,-46.37032 -23.37704,-46.37112 -23.37739,-46.37352 -23.37741,-46.37558 -23.37852,-46.37767 -23.37862,-46.38057 -23.37954,-46.38194 -23.3805,-46.38554 -23.38064,-46.38754 -23.38042,-46.38796 -23.38002,-46.38978 -23.37579)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'morro-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Morros', 'morros', 'sp-guarulhos-morros', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51524 -23.42961,-46.51616 -23.43071,-46.51624 -23.43211,-46.51967 -23.43119,-46.52143 -23.43118,-46.52196 -23.43423,-46.52451 -23.43474,-46.52565 -23.43336,-46.52609 -23.43429,-46.52695 -23.43354,-46.52829 -23.43329,-46.52759 -23.4322,-46.52828 -23.43169,-46.53002 -23.43265,-46.53191 -23.4312,-46.53267 -23.42873,-46.53389 -23.4259,-46.53407 -23.42609,-46.53409 -23.42502,-46.53358 -23.42386,-46.5359 -23.41863,-46.53602 -23.41651,-46.53071 -23.41897,-46.52644 -23.41755,-46.52565 -23.41689,-46.52545 -23.41757,-46.52448 -23.4165,-46.52426 -23.41687,-46.52316 -23.41607,-46.52171 -23.41582,-46.51752 -23.414,-46.5165 -23.41511,-46.51295 -23.41709,-46.51305 -23.41867,-46.51357 -23.41972,-46.51304 -23.41975,-46.51233 -23.42237,-46.51104 -23.42404,-46.5095 -23.42494,-46.51224 -23.42594,-46.51271 -23.42703,-46.51524 -23.42961)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'morros'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Paraventi', 'paraventi', 'sp-guarulhos-paraventi', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52593 -23.45894,-46.53185 -23.44838,-46.53027 -23.44848,-46.53007 -23.44884,-46.52526 -23.44799,-46.52481 -23.44897,-46.52317 -23.44907,-46.52237 -23.45161,-46.52195 -23.45347,-46.52142 -23.45403,-46.52129 -23.45659,-46.52043 -23.45757,-46.52058 -23.45788,-46.52102 -23.4587,-46.52436 -23.46171,-46.52593 -23.45894)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'paraventi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Picanço', 'picanco', 'sp-guarulhos-picanco', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54579 -23.45207,-46.54767 -23.45032,-46.54792 -23.4498,-46.54765 -23.44896,-46.5486 -23.44876,-46.55191 -23.44656,-46.55355 -23.44462,-46.55333 -23.44435,-46.55556 -23.4438,-46.55756 -23.44403,-46.55804 -23.44458,-46.5589 -23.44361,-46.55908 -23.44177,-46.55944 -23.4418,-46.55918 -23.44067,-46.55506 -23.43979,-46.55277 -23.43692,-46.55303 -23.43251,-46.55251 -23.43336,-46.5519 -23.43315,-46.55116 -23.43457,-46.55025 -23.4341,-46.55005 -23.4346,-46.5486 -23.43415,-46.54825 -23.43482,-46.54798 -23.43422,-46.54611 -23.43516,-46.54456 -23.43384,-46.54294 -23.43656,-46.54262 -23.4363,-46.54239 -23.43657,-46.54046 -23.43838,-46.53988 -23.43987,-46.54027 -23.44224,-46.53871 -23.44322,-46.53692 -23.44622,-46.53694 -23.44855,-46.53518 -23.45095,-46.53459 -23.45354,-46.53639 -23.45387,-46.53613 -23.45508,-46.53749 -23.45577,-46.53789 -23.45504,-46.53728 -23.45439,-46.53823 -23.45338,-46.53976 -23.45416,-46.53882 -23.45496,-46.54162 -23.45601,-46.5419 -23.45528,-46.54317 -23.45457,-46.54292 -23.45434,-46.54327 -23.45389,-46.54579 -23.45207)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'picanco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Pimentas', 'pimentas', 'sp-guarulhos-pimentas', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39299 -23.45802,-46.39197 -23.45887,-46.39237 -23.46083,-46.39146 -23.46261,-46.39636 -23.46353,-46.39812 -23.46425,-46.40187 -23.46397,-46.4039 -23.46422,-46.4033 -23.46669,-46.4041 -23.46808,-46.40333 -23.4692,-46.4041 -23.47106,-46.40464 -23.47103,-46.40622 -23.47265,-46.40762 -23.47271,-46.4079 -23.47211,-46.41013 -23.47161,-46.41017 -23.47065,-46.41072 -23.47037,-46.41205 -23.47042,-46.41521 -23.47258,-46.41404 -23.4736,-46.41503 -23.47438,-46.4156 -23.47419,-46.41623 -23.47288,-46.4171 -23.47242,-46.41838 -23.47304,-46.41837 -23.47416,-46.41889 -23.47439,-46.4217 -23.47311,-46.42478 -23.47274,-46.42706 -23.47201,-46.43005 -23.47367,-46.42984 -23.47604,-46.43164 -23.47642,-46.43146 -23.47703,-46.43077 -23.4775,-46.43092 -23.4779,-46.43328 -23.47725,-46.43347 -23.47644,-46.43391 -23.47617,-46.43608 -23.47575,-46.43649 -23.47618,-46.43631 -23.47691,-46.43501 -23.47793,-46.43495 -23.47835,-46.43783 -23.47987,-46.44088 -23.4764,-46.44105 -23.47468,-46.44178 -23.47463,-46.44198 -23.47403,-46.44189 -23.47284,-46.43903 -23.46933,-46.43846 -23.46567,-46.44016 -23.46451,-46.44292 -23.4644,-46.44274 -23.46279,-46.44158 -23.46129,-46.44216 -23.46044,-46.44274 -23.46024,-46.44089 -23.45993,-46.44005 -23.45937,-46.43842 -23.45717,-46.43416 -23.45669,-46.4321 -23.45555,-46.43103 -23.45447,-46.42872 -23.4544,-46.42869 -23.45363,-46.43 -23.45222,-46.43026 -23.4512,-46.43247 -23.44968,-46.43525 -23.4457,-46.43527 -23.44321,-46.43597 -23.44215,-46.43571 -23.44055,-46.43463 -23.43866,-46.43394 -23.43837,-46.43157 -23.43766,-46.43068 -23.43856,-46.42684 -23.43858,-46.42473 -23.43962,-46.42399 -23.43952,-46.42262 -23.44246,-46.42112 -23.44385,-46.41996 -23.44622,-46.41523 -23.44436,-46.41461 -23.44113,-46.41507 -23.44083,-46.41431 -23.43992,-46.4149 -23.43912,-46.4155 -23.44012,-46.41632 -23.43959,-46.41366 -23.43608,-46.40813 -23.43531,-46.40592 -23.4359,-46.40702 -23.43764,-46.40788 -23.44297,-46.40606 -23.44279,-46.40632 -23.44237,-46.40566 -23.44219,-46.39981 -23.44138,-46.39943 -23.44053,-46.39902 -23.44068,-46.39974 -23.44736,-46.39857 -23.44628,-46.39718 -23.44707,-46.39727 -23.4478,-46.39628 -23.44914,-46.39541 -23.45156,-46.39271 -23.4539,-46.39266 -23.45587,-46.39326 -23.45719,-46.39299 -23.45802)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'pimentas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Ponte Grande', 'ponte-grande', 'sp-guarulhos-ponte-grande', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55145 -23.49273,-46.54553 -23.48888,-46.54573 -23.48974,-46.539 -23.49099,-46.53848 -23.4915,-46.53708 -23.491,-46.53652 -23.49006,-46.53756 -23.4891,-46.53683 -23.48693,-46.536 -23.48712,-46.53517 -23.4884,-46.53392 -23.4887,-46.53261 -23.48795,-46.53226 -23.48367,-46.5315 -23.48378,-46.53128 -23.48528,-46.53043 -23.48582,-46.52551 -23.48133,-46.51906 -23.47823,-46.51773 -23.47715,-46.51652 -23.47513,-46.5153 -23.47489,-46.51417 -23.48033,-46.51836 -23.4822,-46.52016 -23.48413,-46.52176 -23.48433,-46.52278 -23.4849,-46.5261 -23.48909,-46.52854 -23.4912,-46.53374 -23.49332,-46.53576 -23.49596,-46.54104 -23.49993,-46.54207 -23.50194,-46.5459 -23.50585,-46.54722 -23.5065,-46.55246 -23.50744,-46.5542 -23.50845,-46.55547 -23.5101,-46.55924 -23.50691,-46.55937 -23.50442,-46.56208 -23.50002,-46.55145 -23.49273)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'ponte-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Porto da Igreja', 'porto-da-igreja', 'sp-guarulhos-porto-da-igreja', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51483 -23.47356,-46.51522 -23.47393,-46.5153 -23.47489,-46.51652 -23.47513,-46.51812 -23.47753,-46.52551 -23.48133,-46.53043 -23.48582,-46.53128 -23.48528,-46.5315 -23.48378,-46.53226 -23.48367,-46.53261 -23.48795,-46.53438 -23.48876,-46.53526 -23.48833,-46.53643 -23.48687,-46.53706 -23.48711,-46.53728 -23.48769,-46.53754 -23.48933,-46.53653 -23.49026,-46.53708 -23.491,-46.53848 -23.4915,-46.539 -23.49099,-46.54573 -23.48974,-46.54553 -23.48888,-46.53219 -23.48007,-46.51927 -23.47216,-46.51602 -23.47072,-46.51483 -23.47356)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'porto-da-igreja'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Presidente Dutra', 'presidente-dutra', 'sp-guarulhos-presidente-dutra', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43394 -23.43837,-46.43463 -23.43866,-46.43473 -23.43815,-46.43533 -23.43784,-46.43901 -23.43706,-46.43941 -23.43619,-46.4419 -23.43495,-46.44338 -23.43372,-46.44476 -23.43378,-46.44768 -23.43255,-46.44737 -23.43148,-46.44768 -23.4314,-46.44563 -23.43037,-46.44486 -23.4317,-46.44459 -23.43164,-46.43748 -23.42802,-46.44355 -23.41787,-46.44815 -23.42003,-46.44913 -23.41846,-46.44335 -23.41648,-46.44203 -23.4164,-46.4401 -23.41692,-46.43959 -23.41613,-46.43819 -23.4163,-46.43154 -23.41398,-46.42777 -23.41454,-46.42646 -23.41531,-46.42338 -23.41963,-46.42364 -23.42423,-46.42589 -23.42449,-46.42945 -23.42606,-46.42774 -23.43085,-46.42706 -23.43066,-46.42664 -23.43177,-46.42333 -23.4319,-46.42331 -23.43379,-46.42277 -23.43407,-46.42276 -23.43481,-46.42333 -23.43503,-46.42357 -23.43868,-46.42329 -23.43991,-46.42362 -23.44009,-46.42399 -23.43952,-46.42473 -23.43962,-46.42684 -23.43858,-46.43068 -23.43856,-46.43157 -23.43766,-46.43394 -23.43837)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'presidente-dutra'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Sadokim', 'sadokim', 'sp-guarulhos-sadokim', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.372 -23.41234,-46.37139 -23.41616,-46.3819 -23.41906,-46.38509 -23.41451,-46.38835 -23.40567,-46.38841 -23.40392,-46.3891 -23.40184,-46.38838 -23.39999,-46.38715 -23.4005,-46.38541 -23.39985,-46.38427 -23.39798,-46.38433 -23.39568,-46.38422 -23.3948,-46.3819 -23.39433,-46.38169 -23.39365,-46.37652 -23.39271,-46.37323 -23.39308,-46.37054 -23.39474,-46.37678 -23.39709,-46.37717 -23.39777,-46.37694 -23.3989,-46.37761 -23.40152,-46.37707 -23.40323,-46.37523 -23.40504,-46.37562 -23.40785,-46.372 -23.41234)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'sadokim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'São João', 'sao-joao', 'sp-guarulhos-sao-joao', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43674 -23.39828,-46.43862 -23.39904,-46.43833 -23.39989,-46.43719 -23.40095,-46.43618 -23.40545,-46.44163 -23.40764,-46.44385 -23.41008,-46.4493 -23.4137,-46.44889 -23.41411,-46.452 -23.41471,-46.45182 -23.41532,-46.45385 -23.41837,-46.45246 -23.42069,-46.45596 -23.42341,-46.45716 -23.42339,-46.45913 -23.42114,-46.46127 -23.42001,-46.4638 -23.42068,-46.47 -23.4197,-46.47124 -23.41846,-46.47387 -23.41741,-46.47796 -23.41814,-46.47663 -23.41619,-46.47353 -23.41436,-46.47194 -23.41413,-46.46952 -23.41311,-46.46807 -23.41353,-46.46719 -23.41268,-46.46542 -23.41224,-46.46479 -23.41168,-46.46479 -23.41106,-46.4633 -23.41037,-46.46343 -23.4092,-46.46112 -23.40782,-46.46188 -23.40727,-46.46105 -23.40588,-46.45971 -23.40625,-46.45745 -23.40527,-46.45776 -23.40301,-46.45669 -23.40144,-46.45539 -23.39832,-46.4548 -23.39543,-46.45386 -23.39582,-46.45332 -23.39416,-46.45258 -23.39374,-46.44268 -23.38953,-46.44211 -23.38829,-46.44047 -23.38638,-46.43642 -23.38371,-46.43533 -23.38043,-46.43479 -23.38136,-46.43363 -23.38225,-46.43311 -23.38472,-46.43056 -23.3874,-46.43212 -23.38943,-46.43268 -23.38853,-46.433 -23.38878,-46.43235 -23.38953,-46.4327 -23.39,-46.43182 -23.39138,-46.432 -23.39191,-46.43398 -23.39285,-46.43545 -23.39298,-46.43466 -23.39734,-46.43674 -23.39828)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'sao-joao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'São Roque', 'sao-roque', 'sp-guarulhos-sao-roque', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50486 -23.45937,-46.50479 -23.45783,-46.50173 -23.45725,-46.49795 -23.45584,-46.49547 -23.45886,-46.49694 -23.45988,-46.49812 -23.46143,-46.49773 -23.46151,-46.49746 -23.46246,-46.49615 -23.4639,-46.50568 -23.46734,-46.50919 -23.46848,-46.50934 -23.4677,-46.51068 -23.46783,-46.51223 -23.46495,-46.51049 -23.4654,-46.50748 -23.46446,-46.50834 -23.46316,-46.50662 -23.46268,-46.50648 -23.46321,-46.50529 -23.46239,-46.50497 -23.46199,-46.50571 -23.46159,-46.50534 -23.4608,-46.50448 -23.4609,-46.50486 -23.45937)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'sao-roque'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Taboão', 'taboao', 'sp-guarulhos-taboao', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49069 -23.4228,-46.49224 -23.42413,-46.49321 -23.42596,-46.49488 -23.43782,-46.49565 -23.44055,-46.49571 -23.44279,-46.50776 -23.44021,-46.50772 -23.43885,-46.5053 -23.43515,-46.50857 -23.43438,-46.50896 -23.43208,-46.50888 -23.42796,-46.51112 -23.42836,-46.51249 -23.42753,-46.51212 -23.42713,-46.51263 -23.42687,-46.51224 -23.42594,-46.5095 -23.42494,-46.51104 -23.42404,-46.51233 -23.42237,-46.51304 -23.41975,-46.51357 -23.41972,-46.51305 -23.41867,-46.51295 -23.41709,-46.5165 -23.41511,-46.51746 -23.41419,-46.5173 -23.41393,-46.50783 -23.41021,-46.50817 -23.40918,-46.50744 -23.40737,-46.50589 -23.40649,-46.50498 -23.40646,-46.50453 -23.40704,-46.5025 -23.40624,-46.50223 -23.40662,-46.50134 -23.40671,-46.50125 -23.40798,-46.4989 -23.40851,-46.49433 -23.40851,-46.49329 -23.40937,-46.49255 -23.41107,-46.49125 -23.4118,-46.49068 -23.41492,-46.48818 -23.41685,-46.49069 -23.4228)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'taboao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'TANQUE GRANDE', 'tanque-grande', 'sp-guarulhos-tanque-grande', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46247 -23.35761,-46.45799 -23.35656,-46.45437 -23.35705,-46.45399 -23.3576,-46.45231 -23.35828,-46.44796 -23.35765,-46.44529 -23.3587,-46.44482 -23.35821,-46.44476 -23.35892,-46.44498 -23.36023,-46.44769 -23.36292,-46.44794 -23.36378,-46.44869 -23.36423,-46.45038 -23.36441,-46.45118 -23.36543,-46.45152 -23.36629,-46.45148 -23.36897,-46.45224 -23.37115,-46.45372 -23.37176,-46.45592 -23.3742,-46.45809 -23.37493,-46.45903 -23.37485,-46.46098 -23.37698,-46.4604 -23.3777,-46.46278 -23.37873,-46.4643 -23.38038,-46.46708 -23.38127,-46.46859 -23.38121,-46.47022 -23.38301,-46.47127 -23.38102,-46.47296 -23.38044,-46.47495 -23.37847,-46.47512 -23.37669,-46.47425 -23.37708,-46.47366 -23.37544,-46.47506 -23.37503,-46.47488 -23.37437,-46.47248 -23.37221,-46.4702 -23.37209,-46.47058 -23.36929,-46.47221 -23.36964,-46.47346 -23.36923,-46.47443 -23.36949,-46.47693 -23.37185,-46.47602 -23.37255,-46.4768 -23.37334,-46.47844 -23.3742,-46.48015 -23.37408,-46.48241 -23.375,-46.48302 -23.3764,-46.48413 -23.37523,-46.48408 -23.37484,-46.48247 -23.3738,-46.48183 -23.37287,-46.48175 -23.37176,-46.48215 -23.36994,-46.48303 -23.36834,-46.48314 -23.36493,-46.47957 -23.36338,-46.47928 -23.36182,-46.47817 -23.36118,-46.4774 -23.36117,-46.47572 -23.36206,-46.47393 -23.36153,-46.47166 -23.35862,-46.46998 -23.3582,-46.46951 -23.35717,-46.46854 -23.35656,-46.46714 -23.3573,-46.46514 -23.35712,-46.46247 -23.35761)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'tanque-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Torres Tibagy', 'torres-tibagy', 'sp-guarulhos-torres-tibagy', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54125 -23.45695,-46.54092 -23.45786,-46.54224 -23.4585,-46.54541 -23.45871,-46.54564 -23.45909,-46.54822 -23.45948,-46.54793 -23.46078,-46.54974 -23.46195,-46.55092 -23.46198,-46.55186 -23.46043,-46.55304 -23.46036,-46.55599 -23.46106,-46.55718 -23.4606,-46.55705 -23.46012,-46.55758 -23.46008,-46.55723 -23.45956,-46.55763 -23.45834,-46.55811 -23.45829,-46.55769 -23.45764,-46.55915 -23.45572,-46.55703 -23.45481,-46.55582 -23.45381,-46.55477 -23.45299,-46.54987 -23.45108,-46.54864 -23.44914,-46.54765 -23.44896,-46.54792 -23.4498,-46.54767 -23.45032,-46.54327 -23.45389,-46.54286 -23.45487,-46.54264 -23.45466,-46.5419 -23.45528,-46.54125 -23.45695)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'torres-tibagy'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Tranquilidade', 'tranquilidade', 'sp-guarulhos-tranquilidade', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55418 -23.46313,-46.55447 -23.46298,-46.55442 -23.46087,-46.55304 -23.46036,-46.55186 -23.46043,-46.55092 -23.46198,-46.55037 -23.46211,-46.55174 -23.46435,-46.55119 -23.46454,-46.55214 -23.46793,-46.55292 -23.47188,-46.55509 -23.47349,-46.55599 -23.47208,-46.5565 -23.47192,-46.55418 -23.46313)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'tranquilidade'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Várzea do Palácio', 'varzea-do-palacio', 'sp-guarulhos-varzea-do-palacio', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51483 -23.47356,-46.51602 -23.47072,-46.49055 -23.46181,-46.49039 -23.46271,-46.48786 -23.46492,-46.4879 -23.46797,-46.48715 -23.47287,-46.48737 -23.47615,-46.48805 -23.47761,-46.49382 -23.476,-46.5111 -23.47879,-46.51417 -23.48033,-46.5153 -23.47489,-46.51522 -23.47393,-46.51483 -23.47356)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'varzea-do-palacio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Vila Augusta', 'vila-augusta', 'sp-guarulhos-vila-augusta', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5444 -23.48659,-46.54576 -23.48559,-46.54644 -23.48427,-46.54745 -23.48374,-46.54768 -23.48208,-46.54861 -23.48078,-46.54903 -23.47813,-46.54947 -23.47739,-46.54724 -23.47136,-46.54594 -23.47173,-46.54611 -23.47219,-46.54475 -23.47204,-46.54471 -23.4716,-46.54411 -23.47159,-46.54409 -23.47224,-46.54189 -23.47161,-46.54138 -23.47239,-46.54032 -23.47171,-46.54066 -23.47124,-46.5406 -23.47027,-46.53932 -23.47004,-46.53859 -23.47064,-46.53823 -23.47041,-46.53351 -23.47378,-46.53433 -23.47629,-46.53327 -23.47655,-46.53297 -23.47899,-46.53219 -23.48007,-46.5436 -23.48764,-46.5444 -23.48659)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'vila-augusta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Vila Barros', 'vila-barros', 'sp-guarulhos-vila-barros', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49835 -23.44933,-46.49905 -23.44969,-46.5022 -23.44926,-46.50385 -23.45031,-46.50363 -23.45164,-46.50289 -23.45263,-46.50579 -23.45311,-46.50983 -23.45291,-46.51387 -23.45115,-46.51443 -23.44977,-46.51452 -23.44821,-46.51269 -23.44644,-46.50825 -23.44642,-46.50761 -23.44354,-46.50776 -23.44021,-46.49571 -23.44279,-46.49521 -23.44532,-46.49398 -23.4483,-46.49835 -23.44933)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'vila-barros'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Vila Galvão', 'vila-galvao', 'sp-guarulhos-vila-galvao', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54928 -23.4504,-46.55017 -23.45124,-46.55477 -23.45299,-46.55703 -23.45481,-46.55915 -23.45572,-46.55769 -23.45764,-46.55894 -23.46019,-46.55988 -23.4611,-46.56715 -23.46346,-46.56794 -23.46303,-46.5684 -23.46327,-46.56928 -23.46072,-46.57045 -23.45888,-46.57068 -23.45691,-46.57029 -23.45595,-46.57028 -23.4536,-46.56855 -23.45172,-46.56832 -23.45029,-46.56863 -23.44943,-46.56805 -23.44793,-46.56698 -23.44661,-46.56657 -23.44208,-46.56613 -23.44189,-46.56557 -23.4435,-46.56433 -23.44335,-46.56415 -23.444,-46.56299 -23.44372,-46.56323 -23.44283,-46.55964 -23.44217,-46.55908 -23.44177,-46.5589 -23.44361,-46.55804 -23.44458,-46.55756 -23.44403,-46.55556 -23.4438,-46.55333 -23.44435,-46.55355 -23.44462,-46.55247 -23.44609,-46.54818 -23.44888,-46.54928 -23.4504)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'vila-galvao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Vila Rio', 'vila-rio', 'sp-guarulhos-vila-rio', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53413 -23.44627,-46.53471 -23.44727,-46.53582 -23.44699,-46.53658 -23.44609,-46.53692 -23.44622,-46.53871 -23.44322,-46.54027 -23.44224,-46.53988 -23.43987,-46.54046 -23.43838,-46.54262 -23.4363,-46.54294 -23.43656,-46.54456 -23.43384,-46.54304 -23.43319,-46.54591 -23.42995,-46.54446 -23.42837,-46.5452 -23.42796,-46.54433 -23.42775,-46.54419 -23.42619,-46.54044 -23.42576,-46.5418 -23.42303,-46.53491 -23.42052,-46.53358 -23.42386,-46.53409 -23.42502,-46.53407 -23.42609,-46.53389 -23.4259,-46.53267 -23.42873,-46.53191 -23.4312,-46.53002 -23.43265,-46.52828 -23.43169,-46.52759 -23.4322,-46.52829 -23.43329,-46.52695 -23.43354,-46.52527 -23.43468,-46.52386 -23.43648,-46.52301 -23.43948,-46.5264 -23.43957,-46.52571 -23.44076,-46.5263 -23.44215,-46.52586 -23.44273,-46.52571 -23.44505,-46.52497 -23.44572,-46.52545 -23.4474,-46.52526 -23.44799,-46.53007 -23.44884,-46.53027 -23.44848,-46.53185 -23.44838,-46.53319 -23.4464,-46.53413 -23.44627)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'vila-rio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Hortolândia (3519071) — 29 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'hortolandia', 'Hortolândia', '/maps/sp-hortolandia.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 1-1', 'rp-1-1', 'sp-hortolandia-rp-1-1', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.21287 -22.8725,-47.21984 -22.8697,-47.22004 -22.8677,-47.22208 -22.86305,-47.22231 -22.86214,-47.22183 -22.86179,-47.22137 -22.85989,-47.21456 -22.85958,-47.20191 -22.86902,-47.20401 -22.87121,-47.20825 -22.87429,-47.21287 -22.8725)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-1-1'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 2-2', 'rp-2-2', 'sp-hortolandia-rp-2-2', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.20576 -22.87526,-47.20825 -22.87429,-47.20401 -22.87121,-47.20191 -22.86902,-47.19452 -22.87519,-47.19244 -22.87749,-47.20159 -22.87684,-47.20576 -22.87526)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-2-2'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 2-3', 'rp-2-3', 'sp-hortolandia-rp-2-3', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.21676 -22.87625,-47.21791 -22.8743,-47.21902 -22.87387,-47.22002 -22.87052,-47.21984 -22.8697,-47.20396 -22.87597,-47.20483 -22.88101,-47.20539 -22.88088,-47.20742 -22.87842,-47.21508 -22.88011,-47.21515 -22.87939,-47.21659 -22.87733,-47.21676 -22.87625)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-2-3'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 2-4', 'rp-2-4', 'sp-hortolandia-rp-2-4', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.22518 -22.86774,-47.22467 -22.86515,-47.22231 -22.86214,-47.22167 -22.86445,-47.22001 -22.86782,-47.21964 -22.87245,-47.21902 -22.87387,-47.21791 -22.8743,-47.21749 -22.87511,-47.21799 -22.87688,-47.2214 -22.87954,-47.22232 -22.88101,-47.22233 -22.882,-47.22507 -22.88491,-47.22462 -22.88528,-47.22314 -22.89008,-47.22722 -22.88924,-47.22749 -22.89177,-47.21412 -22.89645,-47.21363 -22.89723,-47.21433 -22.89718,-47.21428 -22.89868,-47.2105 -22.89988,-47.20441 -22.9035,-47.20674 -22.90484,-47.207 -22.90261,-47.21118 -22.90399,-47.21234 -22.90235,-47.21629 -22.90188,-47.21613 -22.90394,-47.22213 -22.90462,-47.22165 -22.90492,-47.22226 -22.90495,-47.22584 -22.90289,-47.22738 -22.89888,-47.22758 -22.89688,-47.23004 -22.89701,-47.23101 -22.88553,-47.24021 -22.88419,-47.24004 -22.88204,-47.23379 -22.88324,-47.23094 -22.8849,-47.23049 -22.87992,-47.22518 -22.86774)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-2-4'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 2-5', 'rp-2-5', 'sp-hortolandia-rp-2-5', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.22857 -22.87506,-47.23049 -22.87992,-47.23094 -22.8849,-47.23379 -22.88324,-47.24235 -22.88163,-47.24629 -22.88033,-47.24941 -22.87826,-47.25178 -22.8761,-47.25116 -22.87581,-47.24983 -22.87657,-47.2419 -22.87665,-47.24151 -22.87417,-47.24013 -22.87358,-47.24068 -22.87208,-47.23997 -22.87193,-47.24004 -22.87089,-47.23903 -22.86845,-47.23943 -22.86789,-47.23927 -22.86631,-47.23667 -22.86207,-47.23564 -22.86049,-47.23557 -22.85749,-47.23817 -22.85553,-47.24368 -22.85427,-47.24138 -22.85292,-47.24099 -22.85214,-47.23752 -22.85269,-47.23516 -22.85405,-47.22762 -22.85687,-47.2261 -22.85482,-47.22493 -22.85547,-47.22652 -22.85759,-47.22389 -22.85988,-47.22143 -22.86051,-47.22187 -22.86186,-47.22285 -22.86257,-47.22467 -22.86515,-47.22518 -22.86774,-47.22857 -22.87506)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-2-5'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 2-6', 'rp-2-6', 'sp-hortolandia-rp-2-6', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.21801 -22.89506,-47.22749 -22.89177,-47.22722 -22.88924,-47.22314 -22.89008,-47.22462 -22.88528,-47.22513 -22.88497,-47.22233 -22.882,-47.22232 -22.88101,-47.2214 -22.87954,-47.21799 -22.87688,-47.21749 -22.87511,-47.21609 -22.87842,-47.21515 -22.87939,-47.21471 -22.8815,-47.21404 -22.88346,-47.21276 -22.88446,-47.21326 -22.88482,-47.21328 -22.88587,-47.21291 -22.88611,-47.21341 -22.88682,-47.21393 -22.88992,-47.21472 -22.89086,-47.21349 -22.89138,-47.21318 -22.89382,-47.21338 -22.89669,-47.21801 -22.89506)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-2-6'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 2-7', 'rp-2-7', 'sp-hortolandia-rp-2-7', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.20379 -22.88979,-47.20248 -22.88943,-47.19809 -22.89181,-47.19709 -22.89313,-47.1959 -22.89362,-47.19548 -22.895,-47.19467 -22.8953,-47.19227 -22.8978,-47.20441 -22.9035,-47.2105 -22.89988,-47.21428 -22.89868,-47.21433 -22.89718,-47.21365 -22.8974,-47.21382 -22.89695,-47.21338 -22.89669,-47.21318 -22.89382,-47.21349 -22.89138,-47.21466 -22.89083,-47.21393 -22.88992,-47.21341 -22.88682,-47.21291 -22.88611,-47.21328 -22.88587,-47.21326 -22.88482,-47.21276 -22.88446,-47.21249 -22.88498,-47.21278 -22.88533,-47.21195 -22.88622,-47.20379 -22.88979)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-2-7'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 2-8', 'rp-2-8', 'sp-hortolandia-rp-2-8', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.20089 -22.8814,-47.20415 -22.88715,-47.20574 -22.8867,-47.2068 -22.88857,-47.21195 -22.88622,-47.21278 -22.88533,-47.21249 -22.88498,-47.21276 -22.88446,-47.21421 -22.88319,-47.21508 -22.88011,-47.20742 -22.87842,-47.20539 -22.88088,-47.20483 -22.88101,-47.20396 -22.87597,-47.20171 -22.87682,-47.19866 -22.87707,-47.20089 -22.8814)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-2-8'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 2-9', 'rp-2-9', 'sp-hortolandia-rp-2-9', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.19801 -22.89225,-47.19809 -22.89181,-47.20248 -22.88943,-47.20379 -22.88979,-47.2068 -22.88857,-47.20574 -22.8867,-47.20415 -22.88715,-47.20151 -22.88251,-47.19862 -22.87698,-47.19244 -22.87749,-47.18892 -22.88122,-47.18306 -22.88595,-47.18345 -22.88935,-47.18299 -22.89437,-47.19227 -22.8978,-47.19317 -22.89661,-47.19556 -22.89492,-47.1959 -22.89362,-47.19801 -22.89225)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-2-9'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 3-10', 'rp-3-10', 'sp-hortolandia-rp-3-10', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.23938 -22.90791,-47.24277 -22.90827,-47.24677 -22.90948,-47.24721 -22.90769,-47.2485 -22.90567,-47.24842 -22.90467,-47.25499 -22.89848,-47.25766 -22.8988,-47.26048 -22.89567,-47.25716 -22.89252,-47.25329 -22.89678,-47.25228 -22.89596,-47.25062 -22.89826,-47.24178 -22.89068,-47.24071 -22.88829,-47.23997 -22.88712,-47.23981 -22.88541,-47.23952 -22.88524,-47.23975 -22.88426,-47.23101 -22.88553,-47.23004 -22.89701,-47.22758 -22.89688,-47.22738 -22.89888,-47.22584 -22.90289,-47.22226 -22.90495,-47.2239 -22.90575,-47.22906 -22.90572,-47.23145 -22.90768,-47.23306 -22.91001,-47.23366 -22.91033,-47.23511 -22.90821,-47.23938 -22.90791)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-3-10'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 3-11', 'rp-3-11', 'sp-hortolandia-rp-3-11', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.24553 -22.89175,-47.24392 -22.89269,-47.24504 -22.89338,-47.25062 -22.89826,-47.25228 -22.89596,-47.24652 -22.89121,-47.24553 -22.89175)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-3-11'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 3-12', 'rp-3-12', 'sp-hortolandia-rp-3-12', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.25727 -22.8775,-47.25569 -22.87699,-47.25546 -22.87758,-47.25448 -22.87732,-47.25464 -22.88019,-47.25402 -22.88029,-47.25378 -22.87981,-47.25291 -22.87997,-47.2527 -22.87939,-47.2479 -22.8796,-47.24807 -22.88109,-47.25338 -22.88041,-47.25365 -22.8815,-47.25561 -22.88134,-47.25581 -22.88171,-47.25914 -22.88164,-47.26079 -22.8781,-47.25727 -22.8775)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-3-12'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 3-13', 'rp-3-13', 'sp-hortolandia-rp-3-13', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.20441 -22.9035,-47.19881 -22.90067,-47.1934 -22.90925,-47.19125 -22.91079,-47.19262 -22.91058,-47.19629 -22.91149,-47.2035 -22.91178,-47.20962 -22.9131,-47.21566 -22.91327,-47.21759 -22.91259,-47.21996 -22.91025,-47.22158 -22.90809,-47.22247 -22.90613,-47.2239 -22.90575,-47.22226 -22.90495,-47.21535 -22.9088,-47.21404 -22.90903,-47.20441 -22.9035)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-3-13'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 3-14', 'rp-3-14', 'sp-hortolandia-rp-3-14', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.21129 -22.90378,-47.207 -22.90261,-47.20666 -22.9044,-47.20674 -22.90484,-47.21347 -22.90885,-47.21472 -22.90901,-47.21649 -22.90817,-47.22226 -22.90495,-47.22165 -22.90492,-47.22213 -22.90462,-47.21613 -22.90394,-47.21629 -22.90188,-47.21234 -22.90235,-47.21129 -22.90378)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-3-14'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 4-15', 'rp-4-15', 'sp-hortolandia-rp-4-15', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.1943 -22.9078,-47.19881 -22.90067,-47.18843 -22.89632,-47.18741 -22.89762,-47.18261 -22.90838,-47.18113 -22.91221,-47.18708 -22.91085,-47.19125 -22.91079,-47.19323 -22.90945,-47.1943 -22.9078)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-4-15'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 4-16', 'rp-4-16', 'sp-hortolandia-rp-4-16', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.16645 -22.90234,-47.1669 -22.90367,-47.17156 -22.90616,-47.1726 -22.90766,-47.17433 -22.90827,-47.17822 -22.91151,-47.17982 -22.91225,-47.18113 -22.91221,-47.18741 -22.89762,-47.18843 -22.89632,-47.17839 -22.89274,-47.17366 -22.8922,-47.1693 -22.89169,-47.16704 -22.89092,-47.16056 -22.88674,-47.15713 -22.88549,-47.15738 -22.8882,-47.15809 -22.889,-47.16041 -22.88999,-47.16179 -22.89372,-47.16185 -22.89516,-47.16497 -22.89841,-47.16563 -22.89947,-47.16645 -22.90234)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-4-16'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 5-17', 'rp-5-17', 'sp-hortolandia-rp-5-17', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.17879 -22.89287,-47.18299 -22.89437,-47.18345 -22.88935,-47.18306 -22.88595,-47.17812 -22.88967,-47.17463 -22.89121,-47.17137 -22.89155,-47.16888 -22.89119,-47.16634 -22.89023,-47.16621 -22.89053,-47.1693 -22.89169,-47.17879 -22.89287)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-5-17'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 5-18', 'rp-5-18', 'sp-hortolandia-rp-5-18', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.16985 -22.87747,-47.16777 -22.87682,-47.16611 -22.87711,-47.16002 -22.88437,-47.15773 -22.88341,-47.15713 -22.88549,-47.16056 -22.88674,-47.16621 -22.89053,-47.16634 -22.89023,-47.16814 -22.89098,-47.17202 -22.89156,-47.17619 -22.89073,-47.18076 -22.88771,-47.18 -22.88702,-47.18145 -22.88535,-47.18101 -22.88489,-47.17922 -22.88542,-47.17776 -22.88031,-47.17581 -22.88137,-47.17385 -22.87634,-47.16985 -22.87747)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-5-18'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 5-19', 'rp-5-19', 'sp-hortolandia-rp-5-19', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.17848 -22.88287,-47.17922 -22.88542,-47.18101 -22.88489,-47.18145 -22.88535,-47.18 -22.88702,-47.18076 -22.88771,-47.18892 -22.88122,-47.1959 -22.87378,-47.19444 -22.87462,-47.19045 -22.87397,-47.19034 -22.87345,-47.18896 -22.87298,-47.18585 -22.87068,-47.18327 -22.87023,-47.18184 -22.87025,-47.17875 -22.86953,-47.17669 -22.86957,-47.17696 -22.87107,-47.1741 -22.87194,-47.17315 -22.87277,-47.17309 -22.87433,-47.17581 -22.88137,-47.17776 -22.88031,-47.17848 -22.88287)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-5-19'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 5-20', 'rp-5-20', 'sp-hortolandia-rp-5-20', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.17306 -22.87417,-47.17315 -22.87277,-47.17353 -22.87231,-47.17696 -22.87107,-47.17434 -22.85785,-47.16769 -22.85803,-47.16577 -22.86765,-47.16518 -22.86781,-47.16476 -22.86853,-47.16399 -22.86816,-47.16086 -22.86883,-47.1594 -22.86955,-47.15882 -22.87048,-47.15626 -22.87112,-47.15572 -22.87232,-47.15767 -22.87587,-47.16004 -22.87832,-47.15755 -22.88202,-47.15745 -22.88285,-47.15786 -22.88347,-47.16002 -22.88437,-47.16622 -22.87705,-47.16777 -22.87682,-47.17041 -22.87744,-47.17385 -22.87634,-47.17306 -22.87417)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-5-20'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 5-21', 'rp-5-21', 'sp-hortolandia-rp-5-21', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.17906 -22.86022,-47.18032 -22.86007,-47.17847 -22.85793,-47.17434 -22.85785,-47.17481 -22.86049,-47.17636 -22.86913,-47.17816 -22.86888,-47.17767 -22.86604,-47.17898 -22.86178,-47.17906 -22.86022)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-5-21'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 5-22', 'rp-5-22', 'sp-hortolandia-rp-5-22', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.16411 -22.86822,-47.16476 -22.86853,-47.16518 -22.86781,-47.16577 -22.86765,-47.16769 -22.85803,-47.15965 -22.85927,-47.15803 -22.86034,-47.15754 -22.86143,-47.15572 -22.87232,-47.15626 -22.87112,-47.15882 -22.87048,-47.1594 -22.86955,-47.16034 -22.86902,-47.16411 -22.86822)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-5-22'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 5-23', 'rp-5-23', 'sp-hortolandia-rp-5-23', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.19011 -22.87338,-47.19045 -22.87397,-47.19336 -22.87459,-47.1933 -22.87129,-47.19205 -22.86853,-47.19009 -22.86632,-47.19397 -22.86419,-47.19479 -22.86588,-47.20076 -22.86249,-47.19293 -22.85444,-47.18859 -22.85872,-47.17906 -22.86022,-47.17898 -22.86178,-47.17767 -22.86604,-47.17816 -22.86888,-47.17727 -22.86902,-47.17636 -22.86913,-47.17648 -22.86968,-47.17875 -22.86953,-47.18585 -22.87068,-47.18896 -22.87298,-47.19011 -22.87338)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-5-23'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 6-24', 'rp-6-24', 'sp-hortolandia-rp-6-24', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.19568 -22.87367,-47.21177 -22.86185,-47.20986 -22.86279,-47.20912 -22.86265,-47.20805 -22.86412,-47.20588 -22.86504,-47.20461 -22.86618,-47.20374 -22.86646,-47.20076 -22.86249,-47.19479 -22.86588,-47.19397 -22.86419,-47.19009 -22.86632,-47.19205 -22.86853,-47.1933 -22.87129,-47.19336 -22.87459,-47.19467 -22.87456,-47.19568 -22.87367)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-6-24'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 6-25', 'rp-6-25', 'sp-hortolandia-rp-6-25', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.19975 -22.86137,-47.20253 -22.86446,-47.2021 -22.86462,-47.20374 -22.86646,-47.20472 -22.86611,-47.20566 -22.8651,-47.20805 -22.86412,-47.20912 -22.86265,-47.20986 -22.86279,-47.21232 -22.86135,-47.21075 -22.86023,-47.21021 -22.85933,-47.20845 -22.85822,-47.20798 -22.85704,-47.20839 -22.85366,-47.20786 -22.85181,-47.20722 -22.85095,-47.20723 -22.84856,-47.20232 -22.8494,-47.20316 -22.8472,-47.20383 -22.84683,-47.20305 -22.84557,-47.19227 -22.85218,-47.19284 -22.85434,-47.19975 -22.86137)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-6-25'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 6-26', 'rp-6-26', 'sp-hortolandia-rp-6-26', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.21299 -22.86082,-47.21471 -22.85954,-47.2212 -22.85986,-47.22143 -22.86051,-47.22209 -22.86056,-47.2237 -22.85998,-47.22652 -22.85759,-47.22493 -22.85547,-47.22966 -22.85287,-47.22916 -22.85187,-47.22317 -22.85496,-47.22246 -22.85366,-47.22064 -22.85433,-47.22011 -22.85357,-47.21949 -22.85395,-47.21727 -22.85084,-47.21632 -22.85012,-47.20844 -22.84671,-47.20702 -22.84226,-47.20533 -22.84265,-47.20506 -22.84113,-47.20421 -22.84113,-47.20325 -22.84243,-47.20313 -22.84376,-47.20368 -22.84514,-47.20305 -22.84557,-47.20383 -22.84683,-47.20316 -22.8472,-47.20232 -22.8494,-47.20723 -22.84856,-47.20722 -22.85095,-47.20786 -22.85181,-47.20839 -22.85366,-47.20795 -22.85641,-47.20845 -22.85822,-47.21056 -22.85957,-47.21032 -22.85974,-47.21166 -22.86107,-47.21232 -22.86135,-47.21299 -22.86082)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-6-26'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 6-27', 'rp-6-27', 'sp-hortolandia-rp-6-27', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.22869 -22.85627,-47.23516 -22.85405,-47.23752 -22.85269,-47.24099 -22.85214,-47.24122 -22.85032,-47.24055 -22.84856,-47.24095 -22.84801,-47.24065 -22.84711,-47.24004 -22.84684,-47.24001 -22.84656,-47.23833 -22.84736,-47.23666 -22.84236,-47.23186 -22.84396,-47.23185 -22.8432,-47.2288 -22.84317,-47.22874 -22.84358,-47.21473 -22.84338,-47.21337 -22.84665,-47.21323 -22.84814,-47.21257 -22.84852,-47.21714 -22.85071,-47.21949 -22.85395,-47.22011 -22.85357,-47.22064 -22.85433,-47.22246 -22.85366,-47.22317 -22.85496,-47.22916 -22.85187,-47.22966 -22.85287,-47.2261 -22.85482,-47.22762 -22.85687,-47.22869 -22.85627)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-6-27'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 6-28', 'rp-6-28', 'sp-hortolandia-rp-6-28', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.21537 -22.84192,-47.21473 -22.84338,-47.22874 -22.84358,-47.2288 -22.84317,-47.23185 -22.8432,-47.23186 -22.84396,-47.23666 -22.84236,-47.23833 -22.84736,-47.24001 -22.84656,-47.24036 -22.84638,-47.23874 -22.84159,-47.23671 -22.84002,-47.21814 -22.83986,-47.21613 -22.84019,-47.21537 -22.84192)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-6-28'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Hortolândia', 'hortolandia', 'RP 6-29', 'rp-6-29', 'sp-hortolandia-rp-6-29', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'hortolandia', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.21613 -22.84019,-47.21814 -22.83986,-47.23525 -22.83995,-47.23494 -22.82806,-47.23356 -22.82604,-47.23083 -22.82559,-47.23011 -22.82591,-47.23019 -22.82627,-47.22923 -22.82692,-47.2282 -22.82716,-47.22386 -22.83217,-47.22173 -22.83369,-47.21963 -22.83735,-47.2155 -22.83867,-47.21397 -22.84005,-47.21355 -22.84146,-47.21337 -22.84665,-47.21613 -22.84019)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'hortolandia' AND n.slug = 'rp-6-29'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Ilhabela (3520400) — 47 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'ilhabela', 'Ilhabela', '/maps/sp-ilhabela.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Água Branca', 'agua-branca', 'sp-ilhabela-agua-branca', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.35367 -23.82111,-45.35296 -23.82256,-45.35369 -23.82415,-45.35429 -23.82356,-45.35445 -23.82455,-45.35596 -23.82661,-45.35803 -23.82726,-45.35814 -23.82769,-45.35659 -23.82929,-45.35206 -23.83245,-45.35418 -23.83378,-45.35787 -23.83459,-45.35761 -23.83722,-45.35801 -23.8377,-45.36033 -23.83669,-45.36099 -23.83773,-45.36208 -23.83835,-45.36258 -23.83998,-45.36359 -23.84037,-45.364 -23.83816,-45.36503 -23.83769,-45.36928 -23.84053,-45.36734 -23.83658,-45.36835 -23.83507,-45.36745 -23.83305,-45.36712 -23.83251,-45.36627 -23.83244,-45.36554 -23.83155,-45.36474 -23.83148,-45.36327 -23.8293,-45.36346 -23.82772,-45.36253 -23.82717,-45.36222 -23.82766,-45.36158 -23.82691,-45.36184 -23.82652,-45.36297 -23.8266,-45.36427 -23.82454,-45.3643 -23.82393,-45.36357 -23.82364,-45.36315 -23.82261,-45.3642 -23.81994,-45.36403 -23.81941,-45.36216 -23.81911,-45.35833 -23.81984,-45.35719 -23.81958,-45.35692 -23.81889,-45.35637 -23.81874,-45.35511 -23.82023,-45.35367 -23.82111)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'agua-branca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Armação', 'armacao', 'sp-ilhabela-armacao', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.3469 -23.74012,-45.34736 -23.73968,-45.34422 -23.73769,-45.34341 -23.73671,-45.34233 -23.73337,-45.3421 -23.73248,-45.33653 -23.73428,-45.33704 -23.73504,-45.3375 -23.739,-45.33743 -23.73949,-45.33625 -23.73986,-45.33594 -23.74039,-45.33724 -23.74148,-45.33883 -23.74537,-45.34184 -23.74487,-45.34287 -23.74282,-45.34514 -23.74232,-45.34602 -23.74134,-45.34694 -23.74112,-45.3469 -23.74012)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'armacao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Barra Velha', 'barra-velha', 'sp-ilhabela-barra-velha', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.36568 -23.82144,-45.36353 -23.82121,-45.36317 -23.82276,-45.36357 -23.82364,-45.3643 -23.82393,-45.36427 -23.82454,-45.36297 -23.8266,-45.36184 -23.82652,-45.36158 -23.82691,-45.36222 -23.82766,-45.36253 -23.82717,-45.36346 -23.82772,-45.36327 -23.8293,-45.36381 -23.83049,-45.36504 -23.8316,-45.36687 -23.83125,-45.36708 -23.8305,-45.37385 -23.82472,-45.3755 -23.82652,-45.37999 -23.82871,-45.38131 -23.83053,-45.38254 -23.83148,-45.38405 -23.83189,-45.38501 -23.83171,-45.38619 -23.8306,-45.38577 -23.82961,-45.38645 -23.82816,-45.38444 -23.82582,-45.3827 -23.82389,-45.38066 -23.82256,-45.37919 -23.82069,-45.37634 -23.81836,-45.37581 -23.81988,-45.37456 -23.81981,-45.37327 -23.81913,-45.37153 -23.81989,-45.37027 -23.81987,-45.36908 -23.81932,-45.36568 -23.82144)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'barra-velha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Barreiros', 'barreiros', 'sp-ilhabela-barreiros', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.33953 -23.76091,-45.33981 -23.7618,-45.34124 -23.76238,-45.34297 -23.76406,-45.34511 -23.76745,-45.34647 -23.76692,-45.34766 -23.76712,-45.34949 -23.76753,-45.35247 -23.7689,-45.35213 -23.76801,-45.34955 -23.76618,-45.34888 -23.76505,-45.34952 -23.76208,-45.35046 -23.76085,-45.34693 -23.76138,-45.34557 -23.7593,-45.33953 -23.76091)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'barreiros'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Bonete', 'bonete', 'sp-ilhabela-bonete', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.34311 -23.91983,-45.3475 -23.91608,-45.34953 -23.91854,-45.35138 -23.91934,-45.35195 -23.92252,-45.35428 -23.92427,-45.35729 -23.9278,-45.35947 -23.92842,-45.36112 -23.9283,-45.36429 -23.93045,-45.36467 -23.93046,-45.36486 -23.92981,-45.36554 -23.9301,-45.36583 -23.92986,-45.36649 -23.9303,-45.36821 -23.93036,-45.37002 -23.93141,-45.37107 -23.93089,-45.37408 -23.93129,-45.37661 -23.93055,-45.37874 -23.9309,-45.38102 -23.92995,-45.38332 -23.93056,-45.38442 -23.93135,-45.38683 -23.93155,-45.38851 -23.9323,-45.39054 -23.93181,-45.39398 -23.93305,-45.39815 -23.9326,-45.39924 -23.93333,-45.39992 -23.9331,-45.40191 -23.93376,-45.40285 -23.93449,-45.40457 -23.93473,-45.40604 -23.93599,-45.40671 -23.93718,-45.40838 -23.93654,-45.40919 -23.93513,-45.40914 -23.93378,-45.40852 -23.93228,-45.40706 -23.93334,-45.40546 -23.93288,-45.40453 -23.93196,-45.40105 -23.93163,-45.39836 -23.9304,-45.39584 -23.93079,-45.39521 -23.92999,-45.39343 -23.92908,-45.39329 -23.92857,-45.38936 -23.9299,-45.38421 -23.92917,-45.38242 -23.92805,-45.38116 -23.92772,-45.37954 -23.92598,-45.37897 -23.92341,-45.37843 -23.92321,-45.3778 -23.92479,-45.37786 -23.92668,-45.37325 -23.92879,-45.3678 -23.92806,-45.36577 -23.92832,-45.36394 -23.92801,-45.3624 -23.92707,-45.35857 -23.92593,-45.35723 -23.92502,-45.35526 -23.9222,-45.35367 -23.92084,-45.35355 -23.9203,-45.35422 -23.91928,-45.35391 -23.91842,-45.35072 -23.91689,-45.34691 -23.91181,-45.3424 -23.90905,-45.33957 -23.90505,-45.33878 -23.90619,-45.33873 -23.91024,-45.33679 -23.91121,-45.33716 -23.91507,-45.33959 -23.91746,-45.33947 -23.918,-45.33716 -23.91743,-45.33699 -23.91668,-45.3365 -23.91638,-45.33486 -23.91676,-45.33461 -23.91634,-45.33503 -23.91493,-45.33424 -23.91386,-45.33354 -23.91361,-45.33299 -23.91651,-45.334 -23.91806,-45.33799 -23.91974,-45.33932 -23.92082,-45.3397 -23.92199,-45.33906 -23.92415,-45.34041 -23.9254,-45.34008 -23.92453,-45.34123 -23.92503,-45.34183 -23.92385,-45.34345 -23.92417,-45.34358 -23.92334,-45.3445 -23.92371,-45.34512 -23.92351,-45.3447 -23.92242,-45.34296 -23.92019,-45.34311 -23.91983)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'bonete'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Borrifos', 'borrifos', 'sp-ilhabela-borrifos', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.44828 -23.92749,-45.44881 -23.92692,-45.45055 -23.92675,-45.45035 -23.9257,-45.45072 -23.92496,-45.45138 -23.92464,-45.4508 -23.92391,-45.45141 -23.92245,-45.45422 -23.92041,-45.45506 -23.9205,-45.45574 -23.92006,-45.45644 -23.9192,-45.4558 -23.91841,-45.456 -23.91749,-45.45964 -23.9158,-45.46035 -23.91385,-45.45878 -23.91359,-45.45719 -23.91239,-45.45491 -23.9114,-45.45524 -23.91193,-45.45487 -23.91286,-45.45421 -23.91389,-45.45239 -23.91513,-45.45215 -23.91694,-45.45094 -23.91737,-45.45086 -23.91832,-45.44961 -23.92016,-45.44859 -23.92069,-45.44799 -23.92194,-45.44627 -23.92328,-45.44516 -23.92534,-45.44253 -23.92622,-45.44044 -23.92637,-45.44035 -23.92744,-45.44088 -23.92873,-45.44052 -23.92983,-45.43686 -23.93212,-45.43429 -23.93275,-45.43353 -23.93359,-45.43148 -23.93471,-45.42441 -23.93685,-45.42204 -23.93678,-45.42008 -23.93777,-45.41689 -23.93762,-45.41534 -23.93708,-45.41323 -23.93701,-45.41237 -23.9365,-45.41045 -23.9351,-45.40888 -23.93279,-45.40902 -23.93567,-45.40838 -23.93654,-45.40671 -23.93718,-45.40694 -23.93784,-45.40787 -23.9385,-45.41073 -23.9384,-45.41284 -23.93897,-45.41347 -23.93825,-45.41412 -23.93836,-45.41384 -23.938,-45.41585 -23.93892,-45.41734 -23.93867,-45.41908 -23.93912,-45.42202 -23.9391,-45.42181 -23.93884,-45.4227 -23.93843,-45.42674 -23.93941,-45.42729 -23.94068,-45.42806 -23.94118,-45.42774 -23.93993,-45.42804 -23.93931,-45.4322 -23.9391,-45.43271 -23.93844,-45.43394 -23.93796,-45.43403 -23.93701,-45.43476 -23.93645,-45.43663 -23.93629,-45.43706 -23.93699,-45.43858 -23.93679,-45.44038 -23.93579,-45.44099 -23.93495,-45.44278 -23.93506,-45.44423 -23.93421,-45.44513 -23.93172,-45.44651 -23.93098,-45.44677 -23.93031,-45.44641 -23.92978,-45.44739 -23.92798,-45.44828 -23.92749)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'borrifos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Camarão', 'camarao', 'sp-ilhabela-camarao', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.37648 -23.82799,-45.3752 -23.82938,-45.37527 -23.82981,-45.37621 -23.82955,-45.37657 -23.8305,-45.37697 -23.83045,-45.37665 -23.83165,-45.37799 -23.83189,-45.37828 -23.83308,-45.37763 -23.83381,-45.37757 -23.83448,-45.37811 -23.8352,-45.37621 -23.83643,-45.37548 -23.83634,-45.37599 -23.83687,-45.37544 -23.83786,-45.37549 -23.83928,-45.37746 -23.84146,-45.37795 -23.84134,-45.37894 -23.83956,-45.37974 -23.83914,-45.38077 -23.83968,-45.38222 -23.83965,-45.38242 -23.841,-45.38301 -23.84093,-45.38437 -23.84098,-45.38467 -23.84218,-45.38436 -23.84319,-45.38596 -23.84377,-45.38657 -23.84141,-45.38395 -23.83988,-45.38404 -23.83839,-45.38495 -23.83769,-45.38417 -23.83677,-45.38567 -23.83626,-45.3864 -23.83761,-45.38749 -23.83753,-45.38698 -23.83554,-45.38819 -23.83521,-45.38602 -23.83405,-45.38501 -23.83171,-45.38405 -23.83189,-45.38254 -23.83148,-45.38131 -23.83053,-45.37999 -23.82871,-45.3755 -23.82652,-45.37385 -23.82472,-45.37298 -23.82549,-45.3739 -23.82645,-45.37514 -23.82687,-45.37541 -23.82763,-45.37648 -23.82799)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'camarao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Castelhanos', 'castelhanos', 'sp-ilhabela-castelhanos', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.29163 -23.85957,-45.29494 -23.86097,-45.29525 -23.86016,-45.29431 -23.85889,-45.29332 -23.85834,-45.29308 -23.85756,-45.29493 -23.85686,-45.29589 -23.85575,-45.29643 -23.85432,-45.29638 -23.85327,-45.29936 -23.85136,-45.29921 -23.85032,-45.29679 -23.85126,-45.29586 -23.85069,-45.29389 -23.85033,-45.29387 -23.84987,-45.29466 -23.84948,-45.29468 -23.84888,-45.2938 -23.8473,-45.29627 -23.84616,-45.2961 -23.84498,-45.2949 -23.84427,-45.29429 -23.84341,-45.29114 -23.84294,-45.29017 -23.84345,-45.28977 -23.84607,-45.28923 -23.84677,-45.28812 -23.84659,-45.28626 -23.84694,-45.28589 -23.84658,-45.28607 -23.84622,-45.28774 -23.84506,-45.28719 -23.84284,-45.28787 -23.84184,-45.28778 -23.84091,-45.28752 -23.84142,-45.28592 -23.84238,-45.28573 -23.84345,-45.28404 -23.84495,-45.28075 -23.84581,-45.28094 -23.84733,-45.28147 -23.84795,-45.28117 -23.84886,-45.28168 -23.84973,-45.28293 -23.84977,-45.28345 -23.84873,-45.28451 -23.84886,-45.28584 -23.8501,-45.28755 -23.85293,-45.28893 -23.85802,-45.28792 -23.86061,-45.28814 -23.8618,-45.28784 -23.86238,-45.28856 -23.86289,-45.28968 -23.8626,-45.29163 -23.85957)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'castelhanos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Cocaia', 'cocaia', 'sp-ilhabela-cocaia', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.35902 -23.8126,-45.35334 -23.80771,-45.3512 -23.8064,-45.34984 -23.80473,-45.34822 -23.80407,-45.34568 -23.80492,-45.34238 -23.80686,-45.34331 -23.8074,-45.34561 -23.80707,-45.34661 -23.80733,-45.35067 -23.80963,-45.35223 -23.80943,-45.35346 -23.80982,-45.3537 -23.81049,-45.35418 -23.81207,-45.35396 -23.81291,-45.35455 -23.81301,-45.35542 -23.8151,-45.3561 -23.81512,-45.3574 -23.81699,-45.35887 -23.81778,-45.35836 -23.81858,-45.35863 -23.81986,-45.36446 -23.81879,-45.36448 -23.81817,-45.36001 -23.81397,-45.35902 -23.8126)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'cocaia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Costa Bela', 'costa-bela', 'sp-ilhabela-costa-bela', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.35653 -23.81872,-45.35719 -23.81958,-45.35863 -23.81986,-45.35836 -23.81858,-45.35887 -23.81778,-45.3574 -23.81699,-45.3561 -23.81512,-45.35542 -23.8151,-45.35455 -23.81301,-45.35396 -23.81291,-45.35418 -23.81207,-45.35355 -23.80987,-45.35223 -23.80943,-45.35067 -23.80963,-45.34561 -23.80707,-45.34331 -23.8074,-45.34238 -23.80686,-45.34219 -23.80788,-45.34359 -23.80847,-45.34461 -23.80953,-45.34532 -23.81103,-45.34513 -23.812,-45.34631 -23.81292,-45.34688 -23.81408,-45.3466 -23.81502,-45.34737 -23.82023,-45.34711 -23.82174,-45.3462 -23.82267,-45.34655 -23.82321,-45.3476 -23.8237,-45.35247 -23.82428,-45.35309 -23.82311,-45.35321 -23.82172,-45.35381 -23.82086,-45.35511 -23.82023,-45.35653 -23.81872)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'costa-bela'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Curral', 'curral', 'sp-ilhabela-curral', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.428 -23.86336,-45.42691 -23.86403,-45.42576 -23.86583,-45.4254 -23.86785,-45.42416 -23.87042,-45.42112 -23.87245,-45.42063 -23.8734,-45.42185 -23.87377,-45.42367 -23.87369,-45.42473 -23.87435,-45.42742 -23.87374,-45.4329 -23.86853,-45.43134 -23.86463,-45.43188 -23.86258,-45.428 -23.86336)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'curral'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Engenheiro D''Água', 'engenheiro-d-agua', 'sp-ilhabela-engenheiro-d-agua', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.34701 -23.79154,-45.34697 -23.79228,-45.34784 -23.7931,-45.34909 -23.79384,-45.34979 -23.79382,-45.35005 -23.7943,-45.34902 -23.79551,-45.34959 -23.79701,-45.35114 -23.79797,-45.3524 -23.79803,-45.36504 -23.79415,-45.36372 -23.79047,-45.36359 -23.78972,-45.36195 -23.7906,-45.36026 -23.79057,-45.35938 -23.78977,-45.35956 -23.78935,-45.35766 -23.7887,-45.34701 -23.79154)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'engenheiro-d-agua'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Enxovas', 'enxovas', 'sp-ilhabela-enxovas', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.30286 -23.91559,-45.30316 -23.91497,-45.3018 -23.91365,-45.30168 -23.91285,-45.30208 -23.91254,-45.30212 -23.91167,-45.3032 -23.91122,-45.30338 -23.91065,-45.30413 -23.91086,-45.30272 -23.90997,-45.30296 -23.90889,-45.30421 -23.90796,-45.30625 -23.90871,-45.30706 -23.90954,-45.3074 -23.9108,-45.30909 -23.91218,-45.30972 -23.91237,-45.31128 -23.91165,-45.31217 -23.91215,-45.3136 -23.91394,-45.31505 -23.91429,-45.31717 -23.91546,-45.31897 -23.91509,-45.32053 -23.91651,-45.32114 -23.91615,-45.32137 -23.91437,-45.32238 -23.91422,-45.32264 -23.91332,-45.32423 -23.91238,-45.32588 -23.91195,-45.32721 -23.91325,-45.32857 -23.91541,-45.33246 -23.91605,-45.33299 -23.91651,-45.3334 -23.91368,-45.33179 -23.91406,-45.32967 -23.91374,-45.32919 -23.91216,-45.32778 -23.9101,-45.3275 -23.90848,-45.32608 -23.90627,-45.32485 -23.90574,-45.32393 -23.9038,-45.32264 -23.90349,-45.32175 -23.90232,-45.3206 -23.89919,-45.3196 -23.89891,-45.31923 -23.89903,-45.31838 -23.90201,-45.31953 -23.90348,-45.31828 -23.90659,-45.32099 -23.90771,-45.32197 -23.90901,-45.32218 -23.91087,-45.32127 -23.91152,-45.31998 -23.91339,-45.31922 -23.9137,-45.3181 -23.91313,-45.31662 -23.91299,-45.31527 -23.91174,-45.31379 -23.91209,-45.31332 -23.91158,-45.3132 -23.9101,-45.31272 -23.90921,-45.31283 -23.90785,-45.30993 -23.90693,-45.30683 -23.90675,-45.30599 -23.90618,-45.30538 -23.90625,-45.30474 -23.90598,-45.30491 -23.90452,-45.30174 -23.90327,-45.30143 -23.90355,-45.30166 -23.90442,-45.30141 -23.90557,-45.29896 -23.90689,-45.29824 -23.90945,-45.30003 -23.91024,-45.29996 -23.91241,-45.30286 -23.91559)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'enxovas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Estácio', 'estacio', 'sp-ilhabela-estacio', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.26371 -23.83735,-45.26348 -23.83635,-45.26222 -23.83654,-45.26045 -23.83621,-45.25845 -23.83386,-45.25735 -23.83526,-45.25555 -23.83503,-45.25403 -23.83591,-45.25188 -23.83653,-45.24587 -23.83738,-45.24506 -23.83708,-45.2444 -23.83537,-45.24351 -23.83455,-45.24223 -23.83392,-45.23866 -23.8333,-45.23969 -23.83453,-45.24124 -23.83463,-45.24417 -23.83617,-45.24392 -23.83705,-45.24173 -23.83704,-45.24125 -23.83777,-45.24148 -23.83852,-45.24098 -23.83884,-45.23906 -23.83831,-45.23801 -23.83847,-45.23547 -23.8366,-45.23264 -23.83562,-45.23228 -23.83566,-45.23232 -23.83614,-45.23122 -23.83658,-45.22765 -23.83635,-45.22694 -23.83663,-45.22675 -23.83702,-45.22744 -23.83768,-45.22874 -23.83799,-45.23184 -23.84024,-45.23185 -23.84071,-45.23245 -23.84102,-45.23302 -23.84207,-45.23495 -23.84215,-45.23571 -23.84293,-45.23854 -23.84304,-45.23983 -23.84223,-45.24048 -23.84082,-45.24102 -23.84106,-45.24281 -23.83798,-45.2439 -23.83782,-45.24447 -23.83732,-45.24711 -23.83839,-45.24755 -23.83769,-45.2528 -23.83714,-45.25533 -23.83605,-45.25632 -23.83738,-45.25688 -23.83665,-45.25816 -23.83634,-45.25957 -23.83648,-45.2607 -23.83707,-45.26371 -23.83735)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'estacio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Feiticeira', 'feiticeira', 'sp-ilhabela-feiticeira', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.40473 -23.85549,-45.41234 -23.85256,-45.41229 -23.85203,-45.41278 -23.85167,-45.41336 -23.85209,-45.41356 -23.85129,-45.4142 -23.85106,-45.41279 -23.84874,-45.41304 -23.84821,-45.4137 -23.84828,-45.41375 -23.84783,-45.41251 -23.84776,-45.41152 -23.84701,-45.41113 -23.84618,-45.40997 -23.84623,-45.40912 -23.84573,-45.40825 -23.84415,-45.40572 -23.84601,-45.40696 -23.84717,-45.40637 -23.84806,-45.40468 -23.84852,-45.40234 -23.85068,-45.3998 -23.85212,-45.40005 -23.85266,-45.40082 -23.85296,-45.40298 -23.85287,-45.40393 -23.85363,-45.40376 -23.85587,-45.40473 -23.85549)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'feiticeira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Fome', 'fome', 'sp-ilhabela-fome', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.25591 -23.74979,-45.25884 -23.75055,-45.25988 -23.74998,-45.26104 -23.74821,-45.2621 -23.74758,-45.2641 -23.74716,-45.26751 -23.74539,-45.26927 -23.7455,-45.26927 -23.74404,-45.27134 -23.74338,-45.27061 -23.74046,-45.26809 -23.73962,-45.26762 -23.73978,-45.26802 -23.74065,-45.26752 -23.74163,-45.26779 -23.7429,-45.26726 -23.74333,-45.2659 -23.74342,-45.26596 -23.74271,-45.26393 -23.74169,-45.26288 -23.74177,-45.26278 -23.74248,-45.26209 -23.74302,-45.26191 -23.74501,-45.26075 -23.74538,-45.2593 -23.74687,-45.25915 -23.74794,-45.25838 -23.74829,-45.25826 -23.74876,-45.25673 -23.74866,-45.25591 -23.74979)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'fome'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Furnas', 'furnas', 'sp-ilhabela-furnas', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.29323 -23.73317,-45.29531 -23.73549,-45.2957 -23.73533,-45.29755 -23.73644,-45.29916 -23.73668,-45.30022 -23.73736,-45.30192 -23.73698,-45.30187 -23.73619,-45.30257 -23.7351,-45.30443 -23.73528,-45.30328 -23.73342,-45.30307 -23.73162,-45.30055 -23.7316,-45.30008 -23.73238,-45.2992 -23.73291,-45.29928 -23.7341,-45.29852 -23.734,-45.29844 -23.73442,-45.29767 -23.73391,-45.29708 -23.73424,-45.29619 -23.73354,-45.29478 -23.73352,-45.29395 -23.73301,-45.29323 -23.73317)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'furnas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Garapocaia', 'garapocaia', 'sp-ilhabela-garapocaia', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.33891 -23.74567,-45.33929 -23.7463,-45.33865 -23.74802,-45.33991 -23.74743,-45.34356 -23.74769,-45.34454 -23.74817,-45.34792 -23.74853,-45.34787 -23.74756,-45.34835 -23.74683,-45.34903 -23.74586,-45.34788 -23.74609,-45.34457 -23.74492,-45.34303 -23.74502,-45.34152 -23.74571,-45.33891 -23.74567)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'garapocaia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Guanxumas', 'guanxumas', 'sp-ilhabela-guanxumas', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.24796 -23.82586,-45.2456 -23.82602,-45.24492 -23.82706,-45.24376 -23.82739,-45.24345 -23.82789,-45.24366 -23.82835,-45.24332 -23.82864,-45.24465 -23.83172,-45.24375 -23.83176,-45.24219 -23.83098,-45.2405 -23.83002,-45.23892 -23.83,-45.23828 -23.83039,-45.23841 -23.83097,-45.23806 -23.83116,-45.23784 -23.83244,-45.23866 -23.8333,-45.24412 -23.83411,-45.24579 -23.8339,-45.24696 -23.83328,-45.24746 -23.83236,-45.24674 -23.83129,-45.24729 -23.82934,-45.24991 -23.82815,-45.25044 -23.82844,-45.25101 -23.82803,-45.25452 -23.82798,-45.25413 -23.82645,-45.25333 -23.82683,-45.2522 -23.82672,-45.24944 -23.82522,-45.24796 -23.82586)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'guanxumas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Ilhote', 'ilhote', 'sp-ilhabela-ilhote', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.38566 -23.83124,-45.38501 -23.83171,-45.38602 -23.83405,-45.38819 -23.83521,-45.38698 -23.83554,-45.38749 -23.83753,-45.3864 -23.83761,-45.38567 -23.83626,-45.38431 -23.8366,-45.38422 -23.83704,-45.38495 -23.83769,-45.38404 -23.83839,-45.38395 -23.83988,-45.38584 -23.84072,-45.38689 -23.84179,-45.38764 -23.84141,-45.38899 -23.84155,-45.39145 -23.84323,-45.39187 -23.84207,-45.39181 -23.84091,-45.39246 -23.84043,-45.39252 -23.83974,-45.39329 -23.83988,-45.39393 -23.84137,-45.39368 -23.84248,-45.39452 -23.84317,-45.3955 -23.84166,-45.39668 -23.84115,-45.39704 -23.83963,-45.39878 -23.83876,-45.39816 -23.83844,-45.39545 -23.83495,-45.39438 -23.83325,-45.3926 -23.83158,-45.39039 -23.83005,-45.38711 -23.82886,-45.38645 -23.82816,-45.38577 -23.82961,-45.38619 -23.8306,-45.38566 -23.83124)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'ilhote'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Itaguassu', 'itaguassu', 'sp-ilhabela-itaguassu', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.35974 -23.80035,-45.35503 -23.80141,-45.35501 -23.80284,-45.35654 -23.80407,-45.35857 -23.80471,-45.35949 -23.80472,-45.35975 -23.80432,-45.36217 -23.80433,-45.36418 -23.80368,-45.36541 -23.80459,-45.36531 -23.80413,-45.36493 -23.8036,-45.36531 -23.80141,-45.36492 -23.80069,-45.36548 -23.7987,-45.36446 -23.79894,-45.36396 -23.7986,-45.36047 -23.79964,-45.35974 -23.80035)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'itaguassu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Itapecerica', 'itapecerica', 'sp-ilhabela-itapecerica', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.45938 -23.9044,-45.45871 -23.90431,-45.45837 -23.9021,-45.45798 -23.90183,-45.45725 -23.90229,-45.45669 -23.90192,-45.45694 -23.90082,-45.45437 -23.90096,-45.45558 -23.90127,-45.45615 -23.90182,-45.45605 -23.90265,-45.45693 -23.90338,-45.45405 -23.90483,-45.45382 -23.90547,-45.4541 -23.90613,-45.45516 -23.90691,-45.45387 -23.90827,-45.45421 -23.90883,-45.45606 -23.90939,-45.45491 -23.9114,-45.45922 -23.91378,-45.46025 -23.91377,-45.46001 -23.91339,-45.46035 -23.91217,-45.45938 -23.91047,-45.45965 -23.91002,-45.46057 -23.90979,-45.46034 -23.90925,-45.4607 -23.90905,-45.45951 -23.90821,-45.45887 -23.90662,-45.45924 -23.90609,-45.45884 -23.9057,-45.45938 -23.9044)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'itapecerica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Itaquanduba', 'itaquanduba', 'sp-ilhabela-itaquanduba', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.35983 -23.79997,-45.36396 -23.7986,-45.36446 -23.79894,-45.36548 -23.7987,-45.36582 -23.79691,-45.36534 -23.79536,-45.365 -23.79416,-45.3524 -23.79803,-45.35429 -23.79865,-45.35497 -23.79951,-45.35503 -23.80141,-45.35836 -23.8008,-45.35974 -23.80035,-45.35983 -23.79997)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'itaquanduba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Jabaquara', 'jabaquara', 'sp-ilhabela-jabaquara', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.27061 -23.74046,-45.27119 -23.74249,-45.27218 -23.7412,-45.27666 -23.73825,-45.27653 -23.73729,-45.27726 -23.73658,-45.27887 -23.7365,-45.2796 -23.73764,-45.28129 -23.73774,-45.28187 -23.73713,-45.28249 -23.73748,-45.28264 -23.73715,-45.2836 -23.73757,-45.28618 -23.73756,-45.28791 -23.73946,-45.28697 -23.74016,-45.28716 -23.74053,-45.2895 -23.74242,-45.29065 -23.74213,-45.2936 -23.7424,-45.29473 -23.74147,-45.298 -23.74027,-45.29729 -23.73819,-45.2963 -23.73669,-45.29521 -23.73594,-45.29497 -23.73564,-45.29531 -23.73549,-45.29323 -23.73317,-45.29295 -23.73339,-45.29344 -23.7355,-45.29153 -23.73716,-45.29079 -23.73733,-45.28974 -23.73642,-45.28824 -23.73648,-45.28699 -23.73671,-45.28613 -23.73644,-45.28544 -23.73497,-45.28304 -23.73432,-45.28153 -23.73522,-45.27695 -23.73488,-45.27583 -23.73534,-45.27526 -23.73731,-45.27444 -23.73744,-45.27427 -23.73864,-45.27332 -23.73896,-45.27169 -23.73884,-45.27061 -23.74046)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'jabaquara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Laje Preta', 'laje-preta', 'sp-ilhabela-laje-preta', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.26348 -23.83635,-45.26371 -23.83735,-45.26482 -23.83748,-45.26516 -23.83829,-45.26656 -23.83866,-45.26701 -23.83779,-45.26786 -23.83723,-45.27014 -23.83731,-45.272 -23.83792,-45.27403 -23.83879,-45.27536 -23.84098,-45.27645 -23.84176,-45.27876 -23.84245,-45.27949 -23.84337,-45.28072 -23.84397,-45.28075 -23.84581,-45.28404 -23.84495,-45.28573 -23.84345,-45.28592 -23.84238,-45.28752 -23.84142,-45.28778 -23.84091,-45.28589 -23.84082,-45.28497 -23.8415,-45.28348 -23.8417,-45.27911 -23.84086,-45.27596 -23.83809,-45.27307 -23.83731,-45.27144 -23.83645,-45.27091 -23.83521,-45.27116 -23.83357,-45.2705 -23.83308,-45.26932 -23.83355,-45.26756 -23.83271,-45.26578 -23.83399,-45.26378 -23.83407,-45.26348 -23.83635)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'laje-preta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Pacoíba', 'pacoiba', 'sp-ilhabela-pacoiba', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.30307 -23.73162,-45.30328 -23.73342,-45.30443 -23.73528,-45.30495 -23.73533,-45.30488 -23.73266,-45.30596 -23.73242,-45.30951 -23.73365,-45.3119 -23.73145,-45.31372 -23.73045,-45.3155 -23.7303,-45.31638 -23.72899,-45.32067 -23.72812,-45.32137 -23.72638,-45.32492 -23.72429,-45.3281 -23.72337,-45.33026 -23.72347,-45.33204 -23.72437,-45.33294 -23.7244,-45.33359 -23.72273,-45.32814 -23.72237,-45.32266 -23.72385,-45.31974 -23.72362,-45.31882 -23.7234,-45.31817 -23.72386,-45.31819 -23.72458,-45.31734 -23.72436,-45.31743 -23.72606,-45.31679 -23.72679,-45.31559 -23.72689,-45.31464 -23.72606,-45.31395 -23.72818,-45.3128 -23.72895,-45.31314 -23.72953,-45.31287 -23.72973,-45.30986 -23.73035,-45.30947 -23.73125,-45.30763 -23.73191,-45.30563 -23.73134,-45.30307 -23.73162)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'pacoiba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Perequê', 'pereque', 'sp-ilhabela-pereque', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.36721 -23.81161,-45.36649 -23.81101,-45.36569 -23.80889,-45.36541 -23.80459,-45.36437 -23.8037,-45.36217 -23.80433,-45.35975 -23.80432,-45.35949 -23.80472,-45.35857 -23.80471,-45.35654 -23.80407,-45.35501 -23.80284,-45.3523 -23.8021,-45.34953 -23.80247,-45.34876 -23.80386,-45.34822 -23.80407,-45.34984 -23.80473,-45.3512 -23.8064,-45.35334 -23.80771,-45.35868 -23.81226,-45.36001 -23.81397,-45.36448 -23.81817,-45.36446 -23.81879,-45.36393 -23.81878,-45.36327 -23.81905,-45.36419 -23.81969,-45.36371 -23.82108,-45.36564 -23.82145,-45.36882 -23.81939,-45.37153 -23.81989,-45.37273 -23.81909,-45.37146 -23.81731,-45.37141 -23.81656,-45.37027 -23.81458,-45.36982 -23.81458,-45.36843 -23.81229,-45.3678 -23.81243,-45.36721 -23.81161)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'pereque'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Poço', 'poco', 'sp-ilhabela-poco', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.23732 -23.80111,-45.23874 -23.80166,-45.24076 -23.80141,-45.24279 -23.80178,-45.24341 -23.80139,-45.24377 -23.80022,-45.24287 -23.79914,-45.24295 -23.79776,-45.24104 -23.79661,-45.23942 -23.79469,-45.2353 -23.78591,-45.23611 -23.78516,-45.23863 -23.78464,-45.23818 -23.78381,-45.238 -23.78194,-45.23679 -23.78082,-45.23388 -23.77912,-45.23565 -23.77825,-45.23814 -23.77891,-45.2385 -23.77854,-45.23661 -23.77484,-45.2371 -23.77343,-45.23957 -23.77122,-45.24165 -23.77122,-45.24314 -23.76901,-45.24206 -23.76743,-45.24299 -23.76557,-45.24516 -23.76375,-45.24597 -23.76376,-45.24792 -23.76548,-45.24859 -23.76566,-45.25606 -23.76385,-45.26017 -23.7656,-45.26121 -23.76679,-45.26113 -23.76773,-45.26238 -23.7682,-45.26357 -23.76814,-45.26467 -23.76672,-45.2666 -23.76656,-45.26822 -23.76579,-45.27066 -23.7637,-45.27067 -23.76309,-45.26803 -23.76145,-45.2661 -23.7614,-45.26434 -23.76057,-45.26251 -23.76055,-45.26181 -23.76019,-45.2611 -23.75643,-45.26199 -23.75488,-45.2609 -23.75368,-45.26193 -23.75231,-45.26186 -23.7515,-45.26007 -23.75103,-45.25834 -23.75112,-45.25884 -23.75055,-45.25591 -23.74979,-45.25617 -23.75144,-45.25661 -23.75182,-45.25643 -23.75214,-45.25817 -23.75265,-45.25803 -23.75445,-45.25944 -23.75564,-45.26005 -23.75784,-45.25944 -23.7597,-45.25886 -23.7595,-45.25736 -23.76095,-45.25778 -23.76176,-45.2576 -23.76218,-45.25464 -23.76214,-45.25286 -23.76283,-45.24853 -23.76363,-45.24773 -23.76326,-45.24722 -23.76136,-45.24657 -23.76167,-45.24584 -23.76149,-45.24556 -23.76202,-45.24339 -23.76308,-45.24018 -23.76707,-45.23851 -23.7675,-45.23852 -23.76891,-45.23792 -23.77014,-45.23606 -23.77098,-45.23535 -23.77223,-45.23544 -23.77278,-45.2346 -23.77284,-45.23398 -23.77346,-45.23461 -23.77613,-45.23433 -23.77651,-45.23271 -23.77686,-45.23146 -23.77609,-45.23042 -23.77599,-45.22983 -23.77633,-45.23059 -23.77829,-45.23371 -23.78019,-45.23516 -23.78211,-45.23439 -23.78395,-45.23253 -23.78507,-45.23342 -23.7858,-45.23487 -23.79004,-45.23618 -23.79182,-45.23609 -23.79316,-45.2366 -23.79345,-45.23751 -23.79559,-45.23677 -23.79538,-45.2365 -23.79603,-45.23588 -23.79598,-45.23538 -23.79708,-45.23607 -23.79967,-45.23732 -23.80111)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'poco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Ponta Azeda', 'ponta-azeda', 'sp-ilhabela-ponta-azeda', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.3469 -23.74012,-45.34694 -23.74112,-45.34602 -23.74134,-45.34514 -23.74232,-45.34287 -23.74282,-45.34184 -23.74487,-45.33883 -23.74537,-45.33891 -23.74567,-45.34152 -23.74571,-45.34397 -23.74487,-45.34788 -23.74609,-45.34892 -23.74582,-45.34821 -23.74425,-45.34939 -23.74254,-45.34736 -23.73968,-45.3469 -23.74012)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'ponta-azeda'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Ponta das Canas', 'ponta-das-canas', 'sp-ilhabela-ponta-das-canas', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.33294 -23.7244,-45.33456 -23.72481,-45.33665 -23.7273,-45.33504 -23.72904,-45.3346 -23.73064,-45.33568 -23.73152,-45.33639 -23.733,-45.33653 -23.73428,-45.3421 -23.73248,-45.34155 -23.73078,-45.34176 -23.72838,-45.34125 -23.72765,-45.34009 -23.72757,-45.33886 -23.7269,-45.33818 -23.72581,-45.33714 -23.72555,-45.33672 -23.72471,-45.33519 -23.72368,-45.33346 -23.72307,-45.33294 -23.7244)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'ponta-das-canas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Portinho', 'portinho', 'sp-ilhabela-portinho', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.39865 -23.83885,-45.39704 -23.83963,-45.39668 -23.84115,-45.3955 -23.84166,-45.39452 -23.84317,-45.39568 -23.84285,-45.39632 -23.84307,-45.39879 -23.84463,-45.39654 -23.84413,-45.39534 -23.84483,-45.3934 -23.84435,-45.39192 -23.84492,-45.39087 -23.84481,-45.39011 -23.84723,-45.39208 -23.84847,-45.39338 -23.84871,-45.39567 -23.85047,-45.39933 -23.85158,-45.3998 -23.85212,-45.40234 -23.85068,-45.40468 -23.84852,-45.40637 -23.84806,-45.40696 -23.84717,-45.40572 -23.84601,-45.40825 -23.84415,-45.4075 -23.84336,-45.40717 -23.84383,-45.40634 -23.84437,-45.40378 -23.84332,-45.40156 -23.84142,-45.39977 -23.83897,-45.39865 -23.83885)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'portinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Praia Grande', 'praia-grande', 'sp-ilhabela-praia-grande', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.41576 -23.85652,-45.41558 -23.85577,-45.4146 -23.855,-45.41408 -23.85361,-45.41394 -23.85215,-45.41445 -23.85144,-45.4142 -23.85106,-45.41356 -23.85129,-45.41336 -23.85209,-45.41278 -23.85167,-45.41229 -23.85203,-45.41234 -23.85256,-45.40955 -23.85369,-45.40376 -23.85587,-45.40388 -23.85639,-45.40687 -23.85667,-45.40755 -23.86009,-45.41134 -23.86154,-45.41257 -23.86337,-45.41306 -23.86347,-45.41338 -23.86495,-45.41479 -23.8668,-45.41612 -23.86573,-45.4178 -23.86253,-45.41776 -23.85945,-45.41576 -23.85652)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'praia-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Praia Mansa', 'praia-mansa', 'sp-ilhabela-praia-mansa', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.28784 -23.86238,-45.28606 -23.86209,-45.28554 -23.86267,-45.28549 -23.86343,-45.28783 -23.86545,-45.29083 -23.86592,-45.29063 -23.86691,-45.29018 -23.86715,-45.29032 -23.86832,-45.28934 -23.86795,-45.2904 -23.86913,-45.29428 -23.8691,-45.29674 -23.8703,-45.29736 -23.87018,-45.29749 -23.8696,-45.29682 -23.86949,-45.29361 -23.86653,-45.29252 -23.86484,-45.2928 -23.86275,-45.29478 -23.86158,-45.29494 -23.86097,-45.29163 -23.85957,-45.28968 -23.8626,-45.28856 -23.86289,-45.28784 -23.86238)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'praia-mansa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Praia Vermelha', 'praia-vermelha', 'sp-ilhabela-praia-vermelha', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.2904 -23.86913,-45.29034 -23.86964,-45.28913 -23.87054,-45.29011 -23.87155,-45.28885 -23.8737,-45.28751 -23.87384,-45.28669 -23.87325,-45.28558 -23.8737,-45.285 -23.87332,-45.28422 -23.87405,-45.28293 -23.87378,-45.28278 -23.87431,-45.28222 -23.8743,-45.28172 -23.87361,-45.28146 -23.87387,-45.27998 -23.87328,-45.2764 -23.87269,-45.27574 -23.87284,-45.27545 -23.87386,-45.27451 -23.87345,-45.27376 -23.87374,-45.27232 -23.8732,-45.27025 -23.87482,-45.27155 -23.87532,-45.27292 -23.87473,-45.27325 -23.87526,-45.27511 -23.87612,-45.27884 -23.87487,-45.28111 -23.87536,-45.28199 -23.87632,-45.28332 -23.87581,-45.28767 -23.87541,-45.28841 -23.87553,-45.29017 -23.87793,-45.29198 -23.87803,-45.29308 -23.87699,-45.29462 -23.87797,-45.29616 -23.87828,-45.2969 -23.87693,-45.29817 -23.87649,-45.29802 -23.87549,-45.29893 -23.87477,-45.29839 -23.87424,-45.29831 -23.87274,-45.29765 -23.87256,-45.2971 -23.87183,-45.29726 -23.8702,-45.29608 -23.87006,-45.29428 -23.8691,-45.2904 -23.86913)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'praia-vermelha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Reino', 'reino', 'sp-ilhabela-reino', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.35314 -23.83163,-45.35659 -23.82929,-45.35814 -23.82769,-45.35803 -23.82726,-45.35596 -23.82661,-45.35445 -23.82455,-45.35429 -23.82356,-45.35369 -23.82415,-45.35305 -23.82296,-45.35256 -23.82399,-45.35235 -23.82455,-45.35173 -23.82472,-45.35161 -23.82583,-45.35017 -23.82615,-45.35057 -23.82694,-45.34787 -23.82826,-45.3466 -23.82828,-45.34555 -23.83007,-45.34715 -23.83173,-45.348 -23.83176,-45.34859 -23.83229,-45.35006 -23.83144,-45.35081 -23.83152,-45.35206 -23.83245,-45.35314 -23.83163)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'reino'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Ribeirão', 'ribeirao', 'sp-ilhabela-ribeirao', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.41656 -23.86477,-45.41612 -23.86573,-45.41479 -23.8668,-45.41494 -23.86723,-45.41659 -23.86743,-45.42066 -23.86975,-45.42068 -23.87034,-45.41992 -23.87094,-45.41977 -23.87183,-45.42053 -23.8732,-45.42162 -23.87206,-45.42416 -23.87042,-45.4254 -23.86785,-45.4257 -23.86595,-45.42704 -23.86389,-45.42843 -23.86308,-45.43095 -23.8628,-45.43191 -23.86262,-45.43189 -23.86211,-45.43022 -23.8603,-45.4266 -23.85891,-45.42334 -23.86008,-45.42264 -23.85998,-45.42202 -23.85913,-45.41953 -23.85976,-45.41797 -23.85939,-45.41764 -23.85969,-45.41772 -23.86311,-45.41656 -23.86477)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'ribeirao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Santa Tereza', 'santa-tereza', 'sp-ilhabela-santa-tereza', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.35447 -23.77445,-45.35317 -23.77371,-45.3521 -23.77244,-45.35172 -23.76972,-45.35247 -23.7689,-45.34949 -23.76753,-45.34647 -23.76692,-45.34511 -23.76745,-45.345 -23.7711,-45.34713 -23.77475,-45.34734 -23.77607,-45.34538 -23.77652,-45.34501 -23.77749,-45.34448 -23.77778,-45.34395 -23.77878,-45.3463 -23.77952,-45.34691 -23.77893,-45.34912 -23.77826,-45.35043 -23.77851,-45.35164 -23.77818,-45.35546 -23.77915,-45.35686 -23.77912,-45.35676 -23.77774,-45.35818 -23.7758,-45.3565 -23.77487,-45.35447 -23.77445)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'santa-tereza'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'São Pedro', 'sao-pedro', 'sp-ilhabela-sao-pedro', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.45378 -23.8914,-45.45796 -23.89083,-45.46211 -23.88848,-45.46114 -23.88765,-45.45894 -23.88715,-45.45861 -23.88592,-45.45803 -23.88565,-45.45766 -23.88466,-45.45534 -23.88482,-45.45477 -23.88429,-45.45385 -23.88515,-45.45169 -23.8849,-45.44881 -23.8817,-45.44833 -23.88189,-45.44775 -23.87945,-45.44678 -23.87919,-45.44622 -23.87925,-45.4442 -23.87779,-45.44416 -23.87689,-45.44465 -23.87588,-45.44315 -23.87527,-45.4411 -23.8787,-45.43945 -23.87941,-45.43822 -23.88106,-45.43384 -23.88244,-45.43577 -23.88334,-45.43805 -23.88335,-45.43987 -23.8857,-45.44092 -23.88632,-45.44235 -23.88627,-45.44402 -23.88699,-45.4456 -23.88833,-45.44645 -23.89027,-45.44626 -23.89154,-45.44726 -23.8926,-45.44816 -23.89284,-45.45378 -23.8914)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'sao-pedro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Serraria', 'serraria', 'sp-ilhabela-serraria', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.24796 -23.82586,-45.24944 -23.82522,-45.2522 -23.82672,-45.25333 -23.82683,-45.25413 -23.82645,-45.25156 -23.82255,-45.2507 -23.82238,-45.25084 -23.82166,-45.25038 -23.82109,-45.24912 -23.82075,-45.24227 -23.82095,-45.24139 -23.81991,-45.24086 -23.81706,-45.23986 -23.81586,-45.23986 -23.81531,-45.24069 -23.81566,-45.24146 -23.81505,-45.24282 -23.81492,-45.24519 -23.81635,-45.24642 -23.81786,-45.24752 -23.81832,-45.24782 -23.81682,-45.24492 -23.80738,-45.24392 -23.80484,-45.24264 -23.80311,-45.24279 -23.80178,-45.24076 -23.80141,-45.23874 -23.80166,-45.23732 -23.80111,-45.23669 -23.80132,-45.23682 -23.80195,-45.23823 -23.80216,-45.23908 -23.80301,-45.24127 -23.80542,-45.24159 -23.80691,-45.2422 -23.80775,-45.24232 -23.81076,-45.24167 -23.81173,-45.24086 -23.81219,-45.23888 -23.81132,-45.23786 -23.81064,-45.23686 -23.8105,-45.23741 -23.81094,-45.23735 -23.81144,-45.23858 -23.8124,-45.23834 -23.81299,-45.23731 -23.81336,-45.23741 -23.81383,-45.23685 -23.81377,-45.23759 -23.81569,-45.23846 -23.81623,-45.23887 -23.81756,-45.23857 -23.8179,-45.23879 -23.81909,-45.23921 -23.81982,-45.24028 -23.82102,-45.24265 -23.82197,-45.24442 -23.82152,-45.24596 -23.82203,-45.24824 -23.82402,-45.24839 -23.82483,-45.24796 -23.82586)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'serraria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Siriúba', 'siriuba', 'sp-ilhabela-siriuba', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.35017 -23.75537,-45.34935 -23.75367,-45.34953 -23.75259,-45.35027 -23.75215,-45.34935 -23.75144,-45.34792 -23.74853,-45.34311 -23.74767,-45.33991 -23.74743,-45.33865 -23.74802,-45.33916 -23.74828,-45.33923 -23.74916,-45.33836 -23.75072,-45.33919 -23.75135,-45.33921 -23.75194,-45.33826 -23.7533,-45.33862 -23.75366,-45.33835 -23.75441,-45.33862 -23.75504,-45.34072 -23.75511,-45.34091 -23.75539,-45.33994 -23.75598,-45.33837 -23.75578,-45.33772 -23.75683,-45.33662 -23.75722,-45.33594 -23.75795,-45.33676 -23.75847,-45.33713 -23.75942,-45.33923 -23.75985,-45.33953 -23.76091,-45.34927 -23.75847,-45.35124 -23.75784,-45.35017 -23.75537)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'siriuba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Sombrio', 'sombrio', 'sp-ilhabela-sombrio', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.24407 -23.90069,-45.24241 -23.90116,-45.24366 -23.90272,-45.24623 -23.90387,-45.24867 -23.90561,-45.24988 -23.90568,-45.25111 -23.90506,-45.25257 -23.90272,-45.25536 -23.90046,-45.25579 -23.89941,-45.2593 -23.89694,-45.26401 -23.8953,-45.26672 -23.89539,-45.26848 -23.8948,-45.26999 -23.89498,-45.27115 -23.8957,-45.27244 -23.89498,-45.27429 -23.8957,-45.27534 -23.89534,-45.2764 -23.89353,-45.27892 -23.89261,-45.27719 -23.88856,-45.27794 -23.88747,-45.27912 -23.8878,-45.2813 -23.88973,-45.28251 -23.88932,-45.28205 -23.88781,-45.28245 -23.88632,-45.28337 -23.8856,-45.28334 -23.88519,-45.2819 -23.88421,-45.28191 -23.88286,-45.28115 -23.88126,-45.27864 -23.88086,-45.27711 -23.88143,-45.27535 -23.88057,-45.27492 -23.87926,-45.27403 -23.87861,-45.27267 -23.8787,-45.27123 -23.87944,-45.2718 -23.87529,-45.27025 -23.87482,-45.26978 -23.87551,-45.26976 -23.87692,-45.26882 -23.87745,-45.26862 -23.87897,-45.26935 -23.88019,-45.27012 -23.88049,-45.27261 -23.87989,-45.27307 -23.88119,-45.27489 -23.88195,-45.27537 -23.88272,-45.27524 -23.8833,-45.27579 -23.88343,-45.27698 -23.88291,-45.27775 -23.88372,-45.27786 -23.88471,-45.27747 -23.88535,-45.2761 -23.88585,-45.27511 -23.88562,-45.27502 -23.886,-45.2742 -23.88592,-45.27444 -23.88646,-45.27404 -23.88691,-45.27459 -23.88812,-45.27434 -23.88821,-45.27496 -23.88839,-45.27511 -23.88995,-45.2744 -23.89003,-45.27358 -23.89074,-45.27266 -23.89241,-45.27219 -23.8921,-45.2719 -23.89259,-45.26784 -23.89313,-45.26636 -23.89289,-45.26548 -23.89221,-45.26483 -23.89272,-45.26414 -23.8921,-45.26416 -23.89294,-45.26266 -23.89316,-45.26152 -23.89214,-45.26153 -23.8928,-45.2607 -23.89269,-45.25989 -23.89349,-45.26 -23.89412,-45.25945 -23.89489,-45.25798 -23.89521,-45.25752 -23.89496,-45.25728 -23.8955,-45.25474 -23.89632,-45.2547 -23.89681,-45.2526 -23.89831,-45.25288 -23.89896,-45.25228 -23.90035,-45.25132 -23.90086,-45.24956 -23.90084,-45.24973 -23.9024,-45.24848 -23.90324,-45.24504 -23.90178,-45.24407 -23.90069)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'sombrio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Taubaté', 'taubate', 'sp-ilhabela-taubate', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.46036 -23.89757,-45.461 -23.89647,-45.4606 -23.89274,-45.4615 -23.89128,-45.46039 -23.89024,-45.46085 -23.88934,-45.46211 -23.88848,-45.45796 -23.89083,-45.45378 -23.8914,-45.45404 -23.89179,-45.45384 -23.89301,-45.45326 -23.89376,-45.45479 -23.89635,-45.45456 -23.89904,-45.45437 -23.90096,-45.45694 -23.90082,-45.45669 -23.90192,-45.45725 -23.90229,-45.45798 -23.90183,-45.45837 -23.9021,-45.45871 -23.90431,-45.45938 -23.9044,-45.45922 -23.90294,-45.46003 -23.90304,-45.45921 -23.902,-45.45986 -23.90112,-45.45948 -23.89859,-45.46036 -23.89757)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'taubate'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Toca', 'toca', 'sp-ilhabela-toca', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.347 -23.8282,-45.34807 -23.82819,-45.35057 -23.82694,-45.35017 -23.82615,-45.35152 -23.82591,-45.35173 -23.82472,-45.35235 -23.82455,-45.35247 -23.82428,-45.3476 -23.8237,-45.34655 -23.82321,-45.34625 -23.82263,-45.34513 -23.82301,-45.34338 -23.82291,-45.33959 -23.82336,-45.3385 -23.8241,-45.33815 -23.82514,-45.33719 -23.82613,-45.33724 -23.82675,-45.3384 -23.82753,-45.34244 -23.8282,-45.34453 -23.82902,-45.34555 -23.83007,-45.3466 -23.82828,-45.347 -23.8282)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'toca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Veloso', 'veloso', 'sp-ilhabela-veloso', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.43539 -23.87054,-45.43433 -23.86958,-45.43394 -23.86858,-45.433 -23.86833,-45.42742 -23.87374,-45.4287 -23.87387,-45.42807 -23.87483,-45.42902 -23.87588,-45.4288 -23.87686,-45.42832 -23.87726,-45.42954 -23.87763,-45.43126 -23.87934,-45.43299 -23.88006,-45.43327 -23.88039,-45.43303 -23.88166,-45.43384 -23.88244,-45.43776 -23.88137,-45.43945 -23.87941,-45.4411 -23.8787,-45.44315 -23.87527,-45.44104 -23.87153,-45.43923 -23.87171,-45.43696 -23.87005,-45.43539 -23.87054)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'veloso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Viana', 'viana', 'sp-ilhabela-viana', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.34557 -23.7593,-45.34693 -23.76138,-45.34825 -23.76096,-45.34882 -23.7613,-45.35053 -23.76095,-45.35138 -23.75931,-45.35124 -23.75784,-45.34557 -23.7593)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'viana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Vila', 'vila', 'sp-ilhabela-vila', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.35678 -23.77824,-45.35695 -23.77888,-45.35667 -23.77918,-45.35164 -23.77818,-45.35043 -23.77851,-45.34912 -23.77826,-45.34652 -23.77918,-45.3463 -23.77952,-45.34667 -23.7799,-45.35 -23.78111,-45.35282 -23.78346,-45.35339 -23.78441,-45.35249 -23.78619,-45.35094 -23.7872,-45.35034 -23.78815,-45.34974 -23.78818,-45.34957 -23.78862,-45.35072 -23.79005,-45.3477 -23.79082,-45.34701 -23.79154,-45.35696 -23.78875,-45.35956 -23.78935,-45.35938 -23.78977,-45.36026 -23.79057,-45.36195 -23.7906,-45.36317 -23.78976,-45.36359 -23.78972,-45.36351 -23.78739,-45.36319 -23.78682,-45.35916 -23.7856,-45.35832 -23.78495,-45.35821 -23.7818,-45.35923 -23.77779,-45.35838 -23.77613,-45.35687 -23.77759,-45.35678 -23.77824)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'vila'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ilhabela', 'ilhabela', 'Zabumba', 'zabumba', 'sp-ilhabela-zabumba', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ilhabela', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.37665 -23.84261,-45.37621 -23.84054,-45.37678 -23.84099,-45.3754 -23.83908,-45.37544 -23.83786,-45.37599 -23.83687,-45.37548 -23.83634,-45.37621 -23.83643,-45.37811 -23.8352,-45.37757 -23.83448,-45.37829 -23.83296,-45.37791 -23.8318,-45.37665 -23.83165,-45.37697 -23.83045,-45.37657 -23.8305,-45.37621 -23.82955,-45.37527 -23.82981,-45.37558 -23.82904,-45.37648 -23.82799,-45.37541 -23.82763,-45.37514 -23.82687,-45.3739 -23.82645,-45.37298 -23.82549,-45.36708 -23.8305,-45.36687 -23.83125,-45.36569 -23.83164,-45.36627 -23.83244,-45.36712 -23.83251,-45.36834 -23.83474,-45.36734 -23.83658,-45.36928 -23.84053,-45.37054 -23.83989,-45.37102 -23.84027,-45.37132 -23.84226,-45.37242 -23.84298,-45.37464 -23.84203,-45.37604 -23.84369,-45.37665 -23.84261)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ilhabela' AND n.slug = 'zabumba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Itanhaém (3522109) — 45 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'itanhaem', 'Itanhaém', '/maps/sp-itanhaem.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Aguapeú', 'aguapeu', 'sp-itanhaem-aguapeu', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.77814 -24.10349,-46.77831 -24.10251,-46.77732 -24.10293,-46.77636 -24.10223,-46.77532 -24.10259,-46.77356 -24.10092,-46.77229 -24.10087,-46.77102 -24.10196,-46.77101 -24.10063,-46.76986 -24.09997,-46.76907 -24.1015,-46.76844 -24.10173,-46.7677 -24.10136,-46.76797 -24.10097,-46.76744 -24.10043,-46.76559 -24.09984,-46.76454 -24.09905,-46.76423 -24.10034,-46.76332 -24.10176,-46.76274 -24.10141,-46.75922 -24.10223,-46.75808 -24.10397,-46.75809 -24.1051,-46.75673 -24.10692,-46.75516 -24.10785,-46.75471 -24.10952,-46.75365 -24.11041,-46.75411 -24.11154,-46.75386 -24.11223,-46.75356 -24.11254,-46.75062 -24.11201,-46.75031 -24.1137,-46.74785 -24.11526,-46.74735 -24.11738,-46.74552 -24.11972,-46.74384 -24.12101,-46.74389 -24.12202,-46.74197 -24.12327,-46.73935 -24.12349,-46.73758 -24.12286,-46.73608 -24.1236,-46.73376 -24.12376,-46.7329 -24.12782,-46.7332 -24.13003,-46.73467 -24.13257,-46.73711 -24.13379,-46.74157 -24.1345,-46.74497 -24.1345,-46.75013 -24.13549,-46.7547 -24.13549,-46.75739 -24.13602,-46.76162 -24.13856,-46.76355 -24.13871,-46.76622 -24.13823,-46.76822 -24.13848,-46.77307 -24.14115,-46.77652 -24.14409,-46.77712 -24.14384,-46.77894 -24.14231,-46.78517 -24.14329,-46.78631 -24.1441,-46.78712 -24.14281,-46.78773 -24.14254,-46.78923 -24.14232,-46.79222 -24.14265,-46.79366 -24.14228,-46.79714 -24.13905,-46.79931 -24.13932,-46.79928 -24.13771,-46.79874 -24.13663,-46.79896 -24.13607,-46.79967 -24.13581,-46.80195 -24.136,-46.8025 -24.13569,-46.80321 -24.13469,-46.80348 -24.13341,-46.80268 -24.1321,-46.80137 -24.13184,-46.79926 -24.13221,-46.79763 -24.13204,-46.79567 -24.13054,-46.79507 -24.13049,-46.79182 -24.1323,-46.78985 -24.13234,-46.78983 -24.13117,-46.79204 -24.13003,-46.79253 -24.12568,-46.79216 -24.12462,-46.79131 -24.12382,-46.79 -24.12471,-46.78922 -24.12467,-46.78915 -24.12426,-46.79013 -24.12337,-46.78832 -24.12221,-46.79056 -24.11989,-46.79204 -24.11953,-46.79048 -24.1179,-46.79214 -24.11675,-46.79229 -24.11609,-46.79141 -24.11482,-46.78991 -24.11587,-46.78894 -24.11488,-46.78711 -24.11495,-46.78759 -24.11407,-46.78896 -24.11367,-46.78917 -24.11331,-46.78887 -24.11285,-46.78734 -24.11317,-46.78692 -24.11295,-46.78806 -24.11175,-46.78754 -24.10999,-46.78711 -24.10994,-46.78687 -24.11119,-46.78618 -24.11063,-46.78399 -24.11037,-46.78419 -24.10991,-46.78553 -24.10945,-46.78535 -24.10895,-46.78418 -24.10888,-46.78384 -24.10848,-46.78399 -24.10807,-46.78507 -24.10768,-46.78501 -24.10731,-46.78356 -24.10737,-46.78362 -24.10599,-46.78301 -24.10642,-46.78136 -24.10555,-46.77926 -24.10547,-46.77923 -24.1041,-46.77814 -24.10349)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'aguapeu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Araraú', 'ararau', 'sp-itanhaem-ararau', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87256 -24.14872,-46.87529 -24.14912,-46.87705 -24.15065,-46.87624 -24.15118,-46.87972 -24.15244,-46.88019 -24.15196,-46.87987 -24.15042,-46.88015 -24.14989,-46.88198 -24.15018,-46.88316 -24.1512,-46.8847 -24.15179,-46.8868 -24.15393,-46.88665 -24.15485,-46.8871 -24.15568,-46.88656 -24.15619,-46.88704 -24.15665,-46.88657 -24.15752,-46.88725 -24.15813,-46.88845 -24.15803,-46.88932 -24.1585,-46.89 -24.15988,-46.89179 -24.16022,-46.89253 -24.162,-46.89374 -24.16257,-46.89454 -24.16359,-46.89545 -24.1655,-46.89617 -24.16617,-46.89694 -24.169,-46.89822 -24.17038,-46.9135 -24.15792,-46.92898 -24.16582,-46.92998 -24.1672,-46.93008 -24.16835,-46.92965 -24.17306,-46.93165 -24.17375,-46.93376 -24.17824,-46.93556 -24.17798,-46.93638 -24.17832,-46.9373 -24.18013,-46.93893 -24.18164,-46.94046 -24.185,-46.94028 -24.18637,-46.93883 -24.18832,-46.94068 -24.19183,-46.94097 -24.19384,-46.9416 -24.19454,-46.94072 -24.19753,-46.948 -24.192,-46.95178 -24.18995,-46.95148 -24.18757,-46.95225 -24.18624,-46.95027 -24.18379,-46.94995 -24.18215,-46.94834 -24.18069,-46.94816 -24.17973,-46.94846 -24.17896,-46.94668 -24.17825,-46.94611 -24.17735,-46.9458 -24.17763,-46.94417 -24.17748,-46.94283 -24.17697,-46.94186 -24.17602,-46.94257 -24.17551,-46.94313 -24.17379,-46.94186 -24.17114,-46.94241 -24.16985,-46.94338 -24.16909,-46.94317 -24.1658,-46.94363 -24.16461,-46.94355 -24.16339,-46.94332 -24.16224,-46.94116 -24.16113,-46.94038 -24.15873,-46.94158 -24.15658,-46.94111 -24.15454,-46.94134 -24.15346,-46.94223 -24.15207,-46.94414 -24.15064,-46.94415 -24.15015,-46.94431 -24.14889,-46.94521 -24.148,-46.94485 -24.14698,-46.94576 -24.1455,-46.94709 -24.14471,-46.94746 -24.14306,-46.94683 -24.14233,-46.94681 -24.14129,-46.94828 -24.13992,-46.94966 -24.14013,-46.94956 -24.13853,-46.9488 -24.13792,-46.9475 -24.13775,-46.94667 -24.13671,-46.94597 -24.13671,-46.94553 -24.13488,-46.94364 -24.13523,-46.94386 -24.13366,-46.94237 -24.13258,-46.94259 -24.13191,-46.94212 -24.13052,-46.94074 -24.13039,-46.94073 -24.13117,-46.9386 -24.13057,-46.93899 -24.12994,-46.93783 -24.12988,-46.93635 -24.12852,-46.93838 -24.12703,-46.93732 -24.1268,-46.93704 -24.12619,-46.93758 -24.12587,-46.9373 -24.12522,-46.93554 -24.12329,-46.93524 -24.1237,-46.93507 -24.12298,-46.93421 -24.12326,-46.93433 -24.12187,-46.93396 -24.12191,-46.93376 -24.12296,-46.93235 -24.12259,-46.93276 -24.12306,-46.93231 -24.12339,-46.93084 -24.12293,-46.93105 -24.12377,-46.93026 -24.12378,-46.92953 -24.12302,-46.92887 -24.12361,-46.92892 -24.12259,-46.928 -24.1222,-46.92793 -24.12313,-46.92736 -24.12331,-46.92544 -24.12202,-46.92437 -24.12235,-46.92476 -24.12317,-46.92332 -24.12315,-46.92443 -24.12399,-46.92362 -24.12438,-46.92319 -24.12413,-46.92162 -24.12494,-46.92108 -24.12409,-46.92008 -24.12398,-46.91995 -24.12445,-46.92053 -24.12497,-46.92021 -24.12596,-46.91953 -24.12592,-46.9195 -24.12626,-46.92003 -24.12638,-46.92011 -24.12704,-46.91957 -24.12769,-46.9186 -24.12779,-46.91801 -24.12875,-46.91849 -24.1299,-46.91808 -24.12992,-46.91768 -24.12926,-46.91744 -24.13004,-46.91829 -24.13023,-46.91883 -24.13165,-46.91671 -24.13302,-46.91626 -24.13235,-46.91448 -24.13167,-46.91423 -24.13321,-46.91473 -24.13308,-46.91486 -24.13343,-46.91469 -24.1338,-46.91355 -24.13408,-46.91431 -24.13465,-46.91388 -24.13586,-46.91223 -24.13647,-46.91143 -24.13764,-46.90823 -24.14013,-46.90584 -24.14009,-46.90507 -24.14123,-46.90189 -24.14282,-46.90073 -24.14444,-46.89997 -24.14453,-46.89888 -24.14387,-46.89943 -24.14155,-46.89749 -24.14141,-46.89529 -24.13812,-46.89432 -24.13725,-46.8934 -24.13749,-46.89288 -24.13833,-46.89227 -24.13843,-46.8918 -24.13751,-46.88886 -24.13673,-46.88373 -24.13799,-46.88251 -24.13869,-46.88194 -24.13953,-46.88185 -24.14034,-46.88316 -24.14066,-46.88364 -24.14124,-46.88367 -24.14324,-46.88467 -24.14261,-46.88565 -24.14349,-46.88547 -24.14413,-46.88451 -24.14408,-46.88373 -24.14603,-46.88324 -24.14616,-46.88306 -24.14423,-46.88193 -24.14406,-46.88248 -24.1459,-46.88098 -24.14539,-46.87784 -24.14614,-46.874 -24.14746,-46.87256 -24.14872)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'ararau'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Baixio', 'baixio', 'sp-itanhaem-baixio', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79335 -24.18551,-46.79574 -24.18749,-46.79713 -24.18817,-46.79755 -24.18839,-46.79802 -24.18677,-46.79671 -24.18303,-46.79335 -24.18551)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'baixio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Belas Artes', 'belas-artes', 'sp-itanhaem-belas-artes', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81524 -24.19052,-46.81667 -24.18856,-46.81686 -24.18574,-46.81804 -24.18377,-46.81442 -24.18162,-46.81217 -24.181,-46.79635 -24.18124,-46.79802 -24.18677,-46.79755 -24.18839,-46.79911 -24.18914,-46.80093 -24.1889,-46.80198 -24.18898,-46.80456 -24.1901,-46.81219 -24.19476,-46.81652 -24.19693,-46.81753 -24.19613,-46.82202 -24.19548,-46.81616 -24.19255,-46.81583 -24.19313,-46.81364 -24.19207,-46.81564 -24.19113,-46.81524 -24.19052)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'belas-artes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Bopiranga', 'bopiranga', 'sp-itanhaem-bopiranga', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85048 -24.22209,-46.86083 -24.22883,-46.87516 -24.21818,-46.86463 -24.21179,-46.86287 -24.21072,-46.84874 -24.22099,-46.85048 -24.22209)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'bopiranga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Campos Elíseos', 'campos-eliseos', 'sp-itanhaem-campos-eliseos', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.73197 -24.15229,-46.73357 -24.15116,-46.72517 -24.1468,-46.72384 -24.14776,-46.72041 -24.15039,-46.72685 -24.15403,-46.72911 -24.15233,-46.73062 -24.15321,-46.73197 -24.15229)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'campos-eliseos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Centro', 'centro', 'sp-itanhaem-centro', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.77918 -24.17753,-46.77762 -24.1767,-46.77368 -24.17969,-46.7834 -24.18486,-46.78885 -24.18725,-46.789 -24.18829,-46.79502 -24.18925,-46.79615 -24.18917,-46.79752 -24.18848,-46.79574 -24.18749,-46.79024 -24.18307,-46.78736 -24.18195,-46.77918 -24.17753)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Cibratel - Chácaras', 'cibratel-chacaras', 'sp-itanhaem-cibratel-chacaras', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85101 -24.1748,-46.84612 -24.16894,-46.84414 -24.17095,-46.83816 -24.1748,-46.83428 -24.17788,-46.83337 -24.17802,-46.83024 -24.18051,-46.83244 -24.18303,-46.83007 -24.18501,-46.82978 -24.18476,-46.82714 -24.18684,-46.82628 -24.18663,-46.82487 -24.18781,-46.82783 -24.18962,-46.85332 -24.20497,-46.87145 -24.19203,-46.87158 -24.19149,-46.87073 -24.19003,-46.86485 -24.18265,-46.85998 -24.18586,-46.85101 -24.1748)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'cibratel-chacaras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Cibratel I', 'cibratel-i', 'sp-itanhaem-cibratel-i', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81833 -24.19784,-46.81033 -24.19366,-46.80976 -24.19451,-46.80557 -24.19753,-46.80444 -24.19757,-46.8043 -24.19812,-46.80481 -24.20036,-46.80772 -24.20094,-46.80821 -24.20136,-46.8094 -24.20087,-46.81002 -24.20101,-46.81025 -24.20121,-46.81046 -24.20068,-46.81086 -24.20071,-46.81116 -24.20125,-46.8107 -24.20147,-46.81083 -24.20172,-46.81035 -24.20149,-46.81044 -24.20198,-46.81197 -24.20257,-46.81195 -24.20133,-46.81315 -24.20105,-46.81462 -24.20125,-46.82011 -24.20414,-46.82477 -24.20108,-46.81833 -24.19784)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'cibratel-i'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Cibratel II', 'cibratel-ii', 'sp-itanhaem-cibratel-ii', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.82131 -24.19931,-46.82477 -24.20108,-46.82011 -24.20414,-46.838 -24.21455,-46.84318 -24.21078,-46.84346 -24.21046,-46.84289 -24.21017,-46.85098 -24.20435,-46.85154 -24.20391,-46.8258 -24.18839,-46.82185 -24.19493,-46.8226 -24.19529,-46.81753 -24.19613,-46.81652 -24.19693,-46.82131 -24.19931)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'cibratel-ii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Cidade Anchieta', 'cidade-anchieta', 'sp-itanhaem-cidade-anchieta', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78645 -24.17299,-46.78595 -24.17146,-46.78098 -24.17512,-46.78826 -24.17884,-46.78794 -24.17733,-46.78823 -24.17651,-46.78866 -24.17501,-46.79048 -24.17627,-46.79071 -24.17722,-46.79176 -24.17702,-46.79259 -24.17764,-46.79292 -24.17732,-46.79244 -24.17602,-46.78645 -24.17299)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'cidade-anchieta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Corumbá', 'corumba', 'sp-itanhaem-corumba', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81605 -24.18954,-46.81524 -24.19052,-46.81564 -24.19113,-46.81364 -24.19207,-46.81583 -24.19313,-46.81616 -24.19255,-46.82193 -24.19541,-46.8226 -24.19529,-46.82185 -24.19493,-46.82438 -24.19077,-46.8258 -24.18839,-46.81804 -24.18377,-46.81703 -24.18517,-46.81677 -24.18833,-46.81605 -24.18954)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'corumba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'do Rio Acima', 'do-rio-acima', 'sp-itanhaem-do-rio-acima', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79931 -24.13932,-46.79714 -24.13905,-46.79437 -24.1419,-46.79288 -24.14256,-46.78923 -24.14232,-46.78712 -24.14281,-46.78621 -24.14426,-46.78603 -24.14556,-46.7871 -24.14674,-46.78893 -24.14785,-46.7905 -24.14962,-46.79217 -24.15005,-46.79408 -24.14952,-46.79308 -24.14619,-46.79342 -24.14525,-46.79423 -24.14494,-46.7957 -24.14518,-46.79821 -24.14667,-46.7998 -24.14832,-46.80072 -24.15039,-46.80156 -24.15107,-46.80285 -24.15076,-46.80408 -24.14827,-46.80561 -24.14785,-46.80694 -24.14814,-46.80755 -24.14596,-46.80293 -24.14161,-46.80282 -24.14114,-46.80324 -24.14053,-46.80584 -24.14068,-46.80579 -24.13938,-46.80365 -24.13813,-46.80276 -24.13818,-46.80077 -24.13965,-46.79931 -24.13932)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'do-rio-acima'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Gaivota - Interior', 'gaivota-interior', 'sp-itanhaem-gaivota-interior', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.90179 -24.22623,-46.89584 -24.23058,-46.91353 -24.24119,-46.92659 -24.23149,-46.92555 -24.23014,-46.92527 -24.22871,-46.92526 -24.22482,-46.92575 -24.22193,-46.92719 -24.22193,-46.92944 -24.22072,-46.93127 -24.21814,-46.93419 -24.21741,-46.93516 -24.21681,-46.93521 -24.21613,-46.93482 -24.21566,-46.93535 -24.21497,-46.9333 -24.21378,-46.93331 -24.21309,-46.93434 -24.2119,-46.93426 -24.21073,-46.93513 -24.20952,-46.93529 -24.20801,-46.93708 -24.20681,-46.93861 -24.20233,-46.93896 -24.2018,-46.94254 -24.19997,-46.9428 -24.19911,-46.94482 -24.19746,-46.94574 -24.19712,-46.94669 -24.19738,-46.94883 -24.19603,-46.94861 -24.19397,-46.94973 -24.1937,-46.95131 -24.19261,-46.95194 -24.1909,-46.95178 -24.18995,-46.948 -24.192,-46.90179 -24.22623)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'gaivota-interior'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Gaivota - Praia', 'gaivota-praia', 'sp-itanhaem-gaivota-praia', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87831 -24.23986,-46.89763 -24.25292,-46.91305 -24.24155,-46.91353 -24.24119,-46.89235 -24.22851,-46.87885 -24.23857,-46.87776 -24.2395,-46.87831 -24.23986)),((-46.89063 -24.25373,-46.88952 -24.25446,-46.88994 -24.25434,-46.89088 -24.25439,-46.89104 -24.25388,-46.89063 -24.25373)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'gaivota-praia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Guapiranga', 'guapiranga', 'sp-itanhaem-guapiranga', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81535 -24.1788,-46.81557 -24.17825,-46.81339 -24.17625,-46.81055 -24.17654,-46.80898 -24.17546,-46.80739 -24.1729,-46.80658 -24.17232,-46.80438 -24.17181,-46.80078 -24.17263,-46.80326 -24.17463,-46.8035 -24.17568,-46.80191 -24.17729,-46.79977 -24.1781,-46.79716 -24.17931,-46.79635 -24.18058,-46.79635 -24.18124,-46.81217 -24.181,-46.81442 -24.18162,-46.81781 -24.18363,-46.81878 -24.18101,-46.81735 -24.17974,-46.81535 -24.1788)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'guapiranga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Guaraú', 'guarau', 'sp-itanhaem-guarau', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79533 -24.18124,-46.79526 -24.18208,-46.79354 -24.18169,-46.7925 -24.18244,-46.79137 -24.18344,-46.79077 -24.18343,-46.79335 -24.18551,-46.79671 -24.18303,-46.79635 -24.18124,-46.79533 -24.18124)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'guarau'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Guarda Civil', 'guarda-civil', 'sp-itanhaem-guarda-civil', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.77198 -24.17516,-46.77547 -24.17262,-46.76966 -24.16985,-46.76945 -24.17004,-46.76344 -24.17421,-46.76912 -24.17721,-46.77198 -24.17516)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'guarda-civil'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Ivoty', 'ivoty', 'sp-itanhaem-ivoty', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79259 -24.17764,-46.79176 -24.17702,-46.79071 -24.17722,-46.79048 -24.17627,-46.78866 -24.17501,-46.78795 -24.1773,-46.78826 -24.17884,-46.79198 -24.18075,-46.79382 -24.18123,-46.79635 -24.18124,-46.79671 -24.17984,-46.79772 -24.179,-46.79565 -24.179,-46.79292 -24.17732,-46.79259 -24.17764)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'ivoty'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Jamaica - Interior', 'jamaica-interior', 'sp-itanhaem-jamaica-interior', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.9049 -24.22396,-46.94072 -24.19753,-46.9416 -24.19454,-46.94097 -24.19384,-46.94068 -24.19183,-46.93884 -24.18846,-46.94049 -24.18579,-46.94046 -24.185,-46.93906 -24.18188,-46.9373 -24.18013,-46.93638 -24.17832,-46.93556 -24.17798,-46.93376 -24.17824,-46.93165 -24.17375,-46.92983 -24.17314,-46.90633 -24.1898,-46.87047 -24.21531,-46.89584 -24.23058,-46.9049 -24.22396)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'jamaica-interior'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Jamaica - Praia', 'jamaica-praia', 'sp-itanhaem-jamaica-praia', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86643 -24.23238,-46.87776 -24.2395,-46.89235 -24.22851,-46.87795 -24.21987,-46.87516 -24.21818,-46.86083 -24.22883,-46.86643 -24.23238)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'jamaica-praia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Jardim Anchieta', 'jardim-anchieta', 'sp-itanhaem-jardim-anchieta', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.85754 -24.16495,-46.84835 -24.17152,-46.85998 -24.18586,-46.86485 -24.18265,-46.87073 -24.19003,-46.89822 -24.17038,-46.89694 -24.169,-46.89617 -24.16617,-46.89545 -24.1655,-46.89454 -24.16359,-46.89374 -24.16257,-46.89253 -24.162,-46.89179 -24.16022,-46.89 -24.15988,-46.88932 -24.1585,-46.88845 -24.15803,-46.88725 -24.15813,-46.88657 -24.15752,-46.88704 -24.15665,-46.88656 -24.15619,-46.8871 -24.15568,-46.88664 -24.15413,-46.88669 -24.15372,-46.88548 -24.15289,-46.8847 -24.15179,-46.88316 -24.1512,-46.88153 -24.15,-46.87992 -24.14997,-46.88019 -24.15196,-46.87972 -24.15244,-46.87624 -24.15118,-46.87705 -24.15065,-46.87529 -24.14912,-46.87256 -24.14872,-46.87259 -24.15022,-46.87153 -24.15207,-46.87146 -24.15397,-46.87098 -24.15507,-46.8703 -24.15476,-46.87025 -24.15344,-46.86965 -24.15302,-46.86917 -24.15315,-46.86835 -24.15431,-46.86591 -24.15557,-46.86385 -24.16053,-46.86221 -24.15873,-46.86061 -24.15978,-46.86103 -24.16039,-46.85691 -24.16337,-46.85799 -24.16463,-46.85754 -24.16495)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'jardim-anchieta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Jardim Coronel', 'jardim-coronel', 'sp-itanhaem-jardim-coronel', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.82277 -24.16435,-46.82278 -24.16522,-46.82227 -24.16558,-46.8228 -24.16666,-46.82586 -24.16735,-46.82532 -24.16815,-46.82581 -24.16887,-46.82539 -24.16961,-46.82582 -24.17066,-46.83 -24.17114,-46.83304 -24.17219,-46.83362 -24.17167,-46.83493 -24.17147,-46.83527 -24.17228,-46.8366 -24.17323,-46.83703 -24.17464,-46.83816 -24.1748,-46.84414 -24.17095,-46.84615 -24.16893,-46.84835 -24.17152,-46.85799 -24.16463,-46.85691 -24.16337,-46.86103 -24.16039,-46.86061 -24.15978,-46.86221 -24.15873,-46.86385 -24.16053,-46.86591 -24.15557,-46.86749 -24.15464,-46.86656 -24.15455,-46.86581 -24.15364,-46.86795 -24.15301,-46.86743 -24.15231,-46.86549 -24.1516,-46.86358 -24.14832,-46.86304 -24.1453,-46.86374 -24.14167,-46.8592 -24.13563,-46.85377 -24.13336,-46.85306 -24.13351,-46.85226 -24.13446,-46.84929 -24.13531,-46.84906 -24.13605,-46.84967 -24.13687,-46.85049 -24.14062,-46.85037 -24.14163,-46.84986 -24.14189,-46.84848 -24.14089,-46.84776 -24.14091,-46.84702 -24.1429,-46.84459 -24.14362,-46.84328 -24.14442,-46.8446 -24.14661,-46.84465 -24.14728,-46.84369 -24.14813,-46.84285 -24.1498,-46.84206 -24.15,-46.84154 -24.14771,-46.83966 -24.14817,-46.83857 -24.14804,-46.83745 -24.14729,-46.83794 -24.14677,-46.84013 -24.14615,-46.83712 -24.14395,-46.83815 -24.14109,-46.82857 -24.13726,-46.82423 -24.13668,-46.82269 -24.13737,-46.82198 -24.13833,-46.82289 -24.13992,-46.82259 -24.14103,-46.82211 -24.14136,-46.82175 -24.14129,-46.82037 -24.13908,-46.81987 -24.13901,-46.8194 -24.13926,-46.81854 -24.1411,-46.81772 -24.14173,-46.81418 -24.14291,-46.81282 -24.14444,-46.8124 -24.14461,-46.81065 -24.14378,-46.80781 -24.14401,-46.80772 -24.14446,-46.8094 -24.14549,-46.81027 -24.14675,-46.80988 -24.14721,-46.80755 -24.14596,-46.80683 -24.1487,-46.80693 -24.15279,-46.80652 -24.15407,-46.80516 -24.15546,-46.80434 -24.15596,-46.80227 -24.15414,-46.8019 -24.1529,-46.80114 -24.15217,-46.79982 -24.15204,-46.79878 -24.15278,-46.79846 -24.15405,-46.79877 -24.15468,-46.80184 -24.15497,-46.80368 -24.15644,-46.80313 -24.15809,-46.80329 -24.15861,-46.80488 -24.16018,-46.80494 -24.15919,-46.80662 -24.15876,-46.80823 -24.15766,-46.80892 -24.15637,-46.81074 -24.15613,-46.81122 -24.15675,-46.811 -24.15716,-46.81172 -24.15791,-46.81347 -24.15657,-46.81394 -24.15503,-46.81498 -24.15475,-46.81691 -24.15586,-46.81811 -24.15715,-46.81796 -24.15756,-46.8188 -24.15906,-46.81839 -24.16342,-46.81926 -24.16317,-46.821 -24.16413,-46.82201 -24.16378,-46.82277 -24.16435)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'jardim-coronel'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Jardim Suarão - Interior', 'jardim-suarao-interior', 'sp-itanhaem-jardim-suarao-interior', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.73568 -24.15226,-46.75861 -24.1641,-46.7596 -24.16246,-46.75938 -24.16234,-46.77812 -24.14875,-46.77648 -24.14403,-46.77307 -24.14115,-46.76822 -24.13848,-46.76622 -24.13823,-46.76355 -24.13871,-46.76162 -24.13856,-46.75739 -24.13602,-46.7547 -24.13549,-46.75013 -24.13549,-46.74497 -24.1345,-46.74157 -24.1345,-46.73711 -24.13379,-46.73467 -24.13257,-46.7332 -24.13003,-46.7329 -24.12782,-46.73376 -24.12376,-46.73164 -24.12219,-46.73099 -24.12244,-46.73018 -24.12372,-46.73037 -24.12587,-46.72916 -24.12753,-46.73053 -24.13044,-46.72972 -24.13325,-46.72812 -24.13431,-46.7268 -24.13637,-46.72788 -24.13748,-46.72991 -24.1384,-46.73112 -24.14069,-46.73201 -24.14053,-46.73295 -24.14107,-46.73511 -24.13998,-46.73693 -24.14102,-46.74084 -24.14152,-46.74315 -24.1407,-46.7448 -24.14076,-46.74782 -24.1417,-46.74944 -24.14153,-46.74737 -24.14311,-46.74751 -24.1433,-46.73501 -24.15191,-46.73568 -24.15226)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'jardim-suarao-interior'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Jardim Suarão - Praia', 'jardim-suarao-praia', 'sp-itanhaem-jardim-suarao-praia', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.73759 -24.15325,-46.73357 -24.15116,-46.73062 -24.15321,-46.72911 -24.15233,-46.72685 -24.15403,-46.74556 -24.16451,-46.7458 -24.16413,-46.74892 -24.15912,-46.73759 -24.15325)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'jardim-suarao-praia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Laranjeiras', 'laranjeiras', 'sp-itanhaem-laranjeiras', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78304 -24.17361,-46.78595 -24.17146,-46.78415 -24.16628,-46.78116 -24.16824,-46.78011 -24.16749,-46.77747 -24.16961,-46.77474 -24.17229,-46.78098 -24.17512,-46.78304 -24.17361)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'laranjeiras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Loty', 'loty', 'sp-itanhaem-loty', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.72647 -24.13612,-46.72517 -24.1323,-46.71371 -24.14086,-46.72517 -24.1468,-46.73308 -24.14106,-46.73198 -24.14052,-46.73121 -24.14074,-46.72991 -24.1384,-46.72795 -24.1376,-46.72647 -24.13612)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'loty'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Marrocos', 'marrocos', 'sp-itanhaem-marrocos', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.71243 -24.14179,-46.70939 -24.14414,-46.72041 -24.15039,-46.72384 -24.14776,-46.72517 -24.1468,-46.71371 -24.14086,-46.71243 -24.14179)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'marrocos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Mosteiro', 'mosteiro', 'sp-itanhaem-mosteiro', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79031 -24.1799,-46.78514 -24.17722,-46.7877 -24.18209,-46.79017 -24.18303,-46.79137 -24.18344,-46.79326 -24.18177,-46.79526 -24.18208,-46.79535 -24.18178,-46.79533 -24.18124,-46.79304 -24.1811,-46.79031 -24.1799)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'mosteiro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Nossa Senhora do Sion', 'nossa-senhora-do-sion', 'sp-itanhaem-nossa-senhora-do-sion', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76499 -24.16367,-46.77959 -24.15313,-46.77812 -24.14875,-46.76739 -24.15658,-46.75938 -24.16234,-46.7596 -24.16246,-46.75861 -24.1641,-46.76198 -24.16586,-46.76499 -24.16367)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'nossa-senhora-do-sion'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Nova Itanhaém - Interior', 'nova-itanhaem-interior', 'sp-itanhaem-nova-itanhaem-interior', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.77567 -24.16488,-46.78208 -24.16027,-46.77959 -24.15313,-46.76709 -24.16219,-46.76198 -24.16586,-46.76915 -24.16958,-46.77567 -24.16488)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'nova-itanhaem-interior'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Nova Itanhaém - Praia', 'nova-itanhaem-praia', 'sp-itanhaem-nova-itanhaem-praia', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76755 -24.17134,-46.76966 -24.16985,-46.7601 -24.16487,-46.75851 -24.16627,-46.75612 -24.17022,-46.76344 -24.17421,-46.76755 -24.17134)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'nova-itanhaem-praia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Oásis', 'oasis', 'sp-itanhaem-oasis', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78415 -24.16628,-46.78651 -24.17319,-46.79244 -24.17602,-46.79296 -24.17748,-46.7947 -24.1785,-46.79565 -24.179,-46.79772 -24.179,-46.80166 -24.17744,-46.80305 -24.17646,-46.8035 -24.17568,-46.80339 -24.17483,-46.80078 -24.17263,-46.80341 -24.16937,-46.80464 -24.16679,-46.80521 -24.1607,-46.80329 -24.15861,-46.80313 -24.15809,-46.80368 -24.15644,-46.80184 -24.15497,-46.79877 -24.15468,-46.79848 -24.15355,-46.79941 -24.15216,-46.80114 -24.15217,-46.8019 -24.1529,-46.80227 -24.15414,-46.80434 -24.15596,-46.80516 -24.15546,-46.80652 -24.15407,-46.80693 -24.15279,-46.80694 -24.14814,-46.80561 -24.14785,-46.80408 -24.14827,-46.80285 -24.15076,-46.80156 -24.15107,-46.80072 -24.15039,-46.7998 -24.14832,-46.79821 -24.14667,-46.7957 -24.14518,-46.79423 -24.14494,-46.79342 -24.14525,-46.79308 -24.14619,-46.79412 -24.14926,-46.7939 -24.15005,-46.78538 -24.15648,-46.78511 -24.16201,-46.78319 -24.16346,-46.78323 -24.16443,-46.78011 -24.16749,-46.78116 -24.16824,-46.78415 -24.16628)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'oasis'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Praia dos Sonhos', 'praia-dos-sonhos', 'sp-itanhaem-praia-dos-sonhos', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80618 -24.19105,-46.80165 -24.18889,-46.79911 -24.18914,-46.79755 -24.18839,-46.79717 -24.18885,-46.79502 -24.18925,-46.789 -24.18829,-46.78911 -24.18902,-46.78967 -24.1891,-46.79092 -24.19052,-46.79284 -24.19143,-46.79389 -24.19388,-46.79562 -24.19486,-46.79493 -24.19412,-46.79521 -24.19428,-46.79518 -24.19376,-46.79587 -24.19361,-46.79968 -24.19478,-46.80117 -24.19591,-46.80108 -24.1969,-46.80185 -24.19696,-46.80161 -24.19755,-46.80355 -24.19838,-46.8043 -24.19812,-46.80472 -24.19741,-46.80557 -24.19753,-46.80976 -24.19451,-46.81033 -24.19366,-46.80618 -24.19105)),((-46.79296 -24.1938,-46.79206 -24.19408,-46.7916 -24.19482,-46.79245 -24.19523,-46.79325 -24.1945,-46.7933 -24.19373,-46.79296 -24.1938)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'praia-dos-sonhos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Raminho', 'raminho', 'sp-itanhaem-raminho', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.73678 -24.10664,-46.73652 -24.10756,-46.7359 -24.10779,-46.73554 -24.10868,-46.7346 -24.10894,-46.73391 -24.10843,-46.73217 -24.10886,-46.73142 -24.10975,-46.73163 -24.11046,-46.73125 -24.1108,-46.73206 -24.11127,-46.73239 -24.11216,-46.73175 -24.11373,-46.73027 -24.11434,-46.72961 -24.11403,-46.72852 -24.11636,-46.72689 -24.11716,-46.72799 -24.11987,-46.72695 -24.12109,-46.7284 -24.1236,-46.72903 -24.12371,-46.72914 -24.1241,-46.72804 -24.1249,-46.72702 -24.12974,-46.72665 -24.13046,-46.72572 -24.13103,-46.72579 -24.1319,-46.72517 -24.1323,-46.7268 -24.13637,-46.72812 -24.13431,-46.72972 -24.13325,-46.73053 -24.13044,-46.72916 -24.12753,-46.73037 -24.12587,-46.73003 -24.1241,-46.73099 -24.12244,-46.732 -24.12236,-46.73376 -24.12376,-46.73608 -24.1236,-46.73758 -24.12286,-46.73935 -24.12349,-46.74294 -24.12288,-46.74389 -24.12202,-46.7439 -24.12092,-46.74552 -24.11972,-46.74735 -24.11738,-46.74785 -24.11526,-46.75031 -24.1137,-46.75062 -24.11201,-46.75356 -24.11254,-46.75386 -24.11223,-46.75411 -24.11154,-46.75365 -24.11041,-46.75471 -24.10952,-46.75512 -24.1079,-46.7572 -24.10637,-46.75809 -24.1051,-46.75811 -24.10389,-46.75929 -24.10217,-46.76274 -24.10141,-46.76332 -24.10176,-46.76394 -24.10092,-46.76315 -24.09964,-46.76222 -24.09939,-46.76255 -24.09899,-46.76191 -24.09745,-46.76098 -24.09719,-46.7602 -24.09844,-46.75962 -24.09802,-46.7599 -24.09729,-46.75865 -24.09779,-46.75784 -24.09768,-46.75817 -24.09851,-46.75639 -24.09916,-46.75642 -24.10067,-46.75567 -24.09967,-46.75463 -24.10172,-46.75365 -24.10048,-46.75355 -24.10156,-46.752 -24.10111,-46.74992 -24.10198,-46.74947 -24.10236,-46.74941 -24.1041,-46.74774 -24.10345,-46.74708 -24.10394,-46.74661 -24.10327,-46.74436 -24.10461,-46.74378 -24.10375,-46.74376 -24.10472,-46.74316 -24.10489,-46.74174 -24.10435,-46.74142 -24.10375,-46.74095 -24.10387,-46.74096 -24.10458,-46.73975 -24.10403,-46.74023 -24.10364,-46.73913 -24.10269,-46.73944 -24.10477,-46.74004 -24.10524,-46.74017 -24.10612,-46.7384 -24.10579,-46.73825 -24.10647,-46.73712 -24.10693,-46.73678 -24.10664)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'raminho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'Sabaúna', 'sabauna', 'sp-itanhaem-sabauna', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.82978 -24.18476,-46.83007 -24.18501,-46.83244 -24.18303,-46.83024 -24.18051,-46.8311 -24.1799,-46.82825 -24.17656,-46.82374 -24.17971,-46.82207 -24.18025,-46.82004 -24.18044,-46.81878 -24.18101,-46.81781 -24.18363,-46.82487 -24.18781,-46.82628 -24.18663,-46.82714 -24.18684,-46.82978 -24.18476)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'sabauna'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Itanhaém', 'itanhaem', 'São Fernando', 'sao-fernando', 'sp-itanhaem-sao-fernando', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'itanhaem', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86076 -24.20945,-46.87047 -24.21531,-46.92099 -24.17942,-46.92983 -24.17314,-46.92958 -24.17275,-46.92998 -24.1672,-46.9287 -24.16564,-46.9135 -24.15792,-46.89822 -24.17038,-46.87073 -24.19003,-46.87158 -24.19149,-46.87145 -24.19203,-46.85332 -24.20497,-46.86076 -24.20945)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'itanhaem' AND n.slug = 'sao-fernando'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;
COMMIT;
