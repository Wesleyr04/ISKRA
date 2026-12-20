-- =============================================================================
-- ISKRA v4.4 — Bairros IBGE CD2022 (SP) · Lote 02
-- Pré-requisito: migration 202612200004_iskra_v4_territory_boundaries_uniqueness.sql
-- Idempotente (ON CONFLICT) · PostGIS qualificado em `extensions` · EPSG:4326
-- =============================================================================

BEGIN;
INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Residencial Vitória', 'residencial-vitoria', 'sp-boituva-residencial-vitoria', true, 51)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.65544 -23.29188,-47.65613 -23.29311,-47.65629 -23.29547,-47.65688 -23.29475,-47.65802 -23.29444,-47.66083 -23.29555,-47.6619 -23.29579,-47.66128 -23.29068,-47.65544 -23.29188)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'residencial-vitoria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'São José de Boituva', 'sao-jose-de-boituva', 'sp-boituva-sao-jose-de-boituva', true, 52)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.72077 -23.30967,-47.72198 -23.31087,-47.72286 -23.31107,-47.72364 -23.31119,-47.72381 -23.3107,-47.72646 -23.30865,-47.72666 -23.30777,-47.72278 -23.30384,-47.72077 -23.30967)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'sao-jose-de-boituva'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Terras de Santa Cruz', 'terras-de-santa-cruz', 'sp-boituva-terras-de-santa-cruz', true, 53)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.68683 -23.2818,-47.685 -23.2831,-47.68234 -23.28824,-47.69019 -23.29109,-47.69688 -23.27744,-47.69472 -23.27654,-47.69385 -23.27619,-47.69277 -23.27717,-47.69226 -23.27871,-47.68815 -23.28071,-47.68683 -23.2818)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'terras-de-santa-cruz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Terras de São Francisco', 'terras-de-sao-francisco', 'sp-boituva-terras-de-sao-francisco', true, 54)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.76134 -23.28495,-47.76069 -23.28684,-47.76681 -23.28579,-47.76987 -23.28528,-47.76898 -23.28477,-47.76636 -23.28501,-47.76433 -23.28429,-47.762 -23.28442,-47.76134 -23.28495)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'terras-de-sao-francisco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Vila Nossa Senhora Aparecida', 'vila-nossa-senhora-aparecida', 'sp-boituva-vila-nossa-senhora-aparecida', true, 55)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.66475 -23.28543,-47.66573 -23.28226,-47.66455 -23.28205,-47.6602 -23.28287,-47.66047 -23.28414,-47.66059 -23.28476,-47.66139 -23.28462,-47.66152 -23.2868,-47.66345 -23.2871,-47.66475 -23.28543)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'vila-nossa-senhora-aparecida'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Vitassay', 'vitassay', 'sp-boituva-vitassay', true, 56)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.68124 -23.3034,-47.68092 -23.30059,-47.67841 -23.29791,-47.6639 -23.30193,-47.6589 -23.30402,-47.6574 -23.3049,-47.65995 -23.31428,-47.66375 -23.31309,-47.66725 -23.31307,-47.67068 -23.31129,-47.67238 -23.31277,-47.67251 -23.31537,-47.67428 -23.31605,-47.67611 -23.31479,-47.67608 -23.3137,-47.67932 -23.31226,-47.67944 -23.31043,-47.68107 -23.30674,-47.68153 -23.30671,-47.68124 -23.3034)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'vitassay'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Boituva', 'boituva', 'Vivendas do Parque', 'vivendas-do-parque', 'sp-boituva-vivendas-do-parque', true, 57)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'boituva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.64933 -23.30323,-47.6537 -23.30259,-47.65431 -23.29982,-47.65375 -23.29972,-47.65373 -23.29927,-47.64992 -23.29878,-47.64933 -23.30323)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'boituva' AND n.slug = 'vivendas-do-parque'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Bom Jesus dos Perdões (3507100) — 15 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'bom-jesus-dos-perdoes', 'Bom Jesus dos Perdões', '/maps/sp-bom-jesus-dos-perdoes.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bom Jesus dos Perdões', 'bom-jesus-dos-perdoes', 'Alpes de Bom Jesus', 'alpes-de-bom-jesus', 'sp-bom-jesus-dos-perdoes-alpes-de-bom-jesus', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bom-jesus-dos-perdoes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.44252 -23.15227,-46.43646 -23.15138,-46.43551 -23.15184,-46.43367 -23.15336,-46.43284 -23.15518,-46.43329 -23.15787,-46.43456 -23.15941,-46.43465 -23.16008,-46.43717 -23.15993,-46.43982 -23.16068,-46.44133 -23.15994,-46.44288 -23.15991,-46.44403 -23.16038,-46.44479 -23.16133,-46.44587 -23.16159,-46.44636 -23.16059,-46.44594 -23.15992,-46.44616 -23.15965,-46.44657 -23.15885,-46.44631 -23.15817,-46.44685 -23.15747,-46.44738 -23.15749,-46.44721 -23.15651,-46.4484 -23.15663,-46.44799 -23.15545,-46.44722 -23.15552,-46.44706 -23.15435,-46.44581 -23.15514,-46.4428 -23.15414,-46.44252 -23.15227)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bom-jesus-dos-perdoes' AND n.slug = 'alpes-de-bom-jesus'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bom Jesus dos Perdões', 'bom-jesus-dos-perdoes', 'Centro', 'centro', 'sp-bom-jesus-dos-perdoes-centro', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bom-jesus-dos-perdoes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46343 -23.13716,-46.46358 -23.13696,-46.46604 -23.1387,-46.46649 -23.13815,-46.46587 -23.13633,-46.46857 -23.13719,-46.46813 -23.13536,-46.46724 -23.1338,-46.4671 -23.13349,-46.4677 -23.13274,-46.46661 -23.13316,-46.46362 -23.13064,-46.46349 -23.13011,-46.46125 -23.13303,-46.46245 -23.13381,-46.46182 -23.13459,-46.46367 -23.13585,-46.46332 -23.1363,-46.46201 -23.13644,-46.4614 -23.13972,-46.46343 -23.13716)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bom-jesus-dos-perdoes' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bom Jesus dos Perdões', 'bom-jesus-dos-perdoes', 'Cidade Nova', 'cidade-nova', 'sp-bom-jesus-dos-perdoes-cidade-nova', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bom-jesus-dos-perdoes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46476 -23.14427,-46.46461 -23.1425,-46.46759 -23.14134,-46.46649 -23.13815,-46.46604 -23.1387,-46.46358 -23.13696,-46.4614 -23.13972,-46.4613 -23.13948,-46.4593 -23.14422,-46.46109 -23.14467,-46.46285 -23.14688,-46.46424 -23.14739,-46.466 -23.15146,-46.46695 -23.15101,-46.46661 -23.15059,-46.46787 -23.15063,-46.46476 -23.14427)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bom-jesus-dos-perdoes' AND n.slug = 'cidade-nova'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bom Jesus dos Perdões', 'bom-jesus-dos-perdoes', 'Distrito Industrial', 'distrito-industrial', 'sp-bom-jesus-dos-perdoes-distrito-industrial', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bom-jesus-dos-perdoes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45939 -23.14662,-46.45932 -23.14405,-46.46028 -23.14177,-46.45784 -23.1413,-46.45618 -23.14534,-46.45432 -23.1457,-46.4541 -23.14781,-46.45359 -23.14782,-46.4537 -23.14725,-46.45238 -23.14732,-46.45199 -23.14904,-46.45035 -23.1503,-46.45085 -23.15048,-46.45026 -23.15122,-46.44971 -23.15054,-46.44921 -23.15124,-46.44851 -23.15061,-46.44822 -23.15078,-46.44863 -23.15134,-46.44783 -23.15101,-46.44796 -23.15237,-46.44737 -23.15252,-46.44796 -23.1531,-46.44681 -23.15359,-46.4468 -23.15418,-46.44733 -23.15491,-46.44716 -23.15545,-46.44799 -23.15545,-46.44841 -23.15658,-46.44721 -23.15651,-46.44738 -23.15749,-46.44685 -23.15747,-46.44631 -23.15817,-46.44657 -23.15885,-46.44594 -23.15992,-46.44636 -23.16059,-46.44592 -23.16213,-46.44703 -23.16284,-46.45006 -23.1581,-46.45055 -23.15833,-46.45256 -23.15543,-46.45704 -23.15191,-46.45912 -23.14886,-46.45939 -23.14662)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bom-jesus-dos-perdoes' AND n.slug = 'distrito-industrial'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bom Jesus dos Perdões', 'bom-jesus-dos-perdoes', 'Guaxinduva', 'guaxinduva', 'sp-bom-jesus-dos-perdoes-guaxinduva', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bom-jesus-dos-perdoes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45743 -23.14229,-46.46125 -23.13303,-46.46273 -23.13082,-46.4736 -23.12118,-46.47731 -23.11856,-46.48075 -23.11666,-46.48598 -23.11519,-46.48847 -23.11409,-46.48726 -23.11278,-46.48723 -23.1119,-46.48766 -23.11134,-46.48629 -23.1113,-46.48549 -23.11234,-46.48483 -23.11204,-46.48358 -23.11292,-46.48233 -23.1121,-46.4806 -23.11205,-46.48006 -23.11164,-46.47979 -23.11231,-46.47916 -23.11263,-46.47929 -23.11305,-46.47976 -23.11292,-46.47934 -23.11451,-46.47704 -23.11464,-46.47721 -23.11564,-46.47669 -23.11646,-46.47699 -23.11739,-46.47668 -23.11798,-46.47528 -23.11837,-46.47456 -23.1193,-46.47375 -23.11949,-46.47332 -23.11916,-46.47246 -23.11978,-46.47278 -23.11757,-46.47146 -23.11817,-46.47202 -23.11845,-46.47061 -23.11918,-46.47082 -23.11965,-46.47127 -23.11904,-46.47145 -23.11986,-46.46987 -23.11958,-46.46901 -23.12,-46.46929 -23.1195,-46.46784 -23.11895,-46.46825 -23.11985,-46.46738 -23.12003,-46.46727 -23.12056,-46.4663 -23.12088,-46.46657 -23.1215,-46.46619 -23.12209,-46.46581 -23.12183,-46.46512 -23.12276,-46.46615 -23.12341,-46.46504 -23.12348,-46.46568 -23.124,-46.46517 -23.12484,-46.466 -23.1246,-46.46551 -23.12525,-46.46588 -23.12551,-46.46554 -23.12657,-46.46633 -23.12615,-46.46676 -23.12642,-46.46588 -23.12728,-46.46539 -23.12685,-46.46415 -23.12779,-46.46345 -23.12769,-46.46353 -23.1295,-46.46322 -23.12971,-46.46168 -23.12933,-46.46143 -23.13026,-46.46111 -23.13024,-46.46105 -23.12958,-46.46087 -23.13011,-46.46052 -23.13009,-46.45981 -23.1295,-46.46054 -23.12954,-46.45977 -23.12819,-46.45902 -23.12815,-46.45866 -23.12755,-46.45766 -23.12884,-46.45465 -23.12931,-46.45408 -23.13041,-46.45326 -23.13104,-46.45419 -23.13127,-46.45354 -23.13131,-46.45399 -23.13168,-46.45296 -23.13215,-46.45359 -23.13234,-46.45318 -23.13253,-46.45363 -23.13293,-46.45208 -23.13381,-46.45275 -23.13407,-46.4522 -23.1347,-46.45301 -23.13485,-46.45359 -23.13552,-46.45256 -23.13617,-46.45323 -23.13601,-46.45349 -23.13637,-46.45321 -23.13699,-46.45283 -23.13642,-46.45275 -23.13703,-46.45132 -23.13815,-46.45073 -23.1392,-46.451 -23.13965,-46.45173 -23.13942,-46.45204 -23.13996,-46.45119 -23.1399,-46.45068 -23.14081,-46.4512 -23.14116,-46.45101 -23.14205,-46.45246 -23.14103,-46.45231 -23.14177,-46.45146 -23.14233,-46.45222 -23.14206,-46.45177 -23.14259,-46.45266 -23.14313,-46.45339 -23.14288,-46.45263 -23.14386,-46.45347 -23.14345,-46.45301 -23.14399,-46.45357 -23.1442,-46.45341 -23.14479,-46.45379 -23.14493,-46.454 -23.14451,-46.45463 -23.14563,-46.45618 -23.14534,-46.45743 -23.14229)),((-46.45379 -23.12246,-46.4533 -23.12301,-46.45338 -23.12346,-46.45564 -23.12466,-46.45733 -23.12259,-46.45883 -23.12368,-46.46037 -23.1225,-46.45713 -23.11998,-46.45379 -23.12246)),((-46.4539 -23.11177,-46.45237 -23.11486,-46.45311 -23.11699,-46.45383 -23.11791,-46.45534 -23.1191,-46.45778 -23.11676,-46.45859 -23.11663,-46.45855 -23.1157,-46.45895 -23.11487,-46.4539 -23.11177)),((-46.45432 -23.12891,-46.45151 -23.12696,-46.44959 -23.13055,-46.44893 -23.13113,-46.44845 -23.13148,-46.44955 -23.13273,-46.45125 -23.13253,-46.45432 -23.12891)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bom-jesus-dos-perdoes' AND n.slug = 'guaxinduva'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bom Jesus dos Perdões', 'bom-jesus-dos-perdoes', 'Jardim Bela Vista', 'jardim-bela-vista', 'sp-bom-jesus-dos-perdoes-jardim-bela-vista', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bom-jesus-dos-perdoes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4705 -23.13164,-46.47215 -23.13093,-46.47375 -23.12966,-46.46922 -23.12746,-46.47019 -23.12663,-46.47184 -23.12295,-46.46349 -23.13011,-46.46362 -23.13064,-46.46661 -23.13316,-46.46874 -23.13183,-46.4705 -23.13164)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bom-jesus-dos-perdoes' AND n.slug = 'jardim-bela-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bom Jesus dos Perdões', 'bom-jesus-dos-perdoes', 'Jardim Conforto', 'jardim-conforto', 'sp-bom-jesus-dos-perdoes-jardim-conforto', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bom-jesus-dos-perdoes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46649 -23.13815,-46.46847 -23.14317,-46.47064 -23.14411,-46.47442 -23.14222,-46.47463 -23.13877,-46.47421 -23.13799,-46.47189 -23.13692,-46.46924 -23.13683,-46.46883 -23.13724,-46.46587 -23.13633,-46.46649 -23.13815)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bom-jesus-dos-perdoes' AND n.slug = 'jardim-conforto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bom Jesus dos Perdões', 'bom-jesus-dos-perdoes', 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'sp-bom-jesus-dos-perdoes-jardim-das-palmeiras', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bom-jesus-dos-perdoes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.47465 -23.13691,-46.47558 -23.13381,-46.46944 -23.13249,-46.46862 -23.13188,-46.4671 -23.13349,-46.46813 -23.13536,-46.46824 -23.13641,-46.46857 -23.13719,-46.46924 -23.13683,-46.47176 -23.13689,-46.47431 -23.13807,-46.47465 -23.13691)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bom-jesus-dos-perdoes' AND n.slug = 'jardim-das-palmeiras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bom Jesus dos Perdões', 'bom-jesus-dos-perdoes', 'Jardim Palmas', 'jardim-palmas', 'sp-bom-jesus-dos-perdoes-jardim-palmas', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bom-jesus-dos-perdoes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.47128 -23.12845,-46.47375 -23.12966,-46.47679 -23.12805,-46.47486 -23.12739,-46.47036 -23.12622,-46.46922 -23.12746,-46.47128 -23.12845)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bom-jesus-dos-perdoes' AND n.slug = 'jardim-palmas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bom Jesus dos Perdões', 'bom-jesus-dos-perdoes', 'Jardim Real', 'jardim-real', 'sp-bom-jesus-dos-perdoes-jardim-real', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bom-jesus-dos-perdoes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46686 -23.14437,-46.46905 -23.14427,-46.46759 -23.14134,-46.46674 -23.14168,-46.46461 -23.1425,-46.46506 -23.14509,-46.46686 -23.14437)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bom-jesus-dos-perdoes' AND n.slug = 'jardim-real'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bom Jesus dos Perdões', 'bom-jesus-dos-perdoes', 'Laranja Azeda', 'laranja-azeda', 'sp-bom-jesus-dos-perdoes-laranja-azeda', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bom-jesus-dos-perdoes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48337 -23.12386,-46.48489 -23.12297,-46.48695 -23.12338,-46.48901 -23.12249,-46.49192 -23.12333,-46.49506 -23.12238,-46.49412 -23.12178,-46.49338 -23.11973,-46.49233 -23.11885,-46.49141 -23.11695,-46.48862 -23.11544,-46.48829 -23.11496,-46.48847 -23.11409,-46.48598 -23.11519,-46.48075 -23.11666,-46.47817 -23.11802,-46.47862 -23.1205,-46.47725 -23.12407,-46.47873 -23.12485,-46.4792 -23.1256,-46.48003 -23.12582,-46.48276 -23.12461,-46.48337 -23.12386)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bom-jesus-dos-perdoes' AND n.slug = 'laranja-azeda'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bom Jesus dos Perdões', 'bom-jesus-dos-perdoes', 'Parque das Hortências', 'parque-das-hortencias', 'sp-bom-jesus-dos-perdoes-parque-das-hortencias', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bom-jesus-dos-perdoes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.47684 -23.128,-46.48003 -23.12582,-46.4792 -23.1256,-46.47873 -23.12485,-46.47721 -23.12398,-46.47862 -23.1205,-46.47832 -23.11825,-46.47817 -23.11802,-46.47483 -23.12022,-46.47205 -23.12251,-46.47036 -23.12622,-46.47684 -23.128)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bom-jesus-dos-perdoes' AND n.slug = 'parque-das-hortencias'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bom Jesus dos Perdões', 'bom-jesus-dos-perdoes', 'Serra Negra', 'serra-negra', 'sp-bom-jesus-dos-perdoes-serra-negra', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bom-jesus-dos-perdoes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46466 -23.17218,-46.46457 -23.16525,-46.45918 -23.16513,-46.45467 -23.16388,-46.45344 -23.16402,-46.4511 -23.16445,-46.4517 -23.16558,-46.45104 -23.16813,-46.45171 -23.16892,-46.45256 -23.17278,-46.46466 -23.17218)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bom-jesus-dos-perdoes' AND n.slug = 'serra-negra'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bom Jesus dos Perdões', 'bom-jesus-dos-perdoes', 'Vila Operária', 'vila-operaria', 'sp-bom-jesus-dos-perdoes-vila-operaria', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bom-jesus-dos-perdoes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46944 -23.14794,-46.46958 -23.14845,-46.47046 -23.14792,-46.47216 -23.14868,-46.47422 -23.14712,-46.47493 -23.14735,-46.47601 -23.1446,-46.47515 -23.14372,-46.47452 -23.14225,-46.47298 -23.14281,-46.47064 -23.14411,-46.46847 -23.14317,-46.46905 -23.14427,-46.46686 -23.14437,-46.46506 -23.14509,-46.46651 -23.14742,-46.46787 -23.15063,-46.46944 -23.14794)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bom-jesus-dos-perdoes' AND n.slug = 'vila-operaria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bom Jesus dos Perdões', 'bom-jesus-dos-perdoes', 'Vila São José', 'vila-sao-jose', 'sp-bom-jesus-dos-perdoes-vila-sao-jose', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'bom-jesus-dos-perdoes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4613 -23.13948,-46.46191 -23.1381,-46.46201 -23.13644,-46.46332 -23.1363,-46.46367 -23.13585,-46.46182 -23.13459,-46.46245 -23.13381,-46.46125 -23.13303,-46.46097 -23.13367,-46.45784 -23.1413,-46.46028 -23.14177,-46.4613 -23.13948)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'bom-jesus-dos-perdoes' AND n.slug = 'vila-sao-jose'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Botucatu (3507506) — 98 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'botucatu', 'Botucatu', '/maps/sp-botucatu.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Alto', 'alto', 'sp-botucatu-alto', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43038 -22.88718,-48.43832 -22.88678,-48.43902 -22.88531,-48.43897 -22.8845,-48.43787 -22.88387,-48.43595 -22.8837,-48.43115 -22.88444,-48.43106 -22.88342,-48.42916 -22.88354,-48.42926 -22.88481,-48.42712 -22.88404,-48.42725 -22.88579,-48.42892 -22.88941,-48.4296 -22.88922,-48.42941 -22.88795,-48.43038 -22.88718)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'alto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Anhumas - Estação Cezar Neto', 'anhumas-estacao-cezar-neto', 'sp-botucatu-anhumas-estacao-cezar-neto', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.29643 -22.94356,-48.30285 -22.94253,-48.30197 -22.94188,-48.30168 -22.93737,-48.3028 -22.93694,-48.29841 -22.93438,-48.29551 -22.93864,-48.29498 -22.94088,-48.29644 -22.94211,-48.29643 -22.94356)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'anhumas-estacao-cezar-neto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Boa Vista', 'boa-vista', 'sp-botucatu-boa-vista', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43213 -22.88436,-48.43701 -22.88366,-48.43897 -22.8845,-48.4391 -22.88295,-48.43697 -22.88309,-48.43687 -22.8813,-48.4368 -22.88037,-48.43569 -22.88022,-48.4327 -22.8778,-48.4328 -22.87951,-48.4318 -22.87956,-48.43175 -22.87872,-48.43008 -22.87879,-48.43013 -22.88085,-48.42894 -22.88047,-48.42916 -22.88354,-48.43106 -22.88342,-48.43115 -22.88444,-48.43213 -22.88436)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'boa-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Centro', 'centro', 'sp-botucatu-centro', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.44443 -22.89757,-48.44439 -22.89698,-48.4455 -22.89691,-48.44518 -22.89359,-48.44964 -22.89326,-48.44825 -22.88871,-48.44895 -22.88324,-48.44619 -22.88338,-48.4458 -22.87975,-48.44768 -22.8781,-48.4447 -22.87574,-48.44338 -22.87718,-48.44367 -22.87909,-48.44237 -22.8792,-48.44274 -22.87829,-48.44101 -22.87763,-48.44001 -22.87912,-48.44023 -22.88075,-48.43921 -22.88187,-48.43902 -22.88531,-48.43829 -22.88659,-48.43757 -22.89126,-48.43772 -22.89265,-48.43884 -22.89407,-48.43913 -22.89507,-48.43904 -22.89625,-48.43983 -22.89871,-48.43957 -22.89996,-48.44455 -22.89958,-48.44443 -22.89757)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Chácara Barros', 'chacara-barros', 'sp-botucatu-chacara-barros', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.44574 -22.86796,-48.44617 -22.86642,-48.44831 -22.86398,-48.44679 -22.863,-48.44634 -22.86523,-48.44288 -22.8658,-48.4409 -22.86607,-48.44022 -22.86664,-48.44238 -22.86863,-48.44755 -22.87202,-48.44819 -22.87117,-48.44727 -22.87055,-48.44754 -22.87021,-48.44574 -22.86796)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'chacara-barros'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Chácara Calori', 'chacara-calori', 'sp-botucatu-chacara-calori', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45408 -22.8704,-48.45091 -22.87114,-48.45066 -22.87151,-48.45226 -22.87269,-48.45381 -22.87297,-48.45538 -22.87019,-48.45408 -22.8704)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'chacara-calori'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Chácara Recreio Jardim Alvorada', 'chacara-recreio-jardim-alvorada', 'sp-botucatu-chacara-recreio-jardim-alvorada', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.4134 -22.9584,-48.4195 -22.9546,-48.41714 -22.95473,-48.41437 -22.95331,-48.40887 -22.94619,-48.40788 -22.94395,-48.40504 -22.93977,-48.40417 -22.93947,-48.40069 -22.9398,-48.39779 -22.94189,-48.39658 -22.94233,-48.39519 -22.94228,-48.39408 -22.94153,-48.39363 -22.93941,-48.39247 -22.9387,-48.38777 -22.94245,-48.38108 -22.94349,-48.38154 -22.9438,-48.38095 -22.9465,-48.38118 -22.94816,-48.38093 -22.95024,-48.37991 -22.9528,-48.37878 -22.95414,-48.37846 -22.95556,-48.38123 -22.96213,-48.38117 -22.9637,-48.37971 -22.96638,-48.37735 -22.96822,-48.37687 -22.96867,-48.37691 -22.96919,-48.38166 -22.97622,-48.38265 -22.98218,-48.38164 -22.99086,-48.38183 -22.99592,-48.38214 -22.99828,-48.38448 -23.00368,-48.38784 -23.00447,-48.38885 -23.00519,-48.3915 -23.00543,-48.3937 -23.00816,-48.39573 -23.00962,-48.39697 -23.0099,-48.39739 -23.0089,-48.39828 -23.00868,-48.40061 -23.01011,-48.4031 -23.00788,-48.40372 -23.00587,-48.40471 -23.00457,-48.40595 -23.00389,-48.40795 -23.00371,-48.4089 -23.00197,-48.41053 -23.00031,-48.41101 -23.0004,-48.41094 -22.99819,-48.41135 -22.99797,-48.41134 -22.99744,-48.41189 -22.99724,-48.41183 -22.99693,-48.41137 -22.997,-48.41152 -22.99661,-48.41355 -22.99558,-48.4138 -22.98956,-48.4105 -22.97477,-48.41081 -22.97339,-48.41105 -22.96177,-48.4134 -22.95911,-48.4134 -22.9584)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'chacara-recreio-jardim-alvorada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Chácara Recreio Parque Laguna', 'chacara-recreio-parque-laguna', 'sp-botucatu-chacara-recreio-parque-laguna', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43348 -22.95393,-48.43029 -22.95378,-48.42996 -22.95806,-48.4295 -22.96273,-48.43608 -22.95997,-48.43348 -22.95393)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'chacara-recreio-parque-laguna'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Chácara Tozzi', 'chacara-tozzi', 'sp-botucatu-chacara-tozzi', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.42678 -22.92063,-48.42884 -22.91994,-48.43179 -22.91784,-48.43041 -22.91372,-48.42788 -22.91371,-48.42737 -22.91411,-48.42236 -22.91695,-48.42567 -22.92104,-48.42678 -22.92063)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'chacara-tozzi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Colinas Do Paraíso', 'colinas-do-paraiso', 'sp-botucatu-colinas-do-paraiso', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43843 -22.85606,-48.44029 -22.85518,-48.43988 -22.85329,-48.4395 -22.85306,-48.43973 -22.8527,-48.43594 -22.85056,-48.434 -22.85495,-48.43237 -22.85658,-48.43485 -22.85869,-48.43843 -22.85606)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'colinas-do-paraiso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Conj. Habit. Popular Altos Da Serra / Resid. Santa Helena', 'conj-habit-popular-altos-da-serra-resid-santa-helena', 'sp-botucatu-conj-habit-popular-altos-da-serra-resid-santa-helena', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43991 -22.9166,-48.44061 -22.91777,-48.43419 -22.92141,-48.43259 -22.92605,-48.43208 -22.92631,-48.43211 -22.92754,-48.43386 -22.92748,-48.43446 -22.92988,-48.43315 -22.92931,-48.43299 -22.93135,-48.43565 -22.93285,-48.43635 -22.93571,-48.43824 -22.93619,-48.43941 -22.93415,-48.43932 -22.93215,-48.44004 -22.9327,-48.44034 -22.93243,-48.44233 -22.92845,-48.44636 -22.92531,-48.44579 -22.92476,-48.44491 -22.92234,-48.44328 -22.92049,-48.44316 -22.91954,-48.44462 -22.9194,-48.44422 -22.91668,-48.44179 -22.91759,-48.44215 -22.91665,-48.44063 -22.9162,-48.43991 -22.9166)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'conj-habit-popular-altos-da-serra-resid-santa-helena'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Conjunto Habitacional Antônio Hermínio Delevedove', 'conjunto-habitacional-antonio-herminio-delevedove', 'sp-botucatu-conjunto-habitacional-antonio-herminio-delevedove', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.42551 -22.87936,-48.42554 -22.87743,-48.42302 -22.87761,-48.4233 -22.88038,-48.42517 -22.88128,-48.42489 -22.88211,-48.42526 -22.88267,-48.42582 -22.88289,-48.42592 -22.88358,-48.42712 -22.88404,-48.42744 -22.88206,-48.42727 -22.87986,-48.42551 -22.87936)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'conjunto-habitacional-antonio-herminio-delevedove'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Conjunto Habitacional Araucária', 'conjunto-habitacional-araucaria', 'sp-botucatu-conjunto-habitacional-araucaria', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43494 -22.86223,-48.43673 -22.86077,-48.43451 -22.85826,-48.43302 -22.85727,-48.43159 -22.86061,-48.43389 -22.86312,-48.43494 -22.86223)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'conjunto-habitacional-araucaria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Conjunto Habitacional Armando De Barros Sobrinho', 'conjunto-habitacional-armando-de-barros-sobrinho', 'sp-botucatu-conjunto-habitacional-armando-de-barros-sobrinho', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43175 -22.89856,-48.43369 -22.89839,-48.43319 -22.89608,-48.43471 -22.8975,-48.43625 -22.89635,-48.43706 -22.89624,-48.43664 -22.89363,-48.43772 -22.89265,-48.43766 -22.89214,-48.43765 -22.89062,-48.43644 -22.89068,-48.43657 -22.89244,-48.4314 -22.8948,-48.42896 -22.89681,-48.42823 -22.89703,-48.43077 -22.89774,-48.43109 -22.89867,-48.43175 -22.89856)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'conjunto-habitacional-armando-de-barros-sobrinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Conjunto Habitacional Arnaldo Leotta de Mello', 'conjunto-habitacional-arnaldo-leotta-de-mello', 'sp-botucatu-conjunto-habitacional-arnaldo-leotta-de-mello', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.42477 -22.87011,-48.42991 -22.8715,-48.43001 -22.87102,-48.42887 -22.87069,-48.42961 -22.86901,-48.42723 -22.86504,-48.42673 -22.86203,-48.42531 -22.85766,-48.42422 -22.85834,-48.42402 -22.85789,-48.42333 -22.85889,-48.42201 -22.86205,-48.42151 -22.86511,-48.41926 -22.86881,-48.41718 -22.87218,-48.4174 -22.87257,-48.41803 -22.87248,-48.41966 -22.87112,-48.41983 -22.87137,-48.41909 -22.87203,-48.41922 -22.87241,-48.42185 -22.87113,-48.42329 -22.87254,-48.42477 -22.87011)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'conjunto-habitacional-arnaldo-leotta-de-mello'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Conjunto Habitacional Clemente Jorge Roncari', 'conjunto-habitacional-clemente-jorge-roncari', 'sp-botucatu-conjunto-habitacional-clemente-jorge-roncari', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.4288 -22.90443,-48.428 -22.90063,-48.42756 -22.90082,-48.42759 -22.90122,-48.42616 -22.90105,-48.42494 -22.90377,-48.42534 -22.90384,-48.42484 -22.90535,-48.42521 -22.90682,-48.42919 -22.90599,-48.4288 -22.90443)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'conjunto-habitacional-clemente-jorge-roncari'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Conjunto Habitacional Engenheiro Francisco Blasi', 'conjunto-habitacional-engenheiro-francisco-blasi', 'sp-botucatu-conjunto-habitacional-engenheiro-francisco-blasi', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.44386 -22.92143,-48.44491 -22.92234,-48.44579 -22.92476,-48.44636 -22.92531,-48.44967 -22.92248,-48.44796 -22.92012,-48.44865 -22.91758,-48.44711 -22.91308,-48.44715 -22.91404,-48.44669 -22.91499,-48.44312 -22.91685,-48.4433 -22.91714,-48.44422 -22.91668,-48.44462 -22.9194,-48.44316 -22.91954,-48.44386 -22.92143)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'conjunto-habitacional-engenheiro-francisco-blasi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Conjunto Habitacional Frei Fidelis', 'conjunto-habitacional-frei-fidelis', 'sp-botucatu-conjunto-habitacional-frei-fidelis', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.44856 -22.89642,-48.44881 -22.89662,-48.44665 -22.89681,-48.44881 -22.89941,-48.44988 -22.89917,-48.45129 -22.89884,-48.45086 -22.89847,-48.45095 -22.89696,-48.44958 -22.89648,-48.44998 -22.89603,-48.44935 -22.89558,-48.4485 -22.89585,-48.44856 -22.89642)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'conjunto-habitacional-frei-fidelis'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Conjunto Habitacional Hermelindo Borgatto', 'conjunto-habitacional-hermelindo-borgatto', 'sp-botucatu-conjunto-habitacional-hermelindo-borgatto', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45824 -22.88408,-48.45688 -22.88366,-48.45767 -22.88609,-48.4573 -22.88673,-48.45734 -22.88908,-48.45771 -22.89013,-48.45849 -22.88994,-48.45969 -22.8866,-48.46181 -22.88468,-48.45824 -22.88408)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'conjunto-habitacional-hermelindo-borgatto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Conjunto Habitacional Humberto Popolo', 'conjunto-habitacional-humberto-popolo', 'sp-botucatu-conjunto-habitacional-humberto-popolo', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43829 -22.91898,-48.44061 -22.91777,-48.43991 -22.9166,-48.44063 -22.9162,-48.44215 -22.91665,-48.44305 -22.91382,-48.44299 -22.91214,-48.44179 -22.91222,-48.44122 -22.91142,-48.43998 -22.91219,-48.43938 -22.91136,-48.43724 -22.91273,-48.43566 -22.91789,-48.43676 -22.9182,-48.4374 -22.91944,-48.43829 -22.91898)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'conjunto-habitacional-humberto-popolo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Conjunto Habitacional Joaquim Vernini', 'conjunto-habitacional-joaquim-vernini', 'sp-botucatu-conjunto-habitacional-joaquim-vernini', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43062 -22.90561,-48.43519 -22.90528,-48.43406 -22.90051,-48.43273 -22.90083,-48.43343 -22.90269,-48.43268 -22.90281,-48.43216 -22.90291,-48.43171 -22.90164,-48.43098 -22.90181,-48.43166 -22.90341,-48.4292 -22.90392,-48.42931 -22.90443,-48.4288 -22.90443,-48.42972 -22.90834,-48.43125 -22.90813,-48.43062 -22.90561)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'conjunto-habitacional-joaquim-vernini'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Conjunto Habitacional Leandro Alarcão Dias', 'conjunto-habitacional-leandro-alarcao-dias', 'sp-botucatu-conjunto-habitacional-leandro-alarcao-dias', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.42948 -22.90719,-48.42919 -22.90599,-48.42521 -22.90682,-48.42484 -22.90535,-48.42534 -22.90384,-48.42494 -22.90377,-48.42279 -22.90639,-48.4217 -22.90683,-48.42077 -22.92259,-48.42408 -22.92157,-48.42567 -22.92104,-48.42238 -22.91687,-48.42788 -22.91371,-48.43041 -22.91372,-48.42948 -22.90719)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'conjunto-habitacional-leandro-alarcao-dias'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Conjunto Habitacional Morada Do Sol', 'conjunto-habitacional-morada-do-sol', 'sp-botucatu-conjunto-habitacional-morada-do-sol', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.44512 -22.91011,-48.44572 -22.91171,-48.44711 -22.91308,-48.44701 -22.91108,-48.44739 -22.90984,-48.44846 -22.90877,-48.45103 -22.90758,-48.45065 -22.9067,-48.4493 -22.90333,-48.44601 -22.90355,-48.44624 -22.90659,-48.44506 -22.90664,-48.44512 -22.90765,-48.44328 -22.90779,-48.44512 -22.91011)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'conjunto-habitacional-morada-do-sol'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Conjunto Habitacional Roque Ortiz Filho', 'conjunto-habitacional-roque-ortiz-filho', 'sp-botucatu-conjunto-habitacional-roque-ortiz-filho', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.428 -22.90063,-48.4288 -22.90443,-48.42931 -22.90443,-48.4292 -22.90392,-48.43166 -22.90341,-48.43098 -22.90181,-48.43171 -22.90164,-48.43216 -22.90291,-48.43343 -22.90269,-48.43273 -22.90083,-48.43431 -22.90039,-48.43413 -22.89836,-48.43109 -22.89867,-48.43077 -22.89774,-48.42823 -22.89703,-48.423 -22.89752,-48.42079 -22.89813,-48.4217 -22.90683,-48.42279 -22.90639,-48.42456 -22.90452,-48.42616 -22.90105,-48.42759 -22.90122,-48.42756 -22.90082,-48.428 -22.90063)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'conjunto-habitacional-roque-ortiz-filho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Conjunto Residencial Souza Santos', 'conjunto-residencial-souza-santos', 'sp-botucatu-conjunto-residencial-souza-santos', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43664 -22.89363,-48.43706 -22.89624,-48.43625 -22.89635,-48.43471 -22.8975,-48.43315 -22.89619,-48.43369 -22.89839,-48.43557 -22.89825,-48.43646 -22.89816,-48.43638 -22.89719,-48.43793 -22.89706,-48.4377 -22.89615,-48.43916 -22.89579,-48.43892 -22.89423,-48.43772 -22.89265,-48.43664 -22.89363)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'conjunto-residencial-souza-santos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Convívio Park Residencial', 'convivio-park-residencial', 'sp-botucatu-convivio-park-residencial', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43061 -22.92325,-48.43756 -22.91973,-48.43676 -22.9182,-48.43566 -22.91789,-48.43637 -22.91557,-48.43484 -22.91516,-48.43062 -22.91875,-48.42832 -22.92018,-48.42077 -22.92259,-48.42107 -22.92824,-48.43061 -22.92325)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'convivio-park-residencial'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'De Piapara - Antiga Estação Alambari', 'de-piapara-antiga-estacao-alambari', 'sp-botucatu-de-piapara-antiga-estacao-alambari', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.28669 -22.83867,-48.28387 -22.83929,-48.28267 -22.84112,-48.28064 -22.84184,-48.2803 -22.84481,-48.28008 -22.84573,-48.28072 -22.84638,-48.28255 -22.8458,-48.28317 -22.84392,-48.28573 -22.84045,-48.28743 -22.83885,-48.28669 -22.83867)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'de-piapara-antiga-estacao-alambari'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Aeroporto', 'jardim-aeroporto', 'sp-botucatu-jardim-aeroporto', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45973 -22.94399,-48.45853 -22.93407,-48.45667 -22.93206,-48.45564 -22.92755,-48.4523 -22.92747,-48.4496 -22.93088,-48.44649 -22.9377,-48.44245 -22.94237,-48.44202 -22.94335,-48.44257 -22.94789,-48.43915 -22.95215,-48.43825 -22.95263,-48.46091 -22.95336,-48.45973 -22.94399)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-aeroporto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Alvorada', 'jardim-alvorada', 'sp-botucatu-jardim-alvorada', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.42322 -22.8799,-48.42302 -22.87761,-48.42181 -22.8777,-48.42168 -22.87689,-48.42091 -22.87692,-48.42067 -22.87545,-48.42108 -22.8746,-48.42502 -22.8743,-48.42185 -22.87113,-48.41922 -22.87241,-48.41909 -22.87203,-48.41983 -22.87137,-48.41949 -22.87115,-48.41803 -22.87248,-48.41731 -22.87252,-48.41718 -22.87218,-48.419 -22.86907,-48.41843 -22.8697,-48.4151 -22.87372,-48.41494 -22.87643,-48.41421 -22.87963,-48.41503 -22.88054,-48.41493 -22.88148,-48.41597 -22.88262,-48.41573 -22.88202,-48.41636 -22.88088,-48.42021 -22.87955,-48.42271 -22.88173,-48.42592 -22.88358,-48.42582 -22.88289,-48.42494 -22.88227,-48.42517 -22.88128,-48.42339 -22.88047,-48.42322 -22.8799)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-alvorada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim América', 'jardim-america', 'sp-botucatu-jardim-america', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.50684 -22.89364,-48.5078 -22.89181,-48.50636 -22.89118,-48.50572 -22.89239,-48.50075 -22.89014,-48.49923 -22.89281,-48.49875 -22.89351,-48.50096 -22.89451,-48.50196 -22.89276,-48.50429 -22.89471,-48.50642 -22.89546,-48.50636 -22.8945,-48.50684 -22.89364)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-america'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Bom Pastor', 'jardim-bom-pastor', 'sp-botucatu-jardim-bom-pastor', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.452 -22.88678,-48.4573 -22.88673,-48.45764 -22.88589,-48.45688 -22.88366,-48.4553 -22.88288,-48.45344 -22.88294,-48.45423 -22.88482,-48.45298 -22.88422,-48.45242 -22.88301,-48.45079 -22.88311,-48.44986 -22.88318,-48.44973 -22.88145,-48.44889 -22.88149,-48.44894 -22.88387,-48.44825 -22.88871,-48.45037 -22.88855,-48.4507 -22.88686,-48.452 -22.88678)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-bom-pastor'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Botucatu / Jardim Bons Ares', 'jardim-botucatu-jardim-bons-ares', 'sp-botucatu-jardim-botucatu-jardim-bons-ares', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49801 -22.90208,-48.49856 -22.90174,-48.49772 -22.90005,-48.49665 -22.9005,-48.49405 -22.89827,-48.49382 -22.89898,-48.49302 -22.89779,-48.4921 -22.89793,-48.48914 -22.90331,-48.4855 -22.90373,-48.48562 -22.90455,-48.48243 -22.90512,-48.48096 -22.90705,-48.48488 -22.91042,-48.48897 -22.91248,-48.49286 -22.9158,-48.49577 -22.91902,-48.49797 -22.91991,-48.49908 -22.92083,-48.49936 -22.91532,-48.49794 -22.91116,-48.50148 -22.90335,-48.49966 -22.90228,-48.49801 -22.90208)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-botucatu-jardim-bons-ares'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Brasil', 'jardim-brasil', 'sp-botucatu-jardim-brasil', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.42894 -22.88047,-48.43013 -22.88085,-48.43008 -22.87879,-48.43175 -22.87872,-48.4318 -22.87956,-48.4328 -22.87951,-48.4327 -22.8778,-48.42927 -22.87512,-48.42661 -22.87536,-48.42502 -22.8743,-48.42108 -22.8746,-48.42078 -22.87527,-48.42091 -22.87692,-48.42168 -22.87689,-48.42181 -22.8777,-48.42554 -22.87743,-48.42551 -22.87936,-48.42727 -22.87986,-48.42744 -22.88206,-48.42712 -22.88404,-48.42926 -22.88481,-48.42894 -22.88047)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-brasil'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Cambuí', 'jardim-cambui', 'sp-botucatu-jardim-cambui', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.46587 -22.8551,-48.46785 -22.85699,-48.46837 -22.85673,-48.4658 -22.85179,-48.46645 -22.84918,-48.46248 -22.85032,-48.46285 -22.85213,-48.46374 -22.85306,-48.46428 -22.85293,-48.46587 -22.8551)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-cambui'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Chácara Dos Pinheiros', 'jardim-chacara-dos-pinheiros', 'sp-botucatu-jardim-chacara-dos-pinheiros', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45192 -22.85889,-48.45336 -22.8562,-48.45177 -22.85538,-48.45133 -22.85602,-48.45076 -22.85586,-48.45107 -22.85344,-48.45046 -22.85339,-48.45005 -22.85649,-48.44861 -22.85571,-48.4481 -22.85948,-48.44728 -22.86061,-48.44701 -22.86183,-48.44896 -22.8631,-48.45014 -22.86148,-48.45428 -22.86413,-48.45485 -22.86289,-48.45107 -22.86047,-48.45192 -22.85889)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-chacara-dos-pinheiros'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Ciranda', 'jardim-ciranda', 'sp-botucatu-jardim-ciranda', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.42728 -22.87375,-48.42826 -22.87352,-48.42809 -22.87302,-48.42914 -22.87273,-48.42873 -22.87114,-48.42477 -22.87011,-48.42453 -22.87066,-48.42425 -22.87058,-48.42337 -22.87297,-48.42561 -22.8747,-48.42577 -22.87433,-48.42689 -22.87495,-48.42728 -22.87375)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-ciranda'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Continental', 'jardim-continental', 'sp-botucatu-jardim-continental', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.46881 -22.86521,-48.47314 -22.86332,-48.47165 -22.86079,-48.46917 -22.8595,-48.46818 -22.85855,-48.46669 -22.85925,-48.46556 -22.86073,-48.4649 -22.86266,-48.46358 -22.86314,-48.46545 -22.86688,-48.46881 -22.86521)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-continental'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Cristina', 'jardim-cristina', 'sp-botucatu-jardim-cristina', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43537 -22.86997,-48.43377 -22.86791,-48.43232 -22.86993,-48.43444 -22.87351,-48.43563 -22.87339,-48.43602 -22.87256,-48.43723 -22.87076,-48.43727 -22.86965,-48.43695 -22.86903,-48.43537 -22.86997)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-cristina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Da Mina/Alv.De Barra Bonita/Vila Real De Barra Bonita', 'jardim-da-mina-alv-de-barra-bonita-vila-real-de-barra-bonita', 'sp-botucatu-jardim-da-mina-alv-de-barra-bonita-vila-real-de-barra-bonita', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.31204 -22.71231,-48.33588 -22.71565,-48.33691 -22.71473,-48.33747 -22.71325,-48.33883 -22.71153,-48.33985 -22.70751,-48.33616 -22.69905,-48.3356 -22.69548,-48.33347 -22.68918,-48.33087 -22.68395,-48.32863 -22.68186,-48.32772 -22.68003,-48.32698 -22.67981,-48.32541 -22.68158,-48.32576 -22.68019,-48.3256 -22.67886,-48.32415 -22.67746,-48.32297 -22.6771,-48.31778 -22.67696,-48.31607 -22.67752,-48.31386 -22.67699,-48.312 -22.67727,-48.31017 -22.67795,-48.30689 -22.68061,-48.30681 -22.68264,-48.30737 -22.68398,-48.30736 -22.68562,-48.30636 -22.68325,-48.30576 -22.68247,-48.30495 -22.68218,-48.30284 -22.68413,-48.29771 -22.68693,-48.29663 -22.68812,-48.29604 -22.68954,-48.2945 -22.69105,-48.29209 -22.69135,-48.29133 -22.6918,-48.29065 -22.69291,-48.28871 -22.6945,-48.28796 -22.69608,-48.28769 -22.6958,-48.2888 -22.69272,-48.2888 -22.6917,-48.28795 -22.69051,-48.2858 -22.6898,-48.2829 -22.68556,-48.28142 -22.68444,-48.27977 -22.68203,-48.27891 -22.68225,-48.27891 -22.68169,-48.2768 -22.68107,-48.27424 -22.68265,-48.27405 -22.68248,-48.27437 -22.6784,-48.27074 -22.67472,-48.26908 -22.67534,-48.2672 -22.6743,-48.26742 -22.67366,-48.26801 -22.67351,-48.26933 -22.67379,-48.2691 -22.67277,-48.26714 -22.67101,-48.26466 -22.66994,-48.26242 -22.6702,-48.2599 -22.67132,-48.25695 -22.67334,-48.2544 -22.67726,-48.2518 -22.68018,-48.25285 -22.68158,-48.25335 -22.6835,-48.25282 -22.68468,-48.25312 -22.6868,-48.25202 -22.68788,-48.25169 -22.68949,-48.25335 -22.69462,-48.25437 -22.69625,-48.25394 -22.69634,-48.25371 -22.69691,-48.25369 -22.6984,-48.25437 -22.70012,-48.25542 -22.70116,-48.25567 -22.70503,-48.25537 -22.70656,-48.25343 -22.70934,-48.25111 -22.71174,-48.25103 -22.71245,-48.25023 -22.71318,-48.24919 -22.71548,-48.25016 -22.71684,-48.25493 -22.71557,-48.25784 -22.7157,-48.25882 -22.71633,-48.26 -22.71786,-48.26886 -22.71731,-48.26984 -22.7154,-48.26614 -22.71392,-48.27099 -22.70447,-48.27717 -22.70581,-48.28031 -22.70303,-48.28568 -22.70689,-48.2911 -22.7091,-48.31204 -22.71231)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-da-mina-alv-de-barra-bonita-vila-real-de-barra-bonita'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Dona Marta / Jardim Neuza Maria', 'jardim-dona-marta-jardim-neuza-maria', 'sp-botucatu-jardim-dona-marta-jardim-neuza-maria', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.50075 -22.89014,-48.50572 -22.89239,-48.50636 -22.89118,-48.5078 -22.89181,-48.50797 -22.89135,-48.50679 -22.88792,-48.50935 -22.88469,-48.50898 -22.88376,-48.50601 -22.88446,-48.50357 -22.88593,-48.50239 -22.88724,-48.50075 -22.89014)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-dona-marta-jardim-neuza-maria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Dona Nicota De Barros', 'jardim-dona-nicota-de-barros', 'sp-botucatu-jardim-dona-nicota-de-barros', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.4391 -22.88295,-48.43921 -22.88187,-48.44012 -22.88082,-48.4368 -22.88037,-48.43697 -22.88309,-48.4391 -22.88295)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-dona-nicota-de-barros'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Flamboyant', 'jardim-flamboyant', 'sp-botucatu-jardim-flamboyant', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.4481 -22.85948,-48.44855 -22.85637,-48.44745 -22.85575,-48.44713 -22.85624,-48.44605 -22.85559,-48.44569 -22.85606,-48.44385 -22.85472,-48.44224 -22.85616,-48.44476 -22.85758,-48.4436 -22.85925,-48.44319 -22.8598,-48.44421 -22.8605,-48.44466 -22.85993,-48.44566 -22.86059,-48.44485 -22.86174,-48.44679 -22.863,-48.44728 -22.86061,-48.4481 -22.85948)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-flamboyant'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Itália', 'jardim-italia', 'sp-botucatu-jardim-italia', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45552 -22.86195,-48.45646 -22.85865,-48.45566 -22.85797,-48.45567 -22.85721,-48.45666 -22.85476,-48.45846 -22.85226,-48.45905 -22.85218,-48.46098 -22.85014,-48.45804 -22.85079,-48.45806 -22.85133,-48.45763 -22.85151,-48.45642 -22.85171,-48.45529 -22.85393,-48.45339 -22.85318,-48.45107 -22.85344,-48.45076 -22.85586,-48.45133 -22.85602,-48.45177 -22.85538,-48.45336 -22.8562,-48.45107 -22.86047,-48.45488 -22.86292,-48.45552 -22.86195)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-italia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Itamarati', 'jardim-itamarati', 'sp-botucatu-jardim-itamarati', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.46434 -22.85706,-48.46114 -22.85524,-48.45979 -22.85736,-48.45923 -22.85706,-48.4585 -22.85822,-48.45952 -22.85884,-48.45894 -22.8598,-48.46271 -22.86195,-48.46358 -22.86314,-48.46455 -22.86274,-48.4649 -22.86266,-48.46556 -22.86073,-48.46669 -22.85925,-48.46818 -22.85855,-48.46504 -22.8561,-48.46434 -22.85706)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-itamarati'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Monte Mor', 'jardim-monte-mor', 'sp-botucatu-jardim-monte-mor', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45107 -22.85344,-48.45339 -22.85318,-48.45529 -22.85393,-48.45642 -22.85171,-48.45806 -22.85133,-48.45804 -22.85079,-48.45967 -22.85049,-48.46003 -22.84962,-48.4596 -22.84935,-48.45933 -22.84785,-48.45828 -22.8458,-48.45855 -22.84461,-48.45775 -22.84254,-48.45631 -22.84238,-48.45564 -22.84288,-48.45116 -22.84327,-48.44861 -22.85571,-48.45005 -22.85649,-48.45046 -22.85339,-48.45107 -22.85344)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-monte-mor'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Panorama', 'jardim-panorama', 'sp-botucatu-jardim-panorama', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45597 -22.8641,-48.46111 -22.86822,-48.46545 -22.86688,-48.46325 -22.86255,-48.46158 -22.86128,-48.46052 -22.86069,-48.46012 -22.86113,-48.4581 -22.8617,-48.45746 -22.86124,-48.45552 -22.86195,-48.45488 -22.86292,-48.45597 -22.8641)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-panorama'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Paraíso', 'jardim-paraiso', 'sp-botucatu-jardim-paraiso', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.44357 -22.86566,-48.44634 -22.86523,-48.44679 -22.863,-48.44485 -22.86174,-48.44566 -22.86059,-48.44466 -22.85993,-48.44421 -22.8605,-48.44319 -22.8598,-48.44476 -22.85758,-48.44122 -22.8556,-48.44145 -22.85658,-48.43997 -22.85686,-48.43955 -22.85531,-48.43485 -22.85869,-48.43501 -22.85889,-48.43673 -22.86077,-48.43389 -22.86312,-48.43787 -22.86566,-48.43903 -22.86733,-48.43965 -22.86936,-48.44032 -22.87005,-48.44436 -22.87135,-48.44507 -22.87039,-48.44238 -22.86863,-48.44022 -22.86664,-48.4409 -22.86607,-48.44357 -22.86566)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-paraiso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Peabiru', 'jardim-peabiru', 'sp-botucatu-jardim-peabiru', true, 48)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43232 -22.87422,-48.43376 -22.87385,-48.43291 -22.87233,-48.43131 -22.87115,-48.43093 -22.87181,-48.42873 -22.87114,-48.42914 -22.87273,-48.42809 -22.87302,-48.42826 -22.87352,-48.42728 -22.87375,-48.42689 -22.87495,-48.42577 -22.87433,-48.42561 -22.8747,-48.42661 -22.87536,-48.42917 -22.87506,-48.43566 -22.88013,-48.43459 -22.87647,-48.43305 -22.87685,-48.43232 -22.87422)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-peabiru'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Reflorenda', 'jardim-reflorenda', 'sp-botucatu-jardim-reflorenda', true, 49)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43724 -22.91273,-48.44059 -22.9106,-48.4428 -22.91016,-48.44266 -22.90814,-48.44082 -22.90599,-48.44081 -22.9065,-48.43984 -22.90701,-48.43433 -22.90842,-48.43171 -22.90811,-48.42972 -22.90834,-48.43055 -22.9148,-48.43179 -22.91784,-48.43484 -22.91516,-48.43637 -22.91557,-48.43724 -22.91273)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-reflorenda'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Riviera', 'jardim-riviera', 'sp-botucatu-jardim-riviera', true, 50)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.46289 -22.91116,-48.46273 -22.91201,-48.46044 -22.91378,-48.46535 -22.92009,-48.46595 -22.91983,-48.46686 -22.92112,-48.46998 -22.9215,-48.4718 -22.91889,-48.47297 -22.91716,-48.47215 -22.91578,-48.47409 -22.91544,-48.47387 -22.9144,-48.471 -22.91474,-48.46677 -22.91267,-48.4659 -22.91162,-48.46339 -22.91015,-48.46289 -22.91116)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-riviera'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Jardim Santa Eliza', 'jardim-santa-eliza', 'sp-botucatu-jardim-santa-eliza', true, 51)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.47282 -22.91669,-48.47792 -22.91539,-48.48208 -22.91002,-48.47947 -22.90837,-48.47563 -22.91302,-48.4737 -22.91376,-48.46975 -22.91419,-48.47154 -22.91477,-48.47387 -22.9144,-48.47409 -22.91544,-48.47215 -22.91578,-48.47282 -22.91669)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'jardim-santa-eliza'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Lavapés', 'lavapes', 'sp-botucatu-lavapes', true, 52)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43957 -22.89996,-48.44029 -22.90067,-48.4402 -22.90186,-48.44078 -22.90269,-48.4409 -22.90403,-48.44064 -22.90499,-48.44302 -22.90479,-48.4427 -22.90075,-48.44192 -22.90081,-48.44184 -22.8998,-48.43957 -22.89996)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'lavapes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Paraíso li', 'paraiso-li', 'sp-botucatu-paraiso-li', true, 53)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.44605 -22.85559,-48.44713 -22.85624,-48.44745 -22.85575,-48.44855 -22.85637,-48.4493 -22.85175,-48.44824 -22.85105,-48.44787 -22.85283,-48.44564 -22.85154,-48.44556 -22.84997,-48.44134 -22.84421,-48.43895 -22.84768,-48.44174 -22.84934,-48.44054 -22.85111,-48.43664 -22.84937,-48.43594 -22.85056,-48.43961 -22.85264,-48.44029 -22.85518,-48.43962 -22.85534,-48.43997 -22.85686,-48.44145 -22.85658,-48.44122 -22.8556,-48.44224 -22.85616,-48.44385 -22.85472,-48.44569 -22.85606,-48.44605 -22.85559)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'paraiso-li'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Parque Dos Pinheiros', 'parque-dos-pinheiros', 'sp-botucatu-parque-dos-pinheiros', true, 54)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.44078 -22.95024,-48.44257 -22.94789,-48.44215 -22.94443,-48.44089 -22.94438,-48.44036 -22.94389,-48.44017 -22.94145,-48.43511 -22.94102,-48.43619 -22.93973,-48.43768 -22.9398,-48.43816 -22.9393,-48.43689 -22.93832,-48.43715 -22.93594,-48.43635 -22.93571,-48.43565 -22.93285,-48.43299 -22.93135,-48.43315 -22.92931,-48.43446 -22.92988,-48.43426 -22.92923,-48.43386 -22.92748,-48.43211 -22.92754,-48.43208 -22.92631,-48.43259 -22.92605,-48.43419 -22.92141,-48.42107 -22.92824,-48.42115 -22.92984,-48.42488 -22.93285,-48.42821 -22.93913,-48.43111 -22.93999,-48.43274 -22.94115,-48.43174 -22.94468,-48.43029 -22.95378,-48.43348 -22.95393,-48.43825 -22.95263,-48.43915 -22.95215,-48.44078 -22.95024)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'parque-dos-pinheiros'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Parque Imperial', 'parque-imperial', 'sp-botucatu-parque-imperial', true, 55)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.46228 -22.91235,-48.46273 -22.91201,-48.46289 -22.91116,-48.4595 -22.90693,-48.45754 -22.90406,-48.45755 -22.90348,-48.45668 -22.90276,-48.45524 -22.90262,-48.45403 -22.90578,-48.46044 -22.91378,-48.46228 -22.91235)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'parque-imperial'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Parque Marajoara', 'parque-marajoara', 'sp-botucatu-parque-marajoara', true, 56)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45815 -22.91543,-48.46044 -22.91378,-48.45779 -22.91048,-48.45749 -22.91078,-48.45408 -22.91318,-48.45726 -22.91602,-48.45815 -22.91543)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'parque-marajoara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Parque Residencial Serra Negra', 'parque-residencial-serra-negra', 'sp-botucatu-parque-residencial-serra-negra', true, 57)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.4349 -22.86386,-48.42882 -22.85772,-48.42671 -22.85704,-48.42531 -22.85766,-48.42673 -22.86203,-48.42723 -22.86504,-48.42961 -22.86901,-48.42887 -22.87069,-48.43001 -22.87102,-48.42991 -22.8715,-48.43093 -22.87181,-48.43122 -22.87136,-48.43291 -22.87233,-48.43362 -22.87353,-48.43444 -22.87351,-48.43232 -22.86993,-48.43329 -22.86849,-48.43377 -22.86791,-48.43537 -22.86997,-48.43846 -22.86806,-48.43691 -22.86549,-48.43508 -22.86506,-48.43542 -22.86412,-48.4349 -22.86386)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'parque-residencial-serra-negra'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Parque Residencial Vinte E Quatro De Maio', 'parque-residencial-vinte-e-quatro-de-maio', 'sp-botucatu-parque-residencial-vinte-e-quatro-de-maio', true, 58)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.44424 -22.94036,-48.44649 -22.9377,-48.4496 -22.93088,-48.4524 -22.92716,-48.45129 -22.92426,-48.44973 -22.92247,-48.44233 -22.92845,-48.44034 -22.93243,-48.44004 -22.9327,-48.43932 -22.93215,-48.43941 -22.93415,-48.43824 -22.93619,-48.43712 -22.9359,-48.43675 -22.93758,-48.43689 -22.93832,-48.43804 -22.93895,-48.43805 -22.93955,-48.43619 -22.93973,-48.43511 -22.94102,-48.44017 -22.94145,-48.44036 -22.94389,-48.44089 -22.94438,-48.44215 -22.94443,-48.44217 -22.94275,-48.44424 -22.94036)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'parque-residencial-vinte-e-quatro-de-maio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Parque Santo Antônio Do Cascatinha / Chácara Capão Bonito', 'parque-santo-antonio-do-cascatinha-chacara-capao-bonito', 'sp-botucatu-parque-santo-antonio-do-cascatinha-chacara-capao-bonito', true, 59)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.48234 -22.9052,-48.48562 -22.90455,-48.4855 -22.90373,-48.48914 -22.90331,-48.49189 -22.89857,-48.4925 -22.89457,-48.49262 -22.89129,-48.49212 -22.88992,-48.48937 -22.88899,-48.48631 -22.8892,-48.48471 -22.88895,-48.4827 -22.88734,-48.48313 -22.88679,-48.4825 -22.8849,-48.47932 -22.88396,-48.47834 -22.88416,-48.4796 -22.8926,-48.48195 -22.89574,-48.48028 -22.899,-48.47986 -22.90202,-48.47842 -22.90479,-48.48096 -22.90705,-48.48234 -22.9052)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'parque-santo-antonio-do-cascatinha-chacara-capao-bonito'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Porto Said / Retiro Do Rio Bonito / Barra Do Capivara', 'porto-said-retiro-do-rio-bonito-barra-do-capivara', 'sp-botucatu-porto-said-retiro-do-rio-bonito-barra-do-capivara', true, 60)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.33596 -22.67411,-48.33515 -22.67476,-48.33191 -22.67392,-48.32923 -22.6747,-48.3279 -22.67574,-48.32758 -22.67747,-48.32958 -22.68208,-48.33284 -22.6874,-48.33522 -22.69416,-48.33616 -22.69905,-48.33985 -22.70751,-48.33883 -22.71153,-48.33747 -22.71325,-48.33691 -22.71473,-48.33588 -22.71565,-48.34691 -22.71719,-48.35014 -22.71805,-48.35266 -22.71934,-48.36666 -22.72905,-48.36809 -22.72986,-48.37198 -22.731,-48.37341 -22.73106,-48.37418 -22.73063,-48.37416 -22.7297,-48.37456 -22.72918,-48.37382 -22.72527,-48.37332 -22.72445,-48.37312 -22.72314,-48.37148 -22.72069,-48.37184 -22.71877,-48.37116 -22.71766,-48.37218 -22.71261,-48.3718 -22.70797,-48.37041 -22.70702,-48.3685 -22.70651,-48.36912 -22.70532,-48.36896 -22.70403,-48.36816 -22.70345,-48.36727 -22.70078,-48.36583 -22.69894,-48.36294 -22.69248,-48.36138 -22.6913,-48.36204 -22.69012,-48.36168 -22.68928,-48.36074 -22.68875,-48.35856 -22.68886,-48.35845 -22.68829,-48.35897 -22.68764,-48.35832 -22.68637,-48.35865 -22.68527,-48.35573 -22.68059,-48.3532 -22.67878,-48.35143 -22.67839,-48.35053 -22.67869,-48.35072 -22.67799,-48.35027 -22.67652,-48.34817 -22.67519,-48.338 -22.67356,-48.33596 -22.67411)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'porto-said-retiro-do-rio-bonito-barra-do-capivara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Recanto Árvore Grande', 'recanto-arvore-grande', 'sp-botucatu-recanto-arvore-grande', true, 61)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49712 -22.9197,-48.49577 -22.91902,-48.4902 -22.91344,-48.48851 -22.91222,-48.48534 -22.91082,-48.48096 -22.90705,-48.48022 -22.90885,-48.48208 -22.91002,-48.47792 -22.91539,-48.47282 -22.91669,-48.4729 -22.91743,-48.46998 -22.9215,-48.46686 -22.92112,-48.46589 -22.91997,-48.46535 -22.92009,-48.46933 -22.92587,-48.47428 -22.93451,-48.47907 -22.93259,-48.48055 -22.93321,-48.48122 -22.93399,-48.48128 -22.93526,-48.48191 -22.93544,-48.48174 -22.9371,-48.47666 -22.9396,-48.48283 -22.95483,-48.48405 -22.95351,-48.48696 -22.95204,-48.49685 -22.92768,-48.49908 -22.92083,-48.49797 -22.91991,-48.49712 -22.9197)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'recanto-arvore-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Recanto Azul', 'recanto-azul', 'sp-botucatu-recanto-azul', true, 62)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.46377 -22.87772,-48.4593 -22.87814,-48.45913 -22.87909,-48.45825 -22.87885,-48.45742 -22.88146,-48.45909 -22.88242,-48.45783 -22.88405,-48.45867 -22.88411,-48.46188 -22.88471,-48.46745 -22.88113,-48.46622 -22.87917,-48.46377 -22.87772)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'recanto-azul'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Recanto Da Amizade', 'recanto-da-amizade', 'sp-botucatu-recanto-da-amizade', true, 63)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43138 -22.94677,-48.43274 -22.94115,-48.43111 -22.93999,-48.42821 -22.93913,-48.42488 -22.93285,-48.42115 -22.92984,-48.42004 -22.94521,-48.41956 -22.9487,-48.4195 -22.9546,-48.42418 -22.95339,-48.43029 -22.95378,-48.43138 -22.94677)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'recanto-da-amizade'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Residencial Indaiá', 'residencial-indaia', 'sp-botucatu-residencial-indaia', true, 64)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.4811 -22.95019,-48.47658 -22.93941,-48.4722 -22.93066,-48.46612 -22.92109,-48.46158 -22.9152,-48.46127 -22.91563,-48.46194 -22.91743,-48.46002 -22.91748,-48.45994 -22.91683,-48.45927 -22.91656,-48.45792 -22.91807,-48.45626 -22.91876,-48.4546 -22.91872,-48.45293 -22.92,-48.45395 -22.92073,-48.45478 -22.92024,-48.45637 -22.92035,-48.45682 -22.92105,-48.45522 -22.92288,-48.45394 -22.92273,-48.45333 -22.92316,-48.45326 -22.92353,-48.45608 -22.92463,-48.45649 -22.92628,-48.45466 -22.92669,-48.45576 -22.92779,-48.45667 -22.93206,-48.45853 -22.93407,-48.46091 -22.95336,-48.48216 -22.95507,-48.48283 -22.95483,-48.4811 -22.95019)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'residencial-indaia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Residencial Jardim Ypê', 'residencial-jardim-ype', 'sp-botucatu-residencial-jardim-ype', true, 65)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45923 -22.85706,-48.45979 -22.85736,-48.46114 -22.85524,-48.46434 -22.85706,-48.46504 -22.8561,-48.46371 -22.85514,-48.46153 -22.85131,-48.46098 -22.85014,-48.45905 -22.85218,-48.45846 -22.85226,-48.45758 -22.85389,-48.45688 -22.85429,-48.45587 -22.85652,-48.45566 -22.85797,-48.45894 -22.8598,-48.45952 -22.85884,-48.4585 -22.85822,-48.45923 -22.85706)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'residencial-jardim-ype'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Residencial Spazio Verdes / Chácara Capão Bonito', 'residencial-spazio-verdes-chacara-capao-bonito', 'sp-botucatu-residencial-spazio-verdes-chacara-capao-bonito', true, 66)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.46181 -22.88468,-48.45969 -22.8866,-48.45849 -22.88994,-48.46385 -22.88866,-48.46562 -22.88859,-48.47375 -22.89028,-48.47726 -22.89193,-48.47975 -22.89281,-48.47834 -22.88416,-48.47651 -22.8837,-48.47161 -22.88391,-48.46997 -22.88358,-48.46873 -22.88287,-48.46745 -22.88113,-48.46181 -22.88468)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'residencial-spazio-verdes-chacara-capao-bonito'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Residencial Villa Di Capri', 'residencial-villa-di-capri', 'sp-botucatu-residencial-villa-di-capri', true, 67)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45552 -22.86195,-48.45746 -22.86124,-48.4581 -22.8617,-48.46012 -22.86113,-48.46052 -22.86069,-48.45646 -22.85865,-48.45552 -22.86195)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'residencial-villa-di-capri'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Sociedade Hípica De Botucatu', 'sociedade-hipica-de-botucatu', 'sp-botucatu-sociedade-hipica-de-botucatu', true, 68)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.47428 -22.93451,-48.47666 -22.9396,-48.48174 -22.9371,-48.48191 -22.93544,-48.48133 -22.93505,-48.48094 -22.93358,-48.47907 -22.93259,-48.47428 -22.93451)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'sociedade-hipica-de-botucatu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vale Do Sol / Jardim Tropical / Terras Altas', 'vale-do-sol-jardim-tropical-terras-altas', 'sp-botucatu-vale-do-sol-jardim-tropical-terras-altas', true, 69)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.48022 -22.90885,-48.48096 -22.90705,-48.47842 -22.90479,-48.47986 -22.90202,-48.48028 -22.899,-48.48195 -22.89574,-48.47975 -22.89281,-48.47846 -22.89257,-48.473 -22.8901,-48.46562 -22.88859,-48.46235 -22.88898,-48.45849 -22.88994,-48.45516 -22.90261,-48.45668 -22.90276,-48.45741 -22.90331,-48.45754 -22.90406,-48.4595 -22.90693,-48.46289 -22.91116,-48.46339 -22.91015,-48.4659 -22.91162,-48.46677 -22.91267,-48.46975 -22.91419,-48.47535 -22.91327,-48.47672 -22.91208,-48.47947 -22.90837,-48.48022 -22.90885)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vale-do-sol-jardim-tropical-terras-altas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vale Do Sol li/ Chác.Rec.Vista Alegre/ Chác. Rec. Boa Vista', 'vale-do-sol-li-chac-rec-vista-alegre-chac-rec-boa-vista', 'sp-botucatu-vale-do-sol-li-chac-rec-vista-alegre-chac-rec-boa-vista', true, 70)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.48322 -22.88702,-48.4827 -22.88734,-48.48315 -22.88787,-48.48506 -22.88907,-48.48937 -22.88899,-48.49212 -22.88992,-48.49255 -22.8907,-48.49301 -22.89063,-48.49328 -22.89517,-48.49376 -22.89573,-48.49492 -22.89606,-48.49575 -22.8959,-48.49837 -22.89398,-48.50239 -22.88724,-48.50357 -22.88593,-48.50601 -22.88446,-48.50898 -22.88376,-48.50894 -22.88071,-48.5084 -22.87867,-48.50897 -22.87383,-48.50799 -22.87183,-48.5066 -22.87006,-48.50343 -22.86908,-48.50134 -22.86732,-48.49911 -22.86616,-48.49815 -22.86531,-48.49785 -22.86294,-48.49947 -22.86063,-48.49974 -22.85894,-48.49451 -22.85833,-48.49158 -22.85661,-48.49012 -22.85852,-48.48117 -22.87365,-48.4796 -22.8745,-48.47794 -22.87485,-48.47706 -22.8759,-48.477 -22.8767,-48.47844 -22.87843,-48.47869 -22.87948,-48.4816 -22.88044,-48.48394 -22.88339,-48.48405 -22.88429,-48.48359 -22.88475,-48.4825 -22.8849,-48.48322 -22.88702)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vale-do-sol-li-chac-rec-vista-alegre-chac-rec-boa-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Antártica', 'vila-antartica', 'sp-botucatu-vila-antartica', true, 71)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45793 -22.87369,-48.45869 -22.87377,-48.45991 -22.87128,-48.45924 -22.871,-48.46003 -22.86894,-48.45955 -22.86873,-48.45687 -22.86956,-48.45589 -22.86936,-48.45577 -22.87014,-48.45529 -22.87036,-48.45349 -22.87373,-48.45461 -22.87402,-48.45408 -22.87589,-48.45474 -22.87619,-48.45546 -22.87471,-48.45769 -22.8748,-48.45793 -22.87369)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-antartica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Assunção / Vila Assunta', 'vila-assuncao-vila-assunta', 'sp-botucatu-vila-assuncao-vila-assunta', true, 72)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45034 -22.90125,-48.44672 -22.89686,-48.44439 -22.89698,-48.44457 -22.89977,-48.44574 -22.89966,-48.44592 -22.90255,-48.44601 -22.90355,-48.4493 -22.90333,-48.45103 -22.90758,-48.45276 -22.9069,-48.45403 -22.90578,-48.45034 -22.90125)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-assuncao-vila-assunta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Auxiliadora', 'vila-auxiliadora', 'sp-botucatu-vila-auxiliadora', true, 73)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43361 -22.89098,-48.43454 -22.89078,-48.43449 -22.88983,-48.43766 -22.88964,-48.43835 -22.88702,-48.43805 -22.88679,-48.43038 -22.88718,-48.42941 -22.88795,-48.4296 -22.88922,-48.42892 -22.88941,-48.42986 -22.89145,-48.43361 -22.89098)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-auxiliadora'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Carmelo', 'vila-carmelo', 'sp-botucatu-vila-carmelo', true, 74)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.44946 -22.86477,-48.44831 -22.86398,-48.44617 -22.86642,-48.44574 -22.86796,-48.44621 -22.86853,-48.44706 -22.86961,-48.44811 -22.86855,-48.45064 -22.86552,-48.44946 -22.86477)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-carmelo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Casa Branca', 'vila-casa-branca', 'sp-botucatu-vila-casa-branca', true, 75)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45025 -22.87515,-48.45199 -22.87503,-48.45408 -22.87589,-48.45461 -22.87402,-48.45349 -22.87373,-48.45381 -22.87297,-48.45225 -22.87282,-48.45234 -22.87256,-48.45066 -22.87151,-48.45 -22.87238,-48.4491 -22.87175,-48.44842 -22.8726,-48.44935 -22.87319,-48.44851 -22.87435,-48.44742 -22.87445,-48.44626 -22.87372,-48.44487 -22.87552,-48.44585 -22.87597,-48.45025 -22.87515)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-casa-branca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Cidade Jardim', 'vila-cidade-jardim', 'sp-botucatu-vila-cidade-jardim', true, 76)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43945 -22.89795,-48.43909 -22.89605,-48.43832 -22.89609,-48.4377 -22.89615,-48.43793 -22.89706,-48.43638 -22.89719,-48.43646 -22.89816,-48.43413 -22.89836,-48.43421 -22.89935,-48.43498 -22.8993,-48.43511 -22.90029,-48.43741 -22.90012,-48.43751 -22.90117,-48.44028 -22.90094,-48.4396 -22.90016,-48.43983 -22.89871,-48.43945 -22.89795)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-cidade-jardim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila De Vitoriana', 'vila-de-vitoriana', 'sp-botucatu-vila-de-vitoriana', true, 77)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.39966 -22.78433,-48.40686 -22.78188,-48.40389 -22.77629,-48.40312 -22.77626,-48.3958 -22.77593,-48.39748 -22.78472,-48.39895 -22.78446,-48.39904 -22.78514,-48.39978 -22.78496,-48.39966 -22.78433)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-de-vitoriana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Dos Lavradores', 'vila-dos-lavradores', 'sp-botucatu-vila-dos-lavradores', true, 78)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.4491 -22.87175,-48.45268 -22.86687,-48.45064 -22.86552,-48.44706 -22.86961,-48.44754 -22.87021,-48.44727 -22.87055,-48.44819 -22.87117,-48.44755 -22.87202,-48.44663 -22.87141,-48.44507 -22.87039,-48.44436 -22.87135,-48.44285 -22.87099,-48.44377 -22.87173,-48.44487 -22.87552,-48.44626 -22.87372,-48.44742 -22.87445,-48.44851 -22.87435,-48.44935 -22.87319,-48.44842 -22.8726,-48.4491 -22.87175)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-dos-lavradores'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Ferroviária', 'vila-ferroviaria', 'sp-botucatu-vila-ferroviaria', true, 79)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.46122 -22.87409,-48.46379 -22.87468,-48.46532 -22.86964,-48.46568 -22.86954,-48.46565 -22.86897,-48.46303 -22.86914,-48.46088 -22.86924,-48.46003 -22.86894,-48.45924 -22.871,-48.45991 -22.87128,-48.45869 -22.87377,-48.45793 -22.87369,-48.45769 -22.8748,-48.46111 -22.87457,-48.46122 -22.87409)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-ferroviaria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Formosa', 'vila-formosa', 'sp-botucatu-vila-formosa', true, 80)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.49875 -22.89351,-48.49685 -22.89522,-48.4975 -22.89619,-48.49828 -22.89546,-48.49915 -22.89581,-48.49925 -22.89642,-48.49963 -22.89635,-48.50603 -22.89638,-48.50642 -22.89546,-48.50429 -22.89471,-48.50196 -22.89276,-48.50096 -22.89451,-48.49875 -22.89351)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-formosa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Guimarães', 'vila-guimaraes', 'sp-botucatu-vila-guimaraes', true, 81)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.44328 -22.90779,-48.44512 -22.90765,-48.44489 -22.90465,-48.44064 -22.90499,-48.44089 -22.90629,-48.44266 -22.90814,-48.4428 -22.91016,-48.44106 -22.9104,-48.43938 -22.91136,-48.43998 -22.91219,-48.44122 -22.91142,-48.44179 -22.91222,-48.44299 -22.91214,-48.44305 -22.91382,-48.44179 -22.91759,-48.4469 -22.91472,-48.44711 -22.91308,-48.44572 -22.91171,-48.44474 -22.90925,-48.44328 -22.90779)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-guimaraes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Jahu', 'vila-jahu', 'sp-botucatu-vila-jahu', true, 82)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.44285 -22.87099,-48.44003 -22.86982,-48.43857 -22.8665,-48.43745 -22.86523,-48.43542 -22.86412,-48.43508 -22.86506,-48.43691 -22.86549,-48.43846 -22.86806,-48.43695 -22.86903,-48.43723 -22.87076,-48.43563 -22.87339,-48.43783 -22.87325,-48.43782 -22.87288,-48.44006 -22.87355,-48.44108 -22.87279,-48.44154 -22.87294,-48.44171 -22.87392,-48.44112 -22.87457,-48.44142 -22.87641,-48.44101 -22.87763,-48.44274 -22.87829,-48.44237 -22.8792,-48.44367 -22.87909,-48.44338 -22.87718,-48.44487 -22.87552,-48.44377 -22.87173,-48.44285 -22.87099)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-jahu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Maria', 'vila-maria', 'sp-botucatu-vila-maria', true, 83)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.43674 -22.87333,-48.43362 -22.87353,-48.43376 -22.87385,-48.43232 -22.87422,-48.43305 -22.87685,-48.43459 -22.87647,-48.43569 -22.88022,-48.4402 -22.88088,-48.43998 -22.87927,-48.44142 -22.87641,-48.4411 -22.87477,-48.44171 -22.87392,-48.44154 -22.87294,-48.44108 -22.87279,-48.44006 -22.87355,-48.43782 -22.87288,-48.43783 -22.87325,-48.43674 -22.87333)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-maria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Nogueira', 'vila-nogueira', 'sp-botucatu-vila-nogueira', true, 84)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.44724 -22.89343,-48.44518 -22.89359,-48.4455 -22.89691,-48.44881 -22.89662,-48.44866 -22.89584,-48.44935 -22.89558,-48.44998 -22.89603,-48.44958 -22.89648,-48.45095 -22.89696,-48.45079 -22.89518,-48.45118 -22.8947,-48.45076 -22.89317,-48.44724 -22.89343)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-nogueira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Nossa Senhora Das Graças', 'vila-nossa-senhora-das-gracas', 'sp-botucatu-vila-nossa-senhora-das-gracas', true, 85)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.4975 -22.89619,-48.49685 -22.89522,-48.49492 -22.89606,-48.49353 -22.89556,-48.49308 -22.89442,-48.49301 -22.89063,-48.49255 -22.8907,-48.4921 -22.89793,-48.49302 -22.89779,-48.49382 -22.89898,-48.49397 -22.89838,-48.49665 -22.9005,-48.49772 -22.90005,-48.49856 -22.90174,-48.49801 -22.90208,-48.49966 -22.90228,-48.50148 -22.90335,-48.50607 -22.90046,-48.50774 -22.89728,-48.50708 -22.89669,-48.50489 -22.89625,-48.49925 -22.89642,-48.49915 -22.89581,-48.49837 -22.89547,-48.4975 -22.89619)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-nossa-senhora-das-gracas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Nossa Senhora de Fátima', 'vila-nossa-senhora-de-fatima', 'sp-botucatu-vila-nossa-senhora-de-fatima', true, 86)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.4542 -22.8698,-48.45456 -22.86751,-48.45268 -22.86687,-48.45119 -22.86898,-48.4491 -22.87175,-48.45 -22.87238,-48.45091 -22.87114,-48.45408 -22.8704,-48.4542 -22.8698)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-nossa-senhora-de-fatima'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Nova Botucatu', 'vila-nova-botucatu', 'sp-botucatu-vila-nova-botucatu', true, 87)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45634 -22.86941,-48.45687 -22.86956,-48.45955 -22.86873,-48.46173 -22.86921,-48.46168 -22.86803,-48.46111 -22.86822,-48.45494 -22.86301,-48.45463 -22.8636,-48.45268 -22.86687,-48.45456 -22.86751,-48.45408 -22.8704,-48.45577 -22.87014,-48.45589 -22.86936,-48.45634 -22.86941)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-nova-botucatu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Paraíso', 'vila-paraiso', 'sp-botucatu-vila-paraiso', true, 88)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.452 -22.88678,-48.4528 -22.892,-48.45764 -22.89019,-48.4573 -22.88673,-48.452 -22.88678)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-paraiso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Paulista', 'vila-paulista', 'sp-botucatu-vila-paulista', true, 89)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.46677 -22.86636,-48.46168 -22.86803,-48.46173 -22.86921,-48.46789 -22.86903,-48.46958 -22.86987,-48.47 -22.86892,-48.46948 -22.86792,-48.47137 -22.86694,-48.46998 -22.86468,-48.46677 -22.86636)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-paulista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Pinheiro Machado', 'vila-pinheiro-machado', 'sp-botucatu-vila-pinheiro-machado', true, 90)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45322 -22.86584,-48.45428 -22.86413,-48.45014 -22.86148,-48.44896 -22.8631,-48.44701 -22.86183,-48.44685 -22.86279,-48.45268 -22.86687,-48.45322 -22.86584)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-pinheiro-machado'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Rodrigues Alves', 'vila-rodrigues-alves', 'sp-botucatu-vila-rodrigues-alves', true, 91)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.42894 -22.89246,-48.42654 -22.89341,-48.42706 -22.89562,-48.42656 -22.89605,-48.42697 -22.89734,-48.42896 -22.89681,-48.4314 -22.8948,-48.43657 -22.89244,-48.43644 -22.89068,-48.43765 -22.89062,-48.43766 -22.88964,-48.43449 -22.88983,-48.43454 -22.89078,-48.42986 -22.89145,-48.42725 -22.88579,-48.42712 -22.88404,-48.42592 -22.88358,-48.42516 -22.88591,-48.42595 -22.88649,-48.42607 -22.88767,-48.42692 -22.88759,-48.42708 -22.88896,-48.42821 -22.88942,-48.42894 -22.89246)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-rodrigues-alves'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Santa Therezinha Do Menino Jesus', 'vila-santa-therezinha-do-menino-jesus', 'sp-botucatu-vila-santa-therezinha-do-menino-jesus', true, 92)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.44592 -22.90255,-48.44574 -22.89966,-48.44184 -22.8998,-48.44192 -22.90081,-48.4427 -22.90075,-48.44286 -22.90275,-48.44302 -22.90479,-48.44489 -22.90465,-48.44506 -22.90664,-48.44624 -22.90659,-48.44592 -22.90255)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-santa-therezinha-do-menino-jesus'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Santana', 'vila-santana', 'sp-botucatu-vila-santana', true, 93)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.4528 -22.89603,-48.45368 -22.89605,-48.45364 -22.89446,-48.45118 -22.8947,-48.45079 -22.89518,-48.45102 -22.8954,-48.45086 -22.89847,-48.45129 -22.89884,-48.45264 -22.89851,-48.4528 -22.89603)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-santana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila São Benedito', 'vila-sao-benedito', 'sp-botucatu-vila-sao-benedito', true, 94)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45129 -22.89884,-48.44881 -22.89941,-48.45403 -22.90578,-48.45439 -22.9052,-48.45516 -22.90261,-48.4543 -22.90197,-48.45308 -22.89872,-48.45129 -22.89884)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-sao-benedito'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila São Judas Thadeu / Jardim Dona Carolina', 'vila-sao-judas-thadeu-jardim-dona-carolina', 'sp-botucatu-vila-sao-judas-thadeu-jardim-dona-carolina', true, 95)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45202 -22.89307,-48.45385 -22.89289,-48.45377 -22.89202,-48.45521 -22.89188,-48.45515 -22.89111,-48.4528 -22.892,-48.452 -22.88678,-48.4507 -22.88686,-48.45037 -22.88855,-48.44947 -22.88861,-48.44825 -22.88871,-48.44964 -22.89326,-48.45202 -22.89307)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-sao-judas-thadeu-jardim-dona-carolina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila São Lúcio', 'vila-sao-lucio', 'sp-botucatu-vila-sao-lucio', true, 96)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.44747 -22.8783,-48.4458 -22.87975,-48.44619 -22.88338,-48.44895 -22.88324,-48.44889 -22.88149,-48.44973 -22.88145,-48.44986 -22.88318,-48.45242 -22.88301,-48.45298 -22.88422,-48.45423 -22.88482,-48.45344 -22.88294,-48.4553 -22.88288,-48.45698 -22.88349,-48.45528 -22.88193,-48.45417 -22.87942,-48.45308 -22.87976,-48.45126 -22.87503,-48.44585 -22.87597,-48.44487 -22.87552,-48.4447 -22.87574,-48.44592 -22.877,-48.44768 -22.8781,-48.44747 -22.8783)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-sao-lucio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila São Luiz', 'vila-sao-luiz', 'sp-botucatu-vila-sao-luiz', true, 97)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45825 -22.87885,-48.45913 -22.87909,-48.4593 -22.87814,-48.45235 -22.87512,-48.45127 -22.87511,-48.45308 -22.87976,-48.45417 -22.87942,-48.45478 -22.88137,-48.45529 -22.88179,-48.45698 -22.88335,-48.45688 -22.88366,-48.45783 -22.88405,-48.45909 -22.88242,-48.45742 -22.88146,-48.45825 -22.87885)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-sao-luiz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Botucatu', 'botucatu', 'Vila Sônia', 'vila-sonia', 'sp-botucatu-vila-sonia', true, 98)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'botucatu', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.45735 -22.89434,-48.45849 -22.88994,-48.45514 -22.89093,-48.45521 -22.89188,-48.45377 -22.89202,-48.45385 -22.89289,-48.45076 -22.89317,-48.45111 -22.8947,-48.452 -22.89477,-48.45364 -22.89446,-48.45376 -22.89473,-48.45368 -22.89605,-48.4528 -22.89603,-48.45264 -22.89851,-48.45364 -22.89958,-48.4543 -22.90197,-48.45516 -22.90261,-48.45735 -22.89434)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'botucatu' AND n.slug = 'vila-sonia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Bragança Paulista (3507605) — 60 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'braganca-paulista', 'Bragança Paulista', '/maps/sp-braganca-paulista.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Água Comprida', 'agua-comprida', 'sp-braganca-paulista-agua-comprida', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45594 -22.96744,-46.45381 -22.9607,-46.4523 -22.95915,-46.45057 -22.95636,-46.44964 -22.95296,-46.44826 -22.95139,-46.44798 -22.95163,-46.4476 -22.95098,-46.44722 -22.95119,-46.4472 -22.95079,-46.44674 -22.9513,-46.44605 -22.95121,-46.44568 -22.95045,-46.44526 -22.9545,-46.44395 -22.95432,-46.44258 -22.95468,-46.44166 -22.95429,-46.44122 -22.95358,-46.44011 -22.9535,-46.43961 -22.9537,-46.43844 -22.95553,-46.43635 -22.95636,-46.43647 -22.95804,-46.43731 -22.95918,-46.43692 -22.95976,-46.43684 -22.96119,-46.43791 -22.96328,-46.43755 -22.96414,-46.43563 -22.96477,-46.4337 -22.96223,-46.43294 -22.96209,-46.43171 -22.96592,-46.43208 -22.96762,-46.43442 -22.96911,-46.43551 -22.96882,-46.43687 -22.97036,-46.43897 -22.97489,-46.43963 -22.9752,-46.44081 -22.97503,-46.44055 -22.97832,-46.44121 -22.97801,-46.44279 -22.97821,-46.44159 -22.97959,-46.44225 -22.98276,-46.44293 -22.98413,-46.44271 -22.98519,-46.4431 -22.98603,-46.44237 -22.98635,-46.44197 -22.98717,-46.44282 -22.99223,-46.44458 -22.99422,-46.44629 -22.99378,-46.44799 -22.99438,-46.44813 -22.99595,-46.44721 -22.99756,-46.44805 -22.99873,-46.4498 -22.99907,-46.45359 -22.99868,-46.45403 -22.99926,-46.45403 -23.00112,-46.45507 -23.00378,-46.45923 -23.00409,-46.46085 -23.00569,-46.46256 -23.00966,-46.46412 -23.00933,-46.46484 -23.00885,-46.46466 -23.00722,-46.46594 -23.00488,-46.46918 -23.00414,-46.46842 -23.0025,-46.46804 -23.00002,-46.4709 -22.99646,-46.4709 -22.99435,-46.47251 -22.99616,-46.47648 -22.99915,-46.4772 -22.9986,-46.47812 -22.99865,-46.47849 -22.99993,-46.47967 -22.99937,-46.48632 -23.00003,-46.48815 -22.99819,-46.48671 -22.99381,-46.48446 -22.99091,-46.48486 -22.99019,-46.48774 -22.98917,-46.48943 -22.98908,-46.49019 -22.98921,-46.49183 -22.9904,-46.49529 -22.99136,-46.49522 -22.98998,-46.49415 -22.98944,-46.49296 -22.98971,-46.49207 -22.98914,-46.49228 -22.98725,-46.49175 -22.98599,-46.49036 -22.98516,-46.48982 -22.98259,-46.48654 -22.98238,-46.48348 -22.9836,-46.47964 -22.98391,-46.47657 -22.98249,-46.47253 -22.98148,-46.47139 -22.98163,-46.47015 -22.98249,-46.46683 -22.9823,-46.46621 -22.98143,-46.465 -22.98098,-46.46425 -22.98019,-46.462 -22.97572,-46.45946 -22.97306,-46.45924 -22.97124,-46.45792 -22.96949,-46.45641 -22.96855,-46.45594 -22.96744)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'agua-comprida'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'América', 'america', 'sp-braganca-paulista-america', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54646 -22.95578,-46.54603 -22.95776,-46.54451 -22.95955,-46.54405 -22.96077,-46.5439 -22.9636,-46.54487 -22.96579,-46.54671 -22.96656,-46.55088 -22.96635,-46.55781 -22.9697,-46.5599 -22.96981,-46.55949 -22.96865,-46.55738 -22.96562,-46.55721 -22.9636,-46.55768 -22.96167,-46.55752 -22.96079,-46.55652 -22.96007,-46.55691 -22.95847,-46.55611 -22.9579,-46.55665 -22.95689,-46.55319 -22.95368,-46.54927 -22.9524,-46.54719 -22.95316,-46.54646 -22.95578)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'america'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Aparecida', 'aparecida', 'sp-braganca-paulista-aparecida', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52881 -22.95794,-46.52928 -22.9601,-46.53172 -22.96308,-46.53074 -22.96476,-46.53131 -22.96604,-46.53127 -22.96813,-46.5339 -22.96825,-46.53598 -22.96992,-46.53638 -22.96933,-46.53679 -22.96946,-46.53469 -22.96643,-46.53624 -22.96397,-46.53714 -22.96211,-46.53835 -22.96071,-46.54003 -22.95229,-46.52883 -22.94991,-46.52918 -22.95356,-46.52867 -22.95654,-46.52881 -22.95794)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'aparecida'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Araras', 'araras', 'sp-braganca-paulista-araras', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54394 -22.8386,-46.54169 -22.83835,-46.53897 -22.83643,-46.53681 -22.83635,-46.53426 -22.8342,-46.53456 -22.83354,-46.53424 -22.83217,-46.53253 -22.83235,-46.53176 -22.83327,-46.53054 -22.83375,-46.53038 -22.83317,-46.52936 -22.83235,-46.52962 -22.83199,-46.52908 -22.83044,-46.52852 -22.83027,-46.52847 -22.8296,-46.52732 -22.82841,-46.5275 -22.82687,-46.52513 -22.82848,-46.52299 -22.82843,-46.5142 -22.82204,-46.51237 -22.82154,-46.50614 -22.82214,-46.50132 -22.82448,-46.5005 -22.82639,-46.50069 -22.82729,-46.50648 -22.83607,-46.50875 -22.84255,-46.51049 -22.84628,-46.51078 -22.8498,-46.51756 -22.8509,-46.521 -22.8527,-46.52352 -22.85487,-46.5257 -22.85382,-46.52663 -22.8523,-46.52791 -22.85141,-46.52968 -22.8518,-46.53281 -22.85555,-46.53487 -22.85599,-46.53976 -22.85817,-46.53975 -22.85972,-46.54235 -22.85808,-46.546 -22.84697,-46.54698 -22.84563,-46.54986 -22.84331,-46.55134 -22.83942,-46.55047 -22.83778,-46.54787 -22.83587,-46.54522 -22.83648,-46.54548 -22.83875,-46.54394 -22.8386)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'araras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Atibaianos', 'atibaianos', 'sp-braganca-paulista-atibaianos', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.62092 -22.87175,-46.62258 -22.87136,-46.62382 -22.87041,-46.62577 -22.86571,-46.62876 -22.8639,-46.62989 -22.86248,-46.63227 -22.8618,-46.63316 -22.86115,-46.634 -22.85893,-46.63685 -22.85638,-46.63654 -22.85381,-46.63711 -22.85152,-46.64151 -22.8489,-46.6407 -22.84655,-46.63492 -22.84024,-46.62928 -22.83663,-46.62447 -22.83295,-46.62086 -22.8318,-46.61777 -22.83133,-46.60705 -22.82606,-46.60593 -22.8259,-46.60436 -22.82767,-46.60379 -22.82912,-46.60038 -22.83291,-46.59947 -22.8364,-46.59884 -22.83727,-46.59628 -22.83864,-46.58268 -22.85085,-46.58601 -22.85059,-46.59008 -22.85095,-46.59276 -22.85202,-46.594 -22.85205,-46.5983 -22.85334,-46.6007 -22.85463,-46.60123 -22.85869,-46.60284 -22.86261,-46.60221 -22.86348,-46.60316 -22.86367,-46.60302 -22.86487,-46.60375 -22.86486,-46.60361 -22.86563,-46.60533 -22.86652,-46.6086 -22.87094,-46.60679 -22.87223,-46.60761 -22.87353,-46.60745 -22.87471,-46.60859 -22.87671,-46.61004 -22.87676,-46.61073 -22.87595,-46.61392 -22.87414,-46.62092 -22.87175)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'atibaianos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Bacci', 'bacci', 'sp-braganca-paulista-bacci', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48348 -22.9836,-46.4877 -22.98224,-46.48982 -22.98259,-46.49005 -22.98343,-46.49228 -22.98174,-46.4938 -22.9816,-46.49485 -22.98197,-46.49531 -22.98158,-46.49168 -22.97963,-46.48958 -22.97702,-46.48113 -22.95903,-46.47901 -22.94889,-46.4694 -22.93259,-46.46742 -22.93091,-46.45896 -22.92747,-46.45878 -22.92803,-46.458 -22.92808,-46.45833 -22.92862,-46.45758 -22.9292,-46.45753 -22.9299,-46.45638 -22.92941,-46.45523 -22.9299,-46.45487 -22.92934,-46.45453 -22.92966,-46.4543 -22.92916,-46.45338 -22.92897,-46.45312 -22.92936,-46.45346 -22.93025,-46.45295 -22.93073,-46.45322 -22.93179,-46.45211 -22.93267,-46.45305 -22.93281,-46.4531 -22.93313,-46.45228 -22.93345,-46.45218 -22.9339,-46.45135 -22.93365,-46.45049 -22.93406,-46.45018 -22.93465,-46.4497 -22.93446,-46.44955 -22.93482,-46.44915 -22.93449,-46.44852 -22.93563,-46.44794 -22.93583,-46.44814 -22.93637,-46.44873 -22.93658,-46.44869 -22.93788,-46.45007 -22.93821,-46.45 -22.93895,-46.45058 -22.93893,-46.45127 -22.9396,-46.45063 -22.93997,-46.45119 -22.9405,-46.45064 -22.94084,-46.45103 -22.94205,-46.45076 -22.94421,-46.44977 -22.9443,-46.45009 -22.94472,-46.44968 -22.94488,-46.44964 -22.94545,-46.44989 -22.94574,-46.44964 -22.94632,-46.4505 -22.94634,-46.44975 -22.94746,-46.45032 -22.94793,-46.44975 -22.94877,-46.45024 -22.94905,-46.45069 -22.95016,-46.44927 -22.95063,-46.44907 -22.95134,-46.44832 -22.95079,-46.44826 -22.95139,-46.44983 -22.95333,-46.45086 -22.95691,-46.45381 -22.9607,-46.45623 -22.96825,-46.45792 -22.96949,-46.45924 -22.97124,-46.45946 -22.97306,-46.462 -22.97572,-46.46425 -22.98019,-46.465 -22.98098,-46.46621 -22.98143,-46.46683 -22.9823,-46.46796 -22.98256,-46.47015 -22.98249,-46.47139 -22.98163,-46.47253 -22.98148,-46.47657 -22.98249,-46.47964 -22.98391,-46.48348 -22.9836)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'bacci'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Baronesa', 'baronesa', 'sp-braganca-paulista-baronesa', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.70554 -22.98514,-46.70605 -22.98407,-46.7079 -22.98317,-46.71004 -22.98356,-46.71099 -22.98415,-46.7117 -22.98406,-46.71218 -22.98198,-46.71401 -22.98095,-46.71569 -22.97757,-46.71633 -22.97734,-46.71589 -22.97589,-46.71668 -22.97498,-46.71575 -22.97368,-46.71268 -22.97183,-46.70657 -22.96965,-46.70617 -22.97061,-46.70665 -22.97276,-46.70712 -22.97374,-46.70803 -22.97402,-46.70835 -22.97463,-46.7078 -22.97605,-46.70607 -22.97578,-46.70488 -22.9765,-46.70325 -22.97659,-46.70235 -22.9762,-46.70081 -22.97408,-46.6993 -22.97368,-46.69833 -22.97384,-46.6955 -22.97593,-46.69253 -22.97672,-46.69078 -22.9778,-46.69072 -22.98145,-46.6903 -22.98187,-46.68656 -22.98614,-46.68551 -22.98816,-46.68471 -22.99145,-46.6822 -22.99473,-46.68396 -22.99657,-46.68477 -22.99861,-46.68112 -23.00074,-46.67921 -23.00255,-46.67786 -23.00305,-46.68024 -23.0059,-46.6821 -23.00687,-46.68225 -23.00753,-46.68328 -23.008,-46.68414 -23.00954,-46.68547 -23.01033,-46.6876 -23.01029,-46.68831 -23.01082,-46.68916 -23.01004,-46.68997 -23.01018,-46.69092 -23.00978,-46.69274 -23.01169,-46.69438 -23.01103,-46.69524 -23.01128,-46.69587 -23.00989,-46.69966 -23.00967,-46.70139 -23.0104,-46.7021 -23.01024,-46.70268 -23.00855,-46.70167 -23.00758,-46.70126 -23.00592,-46.70201 -23.00465,-46.70373 -23.00381,-46.70404 -23.00307,-46.70369 -23.00125,-46.70296 -23.00075,-46.70152 -23.0006,-46.70144 -23.00013,-46.70347 -22.99701,-46.70377 -22.99453,-46.70573 -22.99161,-46.70435 -22.99025,-46.70543 -22.98835,-46.70655 -22.98773,-46.70679 -22.98719,-46.70681 -22.98602,-46.70554 -22.98514)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'baronesa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Barreiro', 'barreiro', 'sp-braganca-paulista-barreiro', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.70657 -22.96965,-46.71158 -22.97134,-46.71575 -22.97368,-46.71596 -22.97273,-46.71714 -22.97178,-46.71767 -22.97019,-46.71905 -22.97011,-46.72088 -22.9683,-46.72039 -22.96668,-46.71865 -22.96569,-46.71795 -22.96458,-46.71672 -22.96458,-46.71593 -22.96292,-46.71492 -22.96188,-46.71425 -22.9617,-46.71279 -22.9596,-46.71286 -22.95872,-46.71251 -22.95841,-46.70968 -22.95813,-46.70946 -22.95909,-46.70736 -22.95887,-46.70697 -22.95918,-46.70483 -22.9585,-46.70336 -22.95986,-46.69934 -22.9577,-46.69828 -22.95813,-46.6974 -22.95703,-46.69756 -22.95637,-46.69683 -22.95449,-46.69415 -22.95341,-46.69386 -22.9507,-46.69313 -22.94977,-46.69324 -22.94926,-46.69204 -22.94809,-46.69027 -22.94825,-46.68817 -22.94492,-46.68637 -22.94316,-46.6862 -22.94267,-46.68662 -22.94174,-46.68318 -22.94206,-46.67474 -22.9444,-46.66534 -22.94465,-46.6604 -22.9434,-46.65215 -22.94503,-46.65203 -22.94617,-46.65258 -22.94837,-46.65051 -22.95117,-46.64968 -22.95296,-46.65026 -22.95352,-46.65355 -22.95435,-46.65467 -22.95808,-46.6541 -22.96095,-46.65944 -22.95832,-46.6617 -22.95783,-46.66468 -22.95619,-46.66629 -22.96164,-46.66758 -22.9614,-46.6722 -22.95935,-46.6731 -22.95784,-46.67333 -22.95613,-46.67404 -22.95526,-46.67897 -22.95598,-46.68033 -22.96006,-46.68291 -22.96408,-46.68992 -22.97081,-46.69585 -22.97573,-46.69785 -22.97406,-46.6993 -22.97368,-46.70112 -22.97428,-46.7021 -22.97594,-46.70325 -22.97659,-46.70488 -22.9765,-46.70607 -22.97578,-46.7078 -22.97605,-46.70835 -22.97463,-46.70803 -22.97402,-46.70712 -22.97374,-46.70665 -22.97276,-46.70617 -22.97061,-46.70657 -22.96965)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'barreiro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Bianchi', 'bianchi', 'sp-braganca-paulista-bianchi', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52056 -22.93745,-46.52407 -22.93959,-46.52758 -22.94115,-46.532 -22.94096,-46.53498 -22.94179,-46.53608 -22.93806,-46.53576 -22.93722,-46.53571 -22.93373,-46.53307 -22.93311,-46.53033 -22.93164,-46.53012 -22.93099,-46.53061 -22.93011,-46.53002 -22.93004,-46.5262 -22.92828,-46.52582 -22.92758,-46.52513 -22.92737,-46.52349 -22.92708,-46.52174 -22.92764,-46.5209 -22.92893,-46.52107 -22.93119,-46.52056 -22.93232,-46.51886 -22.93311,-46.51873 -22.93378,-46.51815 -22.9342,-46.51566 -22.93487,-46.52056 -22.93745)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'bianchi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Biriçá', 'birica', 'sp-braganca-paulista-birica', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.6822 -22.99473,-46.68471 -22.99145,-46.68551 -22.98816,-46.68656 -22.98614,-46.69072 -22.98145,-46.69078 -22.9778,-46.69253 -22.97672,-46.69585 -22.97573,-46.68992 -22.97081,-46.68291 -22.96408,-46.68033 -22.96006,-46.67897 -22.95598,-46.67404 -22.95526,-46.67333 -22.95613,-46.6731 -22.95784,-46.67211 -22.95943,-46.66987 -22.96059,-46.66629 -22.96164,-46.66468 -22.95619,-46.6617 -22.95783,-46.65944 -22.95832,-46.6541 -22.96095,-46.65413 -22.96177,-46.6487 -22.96066,-46.6489 -22.96019,-46.64709 -22.95989,-46.64661 -22.95688,-46.6456 -22.95545,-46.64148 -22.95977,-46.63948 -22.95957,-46.63776 -22.95818,-46.6346 -22.95946,-46.63374 -22.96043,-46.63414 -22.96133,-46.63392 -22.96176,-46.63248 -22.96334,-46.63258 -22.9642,-46.63272 -22.96641,-46.63237 -22.96705,-46.63089 -22.96703,-46.62949 -22.9677,-46.63186 -22.9693,-46.63274 -22.97047,-46.63622 -22.97206,-46.63814 -22.97391,-46.64261 -22.98136,-46.64958 -22.98883,-46.65122 -22.98988,-46.65441 -22.98987,-46.65665 -22.99067,-46.66109 -22.99344,-46.66171 -22.99437,-46.66191 -22.99919,-46.6631 -22.99758,-46.66531 -22.99747,-46.66642 -22.99805,-46.66696 -22.9991,-46.6689 -22.99915,-46.67065 -23.00021,-46.67137 -22.99965,-46.6723 -22.99973,-46.67381 -22.99923,-46.67616 -23.00078,-46.67654 -23.00193,-46.67764 -23.00247,-46.67786 -23.00305,-46.67921 -23.00255,-46.68112 -23.00074,-46.68477 -22.99861,-46.68396 -22.99657,-46.6822 -22.99473)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'birica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Birica do Campo Novo', 'birica-do-campo-novo', 'sp-braganca-paulista-birica-do-campo-novo', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.6543 -22.94134,-46.65257 -22.93867,-46.65096 -22.93452,-46.65084 -22.9326,-46.64913 -22.92883,-46.64876 -22.92685,-46.64779 -22.92526,-46.64746 -22.92357,-46.64539 -22.92805,-46.64371 -22.92904,-46.64239 -22.92911,-46.63902 -22.93037,-46.63691 -22.9299,-46.63386 -22.93035,-46.632 -22.93214,-46.63116 -22.93535,-46.63001 -22.93559,-46.62801 -22.93462,-46.62557 -22.93455,-46.62375 -22.93385,-46.62263 -22.93282,-46.62165 -22.93288,-46.61935 -22.93202,-46.61939 -22.93268,-46.61509 -22.93888,-46.61403 -22.94152,-46.61388 -22.9444,-46.61383 -22.94667,-46.61323 -22.94701,-46.61056 -22.9478,-46.60863 -22.94699,-46.60809 -22.94891,-46.60728 -22.95011,-46.6073 -22.95156,-46.60513 -22.95253,-46.60488 -22.95378,-46.60381 -22.95484,-46.6033 -22.95489,-46.60192 -22.95403,-46.60275 -22.95488,-46.6039 -22.95532,-46.61471 -22.95451,-46.62289 -22.94726,-46.63361 -22.9426,-46.6353 -22.9427,-46.63859 -22.94467,-46.64642 -22.94621,-46.65438 -22.94456,-46.6543 -22.94134)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'birica-do-campo-novo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Boa Vista', 'boa-vista', 'sp-braganca-paulista-boa-vista', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51247 -23.02356,-46.51121 -23.01961,-46.51126 -23.01829,-46.50976 -23.018,-46.50929 -23.0172,-46.50915 -23.01637,-46.51018 -23.015,-46.50901 -23.01327,-46.50835 -23.01116,-46.50923 -23.00932,-46.51069 -23.00762,-46.51095 -23.00682,-46.51063 -23.00597,-46.5089 -23.00617,-46.50588 -23.00752,-46.50415 -23.00774,-46.50252 -23.00626,-46.5017 -23.00653,-46.50062 -23.00595,-46.50101 -23.00443,-46.50282 -23.0024,-46.50366 -23.00194,-46.50749 -23.00267,-46.50823 -23.00308,-46.50857 -23.00388,-46.50995 -23.00399,-46.50986 -23.00176,-46.51124 -22.99786,-46.51055 -22.99634,-46.50919 -22.99489,-46.50937 -22.99356,-46.50868 -22.99426,-46.50729 -22.99473,-46.50241 -22.99483,-46.50038 -22.99345,-46.49779 -22.99273,-46.49529 -22.99136,-46.49183 -22.9904,-46.49019 -22.98921,-46.48943 -22.98908,-46.48655 -22.98949,-46.48486 -22.99019,-46.48446 -22.99091,-46.48671 -22.99381,-46.48815 -22.99819,-46.48813 -23.00318,-46.48902 -23.00529,-46.48951 -23.0089,-46.49179 -23.01232,-46.49271 -23.01504,-46.4924 -23.01634,-46.49348 -23.01731,-46.49352 -23.02087,-46.49321 -23.02139,-46.49809 -23.02712,-46.50043 -23.02785,-46.50153 -23.02755,-46.50277 -23.02637,-46.50447 -23.02616,-46.50658 -23.02665,-46.50734 -23.02785,-46.5121 -23.02835,-46.51144 -23.02631,-46.51239 -23.02617,-46.51221 -23.02516,-46.51271 -23.02417,-46.51247 -23.02356)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'boa-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Bocaina', 'bocaina', 'sp-braganca-paulista-bocaina', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.623 -22.9948,-46.62305 -22.9943,-46.62158 -22.99358,-46.62088 -22.99129,-46.61721 -22.99008,-46.61598 -22.98847,-46.61563 -22.98737,-46.61436 -22.98685,-46.61288 -22.98717,-46.61093 -22.98679,-46.60718 -22.98437,-46.60266 -22.97942,-46.60149 -22.97703,-46.58706 -22.97862,-46.58405 -22.97948,-46.57767 -22.98262,-46.57548 -22.98322,-46.57363 -22.98439,-46.57038 -22.98811,-46.56988 -22.98953,-46.56997 -22.99286,-46.56962 -22.99414,-46.56693 -22.9954,-46.56493 -22.99745,-46.56307 -22.99781,-46.56183 -22.99868,-46.55955 -22.99742,-46.5569 -22.99818,-46.55545 -22.99791,-46.55492 -22.99837,-46.55432 -23.00115,-46.55293 -23.00236,-46.55281 -23.00367,-46.55205 -23.00461,-46.55298 -23.01252,-46.55421 -23.0159,-46.55517 -23.01675,-46.55742 -23.0173,-46.56269 -23.01751,-46.56891 -23.01866,-46.56962 -23.02122,-46.57087 -23.02112,-46.57171 -23.02148,-46.57658 -23.02142,-46.5768 -23.02185,-46.57804 -23.02179,-46.57808 -23.02468,-46.57862 -23.02479,-46.57926 -23.02401,-46.57915 -23.02242,-46.57961 -23.02092,-46.5791 -23.01863,-46.57977 -23.01808,-46.58095 -23.01866,-46.58182 -23.02059,-46.58254 -23.02096,-46.58321 -23.0208,-46.58372 -23.01993,-46.58546 -23.01994,-46.58678 -23.01835,-46.58779 -23.01804,-46.58972 -23.01836,-46.59196 -23.01995,-46.59317 -23.01961,-46.59419 -23.0201,-46.59568 -23.01994,-46.59726 -23.02032,-46.59836 -23.02001,-46.59938 -23.01875,-46.6005 -23.01813,-46.60464 -23.01794,-46.60698 -23.01853,-46.61138 -23.01655,-46.61806 -23.01651,-46.61906 -23.01689,-46.62013 -23.01662,-46.62201 -23.01491,-46.62192 -23.01317,-46.6208 -23.01006,-46.62053 -23.00806,-46.62101 -23.00715,-46.6202 -23.00727,-46.61764 -23.00585,-46.61615 -23.00415,-46.61842 -23.00424,-46.61914 -23.00266,-46.62331 -22.99865,-46.62342 -22.99677,-46.623 -22.9948)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'bocaina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Bom Retiro', 'bom-retiro', 'sp-braganca-paulista-bom-retiro', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52014 -22.9635,-46.52372 -22.96253,-46.52579 -22.96281,-46.52728 -22.96253,-46.53001 -22.96096,-46.52924 -22.96001,-46.52866 -22.95704,-46.52918 -22.95356,-46.52883 -22.94991,-46.52402 -22.94821,-46.51899 -22.95348,-46.51837 -22.95524,-46.51673 -22.95603,-46.51542 -22.9572,-46.51476 -22.95918,-46.51476 -22.96276,-46.51543 -22.96384,-46.51533 -22.96509,-46.51483 -22.96563,-46.5125 -22.96602,-46.51142 -22.9667,-46.50981 -22.97136,-46.5072 -22.97412,-46.50345 -22.9791,-46.50221 -22.98007,-46.49968 -22.98035,-46.49678 -22.98166,-46.4955 -22.98132,-46.49525 -22.98175,-46.49228 -22.98174,-46.48994 -22.98346,-46.49036 -22.98516,-46.4919 -22.98618,-46.49234 -22.98753,-46.49195 -22.9888,-46.49234 -22.98946,-46.49328 -22.98975,-46.49446 -22.98957,-46.49522 -22.98998,-46.49529 -22.99136,-46.49644 -22.99218,-46.50038 -22.99345,-46.50241 -22.99483,-46.50729 -22.99473,-46.50868 -22.99426,-46.50937 -22.99356,-46.50939 -22.99292,-46.50935 -22.99242,-46.50846 -22.99157,-46.50875 -22.99136,-46.51289 -22.99447,-46.51275 -22.9922,-46.51323 -22.99047,-46.51476 -22.98902,-46.51699 -22.9881,-46.51602 -22.98268,-46.51456 -22.98279,-46.51448 -22.98209,-46.51659 -22.98155,-46.51649 -22.97699,-46.51948 -22.97264,-46.51783 -22.97036,-46.52062 -22.96754,-46.52009 -22.96627,-46.52326 -22.96463,-46.5229 -22.96394,-46.52072 -22.96426,-46.52014 -22.9635)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'bom-retiro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Brasil', 'brasil', 'sp-braganca-paulista-brasil', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55021 -22.9385,-46.55302 -22.93689,-46.55449 -22.9367,-46.55573 -22.93709,-46.55681 -22.93466,-46.55646 -22.93257,-46.54889 -22.91533,-46.54725 -22.91594,-46.55013 -22.92233,-46.55021 -22.9235,-46.54798 -22.92647,-46.54215 -22.92806,-46.54288 -22.92823,-46.54337 -22.92885,-46.54258 -22.92918,-46.54254 -22.93113,-46.54409 -22.93079,-46.5436 -22.93244,-46.54267 -22.933,-46.54368 -22.93347,-46.54346 -22.93585,-46.54521 -22.93638,-46.54494 -22.93747,-46.54533 -22.93742,-46.54667 -22.94016,-46.55021 -22.9385)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'brasil'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Caetanos', 'caetanos', 'sp-braganca-paulista-caetanos', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55791 -22.90655,-46.55831 -22.90826,-46.55946 -22.91027,-46.55901 -22.91228,-46.55917 -22.91368,-46.5635 -22.91757,-46.56246 -22.9181,-46.56082 -22.91996,-46.55958 -22.92062,-46.55959 -22.92207,-46.55905 -22.92348,-46.55809 -22.92314,-46.55762 -22.92381,-46.55718 -22.92883,-46.55749 -22.93044,-46.55798 -22.93067,-46.55931 -22.92667,-46.565 -22.92481,-46.5662 -22.92385,-46.56667 -22.92255,-46.56645 -22.92028,-46.56712 -22.91993,-46.56878 -22.9203,-46.56967 -22.91973,-46.57662 -22.9095,-46.57829 -22.90619,-46.58031 -22.90439,-46.58533 -22.90141,-46.58691 -22.90115,-46.59432 -22.89835,-46.59669 -22.89646,-46.60405 -22.89335,-46.60557 -22.89134,-46.60837 -22.88628,-46.60932 -22.87869,-46.60992 -22.87719,-46.60874 -22.87718,-46.60494 -22.87835,-46.60218 -22.87967,-46.60043 -22.88123,-46.59912 -22.88028,-46.59728 -22.87982,-46.59639 -22.88056,-46.59575 -22.88134,-46.59559 -22.88246,-46.59587 -22.88323,-46.59671 -22.88391,-46.60159 -22.885,-46.60459 -22.88404,-46.60491 -22.8846,-46.60405 -22.88573,-46.60413 -22.88662,-46.60235 -22.88765,-46.60205 -22.89065,-46.60116 -22.88984,-46.59948 -22.88994,-46.59915 -22.89045,-46.59961 -22.89202,-46.59895 -22.89307,-46.5977 -22.8919,-46.59581 -22.89143,-46.59526 -22.89236,-46.59377 -22.8929,-46.59335 -22.89349,-46.59375 -22.89405,-46.59499 -22.89401,-46.59548 -22.89476,-46.59371 -22.89576,-46.59311 -22.89449,-46.59084 -22.89464,-46.59071 -22.8952,-46.5917 -22.89598,-46.59399 -22.8965,-46.59412 -22.89757,-46.5935 -22.89771,-46.59223 -22.89652,-46.59156 -22.89773,-46.59056 -22.89687,-46.58842 -22.89688,-46.58812 -22.89729,-46.58901 -22.89798,-46.5887 -22.89852,-46.587 -22.89778,-46.58562 -22.89975,-46.58517 -22.89958,-46.58509 -22.8987,-46.58454 -22.89826,-46.58423 -22.8994,-46.58253 -22.89903,-46.58227 -22.89942,-46.58257 -22.9006,-46.58196 -22.90122,-46.58124 -22.90002,-46.58012 -22.89949,-46.57966 -22.89974,-46.57961 -22.90082,-46.57873 -22.90104,-46.5774 -22.90219,-46.57636 -22.90142,-46.5753 -22.90184,-46.57546 -22.90028,-46.57518 -22.8995,-46.57446 -22.89952,-46.5742 -22.90009,-46.57362 -22.90028,-46.57238 -22.90001,-46.57219 -22.90043,-46.57258 -22.90121,-46.57213 -22.90211,-46.57167 -22.90226,-46.57101 -22.90143,-46.57036 -22.9013,-46.56988 -22.90299,-46.56789 -22.90309,-46.56668 -22.9043,-46.56613 -22.90309,-46.56518 -22.90313,-46.56443 -22.90251,-46.56351 -22.90346,-46.56306 -22.90343,-46.56264 -22.90239,-46.56172 -22.90209,-46.56164 -22.90123,-46.56008 -22.9015,-46.55969 -22.90052,-46.55855 -22.89965,-46.55704 -22.90029,-46.55718 -22.90073,-46.55819 -22.9011,-46.55805 -22.90158,-46.55678 -22.90162,-46.5561 -22.90202,-46.55511 -22.90181,-46.55332 -22.90341,-46.5513 -22.90219,-46.5511 -22.90246,-46.55175 -22.90354,-46.55136 -22.90401,-46.54951 -22.90237,-46.54893 -22.90271,-46.54918 -22.90404,-46.54866 -22.90439,-46.54621 -22.90411,-46.54506 -22.9036,-46.54359 -22.90398,-46.54661 -22.91066,-46.55461 -22.9077,-46.55318 -22.90427,-46.55354 -22.90413,-46.5568 -22.90384,-46.55791 -22.90655)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'caetanos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Caeté', 'caete', 'sp-braganca-paulista-caete', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55206 -22.9845,-46.55213 -22.9833,-46.54966 -22.98338,-46.54842 -22.98297,-46.54557 -22.98374,-46.54379 -22.9836,-46.54376 -22.98082,-46.54466 -22.97885,-46.54488 -22.97807,-46.54457 -22.97787,-46.54545 -22.97552,-46.54495 -22.97486,-46.54208 -22.98003,-46.54018 -22.97984,-46.54054 -22.98253,-46.54005 -22.98504,-46.54019 -22.98835,-46.53988 -22.98984,-46.53735 -22.98904,-46.53002 -22.99176,-46.52878 -22.99574,-46.52997 -22.99856,-46.53255 -22.99895,-46.53403 -23.00296,-46.53648 -23.00339,-46.5377 -23.00495,-46.53941 -23.00495,-46.54122 -23.0057,-46.54534 -23.00586,-46.55258 -23.00997,-46.55243 -23.00751,-46.55205 -23.00461,-46.55281 -23.00367,-46.55293 -23.00236,-46.55432 -23.00115,-46.55514 -22.99812,-46.5558 -22.99785,-46.5569 -22.99818,-46.55955 -22.99742,-46.56183 -22.99868,-46.56307 -22.99781,-46.56493 -22.99745,-46.56693 -22.9954,-46.56924 -22.99447,-46.5699 -22.99362,-46.56997 -22.99286,-46.56983 -22.99123,-46.56506 -22.98884,-46.5634 -22.98901,-46.55958 -22.98689,-46.5592 -22.98607,-46.55968 -22.98456,-46.55926 -22.98169,-46.55843 -22.98002,-46.55665 -22.97811,-46.55407 -22.9762,-46.55505 -22.98027,-46.55529 -22.98311,-46.55411 -22.98529,-46.55206 -22.9845)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'caete'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Campinho', 'campinho', 'sp-braganca-paulista-campinho', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.65259 -22.94816,-46.65203 -22.94617,-46.65215 -22.94503,-46.64563 -22.94622,-46.63859 -22.94467,-46.63618 -22.94312,-46.63445 -22.94253,-46.63337 -22.94267,-46.62289 -22.94726,-46.6154 -22.95414,-46.61601 -22.95569,-46.62014 -22.95595,-46.62127 -22.95699,-46.62569 -22.95913,-46.6266 -22.96011,-46.62634 -22.96106,-46.62696 -22.96213,-46.62609 -22.96263,-46.6257 -22.96358,-46.62783 -22.96609,-46.62949 -22.9677,-46.63089 -22.96703,-46.63237 -22.96705,-46.63272 -22.96641,-46.63248 -22.96334,-46.63414 -22.96133,-46.63374 -22.96043,-46.63423 -22.95974,-46.63776 -22.95818,-46.63948 -22.95957,-46.64148 -22.95977,-46.6456 -22.95545,-46.64661 -22.95688,-46.64709 -22.95989,-46.6489 -22.96019,-46.6487 -22.96066,-46.65413 -22.96177,-46.65467 -22.95808,-46.65355 -22.95435,-46.65026 -22.95352,-46.64968 -22.95296,-46.65259 -22.94816)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'campinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Campo Novo', 'campo-novo', 'sp-braganca-paulista-campo-novo', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.58713 -22.94887,-46.5839 -22.94917,-46.58105 -22.94774,-46.57949 -22.94806,-46.57394 -22.94766,-46.57156 -22.94981,-46.57194 -22.95652,-46.57308 -22.95715,-46.57537 -22.95747,-46.57901 -22.96047,-46.58283 -22.96027,-46.58416 -22.96106,-46.58654 -22.96166,-46.587 -22.96057,-46.58696 -22.95853,-46.59082 -22.95114,-46.59165 -22.95025,-46.5958 -22.94832,-46.59772 -22.94905,-46.60192 -22.95403,-46.60364 -22.95495,-46.60488 -22.95378,-46.60513 -22.95253,-46.6073 -22.95156,-46.60728 -22.95011,-46.60809 -22.94891,-46.60863 -22.94699,-46.61068 -22.94779,-46.61383 -22.94667,-46.61407 -22.94139,-46.61525 -22.93861,-46.61939 -22.93268,-46.61935 -22.93202,-46.62165 -22.93288,-46.62263 -22.93282,-46.62357 -22.93374,-46.6253 -22.93447,-46.62801 -22.93462,-46.63001 -22.93559,-46.63127 -22.93528,-46.632 -22.93214,-46.63386 -22.93035,-46.63691 -22.9299,-46.6377 -22.93013,-46.63902 -22.93037,-46.64239 -22.92911,-46.64371 -22.92904,-46.64525 -22.92815,-46.64621 -22.92671,-46.6471 -22.92415,-46.64561 -22.92361,-46.64464 -22.92167,-46.64423 -22.92157,-46.64384 -22.91982,-46.64035 -22.91441,-46.63797 -22.91434,-46.63573 -22.91507,-46.63154 -22.91803,-46.62946 -22.92018,-46.62688 -22.92151,-46.6256 -22.91883,-46.62702 -22.91806,-46.62844 -22.91839,-46.62926 -22.91812,-46.62838 -22.91777,-46.6287 -22.91687,-46.6264 -22.91565,-46.62605 -22.91492,-46.62499 -22.91458,-46.62428 -22.915,-46.62325 -22.91478,-46.62297 -22.9134,-46.62097 -22.91316,-46.61891 -22.91386,-46.61714 -22.91282,-46.61529 -22.91284,-46.61484 -22.91321,-46.61583 -22.91373,-46.61605 -22.91462,-46.61501 -22.91534,-46.61358 -22.91755,-46.61434 -22.91878,-46.61345 -22.91914,-46.61355 -22.91954,-46.61221 -22.91985,-46.61112 -22.9199,-46.61056 -22.91705,-46.60961 -22.91665,-46.60786 -22.9167,-46.60543 -22.91581,-46.60426 -22.91736,-46.60258 -22.91832,-46.60178 -22.92059,-46.60005 -22.92304,-46.59951 -22.92484,-46.59647 -22.92694,-46.59546 -22.92808,-46.5984 -22.93274,-46.59886 -22.93568,-46.60147 -22.93844,-46.60018 -22.93875,-46.59833 -22.94118,-46.59583 -22.94325,-46.59153 -22.94577,-46.59048 -22.94702,-46.58742 -22.94839,-46.58713 -22.94887)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'campo-novo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Cardosos', 'cardosos', 'sp-braganca-paulista-cardosos', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55026 -22.89299,-46.54736 -22.89521,-46.55009 -22.89644,-46.54959 -22.89677,-46.55447 -22.89964,-46.55653 -22.90177,-46.55818 -22.90147,-46.55805 -22.90095,-46.55718 -22.90073,-46.55704 -22.90029,-46.5587 -22.89969,-46.55969 -22.90052,-46.56008 -22.9015,-46.56164 -22.90123,-46.56172 -22.90209,-46.56264 -22.90239,-46.56306 -22.90343,-46.56351 -22.90346,-46.56443 -22.90251,-46.56518 -22.90313,-46.56613 -22.90309,-46.56668 -22.9043,-46.56789 -22.90309,-46.56988 -22.90299,-46.57036 -22.9013,-46.57101 -22.90143,-46.57167 -22.90226,-46.57213 -22.90211,-46.57258 -22.90121,-46.57225 -22.90007,-46.57396 -22.9002,-46.57468 -22.89944,-46.57544 -22.89993,-46.57542 -22.90196,-46.57636 -22.90142,-46.57698 -22.90212,-46.5779 -22.90203,-46.57847 -22.90121,-46.57975 -22.90068,-46.57966 -22.89974,-46.58012 -22.89949,-46.58124 -22.90002,-46.58196 -22.90122,-46.58257 -22.9006,-46.58227 -22.89942,-46.58253 -22.89903,-46.58423 -22.8994,-46.58454 -22.89826,-46.58509 -22.8987,-46.58517 -22.89958,-46.58562 -22.89975,-46.587 -22.89778,-46.58845 -22.89852,-46.5889 -22.8984,-46.58891 -22.89773,-46.58812 -22.89729,-46.58842 -22.89688,-46.59056 -22.89687,-46.59156 -22.89773,-46.59223 -22.89652,-46.5935 -22.89771,-46.59412 -22.89757,-46.59399 -22.8965,-46.5914 -22.89588,-46.59071 -22.8952,-46.59084 -22.89464,-46.5928 -22.8944,-46.5935 -22.89485,-46.59341 -22.89554,-46.59371 -22.89576,-46.59551 -22.89456,-46.59499 -22.89401,-46.59411 -22.89413,-46.59336 -22.89375,-46.59377 -22.8929,-46.5928 -22.89155,-46.59347 -22.88971,-46.592 -22.88627,-46.59207 -22.88526,-46.59135 -22.8841,-46.59069 -22.88306,-46.58613 -22.87889,-46.57915 -22.87378,-46.57748 -22.87318,-46.57772 -22.87028,-46.5756 -22.86672,-46.57439 -22.86653,-46.57229 -22.86701,-46.57045 -22.86589,-46.57 -22.86502,-46.57009 -22.8626,-46.56869 -22.86128,-46.5692 -22.8607,-46.56755 -22.86057,-46.56488 -22.86111,-46.5628 -22.8635,-46.5612 -22.86279,-46.55657 -22.86176,-46.5548 -22.86234,-46.55286 -22.86199,-46.55147 -22.86288,-46.55102 -22.86429,-46.55014 -22.86535,-46.55002 -22.86759,-46.55159 -22.86916,-46.55415 -22.86933,-46.56099 -22.87186,-46.56278 -22.87485,-46.56268 -22.8759,-46.56088 -22.87676,-46.56017 -22.87761,-46.55917 -22.87757,-46.557 -22.87883,-46.55559 -22.87839,-46.55225 -22.87587,-46.55238 -22.87468,-46.55184 -22.87245,-46.55092 -22.87137,-46.54981 -22.87077,-46.54969 -22.86868,-46.54605 -22.86915,-46.54481 -22.86681,-46.54442 -22.86359,-46.54346 -22.86212,-46.54209 -22.86093,-46.53782 -22.86299,-46.53376 -22.87351,-46.53413 -22.87249,-46.53558 -22.871,-46.53829 -22.87042,-46.54115 -22.87304,-46.5418 -22.87386,-46.54024 -22.8758,-46.53866 -22.87611,-46.53873 -22.87718,-46.54199 -22.8791,-46.54359 -22.8813,-46.54454 -22.88105,-46.54551 -22.88208,-46.54843 -22.8885,-46.54959 -22.89027,-46.55051 -22.89098,-46.5508 -22.8922,-46.55026 -22.89299)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'cardosos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Centro', 'centro', 'sp-braganca-paulista-centro', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53773 -22.96145,-46.5347 -22.96623,-46.53685 -22.96947,-46.54071 -22.96773,-46.54226 -22.96629,-46.54399 -22.96742,-46.54481 -22.96574,-46.5439 -22.9636,-46.54438 -22.95975,-46.54603 -22.95776,-46.5471 -22.95431,-46.54723 -22.95331,-46.54667 -22.95131,-46.54424 -22.95186,-46.54044 -22.9513,-46.53848 -22.96025,-46.53773 -22.96145)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Cidade Nova', 'cidade-nova', 'sp-braganca-paulista-cidade-nova', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55955 -22.92067,-46.5635 -22.91753,-46.55917 -22.91368,-46.55901 -22.91228,-46.55946 -22.91027,-46.55831 -22.90826,-46.55743 -22.90489,-46.5568 -22.90384,-46.55318 -22.90427,-46.55442 -22.90719,-46.55461 -22.9077,-46.54661 -22.91066,-46.55646 -22.93257,-46.55682 -22.93481,-46.55823 -22.93136,-46.55826 -22.93058,-46.55749 -22.93044,-46.55725 -22.92946,-46.55737 -22.92459,-46.55809 -22.92314,-46.55905 -22.92348,-46.55959 -22.92207,-46.55955 -22.92067)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'cidade-nova'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Couto', 'couto', 'sp-braganca-paulista-couto', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.66403 -22.88668,-46.66236 -22.88603,-46.66023 -22.88688,-46.65876 -22.8853,-46.65612 -22.88481,-46.65335 -22.88584,-46.65261 -22.888,-46.65153 -22.88716,-46.65069 -22.88559,-46.64819 -22.88599,-46.64783 -22.88689,-46.64826 -22.88757,-46.64638 -22.89088,-46.64647 -22.89189,-46.64481 -22.89294,-46.64426 -22.89414,-46.6433 -22.89506,-46.64281 -22.89498,-46.6424 -22.89395,-46.64192 -22.89397,-46.64143 -22.89536,-46.64096 -22.89502,-46.64043 -22.89521,-46.63831 -22.89792,-46.63799 -22.89984,-46.63751 -22.89994,-46.6377 -22.90291,-46.63743 -22.9042,-46.63871 -22.90807,-46.63776 -22.90892,-46.63611 -22.90841,-46.63477 -22.90882,-46.63387 -22.91305,-46.63331 -22.91363,-46.63102 -22.91446,-46.62926 -22.91812,-46.62844 -22.91839,-46.62702 -22.91806,-46.6256 -22.91883,-46.62688 -22.92151,-46.62946 -22.92018,-46.63154 -22.91803,-46.63501 -22.91556,-46.63797 -22.91434,-46.64035 -22.91441,-46.64384 -22.91982,-46.64423 -22.92157,-46.64464 -22.92167,-46.64561 -22.92361,-46.6471 -22.92415,-46.64857 -22.91867,-46.65031 -22.91745,-46.6518 -22.9174,-46.65365 -22.91867,-46.65515 -22.92074,-46.65603 -22.92304,-46.66095 -22.92847,-46.66298 -22.92932,-46.6649 -22.92976,-46.66658 -22.92809,-46.67083 -22.92732,-46.67226 -22.92669,-46.67515 -22.92741,-46.67862 -22.92981,-46.6816 -22.93022,-46.67999 -22.92608,-46.6799 -22.92218,-46.68212 -22.91942,-46.68224 -22.91821,-46.68289 -22.91708,-46.68431 -22.91607,-46.68447 -22.91467,-46.68287 -22.91183,-46.68241 -22.91011,-46.68256 -22.909,-46.68126 -22.90677,-46.68187 -22.90539,-46.68044 -22.90152,-46.67986 -22.89872,-46.68036 -22.89627,-46.68144 -22.89407,-46.68129 -22.89065,-46.68242 -22.88892,-46.68213 -22.88759,-46.68079 -22.88625,-46.68182 -22.88545,-46.67753 -22.88428,-46.67772 -22.88562,-46.67671 -22.8866,-46.67488 -22.88707,-46.67209 -22.88716,-46.67096 -22.88841,-46.67018 -22.89055,-46.66843 -22.89085,-46.66499 -22.89075,-46.6638 -22.89021,-46.66324 -22.88865,-46.66412 -22.88786,-46.66403 -22.88668)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'couto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Curitibanos', 'curitibanos', 'sp-braganca-paulista-curitibanos', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54736 -22.89521,-46.55067 -22.89248,-46.55051 -22.89098,-46.54959 -22.89027,-46.54843 -22.8885,-46.54551 -22.88208,-46.54454 -22.88105,-46.54359 -22.8813,-46.54199 -22.8791,-46.53873 -22.87718,-46.53866 -22.87611,-46.54024 -22.8758,-46.5418 -22.87386,-46.53945 -22.87116,-46.53829 -22.87042,-46.53558 -22.871,-46.53413 -22.87249,-46.53375 -22.87402,-46.53403 -22.8755,-46.53807 -22.88394,-46.53071 -22.88714,-46.53107 -22.88801,-46.53038 -22.88872,-46.52398 -22.89362,-46.52563 -22.89338,-46.52749 -22.89422,-46.53822 -22.90167,-46.54274 -22.9018,-46.54359 -22.90398,-46.54506 -22.9036,-46.54621 -22.90411,-46.54866 -22.90439,-46.54918 -22.90404,-46.54893 -22.90271,-46.54951 -22.90237,-46.55136 -22.90401,-46.55175 -22.90354,-46.5511 -22.90246,-46.5513 -22.90219,-46.55315 -22.90345,-46.55511 -22.90181,-46.55592 -22.90203,-46.55653 -22.90177,-46.55447 -22.89964,-46.54959 -22.89677,-46.55009 -22.89644,-46.54736 -22.89521)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'curitibanos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Estiva do Agudo', 'estiva-do-agudo', 'sp-braganca-paulista-estiva-do-agudo', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46328 -22.84733,-46.46416 -22.8477,-46.46629 -22.84769,-46.46872 -22.84891,-46.47047 -22.84881,-46.47271 -22.84961,-46.4739 -22.8487,-46.47548 -22.84851,-46.47656 -22.84732,-46.47757 -22.84731,-46.47925 -22.8457,-46.4823 -22.8438,-46.48545 -22.84375,-46.4858 -22.84345,-46.48209 -22.84174,-46.4799 -22.83999,-46.47601 -22.84062,-46.47334 -22.84009,-46.46983 -22.83862,-46.46778 -22.83674,-46.46745 -22.83585,-46.46769 -22.83385,-46.46724 -22.83008,-46.46752 -22.82971,-46.46866 -22.8296,-46.46878 -22.8276,-46.46819 -22.82755,-46.46723 -22.82665,-46.4679 -22.82604,-46.46779 -22.82545,-46.46554 -22.82423,-46.46369 -22.82473,-46.45723 -22.82481,-46.45417 -22.82303,-46.45003 -22.82236,-46.44788 -22.82286,-46.44487 -22.82461,-46.44284 -22.82453,-46.44185 -22.82856,-46.44284 -22.83301,-46.44294 -22.83773,-46.44334 -22.83947,-46.4522 -22.85065,-46.45373 -22.85209,-46.45444 -22.851,-46.45766 -22.85086,-46.45948 -22.84998,-46.46003 -22.84928,-46.46014 -22.84816,-46.46129 -22.84675,-46.4619 -22.84667,-46.46328 -22.84733)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'estiva-do-agudo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Fazenda Velha', 'fazenda-velha', 'sp-braganca-paulista-fazenda-velha', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.65076 -22.93238,-46.65096 -22.93452,-46.65194 -22.93639,-46.65245 -22.93838,-46.6543 -22.94134,-46.65438 -22.94456,-46.6604 -22.9434,-46.66534 -22.94465,-46.67474 -22.9444,-46.68318 -22.94206,-46.68661 -22.94177,-46.68478 -22.94067,-46.68224 -22.93789,-46.68006 -22.93648,-46.67672 -22.9331,-46.67164 -22.93045,-46.67038 -22.92942,-46.67325 -22.92706,-46.67393 -22.92698,-46.67226 -22.92669,-46.67083 -22.92732,-46.66658 -22.92809,-46.6649 -22.92976,-46.66145 -22.92879,-46.65603 -22.92304,-46.65497 -22.92042,-46.65321 -22.91822,-46.6518 -22.9174,-46.65031 -22.91745,-46.64857 -22.91867,-46.64742 -22.92385,-46.65076 -22.93238)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'fazenda-velha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Fernão Dias', 'fernao-dias', 'sp-braganca-paulista-fernao-dias', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53648 -23.02594,-46.53941 -23.02861,-46.54108 -23.03082,-46.54215 -23.03153,-46.54348 -23.0316,-46.54642 -23.03309,-46.5467 -23.03355,-46.54856 -23.03418,-46.55156 -23.0334,-46.55312 -23.03364,-46.5571 -23.03672,-46.55977 -23.04033,-46.5617 -23.042,-46.56224 -23.04417,-46.56304 -23.04546,-46.5653 -23.0465,-46.56588 -23.04619,-46.56643 -23.04446,-46.56766 -23.04403,-46.56827 -23.04332,-46.56771 -23.04184,-46.56879 -23.04078,-46.56899 -23.03824,-46.56875 -23.0365,-46.56807 -23.03616,-46.56818 -23.03534,-46.56894 -23.03452,-46.57081 -23.0342,-46.57133 -23.0325,-46.5733 -23.03098,-46.57326 -23.03039,-46.57373 -23.02983,-46.57471 -23.02944,-46.57646 -23.02608,-46.57808 -23.02468,-46.57804 -23.02179,-46.5768 -23.02185,-46.57658 -23.02142,-46.57164 -23.02146,-46.57087 -23.02112,-46.56962 -23.02122,-46.56891 -23.01866,-46.56269 -23.01751,-46.55742 -23.0173,-46.55517 -23.01675,-46.55421 -23.0159,-46.55361 -23.01467,-46.55258 -23.00997,-46.54534 -23.00586,-46.54122 -23.0057,-46.53941 -23.00495,-46.5377 -23.00495,-46.53648 -23.00339,-46.53403 -23.00296,-46.53255 -22.99895,-46.53009 -22.99866,-46.52915 -22.99662,-46.52693 -22.99719,-46.52712 -22.99978,-46.52681 -23.00036,-46.52314 -23.00103,-46.52164 -23.00227,-46.51992 -23.00279,-46.52478 -23.01507,-46.53575 -23.02641,-46.53648 -23.02594)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'fernao-dias'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Guaripocaba', 'guaripocaba', 'sp-braganca-paulista-guaripocaba', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51878 -22.95384,-46.52074 -22.95164,-46.52146 -22.94837,-46.51977 -22.94835,-46.52026 -22.94324,-46.51967 -22.94187,-46.51551 -22.9407,-46.51393 -22.93963,-46.51483 -22.93881,-46.51235 -22.93955,-46.51132 -22.93889,-46.51229 -22.93744,-46.51566 -22.93487,-46.5085 -22.93367,-46.50602 -22.93232,-46.50422 -22.92989,-46.50305 -22.92527,-46.50163 -22.92267,-46.49399 -22.91489,-46.49048 -22.91244,-46.48611 -22.91069,-46.48066 -22.90987,-46.48093 -22.91077,-46.47852 -22.91509,-46.47847 -22.91635,-46.4807 -22.92375,-46.48125 -22.92747,-46.4805 -22.92958,-46.47967 -22.92941,-46.47941 -22.93022,-46.48072 -22.93371,-46.48052 -22.93467,-46.47922 -22.93662,-46.47908 -22.93779,-46.47927 -22.9388,-46.48123 -22.94139,-46.4826 -22.94448,-46.48237 -22.9467,-46.48169 -22.94855,-46.48384 -22.95253,-46.48284 -22.95372,-46.48301 -22.95696,-46.48779 -22.95822,-46.48978 -22.95815,-46.49504 -22.96104,-46.49702 -22.96142,-46.49831 -22.96085,-46.50155 -22.9603,-46.50257 -22.96047,-46.51162 -22.95802,-46.51468 -22.95786,-46.51673 -22.95603,-46.51837 -22.95524,-46.51878 -22.95384)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'guaripocaba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Itapechinga', 'itapechinga', 'sp-braganca-paulista-itapechinga', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5599 -22.96981,-46.55834 -22.97,-46.55734 -22.97409,-46.55753 -22.97534,-46.55848 -22.97695,-46.55843 -22.98002,-46.55926 -22.98169,-46.55968 -22.98456,-46.55929 -22.98651,-46.5634 -22.98901,-46.56506 -22.98884,-46.56983 -22.99123,-46.57038 -22.98811,-46.57363 -22.98439,-46.57548 -22.98322,-46.57767 -22.98262,-46.58405 -22.97948,-46.58706 -22.97862,-46.60149 -22.97703,-46.60248 -22.97428,-46.60504 -22.9718,-46.60505 -22.96786,-46.60367 -22.96721,-46.60157 -22.96633,-46.60038 -22.96488,-46.60171 -22.96293,-46.60166 -22.9585,-46.60234 -22.9572,-46.60192 -22.95403,-46.59772 -22.94905,-46.5958 -22.94832,-46.59442 -22.94871,-46.59105 -22.95083,-46.58696 -22.95853,-46.58679 -22.96127,-46.58523 -22.96259,-46.58395 -22.9648,-46.58167 -22.96701,-46.57897 -22.96752,-46.57266 -22.97014,-46.56808 -22.96901,-46.56256 -22.96894,-46.5599 -22.96981)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'itapechinga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Jaguari', 'jaguari', 'sp-braganca-paulista-jaguari', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51804 -22.90873,-46.51897 -22.90992,-46.51903 -22.91139,-46.52248 -22.91337,-46.52396 -22.91526,-46.52433 -22.9163,-46.52437 -22.91851,-46.52664 -22.92563,-46.52586 -22.92794,-46.53061 -22.93011,-46.53012 -22.93099,-46.53033 -22.93164,-46.53307 -22.93311,-46.53571 -22.93373,-46.53683 -22.93089,-46.5436 -22.92744,-46.54798 -22.92647,-46.54985 -22.92437,-46.55023 -22.92303,-46.54725 -22.91594,-46.54851 -22.91543,-46.54843 -22.91473,-46.54359 -22.90398,-46.54295 -22.90555,-46.53968 -22.90453,-46.53745 -22.90591,-46.53647 -22.90583,-46.53597 -22.90583,-46.53587 -22.90685,-46.53456 -22.90717,-46.53434 -22.90667,-46.53525 -22.9062,-46.53541 -22.90572,-46.53482 -22.90539,-46.53407 -22.90589,-46.53357 -22.90567,-46.53353 -22.9053,-46.53435 -22.90456,-46.53391 -22.90355,-46.53302 -22.90421,-46.53137 -22.90386,-46.53006 -22.90514,-46.52934 -22.90529,-46.52891 -22.90499,-46.52977 -22.90399,-46.52971 -22.90275,-46.52806 -22.90308,-46.52746 -22.9038,-46.52698 -22.90263,-46.5253 -22.90273,-46.52501 -22.90308,-46.52556 -22.9046,-46.52487 -22.90506,-46.5234 -22.90429,-46.52261 -22.90443,-46.52257 -22.90655,-46.52087 -22.90583,-46.5194 -22.90603,-46.51839 -22.90787,-46.51726 -22.9067,-46.51609 -22.90696,-46.51804 -22.90873)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'jaguari'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Jardins', 'jardins', 'sp-braganca-paulista-jardins', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56483 -22.95013,-46.56631 -22.9497,-46.5709 -22.94973,-46.57308 -22.94838,-46.5714 -22.9457,-46.57144 -22.94344,-46.57008 -22.94332,-46.57067 -22.93735,-46.57243 -22.93663,-46.57245 -22.93586,-46.57319 -22.93546,-46.57287 -22.93454,-46.56808 -22.93564,-46.56849 -22.93325,-46.57235 -22.93077,-46.57102 -22.92365,-46.57103 -22.92275,-46.57143 -22.92271,-46.57137 -22.92138,-46.57031 -22.92161,-46.57047 -22.92049,-46.56967 -22.91973,-46.56853 -22.92033,-46.56729 -22.91995,-46.56657 -22.92013,-46.5666 -22.92307,-46.56577 -22.92428,-46.55931 -22.92667,-46.55831 -22.92937,-46.5582 -22.93156,-46.55682 -22.93481,-46.55635 -22.94413,-46.55694 -22.94633,-46.55673 -22.94798,-46.55908 -22.94873,-46.56023 -22.94869,-46.56314 -22.95013,-46.56483 -22.95013)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'jardins'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Lavapés', 'lavapes', 'sp-braganca-paulista-lavapes', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54788 -22.94356,-46.54667 -22.94016,-46.54343 -22.94199,-46.53983 -22.94526,-46.54117 -22.94833,-46.54091 -22.9491,-46.54044 -22.9513,-46.54424 -22.95186,-46.54645 -22.95123,-46.54719 -22.95316,-46.54823 -22.95293,-46.55252 -22.95057,-46.55357 -22.94859,-46.55188 -22.94907,-46.54906 -22.94423,-46.54839 -22.94457,-46.54788 -22.94356)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'lavapes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Mãe dos Homens', 'mae-dos-homens', 'sp-braganca-paulista-mae-dos-homens', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60992 -22.87719,-46.60932 -22.87869,-46.60855 -22.88576,-46.60514 -22.89196,-46.60366 -22.89366,-46.59677 -22.89644,-46.59929 -22.89668,-46.60053 -22.89639,-46.60135 -22.89714,-46.60108 -22.89812,-46.60134 -22.89865,-46.60264 -22.89953,-46.60427 -22.90003,-46.6056 -22.90335,-46.60508 -22.90529,-46.60364 -22.90649,-46.59943 -22.9084,-46.59922 -22.91042,-46.5977 -22.9126,-46.595 -22.9138,-46.59258 -22.91427,-46.59021 -22.91544,-46.58882 -22.91706,-46.58687 -22.9185,-46.5875 -22.91895,-46.58695 -22.91977,-46.58667 -22.92171,-46.59154 -22.92475,-46.59114 -22.92542,-46.59193 -22.92587,-46.59308 -22.92756,-46.59546 -22.92808,-46.59647 -22.92694,-46.59951 -22.92484,-46.60005 -22.92304,-46.60178 -22.92059,-46.60258 -22.91832,-46.60426 -22.91736,-46.60543 -22.91581,-46.60786 -22.9167,-46.60961 -22.91665,-46.61056 -22.91705,-46.61112 -22.9199,-46.61171 -22.91992,-46.61355 -22.91954,-46.61345 -22.91914,-46.61434 -22.91878,-46.61358 -22.91755,-46.61501 -22.91534,-46.61605 -22.91462,-46.61583 -22.91373,-46.61484 -22.91321,-46.61571 -22.91264,-46.61714 -22.91282,-46.61891 -22.91386,-46.62097 -22.91316,-46.62297 -22.9134,-46.62325 -22.91478,-46.6246 -22.91488,-46.62499 -22.91458,-46.62605 -22.91492,-46.6264 -22.91565,-46.62858 -22.91673,-46.62874 -22.91728,-46.62838 -22.91777,-46.62926 -22.91812,-46.63102 -22.91446,-46.63331 -22.91363,-46.63387 -22.91305,-46.63477 -22.90882,-46.63611 -22.90841,-46.63776 -22.90892,-46.63856 -22.90827,-46.63865 -22.90714,-46.63743 -22.9042,-46.6377 -22.90291,-46.63751 -22.89994,-46.63799 -22.89984,-46.63831 -22.89792,-46.64043 -22.89521,-46.64096 -22.89502,-46.64143 -22.89536,-46.64192 -22.89397,-46.6424 -22.89395,-46.64281 -22.89498,-46.6433 -22.89506,-46.64426 -22.89414,-46.64481 -22.89294,-46.64647 -22.89189,-46.64638 -22.89088,-46.64826 -22.88757,-46.64783 -22.88689,-46.64819 -22.88599,-46.65069 -22.88559,-46.65012 -22.88482,-46.65039 -22.88326,-46.64921 -22.88322,-46.64258 -22.88511,-46.64015 -22.88508,-46.63989 -22.8852,-46.64011 -22.88684,-46.63922 -22.88774,-46.63863 -22.88766,-46.63369 -22.88373,-46.63284 -22.88024,-46.63199 -22.87985,-46.63159 -22.87911,-46.63196 -22.87696,-46.63026 -22.87578,-46.62774 -22.8754,-46.62618 -22.87698,-46.62449 -22.87742,-46.62291 -22.87871,-46.62233 -22.88016,-46.62165 -22.88063,-46.62144 -22.88237,-46.62081 -22.88293,-46.61998 -22.88166,-46.62015 -22.87902,-46.61772 -22.87906,-46.61558 -22.8773,-46.60992 -22.87719)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'mae-dos-homens'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Matadouro', 'matadouro', 'sp-braganca-paulista-matadouro', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5287 -22.9491,-46.52883 -22.94991,-46.54013 -22.95242,-46.54118 -22.94841,-46.53983 -22.94526,-46.54129 -22.94408,-46.54128 -22.94327,-46.54044 -22.94064,-46.53908 -22.93991,-46.53707 -22.93904,-46.53608 -22.93806,-46.53498 -22.94179,-46.532 -22.94096,-46.52758 -22.94115,-46.5287 -22.9491)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'matadouro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Menin', 'menin', 'sp-braganca-paulista-menin', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51609 -22.90696,-46.51726 -22.9067,-46.51839 -22.90787,-46.5194 -22.90603,-46.52087 -22.90583,-46.5224 -22.90663,-46.52275 -22.90624,-46.52261 -22.90443,-46.5234 -22.90429,-46.52508 -22.90499,-46.5256 -22.90422,-46.52503 -22.90293,-46.52653 -22.90259,-46.5271 -22.90274,-46.52716 -22.9037,-46.52746 -22.9038,-46.52806 -22.90308,-46.52971 -22.90275,-46.52977 -22.90399,-46.52891 -22.90499,-46.52934 -22.90529,-46.53006 -22.90514,-46.53137 -22.90386,-46.53302 -22.90421,-46.53391 -22.90355,-46.53435 -22.90456,-46.53353 -22.9053,-46.53357 -22.90567,-46.53407 -22.90589,-46.53482 -22.90539,-46.53541 -22.90572,-46.53425 -22.90682,-46.53477 -22.9072,-46.53587 -22.90685,-46.53604 -22.90574,-46.53745 -22.90591,-46.53953 -22.90455,-46.54295 -22.90555,-46.54359 -22.90398,-46.54274 -22.9018,-46.53822 -22.90167,-46.5323 -22.89733,-46.52649 -22.89369,-46.52534 -22.89335,-46.52299 -22.89358,-46.5209 -22.88985,-46.52118 -22.88806,-46.51428 -22.88787,-46.50993 -22.88723,-46.50554 -22.88597,-46.4995 -22.88361,-46.49655 -22.88413,-46.48992 -22.88691,-46.48621 -22.88724,-46.48187 -22.88608,-46.48059 -22.88301,-46.47934 -22.88164,-46.47886 -22.88025,-46.47892 -22.87895,-46.47733 -22.87982,-46.47667 -22.8811,-46.4766 -22.88659,-46.47569 -22.88892,-46.47462 -22.89047,-46.47074 -22.89409,-46.46335 -22.89731,-46.45776 -22.90148,-46.45814 -22.90233,-46.46095 -22.90304,-46.46152 -22.90517,-46.46474 -22.91072,-46.46507 -22.91011,-46.46643 -22.90935,-46.4677 -22.90949,-46.46787 -22.90829,-46.46848 -22.90778,-46.4708 -22.90724,-46.47185 -22.90736,-46.47292 -22.90624,-46.47433 -22.90636,-46.47526 -22.90546,-46.47707 -22.9065,-46.47858 -22.90534,-46.48242 -22.90692,-46.48316 -22.90655,-46.48345 -22.90573,-46.48424 -22.90555,-46.48584 -22.90667,-46.48659 -22.90782,-46.4897 -22.90688,-46.49088 -22.90786,-46.49208 -22.90755,-46.49321 -22.91041,-46.49358 -22.91061,-46.49476 -22.91015,-46.49547 -22.90823,-46.49641 -22.90771,-46.49689 -22.90678,-46.49729 -22.90716,-46.49733 -22.90868,-46.49645 -22.9104,-46.49832 -22.90993,-46.4996 -22.91098,-46.50018 -22.91104,-46.50058 -22.91076,-46.50084 -22.90967,-46.50121 -22.90955,-46.50372 -22.91131,-46.50477 -22.91009,-46.50578 -22.91032,-46.50626 -22.90997,-46.50651 -22.90875,-46.50788 -22.90902,-46.50855 -22.90837,-46.50881 -22.90854,-46.50876 -22.91032,-46.5093 -22.91038,-46.51014 -22.90972,-46.5126 -22.91046,-46.51398 -22.90969,-46.51429 -22.90837,-46.51547 -22.90815,-46.51609 -22.90696)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'menin'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Modestos', 'modestos', 'sp-braganca-paulista-modestos', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.58268 -22.85085,-46.58216 -22.8509,-46.5819 -22.85211,-46.58051 -22.85372,-46.58029 -22.85643,-46.57873 -22.85707,-46.57837 -22.85855,-46.57724 -22.8602,-46.5745 -22.86007,-46.57267 -22.86078,-46.56992 -22.86066,-46.56885 -22.86098,-46.56876 -22.86142,-46.57009 -22.8626,-46.57007 -22.86548,-46.57198 -22.86696,-46.57487 -22.86649,-46.5756 -22.86672,-46.57772 -22.87028,-46.57748 -22.87318,-46.57915 -22.87378,-46.58613 -22.87889,-46.59069 -22.88306,-46.59207 -22.88526,-46.592 -22.88627,-46.59342 -22.88947,-46.59324 -22.89099,-46.5928 -22.89155,-46.59353 -22.89275,-46.59526 -22.89236,-46.59581 -22.89143,-46.5977 -22.8919,-46.59895 -22.89307,-46.59961 -22.89202,-46.59926 -22.89017,-46.59974 -22.88983,-46.60116 -22.88984,-46.60205 -22.89065,-46.60237 -22.88916,-46.60235 -22.88765,-46.60413 -22.88662,-46.60405 -22.88573,-46.60479 -22.8849,-46.60484 -22.88412,-46.60159 -22.885,-46.59702 -22.88401,-46.59568 -22.88289,-46.59575 -22.88134,-46.59728 -22.87982,-46.59912 -22.88028,-46.60043 -22.88123,-46.60218 -22.87967,-46.60494 -22.87835,-46.60874 -22.87718,-46.60992 -22.87719,-46.61013 -22.87671,-46.60894 -22.8768,-46.60808 -22.87622,-46.60745 -22.87471,-46.60761 -22.87353,-46.60682 -22.87257,-46.60722 -22.87168,-46.60858 -22.87121,-46.60846 -22.87068,-46.60533 -22.86652,-46.60361 -22.86563,-46.60375 -22.86486,-46.60302 -22.86487,-46.60316 -22.86367,-46.60221 -22.86348,-46.60284 -22.86261,-46.60123 -22.85869,-46.601 -22.85518,-46.60001 -22.85414,-46.5983 -22.85334,-46.59466 -22.85207,-46.59276 -22.85202,-46.59008 -22.85095,-46.58601 -22.85059,-46.58268 -22.85085)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'modestos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Morro do Agudo', 'morro-do-agudo', 'sp-braganca-paulista-morro-do-agudo', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4858 -22.84345,-46.48545 -22.84375,-46.4823 -22.8438,-46.47925 -22.8457,-46.47757 -22.84731,-46.47656 -22.84732,-46.47548 -22.84851,-46.4739 -22.8487,-46.47271 -22.84961,-46.47047 -22.84881,-46.46872 -22.84891,-46.46629 -22.84769,-46.46416 -22.8477,-46.46147 -22.84666,-46.46014 -22.84816,-46.46003 -22.84928,-46.45948 -22.84998,-46.45766 -22.85086,-46.45444 -22.851,-46.45373 -22.85209,-46.45649 -22.85438,-46.45852 -22.85918,-46.4616 -22.86246,-46.46376 -22.86429,-46.46671 -22.86541,-46.46847 -22.86651,-46.47575 -22.87326,-46.47811 -22.87407,-46.48285 -22.86923,-46.48377 -22.86857,-46.48468 -22.8687,-46.48568 -22.87345,-46.48547 -22.8764,-46.48579 -22.87891,-46.48522 -22.87922,-46.48266 -22.87853,-46.481 -22.87849,-46.47892 -22.87895,-46.47886 -22.88025,-46.47934 -22.88164,-46.48112 -22.88372,-46.4817 -22.8859,-46.48207 -22.88621,-46.48621 -22.88724,-46.48992 -22.88691,-46.49655 -22.88413,-46.4995 -22.88361,-46.50554 -22.88597,-46.50993 -22.88723,-46.51428 -22.88787,-46.52118 -22.88806,-46.52193 -22.88521,-46.5212 -22.88222,-46.52069 -22.881,-46.52485 -22.87878,-46.52473 -22.87778,-46.52649 -22.87649,-46.52594 -22.87183,-46.52092 -22.86387,-46.52111 -22.86282,-46.52246 -22.86244,-46.52369 -22.86147,-46.52253 -22.86104,-46.52286 -22.85957,-46.52375 -22.85848,-46.52352 -22.85487,-46.521 -22.8527,-46.51756 -22.8509,-46.51078 -22.8498,-46.51049 -22.84628,-46.50875 -22.84255,-46.50705 -22.83737,-46.50502 -22.83357,-46.50105 -22.82815,-46.5005 -22.82639,-46.49909 -22.82585,-46.49589 -22.82568,-46.48859 -22.82276,-46.48352 -22.82198,-46.48147 -22.82201,-46.48062 -22.82238,-46.47824 -22.82417,-46.47392 -22.82652,-46.47087 -22.82621,-46.46817 -22.82382,-46.46554 -22.82423,-46.46779 -22.82545,-46.4679 -22.82604,-46.46723 -22.82665,-46.46819 -22.82755,-46.46878 -22.8276,-46.46894 -22.82838,-46.46866 -22.8296,-46.46752 -22.82971,-46.46724 -22.83008,-46.46768 -22.83264,-46.46745 -22.83585,-46.46815 -22.83733,-46.46983 -22.83862,-46.47356 -22.84016,-46.4763 -22.84063,-46.47861 -22.83999,-46.48025 -22.84011,-46.48209 -22.84174,-46.4858 -22.84345)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'morro-do-agudo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Morro Grande', 'morro-grande', 'sp-braganca-paulista-morro-grande', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42778 -23.02346,-46.43276 -23.01822,-46.43369 -23.01829,-46.43456 -23.01778,-46.43479 -23.01872,-46.43523 -23.01865,-46.43762 -23.01735,-46.43848 -23.01666,-46.43857 -23.01606,-46.44404 -23.0136,-46.4444 -23.01288,-46.44454 -23.00933,-46.44652 -23.00741,-46.44671 -23.00584,-46.44836 -23.00348,-46.45151 -22.99939,-46.45267 -22.9986,-46.4498 -22.99907,-46.44805 -22.99873,-46.44721 -22.99756,-46.44813 -22.99595,-46.44794 -22.99432,-46.44629 -22.99378,-46.44458 -22.99422,-46.4403 -22.99397,-46.43873 -22.9934,-46.4374 -22.99362,-46.43586 -22.99293,-46.43626 -22.99196,-46.43339 -22.99056,-46.43178 -22.9906,-46.43031 -22.99246,-46.42831 -22.99286,-46.42793 -22.99431,-46.42973 -22.99583,-46.4289 -22.9974,-46.43287 -23.00241,-46.43156 -23.00346,-46.43313 -23.00506,-46.43376 -23.00695,-46.43375 -23.00886,-46.43545 -23.0104,-46.4365 -23.0108,-46.4365 -23.01116,-46.43559 -23.01332,-46.43392 -23.01316,-46.4308 -23.01602,-46.42712 -23.01821,-46.42564 -23.01985,-46.42431 -23.01937,-46.42267 -23.01796,-46.42213 -23.01684,-46.42057 -23.00876,-46.42185 -23.00812,-46.42365 -23.00887,-46.42434 -23.0098,-46.42448 -23.01133,-46.42539 -23.0118,-46.42602 -23.01145,-46.42595 -23.01041,-46.42656 -23.00953,-46.429 -23.00902,-46.42953 -23.00835,-46.43094 -23.0078,-46.4312 -23.00714,-46.42987 -23.00708,-46.42733 -23.00805,-46.42582 -23.00779,-46.42485 -23.00662,-46.4262 -23.00409,-46.42477 -23.00467,-46.42301 -23.00618,-46.42165 -23.00612,-46.41978 -23.00541,-46.41955 -23.00481,-46.42125 -23.00286,-46.42253 -23.00203,-46.42261 -23.00115,-46.42215 -23.00124,-46.42162 -23.00219,-46.41901 -23.00315,-46.4183 -23.00304,-46.41753 -23.00128,-46.41631 -23.00023,-46.41644 -22.99791,-46.41494 -22.99848,-46.41278 -22.99561,-46.4105 -22.99491,-46.41006 -22.99222,-46.41373 -22.99111,-46.41475 -22.98929,-46.41659 -22.98784,-46.41761 -22.98847,-46.4193 -22.99064,-46.41919 -22.99321,-46.4195 -22.99429,-46.42014 -22.99491,-46.42094 -22.99465,-46.42153 -22.99264,-46.42279 -22.9934,-46.42514 -22.9937,-46.42541 -22.99339,-46.4257 -22.99358,-46.42586 -22.99314,-46.42649 -22.99326,-46.42627 -22.99252,-46.42577 -22.99264,-46.42507 -22.99158,-46.42249 -22.99016,-46.42167 -22.98823,-46.42254 -22.98697,-46.42255 -22.98599,-46.42159 -22.98502,-46.42186 -22.98461,-46.42333 -22.98431,-46.42388 -22.98301,-46.42493 -22.98241,-46.42577 -22.98114,-46.42878 -22.98166,-46.4295 -22.98277,-46.4293 -22.98313,-46.42978 -22.98333,-46.43037 -22.98159,-46.43023 -22.98082,-46.42698 -22.9785,-46.42788 -22.97714,-46.43147 -22.976,-46.43163 -22.97516,-46.43089 -22.97332,-46.432 -22.97241,-46.43346 -22.97265,-46.4346 -22.97356,-46.4355 -22.97478,-46.43626 -22.97679,-46.43586 -22.97786,-46.43264 -22.98044,-46.43261 -22.98154,-46.43365 -22.98168,-46.43582 -22.97983,-46.43831 -22.97979,-46.44017 -22.98207,-46.44025 -22.98347,-46.43931 -22.984,-46.43907 -22.98487,-46.44103 -22.98423,-46.4418 -22.98484,-46.44249 -22.98623,-46.44307 -22.98611,-46.44271 -22.98519,-46.4429 -22.98384,-46.44225 -22.98276,-46.44159 -22.97959,-46.44277 -22.97816,-46.44121 -22.97801,-46.44055 -22.97832,-46.44081 -22.97503,-46.43963 -22.9752,-46.43897 -22.97489,-46.43687 -22.97036,-46.43551 -22.96882,-46.43442 -22.96911,-46.43208 -22.96762,-46.43171 -22.96592,-46.43294 -22.96209,-46.4337 -22.96223,-46.43563 -22.96477,-46.43666 -22.96467,-46.43779 -22.96386,-46.43791 -22.96328,-46.43684 -22.96119,-46.43692 -22.95976,-46.43731 -22.95918,-46.43647 -22.95804,-46.43635 -22.95636,-46.43844 -22.95553,-46.43961 -22.9537,-46.44011 -22.9535,-46.44122 -22.95358,-46.44166 -22.95429,-46.44258 -22.95468,-46.44395 -22.95432,-46.44526 -22.9545,-46.44568 -22.95045,-46.44521 -22.95067,-46.44451 -22.95011,-46.44358 -22.94801,-46.44187 -22.94868,-46.44164 -22.94912,-46.44096 -22.9485,-46.44071 -22.94909,-46.43907 -22.94993,-46.43832 -22.94972,-46.43807 -22.95083,-46.43711 -22.95006,-46.43663 -22.95052,-46.43613 -22.95004,-46.43548 -22.95192,-46.43477 -22.95178,-46.43388 -22.95291,-46.4333 -22.95306,-46.43317 -22.95414,-46.43181 -22.95465,-46.43173 -22.95555,-46.4302 -22.95698,-46.43053 -22.95767,-46.42897 -22.95875,-46.42882 -22.95967,-46.42805 -22.95955,-46.42806 -22.96027,-46.42712 -22.96004,-46.42683 -22.96079,-46.42488 -22.96258,-46.42537 -22.96442,-46.42493 -22.9648,-46.42526 -22.96527,-46.42483 -22.96558,-46.42514 -22.9662,-46.42466 -22.9675,-46.42515 -22.96814,-46.42495 -22.97138,-46.42377 -22.97171,-46.42236 -22.97277,-46.42226 -22.97373,-46.42075 -22.9756,-46.42071 -22.97621,-46.42003 -22.97638,-46.41813 -22.97926,-46.41708 -22.97974,-46.41632 -22.98112,-46.41531 -22.9813,-46.41447 -22.98068,-46.41264 -22.98091,-46.41172 -22.98041,-46.409 -22.98289,-46.40828 -22.98403,-46.4055 -22.98344,-46.40488 -22.98408,-46.40534 -22.98605,-46.40694 -22.98918,-46.40753 -22.99243,-46.40838 -22.99404,-46.41376 -23.00023,-46.41583 -23.00113,-46.41993 -23.00742,-46.42114 -23.01594,-46.42456 -23.02165,-46.42505 -23.02439,-46.42552 -23.02377,-46.42626 -23.02368,-46.42839 -23.02529,-46.42848 -23.02498,-46.42781 -23.0244,-46.42778 -23.02346)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'morro-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Morro Grande da Boa Vista', 'morro-grande-da-boa-vista', 'sp-braganca-paulista-morro-grande-da-boa-vista', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43848 -23.01666,-46.43523 -23.01865,-46.43479 -23.01872,-46.43456 -23.01778,-46.43369 -23.01829,-46.43276 -23.01822,-46.42778 -23.02346,-46.42781 -23.0244,-46.42848 -23.02498,-46.42839 -23.02529,-46.43032 -23.02626,-46.43164 -23.02872,-46.43267 -23.02948,-46.43156 -23.03104,-46.43083 -23.03139,-46.43128 -23.03447,-46.43247 -23.03802,-46.43532 -23.03328,-46.43846 -23.03216,-46.43994 -23.03073,-46.44222 -23.03004,-46.4462 -23.02985,-46.44784 -23.03061,-46.44909 -23.03231,-46.44989 -23.034,-46.4498 -23.03635,-46.4513 -23.0393,-46.45135 -23.04155,-46.45295 -23.04363,-46.45718 -23.045,-46.45965 -23.04638,-46.46024 -23.04722,-46.4608 -23.04998,-46.45956 -23.05163,-46.46174 -23.05104,-46.46532 -23.05171,-46.46652 -23.05057,-46.46791 -23.04786,-46.46981 -23.04567,-46.47186 -23.04408,-46.47529 -23.03744,-46.47851 -23.03459,-46.4803 -23.03131,-46.48208 -23.02986,-46.48463 -23.02849,-46.48719 -23.0284,-46.48836 -23.02896,-46.4891 -23.03029,-46.49131 -23.03161,-46.49352 -23.02937,-46.49493 -23.0295,-46.49648 -23.03112,-46.49693 -23.03085,-46.49736 -23.02751,-46.49828 -23.02714,-46.49321 -23.02139,-46.49352 -23.02087,-46.49348 -23.01731,-46.4924 -23.01634,-46.49271 -23.01504,-46.49179 -23.01232,-46.48963 -23.0091,-46.48902 -23.00529,-46.48813 -23.00318,-46.48816 -22.99834,-46.48632 -23.00003,-46.47967 -22.99937,-46.47866 -22.99999,-46.47812 -22.99865,-46.4772 -22.9986,-46.47648 -22.99915,-46.47251 -22.99616,-46.4709 -22.99435,-46.4709 -22.99646,-46.46804 -23.00002,-46.46842 -23.0025,-46.46918 -23.00414,-46.46594 -23.00488,-46.46466 -23.00722,-46.46489 -23.00853,-46.46457 -23.00915,-46.46256 -23.00966,-46.46085 -23.00569,-46.45923 -23.00409,-46.45501 -23.00372,-46.45405 -23.0013,-46.45399 -22.99911,-46.45359 -22.99868,-46.45267 -22.9986,-46.45151 -22.99939,-46.44836 -23.00348,-46.44671 -23.00584,-46.44652 -23.00741,-46.44454 -23.00933,-46.44423 -23.01341,-46.43857 -23.01606,-46.43848 -23.01666)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'morro-grande-da-boa-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Morro Verde', 'morro-verde', 'sp-braganca-paulista-morro-verde', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.61278 -22.95485,-46.6039 -22.95532,-46.60275 -22.95488,-46.60192 -22.95403,-46.60234 -22.9572,-46.60166 -22.9585,-46.60171 -22.96293,-46.6004 -22.96501,-46.60157 -22.96633,-46.60494 -22.96767,-46.60515 -22.97003,-46.60647 -22.9696,-46.6082 -22.96805,-46.61036 -22.96781,-46.61141 -22.96806,-46.61273 -22.96906,-46.61426 -22.96922,-46.6169 -22.96822,-46.61844 -22.96881,-46.61943 -22.96841,-46.62181 -22.96907,-46.62276 -22.96858,-46.62348 -22.96886,-46.62479 -22.96521,-46.62407 -22.9625,-46.62544 -22.9602,-46.62558 -22.95903,-46.62127 -22.95699,-46.62014 -22.95595,-46.61601 -22.95569,-46.6154 -22.95414,-46.61278 -22.95485)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'morro-verde'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Mourão', 'mourao', 'sp-braganca-paulista-mourao', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5148 -22.96055,-46.51481 -22.95892,-46.51542 -22.9572,-46.51456 -22.9579,-46.51162 -22.95802,-46.50257 -22.96047,-46.50155 -22.9603,-46.4968 -22.96143,-46.49504 -22.96104,-46.48978 -22.95815,-46.48779 -22.95822,-46.48544 -22.95741,-46.48137 -22.95681,-46.48076 -22.95778,-46.48113 -22.95903,-46.48876 -22.9754,-46.48993 -22.97763,-46.49153 -22.9795,-46.49515 -22.98153,-46.49567 -22.98131,-46.4969 -22.98163,-46.49968 -22.98035,-46.50246 -22.97996,-46.50981 -22.97136,-46.51142 -22.9667,-46.5125 -22.96602,-46.51483 -22.96563,-46.51533 -22.96509,-46.51543 -22.96384,-46.51476 -22.96276,-46.5148 -22.96055)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'mourao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Palmeiras', 'palmeiras', 'sp-braganca-paulista-palmeiras', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53531 -22.86896,-46.53782 -22.86299,-46.54209 -22.86093,-46.54082 -22.85998,-46.53975 -22.85972,-46.53976 -22.85817,-46.53487 -22.85599,-46.53281 -22.85555,-46.52968 -22.8518,-46.52791 -22.85141,-46.52663 -22.8523,-46.5257 -22.85382,-46.52352 -22.85487,-46.52375 -22.85848,-46.52334 -22.85889,-46.52253 -22.86104,-46.52369 -22.86147,-46.52246 -22.86244,-46.52111 -22.86282,-46.52092 -22.86387,-46.52594 -22.87183,-46.52649 -22.87649,-46.52473 -22.87778,-46.52485 -22.87878,-46.52069 -22.881,-46.52193 -22.88521,-46.5209 -22.88985,-46.52317 -22.8937,-46.52398 -22.89362,-46.52925 -22.88976,-46.53107 -22.88801,-46.53071 -22.88714,-46.53807 -22.88394,-46.53377 -22.87434,-46.53396 -22.87244,-46.53531 -22.86896)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'palmeiras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Penha', 'penha', 'sp-braganca-paulista-penha', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51332 -22.93679,-46.51204 -22.93777,-46.51132 -22.93889,-46.51165 -22.93918,-46.51235 -22.93955,-46.51483 -22.93881,-46.51393 -22.93963,-46.51551 -22.9407,-46.51967 -22.94187,-46.52026 -22.94324,-46.51977 -22.94835,-46.52146 -22.94837,-46.52074 -22.95164,-46.52311 -22.94915,-46.52402 -22.94821,-46.52883 -22.94991,-46.52747 -22.94102,-46.52407 -22.93959,-46.51566 -22.93487,-46.51332 -22.93679)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'penha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Pereiras', 'pereiras', 'sp-braganca-paulista-pereiras', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55356 -22.86195,-46.5548 -22.86234,-46.55657 -22.86176,-46.5612 -22.86279,-46.5628 -22.8635,-46.56488 -22.86111,-46.56755 -22.86057,-46.57235 -22.86081,-46.5745 -22.86007,-46.57724 -22.8602,-46.57837 -22.85855,-46.57873 -22.85707,-46.58029 -22.85643,-46.58051 -22.85372,-46.5819 -22.85211,-46.58216 -22.8509,-46.58268 -22.85085,-46.58163 -22.849,-46.58067 -22.84833,-46.57994 -22.84852,-46.57973 -22.84812,-46.5793 -22.84814,-46.57923 -22.84744,-46.57793 -22.84764,-46.57756 -22.84727,-46.57716 -22.84773,-46.57494 -22.8478,-46.57438 -22.84743,-46.57328 -22.8477,-46.57294 -22.84723,-46.57125 -22.84758,-46.56998 -22.84581,-46.56806 -22.84474,-46.56617 -22.84439,-46.56473 -22.84323,-46.55997 -22.84244,-46.55687 -22.8402,-46.55515 -22.83985,-46.55236 -22.841,-46.55162 -22.84053,-46.55137 -22.83946,-46.54986 -22.84331,-46.54698 -22.84563,-46.546 -22.84697,-46.54266 -22.85771,-46.53975 -22.85972,-46.54082 -22.85998,-46.54251 -22.8612,-46.54424 -22.86323,-46.54481 -22.86681,-46.54605 -22.86915,-46.54969 -22.86868,-46.54981 -22.87077,-46.55092 -22.87137,-46.55184 -22.87245,-46.55238 -22.87468,-46.55225 -22.87587,-46.55559 -22.87839,-46.55718 -22.87882,-46.55917 -22.87757,-46.56017 -22.87761,-46.56088 -22.87676,-46.56268 -22.8759,-46.56289 -22.87529,-46.56099 -22.87186,-46.55415 -22.86933,-46.55159 -22.86916,-46.55002 -22.86759,-46.55014 -22.86535,-46.55102 -22.86429,-46.55147 -22.86288,-46.55286 -22.86199,-46.55356 -22.86195)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'pereiras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Pinheirais', 'pinheirais', 'sp-braganca-paulista-pinheirais', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52977 -22.97866,-46.53113 -22.97742,-46.53142 -22.97651,-46.53606 -22.97004,-46.5339 -22.96825,-46.53127 -22.96813,-46.53131 -22.96604,-46.53074 -22.96476,-46.53172 -22.96308,-46.53001 -22.96096,-46.52728 -22.96253,-46.52489 -22.96266,-46.52372 -22.96253,-46.52014 -22.9635,-46.52072 -22.96426,-46.5229 -22.96394,-46.52326 -22.96463,-46.52009 -22.96627,-46.52062 -22.96754,-46.51783 -22.97036,-46.51948 -22.97264,-46.51649 -22.97699,-46.51659 -22.98155,-46.51448 -22.98209,-46.51456 -22.98279,-46.51602 -22.98268,-46.51699 -22.9881,-46.52308 -22.98549,-46.52977 -22.97866)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'pinheirais'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Rio das Pedras', 'rio-das-pedras', 'sp-braganca-paulista-rio-das-pedras', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53313 -23.02372,-46.52448 -23.01459,-46.51809 -22.99866,-46.51711 -22.99755,-46.50875 -22.99136,-46.50846 -22.99157,-46.50938 -22.99254,-46.50919 -22.99489,-46.51055 -22.99634,-46.51124 -22.99786,-46.50986 -23.00176,-46.50995 -23.00399,-46.50857 -23.00388,-46.50823 -23.00308,-46.50749 -23.00267,-46.50351 -23.00198,-46.50101 -23.00443,-46.50062 -23.00595,-46.5019 -23.00653,-46.50252 -23.00626,-46.50415 -23.00774,-46.50588 -23.00752,-46.5089 -23.00617,-46.51063 -23.00597,-46.51095 -23.00682,-46.51069 -23.00762,-46.50923 -23.00932,-46.50835 -23.01116,-46.50901 -23.01327,-46.51018 -23.015,-46.50915 -23.01637,-46.50929 -23.0172,-46.50976 -23.018,-46.51126 -23.01829,-46.51121 -23.01961,-46.51271 -23.02405,-46.51221 -23.02516,-46.51239 -23.02617,-46.51145 -23.02625,-46.5121 -23.02835,-46.51411 -23.02857,-46.51628 -23.02793,-46.51851 -23.02856,-46.52039 -23.02853,-46.525 -23.03317,-46.52735 -23.03358,-46.52839 -23.03159,-46.53077 -23.02854,-46.53347 -23.02698,-46.53576 -23.02642,-46.53313 -23.02372)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'rio-das-pedras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Santa Cristina', 'santa-cristina', 'sp-braganca-paulista-santa-cristina', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60515 -22.97003,-46.60504 -22.9718,-46.60248 -22.97428,-46.60149 -22.97703,-46.60266 -22.97942,-46.60718 -22.98437,-46.61093 -22.98679,-46.61288 -22.98717,-46.61436 -22.98685,-46.61563 -22.98737,-46.61598 -22.98847,-46.61721 -22.99008,-46.61803 -22.99058,-46.6204 -22.99091,-46.62124 -22.9918,-46.62158 -22.99358,-46.62305 -22.9943,-46.62331 -22.99865,-46.61914 -23.00266,-46.61842 -23.00424,-46.61615 -23.00415,-46.61728 -23.00509,-46.61731 -23.0056,-46.6202 -23.00727,-46.62362 -23.0063,-46.62551 -23.00673,-46.62744 -23.00644,-46.62817 -23.00668,-46.631 -23.00891,-46.63172 -23.01191,-46.63433 -23.01259,-46.63605 -23.01374,-46.63676 -23.01537,-46.63705 -23.01897,-46.63737 -23.01903,-46.64346 -23.01341,-46.64588 -23.01193,-46.64702 -23.01137,-46.64902 -23.01135,-46.65126 -23.01055,-46.65299 -23.00826,-46.65677 -23.00607,-46.66121 -23.00052,-46.66191 -22.99919,-46.66205 -22.99751,-46.66141 -22.99383,-46.65743 -22.99102,-46.65387 -22.98982,-46.65122 -22.98988,-46.6494 -22.98867,-46.64261 -22.98136,-46.63814 -22.97391,-46.63622 -22.97206,-46.63274 -22.97047,-46.63186 -22.9693,-46.62848 -22.96697,-46.6257 -22.96358,-46.62609 -22.96263,-46.62696 -22.96213,-46.62634 -22.96106,-46.6266 -22.96011,-46.62558 -22.95903,-46.62544 -22.9602,-46.62407 -22.9625,-46.62481 -22.965,-46.62348 -22.96886,-46.62276 -22.96858,-46.62181 -22.96907,-46.61943 -22.96841,-46.61844 -22.96881,-46.6169 -22.96822,-46.61426 -22.96922,-46.61273 -22.96906,-46.61141 -22.96806,-46.6098 -22.96773,-46.60766 -22.96828,-46.60647 -22.9696,-46.60515 -22.97003)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'santa-cristina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Santa Cruz', 'santa-cruz', 'sp-braganca-paulista-santa-cruz', true, 48)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54788 -22.94356,-46.54839 -22.94457,-46.54906 -22.94423,-46.55188 -22.94907,-46.55357 -22.94859,-46.55252 -22.95057,-46.55673 -22.94798,-46.55694 -22.94633,-46.55639 -22.94454,-46.5568 -22.93501,-46.55573 -22.93709,-46.55449 -22.9367,-46.55302 -22.93689,-46.54667 -22.94016,-46.54788 -22.94356)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'santa-cruz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Santa Helena', 'santa-helena', 'sp-braganca-paulista-santa-helena', true, 49)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52687 -22.99094,-46.52436 -22.99001,-46.52404 -22.98918,-46.52413 -22.98773,-46.52459 -22.98641,-46.5287 -22.98286,-46.5278 -22.98263,-46.52767 -22.98215,-46.52605 -22.98234,-46.52242 -22.98594,-46.51476 -22.98902,-46.51289 -22.99119,-46.51291 -22.99442,-46.51756 -22.99802,-46.51847 -22.99922,-46.51992 -23.00279,-46.52029 -23.00271,-46.52164 -23.00227,-46.52314 -23.00103,-46.52683 -23.00033,-46.52712 -22.99978,-46.52655 -22.99567,-46.52778 -22.99248,-46.52754 -22.99139,-46.52687 -22.99094)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'santa-helena'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Santa Luzia', 'santa-luzia', 'sp-braganca-paulista-santa-luzia', true, 50)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54545 -22.97552,-46.54457 -22.97787,-46.54488 -22.97807,-46.54466 -22.97885,-46.54376 -22.98082,-46.54379 -22.9836,-46.54557 -22.98374,-46.54842 -22.98297,-46.54966 -22.98338,-46.55213 -22.9833,-46.55206 -22.9845,-46.55411 -22.98529,-46.55537 -22.98273,-46.55407 -22.9762,-46.55665 -22.97811,-46.55843 -22.98002,-46.55848 -22.97695,-46.55735 -22.97453,-46.55817 -22.97053,-46.55852 -22.96985,-46.55123 -22.96645,-46.54671 -22.96656,-46.54467 -22.96573,-46.54393 -22.96756,-46.54309 -22.96848,-46.53938 -22.96952,-46.54087 -22.97074,-46.54149 -22.9745,-46.54018 -22.97984,-46.54203 -22.98008,-46.54495 -22.97486,-46.54545 -22.97552)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'santa-luzia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Santa Rosa', 'santa-rosa', 'sp-braganca-paulista-santa-rosa', true, 51)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51804 -22.90873,-46.51609 -22.90696,-46.51547 -22.90815,-46.51429 -22.90837,-46.51398 -22.90969,-46.5126 -22.91046,-46.51014 -22.90972,-46.5093 -22.91038,-46.50876 -22.91032,-46.50881 -22.90854,-46.50855 -22.90837,-46.50788 -22.90902,-46.50651 -22.90875,-46.50626 -22.90997,-46.50578 -22.91032,-46.50477 -22.91009,-46.50372 -22.91131,-46.50121 -22.90955,-46.50084 -22.90967,-46.50058 -22.91076,-46.50018 -22.91104,-46.4996 -22.91098,-46.49832 -22.90993,-46.49645 -22.9104,-46.49733 -22.90868,-46.49729 -22.90716,-46.49689 -22.90678,-46.49641 -22.90771,-46.49547 -22.90823,-46.49476 -22.91015,-46.49358 -22.91061,-46.49321 -22.91041,-46.49208 -22.90755,-46.49088 -22.90786,-46.4897 -22.90688,-46.48659 -22.90782,-46.48584 -22.90667,-46.48424 -22.90555,-46.48345 -22.90573,-46.48316 -22.90655,-46.48242 -22.90692,-46.47858 -22.90534,-46.47707 -22.9065,-46.47597 -22.90567,-46.47502 -22.90549,-46.47433 -22.90636,-46.47306 -22.90617,-46.47185 -22.90736,-46.4708 -22.90724,-46.46811 -22.90803,-46.4677 -22.90949,-46.46665 -22.9093,-46.46507 -22.91011,-46.46474 -22.91072,-46.4653 -22.91166,-46.46608 -22.91222,-46.47049 -22.90999,-46.47348 -22.90938,-46.48404 -22.91024,-46.48927 -22.91183,-46.49399 -22.91489,-46.50163 -22.92267,-46.50305 -22.92527,-46.50422 -22.92989,-46.50602 -22.93232,-46.5085 -22.93367,-46.51566 -22.93487,-46.51815 -22.9342,-46.51873 -22.93378,-46.51886 -22.93311,-46.52056 -22.93232,-46.52107 -22.93119,-46.5209 -22.92893,-46.52174 -22.92764,-46.52349 -22.92708,-46.52582 -22.92758,-46.52666 -22.92583,-46.52437 -22.91851,-46.52433 -22.9163,-46.52396 -22.91526,-46.52248 -22.91337,-46.51903 -22.91139,-46.51897 -22.90992,-46.51804 -22.90873)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'santa-rosa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Santana', 'santana', 'sp-braganca-paulista-santana', true, 52)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55759 -22.96251,-46.55712 -22.96516,-46.5599 -22.96981,-46.56256 -22.96894,-46.56808 -22.96901,-46.57266 -22.97014,-46.57897 -22.96752,-46.5819 -22.96682,-46.58395 -22.9648,-46.58523 -22.96259,-46.58654 -22.96166,-46.58416 -22.96106,-46.58283 -22.96027,-46.57901 -22.96047,-46.57537 -22.95747,-46.57308 -22.95715,-46.57194 -22.95652,-46.57165 -22.94948,-46.56327 -22.95016,-46.56023 -22.94869,-46.55908 -22.94873,-46.55673 -22.94798,-46.54927 -22.9524,-46.55278 -22.95337,-46.5566 -22.9568,-46.55611 -22.9579,-46.55691 -22.95847,-46.55652 -22.96007,-46.55752 -22.96079,-46.55759 -22.96251)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'santana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'São Lourenço', 'sao-lourenco', 'sp-braganca-paulista-sao-lourenco', true, 53)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54223 -22.9433,-46.54393 -22.9416,-46.54667 -22.94016,-46.54533 -22.93742,-46.54494 -22.93747,-46.54521 -22.93638,-46.54346 -22.93585,-46.54368 -22.93347,-46.54267 -22.933,-46.5436 -22.93244,-46.54409 -22.93079,-46.54254 -22.93113,-46.54258 -22.92918,-46.54337 -22.92885,-46.54288 -22.92823,-46.54215 -22.92806,-46.54045 -22.9288,-46.53683 -22.93089,-46.53613 -22.93217,-46.53571 -22.93373,-46.53597 -22.93786,-46.53707 -22.93904,-46.54044 -22.94064,-46.54129 -22.94408,-46.54223 -22.9433)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'sao-lourenco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Serrinha', 'serrinha', 'sp-braganca-paulista-serrinha', true, 54)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42655 -22.99318,-46.428 -22.99326,-46.42875 -22.99259,-46.43031 -22.99246,-46.43135 -22.99084,-46.43282 -22.99045,-46.4361 -22.99184,-46.43586 -22.99293,-46.4374 -22.99362,-46.43873 -22.9934,-46.4403 -22.99397,-46.44458 -22.99422,-46.44258 -22.99174,-46.44197 -22.98823,-46.44197 -22.98717,-46.44249 -22.98623,-46.44196 -22.9851,-46.44103 -22.98423,-46.43907 -22.98487,-46.43931 -22.984,-46.44014 -22.98373,-46.44026 -22.98328,-46.44009 -22.98188,-46.439 -22.98045,-46.43798 -22.97966,-46.43658 -22.97967,-46.43551 -22.97996,-46.43343 -22.9818,-46.43261 -22.98154,-46.43264 -22.98044,-46.43606 -22.97762,-46.43607 -22.97602,-46.43533 -22.97449,-46.43407 -22.97306,-46.43224 -22.97239,-46.4313 -22.97275,-46.43089 -22.97332,-46.43163 -22.97516,-46.43147 -22.976,-46.42788 -22.97714,-46.42698 -22.9785,-46.43023 -22.98082,-46.43037 -22.98159,-46.42978 -22.98333,-46.4293 -22.98313,-46.4295 -22.98277,-46.42878 -22.98166,-46.42577 -22.98114,-46.42493 -22.98241,-46.42388 -22.98301,-46.42333 -22.98431,-46.42164 -22.98491,-46.42255 -22.98599,-46.42254 -22.98697,-46.42167 -22.98823,-46.42249 -22.99016,-46.42507 -22.99158,-46.42577 -22.99264,-46.42624 -22.99242,-46.42616 -22.99293,-46.42655 -22.99318)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'serrinha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Sete Barras', 'sete-barras', 'sp-braganca-paulista-sete-barras', true, 55)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.59583 -22.91342,-46.59816 -22.91217,-46.59922 -22.91042,-46.59943 -22.9084,-46.604 -22.90629,-46.60508 -22.90529,-46.60561 -22.9035,-46.60447 -22.9003,-46.60134 -22.89865,-46.60108 -22.89812,-46.60135 -22.89714,-46.60053 -22.89639,-46.59929 -22.89668,-46.59669 -22.89646,-46.59432 -22.89835,-46.58691 -22.90115,-46.58546 -22.90136,-46.58078 -22.90402,-46.57841 -22.90602,-46.57662 -22.9095,-46.57412 -22.91316,-46.56967 -22.91973,-46.57047 -22.92049,-46.57031 -22.92161,-46.57137 -22.92138,-46.57143 -22.92271,-46.57103 -22.92275,-46.57102 -22.92365,-46.57235 -22.93077,-46.57649 -22.9247,-46.58294 -22.92142,-46.58437 -22.92003,-46.58824 -22.9176,-46.59071 -22.91512,-46.59583 -22.91342)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'sete-barras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Sete Pontes', 'sete-pontes', 'sp-braganca-paulista-sete-pontes', true, 56)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42505 -23.02439,-46.42453 -23.02712,-46.42442 -23.03212,-46.42351 -23.03484,-46.42402 -23.03567,-46.42518 -23.03609,-46.42596 -23.03693,-46.42726 -23.04174,-46.42818 -23.04121,-46.42965 -23.0388,-46.4309 -23.03811,-46.43247 -23.03802,-46.43128 -23.03447,-46.43083 -23.03139,-46.43257 -23.0298,-46.43267 -23.02948,-46.43164 -23.02872,-46.43121 -23.02749,-46.43008 -23.02608,-46.42808 -23.02528,-46.42803 -23.02484,-46.4266 -23.02379,-46.42552 -23.02377,-46.42505 -23.02439)),((-46.42348 -22.99358,-46.42168 -22.99258,-46.42121 -22.99316,-46.42094 -22.99465,-46.42003 -22.99484,-46.41919 -22.99321,-46.4193 -22.99064,-46.41761 -22.98847,-46.41659 -22.98784,-46.41475 -22.98929,-46.41373 -22.99111,-46.41006 -22.99222,-46.4105 -22.99491,-46.41278 -22.99561,-46.41494 -22.99848,-46.41644 -22.99791,-46.41631 -23.00023,-46.41753 -23.00128,-46.4183 -23.00304,-46.41901 -23.00315,-46.42162 -23.00219,-46.42215 -23.00124,-46.42261 -23.00115,-46.42253 -23.00203,-46.42125 -23.00286,-46.41955 -23.00481,-46.41978 -23.00541,-46.42165 -23.00612,-46.42301 -23.00618,-46.42477 -23.00467,-46.4262 -23.00409,-46.42485 -23.00662,-46.42582 -23.00779,-46.42733 -23.00805,-46.43059 -23.00704,-46.4312 -23.00714,-46.43128 -23.00749,-46.42953 -23.00835,-46.429 -23.00902,-46.42656 -23.00953,-46.42595 -23.01041,-46.42602 -23.01145,-46.42539 -23.0118,-46.42448 -23.01133,-46.42434 -23.0098,-46.42365 -23.00887,-46.42185 -23.00812,-46.42057 -23.00876,-46.42213 -23.01684,-46.42267 -23.01796,-46.42431 -23.01937,-46.42564 -23.01985,-46.42712 -23.01821,-46.4308 -23.01602,-46.43392 -23.01316,-46.43559 -23.01332,-46.4365 -23.0108,-46.43545 -23.0104,-46.43375 -23.00886,-46.43376 -23.00695,-46.43313 -23.00506,-46.43156 -23.00346,-46.43287 -23.00241,-46.4313 -23.00014,-46.43044 -22.99955,-46.43009 -22.9986,-46.42914 -22.99785,-46.4289 -22.9974,-46.42973 -22.99583,-46.42793 -22.99431,-46.428 -22.99326,-46.42625 -22.99341,-46.42586 -22.99314,-46.4257 -22.99358,-46.42541 -22.99339,-46.42514 -22.9937,-46.42348 -22.99358)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'sete-pontes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Souzas', 'souzas', 'sp-braganca-paulista-souzas', true, 57)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46248 -22.91867,-46.46222 -22.91921,-46.46167 -22.91898,-46.46058 -22.9193,-46.46083 -22.9198,-46.46168 -22.91997,-46.46108 -22.92034,-46.46164 -22.92106,-46.46069 -22.92212,-46.46137 -22.923,-46.46064 -22.92333,-46.46085 -22.92473,-46.46045 -22.92437,-46.46007 -22.92453,-46.46025 -22.92539,-46.45908 -22.92546,-46.45982 -22.92606,-46.45913 -22.92623,-46.45902 -22.92695,-46.45936 -22.92731,-46.45896 -22.92747,-46.46742 -22.93091,-46.46912 -22.93225,-46.47901 -22.94889,-46.48076 -22.95778,-46.48137 -22.95681,-46.48301 -22.95696,-46.48303 -22.95451,-46.48289 -22.95353,-46.48384 -22.95253,-46.48169 -22.94855,-46.48237 -22.9467,-46.4826 -22.94448,-46.48123 -22.94139,-46.47927 -22.9388,-46.47908 -22.93779,-46.47922 -22.93662,-46.48052 -22.93467,-46.48072 -22.93371,-46.47941 -22.93022,-46.47967 -22.92941,-46.4805 -22.92958,-46.48125 -22.92747,-46.4807 -22.92375,-46.47847 -22.91635,-46.47852 -22.91509,-46.48093 -22.91077,-46.48066 -22.90987,-46.47348 -22.90938,-46.46975 -22.91029,-46.46608 -22.91222,-46.46637 -22.9128,-46.46609 -22.91322,-46.46438 -22.91378,-46.4637 -22.91449,-46.46317 -22.9142,-46.46209 -22.91486,-46.46205 -22.91528,-46.4628 -22.91539,-46.46236 -22.91602,-46.46245 -22.91678,-46.46301 -22.91701,-46.46276 -22.91772,-46.46327 -22.9182,-46.46248 -22.91867)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'souzas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Taboão', 'taboao', 'sp-braganca-paulista-taboao', true, 58)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53365 -22.99059,-46.53735 -22.98904,-46.53988 -22.98984,-46.54019 -22.98835,-46.54005 -22.98504,-46.54054 -22.98253,-46.54011 -22.98006,-46.54149 -22.9745,-46.54087 -22.97074,-46.53936 -22.96961,-46.54309 -22.96848,-46.54399 -22.96742,-46.54226 -22.96629,-46.54071 -22.96773,-46.53707 -22.96945,-46.53638 -22.96933,-46.53599 -22.96964,-46.53605 -22.97015,-46.53206 -22.97556,-46.53113 -22.97742,-46.52616 -22.98229,-46.52767 -22.98215,-46.5278 -22.98263,-46.5287 -22.98286,-46.52459 -22.98641,-46.52413 -22.98773,-46.52404 -22.98918,-46.52436 -22.99001,-46.52707 -22.99103,-46.52769 -22.9917,-46.52778 -22.99248,-46.52655 -22.99567,-46.52693 -22.99719,-46.52915 -22.99662,-46.52877 -22.99544,-46.53002 -22.99176,-46.53365 -22.99059)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'taboao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Uberaba', 'uberaba', 'sp-braganca-paulista-uberaba', true, 59)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57127 -22.93134,-46.56849 -22.93325,-46.56808 -22.93564,-46.57287 -22.93454,-46.57319 -22.93546,-46.57245 -22.93586,-46.57243 -22.93663,-46.57067 -22.93735,-46.57008 -22.94332,-46.57144 -22.94344,-46.5714 -22.9457,-46.57308 -22.94838,-46.57445 -22.94755,-46.57949 -22.94806,-46.58105 -22.94774,-46.5839 -22.94917,-46.58713 -22.94887,-46.58742 -22.94839,-46.59048 -22.94702,-46.59153 -22.94577,-46.5961 -22.94301,-46.59848 -22.94102,-46.60018 -22.93875,-46.60147 -22.93844,-46.59886 -22.93568,-46.5984 -22.93274,-46.59574 -22.92816,-46.59308 -22.92756,-46.59193 -22.92587,-46.59114 -22.92542,-46.59154 -22.92475,-46.58667 -22.92171,-46.58741 -22.91861,-46.58591 -22.91897,-46.58294 -22.92142,-46.57649 -22.9247,-46.57428 -22.92764,-46.57381 -22.92899,-46.57271 -22.93048,-46.57127 -22.93134)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'uberaba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Bragança Paulista', 'braganca-paulista', 'Usina', 'usina', 'sp-braganca-paulista-usina', true, 60)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'braganca-paulista', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.63205 -22.87746,-46.63159 -22.87911,-46.63199 -22.87985,-46.63284 -22.88024,-46.63369 -22.88373,-46.63863 -22.88766,-46.63922 -22.88774,-46.64011 -22.88684,-46.63989 -22.8852,-46.64258 -22.88511,-46.6476 -22.88376,-46.64616 -22.87817,-46.64618 -22.87623,-46.64669 -22.87452,-46.64786 -22.87271,-46.64962 -22.87157,-46.65042 -22.87058,-46.65085 -22.8694,-46.6505 -22.86816,-46.64959 -22.86726,-46.64746 -22.8663,-46.6423 -22.86459,-46.63957 -22.86266,-46.63082 -22.86214,-46.62972 -22.86259,-46.62876 -22.8639,-46.62555 -22.86591,-46.62462 -22.86835,-46.62382 -22.87041,-46.62277 -22.87127,-46.61392 -22.87414,-46.61073 -22.87595,-46.60992 -22.87719,-46.61558 -22.8773,-46.61772 -22.87906,-46.62015 -22.87902,-46.61998 -22.88166,-46.62081 -22.88293,-46.62144 -22.88237,-46.62165 -22.88063,-46.62233 -22.88016,-46.62291 -22.87871,-46.62449 -22.87742,-46.62618 -22.87698,-46.62774 -22.8754,-46.63026 -22.87578,-46.63172 -22.87661,-46.63205 -22.87746)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'braganca-paulista' AND n.slug = 'usina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Caieiras (3509007) — 12 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'caieiras', 'Caieiras', '/maps/sp-caieiras.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Caieiras', 'caieiras', 'Alpes de Caieiras', 'alpes-de-caieiras', 'sp-caieiras-alpes-de-caieiras', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'caieiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.68241 -23.37489,-46.68316 -23.36731,-46.68157 -23.36799,-46.68016 -23.36734,-46.67707 -23.36671,-46.67388 -23.36532,-46.67335 -23.36531,-46.67268 -23.3695,-46.6723 -23.37703,-46.67401 -23.3795,-46.67675 -23.38101,-46.67859 -23.38101,-46.68118 -23.37638,-46.68241 -23.37489)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'caieiras' AND n.slug = 'alpes-de-caieiras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Caieiras', 'caieiras', 'Calcárea', 'calcarea', 'sp-caieiras-calcarea', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'caieiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8171 -23.33845,-46.81623 -23.33751,-46.8139 -23.3381,-46.81484 -23.34092,-46.81867 -23.34324,-46.82061 -23.34467,-46.8222 -23.34402,-46.82025 -23.34184,-46.81895 -23.34086,-46.81828 -23.34091,-46.8183 -23.34006,-46.81668 -23.34004,-46.8171 -23.33845)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'caieiras' AND n.slug = 'calcarea'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Caieiras', 'caieiras', 'Centro', 'centro', 'sp-caieiras-centro', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'caieiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.74362 -23.37533,-46.74493 -23.3745,-46.74713 -23.3745,-46.74819 -23.37498,-46.74913 -23.37463,-46.74983 -23.37202,-46.75115 -23.37093,-46.7518 -23.36853,-46.75093 -23.3659,-46.75165 -23.36343,-46.74918 -23.36093,-46.74801 -23.35772,-46.74473 -23.35658,-46.74364 -23.35561,-46.74385 -23.3552,-46.74161 -23.3558,-46.7404 -23.357,-46.73636 -23.36003,-46.7358 -23.36107,-46.73585 -23.36306,-46.73236 -23.36691,-46.73212 -23.36867,-46.73168 -23.36933,-46.72938 -23.37036,-46.72877 -23.37189,-46.72509 -23.37414,-46.72185 -23.37508,-46.72267 -23.37648,-46.72285 -23.37816,-46.72273 -23.37953,-46.72175 -23.38151,-46.72165 -23.38442,-46.72837 -23.38469,-46.73188 -23.38575,-46.73403 -23.38466,-46.7362 -23.38168,-46.7374 -23.38133,-46.7382 -23.38023,-46.74016 -23.37994,-46.74236 -23.37886,-46.74362 -23.37533)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'caieiras' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Caieiras', 'caieiras', 'Laranjeiras', 'laranjeiras', 'sp-caieiras-laranjeiras', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'caieiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.70994 -23.39585,-46.71444 -23.40105,-46.72025 -23.40197,-46.71926 -23.40063,-46.71811 -23.40039,-46.71743 -23.39952,-46.71797 -23.39817,-46.71748 -23.3975,-46.71916 -23.39519,-46.7197 -23.39526,-46.72004 -23.39476,-46.72322 -23.39334,-46.72674 -23.39267,-46.72944 -23.39071,-46.72956 -23.39009,-46.72874 -23.38714,-46.72934 -23.3865,-46.73156 -23.38569,-46.72837 -23.38469,-46.72165 -23.38442,-46.72175 -23.38151,-46.72277 -23.37935,-46.72267 -23.37648,-46.72191 -23.37502,-46.72085 -23.37561,-46.71904 -23.37513,-46.71833 -23.37533,-46.71442 -23.37471,-46.7133 -23.37416,-46.70944 -23.37493,-46.70817 -23.3761,-46.70656 -23.37657,-46.70476 -23.3765,-46.70313 -23.3782,-46.70015 -23.37802,-46.69922 -23.3799,-46.69908 -23.38202,-46.69981 -23.38357,-46.70121 -23.38462,-46.70296 -23.38502,-46.70365 -23.38771,-46.70519 -23.38958,-46.70632 -23.38943,-46.7071 -23.39017,-46.70893 -23.39323,-46.70994 -23.39585)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'caieiras' AND n.slug = 'laranjeiras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Caieiras', 'caieiras', 'Melhoramentos', 'melhoramentos', 'sp-caieiras-melhoramentos', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'caieiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.75098 -23.36567,-46.75472 -23.36925,-46.75591 -23.37197,-46.75601 -23.37332,-46.75536 -23.37697,-46.75556 -23.38302,-46.75488 -23.38588,-46.75505 -23.38725,-46.75841 -23.38633,-46.75983 -23.38662,-46.76028 -23.38599,-46.76143 -23.38711,-46.76324 -23.38618,-46.76443 -23.38619,-46.76382 -23.38531,-46.76415 -23.3849,-46.7661 -23.38668,-46.76752 -23.38687,-46.76808 -23.38765,-46.76764 -23.3884,-46.76785 -23.3893,-46.7683 -23.38933,-46.76884 -23.3886,-46.76638 -23.38166,-46.76633 -23.3808,-46.76816 -23.37762,-46.76763 -23.37304,-46.76647 -23.36899,-46.76685 -23.36707,-46.76666 -23.36509,-46.76506 -23.3655,-46.76424 -23.36627,-46.76228 -23.36655,-46.76077 -23.36809,-46.75925 -23.36835,-46.75702 -23.36955,-46.75602 -23.36933,-46.75568 -23.36888,-46.75521 -23.36584,-46.75398 -23.36514,-46.75261 -23.36504,-46.75209 -23.36302,-46.75104 -23.36263,-46.75161 -23.36332,-46.75164 -23.36422,-46.75098 -23.36567)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'caieiras' AND n.slug = 'melhoramentos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Caieiras', 'caieiras', 'Morro Grande', 'morro-grande', 'sp-caieiras-morro-grande', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'caieiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.70015 -23.37802,-46.70307 -23.37822,-46.7049 -23.37644,-46.70679 -23.37653,-46.70817 -23.3761,-46.70924 -23.37499,-46.7133 -23.37416,-46.71442 -23.37471,-46.72085 -23.37561,-46.72159 -23.37506,-46.72289 -23.37499,-46.72488 -23.37426,-46.72877 -23.37189,-46.72931 -23.37041,-46.73192 -23.36908,-46.73226 -23.36706,-46.73585 -23.36306,-46.73584 -23.36117,-46.7348 -23.36172,-46.7335 -23.36119,-46.73036 -23.36184,-46.72931 -23.36129,-46.72918 -23.36183,-46.7278 -23.36222,-46.72676 -23.36209,-46.72591 -23.36149,-46.72419 -23.36196,-46.72333 -23.36105,-46.72239 -23.36153,-46.72182 -23.36141,-46.72077 -23.36535,-46.71814 -23.366,-46.71654 -23.36406,-46.71334 -23.3656,-46.71073 -23.36779,-46.70197 -23.36904,-46.69927 -23.3687,-46.69819 -23.36701,-46.69813 -23.36559,-46.69921 -23.36158,-46.69562 -23.36336,-46.69128 -23.36767,-46.69012 -23.36826,-46.68802 -23.36806,-46.68584 -23.3655,-46.68496 -23.36523,-46.68316 -23.36731,-46.68241 -23.37489,-46.68118 -23.37638,-46.67859 -23.38101,-46.67675 -23.38101,-46.67401 -23.3795,-46.6723 -23.37703,-46.67244 -23.37163,-46.67335 -23.36531,-46.67192 -23.36493,-46.67005 -23.36311,-46.66964 -23.36335,-46.66867 -23.36771,-46.66745 -23.37004,-46.66775 -23.37337,-46.66741 -23.37425,-46.66435 -23.37593,-46.66107 -23.37521,-46.66151 -23.37632,-46.66375 -23.37884,-46.66529 -23.3791,-46.66573 -23.3795,-46.66478 -23.38144,-46.66559 -23.38344,-46.66514 -23.38497,-46.66539 -23.38667,-46.66595 -23.38731,-46.66601 -23.38668,-46.66734 -23.38544,-46.66915 -23.38701,-46.66888 -23.38771,-46.6699 -23.38923,-46.67058 -23.38868,-46.67441 -23.39272,-46.6757 -23.39325,-46.67714 -23.39253,-46.67844 -23.39335,-46.6804 -23.39376,-46.68195 -23.3935,-46.68447 -23.39449,-46.68588 -23.39436,-46.68688 -23.39504,-46.6991 -23.39911,-46.69942 -23.39854,-46.69898 -23.39686,-46.69921 -23.39622,-46.70241 -23.39497,-46.70149 -23.39297,-46.70218 -23.39187,-46.70357 -23.39215,-46.70501 -23.3919,-46.70624 -23.38941,-46.70519 -23.38958,-46.70405 -23.38826,-46.7032 -23.38667,-46.7029 -23.38496,-46.70121 -23.38462,-46.69965 -23.3833,-46.69908 -23.38202,-46.69922 -23.3799,-46.70015 -23.37802)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'caieiras' AND n.slug = 'morro-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Caieiras', 'caieiras', 'Nova Caieiras', 'nova-caieiras', 'sp-caieiras-nova-caieiras', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'caieiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.75555 -23.38255,-46.75536 -23.37697,-46.75601 -23.37332,-46.75591 -23.37197,-46.75472 -23.36925,-46.75098 -23.36567,-46.75116 -23.36717,-46.7518 -23.36853,-46.75115 -23.37093,-46.74983 -23.37202,-46.74913 -23.37463,-46.74859 -23.37498,-46.74705 -23.3745,-46.74427 -23.3747,-46.74352 -23.37551,-46.74244 -23.37879,-46.74023 -23.37996,-46.74279 -23.38518,-46.74357 -23.38574,-46.74198 -23.38848,-46.74252 -23.38936,-46.74617 -23.38964,-46.74717 -23.38933,-46.7475 -23.38968,-46.74827 -23.38923,-46.74887 -23.38961,-46.75005 -23.3893,-46.75164 -23.39026,-46.75269 -23.38941,-46.75354 -23.38924,-46.75409 -23.38761,-46.75505 -23.38725,-46.75488 -23.38588,-46.75555 -23.38255)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'caieiras' AND n.slug = 'nova-caieiras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Caieiras', 'caieiras', 'Nova Era', 'nova-era', 'sp-caieiras-nova-era', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'caieiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.7323 -23.36137,-46.73351 -23.36119,-46.73479 -23.36172,-46.73584 -23.36117,-46.73722 -23.35919,-46.7404 -23.357,-46.74124 -23.35602,-46.74239 -23.35554,-46.74198 -23.35458,-46.7409 -23.35457,-46.73744 -23.35564,-46.72492 -23.35721,-46.7222 -23.35692,-46.72286 -23.35609,-46.72215 -23.35562,-46.72144 -23.35629,-46.72099 -23.35585,-46.72064 -23.36132,-46.72113 -23.36168,-46.72333 -23.36105,-46.72419 -23.36196,-46.72591 -23.36149,-46.72676 -23.36209,-46.7278 -23.36222,-46.72918 -23.36183,-46.72931 -23.36129,-46.73035 -23.36184,-46.7323 -23.36137)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'caieiras' AND n.slug = 'nova-era'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Caieiras', 'caieiras', 'Santa Inês', 'santa-ines', 'sp-caieiras-santa-ines', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'caieiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.68601 -23.40593,-46.68767 -23.40545,-46.68872 -23.40606,-46.69004 -23.40548,-46.69162 -23.40599,-46.69285 -23.40546,-46.69352 -23.40582,-46.69792 -23.40552,-46.69914 -23.40474,-46.69895 -23.40436,-46.69994 -23.40371,-46.70034 -23.40246,-46.70365 -23.40037,-46.70351 -23.3996,-46.6991 -23.39911,-46.68688 -23.39504,-46.68588 -23.39436,-46.68447 -23.39449,-46.68195 -23.3935,-46.6804 -23.39376,-46.67844 -23.39335,-46.67707 -23.39252,-46.67596 -23.3932,-46.67527 -23.39318,-46.67361 -23.39215,-46.67058 -23.38868,-46.6699 -23.38923,-46.66888 -23.38771,-46.66915 -23.38701,-46.66723 -23.38539,-46.66596 -23.3868,-46.66628 -23.38773,-46.66573 -23.38857,-46.66569 -23.38987,-46.66477 -23.39112,-46.6636 -23.39181,-46.66222 -23.3937,-46.66238 -23.39416,-46.66353 -23.39419,-46.66244 -23.39535,-46.66351 -23.39783,-46.66304 -23.39836,-46.66266 -23.39835,-46.66278 -23.39918,-46.66211 -23.40159,-46.66165 -23.40125,-46.66158 -23.39925,-46.65899 -23.39974,-46.66099 -23.40336,-46.6641 -23.40651,-46.66448 -23.4084,-46.66656 -23.41294,-46.66919 -23.41531,-46.66972 -23.41696,-46.66975 -23.41859,-46.67109 -23.41908,-46.67248 -23.41918,-46.67623 -23.41571,-46.67697 -23.41544,-46.67805 -23.41572,-46.68201 -23.41351,-46.6831 -23.41409,-46.68343 -23.41588,-46.68523 -23.41638,-46.68706 -23.416,-46.68806 -23.415,-46.68869 -23.41519,-46.69061 -23.41439,-46.69295 -23.41645,-46.6932 -23.41303,-46.6928 -23.41204,-46.69133 -23.41151,-46.69001 -23.41016,-46.68696 -23.41052,-46.68617 -23.40991,-46.68527 -23.40882,-46.68529 -23.40695,-46.68571 -23.40661,-46.68501 -23.40604,-46.68601 -23.40593)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'caieiras' AND n.slug = 'santa-ines'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Caieiras', 'caieiras', 'Serpa', 'serpa', 'sp-caieiras-serpa', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'caieiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.75413 -23.35404,-46.76204 -23.35211,-46.76268 -23.35071,-46.76581 -23.35159,-46.76717 -23.34854,-46.76624 -23.34731,-46.76582 -23.34578,-46.76398 -23.3443,-46.76398 -23.34392,-46.76291 -23.34417,-46.76171 -23.34354,-46.7601 -23.34357,-46.75964 -23.34325,-46.75918 -23.3435,-46.75842 -23.34312,-46.7561 -23.34356,-46.75555 -23.34268,-46.75445 -23.34324,-46.75382 -23.34314,-46.75292 -23.34296,-46.7548 -23.3387,-46.74449 -23.33794,-46.74361 -23.33761,-46.74163 -23.34202,-46.74209 -23.34473,-46.74172 -23.34849,-46.74134 -23.3489,-46.74005 -23.34908,-46.7407 -23.34974,-46.74092 -23.3493,-46.74124 -23.34939,-46.74108 -23.34987,-46.7417 -23.35092,-46.74088 -23.35057,-46.74062 -23.35099,-46.74125 -23.35197,-46.74177 -23.35189,-46.74185 -23.35278,-46.74307 -23.353,-46.7434 -23.35273,-46.744 -23.35387,-46.7429 -23.35499,-46.74198 -23.35458,-46.74239 -23.35554,-46.74385 -23.3552,-46.74364 -23.35561,-46.74473 -23.35658,-46.75413 -23.35404)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'caieiras' AND n.slug = 'serpa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Caieiras', 'caieiras', 'Vera Tereza', 'vera-tereza', 'sp-caieiras-vera-tereza', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'caieiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.75726 -23.34103,-46.75874 -23.33943,-46.75913 -23.33752,-46.7618 -23.33293,-46.75998 -23.33149,-46.75764 -23.33055,-46.75637 -23.32801,-46.75406 -23.32676,-46.75189 -23.32653,-46.75134 -23.32712,-46.75139 -23.32798,-46.7502 -23.32771,-46.7497 -23.32802,-46.75003 -23.32833,-46.74997 -23.32982,-46.74832 -23.33043,-46.74833 -23.33137,-46.74798 -23.33175,-46.74719 -23.33156,-46.74647 -23.33368,-46.74551 -23.33453,-46.74532 -23.3363,-46.74361 -23.33761,-46.74449 -23.33794,-46.7548 -23.3387,-46.75292 -23.34296,-46.75445 -23.34324,-46.75555 -23.34268,-46.7561 -23.34356,-46.75757 -23.34346,-46.75726 -23.34103)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'caieiras' AND n.slug = 'vera-tereza'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Caieiras', 'caieiras', 'Vila Rosina', 'vila-rosina', 'sp-caieiras-vila-rosina', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'caieiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.72943 -23.39425,-46.73033 -23.39399,-46.73219 -23.3924,-46.7354 -23.38814,-46.7376 -23.38895,-46.74176 -23.38956,-46.74252 -23.38936,-46.74198 -23.38848,-46.74357 -23.38569,-46.7426 -23.385,-46.74033 -23.37983,-46.7382 -23.38023,-46.7374 -23.38133,-46.7362 -23.38168,-46.73381 -23.38484,-46.73049 -23.38607,-46.72917 -23.38661,-46.72868 -23.38732,-46.72956 -23.39009,-46.72925 -23.391,-46.72674 -23.39267,-46.72322 -23.39334,-46.72004 -23.39476,-46.7197 -23.39526,-46.71916 -23.39519,-46.71748 -23.3975,-46.71797 -23.39817,-46.71743 -23.39952,-46.71811 -23.40039,-46.71926 -23.40063,-46.72027 -23.40186,-46.7196 -23.39874,-46.72156 -23.3964,-46.72283 -23.39641,-46.72322 -23.3956,-46.7251 -23.3948,-46.72701 -23.3949,-46.72943 -23.39425)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'caieiras' AND n.slug = 'vila-rosina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Catanduva (3511102) — 108 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'catanduva', 'Catanduva', '/maps/sp-catanduva.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Altos do Higienópolis', 'altos-do-higienopolis', 'sp-catanduva-altos-do-higienopolis', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.96383 -21.11595,-48.96462 -21.11743,-48.96836 -21.11668,-48.96814 -21.11522,-48.96383 -21.11595)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'altos-do-higienopolis'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Bairro do Km Sete', 'bairro-do-km-sete', 'sp-catanduva-bairro-do-km-sete', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.0022 -21.19605,-49.00661 -21.20229,-49.01372 -21.19479,-49.01245 -21.18756,-49.01043 -21.18891,-49.01005 -21.18994,-49.01038 -21.19155,-49.00984 -21.19275,-49.00955 -21.19392,-49.00694 -21.19386,-49.00565 -21.1949,-49.00314 -21.19544,-49.0022 -21.19605)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'bairro-do-km-sete'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Cecap (Conjunto Habitacional José A. Borelli)', 'cecap-conjunto-habitacional-jose-a-borelli', 'sp-catanduva-cecap-conjunto-habitacional-jose-a-borelli', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.97358 -21.15643,-48.97508 -21.15824,-48.9766 -21.15733,-48.97579 -21.15641,-48.97538 -21.15731,-48.97394 -21.15569,-48.97358 -21.15643)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'cecap-conjunto-habitacional-jose-a-borelli'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Centro', 'centro', 'sp-catanduva-centro', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.97536 -21.14364,-48.98185 -21.14158,-48.9777 -21.13114,-48.98106 -21.12856,-48.96857 -21.13035,-48.96747 -21.13021,-48.96737 -21.12966,-48.96499 -21.13,-48.96767 -21.13168,-48.96895 -21.13388,-48.96928 -21.13333,-48.97168 -21.1391,-48.96883 -21.14118,-48.97151 -21.14394,-48.97351 -21.14518,-48.97569 -21.14453,-48.97536 -21.14364)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Conjunto Antônio Mastrocola', 'conjunto-antonio-mastrocola', 'sp-catanduva-conjunto-antonio-mastrocola', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.99442 -21.12868,-48.99292 -21.12845,-48.99259 -21.1291,-48.99192 -21.13241,-48.99327 -21.1325,-48.99524 -21.13267,-48.996 -21.12894,-48.99442 -21.12868)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'conjunto-antonio-mastrocola'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Conjunto Habitacional Ângelo Gavioli', 'conjunto-habitacional-angelo-gavioli', 'sp-catanduva-conjunto-habitacional-angelo-gavioli', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.99752 -21.12918,-48.996 -21.12894,-48.99524 -21.13267,-48.99682 -21.13279,-48.99834 -21.1329,-48.99899 -21.12939,-48.99752 -21.12918)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'conjunto-habitacional-angelo-gavioli'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Conjunto Habitacional Antônio Záccaro', 'conjunto-habitacional-antonio-zaccaro', 'sp-catanduva-conjunto-habitacional-antonio-zaccaro', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.94625 -21.14531,-48.94754 -21.14712,-48.95182 -21.14721,-48.95265 -21.14544,-48.95419 -21.14367,-48.9574 -21.14258,-48.95563 -21.13889,-48.95481 -21.13959,-48.95266 -21.1415,-48.94556 -21.14465,-48.94625 -21.14531)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'conjunto-habitacional-antonio-zaccaro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Conjunto Habitacional Euclides Figueiredo', 'conjunto-habitacional-euclides-figueiredo', 'sp-catanduva-conjunto-habitacional-euclides-figueiredo', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.94788 -21.13842,-48.95397 -21.13657,-48.94886 -21.13279,-48.94663 -21.13213,-48.94473 -21.131,-48.9433 -21.12759,-48.94085 -21.12846,-48.9441 -21.13845,-48.94023 -21.14068,-48.94788 -21.13842)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'conjunto-habitacional-euclides-figueiredo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Conjunto Habitacional Gabriel Hernandes', 'conjunto-habitacional-gabriel-hernandes', 'sp-catanduva-conjunto-habitacional-gabriel-hernandes', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.01457 -21.12794,-49.01243 -21.12622,-49.01185 -21.12687,-49.01322 -21.12854,-49.01238 -21.13022,-49.015 -21.13135,-49.01527 -21.13147,-49.01651 -21.12924,-49.01457 -21.12794)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'conjunto-habitacional-gabriel-hernandes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Conjunto Habitacional Nair de Freitas', 'conjunto-habitacional-nair-de-freitas', 'sp-catanduva-conjunto-habitacional-nair-de-freitas', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.97455 -21.16359,-48.97551 -21.16508,-48.97782 -21.16193,-48.97759 -21.16165,-48.97455 -21.16359)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'conjunto-habitacional-nair-de-freitas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Conjunto Habitacional Pedro Luis Boso/Manoel', 'conjunto-habitacional-pedro-luis-boso-manoel', 'sp-catanduva-conjunto-habitacional-pedro-luis-boso-manoel', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.94281 -21.1553,-48.94349 -21.15585,-48.94165 -21.15889,-48.94285 -21.16102,-48.94496 -21.15983,-48.94495 -21.15894,-48.94757 -21.15748,-48.94444 -21.15343,-48.94281 -21.1553)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'conjunto-habitacional-pedro-luis-boso-manoel'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Conjunto Habitacional Pedro Nechar', 'conjunto-habitacional-pedro-nechar', 'sp-catanduva-conjunto-habitacional-pedro-nechar', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.94165 -21.15889,-48.9408 -21.16047,-48.93974 -21.16027,-48.94136 -21.16285,-48.94859 -21.15884,-48.94757 -21.15748,-48.94551 -21.15865,-48.94495 -21.15894,-48.94496 -21.15983,-48.94285 -21.16102,-48.94165 -21.15889)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'conjunto-habitacional-pedro-nechar'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Conjunto Habitacional Prefeito João Righini', 'conjunto-habitacional-prefeito-joao-righini', 'sp-catanduva-conjunto-habitacional-prefeito-joao-righini', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.97267 -21.16468,-48.97443 -21.16735,-48.97545 -21.16484,-48.97455 -21.16359,-48.97267 -21.16468)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'conjunto-habitacional-prefeito-joao-righini'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Distrito Industrial Antônio Záccaro', 'distrito-industrial-antonio-zaccaro', 'sp-catanduva-distrito-industrial-antonio-zaccaro', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.01499 -21.12275,-49.01574 -21.12119,-49.01658 -21.12115,-49.01285 -21.12039,-49.01314 -21.11969,-49.01014 -21.1202,-49.00891 -21.12253,-49.00755 -21.12504,-49.00559 -21.12729,-49.01238 -21.13022,-49.01322 -21.12854,-49.01185 -21.12687,-49.01499 -21.12275)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'distrito-industrial-antonio-zaccaro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Distrito Industrial José Antônio Boso', 'distrito-industrial-jose-antonio-boso', 'sp-catanduva-distrito-industrial-jose-antonio-boso', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.98596 -21.1248,-48.98783 -21.12988,-48.98962 -21.12889,-48.99095 -21.12815,-48.98897 -21.1224,-48.98596 -21.1248)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'distrito-industrial-jose-antonio-boso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Distrito Industrial Pedro Luis Boso', 'distrito-industrial-pedro-luis-boso', 'sp-catanduva-distrito-industrial-pedro-luis-boso', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.04483 -21.12058,-49.04489 -21.11907,-49.04308 -21.11642,-49.02015 -21.13389,-49.02075 -21.13469,-49.02183 -21.13614,-49.02355 -21.13718,-49.02759 -21.14073,-49.04489 -21.12712,-49.0453 -21.12391,-49.04483 -21.12058)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'distrito-industrial-pedro-luis-boso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Expansão 1', 'expansao-1', 'sp-catanduva-expansao-1', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.99903 -21.18348,-48.99279 -21.17087,-48.98805 -21.16418,-48.98675 -21.16048,-48.98633 -21.15995,-48.98514 -21.1609,-48.96437 -21.17738,-48.99364 -21.18404,-48.99512 -21.18612,-48.99995 -21.18508,-48.99903 -21.18348)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'expansao-1'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Expansão 2', 'expansao-2', 'sp-catanduva-expansao-2', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.00892 -21.1225,-49.01014 -21.1202,-49.01147 -21.11987,-49.01131 -21.11927,-49.00884 -21.11986,-49.00777 -21.11973,-49.00665 -21.11915,-49.00829 -21.11875,-48.96319 -21.09936,-48.96127 -21.10632,-48.96163 -21.10845,-48.9636 -21.10934,-48.99019 -21.12069,-48.99068 -21.12119,-49.00559 -21.12729,-49.00755 -21.12504,-49.00892 -21.1225)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'expansao-2'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Expansão 3', 'expansao-3', 'sp-catanduva-expansao-3', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.94085 -21.12846,-48.94118 -21.12836,-48.93893 -21.12109,-48.93714 -21.12078,-48.9348 -21.11969,-48.93433 -21.12305,-48.93142 -21.14339,-48.94023 -21.14068,-48.9441 -21.13845,-48.94085 -21.12846)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'expansao-3'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Granville I', 'granville-i', 'sp-catanduva-granville-i', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.98057 -21.15827,-48.97954 -21.15892,-48.98315 -21.16244,-48.98514 -21.1609,-48.98633 -21.15995,-48.98388 -21.15656,-48.98057 -21.15827)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'granville-i'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Higienópolis', 'higienopolis', 'sp-catanduva-higienopolis', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.97404 -21.1278,-48.97335 -21.12382,-48.9656 -21.12499,-48.96617 -21.12818,-48.96648 -21.12977,-48.96737 -21.12966,-48.96762 -21.13033,-48.96857 -21.13035,-48.97436 -21.12954,-48.97404 -21.1278)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'higienopolis'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Alpino', 'jardim-alpino', 'sp-catanduva-jardim-alpino', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.97746 -21.15668,-48.97025 -21.16115,-48.97267 -21.16468,-48.97725 -21.16196,-48.97759 -21.16165,-48.97782 -21.16193,-48.97605 -21.16412,-48.97458 -21.1671,-48.97627 -21.16773,-48.98315 -21.16244,-48.97954 -21.15892,-48.98057 -21.15827,-48.97859 -21.15596,-48.97746 -21.15668)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-alpino'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Alvorada', 'jardim-alvorada', 'sp-catanduva-jardim-alvorada', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.00556 -21.1409,-49.00651 -21.14089,-49.00861 -21.14309,-49.02028 -21.13408,-49.01847 -21.1341,-49.0178 -21.13439,-49.00687 -21.13359,-49.00754 -21.13778,-49.00464 -21.13925,-49.00556 -21.1409)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-alvorada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Amêndola', 'jardim-amendola', 'sp-catanduva-jardim-amendola', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.97911 -21.14535,-48.98008 -21.14791,-48.98626 -21.15068,-48.98734 -21.14859,-48.9839 -21.14526,-48.98479 -21.14418,-48.98185 -21.14158,-48.97813 -21.14275,-48.97911 -21.14535)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-amendola'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim América', 'jardim-america', 'sp-catanduva-jardim-america', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.96775 -21.15301,-48.96848 -21.15266,-48.96857 -21.15316,-48.97016 -21.15246,-48.96898 -21.15,-48.96867 -21.14928,-48.96469 -21.15072,-48.96573 -21.15213,-48.96623 -21.15194,-48.96691 -21.15335,-48.96775 -21.15301)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-america'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Bela Vista', 'jardim-bela-vista', 'sp-catanduva-jardim-bela-vista', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.95887 -21.13091,-48.96499 -21.13,-48.96129 -21.12773,-48.96073 -21.12701,-48.96048 -21.12575,-48.95806 -21.1261,-48.95109 -21.12716,-48.95554 -21.13178,-48.95553 -21.13142,-48.95887 -21.13091)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-bela-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Belém', 'jardim-belem', 'sp-catanduva-jardim-belem', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.98466 -21.13589,-48.98196 -21.13675,-48.98231 -21.13764,-48.98044 -21.13822,-48.98078 -21.13909,-48.98351 -21.13821,-48.98793 -21.13681,-48.9865 -21.1353,-48.98466 -21.13589)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-belem'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Bom Pastor', 'jardim-bom-pastor', 'sp-catanduva-jardim-bom-pastor', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.93881 -21.15168,-48.94015 -21.15114,-48.94182 -21.14972,-48.94575 -21.14505,-48.94178 -21.14183,-48.94023 -21.14068,-48.93142 -21.14339,-48.92909 -21.15975,-48.932 -21.15893,-48.9364 -21.15413,-48.93747 -21.15233,-48.93881 -21.15168)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-bom-pastor'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Brasil', 'jardim-brasil', 'sp-catanduva-jardim-brasil', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.97911 -21.14535,-48.97813 -21.14275,-48.97536 -21.14364,-48.97569 -21.14453,-48.97351 -21.14518,-48.97469 -21.14698,-48.97676 -21.14865,-48.97878 -21.14989,-48.97837 -21.14887,-48.98008 -21.14791,-48.97911 -21.14535)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-brasil'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Caparroz', 'jardim-caparroz', 'sp-catanduva-jardim-caparroz', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.96147 -21.12139,-48.96219 -21.11967,-48.96194 -21.11833,-48.9622 -21.11792,-48.96467 -21.11755,-48.9633 -21.11482,-48.96108 -21.11577,-48.9598 -21.11713,-48.95787 -21.12055,-48.96042 -21.12331,-48.96039 -21.12492,-48.96309 -21.12455,-48.96275 -21.1227,-48.96147 -21.12139)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-caparroz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Clélia', 'jardim-clelia', 'sp-catanduva-jardim-clelia', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.98626 -21.15068,-48.99147 -21.1526,-48.98734 -21.14859,-48.98626 -21.15068)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-clelia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim da Torre', 'jardim-da-torre', 'sp-catanduva-jardim-da-torre', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.94031 -21.10363,-48.93718 -21.10315,-48.93609 -21.11082,-48.9405 -21.11145,-48.94431 -21.11132,-48.9461 -21.11181,-48.94629 -21.10706,-48.94714 -21.10596,-48.94782 -21.10677,-48.94773 -21.10831,-48.94968 -21.10822,-48.94961 -21.10883,-48.95296 -21.10961,-48.95269 -21.11066,-48.95378 -21.11123,-48.95573 -21.11084,-48.95695 -21.10997,-48.96167 -21.10914,-48.96163 -21.10845,-48.95582 -21.10621,-48.94031 -21.10363)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-da-torre'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Del Rey', 'jardim-del-rey', 'sp-catanduva-jardim-del-rey', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.99594 -21.14619,-48.99413 -21.14414,-48.99184 -21.14636,-48.99265 -21.14795,-48.99369 -21.1494,-48.99483 -21.1502,-48.99765 -21.14813,-48.99594 -21.14619)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-del-rey'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim do Bosque', 'jardim-do-bosque', 'sp-catanduva-jardim-do-bosque', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.96039 -21.12492,-48.96107 -21.12747,-48.96399 -21.12946,-48.96499 -21.13,-48.96648 -21.12977,-48.9656 -21.12499,-48.96323 -21.12532,-48.96309 -21.12455,-48.96039 -21.12492)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-do-bosque'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim do Lago', 'jardim-do-lago', 'sp-catanduva-jardim-do-lago', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.9865 -21.1353,-48.98892 -21.13793,-48.98921 -21.13799,-48.98966 -21.1362,-48.98927 -21.1344,-48.98781 -21.13347,-48.9865 -21.1353)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-do-lago'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim dos Coqueiros', 'jardim-dos-coqueiros', 'sp-catanduva-jardim-dos-coqueiros', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.00406 -21.17422,-49.00976 -21.17235,-49.00931 -21.16963,-49.00986 -21.16843,-49.008 -21.16467,-49.00159 -21.159,-48.99907 -21.16148,-48.99144 -21.16932,-48.99295 -21.17116,-48.9958 -21.17731,-49.00406 -21.17422)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-dos-coqueiros'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim dos Coqueiros II', 'jardim-dos-coqueiros-ii', 'sp-catanduva-jardim-dos-coqueiros-ii', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.00406 -21.17422,-48.9958 -21.17731,-48.99995 -21.18508,-48.99512 -21.18612,-49.0022 -21.19605,-49.00314 -21.19544,-49.00565 -21.1949,-49.0064 -21.19405,-49.00712 -21.19383,-49.00955 -21.19392,-49.01038 -21.19155,-49.01022 -21.18937,-49.01087 -21.18843,-49.01245 -21.18756,-49.00976 -21.17235,-49.00406 -21.17422)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-dos-coqueiros-ii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Catanduva', 'catanduva', 'Jardim Eldorado', 'jardim-eldorado', 'sp-catanduva-jardim-eldorado', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'catanduva', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.94575 -21.14505,-48.94246 -21.14894,-48.9445 -21.15064,-48.94584 -21.15151,-48.94839 -21.14793,-48.94864 -21.14807,-48.94924 -21.14727,-48.94754 -21.14712,-48.94575 -21.14505)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'catanduva' AND n.slug = 'jardim-eldorado'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;
COMMIT;
