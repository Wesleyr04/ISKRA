-- =============================================================================
-- ISKRA v4.4 — Bairros IBGE CD2022 (SP) · Lote 07
-- Pré-requisito: migration 202612200004_iskra_v4_territory_boundaries_uniqueness.sql
-- Idempotente (ON CONFLICT) · PostGIS qualificado em `extensions` · EPSG:4326
-- =============================================================================

BEGIN;
INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Tupi', 'tupi', 'sp-praia-grande-tupi', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4539 -24.02238,-46.4654 -24.02642,-46.47499 -24.01951,-46.47047 -24.01808,-46.45466 -24.01379,-46.45333 -24.0162,-46.4538 -24.01638,-46.45113 -24.02137,-46.4539 -24.02238)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'tupi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Tupiry', 'tupiry', 'sp-praia-grande-tupiry', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46202 -24.01225,-46.46162 -24.01247,-46.46041 -24.01518,-46.47267 -24.01878,-46.47431 -24.01756,-46.47574 -24.01063,-46.47671 -24.00986,-46.47762 -24.00928,-46.47873 -24.00758,-46.47719 -24.00532,-46.47434 -24.00591,-46.47055 -24.00804,-46.46815 -24.00684,-46.46636 -24.00673,-46.46527 -24.0076,-46.46518 -24.00975,-46.46382 -24.01048,-46.46202 -24.01225)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'tupiry'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Vila Sônia', 'vila-sonia', 'sp-praia-grande-vila-sonia', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4367 -24.00418,-46.45074 -24.00782,-46.45128 -24.00119,-46.45391 -24.0009,-46.45687 -23.99862,-46.458 -23.99646,-46.45904 -23.99599,-46.45984 -23.99622,-46.46218 -23.99802,-46.46329 -23.99954,-46.46417 -23.99943,-46.46435 -23.99888,-46.46371 -23.99854,-46.4633 -23.99742,-46.4645 -23.99533,-46.46461 -23.99388,-46.46131 -23.99229,-46.45915 -23.99151,-46.4546 -23.99066,-46.45331 -23.98984,-46.45097 -23.98724,-46.44871 -23.98552,-46.44603 -23.98202,-46.44446 -23.98228,-46.44145 -23.98468,-46.4398 -23.98504,-46.43585 -23.98485,-46.43462 -23.98439,-46.43359 -23.98315,-46.43325 -23.98142,-46.43362 -23.97891,-46.43316 -23.97789,-46.43164 -23.97754,-46.42906 -23.97837,-46.42594 -23.97859,-46.4264 -23.98071,-46.42862 -23.98163,-46.43013 -23.98401,-46.43034 -23.98495,-46.42912 -23.98884,-46.43022 -23.99089,-46.43281 -23.9923,-46.43331 -23.99504,-46.43302 -23.99557,-46.43328 -23.99774,-46.43285 -24,-46.4341 -24.00132,-46.43413 -24.00297,-46.43556 -24.00318,-46.4367 -24.00418)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'vila-sonia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Praia Grande', 'praia-grande', 'Xixová', 'xixova', 'sp-praia-grande-xixova', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'praia-grande', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41073 -23.99764,-46.39882 -23.98791,-46.39777 -23.98917,-46.3964 -23.99359,-46.39284 -23.99534,-46.39209 -23.99863,-46.39144 -23.99923,-46.39177 -24,-46.39127 -24.00073,-46.39153 -24.00179,-46.39048 -24.00243,-46.39018 -24.00352,-46.38901 -24.00439,-46.3892 -24.00476,-46.39363 -24.00427,-46.39622 -24.00548,-46.39698 -24.00541,-46.40007 -24.00182,-46.4027 -24.00186,-46.40727 -24.00091,-46.40807 -23.9999,-46.40958 -23.99925,-46.41123 -23.99963,-46.41241 -24.00042,-46.41202 -23.99874,-46.41073 -23.99764)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'praia-grande' AND n.slug = 'xixova'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Ribeirão Pires (3543303) — 26 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'ribeirao-pires', 'Ribeirão Pires', '/maps/sp-ribeirao-pires.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Aliança', 'alianca', 'sp-ribeirao-pires-alianca', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43822 -23.69711,-46.44003 -23.69597,-46.4427 -23.69568,-46.44307 -23.69374,-46.44104 -23.69124,-46.43688 -23.6882,-46.4353 -23.68519,-46.43444 -23.68496,-46.43209 -23.68539,-46.43068 -23.68488,-46.43037 -23.68417,-46.43072 -23.68229,-46.42994 -23.68,-46.42818 -23.67948,-46.42712 -23.67768,-46.426 -23.67764,-46.42394 -23.67913,-46.42221 -23.67843,-46.4205 -23.67988,-46.41936 -23.68145,-46.41797 -23.68147,-46.41824 -23.68316,-46.41792 -23.68469,-46.41928 -23.6868,-46.42016 -23.6872,-46.42078 -23.69074,-46.41987 -23.69299,-46.42017 -23.69479,-46.42185 -23.69696,-46.42419 -23.69839,-46.42601 -23.70074,-46.42567 -23.70296,-46.42636 -23.7045,-46.42587 -23.70533,-46.42483 -23.70564,-46.42491 -23.70589,-46.43299 -23.70366,-46.43436 -23.70251,-46.43596 -23.69958,-46.43822 -23.69711)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'alianca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Barro Branco', 'barro-branco', 'sp-ribeirao-pires-barro-branco', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.38606 -23.70627,-46.38764 -23.70649,-46.38884 -23.70599,-46.39343 -23.70159,-46.39295 -23.70046,-46.39155 -23.69972,-46.39058 -23.70056,-46.38559 -23.70055,-46.3836 -23.70156,-46.38154 -23.70208,-46.37985 -23.70298,-46.37791 -23.70133,-46.3771 -23.70138,-46.37671 -23.70302,-46.37554 -23.70464,-46.37185 -23.7064,-46.37328 -23.70693,-46.37418 -23.70774,-46.37521 -23.71092,-46.3768 -23.71193,-46.3784 -23.71104,-46.38102 -23.70826,-46.38455 -23.70823,-46.38606 -23.70627)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'barro-branco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Bocaina', 'bocaina', 'sp-ribeirao-pires-bocaina', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43546 -23.70846,-46.43858 -23.70544,-46.43489 -23.7017,-46.43362 -23.70322,-46.43208 -23.70409,-46.42263 -23.70643,-46.42101 -23.70734,-46.41949 -23.70878,-46.4223 -23.71101,-46.42203 -23.71,-46.42357 -23.71099,-46.42581 -23.71007,-46.42717 -23.71127,-46.42742 -23.7134,-46.42834 -23.71364,-46.42864 -23.71432,-46.42969 -23.715,-46.42967 -23.71439,-46.43086 -23.71418,-46.43194 -23.71579,-46.43249 -23.71357,-46.43321 -23.71302,-46.43423 -23.71508,-46.43548 -23.71629,-46.43603 -23.71624,-46.4384 -23.71298,-46.43533 -23.7104,-46.43659 -23.70962,-46.43546 -23.70846)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'bocaina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Casa Vermelha', 'casa-vermelha', 'sp-ribeirao-pires-casa-vermelha', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33306 -23.69433,-46.33174 -23.69655,-46.33154 -23.6984,-46.33218 -23.70145,-46.33225 -23.70391,-46.33098 -23.70584,-46.33078 -23.70953,-46.33174 -23.70922,-46.33333 -23.70524,-46.33413 -23.70448,-46.33448 -23.70457,-46.33656 -23.70747,-46.33622 -23.71055,-46.33567 -23.71175,-46.33598 -23.71259,-46.33982 -23.71379,-46.34003 -23.71413,-46.33964 -23.71567,-46.34003 -23.716,-46.34227 -23.71514,-46.34285 -23.71551,-46.34291 -23.71653,-46.34353 -23.71684,-46.34572 -23.71597,-46.34448 -23.71192,-46.3439 -23.7119,-46.34392 -23.71156,-46.34595 -23.71202,-46.34732 -23.71141,-46.34796 -23.7093,-46.34787 -23.70778,-46.34828 -23.70628,-46.34935 -23.70523,-46.3508 -23.70253,-46.35185 -23.69836,-46.35271 -23.69689,-46.35338 -23.69276,-46.34534 -23.69102,-46.34513 -23.69011,-46.33672 -23.68921,-46.33564 -23.6918,-46.3335 -23.69351,-46.33306 -23.69433)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'casa-vermelha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Centro', 'centro', 'sp-ribeirao-pires-centro', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4152 -23.7133,-46.42175 -23.70685,-46.42011 -23.70493,-46.41909 -23.7042,-46.41502 -23.70482,-46.41516 -23.70529,-46.41202 -23.70637,-46.41204 -23.706,-46.41132 -23.70597,-46.4114 -23.70482,-46.41026 -23.70413,-46.41023 -23.70362,-46.40864 -23.70363,-46.40859 -23.70508,-46.407 -23.70565,-46.40734 -23.70674,-46.40798 -23.70668,-46.40821 -23.70812,-46.40595 -23.70962,-46.40528 -23.70948,-46.40407 -23.70834,-46.40364 -23.70865,-46.40546 -23.71015,-46.40754 -23.70947,-46.41045 -23.71028,-46.41113 -23.71077,-46.41201 -23.71242,-46.41433 -23.71414,-46.4152 -23.7133)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Centro Alto', 'centro-alto', 'sp-ribeirao-pires-centro-alto', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41515 -23.7225,-46.41644 -23.72201,-46.41605 -23.72124,-46.41787 -23.71923,-46.41769 -23.71813,-46.41899 -23.71654,-46.41968 -23.71474,-46.41934 -23.71446,-46.4223 -23.71101,-46.41949 -23.70878,-46.41039 -23.71798,-46.40536 -23.72119,-46.4083 -23.72437,-46.41019 -23.72613,-46.41217 -23.72704,-46.41218 -23.72538,-46.41329 -23.72561,-46.41341 -23.72431,-46.41451 -23.72394,-46.41515 -23.7225)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'centro-alto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Centro Ouro Fino Paulista', 'centro-ouro-fino-paulista', 'sp-ribeirao-pires-centro-ouro-fino-paulista', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34792 -23.67021,-46.34432 -23.67378,-46.34317 -23.67413,-46.33868 -23.67757,-46.33973 -23.67829,-46.33932 -23.67874,-46.34383 -23.68151,-46.34469 -23.68116,-46.35067 -23.68408,-46.35251 -23.68461,-46.35588 -23.68721,-46.35674 -23.68667,-46.35776 -23.68473,-46.35968 -23.68384,-46.35971 -23.68126,-46.36004 -23.68128,-46.35243 -23.67459,-46.34902 -23.6691,-46.34825 -23.66949,-46.34792 -23.67021)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'centro-ouro-fino-paulista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Colônia', 'colonia', 'sp-ribeirao-pires-colonia', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39735 -23.70032,-46.39906 -23.70349,-46.39911 -23.70544,-46.40407 -23.70834,-46.40528 -23.70948,-46.40616 -23.70957,-46.40822 -23.70821,-46.40798 -23.70668,-46.40734 -23.70674,-46.407 -23.70565,-46.40859 -23.70508,-46.40864 -23.70363,-46.41023 -23.70362,-46.41026 -23.70413,-46.4114 -23.70482,-46.41132 -23.70597,-46.41204 -23.706,-46.41202 -23.70637,-46.41516 -23.70529,-46.41503 -23.70421,-46.41584 -23.70298,-46.41481 -23.70003,-46.41601 -23.69858,-46.41539 -23.6976,-46.41417 -23.69735,-46.41435 -23.69671,-46.41343 -23.6957,-46.41222 -23.69574,-46.41145 -23.69562,-46.41125 -23.69647,-46.40973 -23.69686,-46.40966 -23.69645,-46.40736 -23.69609,-46.4057 -23.69463,-46.40309 -23.69316,-46.39863 -23.69354,-46.39644 -23.69425,-46.3972 -23.69701,-46.397 -23.69833,-46.39735 -23.70032)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'colonia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Guapituba', 'guapituba', 'sp-ribeirao-pires-guapituba', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45379 -23.70738,-46.45375 -23.70766,-46.45459 -23.70772,-46.45554 -23.70673,-46.45809 -23.70718,-46.4589 -23.70674,-46.45648 -23.70548,-46.45597 -23.70485,-46.45179 -23.7039,-46.44984 -23.70275,-46.44955 -23.70128,-46.44884 -23.7005,-46.44745 -23.69943,-46.44587 -23.699,-46.44489 -23.69751,-46.4431 -23.69676,-46.4427 -23.69568,-46.44003 -23.69597,-46.43822 -23.69711,-46.43638 -23.699,-46.43489 -23.7017,-46.43858 -23.70544,-46.43546 -23.70846,-46.43659 -23.70962,-46.43533 -23.7104,-46.4384 -23.71298,-46.43603 -23.71624,-46.43666 -23.71635,-46.43764 -23.71736,-46.43814 -23.71716,-46.43885 -23.71815,-46.43919 -23.71954,-46.43903 -23.72094,-46.43953 -23.72125,-46.44117 -23.72086,-46.44257 -23.71889,-46.44211 -23.71715,-46.44278 -23.71671,-46.4428 -23.71609,-46.4436 -23.7152,-46.44232 -23.71028,-46.44284 -23.70886,-46.44466 -23.70825,-46.44713 -23.70548,-46.4507 -23.70606,-46.45379 -23.70738)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'guapituba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Itrapoã', 'itrapoa', 'sp-ribeirao-pires-itrapoa', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37298 -23.6666,-46.36856 -23.6665,-46.36766 -23.66282,-46.36547 -23.66063,-46.36318 -23.65915,-46.36166 -23.65865,-46.35969 -23.65894,-46.35821 -23.6599,-46.3583 -23.6605,-46.35662 -23.66201,-46.35644 -23.66337,-46.35005 -23.66681,-46.3489 -23.66843,-46.34895 -23.66912,-46.35243 -23.67459,-46.36004 -23.68128,-46.36347 -23.68169,-46.36752 -23.68278,-46.37173 -23.68407,-46.37557 -23.69128,-46.37613 -23.69048,-46.38047 -23.68894,-46.38119 -23.68705,-46.38176 -23.68696,-46.38163 -23.68529,-46.3808 -23.68405,-46.38077 -23.68145,-46.37897 -23.68046,-46.37887 -23.67793,-46.37842 -23.67674,-46.37793 -23.67671,-46.3765 -23.67774,-46.375 -23.67754,-46.37439 -23.67683,-46.37356 -23.67415,-46.37195 -23.67334,-46.37262 -23.67128,-46.37175 -23.66942,-46.37349 -23.66797,-46.37298 -23.6666)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'itrapoa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Km 4', 'km-4', 'sp-ribeirao-pires-km-4', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34367 -23.68999,-46.34513 -23.69011,-46.34534 -23.69102,-46.35338 -23.69276,-46.35261 -23.69121,-46.35329 -23.68652,-46.35249 -23.68548,-46.35255 -23.68462,-46.34994 -23.68363,-46.34469 -23.68116,-46.34383 -23.68151,-46.33932 -23.67874,-46.33973 -23.67829,-46.33868 -23.67757,-46.33672 -23.68174,-46.33742 -23.6829,-46.33713 -23.68405,-46.33732 -23.68529,-46.3369 -23.68633,-46.33734 -23.68772,-46.33672 -23.68921,-46.34367 -23.68999)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'km-4'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Pastoril', 'pastoril', 'sp-ribeirao-pires-pastoril', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41133 -23.71142,-46.41094 -23.71058,-46.40896 -23.70977,-46.40754 -23.70947,-46.40546 -23.71015,-46.40423 -23.70924,-46.40229 -23.71193,-46.40113 -23.7126,-46.40253 -23.71337,-46.40319 -23.71419,-46.40389 -23.71626,-46.40286 -23.71691,-46.4019 -23.71763,-46.40294 -23.71829,-46.40536 -23.72119,-46.41039 -23.71798,-46.41433 -23.71414,-46.41201 -23.71242,-46.41133 -23.71142)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'pastoril'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Pilar Velho', 'pilar-velho', 'sp-ribeirao-pires-pilar-velho', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.38015 -23.67101,-46.37851 -23.67391,-46.37914 -23.67536,-46.37842 -23.67674,-46.37887 -23.67793,-46.37897 -23.68046,-46.38077 -23.68145,-46.3808 -23.68405,-46.38174 -23.68578,-46.38179 -23.68685,-46.38119 -23.68705,-46.38093 -23.68827,-46.38147 -23.68835,-46.38257 -23.68698,-46.38552 -23.6873,-46.38868 -23.68584,-46.39054 -23.68692,-46.39185 -23.68721,-46.39278 -23.6888,-46.39301 -23.69066,-46.39575 -23.69209,-46.39644 -23.69425,-46.40002 -23.69323,-46.40287 -23.69312,-46.40648 -23.69525,-46.40754 -23.69616,-46.40966 -23.69645,-46.41031 -23.6957,-46.40949 -23.69432,-46.40969 -23.69373,-46.41334 -23.69287,-46.41323 -23.69038,-46.41405 -23.68873,-46.41283 -23.68676,-46.41261 -23.68466,-46.41192 -23.68423,-46.4118 -23.68171,-46.40997 -23.68026,-46.40682 -23.67921,-46.4048 -23.67555,-46.40317 -23.67613,-46.40141 -23.67473,-46.39815 -23.67344,-46.39641 -23.67093,-46.39369 -23.67209,-46.39192 -23.6692,-46.3883 -23.66889,-46.388 -23.66664,-46.38599 -23.66554,-46.38555 -23.66488,-46.38429 -23.66443,-46.38386 -23.66543,-46.38064 -23.66856,-46.38015 -23.67101)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'pilar-velho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Ponte Seca', 'ponte-seca', 'sp-ribeirao-pires-ponte-seca', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42733 -23.7337,-46.42828 -23.73359,-46.42851 -23.73406,-46.42875 -23.7349,-46.42837 -23.73636,-46.42865 -23.73718,-46.43015 -23.73704,-46.43079 -23.73761,-46.43104 -23.73865,-46.43316 -23.73708,-46.43412 -23.73699,-46.43486 -23.73644,-46.43374 -23.73566,-46.43378 -23.73652,-46.43351 -23.73636,-46.43241 -23.73738,-46.43171 -23.73746,-46.43126 -23.73742,-46.43065 -23.73653,-46.42922 -23.73629,-46.42923 -23.73469,-46.42863 -23.73349,-46.42751 -23.73285,-46.42719 -23.73298,-46.42733 -23.7337)),((-46.41056 -23.72637,-46.40241 -23.71796,-46.401 -23.71956,-46.39981 -23.72027,-46.39843 -23.72353,-46.39894 -23.72642,-46.40063 -23.72746,-46.40035 -23.7283,-46.40097 -23.73018,-46.40269 -23.73045,-46.40281 -23.73009,-46.40521 -23.72981,-46.4072 -23.73046,-46.40813 -23.73164,-46.41002 -23.73188,-46.41223 -23.73377,-46.41181 -23.73547,-46.41271 -23.73619,-46.41518 -23.73488,-46.41637 -23.73508,-46.41649 -23.73634,-46.4148 -23.74009,-46.41486 -23.74118,-46.41583 -23.74081,-46.41713 -23.73918,-46.41976 -23.73893,-46.42007 -23.73828,-46.4196 -23.73672,-46.42089 -23.73503,-46.42221 -23.73523,-46.42339 -23.73482,-46.42436 -23.73504,-46.42546 -23.7343,-46.42607 -23.73477,-46.42673 -23.73461,-46.42706 -23.73367,-46.42625 -23.73313,-46.4253 -23.73131,-46.42617 -23.73071,-46.4278 -23.73084,-46.42943 -23.73198,-46.42968 -23.73271,-46.43088 -23.73376,-46.43086 -23.735,-46.4334 -23.73543,-46.42861 -23.73031,-46.42599 -23.72885,-46.42046 -23.72781,-46.41284 -23.7272,-46.41056 -23.72637)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'ponte-seca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Pouso Alegre', 'pouso-alegre', 'sp-ribeirao-pires-pouso-alegre', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36004 -23.68128,-46.35971 -23.68126,-46.35968 -23.68384,-46.35776 -23.68473,-46.35674 -23.68667,-46.35588 -23.68721,-46.35255 -23.68462,-46.35249 -23.68548,-46.35331 -23.68672,-46.35261 -23.69121,-46.35346 -23.69318,-46.35271 -23.69689,-46.35217 -23.69788,-46.3551 -23.69871,-46.35514 -23.69963,-46.35574 -23.7001,-46.3557 -23.70064,-46.35423 -23.70186,-46.35451 -23.70443,-46.35633 -23.70414,-46.35793 -23.70339,-46.35916 -23.70396,-46.3603 -23.70337,-46.36218 -23.70407,-46.3661 -23.70192,-46.36796 -23.70169,-46.36804 -23.70485,-46.36946 -23.70954,-46.37101 -23.7091,-46.3729 -23.71,-46.37492 -23.70989,-46.37418 -23.70774,-46.37328 -23.70693,-46.37205 -23.70665,-46.37187 -23.70624,-46.37489 -23.7051,-46.37604 -23.70416,-46.37671 -23.70302,-46.37702 -23.70089,-46.37789 -23.70017,-46.37725 -23.69838,-46.37508 -23.69744,-46.37518 -23.69688,-46.37621 -23.69637,-46.37539 -23.69307,-46.37557 -23.69128,-46.37173 -23.68407,-46.36429 -23.68186,-46.36004 -23.68128)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'pouso-alegre'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Quarta Divisão', 'quarta-divisao', 'sp-ribeirao-pires-quarta-divisao', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36534 -23.66055,-46.36786 -23.66311,-46.36856 -23.6665,-46.37271 -23.66646,-46.37337 -23.66721,-46.37343 -23.66807,-46.37175 -23.66942,-46.37262 -23.67128,-46.3719 -23.67318,-46.3737 -23.67435,-46.37439 -23.67683,-46.375 -23.67754,-46.37665 -23.67768,-46.37793 -23.67671,-46.37842 -23.67674,-46.37901 -23.67585,-46.37914 -23.67536,-46.37842 -23.67426,-46.38014 -23.67104,-46.38064 -23.66856,-46.38386 -23.66543,-46.38424 -23.66486,-46.38418 -23.66409,-46.3817 -23.66226,-46.37985 -23.66273,-46.37957 -23.66333,-46.3784 -23.66248,-46.37644 -23.65945,-46.37277 -23.6559,-46.3713 -23.65353,-46.36785 -23.65087,-46.36224 -23.6549,-46.36166 -23.65672,-46.35796 -23.65946,-46.35821 -23.6599,-46.35969 -23.65894,-46.36191 -23.65867,-46.36534 -23.66055)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'quarta-divisao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Represa', 'represa', 'sp-ribeirao-pires-represa', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42536 -23.76091,-46.42837 -23.76202,-46.42742 -23.76443,-46.428 -23.76557,-46.43031 -23.76534,-46.43133 -23.76635,-46.43247 -23.76647,-46.43305 -23.76725,-46.43701 -23.76777,-46.43868 -23.76723,-46.4397 -23.76613,-46.44036 -23.76605,-46.44163 -23.76742,-46.44215 -23.76923,-46.44443 -23.76875,-46.4445 -23.77001,-46.44486 -23.7703,-46.44799 -23.76954,-46.45058 -23.7709,-46.45186 -23.76941,-46.45395 -23.76857,-46.45512 -23.76755,-46.45712 -23.7676,-46.45706 -23.76514,-46.45797 -23.76398,-46.45789 -23.76355,-46.45307 -23.75968,-46.4529 -23.75905,-46.45334 -23.75782,-46.45417 -23.75696,-46.45731 -23.7562,-46.45791 -23.75567,-46.45796 -23.75477,-46.45692 -23.75293,-46.45694 -23.75192,-46.45783 -23.75066,-46.46111 -23.7484,-46.46029 -23.74752,-46.45837 -23.74764,-46.45607 -23.74671,-46.45518 -23.74678,-46.45318 -23.74747,-46.45274 -23.74793,-46.45266 -23.74884,-46.45163 -23.74965,-46.45045 -23.74899,-46.45037 -23.75032,-46.44975 -23.7506,-46.44875 -23.7484,-46.4471 -23.74734,-46.44746 -23.7465,-46.4481 -23.7462,-46.45026 -23.74633,-46.45206 -23.74563,-46.45358 -23.74379,-46.45507 -23.74427,-46.45676 -23.74348,-46.4578 -23.74511,-46.45898 -23.74577,-46.45961 -23.74522,-46.46019 -23.74343,-46.45856 -23.74124,-46.45741 -23.74036,-46.4564 -23.74018,-46.45489 -23.74081,-46.45344 -23.74046,-46.45314 -23.74145,-46.45145 -23.74205,-46.4492 -23.73977,-46.44826 -23.73855,-46.44664 -23.73779,-46.44466 -23.7378,-46.44433 -23.73698,-46.44311 -23.73632,-46.44279 -23.73477,-46.44303 -23.73078,-46.44261 -23.72953,-46.44217 -23.72935,-46.43966 -23.73021,-46.43694 -23.73312,-46.4358 -23.7333,-46.43495 -23.73552,-46.43374 -23.73566,-46.43486 -23.73644,-46.43469 -23.73667,-46.43316 -23.73708,-46.43137 -23.73858,-46.43104 -23.73865,-46.43079 -23.73761,-46.43015 -23.73704,-46.42865 -23.73718,-46.42837 -23.73636,-46.42875 -23.7349,-46.42828 -23.73359,-46.42791 -23.73351,-46.42733 -23.7337,-46.42743 -23.73489,-46.42521 -23.73615,-46.42527 -23.73701,-46.42494 -23.7362,-46.42532 -23.73573,-46.42503 -23.73555,-46.4238 -23.73667,-46.42206 -23.73722,-46.42169 -23.73763,-46.42191 -23.73983,-46.42077 -23.74134,-46.42009 -23.74163,-46.41896 -23.74137,-46.4179 -23.74243,-46.41829 -23.74342,-46.41771 -23.74384,-46.41671 -23.7435,-46.41773 -23.7461,-46.41876 -23.74721,-46.41975 -23.74998,-46.42083 -23.75089,-46.41943 -23.75316,-46.41816 -23.75782,-46.41867 -23.75942,-46.42017 -23.76067,-46.42193 -23.75973,-46.42305 -23.76091,-46.42536 -23.76091)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'represa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Roncon', 'roncon', 'sp-ribeirao-pires-roncon', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39421 -23.7229,-46.39556 -23.72311,-46.39857 -23.72267,-46.39878 -23.72295,-46.39981 -23.72027,-46.401 -23.71956,-46.40223 -23.71794,-46.38606 -23.70627,-46.38455 -23.70823,-46.3858 -23.71247,-46.38404 -23.7144,-46.38247 -23.71696,-46.38305 -23.71915,-46.38403 -23.72037,-46.38389 -23.72189,-46.38423 -23.72273,-46.38617 -23.72432,-46.38816 -23.72325,-46.38923 -23.72357,-46.39029 -23.72458,-46.39149 -23.72478,-46.39164 -23.72435,-46.39226 -23.72434,-46.393 -23.72318,-46.39421 -23.7229)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'roncon'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Santa Luzia', 'santa-luzia', 'sp-ribeirao-pires-santa-luzia', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.38147 -23.68835,-46.38095 -23.68824,-46.38005 -23.68922,-46.37662 -23.69027,-46.37574 -23.69091,-46.37535 -23.69262,-46.37621 -23.69637,-46.37518 -23.69688,-46.37508 -23.69744,-46.37735 -23.69856,-46.37789 -23.70017,-46.37702 -23.70089,-46.3771 -23.70138,-46.37791 -23.70133,-46.37985 -23.70298,-46.38578 -23.70061,-46.39044 -23.70059,-46.39155 -23.69972,-46.39275 -23.70017,-46.39387 -23.70193,-46.39509 -23.70207,-46.39539 -23.70292,-46.39845 -23.70274,-46.39708 -23.69923,-46.3972 -23.69701,-46.39631 -23.69322,-46.39575 -23.69209,-46.39327 -23.69103,-46.39278 -23.6888,-46.39185 -23.68721,-46.39054 -23.68692,-46.38868 -23.68584,-46.38552 -23.6873,-46.38257 -23.68698,-46.38147 -23.68835)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'santa-luzia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Santana', 'santana', 'sp-ribeirao-pires-santana', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.40113 -23.7126,-46.40229 -23.71193,-46.40423 -23.70924,-46.40364 -23.70865,-46.40399 -23.70847,-46.39937 -23.70571,-46.39894 -23.70501,-46.39906 -23.70349,-46.39845 -23.70274,-46.39767 -23.70256,-46.39577 -23.70303,-46.39521 -23.70279,-46.39509 -23.70207,-46.39324 -23.70174,-46.38884 -23.70599,-46.38764 -23.70649,-46.38606 -23.70627,-46.4019 -23.71763,-46.40389 -23.71626,-46.40319 -23.71419,-46.40253 -23.71337,-46.40113 -23.7126)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'santana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'São Caetaninho', 'sao-caetaninho', 'sp-ribeirao-pires-sao-caetaninho', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41799 -23.68503,-46.41824 -23.68294,-46.41797 -23.68147,-46.41655 -23.68209,-46.41532 -23.68367,-46.41261 -23.68466,-46.41283 -23.68676,-46.41405 -23.68873,-46.41323 -23.69038,-46.41334 -23.69287,-46.41058 -23.6933,-46.40948 -23.69408,-46.41031 -23.6957,-46.40966 -23.69645,-46.40973 -23.69686,-46.41125 -23.69647,-46.41145 -23.69562,-46.4132 -23.69558,-46.41435 -23.69671,-46.41442 -23.69758,-46.41539 -23.6976,-46.41601 -23.69858,-46.41481 -23.70003,-46.41584 -23.70298,-46.41503 -23.70421,-46.41502 -23.70482,-46.41909 -23.7042,-46.42037 -23.70512,-46.42175 -23.70685,-46.42491 -23.70589,-46.42483 -23.70564,-46.42608 -23.70509,-46.42638 -23.70427,-46.42567 -23.70296,-46.42581 -23.70033,-46.42419 -23.69839,-46.42185 -23.69696,-46.42017 -23.69479,-46.41987 -23.69299,-46.42078 -23.69074,-46.42016 -23.6872,-46.41928 -23.6868,-46.41799 -23.68503)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'sao-caetaninho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Sertãozinho', 'sertaozinho', 'sp-ribeirao-pires-sertaozinho', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.47016 -23.73551,-46.46929 -23.73444,-46.46914 -23.73277,-46.46875 -23.73218,-46.4696 -23.73016,-46.46943 -23.72861,-46.46979 -23.72711,-46.46888 -23.7261,-46.46901 -23.72537,-46.47027 -23.7234,-46.47387 -23.72066,-46.47619 -23.71649,-46.47414 -23.71613,-46.4693 -23.7163,-46.46838 -23.71416,-46.46873 -23.7126,-46.46582 -23.7103,-46.46207 -23.70966,-46.46133 -23.70698,-46.46093 -23.7066,-46.45983 -23.70606,-46.45937 -23.7067,-46.45809 -23.70718,-46.45554 -23.70673,-46.45434 -23.70775,-46.4507 -23.70606,-46.44713 -23.70548,-46.44466 -23.70825,-46.44284 -23.70886,-46.44232 -23.71028,-46.44302 -23.71322,-46.4436 -23.7152,-46.44419 -23.71486,-46.44453 -23.71537,-46.44366 -23.71675,-46.44412 -23.71885,-46.44387 -23.72108,-46.44422 -23.72215,-46.4435 -23.72502,-46.44413 -23.72623,-46.44468 -23.72628,-46.44644 -23.72375,-46.44648 -23.72474,-46.44694 -23.72541,-46.44762 -23.72527,-46.44751 -23.72648,-46.44956 -23.72897,-46.44914 -23.73057,-46.44956 -23.7314,-46.45112 -23.73172,-46.45169 -23.73148,-46.45189 -23.73083,-46.45116 -23.72855,-46.45007 -23.72686,-46.45168 -23.72792,-46.45288 -23.72686,-46.45349 -23.72688,-46.45207 -23.72921,-46.45285 -23.73058,-46.45416 -23.73058,-46.4551 -23.72998,-46.45627 -23.73011,-46.45459 -23.73102,-46.45431 -23.73173,-46.45336 -23.73225,-46.4532 -23.73404,-46.45579 -23.73433,-46.45652 -23.73332,-46.45837 -23.73344,-46.45894 -23.73244,-46.46003 -23.73326,-46.4617 -23.73248,-46.46185 -23.73077,-46.46246 -23.73086,-46.46298 -23.73025,-46.46361 -23.73023,-46.46374 -23.7307,-46.46314 -23.73177,-46.46326 -23.73314,-46.46413 -23.73415,-46.4656 -23.7349,-46.46417 -23.73483,-46.46416 -23.73666,-46.46451 -23.73641,-46.46655 -23.73916,-46.46845 -23.73914,-46.46681 -23.73999,-46.46682 -23.74137,-46.46738 -23.7414,-46.46871 -23.74019,-46.4715 -23.73905,-46.47139 -23.73797,-46.46987 -23.73664,-46.47016 -23.73551)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'sertaozinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Soma', 'soma', 'sp-ribeirao-pires-soma', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.3585 -23.71354,-46.35928 -23.71336,-46.36062 -23.71391,-46.36176 -23.71383,-46.36206 -23.71107,-46.36459 -23.70805,-46.36629 -23.70831,-46.36786 -23.71021,-46.36946 -23.70954,-46.36804 -23.70485,-46.36796 -23.70169,-46.3661 -23.70192,-46.36218 -23.70407,-46.3603 -23.70337,-46.35916 -23.70396,-46.35793 -23.70339,-46.35485 -23.70458,-46.35451 -23.70443,-46.35411 -23.70233,-46.3557 -23.70064,-46.35574 -23.7001,-46.35514 -23.69963,-46.3551 -23.69871,-46.35217 -23.69788,-46.35114 -23.7013,-46.34935 -23.70523,-46.34828 -23.70628,-46.34754 -23.71127,-46.34595 -23.71202,-46.34392 -23.71156,-46.3439 -23.7119,-46.34448 -23.71192,-46.34572 -23.71597,-46.34765 -23.71539,-46.34922 -23.71611,-46.35007 -23.71708,-46.35353 -23.71661,-46.35418 -23.7173,-46.35501 -23.71748,-46.3568 -23.71639,-46.3585 -23.71354)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'soma'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Suíssa', 'suissa', 'sp-ribeirao-pires-suissa', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42464 -23.71264,-46.4223 -23.71101,-46.42143 -23.71194,-46.41934 -23.71446,-46.41968 -23.71474,-46.41899 -23.71654,-46.41769 -23.71813,-46.41787 -23.71923,-46.41605 -23.72124,-46.41644 -23.72201,-46.41515 -23.7225,-46.41451 -23.72394,-46.41352 -23.72413,-46.41329 -23.72561,-46.41218 -23.72538,-46.41217 -23.72704,-46.42046 -23.72781,-46.42599 -23.72885,-46.42861 -23.73031,-46.4334 -23.73543,-46.43322 -23.73495,-46.43266 -23.73344,-46.43285 -23.73229,-46.43327 -23.73091,-46.4346 -23.72973,-46.43242 -23.72864,-46.43244 -23.7283,-46.43276 -23.72798,-46.43347 -23.72835,-46.43422 -23.7277,-46.43545 -23.72785,-46.43702 -23.72668,-46.43603 -23.72525,-46.43649 -23.72364,-46.43627 -23.72183,-46.43555 -23.72071,-46.43569 -23.71982,-46.43392 -23.7178,-46.4323 -23.71683,-46.43208 -23.71599,-46.42744 -23.71424,-46.42464 -23.71264)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'suissa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Tanque Caio', 'tanque-caio', 'sp-ribeirao-pires-tanque-caio', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36224 -23.6549,-46.36785 -23.65087,-46.36561 -23.64922,-46.36336 -23.64817,-46.35344 -23.6472,-46.3533 -23.64872,-46.35502 -23.64942,-46.35538 -23.64999,-46.35485 -23.6514,-46.35684 -23.65502,-46.35716 -23.6562,-46.35707 -23.65861,-46.35797 -23.65949,-46.36166 -23.65672,-46.36224 -23.6549)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'tanque-caio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Pires', 'ribeirao-pires', 'Tecelão', 'tecelao', 'sp-ribeirao-pires-tecelao', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-pires', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36149 -23.64795,-46.36479 -23.64873,-46.37083 -23.65303,-46.37277 -23.6559,-46.37644 -23.65945,-46.37824 -23.66234,-46.37957 -23.66333,-46.37985 -23.66273,-46.3817 -23.66226,-46.38429 -23.66443,-46.38555 -23.66488,-46.38599 -23.66554,-46.388 -23.66664,-46.3883 -23.66889,-46.39192 -23.6692,-46.39295 -23.66857,-46.39281 -23.66632,-46.39392 -23.66527,-46.39545 -23.66272,-46.39541 -23.66188,-46.39607 -23.66027,-46.39727 -23.65877,-46.39733 -23.6562,-46.39849 -23.65515,-46.39902 -23.65352,-46.39841 -23.65073,-46.39868 -23.64965,-46.39946 -23.64907,-46.39913 -23.64838,-46.39956 -23.64793,-46.39958 -23.64619,-46.40001 -23.64582,-46.40004 -23.64475,-46.39951 -23.64413,-46.39949 -23.64343,-46.39601 -23.63832,-46.39436 -23.63707,-46.39455 -23.63471,-46.3937 -23.63304,-46.39415 -23.63242,-46.39404 -23.63062,-46.39223 -23.62932,-46.39263 -23.62818,-46.39202 -23.62758,-46.39205 -23.6265,-46.39092 -23.62552,-46.38997 -23.62546,-46.38826 -23.62289,-46.38787 -23.62141,-46.38597 -23.62019,-46.38455 -23.61817,-46.38342 -23.61766,-46.38284 -23.62239,-46.37993 -23.6279,-46.37868 -23.63173,-46.37873 -23.63384,-46.37829 -23.63608,-46.37594 -23.63935,-46.37539 -23.6412,-46.37304 -23.64368,-46.37136 -23.64423,-46.36719 -23.64359,-46.36557 -23.64235,-46.36217 -23.64166,-46.36082 -23.64016,-46.35867 -23.63971,-46.35706 -23.6385,-46.35564 -23.63936,-46.35454 -23.64068,-46.35355 -23.64303,-46.3536 -23.64364,-46.35451 -23.64475,-46.35451 -23.64557,-46.35344 -23.6472,-46.36149 -23.64795)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-pires' AND n.slug = 'tecelao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Ribeirão Preto (3543402) — 55 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'ribeirao-preto', 'Ribeirão Preto', '/maps/sp-ribeirao-preto.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Setor Central - C', 'setor-central-c', 'sp-ribeirao-preto-setor-central-c', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.80874 -21.18696,-47.81649 -21.18136,-47.81667 -21.18081,-47.81727 -21.18171,-47.81679 -21.1829,-47.81761 -21.18317,-47.81768 -21.18419,-47.81859 -21.18405,-47.8191 -21.18502,-47.82048 -21.18448,-47.81983 -21.18354,-47.81983 -21.1811,-47.81925 -21.1799,-47.81746 -21.17875,-47.81498 -21.17615,-47.81108 -21.16922,-47.8043 -21.1744,-47.8015 -21.17759,-47.80049 -21.18024,-47.80714 -21.1881,-47.80874 -21.18696)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'setor-central-c'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 1 (L-1)', 'subsetor-leste-1-l-1', 'sp-ribeirao-preto-subsetor-leste-1-l-1', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.80111 -21.19236,-47.80714 -21.1881,-47.80081 -21.18062,-47.80049 -21.18024,-47.79922 -21.18524,-47.7978 -21.18869,-47.79763 -21.19038,-47.79821 -21.19426,-47.80111 -21.19236)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-1-l-1'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 10 (L-10)', 'subsetor-leste-10-l-10', 'sp-ribeirao-preto-subsetor-leste-10-l-10', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.72365 -21.16303,-47.7133 -21.18053,-47.72963 -21.17996,-47.73084 -21.18154,-47.73573 -21.1828,-47.7384 -21.18514,-47.74521 -21.18749,-47.7485 -21.18986,-47.75117 -21.19057,-47.75115 -21.19088,-47.75287 -21.19156,-47.75445 -21.19218,-47.75364 -21.19336,-47.75764 -21.19338,-47.75719 -21.18493,-47.7577 -21.18454,-47.75733 -21.18016,-47.75753 -21.17804,-47.75684 -21.17807,-47.75616 -21.16449,-47.75295 -21.16453,-47.75046 -21.16372,-47.74841 -21.16236,-47.74366 -21.15799,-47.74149 -21.15694,-47.73893 -21.15644,-47.7355 -21.15679,-47.72786 -21.15938,-47.72556 -21.16081,-47.72365 -21.16303)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-10-l-10'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 11 (L-11)', 'subsetor-leste-11-l-11', 'sp-ribeirao-preto-subsetor-leste-11-l-11', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.73014 -21.20682,-47.75623 -21.20613,-47.75655 -21.20533,-47.75822 -21.20447,-47.75764 -21.19338,-47.75364 -21.19336,-47.75445 -21.19218,-47.75115 -21.19088,-47.75117 -21.19057,-47.7485 -21.18986,-47.74521 -21.18749,-47.7384 -21.18514,-47.73573 -21.1828,-47.73084 -21.18154,-47.72963 -21.17996,-47.71357 -21.18072,-47.7133 -21.18053,-47.72005 -21.16915,-47.71541 -21.16677,-47.709 -21.16127,-47.70115 -21.1571,-47.69114 -21.14696,-47.68152 -21.14798,-47.6792 -21.14115,-47.67791 -21.14163,-47.67755 -21.14299,-47.67935 -21.14823,-47.67666 -21.14847,-47.65926 -21.15525,-47.65933 -21.15611,-47.66052 -21.15648,-47.66121 -21.15713,-47.66226 -21.15734,-47.66241 -21.1579,-47.66334 -21.15812,-47.66504 -21.16045,-47.66442 -21.16069,-47.6652 -21.16147,-47.66425 -21.16284,-47.66439 -21.16355,-47.66384 -21.16387,-47.66349 -21.16518,-47.66382 -21.1661,-47.66348 -21.16817,-47.66411 -21.16895,-47.6641 -21.17176,-47.66495 -21.17249,-47.66482 -21.1744,-47.66579 -21.17509,-47.66608 -21.17598,-47.66593 -21.17731,-47.66546 -21.17736,-47.66515 -21.17809,-47.66543 -21.17913,-47.66494 -21.17963,-47.66546 -21.18,-47.66426 -21.18067,-47.66456 -21.1813,-47.66443 -21.18327,-47.66327 -21.18375,-47.66341 -21.18432,-47.66303 -21.18478,-47.66162 -21.18488,-47.66125 -21.18598,-47.6599 -21.18575,-47.65857 -21.1866,-47.65909 -21.187,-47.65861 -21.18737,-47.65859 -21.18853,-47.65971 -21.18923,-47.65934 -21.19041,-47.6599 -21.19125,-47.65953 -21.1925,-47.65989 -21.19303,-47.65926 -21.19353,-47.65961 -21.19482,-47.65913 -21.1958,-47.66014 -21.19618,-47.66084 -21.19717,-47.66533 -21.19997,-47.66686 -21.20551,-47.66687 -21.20758,-47.67369 -21.20817,-47.67845 -21.20816,-47.73014 -21.20682)),((-47.64969 -21.14143,-47.65164 -21.14359,-47.65425 -21.14219,-47.65297 -21.13988,-47.65333 -21.13955,-47.6526 -21.13844,-47.64969 -21.14143)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-11-l-11'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 12 (L-12)', 'subsetor-leste-12-l-12', 'sp-ribeirao-preto-subsetor-leste-12-l-12', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.75883 -21.21661,-47.75842 -21.20818,-47.75684 -21.20752,-47.75623 -21.20613,-47.67845 -21.20816,-47.67369 -21.20817,-47.66687 -21.20758,-47.66741 -21.20852,-47.66803 -21.21164,-47.67033 -21.21307,-47.74511 -21.21191,-47.74497 -21.26743,-47.74933 -21.26952,-47.75087 -21.2698,-47.75296 -21.26945,-47.75591 -21.27076,-47.75604 -21.26748,-47.75434 -21.26033,-47.75423 -21.25776,-47.75939 -21.23389,-47.7595 -21.22953,-47.75883 -21.21661)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-12-l-12'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 13 (L-13)', 'subsetor-leste-13-l-13', 'sp-ribeirao-preto-subsetor-leste-13-l-13', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.76977 -21.21075,-47.76708 -21.20934,-47.76086 -21.20713,-47.76028 -21.20708,-47.75979 -21.20782,-47.75842 -21.20818,-47.75918 -21.22326,-47.75989 -21.22323,-47.76524 -21.22376,-47.76558 -21.22331,-47.76628 -21.22332,-47.76781 -21.22396,-47.76961 -21.22146,-47.77305 -21.21503,-47.77168 -21.21264,-47.76977 -21.21075)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-13-l-13'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 2 (L-2)', 'subsetor-leste-2-l-2', 'sp-ribeirao-preto-subsetor-leste-2-l-2', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.79157 -21.16981,-47.78928 -21.16725,-47.78444 -21.17304,-47.78126 -21.17546,-47.77974 -21.17779,-47.78039 -21.17759,-47.78273 -21.17902,-47.78328 -21.18442,-47.78382 -21.18516,-47.78369 -21.18623,-47.78448 -21.1864,-47.78434 -21.18737,-47.78516 -21.1878,-47.78596 -21.18724,-47.78818 -21.18847,-47.79178 -21.18885,-47.79781 -21.19198,-47.7978 -21.18869,-47.79922 -21.18524,-47.80049 -21.18024,-47.79698 -21.17598,-47.79506 -21.17488,-47.79509 -21.17387,-47.79157 -21.16981)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-2-l-2'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 3 (L-3)', 'subsetor-leste-3-l-3', 'sp-ribeirao-preto-subsetor-leste-3-l-3', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.78086 -21.1905,-47.77703 -21.19322,-47.7766 -21.19396,-47.77754 -21.19489,-47.77917 -21.19781,-47.78071 -21.20084,-47.78106 -21.20233,-47.78182 -21.20266,-47.78158 -21.20357,-47.78596 -21.20622,-47.7903 -21.2073,-47.79137 -21.20641,-47.79613 -21.19999,-47.798 -21.19689,-47.79831 -21.19506,-47.79781 -21.19198,-47.79178 -21.18885,-47.78818 -21.18847,-47.78596 -21.18724,-47.78086 -21.1905)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-3-l-3'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 4 (L-4)', 'subsetor-leste-4-l-4', 'sp-ribeirao-preto-subsetor-leste-4-l-4', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.78416 -21.1565,-47.78105 -21.15256,-47.78111 -21.15203,-47.78025 -21.15156,-47.76359 -21.16302,-47.76093 -21.16394,-47.75616 -21.16449,-47.75645 -21.17058,-47.77095 -21.17309,-47.77116 -21.17267,-47.77976 -21.17775,-47.78018 -21.17704,-47.78134 -21.17538,-47.78444 -21.17304,-47.78911 -21.16774,-47.78914 -21.16624,-47.78999 -21.16446,-47.78984 -21.16374,-47.78416 -21.1565)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-4-l-4'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 5 (L-5)', 'subsetor-leste-5-l-5', 'sp-ribeirao-preto-subsetor-leste-5-l-5', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.77536 -21.18315,-47.7737 -21.18454,-47.77209 -21.18498,-47.77424 -21.19007,-47.77469 -21.18999,-47.77703 -21.19231,-47.77641 -21.19296,-47.77682 -21.19346,-47.78491 -21.18781,-47.78422 -21.18708,-47.78448 -21.1864,-47.78369 -21.18623,-47.78364 -21.18504,-47.78328 -21.18442,-47.78273 -21.17902,-47.78039 -21.17759,-47.77974 -21.17779,-47.77783 -21.18059,-47.77536 -21.18315)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-5-l-5'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 6 (L-6)', 'subsetor-leste-6-l-6', 'sp-ribeirao-preto-subsetor-leste-6-l-6', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.77476 -21.21201,-47.77595 -21.21133,-47.78851 -21.20904,-47.79045 -21.20742,-47.78596 -21.20622,-47.78167 -21.20368,-47.78182 -21.20266,-47.78106 -21.20233,-47.78071 -21.20084,-47.77917 -21.19781,-47.77754 -21.19489,-47.7766 -21.19396,-47.77563 -21.19387,-47.76722 -21.19989,-47.76709 -21.20071,-47.76631 -21.20063,-47.75981 -21.20508,-47.75855 -21.20446,-47.75735 -21.20475,-47.75628 -21.20577,-47.75656 -21.20719,-47.75733 -21.20788,-47.75849 -21.20819,-47.75979 -21.20782,-47.76028 -21.20708,-47.76086 -21.20713,-47.76822 -21.20982,-47.77093 -21.21177,-47.77308 -21.2151,-47.77476 -21.21201)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-6-l-6'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 7 (L-7)', 'subsetor-leste-7-l-7', 'sp-ribeirao-preto-subsetor-leste-7-l-7', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.762 -21.17154,-47.75645 -21.17058,-47.75684 -21.17807,-47.75753 -21.17804,-47.75733 -21.18016,-47.7577 -21.18454,-47.75858 -21.18416,-47.76099 -21.1841,-47.76098 -21.18625,-47.76666 -21.18509,-47.77117 -21.18528,-47.7737 -21.18454,-47.77783 -21.18059,-47.77976 -21.17775,-47.77116 -21.17267,-47.77095 -21.17309,-47.762 -21.17154)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-7-l-7'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 8 (L-8)', 'subsetor-leste-8-l-8', 'sp-ribeirao-preto-subsetor-leste-8-l-8', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.77191 -21.19653,-47.77563 -21.19387,-47.77649 -21.19407,-47.77682 -21.19346,-47.77641 -21.19296,-47.77708 -21.19249,-47.77469 -21.18999,-47.77424 -21.19007,-47.77209 -21.18498,-47.76967 -21.18537,-47.76644 -21.18503,-47.76104 -21.18624,-47.76099 -21.1841,-47.75834 -21.18421,-47.75719 -21.18493,-47.75822 -21.20447,-47.75981 -21.20508,-47.76626 -21.20057,-47.767 -21.20077,-47.76722 -21.19989,-47.77191 -21.19653)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-8-l-8'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 9 (L-9)', 'subsetor-leste-9-l-9', 'sp-ribeirao-preto-subsetor-leste-9-l-9', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.75679 -21.13551,-47.75707 -21.13351,-47.75766 -21.13316,-47.75761 -21.13193,-47.76027 -21.12865,-47.76095 -21.12672,-47.7605 -21.12611,-47.76069 -21.1243,-47.75991 -21.12248,-47.75992 -21.12094,-47.75946 -21.12009,-47.75966 -21.1196,-47.7592 -21.11915,-47.75927 -21.1175,-47.75521 -21.11129,-47.75406 -21.1102,-47.75193 -21.11219,-47.74706 -21.11367,-47.73755 -21.11555,-47.73213 -21.11518,-47.73014 -21.11543,-47.72551 -21.11839,-47.72256 -21.11868,-47.72035 -21.11936,-47.71462 -21.123,-47.70784 -21.1254,-47.70111 -21.13021,-47.70164 -21.13116,-47.70405 -21.13208,-47.71447 -21.13075,-47.71735 -21.13105,-47.71971 -21.13179,-47.72194 -21.13304,-47.72346 -21.13471,-47.72454 -21.13677,-47.72462 -21.1416,-47.72371 -21.14641,-47.72233 -21.15027,-47.72246 -21.15457,-47.72598 -21.16047,-47.72852 -21.15912,-47.7355 -21.15679,-47.73974 -21.15651,-47.74366 -21.15799,-47.74841 -21.16236,-47.75046 -21.16372,-47.75295 -21.16453,-47.75616 -21.16449,-47.75665 -21.15625,-47.75593 -21.15599,-47.75553 -21.15529,-47.75536 -21.15268,-47.75457 -21.15011,-47.75488 -21.14998,-47.75461 -21.14858,-47.75481 -21.14658,-47.7544 -21.14636,-47.75404 -21.14525,-47.75454 -21.14456,-47.75454 -21.14337,-47.75412 -21.1428,-47.75473 -21.14065,-47.75478 -21.13843,-47.75679 -21.13551)),((-47.70955 -21.16176,-47.71065 -21.1626,-47.71247 -21.15722,-47.70979 -21.15574,-47.7091 -21.15536,-47.70827 -21.15655,-47.70977 -21.15756,-47.70886 -21.15929,-47.71051 -21.16021,-47.70955 -21.16176)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-9-l-9'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 1 (N-1)', 'subsetor-norte-1-n-1', 'sp-ribeirao-preto-subsetor-norte-1-n-1', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.80231 -21.17645,-47.80878 -21.17076,-47.81546 -21.16622,-47.81544 -21.1652,-47.81312 -21.16329,-47.81262 -21.16227,-47.81482 -21.16118,-47.81091 -21.15795,-47.80786 -21.14873,-47.80331 -21.14485,-47.80298 -21.14393,-47.80321 -21.14215,-47.79981 -21.14601,-47.79528 -21.14906,-47.79224 -21.15173,-47.79058 -21.15498,-47.79081 -21.15838,-47.79166 -21.16257,-47.79098 -21.1633,-47.78928 -21.16725,-47.79509 -21.17387,-47.79506 -21.17488,-47.79698 -21.17598,-47.80049 -21.18024,-47.80132 -21.17793,-47.80231 -21.17645)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-1-n-1'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 10 (N-10)', 'subsetor-norte-10-n-10', 'sp-ribeirao-preto-subsetor-norte-10-n-10', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.79567 -21.11963,-47.79884 -21.11768,-47.80696 -21.10486,-47.801 -21.10134,-47.79849 -21.09901,-47.79448 -21.09283,-47.78349 -21.10816,-47.78967 -21.12774,-47.7897 -21.12651,-47.79041 -21.12498,-47.79567 -21.11963)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-10-n-10'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 11 (N-11)', 'subsetor-norte-11-n-11', 'sp-ribeirao-preto-subsetor-norte-11-n-11', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.79032 -21.1298,-47.78349 -21.10816,-47.77565 -21.11909,-47.77637 -21.11963,-47.78101 -21.12896,-47.78651 -21.13998,-47.78705 -21.14017,-47.79305 -21.13868,-47.79032 -21.1298)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-11-n-11'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 12 (N-12)', 'subsetor-norte-12-n-12', 'sp-ribeirao-preto-subsetor-norte-12-n-12', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.77503 -21.12645,-47.76892 -21.14608,-47.78322 -21.14147,-47.78629 -21.14048,-47.78651 -21.13998,-47.77689 -21.12064,-47.77503 -21.12645)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-12-n-12'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 13 (N-13)', 'subsetor-norte-13-n-13', 'sp-ribeirao-preto-subsetor-norte-13-n-13', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.77014 -21.14184,-47.77689 -21.12064,-47.77608 -21.11938,-47.77565 -21.11909,-47.76436 -21.13505,-47.76038 -21.14273,-47.758 -21.14963,-47.76892 -21.14608,-47.77014 -21.14184)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-13-n-13'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 14 (N-14)', 'subsetor-norte-14-n-14', 'sp-ribeirao-preto-subsetor-norte-14-n-14', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.76648 -21.1611,-47.77229 -21.15708,-47.7714 -21.15564,-47.77127 -21.15397,-47.77168 -21.15378,-47.7716 -21.15328,-47.77215 -21.15316,-47.77161 -21.15261,-47.77185 -21.15146,-47.77268 -21.15084,-47.7716 -21.14913,-47.77119 -21.14906,-47.77097 -21.14821,-47.77002 -21.14564,-47.758 -21.14963,-47.75652 -21.15722,-47.75616 -21.16449,-47.76207 -21.16367,-47.76648 -21.1611)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-14-n-14'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 15 (N-15)', 'subsetor-norte-15-n-15', 'sp-ribeirao-preto-subsetor-norte-15-n-15', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85019 -21.12858,-47.85227 -21.12689,-47.85343 -21.12536,-47.85308 -21.12192,-47.85388 -21.11773,-47.85606 -21.11421,-47.85769 -21.11262,-47.86258 -21.10912,-47.86973 -21.10082,-47.8707 -21.0976,-47.87566 -21.09493,-47.87953 -21.08953,-47.88067 -21.08897,-47.87566 -21.07913,-47.87219 -21.07484,-47.87222 -21.07373,-47.8736 -21.07151,-47.87377 -21.07056,-47.87323 -21.06805,-47.87204 -21.06559,-47.87201 -21.06427,-47.86995 -21.06434,-47.86757 -21.06381,-47.86349 -21.06437,-47.85878 -21.06394,-47.84984 -21.06391,-47.82962 -21.0674,-47.82352 -21.06812,-47.82082 -21.06814,-47.81459 -21.06635,-47.81039 -21.06574,-47.80835 -21.06573,-47.80478 -21.06669,-47.80182 -21.06684,-47.80046 -21.06636,-47.79949 -21.06555,-47.79628 -21.06029,-47.79464 -21.0595,-47.79092 -21.06138,-47.78491 -21.06134,-47.78164 -21.06244,-47.77857 -21.06176,-47.77744 -21.06269,-47.77696 -21.06404,-47.77726 -21.06911,-47.77641 -21.07179,-47.77744 -21.07341,-47.78294 -21.07778,-47.78431 -21.07944,-47.78486 -21.0808,-47.78549 -21.08642,-47.78483 -21.08773,-47.78337 -21.08911,-47.78605 -21.0956,-47.78638 -21.09517,-47.79081 -21.09799,-47.79448 -21.09283,-47.79849 -21.09901,-47.80135 -21.10157,-47.84888 -21.12938,-47.85019 -21.12858)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-15-n-15'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 18 (N-18)', 'subsetor-norte-18-n-18', 'sp-ribeirao-preto-subsetor-norte-18-n-18', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.78198 -21.10337,-47.78349 -21.10816,-47.79081 -21.09799,-47.78638 -21.09517,-47.78605 -21.0956,-47.78337 -21.08911,-47.78115 -21.0902,-47.78024 -21.09022,-47.77891 -21.0967,-47.78048 -21.09874,-47.78198 -21.10337)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-18-n-18'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 19 (N-19)', 'subsetor-norte-19-n-19', 'sp-ribeirao-preto-subsetor-norte-19-n-19', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.7588 -21.14694,-47.76153 -21.14019,-47.76491 -21.13416,-47.78349 -21.10816,-47.78069 -21.09925,-47.77891 -21.0967,-47.78024 -21.09022,-47.78171 -21.09,-47.78337 -21.08911,-47.78356 -21.08865,-47.78104 -21.08956,-47.77901 -21.08918,-47.77673 -21.0878,-47.77453 -21.08576,-47.76943 -21.0821,-47.76739 -21.08177,-47.76391 -21.08041,-47.76117 -21.08032,-47.75758 -21.08132,-47.75501 -21.08249,-47.75461 -21.08376,-47.75502 -21.08567,-47.75805 -21.09085,-47.76009 -21.09275,-47.76206 -21.09384,-47.76276 -21.09541,-47.76259 -21.09718,-47.76138 -21.09972,-47.75864 -21.10103,-47.75748 -21.10248,-47.75546 -21.10792,-47.75406 -21.1102,-47.75521 -21.11129,-47.75927 -21.1175,-47.7592 -21.11915,-47.75966 -21.1196,-47.75946 -21.12009,-47.75992 -21.12094,-47.75991 -21.12248,-47.76069 -21.1243,-47.7605 -21.12611,-47.76095 -21.12672,-47.76027 -21.12865,-47.75954 -21.12952,-47.75761 -21.13193,-47.75766 -21.13316,-47.75707 -21.13351,-47.75697 -21.13516,-47.75478 -21.13843,-47.75473 -21.14065,-47.7542 -21.14175,-47.75454 -21.14456,-47.75404 -21.14561,-47.7548 -21.14655,-47.75492 -21.14786,-47.75461 -21.14858,-47.75488 -21.14998,-47.75457 -21.15011,-47.75536 -21.15268,-47.75556 -21.15542,-47.75665 -21.15625,-47.7588 -21.14694)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-19-n-19'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 2 (N-2)', 'subsetor-norte-2-n-2', 'sp-ribeirao-preto-subsetor-norte-2-n-2', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.81886 -21.15118,-47.8245 -21.14686,-47.8259 -21.14695,-47.82949 -21.14812,-47.83137 -21.14655,-47.83197 -21.14486,-47.82942 -21.1433,-47.82416 -21.13701,-47.82387 -21.13379,-47.82338 -21.13236,-47.82358 -21.1318,-47.82317 -21.13205,-47.82334 -21.13272,-47.82298 -21.13329,-47.81996 -21.13621,-47.80765 -21.1456,-47.80808 -21.14638,-47.80657 -21.14751,-47.80786 -21.14873,-47.81121 -21.15833,-47.81195 -21.15837,-47.81256 -21.15793,-47.81272 -21.15705,-47.81474 -21.15438,-47.81886 -21.15118)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-2-n-2'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 3 (N-3)', 'subsetor-norte-3-n-3', 'sp-ribeirao-preto-subsetor-norte-3-n-3', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.81614 -21.13899,-47.81996 -21.13621,-47.82298 -21.13329,-47.82335 -21.13267,-47.82298 -21.13222,-47.82358 -21.1318,-47.82198 -21.12712,-47.81918 -21.12409,-47.80631 -21.13421,-47.80608 -21.13403,-47.80436 -21.13532,-47.80437 -21.13579,-47.80361 -21.13637,-47.803 -21.14356,-47.80321 -21.14468,-47.80657 -21.14751,-47.80808 -21.14638,-47.80765 -21.1456,-47.81614 -21.13899)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-3-n-3'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 4 (N-4)', 'subsetor-norte-4-n-4', 'sp-ribeirao-preto-subsetor-norte-4-n-4', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.797 -21.14773,-47.80026 -21.14561,-47.80321 -21.14215,-47.8036 -21.13716,-47.80197 -21.13701,-47.80133 -21.13642,-47.80102 -21.13424,-47.79978 -21.1316,-47.79943 -21.12904,-47.79826 -21.12621,-47.79757 -21.12556,-47.79353 -21.12424,-47.79073 -21.12491,-47.79003 -21.12571,-47.78964 -21.12697,-47.79026 -21.12959,-47.79297 -21.13823,-47.79308 -21.14002,-47.79213 -21.14281,-47.78919 -21.14536,-47.78961 -21.14618,-47.78928 -21.14682,-47.79017 -21.14727,-47.7924 -21.15164,-47.797 -21.14773)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-4-n-4'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 5 (N-5)', 'subsetor-norte-5-n-5', 'sp-ribeirao-preto-subsetor-norte-5-n-5', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.78416 -21.1565,-47.78992 -21.16387,-47.78996 -21.16457,-47.78912 -21.16635,-47.78928 -21.16725,-47.79098 -21.1633,-47.79166 -21.16257,-47.79074 -21.15777,-47.79056 -21.15517,-47.79092 -21.15408,-47.7924 -21.15164,-47.79017 -21.14727,-47.78928 -21.14682,-47.78961 -21.14618,-47.78919 -21.14536,-47.78025 -21.15156,-47.78111 -21.15203,-47.78105 -21.15256,-47.78416 -21.1565)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-5-n-5'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 6 (N-6)', 'subsetor-norte-6-n-6', 'sp-ribeirao-preto-subsetor-norte-6-n-6', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.82353 -21.13215,-47.82416 -21.13701,-47.82942 -21.1433,-47.83197 -21.14486,-47.83339 -21.14087,-47.83419 -21.1396,-47.83483 -21.13951,-47.83458 -21.13897,-47.83551 -21.13753,-47.84008 -21.13214,-47.84071 -21.13202,-47.84419 -21.12723,-47.84429 -21.12669,-47.82746 -21.11685,-47.8107 -21.10705,-47.80854 -21.1108,-47.8098 -21.11259,-47.81072 -21.1166,-47.81327 -21.12075,-47.81401 -21.12145,-47.81753 -21.12294,-47.82081 -21.12559,-47.82272 -21.12876,-47.82353 -21.13215)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-6-n-6'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 7 (N-7)', 'subsetor-norte-7-n-7', 'sp-ribeirao-preto-subsetor-norte-7-n-7', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.80919 -21.13192,-47.81918 -21.12409,-47.81335 -21.12084,-47.81063 -21.11641,-47.80984 -21.11272,-47.80854 -21.1108,-47.80266 -21.11941,-47.80242 -21.12029,-47.80377 -21.13456,-47.80361 -21.13637,-47.80437 -21.13579,-47.80436 -21.13532,-47.80919 -21.13192)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-7-n-7'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 8 (N-8)', 'subsetor-norte-8-n-8', 'sp-ribeirao-preto-subsetor-norte-8-n-8', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.80364 -21.11819,-47.81065 -21.10747,-47.8107 -21.10705,-47.80696 -21.10486,-47.79884 -21.11768,-47.79597 -21.11933,-47.79076 -21.12456,-47.79003 -21.12571,-47.79103 -21.12476,-47.79379 -21.12427,-47.79806 -21.12593,-47.79956 -21.1294,-47.79978 -21.1316,-47.80102 -21.13424,-47.80133 -21.13642,-47.80197 -21.13701,-47.8036 -21.13716,-47.80377 -21.13456,-47.80242 -21.12029,-47.80364 -21.11819)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-8-n-8'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 9 (N-9)', 'subsetor-norte-9-n-9', 'sp-ribeirao-preto-subsetor-norte-9-n-9', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.77215 -21.15316,-47.7716 -21.15328,-47.77168 -21.15378,-47.77127 -21.15397,-47.7714 -21.15564,-47.77229 -21.15708,-47.79119 -21.14391,-47.79278 -21.14151,-47.79305 -21.13868,-47.78634 -21.1401,-47.78629 -21.14048,-47.77002 -21.14564,-47.77119 -21.14906,-47.7716 -21.14913,-47.77268 -21.15084,-47.77184 -21.15151,-47.77161 -21.15261,-47.77215 -21.15316)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-9-n-9'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 1 (O-1)', 'subsetor-oeste-1-o-1', 'sp-ribeirao-preto-subsetor-oeste-1-o-1', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.82611 -21.19006,-47.83389 -21.18646,-47.83485 -21.18739,-47.84183 -21.18433,-47.8423 -21.18489,-47.84241 -21.18437,-47.84328 -21.18381,-47.84235 -21.18275,-47.84217 -21.18167,-47.84131 -21.18065,-47.84055 -21.17844,-47.83819 -21.17883,-47.8387 -21.17861,-47.83894 -21.17566,-47.82923 -21.17636,-47.82394 -21.17767,-47.82201 -21.17667,-47.82005 -21.17695,-47.81822 -21.17632,-47.81589 -21.17711,-47.81965 -21.1806,-47.81983 -21.18354,-47.82108 -21.18561,-47.82145 -21.18828,-47.82232 -21.19042,-47.82247 -21.19243,-47.8238 -21.1938,-47.82483 -21.19106,-47.82611 -21.19006)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-1-o-1'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 10 (O-10)', 'subsetor-oeste-10-o-10', 'sp-ribeirao-preto-subsetor-oeste-10-o-10', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85736 -21.17443,-47.85438 -21.1758,-47.85973 -21.1793,-47.86206 -21.18308,-47.86426 -21.18476,-47.86514 -21.18678,-47.86889 -21.19077,-47.87198 -21.19194,-47.87502 -21.19431,-47.87578 -21.19531,-47.87756 -21.19618,-47.88028 -21.19651,-47.8826 -21.19525,-47.88465 -21.19325,-47.89918 -21.16941,-47.89979 -21.16657,-47.87884 -21.16584,-47.87659 -21.16603,-47.86823 -21.16817,-47.85736 -21.17443)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-10-o-10'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 11 (N-11)', 'subsetor-oeste-11-n-11', 'sp-ribeirao-preto-subsetor-oeste-11-n-11', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84933 -21.15669,-47.8491 -21.15592,-47.8445 -21.15628,-47.84073 -21.15508,-47.83869 -21.15673,-47.83898 -21.157,-47.83878 -21.15748,-47.84203 -21.16108,-47.84655 -21.16819,-47.84642 -21.16914,-47.84448 -21.17157,-47.84476 -21.17239,-47.84385 -21.17262,-47.84386 -21.173,-47.84557 -21.17326,-47.84598 -21.17421,-47.84647 -21.17427,-47.85225 -21.17372,-47.85427 -21.17567,-47.85615 -21.17512,-47.86823 -21.16817,-47.87659 -21.16603,-47.87884 -21.16584,-47.89979 -21.16657,-47.89976 -21.16608,-47.89927 -21.16462,-47.8977 -21.16215,-47.89351 -21.15652,-47.89142 -21.15444,-47.87043 -21.14198,-47.86872 -21.14374,-47.86786 -21.14407,-47.86665 -21.14389,-47.86332 -21.14221,-47.86031 -21.14308,-47.85814 -21.14573,-47.85778 -21.14756,-47.85727 -21.14754,-47.85708 -21.15019,-47.85652 -21.15179,-47.85566 -21.15263,-47.8559 -21.15304,-47.84933 -21.15669)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-11-n-11'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 12 (O-12)', 'subsetor-oeste-12-o-12', 'sp-ribeirao-preto-subsetor-oeste-12-o-12', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84888 -21.12938,-47.84429 -21.12669,-47.84074 -21.13199,-47.84008 -21.13214,-47.83608 -21.13679,-47.83458 -21.13897,-47.83483 -21.13951,-47.83419 -21.1396,-47.83339 -21.14087,-47.83137 -21.14655,-47.82973 -21.14786,-47.83176 -21.14915,-47.83453 -21.15204,-47.83686 -21.15348,-47.84324 -21.15605,-47.84518 -21.15632,-47.8491 -21.15592,-47.8495 -21.15666,-47.8559 -21.15304,-47.85566 -21.15263,-47.85652 -21.15179,-47.85708 -21.15019,-47.85727 -21.14754,-47.85778 -21.14756,-47.85814 -21.14573,-47.86031 -21.14308,-47.86332 -21.14221,-47.86665 -21.14389,-47.86786 -21.14407,-47.86872 -21.14374,-47.87043 -21.14198,-47.84888 -21.12938)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-12-o-12'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 13 (O-13)', 'subsetor-oeste-13-o-13', 'sp-ribeirao-preto-subsetor-oeste-13-o-13', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85475 -21.21674,-47.85584 -21.21685,-47.86595 -21.21278,-47.86794 -21.21467,-47.87404 -21.21166,-47.87343 -21.21048,-47.87522 -21.21044,-47.87508 -21.20899,-47.89142 -21.20156,-47.8904 -21.19926,-47.88893 -21.19755,-47.8863 -21.1969,-47.88443 -21.19748,-47.88343 -21.197,-47.8803 -21.19652,-47.83965 -21.21444,-47.84035 -21.21974,-47.85338 -21.22779,-47.85472 -21.22735,-47.85686 -21.22894,-47.8559 -21.22766,-47.85729 -21.2266,-47.85675 -21.22294,-47.85482 -21.22236,-47.85436 -21.2189,-47.85475 -21.21674)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-13-o-13'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 15 (O-15)', 'subsetor-oeste-15-o-15', 'sp-ribeirao-preto-subsetor-oeste-15-o-15', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.853 -21.13178,-47.8906 -21.15382,-47.89307 -21.156,-47.8977 -21.16215,-47.89927 -21.16462,-47.89979 -21.16657,-47.90206 -21.16665,-47.90179 -21.15961,-47.90254 -21.15926,-47.90684 -21.15937,-47.90896 -21.1586,-47.90988 -21.15756,-47.90972 -21.15571,-47.9072 -21.15245,-47.90622 -21.14867,-47.90931 -21.14274,-47.91049 -21.13923,-47.91143 -21.13195,-47.91091 -21.13018,-47.90938 -21.12753,-47.90955 -21.1256,-47.90907 -21.12352,-47.90951 -21.12234,-47.91122 -21.12039,-47.91304 -21.11932,-47.9128 -21.11743,-47.90829 -21.10925,-47.90491 -21.10413,-47.90358 -21.09742,-47.88293 -21.09779,-47.88067 -21.08897,-47.87953 -21.08953,-47.87566 -21.09493,-47.8707 -21.0976,-47.86973 -21.10082,-47.86258 -21.10912,-47.85769 -21.11262,-47.85586 -21.11449,-47.85388 -21.11773,-47.85308 -21.12192,-47.85343 -21.12536,-47.85194 -21.12722,-47.84888 -21.12938,-47.853 -21.13178)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-15-o-15'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 2 (O-2)', 'subsetor-oeste-2-o-2', 'sp-ribeirao-preto-subsetor-oeste-2-o-2', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.81339 -21.17343,-47.81498 -21.17615,-47.8162 -21.17714,-47.81822 -21.17632,-47.82005 -21.17695,-47.82201 -21.17667,-47.82394 -21.17767,-47.82923 -21.17636,-47.83671 -21.17591,-47.83666 -21.17472,-47.82993 -21.16686,-47.82365 -21.16481,-47.82177 -21.16462,-47.81882 -21.1646,-47.81707 -21.16384,-47.81622 -21.16103,-47.81399 -21.16013,-47.81374 -21.16036,-47.81479 -21.16129,-47.8128 -21.16194,-47.8127 -21.16261,-47.81544 -21.1652,-47.8156 -21.16598,-47.81108 -21.16922,-47.81339 -21.17343)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-2-o-2'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 3 (O-3)', 'subsetor-oeste-3-o-3', 'sp-ribeirao-preto-subsetor-oeste-3-o-3', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.82987 -21.2025,-47.83797 -21.19903,-47.83805 -21.19832,-47.83875 -21.19806,-47.8392 -21.19513,-47.83516 -21.18724,-47.83462 -21.18735,-47.83415 -21.18643,-47.82541 -21.19042,-47.82478 -21.19116,-47.8238 -21.1938,-47.82566 -21.19454,-47.8265 -21.19589,-47.82523 -21.19986,-47.82566 -21.20125,-47.82821 -21.20321,-47.82987 -21.2025)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-3-o-3'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 4 (O-4)', 'subsetor-oeste-4-o-4', 'sp-ribeirao-preto-subsetor-oeste-4-o-4', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84425 -21.20141,-47.85093 -21.19549,-47.85129 -21.19617,-47.85222 -21.19391,-47.84872 -21.19115,-47.84612 -21.18807,-47.84476 -21.18705,-47.84328 -21.18381,-47.84241 -21.18437,-47.8423 -21.18489,-47.84183 -21.18433,-47.83518 -21.18715,-47.83602 -21.1889,-47.83921 -21.19516,-47.83875 -21.19806,-47.83802 -21.19837,-47.83801 -21.19909,-47.83849 -21.1994,-47.83915 -21.1992,-47.84277 -21.20273,-47.84425 -21.20141)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-4-o-4'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 5 (O-5)', 'subsetor-oeste-5-o-5', 'sp-ribeirao-preto-subsetor-oeste-5-o-5', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.83158 -21.16216,-47.8267 -21.16594,-47.82993 -21.16686,-47.83666 -21.17472,-47.83671 -21.17591,-47.84088 -21.17553,-47.84364 -21.17426,-47.84598 -21.17421,-47.84557 -21.17326,-47.84386 -21.173,-47.84385 -21.17262,-47.84476 -21.17239,-47.84449 -21.17214,-47.84454 -21.17146,-47.8465 -21.16899,-47.84653 -21.16812,-47.84203 -21.16108,-47.83878 -21.15748,-47.83888 -21.1568,-47.83158 -21.16216)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-5-o-5'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 6 (O-6)', 'subsetor-oeste-6-o-6', 'sp-ribeirao-preto-subsetor-oeste-6-o-6', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.82949 -21.14812,-47.8259 -21.14695,-47.8245 -21.14686,-47.81474 -21.15438,-47.81272 -21.15705,-47.81256 -21.15793,-47.81195 -21.15837,-47.81121 -21.15833,-47.81387 -21.16024,-47.81616 -21.16097,-47.81709 -21.16345,-47.81707 -21.16384,-47.81851 -21.16453,-47.82335 -21.16474,-47.8267 -21.16594,-47.84067 -21.15524,-47.83542 -21.15274,-47.83151 -21.14894,-47.82974 -21.14792,-47.82949 -21.14812)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-6-o-6'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 7 (O-7)', 'subsetor-oeste-7-o-7', 'sp-ribeirao-preto-subsetor-oeste-7-o-7', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.83194 -21.20665,-47.83401 -21.2088,-47.83571 -21.21235,-47.83561 -21.21622,-47.85465 -21.20783,-47.85346 -21.20802,-47.85507 -21.20701,-47.85146 -21.20361,-47.85088 -21.20377,-47.85015 -21.203,-47.84802 -21.20293,-47.84277 -21.20273,-47.83915 -21.1992,-47.83849 -21.1994,-47.83797 -21.19903,-47.82821 -21.20321,-47.83068 -21.20482,-47.83194 -21.20665)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-7-o-7'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 8 (O-8)', 'subsetor-oeste-8-o-8', 'sp-ribeirao-preto-subsetor-oeste-8-o-8', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84557 -21.20026,-47.84277 -21.20273,-47.85015 -21.203,-47.85088 -21.20377,-47.85146 -21.20361,-47.85507 -21.20701,-47.85346 -21.20802,-47.85465 -21.20783,-47.86089 -21.20502,-47.85964 -21.1998,-47.8572 -21.19735,-47.85222 -21.19391,-47.85129 -21.19617,-47.85093 -21.19549,-47.84557 -21.20026)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-8-o-8'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 9 (O-9)', 'subsetor-oeste-9-o-9', 'sp-ribeirao-preto-subsetor-oeste-9-o-9', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84598 -21.17421,-47.84364 -21.17426,-47.84088 -21.17553,-47.83894 -21.17566,-47.8387 -21.17861,-47.83819 -21.17883,-47.84055 -21.17844,-47.84131 -21.18065,-47.84353 -21.18418,-47.84476 -21.18705,-47.84612 -21.18807,-47.84872 -21.19115,-47.85339 -21.1949,-47.8572 -21.19735,-47.85917 -21.19926,-47.85976 -21.19996,-47.8609 -21.20507,-47.86141 -21.20485,-47.88028 -21.19651,-47.87861 -21.19652,-47.87661 -21.19593,-47.87198 -21.19194,-47.86889 -21.19077,-47.86514 -21.18678,-47.86426 -21.18476,-47.86206 -21.18308,-47.85973 -21.1793,-47.85612 -21.17671,-47.85472 -21.17614,-47.85242 -21.17382,-47.84598 -21.17421)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-9-o-9'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 1 (S-1)', 'subsetor-sul-1-s-1', 'sp-ribeirao-preto-subsetor-sul-1-s-1', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.81799 -21.19805,-47.82187 -21.19523,-47.82285 -21.19491,-47.8238 -21.1938,-47.82247 -21.19243,-47.8222 -21.18984,-47.82145 -21.18828,-47.82066 -21.18472,-47.82048 -21.18448,-47.8191 -21.18502,-47.81859 -21.18405,-47.81768 -21.18419,-47.81761 -21.18317,-47.81679 -21.1829,-47.81727 -21.18171,-47.81667 -21.18081,-47.81649 -21.18136,-47.80954 -21.18638,-47.80639 -21.18865,-47.80814 -21.19934,-47.81009 -21.20367,-47.81585 -21.19959,-47.81594 -21.19887,-47.81675 -21.19896,-47.81799 -21.19805)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-1-s-1'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 10 (S-10)', 'subsetor-sul-10-s-10', 'sp-ribeirao-preto-subsetor-sul-10-s-10', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.8633 -21.21394,-47.85584 -21.21685,-47.8545 -21.21687,-47.85436 -21.2189,-47.85482 -21.22236,-47.85675 -21.22294,-47.85729 -21.2266,-47.8559 -21.22766,-47.85686 -21.22894,-47.85472 -21.22735,-47.85338 -21.22779,-47.84035 -21.21974,-47.83965 -21.21444,-47.83561 -21.21622,-47.83609 -21.21777,-47.83435 -21.21927,-47.83611 -21.22031,-47.83732 -21.22219,-47.83758 -21.22423,-47.84035 -21.2267,-47.84256 -21.22749,-47.84497 -21.22782,-47.8481 -21.22747,-47.85199 -21.22892,-47.85152 -21.22996,-47.85174 -21.23049,-47.85626 -21.23263,-47.85757 -21.23473,-47.86147 -21.23807,-47.87889 -21.24546,-47.88065 -21.24686,-47.88242 -21.25031,-47.88189 -21.25121,-47.88628 -21.25756,-47.88665 -21.26176,-47.88902 -21.26752,-47.88871 -21.26767,-47.88923 -21.26825,-47.88999 -21.27763,-47.89119 -21.28021,-47.89232 -21.2845,-47.89447 -21.28652,-47.89685 -21.28779,-47.89966 -21.28846,-47.90239 -21.28837,-47.90427 -21.29004,-47.90793 -21.2916,-47.90856 -21.30179,-47.90757 -21.30412,-47.91085 -21.30878,-47.91296 -21.30921,-47.91408 -21.31035,-47.9194 -21.31038,-47.92035 -21.3108,-47.92539 -21.30826,-47.92997 -21.30733,-47.93072 -21.30751,-47.93326 -21.31088,-47.93402 -21.31295,-47.93611 -21.316,-47.93651 -21.31744,-47.93783 -21.31911,-47.93821 -21.3232,-47.93914 -21.32485,-47.93949 -21.3281,-47.94049 -21.32887,-47.94151 -21.3306,-47.94372 -21.33074,-47.94831 -21.33432,-47.94883 -21.33648,-47.9486 -21.33997,-47.9492 -21.34362,-47.95045 -21.34307,-47.95115 -21.34345,-47.95289 -21.3432,-47.95369 -21.34366,-47.95502 -21.34365,-47.95577 -21.34282,-47.95666 -21.34311,-47.95735 -21.34223,-47.95795 -21.34263,-47.95963 -21.34204,-47.96225 -21.34217,-47.96255 -21.34121,-47.9634 -21.34108,-47.96313 -21.34047,-47.96371 -21.34043,-47.96368 -21.33959,-47.96438 -21.33963,-47.96404 -21.33833,-47.96466 -21.33807,-47.96464 -21.33774,-47.96348 -21.33609,-47.96376 -21.33501,-47.96454 -21.33525,-47.96482 -21.33492,-47.96381 -21.33165,-47.96414 -21.33116,-47.96399 -21.33014,-47.96503 -21.3294,-47.96553 -21.32675,-47.96668 -21.3258,-47.96698 -21.32503,-47.96744 -21.32588,-47.96848 -21.3256,-47.97153 -21.3262,-47.97264 -21.32587,-47.97315 -21.32495,-47.97359 -21.32516,-47.97384 -21.32615,-47.97522 -21.32633,-47.97542 -21.32561,-47.97613 -21.32571,-47.97629 -21.32485,-47.97697 -21.32485,-47.97849 -21.32381,-47.97861 -21.32272,-47.97944 -21.32232,-47.97978 -21.32167,-47.97959 -21.32033,-47.98016 -21.31925,-47.9799 -21.31848,-47.98108 -21.31746,-47.98041 -21.3167,-47.98118 -21.31526,-47.98488 -21.31434,-47.98653 -21.31274,-47.98764 -21.31297,-47.98808 -21.31068,-47.98915 -21.30937,-47.98768 -21.30909,-47.9831 -21.30689,-47.97941 -21.30324,-47.9755 -21.30254,-47.96595 -21.29775,-47.96034 -21.29321,-47.95728 -21.29198,-47.95526 -21.28938,-47.95289 -21.28784,-47.94882 -21.2839,-47.94658 -21.28318,-47.9436 -21.28057,-47.94151 -21.28013,-47.93821 -21.27794,-47.93617 -21.27768,-47.93309 -21.27558,-47.93182 -21.27448,-47.92873 -21.26915,-47.92769 -21.26807,-47.92637 -21.26729,-47.9198 -21.26564,-47.91882 -21.26486,-47.91776 -21.26282,-47.91614 -21.26165,-47.90998 -21.26117,-47.90783 -21.26048,-47.90687 -21.25976,-47.90642 -21.25885,-47.90659 -21.25689,-47.90751 -21.25548,-47.91261 -21.25238,-47.91525 -21.2496,-47.91633 -21.24785,-47.92137 -21.2428,-47.92294 -21.24048,-47.92336 -21.23908,-47.92324 -21.23649,-47.9211 -21.23027,-47.92121 -21.22905,-47.92314 -21.22601,-47.9259 -21.2233,-47.92684 -21.22137,-47.93013 -21.21277,-47.93042 -21.20737,-47.93176 -21.20373,-47.93534 -21.20076,-47.94005 -21.20079,-47.94342 -21.2003,-47.91659 -21.2007,-47.91842 -21.19028,-47.91794 -21.18851,-47.91477 -21.18766,-47.91255 -21.18642,-47.90834 -21.18338,-47.90713 -21.18204,-47.90443 -21.17812,-47.90377 -21.1764,-47.90262 -21.17181,-47.90206 -21.16665,-47.89979 -21.16657,-47.89918 -21.16941,-47.88519 -21.19246,-47.88311 -21.19485,-47.88028 -21.19651,-47.88343 -21.197,-47.88443 -21.19748,-47.8863 -21.1969,-47.88893 -21.19755,-47.8904 -21.19926,-47.89142 -21.20156,-47.87508 -21.20899,-47.87522 -21.21044,-47.87343 -21.21048,-47.87404 -21.21166,-47.86794 -21.21467,-47.86595 -21.21278,-47.8633 -21.21394)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-10-s-10'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 2 (S-2)', 'subsetor-sul-2-s-2', 'sp-ribeirao-preto-subsetor-sul-2-s-2', true, 48)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.79985 -21.19902,-47.80871 -21.20296,-47.80941 -21.20242,-47.80814 -21.19934,-47.80721 -21.1938,-47.80639 -21.18865,-47.79821 -21.19426,-47.79822 -21.19624,-47.79718 -21.19831,-47.79985 -21.19902)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-2-s-2'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 3 (S-3)', 'subsetor-sul-3-s-3', 'sp-ribeirao-preto-subsetor-sul-3-s-3', true, 49)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.80111 -21.21073,-47.80232 -21.21123,-47.80185 -21.21187,-47.80291 -21.21217,-47.80387 -21.2123,-47.80419 -21.21154,-47.80505 -21.21194,-47.80601 -21.21146,-47.80927 -21.20512,-47.8099 -21.20433,-47.8104 -21.20433,-47.80941 -21.20242,-47.8083 -21.203,-47.79992 -21.19909,-47.79718 -21.19831,-47.79045 -21.20742,-47.7933 -21.20895,-47.79448 -21.21027,-47.79573 -21.20959,-47.79709 -21.21164,-47.7989 -21.21196,-47.79936 -21.21239,-47.80038 -21.21233,-47.80111 -21.21073)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-3-s-3'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 4 (S-4)', 'subsetor-sul-4-s-4', 'sp-ribeirao-preto-subsetor-sul-4-s-4', true, 50)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.81483 -21.2152,-47.81448 -21.21337,-47.8104 -21.20433,-47.80995 -21.2043,-47.8053 -21.21288,-47.80547 -21.21713,-47.80652 -21.22392,-47.80683 -21.22412,-47.80642 -21.22472,-47.8104 -21.22479,-47.8169 -21.22298,-47.81501 -21.21806,-47.81483 -21.2152)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-4-s-4'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 5 (S-5)', 'subsetor-sul-5-s-5', 'sp-ribeirao-preto-subsetor-sul-5-s-5', true, 51)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.82278 -21.22134,-47.82739 -21.21981,-47.83561 -21.21622,-47.83585 -21.21348,-47.83514 -21.21094,-47.83359 -21.20827,-47.83217 -21.20711,-47.83068 -21.20482,-47.82627 -21.20197,-47.8254 -21.2008,-47.82523 -21.19986,-47.82652 -21.19605,-47.82566 -21.19454,-47.8238 -21.1938,-47.82285 -21.19491,-47.82174 -21.19533,-47.81675 -21.19896,-47.81594 -21.19887,-47.81585 -21.19959,-47.81009 -21.20367,-47.81472 -21.21396,-47.81501 -21.21806,-47.8169 -21.22298,-47.82278 -21.22134)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-5-s-5'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 6 (S-6)', 'subsetor-sul-6-s-6', 'sp-ribeirao-preto-subsetor-sul-6-s-6', true, 52)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.79162 -21.21812,-47.79465 -21.21569,-47.79525 -21.21428,-47.79527 -21.21292,-47.79458 -21.21044,-47.79343 -21.20906,-47.79275 -21.20886,-47.79045 -21.20742,-47.78851 -21.20904,-47.77569 -21.21141,-47.77446 -21.21239,-47.77308 -21.2151,-47.77643 -21.22264,-47.78457 -21.22128,-47.78875 -21.2216,-47.78894 -21.22083,-47.79162 -21.21812)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-6-s-6'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 7 (S-7)', 'subsetor-sul-7-s-7', 'sp-ribeirao-preto-subsetor-sul-7-s-7', true, 53)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.79462 -21.21019,-47.79462 -21.21138,-47.79527 -21.21292,-47.79505 -21.2151,-47.78894 -21.22083,-47.78883 -21.22221,-47.79196 -21.22217,-47.80642 -21.22472,-47.80676 -21.22403,-47.80511 -21.21416,-47.80601 -21.21146,-47.80505 -21.21194,-47.80419 -21.21154,-47.80387 -21.2123,-47.80291 -21.21217,-47.80185 -21.21187,-47.80232 -21.21123,-47.80111 -21.21073,-47.80038 -21.21233,-47.79949 -21.21242,-47.7989 -21.21196,-47.79709 -21.21164,-47.79573 -21.20959,-47.79462 -21.21019)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-7-s-7'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 8 (S-8)', 'subsetor-sul-8-s-8', 'sp-ribeirao-preto-subsetor-sul-8-s-8', true, 54)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.78306 -21.23778,-47.77305 -21.21503,-47.76961 -21.22146,-47.76781 -21.22396,-47.76628 -21.22332,-47.76558 -21.22331,-47.76524 -21.22376,-47.75982 -21.22311,-47.75918 -21.22326,-47.75953 -21.23061,-47.75917 -21.23567,-47.75423 -21.25776,-47.75434 -21.26033,-47.75604 -21.26748,-47.75591 -21.27076,-47.75705 -21.2716,-47.75806 -21.27169,-47.76307 -21.27446,-47.76507 -21.27313,-47.76862 -21.26979,-47.77096 -21.26669,-47.7729 -21.26284,-47.77547 -21.25623,-47.78056 -21.25121,-47.78547 -21.24714,-47.78645 -21.24548,-47.78306 -21.23778)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-8-s-8'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 9 (S-9)', 'subsetor-sul-9-s-9', 'sp-ribeirao-preto-subsetor-sul-9-s-9', true, 55)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.78064 -21.23228,-47.78645 -21.24548,-47.78724 -21.2443,-47.792 -21.24215,-47.79266 -21.24101,-47.79331 -21.23117,-47.79396 -21.22979,-47.79952 -21.22821,-47.80378 -21.22803,-47.80876 -21.22725,-47.81128 -21.22648,-47.81471 -21.22466,-47.8169 -21.22298,-47.81067 -21.22473,-47.80753 -21.2249,-47.79196 -21.22217,-47.78883 -21.22221,-47.78875 -21.2216,-47.78656 -21.22125,-47.78399 -21.22135,-47.77643 -21.22264,-47.78064 -21.23228)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-9-s-9'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Rio Claro (3543907) — 27 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'rio-claro', 'Rio Claro', '/maps/sp-rio-claro.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Alto do Santana', 'alto-do-santana', 'sp-rio-claro-alto-do-santana', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.57516 -22.39361,-47.57625 -22.39035,-47.57734 -22.3907,-47.57776 -22.3918,-47.57872 -22.39214,-47.58018 -22.3886,-47.5782 -22.38515,-47.57949 -22.38424,-47.58094 -22.38396,-47.58048 -22.38367,-47.58021 -22.38254,-47.57717 -22.38191,-47.57643 -22.38342,-47.57591 -22.38317,-47.57563 -22.3838,-47.57419 -22.38319,-47.57229 -22.38708,-47.56335 -22.38681,-47.5619 -22.38752,-47.56108 -22.38871,-47.55968 -22.39838,-47.55995 -22.39846,-47.56282 -22.39006,-47.56578 -22.39094,-47.56523 -22.39258,-47.57278 -22.39487,-47.57485 -22.39453,-47.57516 -22.39361)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'alto-do-santana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Arco-Íris', 'arco-iris', 'sp-rio-claro-arco-iris', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.54674 -22.38028,-47.55603 -22.37768,-47.55531 -22.37465,-47.55446 -22.37463,-47.54561 -22.37724,-47.54341 -22.37803,-47.5424 -22.3789,-47.54291 -22.37957,-47.54257 -22.37981,-47.54239 -22.38318,-47.53403 -22.39173,-47.53529 -22.39265,-47.53453 -22.39433,-47.53854 -22.39299,-47.5438 -22.388,-47.54414 -22.38699,-47.55001 -22.38796,-47.54929 -22.38558,-47.54831 -22.38507,-47.55045 -22.38361,-47.54674 -22.38028)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'arco-iris'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Bela Vista', 'bela-vista', 'sp-rio-claro-bela-vista', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.55161 -22.40527,-47.55219 -22.40383,-47.55652 -22.40508,-47.55668 -22.39899,-47.5579 -22.39889,-47.55763 -22.39772,-47.55577 -22.39806,-47.54479 -22.39734,-47.54443 -22.40156,-47.5356 -22.39889,-47.53521 -22.40061,-47.53708 -22.40253,-47.53671 -22.40349,-47.53525 -22.40442,-47.53508 -22.40498,-47.5358 -22.40514,-47.53738 -22.40535,-47.53737 -22.40652,-47.54011 -22.40821,-47.54033 -22.40886,-47.53991 -22.40982,-47.53883 -22.41086,-47.54292 -22.40848,-47.54702 -22.407,-47.55132 -22.40672,-47.55161 -22.40527)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'bela-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Centenário', 'centenario', 'sp-rio-claro-centenario', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.58291 -22.41938,-47.5835 -22.41952,-47.5833 -22.42027,-47.58575 -22.42131,-47.58843 -22.42041,-47.59113 -22.42093,-47.59393 -22.42268,-47.59551 -22.42198,-47.59575 -22.42113,-47.59382 -22.41881,-47.59303 -22.41659,-47.59415 -22.4156,-47.59603 -22.41645,-47.59857 -22.41316,-47.59871 -22.41252,-47.59982 -22.41201,-47.59961 -22.41013,-47.59826 -22.40838,-47.59875 -22.4081,-47.59852 -22.40734,-47.59923 -22.40672,-47.59803 -22.40506,-47.59953 -22.40406,-47.60054 -22.40231,-47.59912 -22.40031,-47.59964 -22.39849,-47.6038 -22.39741,-47.60355 -22.39686,-47.60444 -22.39644,-47.60406 -22.39506,-47.60454 -22.39452,-47.60359 -22.39319,-47.60355 -22.39184,-47.60298 -22.39169,-47.60277 -22.39248,-47.60242 -22.39243,-47.60214 -22.39043,-47.60098 -22.39031,-47.60049 -22.3875,-47.59961 -22.38778,-47.5994 -22.38684,-47.59853 -22.38683,-47.59924 -22.38583,-47.59785 -22.38589,-47.59858 -22.38485,-47.59928 -22.38513,-47.6003 -22.38491,-47.60198 -22.3828,-47.60121 -22.38268,-47.60121 -22.38036,-47.60019 -22.38026,-47.60013 -22.37927,-47.59903 -22.3795,-47.59876 -22.3801,-47.59799 -22.37882,-47.59665 -22.37942,-47.59737 -22.37823,-47.58998 -22.38185,-47.58941 -22.38344,-47.59236 -22.38524,-47.5936 -22.38685,-47.59516 -22.39121,-47.59479 -22.39484,-47.59549 -22.39631,-47.59623 -22.39682,-47.58154 -22.41385,-47.57774 -22.41978,-47.57885 -22.42008,-47.57986 -22.419,-47.58291 -22.41938)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'centenario'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Centro', 'centro', 'sp-rio-claro-centro', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.56622 -22.41479,-47.56901 -22.41569,-47.57113 -22.41055,-47.56465 -22.40851,-47.56644 -22.40423,-47.56519 -22.40386,-47.56767 -22.3971,-47.56114 -22.39501,-47.56091 -22.39571,-47.55995 -22.39846,-47.55763 -22.39772,-47.5579 -22.39889,-47.55668 -22.39899,-47.55652 -22.40508,-47.55837 -22.40565,-47.55616 -22.41149,-47.55436 -22.41361,-47.55457 -22.41379,-47.55526 -22.41321,-47.5565 -22.4136,-47.55621 -22.4144,-47.55809 -22.415,-47.55777 -22.41586,-47.56047 -22.41672,-47.55851 -22.42172,-47.56086 -22.42258,-47.56206 -22.41975,-47.56295 -22.42009,-47.56461 -22.41616,-47.56551 -22.41645,-47.56622 -22.41479)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Cidade Jardim', 'cidade-jardim', 'sp-rio-claro-cidade-jardim', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.55301 -22.4259,-47.55396 -22.42819,-47.55364 -22.4336,-47.55677 -22.43911,-47.55687 -22.44068,-47.55629 -22.44176,-47.5575 -22.4426,-47.55658 -22.44292,-47.55714 -22.44364,-47.55693 -22.44487,-47.55745 -22.44524,-47.55682 -22.4457,-47.55739 -22.44598,-47.55686 -22.44653,-47.55752 -22.44729,-47.55738 -22.44793,-47.55659 -22.44825,-47.55702 -22.44962,-47.55811 -22.45016,-47.55872 -22.44961,-47.56277 -22.44554,-47.56603 -22.44127,-47.56508 -22.44036,-47.56497 -22.43764,-47.56379 -22.43246,-47.56655 -22.43082,-47.56046 -22.42354,-47.56086 -22.42258,-47.55851 -22.42172,-47.56047 -22.41672,-47.55777 -22.41586,-47.55809 -22.415,-47.55621 -22.4144,-47.5565 -22.4136,-47.55526 -22.41321,-47.55325 -22.41559,-47.5517 -22.42197,-47.5517 -22.42367,-47.55301 -22.4259)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'cidade-jardim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Cidade Nova', 'cidade-nova', 'sp-rio-claro-cidade-nova', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.54947 -22.41239,-47.54539 -22.41226,-47.54478 -22.41268,-47.5454 -22.41336,-47.54496 -22.414,-47.55321 -22.41571,-47.55457 -22.41379,-47.55436 -22.41361,-47.55613 -22.41154,-47.55678 -22.40982,-47.55837 -22.40565,-47.55219 -22.40383,-47.55131 -22.40614,-47.55156 -22.40868,-47.5512 -22.41011,-47.55049 -22.41136,-47.54957 -22.41179,-47.54947 -22.41239)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'cidade-nova'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Consolação', 'consolacao', 'sp-rio-claro-consolacao', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.56998 -22.43498,-47.57774 -22.41978,-47.56988 -22.41353,-47.56901 -22.41569,-47.56622 -22.41479,-47.56551 -22.41645,-47.56461 -22.41616,-47.56295 -22.42009,-47.56206 -22.41975,-47.56046 -22.42354,-47.56111 -22.42416,-47.56655 -22.43082,-47.56378 -22.43252,-47.56497 -22.43764,-47.56508 -22.44036,-47.56612 -22.44135,-47.56998 -22.43498)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'consolacao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Distrito Industrial', 'distrito-industrial', 'sp-rio-claro-distrito-industrial', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.56488 -22.33362,-47.56423 -22.33251,-47.56504 -22.33196,-47.56448 -22.33151,-47.56308 -22.33222,-47.56204 -22.33201,-47.56222 -22.33075,-47.56113 -22.33104,-47.56182 -22.33039,-47.56116 -22.33036,-47.56129 -22.32991,-47.56073 -22.32931,-47.56129 -22.32838,-47.56064 -22.32733,-47.56081 -22.32628,-47.56043 -22.32619,-47.56005 -22.32688,-47.55963 -22.32587,-47.55886 -22.32619,-47.55902 -22.32499,-47.55827 -22.32366,-47.55935 -22.32341,-47.56033 -22.32262,-47.55997 -22.32204,-47.54411 -22.32736,-47.54086 -22.32731,-47.54005 -22.33093,-47.53866 -22.33308,-47.53853 -22.33391,-47.54047 -22.3418,-47.54137 -22.34311,-47.54126 -22.3441,-47.54065 -22.34594,-47.53807 -22.35059,-47.53735 -22.35283,-47.53719 -22.35618,-47.53802 -22.35871,-47.53805 -22.36111,-47.53865 -22.36238,-47.53838 -22.36431,-47.53886 -22.36447,-47.53919 -22.36495,-47.54125 -22.36555,-47.54235 -22.36668,-47.54639 -22.36519,-47.54603 -22.36363,-47.54682 -22.36346,-47.54795 -22.36462,-47.55253 -22.36371,-47.55485 -22.37344,-47.55927 -22.37425,-47.55929 -22.37488,-47.56356 -22.37528,-47.56402 -22.37584,-47.5661 -22.37256,-47.56726 -22.36971,-47.56942 -22.36723,-47.57051 -22.36126,-47.57105 -22.36002,-47.57086 -22.35866,-47.57135 -22.35617,-47.57077 -22.35317,-47.57015 -22.35296,-47.57091 -22.35161,-47.56933 -22.34908,-47.5705 -22.34801,-47.57055 -22.34608,-47.57111 -22.34622,-47.57139 -22.34561,-47.57078 -22.34518,-47.57085 -22.34468,-47.56972 -22.34402,-47.56919 -22.34438,-47.56927 -22.34362,-47.56826 -22.34348,-47.56877 -22.34258,-47.56819 -22.34291,-47.56799 -22.3425,-47.56903 -22.34187,-47.56883 -22.34127,-47.56816 -22.34158,-47.56833 -22.34097,-47.56786 -22.34041,-47.56861 -22.33993,-47.568 -22.33958,-47.56755 -22.33831,-47.56713 -22.33829,-47.56745 -22.33873,-47.56674 -22.33937,-47.56657 -22.33877,-47.56574 -22.33826,-47.56644 -22.33792,-47.56575 -22.3371,-47.56611 -22.33648,-47.5649 -22.33516,-47.56529 -22.3347,-47.56493 -22.33437,-47.56525 -22.33398,-47.56467 -22.33394,-47.56488 -22.33362)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'distrito-industrial'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Grande Cervezão', 'grande-cervezao', 'sp-rio-claro-grande-cervezao', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.5705 -22.38696,-47.57229 -22.38708,-47.57657 -22.3783,-47.57872 -22.37697,-47.58679 -22.36793,-47.58737 -22.36552,-47.58569 -22.36448,-47.58582 -22.36268,-47.58484 -22.3625,-47.58509 -22.36202,-47.5846 -22.36166,-47.58458 -22.36082,-47.58362 -22.36149,-47.58346 -22.36019,-47.58255 -22.36047,-47.58325 -22.35961,-47.58318 -22.3579,-47.58237 -22.35812,-47.58251 -22.35704,-47.58095 -22.35564,-47.58037 -22.3557,-47.57997 -22.35623,-47.57864 -22.35581,-47.57862 -22.35506,-47.57757 -22.35539,-47.57669 -22.35517,-47.57673 -22.35459,-47.57612 -22.35471,-47.57585 -22.35393,-47.57425 -22.35527,-47.57363 -22.35479,-47.57288 -22.35532,-47.57172 -22.35493,-47.57119 -22.35411,-47.5713 -22.35381,-47.57186 -22.35388,-47.5715 -22.35333,-47.57215 -22.35337,-47.57206 -22.35229,-47.57077 -22.35317,-47.57135 -22.35606,-47.57086 -22.35866,-47.57105 -22.36002,-47.57051 -22.36126,-47.56942 -22.36723,-47.56726 -22.36971,-47.5661 -22.37256,-47.56402 -22.37584,-47.56361 -22.37572,-47.56272 -22.37857,-47.56204 -22.38634,-47.56162 -22.38776,-47.56351 -22.38677,-47.5705 -22.38696)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'grande-cervezao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Inocoop', 'inocoop', 'sp-rio-claro-inocoop', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.58047 -22.42776,-47.58514 -22.421,-47.5833 -22.42027,-47.5835 -22.41952,-47.5819 -22.41916,-47.57976 -22.41902,-47.57885 -22.42008,-47.57857 -22.41991,-47.57774 -22.41978,-47.56998 -22.43498,-47.57097 -22.43655,-47.57166 -22.44055,-47.58047 -22.42776)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'inocoop'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Jardim América', 'jardim-america', 'sp-rio-claro-jardim-america', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.55699 -22.3818,-47.55603 -22.37768,-47.54674 -22.38028,-47.55045 -22.38361,-47.54831 -22.38507,-47.54929 -22.38558,-47.55001 -22.38796,-47.55203 -22.38825,-47.55416 -22.38771,-47.55763 -22.39772,-47.55952 -22.39833,-47.55996 -22.3945,-47.55699 -22.3818)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'jardim-america'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'sp-rio-claro-jardim-das-palmeiras', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.58574 -22.43666,-47.58897 -22.43197,-47.59193 -22.43136,-47.59098 -22.42883,-47.59109 -22.42827,-47.59202 -22.42796,-47.59346 -22.42825,-47.59339 -22.42778,-47.59381 -22.42754,-47.59476 -22.42778,-47.59392 -22.42685,-47.59478 -22.42604,-47.59428 -22.42536,-47.59363 -22.42399,-47.59393 -22.42268,-47.59122 -22.42097,-47.58833 -22.42041,-47.58624 -22.42131,-47.58514 -22.421,-47.57835 -22.43086,-47.57876 -22.43117,-47.5784 -22.43238,-47.57741 -22.43367,-47.58242 -22.43468,-47.58244 -22.43818,-47.58511 -22.43825,-47.58857 -22.43723,-47.58817 -22.43609,-47.58574 -22.43666)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'jardim-das-palmeiras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Jardim Floridiana', 'jardim-floridiana', 'sp-rio-claro-jardim-floridiana', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.56237 -22.38153,-47.56272 -22.37857,-47.56365 -22.37533,-47.55929 -22.37488,-47.55927 -22.37425,-47.55485 -22.37344,-47.55897 -22.39025,-47.56002 -22.39492,-47.55968 -22.39838,-47.561 -22.38909,-47.56204 -22.38634,-47.56237 -22.38153)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'jardim-floridiana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Jardim Guanabara', 'jardim-guanabara', 'sp-rio-claro-jardim-guanabara', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.58248 -22.43841,-47.58242 -22.43468,-47.57741 -22.43367,-47.5784 -22.43238,-47.57876 -22.43117,-47.57835 -22.43086,-47.57166 -22.44055,-47.5727 -22.44464,-47.57975 -22.4445,-47.58544 -22.44608,-47.58302 -22.44181,-47.58248 -22.43841)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'jardim-guanabara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Jardim Nova Rio Claro', 'jardim-nova-rio-claro', 'sp-rio-claro-jardim-nova-rio-claro', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.60271 -22.43064,-47.60308 -22.42927,-47.60048 -22.42961,-47.59939 -22.42929,-47.59825 -22.42964,-47.59516 -22.42896,-47.59536 -22.42841,-47.59485 -22.42811,-47.59252 -22.42825,-47.59202 -22.42796,-47.59094 -22.42853,-47.59204 -22.43183,-47.59279 -22.43264,-47.59535 -22.43413,-47.59579 -22.43311,-47.6016 -22.43403,-47.60271 -22.43064)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'jardim-nova-rio-claro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Jardim Novo Wenzel', 'jardim-novo-wenzel', 'sp-rio-claro-jardim-novo-wenzel', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.6063 -22.40519,-47.60563 -22.4026,-47.60295 -22.40278,-47.59836 -22.40565,-47.59923 -22.40672,-47.59852 -22.40734,-47.59875 -22.4081,-47.59826 -22.40838,-47.59961 -22.41013,-47.59982 -22.41201,-47.59865 -22.41262,-47.59945 -22.41318,-47.59992 -22.41341,-47.6076 -22.41295,-47.60824 -22.41235,-47.60496 -22.41046,-47.60735 -22.40838,-47.6072 -22.40705,-47.6063 -22.40519)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'jardim-novo-wenzel'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Jardim Novo/Terra Nova', 'jardim-novo-terra-nova', 'sp-rio-claro-jardim-novo-terra-nova', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.5742 -22.46299,-47.57711 -22.46175,-47.57607 -22.45947,-47.57899 -22.45901,-47.58155 -22.45959,-47.58483 -22.45915,-47.58555 -22.45843,-47.58469 -22.45572,-47.58658 -22.45529,-47.59269 -22.45213,-47.59226 -22.45025,-47.59301 -22.45055,-47.59342 -22.44954,-47.59458 -22.44917,-47.59411 -22.44837,-47.59422 -22.44788,-47.59475 -22.44768,-47.59522 -22.44804,-47.59666 -22.44685,-47.5961 -22.44629,-47.59524 -22.44646,-47.59496 -22.44433,-47.59408 -22.44527,-47.59365 -22.44435,-47.59267 -22.4444,-47.59099 -22.44073,-47.59066 -22.43919,-47.59098 -22.43783,-47.59198 -22.43729,-47.59226 -22.43768,-47.59291 -22.43764,-47.59383 -22.43669,-47.59397 -22.43601,-47.59577 -22.43638,-47.59544 -22.43561,-47.59646 -22.43551,-47.59686 -22.43466,-47.59317 -22.4329,-47.59215 -22.43203,-47.59193 -22.43136,-47.58897 -22.43197,-47.58574 -22.43666,-47.58817 -22.43609,-47.58857 -22.43723,-47.58511 -22.43825,-47.58244 -22.43818,-47.58309 -22.4418,-47.58885 -22.44264,-47.58862 -22.44452,-47.58482 -22.44443,-47.58544 -22.44608,-47.57975 -22.4445,-47.57322 -22.44487,-47.57259 -22.44466,-47.57166 -22.44055,-47.56563 -22.44921,-47.56113 -22.45342,-47.56001 -22.45186,-47.55927 -22.45164,-47.55924 -22.45049,-47.55811 -22.45016,-47.5555 -22.45228,-47.55611 -22.45375,-47.55709 -22.45377,-47.55727 -22.45507,-47.55904 -22.45483,-47.55889 -22.45616,-47.55693 -22.45712,-47.55655 -22.45797,-47.55675 -22.45864,-47.55768 -22.45851,-47.55889 -22.45722,-47.55947 -22.45706,-47.5606 -22.45797,-47.56314 -22.45816,-47.56359 -22.45958,-47.56597 -22.46093,-47.56628 -22.46232,-47.56704 -22.46257,-47.56911 -22.46075,-47.56951 -22.46075,-47.5694 -22.46252,-47.56794 -22.4659,-47.57051 -22.46477,-47.57216 -22.46489,-47.57189 -22.46397,-47.5742 -22.46299)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'jardim-novo-terra-nova'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Jardim São Paulo', 'jardim-sao-paulo', 'sp-rio-claro-jardim-sao-paulo', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.58123 -22.41425,-47.59623 -22.39682,-47.59415 -22.39756,-47.59147 -22.40017,-47.58928 -22.40115,-47.5873 -22.40116,-47.58657 -22.40069,-47.58461 -22.40051,-47.58249 -22.40087,-47.58007 -22.40076,-47.578 -22.40012,-47.57569 -22.40006,-47.56988 -22.41353,-47.57774 -22.41978,-47.58123 -22.41425)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'jardim-sao-paulo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Mãe Preta', 'mae-preta', 'sp-rio-claro-mae-preta', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.54257 -22.37981,-47.54291 -22.37957,-47.5424 -22.3789,-47.54341 -22.37803,-47.55498 -22.37452,-47.55253 -22.36371,-47.54795 -22.36462,-47.54682 -22.36346,-47.54603 -22.36363,-47.54639 -22.36519,-47.54235 -22.36668,-47.54125 -22.36555,-47.53841 -22.36442,-47.53744 -22.36751,-47.53653 -22.36903,-47.53546 -22.3698,-47.53544 -22.37088,-47.53506 -22.37078,-47.5345 -22.3722,-47.53464 -22.37318,-47.53379 -22.37445,-47.53387 -22.37542,-47.53287 -22.37656,-47.5339 -22.37762,-47.53479 -22.3794,-47.53424 -22.38292,-47.5346 -22.384,-47.53531 -22.38464,-47.53412 -22.3883,-47.53456 -22.39044,-47.53403 -22.39173,-47.54239 -22.38318,-47.54257 -22.37981)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'mae-preta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Recanto Paraíso', 'recanto-paraiso', 'sp-rio-claro-recanto-paraiso', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.58652 -22.3916,-47.58412 -22.39745,-47.58475 -22.39904,-47.58416 -22.40058,-47.5864 -22.40065,-47.5873 -22.40116,-47.58965 -22.40107,-47.59147 -22.40017,-47.5938 -22.39782,-47.59513 -22.39713,-47.5959 -22.39674,-47.59472 -22.39447,-47.59503 -22.39056,-47.59339 -22.38641,-47.59194 -22.38492,-47.58903 -22.38327,-47.58788 -22.38312,-47.58003 -22.38408,-47.5782 -22.38515,-47.58118 -22.39029,-47.5829 -22.38793,-47.58348 -22.38793,-47.58544 -22.38845,-47.58442 -22.39085,-47.58652 -22.3916)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'recanto-paraiso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Residencial Florença', 'residencial-florenca', 'sp-rio-claro-residencial-florenca', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.53841 -22.36442,-47.53865 -22.36238,-47.53805 -22.36111,-47.53802 -22.35871,-47.53735 -22.35688,-47.51443 -22.36285,-47.51468 -22.36511,-47.516 -22.36589,-47.51819 -22.3689,-47.51915 -22.36887,-47.52054 -22.37121,-47.52169 -22.37221,-47.52287 -22.37451,-47.5245 -22.37501,-47.52504 -22.37456,-47.5266 -22.3749,-47.52707 -22.37599,-47.52844 -22.37675,-47.53089 -22.37584,-47.53319 -22.37642,-47.53387 -22.37542,-47.53381 -22.37436,-47.53464 -22.37318,-47.53486 -22.37098,-47.53544 -22.37088,-47.53546 -22.3698,-47.53653 -22.36903,-47.53744 -22.36751,-47.53841 -22.36442)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'residencial-florenca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Santa Maria', 'santa-maria', 'sp-rio-claro-santa-maria', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.58246 -22.38377,-47.58788 -22.38312,-47.58941 -22.38344,-47.58998 -22.38185,-47.5906 -22.38131,-47.59755 -22.37796,-47.5971 -22.37718,-47.59718 -22.37539,-47.59669 -22.37438,-47.59573 -22.37411,-47.59546 -22.37498,-47.59502 -22.37491,-47.59489 -22.37395,-47.59555 -22.37387,-47.59564 -22.37302,-47.595 -22.37309,-47.59459 -22.37239,-47.59391 -22.3725,-47.59269 -22.37164,-47.59163 -22.37237,-47.59163 -22.372,-47.59108 -22.3719,-47.59121 -22.37131,-47.59072 -22.37109,-47.59028 -22.3714,-47.5885 -22.37115,-47.58805 -22.37096,-47.58808 -22.37034,-47.58689 -22.36992,-47.58774 -22.36857,-47.58819 -22.36898,-47.58837 -22.36848,-47.58774 -22.36801,-47.58773 -22.36748,-47.58822 -22.36717,-47.58737 -22.36552,-47.58671 -22.36818,-47.5861 -22.36907,-47.57865 -22.37704,-47.57668 -22.37817,-47.57419 -22.38319,-47.57563 -22.3838,-47.57591 -22.38317,-47.57643 -22.38342,-47.57717 -22.38191,-47.58021 -22.38254,-47.58048 -22.38367,-47.58094 -22.38396,-47.58246 -22.38377)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'santa-maria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Santana', 'santana', 'sp-rio-claro-santana', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.57274 -22.40677,-47.57546 -22.40009,-47.57392 -22.40025,-47.57696 -22.3961,-47.57444 -22.39531,-47.57475 -22.39455,-47.57281 -22.39488,-47.56527 -22.39259,-47.56578 -22.39094,-47.56282 -22.39006,-47.56114 -22.39501,-47.56767 -22.3971,-47.56519 -22.40386,-47.56644 -22.40423,-47.56465 -22.40851,-47.57113 -22.41055,-47.57274 -22.40677)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'santana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Vila Nova', 'vila-nova', 'sp-rio-claro-vila-nova', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.55179 -22.3978,-47.55577 -22.39806,-47.55763 -22.39772,-47.55416 -22.38771,-47.55203 -22.38825,-47.54414 -22.38699,-47.5438 -22.388,-47.54309 -22.38835,-47.54146 -22.39049,-47.53854 -22.39299,-47.53453 -22.39433,-47.53539 -22.39579,-47.5365 -22.39586,-47.53692 -22.39658,-47.53563 -22.39798,-47.5356 -22.39889,-47.54443 -22.40156,-47.54479 -22.39734,-47.55179 -22.3978)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'vila-nova'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Vila Paulista', 'vila-paulista', 'sp-rio-claro-vila-paulista', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.5543 -22.43514,-47.55351 -22.43269,-47.55388 -22.42758,-47.55195 -22.42432,-47.55159 -22.42302,-47.55321 -22.41571,-47.54496 -22.414,-47.54724 -22.41777,-47.5485 -22.41862,-47.54681 -22.4213,-47.54727 -22.42189,-47.54686 -22.42247,-47.54742 -22.42305,-47.54727 -22.42387,-47.54666 -22.42371,-47.54635 -22.42489,-47.54717 -22.42524,-47.54748 -22.42586,-47.54693 -22.42729,-47.54721 -22.42871,-47.54334 -22.42919,-47.53673 -22.42605,-47.53646 -22.4256,-47.53612 -22.42572,-47.53601 -22.42655,-47.53136 -22.42979,-47.53173 -22.43036,-47.53256 -22.43243,-47.53494 -22.43407,-47.53692 -22.43697,-47.53908 -22.43856,-47.54149 -22.43905,-47.54266 -22.44013,-47.54615 -22.44618,-47.55231 -22.44893,-47.5555 -22.45228,-47.55811 -22.45016,-47.55702 -22.44962,-47.55659 -22.44831,-47.55738 -22.44793,-47.55752 -22.44729,-47.55686 -22.44653,-47.55739 -22.44598,-47.55682 -22.4457,-47.55745 -22.44524,-47.55693 -22.44487,-47.55714 -22.44364,-47.55658 -22.44292,-47.5575 -22.4426,-47.55629 -22.44176,-47.55687 -22.44068,-47.55685 -22.43941,-47.5543 -22.43514)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'vila-paulista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Rio Claro', 'rio-claro', 'Wenzel', 'wenzel', 'sp-rio-claro-wenzel', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'rio-claro', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.58154 -22.3898,-47.58118 -22.39029,-47.58018 -22.3886,-47.57872 -22.39214,-47.57776 -22.3918,-47.57734 -22.3907,-47.57625 -22.39035,-47.57444 -22.39531,-47.57696 -22.3961,-47.57392 -22.40025,-47.57604 -22.40007,-47.578 -22.40012,-47.58007 -22.40076,-47.58416 -22.40058,-47.58475 -22.39904,-47.58412 -22.39745,-47.58652 -22.3916,-47.58442 -22.39085,-47.58544 -22.38845,-47.5829 -22.38793,-47.58154 -22.3898)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'rio-claro' AND n.slug = 'wenzel'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Santa Cruz das Palmeiras (3546306) — 35 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'santa-cruz-das-palmeiras', 'Santa Cruz das Palmeiras', '/maps/sp-santa-cruz-das-palmeiras.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '10', '10', 'sp-santa-cruz-das-palmeiras-10', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.25128 -21.82781,-47.25171 -21.82861,-47.2526 -21.82822,-47.25347 -21.8299,-47.25412 -21.82983,-47.25601 -21.83063,-47.25619 -21.82998,-47.25658 -21.82936,-47.25496 -21.8262,-47.25128 -21.82781)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '10'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '11', '11', 'sp-santa-cruz-das-palmeiras-11', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.25465 -21.82298,-47.2561 -21.82573,-47.25496 -21.8262,-47.25658 -21.82936,-47.25747 -21.82841,-47.258 -21.82797,-47.25768 -21.82736,-47.25521 -21.82273,-47.25465 -21.82298)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '11'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '12', '12', 'sp-santa-cruz-das-palmeiras-12', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.25283 -21.82006,-47.25887 -21.81354,-47.2475 -21.81259,-47.25183 -21.80836,-47.24959 -21.80818,-47.2459 -21.8102,-47.24477 -21.81235,-47.23672 -21.81165,-47.24037 -21.81731,-47.24346 -21.81928,-47.24646 -21.82246,-47.24954 -21.82098,-47.25055 -21.82245,-47.25086 -21.82213,-47.25125 -21.82295,-47.25179 -21.82267,-47.25229 -21.82367,-47.25437 -21.82307,-47.25283 -21.82006)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '12'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '13', '13', 'sp-santa-cruz-das-palmeiras-13', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.24017 -21.81904,-47.24137 -21.81899,-47.24181 -21.81936,-47.24004 -21.82129,-47.24182 -21.82246,-47.2427 -21.82585,-47.24236 -21.82267,-47.24283 -21.82107,-47.24415 -21.81998,-47.24123 -21.81783,-47.24017 -21.81904)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '13'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '14', '14', 'sp-santa-cruz-das-palmeiras-14', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.24103 -21.82373,-47.2404 -21.82353,-47.23933 -21.82473,-47.23813 -21.82379,-47.23624 -21.82577,-47.24066 -21.82762,-47.23959 -21.82997,-47.24237 -21.82749,-47.24363 -21.82721,-47.24269 -21.82597,-47.24182 -21.82246,-47.24103 -21.82373)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '14'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '15', '15', 'sp-santa-cruz-das-palmeiras-15', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.2439 -21.82926,-47.24478 -21.83097,-47.2436 -21.83358,-47.2454 -21.83359,-47.24584 -21.832,-47.24655 -21.83098,-47.24534 -21.82862,-47.2439 -21.82926)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '15'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '16', '16', 'sp-santa-cruz-das-palmeiras-16', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.24861 -21.83422,-47.25026 -21.83753,-47.25099 -21.83665,-47.2505 -21.83563,-47.25147 -21.83517,-47.25056 -21.83335,-47.24861 -21.83422)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '16'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '17', '17', 'sp-santa-cruz-das-palmeiras-17', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.25255 -21.83465,-47.25159 -21.83288,-47.25056 -21.83335,-47.25147 -21.83517,-47.2505 -21.83563,-47.25099 -21.83665,-47.24948 -21.83821,-47.24653 -21.83924,-47.24716 -21.8403,-47.24787 -21.84012,-47.25074 -21.8397,-47.25185 -21.83904,-47.25447 -21.83702,-47.25612 -21.83496,-47.25458 -21.83373,-47.25255 -21.83465)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '17'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '18', '18', 'sp-santa-cruz-das-palmeiras-18', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.25347 -21.8299,-47.25261 -21.8303,-47.25309 -21.83126,-47.25396 -21.83289,-47.25451 -21.83262,-47.25494 -21.83338,-47.25458 -21.83373,-47.25614 -21.83493,-47.25793 -21.83153,-47.25412 -21.82983,-47.25347 -21.8299)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '18'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '19', '19', 'sp-santa-cruz-das-palmeiras-19', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.25558 -21.82346,-47.25667 -21.8255,-47.25834 -21.82472,-47.25858 -21.82513,-47.25979 -21.82356,-47.26075 -21.82532,-47.26239 -21.8219,-47.25899 -21.82152,-47.25558 -21.82346)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '19'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '20', '20', 'sp-santa-cruz-das-palmeiras-20', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.26063 -21.81599,-47.25887 -21.81354,-47.25283 -21.82006,-47.25437 -21.82307,-47.25521 -21.82273,-47.25558 -21.82346,-47.25771 -21.82222,-47.25899 -21.82152,-47.26246 -21.82183,-47.26389 -21.82069,-47.26249 -21.81957,-47.26063 -21.81599)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '20'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '21', '21', 'sp-santa-cruz-das-palmeiras-21', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.2411 -21.82011,-47.24181 -21.81936,-47.24137 -21.81899,-47.24017 -21.81904,-47.23552 -21.82428,-47.23197 -21.82771,-47.23393 -21.82832,-47.23813 -21.82379,-47.23933 -21.82473,-47.2404 -21.82353,-47.24103 -21.82373,-47.24172 -21.82263,-47.24004 -21.82129,-47.2411 -21.82011)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '21'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '22', '22', 'sp-santa-cruz-das-palmeiras-22', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.23398 -21.82827,-47.23725 -21.82945,-47.23606 -21.8285,-47.2371 -21.82737,-47.23805 -21.82635,-47.23624 -21.82577,-47.23398 -21.82827)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '22'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '23', '23', 'sp-santa-cruz-das-palmeiras-23', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.2371 -21.82737,-47.24022 -21.82855,-47.24067 -21.82767,-47.23784 -21.82657,-47.2371 -21.82737)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '23'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '24', '24', 'sp-santa-cruz-das-palmeiras-24', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.23725 -21.82945,-47.23952 -21.8299,-47.23998 -21.82897,-47.24022 -21.82855,-47.23984 -21.82827,-47.2371 -21.82737,-47.23606 -21.8285,-47.23725 -21.82945)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '24'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '25', '25', 'sp-santa-cruz-das-palmeiras-25', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.24519 -21.83645,-47.24516 -21.83603,-47.24321 -21.83602,-47.2436 -21.83358,-47.24478 -21.83097,-47.2439 -21.82926,-47.24319 -21.8296,-47.24353 -21.83024,-47.24175 -21.83105,-47.23961 -21.83009,-47.24086 -21.8355,-47.24064 -21.8378,-47.24124 -21.83918,-47.24314 -21.8403,-47.24669 -21.83944,-47.24534 -21.83783,-47.24519 -21.83645)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '25'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '26', '26', 'sp-santa-cruz-das-palmeiras-26', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.24321 -21.83602,-47.24516 -21.83603,-47.2454 -21.83369,-47.2436 -21.83358,-47.24321 -21.83602)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '26'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '27', '27', 'sp-santa-cruz-das-palmeiras-27', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.2454 -21.83369,-47.24519 -21.83645,-47.246 -21.83575,-47.24861 -21.83422,-47.24757 -21.83315,-47.24608 -21.83443,-47.2454 -21.83369)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '27'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '28', '28', 'sp-santa-cruz-das-palmeiras-28', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.24519 -21.83645,-47.24534 -21.83783,-47.24653 -21.83924,-47.24768 -21.83894,-47.246 -21.83575,-47.24519 -21.83645)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '28'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '29', '29', 'sp-santa-cruz-das-palmeiras-29', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.246 -21.83575,-47.24768 -21.83894,-47.24867 -21.8386,-47.24718 -21.83556,-47.24675 -21.83511,-47.246 -21.83575)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '29'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '30', '30', 'sp-santa-cruz-das-palmeiras-30', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.24675 -21.83511,-47.24867 -21.8386,-47.24921 -21.83836,-47.25026 -21.83753,-47.24861 -21.83422,-47.24675 -21.83511)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '30'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '31', '31', 'sp-santa-cruz-das-palmeiras-31', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.26011 -21.82417,-47.25979 -21.82356,-47.25858 -21.82513,-47.25834 -21.82472,-47.25667 -21.8255,-47.258 -21.82797,-47.25658 -21.82936,-47.25601 -21.83063,-47.25793 -21.83153,-47.25923 -21.82955,-47.26169 -21.82713,-47.26011 -21.82417)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '31'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '32', '32', 'sp-santa-cruz-das-palmeiras-32', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.26736 -21.81455,-47.26617 -21.81417,-47.25887 -21.81354,-47.26049 -21.81577,-47.26249 -21.81957,-47.26389 -21.82069,-47.26232 -21.82184,-47.26075 -21.82532,-47.26169 -21.82713,-47.26233 -21.82625,-47.26345 -21.82372,-47.26432 -21.82271,-47.26621 -21.82203,-47.2685 -21.82186,-47.27131 -21.82039,-47.27116 -21.81826,-47.27429 -21.81507,-47.26892 -21.8144,-47.26736 -21.81455)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '32'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '33', '33', 'sp-santa-cruz-das-palmeiras-33', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.23797 -21.8169,-47.23611 -21.81893,-47.23423 -21.81948,-47.23133 -21.82167,-47.2295 -21.8248,-47.22823 -21.82591,-47.22914 -21.82673,-47.23197 -21.82771,-47.23491 -21.82495,-47.24123 -21.81783,-47.2399 -21.81687,-47.23905 -21.81562,-47.23797 -21.8169)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '33'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '34', '34', 'sp-santa-cruz-das-palmeiras-34', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.23961 -21.83009,-47.23518 -21.82875,-47.23148 -21.82754,-47.23096 -21.83341,-47.23987 -21.83196,-47.23961 -21.83009)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '34'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', '35', '35', 'sp-santa-cruz-das-palmeiras-35', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.25074 -21.8397,-47.25117 -21.84042,-47.25229 -21.84084,-47.25392 -21.84247,-47.25447 -21.84203,-47.2541 -21.84168,-47.25108 -21.83948,-47.25074 -21.8397)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = '35'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', 'Bairro 1', 'bairro-1', 'sp-santa-cruz-das-palmeiras-bairro-1', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.24746 -21.8263,-47.24707 -21.82648,-47.24883 -21.82993,-47.25085 -21.82901,-47.25171 -21.82861,-47.24994 -21.82523,-47.24746 -21.8263)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = 'bairro-1'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', 'Bairro 2', 'bairro-2', 'sp-santa-cruz-das-palmeiras-bairro-2', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.25171 -21.82861,-47.24982 -21.82949,-47.25166 -21.83285,-47.2535 -21.83199,-47.25261 -21.8303,-47.25347 -21.8299,-47.2526 -21.82822,-47.25171 -21.82861)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = 'bairro-2'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', 'Bairro 3', 'bairro-3', 'sp-santa-cruz-das-palmeiras-bairro-3', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.25437 -21.82307,-47.24937 -21.82412,-47.25039 -21.8261,-47.25128 -21.82781,-47.2561 -21.82573,-47.25465 -21.82298,-47.25437 -21.82307)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = 'bairro-3'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', 'Bairro 4', 'bairro-4', 'sp-santa-cruz-das-palmeiras-bairro-4', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.24628 -21.82235,-47.24746 -21.8263,-47.24994 -21.82523,-47.24937 -21.82412,-47.25229 -21.82367,-47.25179 -21.82267,-47.25125 -21.82295,-47.25086 -21.82213,-47.25055 -21.82245,-47.24954 -21.82098,-47.24628 -21.82235)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = 'bairro-4'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', 'Bairro 5', 'bairro-5', 'sp-santa-cruz-das-palmeiras-bairro-5', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.24707 -21.82648,-47.24746 -21.8263,-47.24625 -21.82225,-47.24415 -21.81998,-47.24283 -21.82107,-47.24244 -21.82342,-47.24269 -21.82597,-47.24363 -21.82721,-47.24237 -21.82749,-47.23978 -21.82997,-47.24014 -21.83032,-47.24159 -21.83106,-47.24353 -21.83024,-47.24319 -21.8296,-47.24758 -21.82749,-47.24707 -21.82648)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = 'bairro-5'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', 'Bairro 6', 'bairro-6', 'sp-santa-cruz-das-palmeiras-bairro-6', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.24534 -21.82862,-47.24655 -21.83098,-47.24883 -21.82993,-47.24758 -21.82749,-47.24534 -21.82862)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = 'bairro-6'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', 'Bairro 7', 'bairro-7', 'sp-santa-cruz-das-palmeiras-bairro-7', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.24883 -21.82993,-47.24625 -21.83121,-47.2454 -21.83369,-47.24608 -21.83443,-47.24834 -21.83247,-47.24797 -21.83208,-47.24908 -21.83128,-47.2494 -21.83107,-47.24968 -21.83163,-47.25066 -21.83121,-47.24982 -21.82949,-47.24883 -21.82993)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = 'bairro-7'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', 'Bairro 8', 'bairro-8', 'sp-santa-cruz-das-palmeiras-bairro-8', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.24757 -21.83315,-47.24861 -21.83422,-47.25159 -21.83288,-47.25066 -21.83121,-47.24968 -21.83163,-47.2494 -21.83107,-47.24797 -21.83208,-47.24834 -21.83247,-47.24757 -21.83315)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = 'bairro-8'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Cruz das Palmeiras', 'santa-cruz-das-palmeiras', 'Bairro 9', 'bairro-9', 'sp-santa-cruz-das-palmeiras-bairro-9', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-cruz-das-palmeiras', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.25159 -21.83288,-47.25255 -21.83465,-47.25458 -21.83373,-47.25494 -21.83338,-47.25451 -21.83262,-47.25396 -21.83289,-47.2535 -21.83199,-47.25159 -21.83288)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-cruz-das-palmeiras' AND n.slug = 'bairro-9'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Santa Gertrudes (3546702) — 12 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'santa-gertrudes', 'Santa Gertrudes', '/maps/sp-santa-gertrudes.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Gertrudes', 'santa-gertrudes', 'Centro', 'centro', 'sp-santa-gertrudes-centro', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-gertrudes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.52301 -22.45872,-47.52241 -22.45909,-47.52288 -22.45967,-47.53189 -22.45934,-47.53291 -22.46041,-47.53288 -22.45478,-47.53416 -22.45166,-47.53435 -22.45066,-47.53032 -22.45161,-47.52686 -22.45337,-47.52443 -22.4541,-47.52193 -22.4543,-47.52084 -22.45399,-47.52073 -22.45454,-47.52196 -22.45612,-47.52349 -22.45594,-47.52365 -22.4571,-47.52204 -22.45734,-47.52301 -22.45872)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-gertrudes' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Gertrudes', 'santa-gertrudes', 'Distrito Industrial I', 'distrito-industrial-i', 'sp-santa-gertrudes-distrito-industrial-i', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-gertrudes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.55215 -22.45462,-47.54715 -22.45748,-47.54164 -22.45987,-47.53642 -22.46152,-47.53347 -22.46184,-47.53477 -22.46653,-47.53716 -22.4692,-47.5403 -22.47264,-47.56343 -22.45936,-47.56314 -22.45816,-47.5606 -22.45797,-47.55947 -22.45706,-47.55889 -22.45722,-47.55768 -22.45851,-47.55675 -22.45864,-47.55655 -22.45797,-47.55693 -22.45712,-47.55889 -22.45616,-47.55904 -22.45483,-47.55727 -22.45507,-47.55709 -22.45377,-47.55611 -22.45375,-47.5555 -22.45228,-47.55215 -22.45462)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-gertrudes' AND n.slug = 'distrito-industrial-i'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Gertrudes', 'santa-gertrudes', 'Distrito Industrial II', 'distrito-industrial-ii', 'sp-santa-gertrudes-distrito-industrial-ii', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-gertrudes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.52316 -22.46295,-47.51757 -22.46524,-47.51521 -22.47085,-47.51921 -22.47139,-47.52796 -22.47159,-47.52841 -22.47753,-47.53257 -22.47719,-47.5403 -22.47264,-47.53535 -22.46725,-47.53467 -22.46626,-47.53347 -22.46184,-47.52869 -22.46182,-47.52316 -22.46295)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-gertrudes' AND n.slug = 'distrito-industrial-ii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Gertrudes', 'santa-gertrudes', 'Jardim Bom Sucesso', 'jardim-bom-sucesso', 'sp-santa-gertrudes-jardim-bom-sucesso', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-gertrudes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.53862 -22.46044,-47.54044 -22.4603,-47.54414 -22.45885,-47.54141 -22.45843,-47.54159 -22.45743,-47.54217 -22.45748,-47.5424 -22.45609,-47.54121 -22.45598,-47.54111 -22.45319,-47.54106 -22.45144,-47.5398 -22.45156,-47.53985 -22.45278,-47.53916 -22.4528,-47.53744 -22.45658,-47.5376 -22.46073,-47.53862 -22.46044)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-gertrudes' AND n.slug = 'jardim-bom-sucesso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Gertrudes', 'santa-gertrudes', 'Jardim d''Itália', 'jardim-d-italia', 'sp-santa-gertrudes-jardim-d-italia', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-gertrudes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.52972 -22.46182,-47.53347 -22.46184,-47.53347 -22.46121,-47.53189 -22.45934,-47.52894 -22.45945,-47.52282 -22.45963,-47.52312 -22.46285,-47.52972 -22.46182)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-gertrudes' AND n.slug = 'jardim-d-italia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Gertrudes', 'santa-gertrudes', 'Jardim Luciana', 'jardim-luciana', 'sp-santa-gertrudes-jardim-luciana', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-gertrudes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.53283 -22.45564,-47.53286 -22.4603,-47.53345 -22.46111,-47.53347 -22.46184,-47.53642 -22.46152,-47.54044 -22.4603,-47.5376 -22.46073,-47.53744 -22.45658,-47.53916 -22.4528,-47.53985 -22.45278,-47.53952 -22.45091,-47.53423 -22.45119,-47.53302 -22.4542,-47.53283 -22.45564)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-gertrudes' AND n.slug = 'jardim-luciana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Gertrudes', 'santa-gertrudes', 'Jardim Parque Industrial', 'jardim-parque-industrial', 'sp-santa-gertrudes-jardim-parque-industrial', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-gertrudes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.53876 -22.44932,-47.54285 -22.44796,-47.54615 -22.44618,-47.54592 -22.4458,-47.54346 -22.44605,-47.53975 -22.44577,-47.53641 -22.44997,-47.53575 -22.45037,-47.53876 -22.44932)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-gertrudes' AND n.slug = 'jardim-parque-industrial'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Gertrudes', 'santa-gertrudes', 'Jardim Paulista', 'jardim-paulista', 'sp-santa-gertrudes-jardim-paulista', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-gertrudes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.54132 -22.44584,-47.54592 -22.4458,-47.54389 -22.44226,-47.53637 -22.44521,-47.53678 -22.44612,-47.53632 -22.44752,-47.53487 -22.44987,-47.53454 -22.44987,-47.53435 -22.45066,-47.53641 -22.44997,-47.53975 -22.44577,-47.54132 -22.44584)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-gertrudes' AND n.slug = 'jardim-paulista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Gertrudes', 'santa-gertrudes', 'Jardim Residencial Indaiá', 'jardim-residencial-indaia', 'sp-santa-gertrudes-jardim-residencial-indaia', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-gertrudes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.54664 -22.45445,-47.54768 -22.45333,-47.54845 -22.45139,-47.54983 -22.45203,-47.54989 -22.45267,-47.55073 -22.45254,-47.55106 -22.45316,-47.55179 -22.45292,-47.55215 -22.45462,-47.5555 -22.45228,-47.55231 -22.44893,-47.54615 -22.44618,-47.54245 -22.44813,-47.53435 -22.45066,-47.53426 -22.45118,-47.53952 -22.45091,-47.5398 -22.45156,-47.54204 -22.45156,-47.5427 -22.45221,-47.5438 -22.45227,-47.54425 -22.45274,-47.54408 -22.4531,-47.54481 -22.45329,-47.54495 -22.4541,-47.54465 -22.45465,-47.54347 -22.4551,-47.54501 -22.45606,-47.54527 -22.4553,-47.54569 -22.45607,-47.54624 -22.45618,-47.54664 -22.45445)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-gertrudes' AND n.slug = 'jardim-residencial-indaia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Gertrudes', 'santa-gertrudes', 'Jardim Residencial Iporanga', 'jardim-residencial-iporanga', 'sp-santa-gertrudes-jardim-residencial-iporanga', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-gertrudes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.54609 -22.45798,-47.55215 -22.45462,-47.55179 -22.45292,-47.55106 -22.45316,-47.55073 -22.45254,-47.54989 -22.45267,-47.54983 -22.45203,-47.54845 -22.45139,-47.54768 -22.45333,-47.54662 -22.45449,-47.54624 -22.45618,-47.54569 -22.45607,-47.54527 -22.4553,-47.5451 -22.45607,-47.54347 -22.4551,-47.54465 -22.45465,-47.54481 -22.45329,-47.54408 -22.4531,-47.54425 -22.45274,-47.5438 -22.45227,-47.54289 -22.45229,-47.54204 -22.45156,-47.54106 -22.45144,-47.54121 -22.45598,-47.5424 -22.45609,-47.54217 -22.45748,-47.54159 -22.45743,-47.54141 -22.45843,-47.54414 -22.45885,-47.54609 -22.45798)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-gertrudes' AND n.slug = 'jardim-residencial-iporanga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Gertrudes', 'santa-gertrudes', 'Parque dos Jequitibás', 'parque-dos-jequitibas', 'sp-santa-gertrudes-parque-dos-jequitibas', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-gertrudes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.53963 -22.44402,-47.54389 -22.44226,-47.54266 -22.44013,-47.54149 -22.43905,-47.52995 -22.43823,-47.53102 -22.4393,-47.53304 -22.43957,-47.53441 -22.44019,-47.53498 -22.44138,-47.53501 -22.44251,-47.5357 -22.44328,-47.53637 -22.44521,-47.53963 -22.44402)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-gertrudes' AND n.slug = 'parque-dos-jequitibas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santa Gertrudes', 'santa-gertrudes', 'Santa Catarina', 'santa-catarina', 'sp-santa-gertrudes-santa-catarina', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santa-gertrudes', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.51757 -22.46524,-47.52316 -22.46295,-47.52282 -22.45963,-47.52241 -22.45909,-47.52301 -22.45872,-47.52204 -22.45734,-47.52365 -22.4571,-47.52349 -22.45594,-47.52196 -22.45612,-47.52073 -22.45454,-47.52084 -22.45399,-47.52193 -22.4543,-47.52443 -22.4541,-47.52686 -22.45337,-47.53032 -22.45161,-47.53435 -22.45066,-47.53454 -22.44987,-47.53487 -22.44987,-47.53675 -22.4468,-47.5357 -22.44328,-47.53501 -22.44251,-47.53488 -22.441,-47.53419 -22.43992,-47.53102 -22.4393,-47.52995 -22.43823,-47.53972 -22.43871,-47.53692 -22.43697,-47.53494 -22.43407,-47.53275 -22.43258,-47.5061 -22.45391,-47.50225 -22.45003,-47.50086 -22.45051,-47.49907 -22.45592,-47.50136 -22.4577,-47.50172 -22.45875,-47.50102 -22.45954,-47.49339 -22.46435,-47.49485 -22.46693,-47.50252 -22.46239,-47.50578 -22.4671,-47.50467 -22.46959,-47.5052 -22.4705,-47.50974 -22.46856,-47.5112 -22.47058,-47.51665 -22.46749,-47.51757 -22.46524)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santa-gertrudes' AND n.slug = 'santa-catarina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Santo André (3547809) — 113 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'santo-andre', 'Santo André', '/maps/sp-santo-andre.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Acampamento Anchieta', 'acampamento-anchieta', 'sp-santo-andre-acampamento-anchieta', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43232 -23.77516,-46.43171 -23.77956,-46.43119 -23.78078,-46.43159 -23.7812,-46.4314 -23.78178,-46.43174 -23.78241,-46.43256 -23.78246,-46.43324 -23.78124,-46.43362 -23.78162,-46.43351 -23.78211,-46.43415 -23.78259,-46.43452 -23.78242,-46.43472 -23.78158,-46.43534 -23.78293,-46.4365 -23.78294,-46.4361 -23.78114,-46.43705 -23.78198,-46.43785 -23.78096,-46.43737 -23.7825,-46.43857 -23.78247,-46.43834 -23.78286,-46.43916 -23.78348,-46.44024 -23.78339,-46.44089 -23.78291,-46.44107 -23.78336,-46.44159 -23.78331,-46.44105 -23.78448,-46.44173 -23.78499,-46.44217 -23.78446,-46.44256 -23.78563,-46.44363 -23.78543,-46.44381 -23.78469,-46.44463 -23.78495,-46.44461 -23.78443,-46.44548 -23.78515,-46.44606 -23.78428,-46.44597 -23.78378,-46.44758 -23.78213,-46.44748 -23.78463,-46.44856 -23.78485,-46.4495 -23.78349,-46.45014 -23.78532,-46.45141 -23.78437,-46.45135 -23.78241,-46.45197 -23.78181,-46.45222 -23.78045,-46.45142 -23.77989,-46.45103 -23.78003,-46.45107 -23.77951,-46.45051 -23.77897,-46.44937 -23.77905,-46.44872 -23.78017,-46.44868 -23.77888,-46.44707 -23.77846,-46.44632 -23.77777,-46.44392 -23.77751,-46.44396 -23.77657,-46.44427 -23.77692,-46.44517 -23.77666,-46.44518 -23.77541,-46.44637 -23.77723,-46.44758 -23.77755,-46.44797 -23.77719,-46.44783 -23.77784,-46.44846 -23.77813,-46.44918 -23.7777,-46.44916 -23.77845,-46.45145 -23.77817,-46.45154 -23.77704,-46.45222 -23.77581,-46.4525 -23.77592,-46.45224 -23.77815,-46.45267 -23.77913,-46.45338 -23.77852,-46.45382 -23.77861,-46.45424 -23.77713,-46.45456 -23.7773,-46.45433 -23.77916,-46.45257 -23.78126,-46.45291 -23.7818,-46.45452 -23.78161,-46.45465 -23.78389,-46.45623 -23.7831,-46.45773 -23.77959,-46.45825 -23.77998,-46.45779 -23.78178,-46.45943 -23.78209,-46.45714 -23.78307,-46.4559 -23.78445,-46.45723 -23.78635,-46.45696 -23.78504,-46.45728 -23.78457,-46.45872 -23.78419,-46.46029 -23.78476,-46.46197 -23.78253,-46.46404 -23.78125,-46.46457 -23.77896,-46.46383 -23.77802,-46.46252 -23.7785,-46.46213 -23.77827,-46.4618 -23.7763,-46.46027 -23.77534,-46.46192 -23.77306,-46.46085 -23.77276,-46.46054 -23.77085,-46.4598 -23.76993,-46.46019 -23.7695,-46.46021 -23.7672,-46.4576 -23.76821,-46.45723 -23.76745,-46.45533 -23.76747,-46.45395 -23.76857,-46.45186 -23.76941,-46.45058 -23.7709,-46.44799 -23.76954,-46.44472 -23.77027,-46.44465 -23.76904,-46.44423 -23.7687,-46.44215 -23.76923,-46.44174 -23.76765,-46.44109 -23.76687,-46.44018 -23.76716,-46.44078 -23.76942,-46.44033 -23.77052,-46.43838 -23.77136,-46.4376 -23.77091,-46.43695 -23.77105,-46.43746 -23.77427,-46.43685 -23.7756,-46.43698 -23.77648,-46.43232 -23.77516)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'acampamento-anchieta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Araçaúva', 'aracauva', 'sp-santo-andre-aracauva', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32809 -23.72839,-46.32487 -23.73099,-46.32436 -23.73322,-46.32225 -23.73545,-46.3203 -23.73621,-46.31874 -23.73602,-46.31731 -23.73697,-46.31678 -23.73923,-46.31933 -23.7425,-46.32195 -23.74418,-46.3217 -23.74473,-46.32039 -23.74527,-46.31868 -23.74503,-46.32046 -23.74796,-46.32029 -23.74882,-46.32076 -23.74975,-46.32277 -23.75014,-46.32536 -23.75243,-46.32588 -23.7536,-46.32887 -23.75372,-46.33137 -23.75344,-46.33113 -23.75325,-46.33163 -23.75252,-46.33279 -23.75227,-46.3356 -23.75331,-46.33565 -23.75416,-46.33633 -23.754,-46.33677 -23.73888,-46.33891 -23.73901,-46.34155 -23.73438,-46.34113 -23.73258,-46.33839 -23.7314,-46.33791 -23.72973,-46.33796 -23.72813,-46.33658 -23.72571,-46.33552 -23.72556,-46.33294 -23.72732,-46.33091 -23.72652,-46.32911 -23.72814,-46.32809 -23.72839)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'aracauva'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Bangú', 'bangu', 'sp-santo-andre-bangu', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52317 -23.64397,-46.52543 -23.64851,-46.52342 -23.6499,-46.52635 -23.65383,-46.52823 -23.65212,-46.53219 -23.64579,-46.53067 -23.64476,-46.52938 -23.64336,-46.53014 -23.64038,-46.52892 -23.63883,-46.52088 -23.64115,-46.52187 -23.64141,-46.52317 -23.64397)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'bangu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Campestre', 'campestre', 'sp-santo-andre-campestre', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54446 -23.62541,-46.53639 -23.63883,-46.53864 -23.64016,-46.53873 -23.64195,-46.53944 -23.64328,-46.54592 -23.64797,-46.54603 -23.6476,-46.55019 -23.64613,-46.55235 -23.64288,-46.55168 -23.64253,-46.55194 -23.64169,-46.55166 -23.63919,-46.55084 -23.63832,-46.55059 -23.63738,-46.54971 -23.6312,-46.54846 -23.62756,-46.54501 -23.62458,-46.54446 -23.62541)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'campestre'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Campo Grande', 'campo-grande', 'sp-santo-andre-campo-grande', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.38185 -23.77772,-46.38145 -23.77805,-46.38123 -23.77935,-46.38243 -23.77981,-46.38803 -23.78077,-46.40035 -23.78113,-46.40011 -23.76682,-46.39915 -23.76644,-46.39805 -23.76741,-46.39667 -23.76766,-46.39121 -23.76406,-46.38731 -23.76401,-46.38677 -23.76231,-46.3857 -23.76195,-46.38479 -23.76216,-46.38351 -23.76022,-46.38102 -23.75853,-46.37923 -23.75868,-46.37788 -23.75834,-46.37643 -23.75886,-46.37547 -23.75814,-46.36917 -23.76181,-46.36692 -23.76004,-46.36491 -23.76004,-46.36409 -23.75965,-46.36407 -23.75905,-46.36325 -23.75911,-46.36243 -23.75815,-46.36266 -23.75773,-46.36174 -23.75638,-46.36071 -23.75576,-46.35973 -23.75624,-46.3588 -23.75682,-46.35813 -23.75669,-46.35793 -23.75727,-46.35677 -23.75768,-46.35496 -23.75739,-46.35394 -23.75784,-46.35085 -23.75554,-46.34925 -23.75638,-46.34781 -23.75587,-46.34703 -23.75654,-46.34549 -23.75684,-46.34492 -23.75823,-46.3442 -23.75824,-46.34354 -23.75771,-46.34239 -23.7587,-46.33921 -23.75959,-46.33878 -23.76058,-46.34 -23.76143,-46.33907 -23.76368,-46.34155 -23.76697,-46.34223 -23.76728,-46.3425 -23.76861,-46.34469 -23.7722,-46.34318 -23.77306,-46.34374 -23.77438,-46.34344 -23.77476,-46.34434 -23.77463,-46.3441 -23.77349,-46.34474 -23.77329,-46.34504 -23.77393,-46.34612 -23.77455,-46.34705 -23.77433,-46.34764 -23.7751,-46.34911 -23.77349,-46.3503 -23.77354,-46.35162 -23.77547,-46.35261 -23.78027,-46.3541 -23.7815,-46.3547 -23.78177,-46.35573 -23.7797,-46.35676 -23.77942,-46.36037 -23.78042,-46.36236 -23.77994,-46.36358 -23.78195,-46.36419 -23.78242,-46.36585 -23.78271,-46.36935 -23.78221,-46.37045 -23.78244,-46.37396 -23.78018,-46.37665 -23.78221,-46.37817 -23.78201,-46.37876 -23.78096,-46.37847 -23.77958,-46.37881 -23.77872,-46.38004 -23.77821,-46.38079 -23.77738,-46.38185 -23.77772)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'campo-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Casa Branca', 'casa-branca', 'sp-santo-andre-casa-branca', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51954 -23.66406,-46.52092 -23.66398,-46.52168 -23.6634,-46.52262 -23.66057,-46.52246 -23.65896,-46.52109 -23.658,-46.52141 -23.65649,-46.51722 -23.66028,-46.51577 -23.6626,-46.51475 -23.66253,-46.5145 -23.66448,-46.5122 -23.66303,-46.50938 -23.6643,-46.51392 -23.66442,-46.51904 -23.66596,-46.51954 -23.66406)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'casa-branca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Cata Preta', 'cata-preta', 'sp-santo-andre-cata-preta', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50852 -23.71557,-46.50664 -23.71593,-46.50614 -23.71689,-46.50614 -23.7175,-46.50672 -23.71753,-46.50771 -23.7201,-46.50843 -23.71997,-46.50932 -23.71873,-46.5105 -23.71842,-46.5113 -23.71905,-46.51186 -23.71871,-46.51077 -23.71989,-46.51193 -23.72176,-46.51222 -23.72552,-46.5142 -23.72636,-46.51449 -23.72705,-46.5166 -23.72677,-46.51695 -23.72672,-46.51773 -23.72443,-46.51839 -23.72383,-46.51728 -23.72151,-46.51745 -23.71942,-46.51672 -23.71778,-46.51715 -23.71626,-46.51703 -23.71445,-46.5158 -23.71556,-46.51147 -23.71617,-46.51113 -23.71463,-46.50852 -23.71557)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'cata-preta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Centreville', 'centreville', 'sp-santo-andre-centreville', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49677 -23.67673,-46.49784 -23.6776,-46.49868 -23.67765,-46.4995 -23.67543,-46.49658 -23.67589,-46.49591 -23.67284,-46.49394 -23.6726,-46.49301 -23.67333,-46.49306 -23.67438,-46.49244 -23.67456,-46.49324 -23.67824,-46.49452 -23.6783,-46.4947 -23.67923,-46.49598 -23.67914,-46.4969 -23.67766,-46.49677 -23.67673)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'centreville'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Centro', 'centro', 'sp-santo-andre-centro', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5221 -23.66609,-46.52839 -23.66057,-46.53401 -23.65786,-46.53523 -23.65647,-46.53208 -23.65539,-46.53119 -23.65465,-46.53166 -23.65383,-46.52969 -23.65283,-46.52988 -23.65249,-46.52888 -23.65197,-46.52844 -23.65178,-46.52823 -23.65212,-46.52603 -23.65401,-46.52113 -23.65606,-46.52141 -23.65649,-46.52109 -23.658,-46.52246 -23.65896,-46.52262 -23.66057,-46.52168 -23.6634,-46.52092 -23.66398,-46.51954 -23.66406,-46.51904 -23.66596,-46.52158 -23.667,-46.5221 -23.66609)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Cidade São Jorge', 'cidade-sao-jorge', 'sp-santo-andre-cidade-sao-jorge', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48611 -23.67093,-46.48227 -23.67113,-46.48144 -23.6723,-46.48026 -23.6806,-46.48211 -23.68362,-46.48328 -23.6849,-46.48365 -23.68605,-46.48305 -23.68735,-46.48529 -23.68904,-46.48572 -23.6908,-46.48678 -23.69088,-46.48865 -23.68993,-46.48694 -23.6888,-46.48592 -23.68755,-46.4853 -23.68522,-46.49175 -23.68219,-46.49006 -23.67845,-46.48917 -23.67728,-46.48856 -23.67727,-46.48807 -23.67572,-46.48848 -23.67345,-46.48941 -23.67445,-46.49038 -23.67375,-46.4887 -23.67189,-46.4905 -23.67056,-46.48611 -23.67093)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'cidade-sao-jorge'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Condomínio Maracanã', 'condominio-maracana', 'sp-santo-andre-condominio-maracana', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49491 -23.69754,-46.49576 -23.69869,-46.49629 -23.69881,-46.49582 -23.69759,-46.49651 -23.69676,-46.49614 -23.69566,-46.49646 -23.69414,-46.49744 -23.69297,-46.49847 -23.69261,-46.49836 -23.69186,-46.49824 -23.69134,-46.49766 -23.69142,-46.49754 -23.6895,-46.49466 -23.68903,-46.49479 -23.68985,-46.49398 -23.69166,-46.49399 -23.68998,-46.49326 -23.68982,-46.49283 -23.68955,-46.49244 -23.69071,-46.49135 -23.69003,-46.49147 -23.68969,-46.4901 -23.69022,-46.48943 -23.69001,-46.48973 -23.68924,-46.48935 -23.68925,-46.48748 -23.69063,-46.48572 -23.6908,-46.48577 -23.69323,-46.48652 -23.69417,-46.4884 -23.69452,-46.48946 -23.69525,-46.49114 -23.6979,-46.49105 -23.69886,-46.49162 -23.69887,-46.49242 -23.69818,-46.49325 -23.69852,-46.49339 -23.69787,-46.49491 -23.69754)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'condominio-maracana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Estância Rio Grande', 'estancia-rio-grande', 'sp-santo-andre-estancia-rio-grande', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37138 -23.75268,-46.37026 -23.75429,-46.36972 -23.75412,-46.36854 -23.75264,-46.36691 -23.75327,-46.36513 -23.75304,-46.36395 -23.75372,-46.36453 -23.75431,-46.3637 -23.75911,-46.36407 -23.75905,-46.36409 -23.75965,-46.36491 -23.76004,-46.36692 -23.76004,-46.36939 -23.76177,-46.37547 -23.75814,-46.37374 -23.75576,-46.37306 -23.75264,-46.37208 -23.7524,-46.37138 -23.75268)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'estancia-rio-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim', 'jardim', 'sp-santo-andre-jardim', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53805 -23.65401,-46.54055 -23.64981,-46.5433 -23.6512,-46.54515 -23.65085,-46.54611 -23.64931,-46.54558 -23.64814,-46.54592 -23.64797,-46.53944 -23.64328,-46.53873 -23.64195,-46.53864 -23.64016,-46.53656 -23.63893,-46.52844 -23.65178,-46.53166 -23.65383,-46.53119 -23.65465,-46.53208 -23.65539,-46.53689 -23.6572,-46.53805 -23.65401)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Alvorada', 'jardim-alvorada', 'sp-santo-andre-jardim-alvorada', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52375 -23.70135,-46.525 -23.70172,-46.5258 -23.70011,-46.52522 -23.69966,-46.52677 -23.69723,-46.52648 -23.69704,-46.52701 -23.69602,-46.52804 -23.69472,-46.52779 -23.69438,-46.52829 -23.69236,-46.52699 -23.6923,-46.52437 -23.6912,-46.52345 -23.68961,-46.52214 -23.68932,-46.5193 -23.6978,-46.51944 -23.70077,-46.52033 -23.70062,-46.52101 -23.70171,-46.52261 -23.70276,-46.52375 -23.70135)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-alvorada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Alzira Franco', 'jardim-alzira-franco', 'sp-santo-andre-jardim-alzira-franco', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49736 -23.64902,-46.49672 -23.64891,-46.49393 -23.65159,-46.49291 -23.65197,-46.49581 -23.65613,-46.49835 -23.65703,-46.50849 -23.65338,-46.50616 -23.65046,-46.50403 -23.65085,-46.5014 -23.65195,-46.50023 -23.65196,-46.49947 -23.6518,-46.5024 -23.65091,-46.50243 -23.65056,-46.50186 -23.65073,-46.50174 -23.64981,-46.49926 -23.65066,-46.4985 -23.64954,-46.49736 -23.64902)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-alzira-franco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Ana Maria', 'jardim-ana-maria', 'sp-santo-andre-jardim-ana-maria', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48898 -23.62901,-46.491 -23.62982,-46.49123 -23.62941,-46.49179 -23.63005,-46.49272 -23.62946,-46.49323 -23.62987,-46.4942 -23.6277,-46.49466 -23.62801,-46.4952 -23.62618,-46.49596 -23.62594,-46.49573 -23.62434,-46.49394 -23.62532,-46.49305 -23.62534,-46.49225 -23.62427,-46.48982 -23.62463,-46.48924 -23.62411,-46.48785 -23.62402,-46.48666 -23.62284,-46.48495 -23.62329,-46.48467 -23.6247,-46.48684 -23.62481,-46.48634 -23.62641,-46.48644 -23.62785,-46.48703 -23.63021,-46.48769 -23.63125,-46.48771 -23.63031,-46.48812 -23.63083,-46.48898 -23.62901)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-ana-maria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Bela Vista', 'jardim-bela-vista', 'sp-santo-andre-jardim-bela-vista', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53269 -23.66158,-46.53164 -23.66199,-46.53211 -23.66378,-46.53145 -23.66421,-46.53191 -23.66655,-46.53586 -23.66788,-46.53943 -23.67044,-46.53971 -23.66956,-46.53897 -23.6693,-46.54089 -23.666,-46.54158 -23.66553,-46.54056 -23.66376,-46.54114 -23.66265,-46.54082 -23.66155,-46.54251 -23.6609,-46.54252 -23.66052,-46.54006 -23.65937,-46.53934 -23.66019,-46.53869 -23.65925,-46.53541 -23.66047,-46.53546 -23.66141,-46.53439 -23.6614,-46.53441 -23.66089,-46.53365 -23.66119,-46.53328 -23.66041,-46.5323 -23.66082,-46.53269 -23.66158)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-bela-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Bom Pastor', 'jardim-bom-pastor', 'sp-santo-andre-jardim-bom-pastor', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55197 -23.68418,-46.55316 -23.6837,-46.55387 -23.6829,-46.55466 -23.68017,-46.55459 -23.67923,-46.55356 -23.67828,-46.55326 -23.67713,-46.55322 -23.67446,-46.554 -23.67165,-46.55315 -23.66927,-46.55288 -23.66945,-46.55131 -23.67563,-46.54789 -23.67639,-46.54936 -23.68112,-46.54488 -23.6829,-46.54783 -23.68449,-46.54984 -23.68474,-46.55197 -23.68418)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-bom-pastor'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Cipreste', 'jardim-cipreste', 'sp-santo-andre-jardim-cipreste', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5186 -23.71788,-46.52186 -23.71472,-46.5204 -23.71151,-46.5185 -23.71024,-46.51892 -23.71095,-46.51841 -23.7112,-46.51798 -23.71291,-46.51558 -23.7135,-46.5137 -23.7132,-46.51361 -23.71174,-46.51362 -23.71106,-46.51253 -23.71064,-46.51289 -23.71179,-46.51272 -23.71346,-46.51161 -23.71384,-46.51113 -23.71463,-46.51147 -23.71617,-46.5158 -23.71556,-46.51703 -23.71445,-46.51715 -23.71626,-46.51672 -23.71778,-46.51745 -23.71942,-46.51748 -23.72165,-46.51748 -23.71982,-46.5186 -23.71788)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-cipreste'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Clube de Campo', 'jardim-clube-de-campo', 'sp-santo-andre-jardim-clube-de-campo', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.47836 -23.7642,-46.47889 -23.76418,-46.48142 -23.76238,-46.48106 -23.76171,-46.47944 -23.76125,-46.47628 -23.76162,-46.47555 -23.7603,-46.4765 -23.76003,-46.47651 -23.75964,-46.47606 -23.75934,-46.47534 -23.75973,-46.47511 -23.75946,-46.47559 -23.75753,-46.47508 -23.75732,-46.47223 -23.75812,-46.47135 -23.75995,-46.47068 -23.75983,-46.47106 -23.75824,-46.47074 -23.75783,-46.46899 -23.75697,-46.4672 -23.7593,-46.4673 -23.75833,-46.46685 -23.75807,-46.4657 -23.7592,-46.46351 -23.75864,-46.4612 -23.75888,-46.45953 -23.76105,-46.47423 -23.77149,-46.4758 -23.76654,-46.47453 -23.76598,-46.47159 -23.76589,-46.47073 -23.76554,-46.47053 -23.76508,-46.47168 -23.76456,-46.4767 -23.76462,-46.47836 -23.7642)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-clube-de-campo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Cristiane', 'jardim-cristiane', 'sp-santo-andre-jardim-cristiane', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5259 -23.68524,-46.52613 -23.68655,-46.52553 -23.68697,-46.526 -23.69063,-46.52635 -23.6909,-46.52592 -23.69183,-46.52699 -23.6923,-46.5297 -23.69229,-46.53394 -23.6885,-46.53675 -23.68911,-46.53926 -23.68848,-46.53628 -23.68784,-46.52926 -23.68275,-46.52863 -23.68317,-46.52736 -23.68283,-46.52574 -23.68365,-46.52595 -23.68392,-46.52541 -23.68414,-46.52559 -23.68534,-46.5259 -23.68524)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-cristiane'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim das Maravilhas', 'jardim-das-maravilhas', 'sp-santo-andre-jardim-das-maravilhas', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51458 -23.62315,-46.51656 -23.62464,-46.51691 -23.62421,-46.51833 -23.6253,-46.5201 -23.62548,-46.52103 -23.62395,-46.52119 -23.62284,-46.51943 -23.62098,-46.51753 -23.62169,-46.51686 -23.62126,-46.51502 -23.61951,-46.51563 -23.61942,-46.51481 -23.61831,-46.51323 -23.61892,-46.51165 -23.62161,-46.51248 -23.6222,-46.51306 -23.62165,-46.514 -23.62348,-46.51458 -23.62315)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-das-maravilhas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim do Estádio', 'jardim-do-estadio', 'sp-santo-andre-jardim-do-estadio', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51709 -23.68977,-46.51593 -23.68915,-46.51515 -23.68767,-46.51352 -23.68897,-46.51217 -23.68743,-46.51155 -23.68903,-46.5129 -23.69078,-46.51192 -23.69213,-46.50988 -23.69355,-46.5136 -23.69571,-46.5152 -23.69815,-46.51657 -23.69984,-46.51881 -23.70108,-46.51877 -23.7037,-46.51931 -23.70366,-46.52004 -23.70071,-46.51944 -23.70077,-46.5193 -23.69766,-46.52181 -23.69059,-46.51709 -23.68977)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-do-estadio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Guarará', 'jardim-guarara', 'sp-santo-andre-jardim-guarara', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50911 -23.70648,-46.512 -23.70802,-46.51265 -23.70813,-46.51282 -23.70778,-46.51393 -23.70814,-46.51419 -23.70803,-46.51332 -23.70738,-46.51483 -23.70584,-46.51638 -23.70357,-46.51077 -23.7008,-46.50948 -23.70283,-46.50938 -23.70369,-46.50915 -23.70358,-46.50834 -23.70481,-46.50722 -23.70435,-46.50703 -23.7049,-46.50911 -23.70648)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-guarara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Guaripocaba', 'jardim-guaripocaba', 'sp-santo-andre-jardim-guaripocaba', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42887 -23.76567,-46.42791 -23.76771,-46.43014 -23.77583,-46.43232 -23.77516,-46.43698 -23.77648,-46.43685 -23.7756,-46.43746 -23.77427,-46.43695 -23.77105,-46.4376 -23.77091,-46.43838 -23.77136,-46.43994 -23.7709,-46.44078 -23.76942,-46.4406 -23.76787,-46.44018 -23.7677,-46.44018 -23.76716,-46.44125 -23.76687,-46.44022 -23.76602,-46.43868 -23.76723,-46.43701 -23.76777,-46.43305 -23.76725,-46.43247 -23.76647,-46.43133 -23.76635,-46.43031 -23.76534,-46.42887 -23.76567)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-guaripocaba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Ipanema', 'jardim-ipanema', 'sp-santo-andre-jardim-ipanema', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49913 -23.68762,-46.49891 -23.69015,-46.49787 -23.6907,-46.49766 -23.69142,-46.49824 -23.69134,-46.4983 -23.69077,-46.50172 -23.69151,-46.50164 -23.69186,-46.50259 -23.69203,-46.50261 -23.69018,-46.50322 -23.68827,-46.50287 -23.68809,-46.50294 -23.68768,-46.50374 -23.68761,-46.50635 -23.68803,-46.5065 -23.68712,-46.50697 -23.68717,-46.50549 -23.68274,-46.50527 -23.68091,-46.50473 -23.6811,-46.50293 -23.68377,-46.5019 -23.68359,-46.50197 -23.6832,-46.4997 -23.68284,-46.49936 -23.68342,-46.49913 -23.68762)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-ipanema'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Irene', 'jardim-irene', 'sp-santo-andre-jardim-irene', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50609 -23.70863,-46.5105 -23.71176,-46.51045 -23.71227,-46.51098 -23.71277,-46.51273 -23.71327,-46.51289 -23.71179,-46.51203 -23.70942,-46.51316 -23.7079,-46.512 -23.70802,-46.50973 -23.70689,-46.50703 -23.7049,-46.50518 -23.70437,-46.50321 -23.70473,-46.50332 -23.70722,-46.50545 -23.70926,-46.50609 -23.70863)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-irene'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Itapoan', 'jardim-itapoan', 'sp-santo-andre-jardim-itapoan', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48937 -23.6359,-46.48974 -23.63619,-46.49139 -23.63245,-46.49231 -23.63221,-46.49323 -23.62987,-46.49272 -23.62946,-46.49179 -23.63005,-46.49123 -23.62941,-46.491 -23.62982,-46.48898 -23.62901,-46.48812 -23.63083,-46.48771 -23.63031,-46.48769 -23.63125,-46.48697 -23.62998,-46.48662 -23.63011,-46.48786 -23.63376,-46.48657 -23.63362,-46.48669 -23.63417,-46.48697 -23.63405,-46.48854 -23.63576,-46.4887 -23.63677,-46.48937 -23.6359)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-itapoan'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Jamaica', 'jardim-jamaica', 'sp-santo-andre-jardim-jamaica', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53432 -23.68339,-46.53373 -23.68047,-46.53419 -23.67855,-46.53376 -23.67833,-46.53045 -23.68167,-46.52926 -23.68275,-46.53279 -23.68544,-46.53419 -23.68415,-46.53432 -23.68339)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-jamaica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Joaquim Eugênio de Lima', 'jardim-joaquim-eugenio-de-lima', 'sp-santo-andre-jardim-joaquim-eugenio-de-lima', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35964 -23.74331,-46.36171 -23.74307,-46.36078 -23.74017,-46.35877 -23.73941,-46.35761 -23.73985,-46.35689 -23.73972,-46.3553 -23.73883,-46.35451 -23.73722,-46.35017 -23.73557,-46.34911 -23.73631,-46.34578 -23.73677,-46.34396 -23.73826,-46.34338 -23.73787,-46.34343 -23.73512,-46.34155 -23.73438,-46.33891 -23.73901,-46.33677 -23.73888,-46.33623 -23.75593,-46.33678 -23.75569,-46.33941 -23.75944,-46.34239 -23.7587,-46.34354 -23.75771,-46.34439 -23.7583,-46.34507 -23.75801,-46.34499 -23.7575,-46.34549 -23.75684,-46.34703 -23.75654,-46.34781 -23.75587,-46.34925 -23.75638,-46.35085 -23.75554,-46.35394 -23.75784,-46.35496 -23.75739,-46.35677 -23.75768,-46.35793 -23.75727,-46.35813 -23.75669,-46.3588 -23.75682,-46.36052 -23.75573,-46.36174 -23.75638,-46.36266 -23.75773,-46.36243 -23.75815,-46.36325 -23.75911,-46.3637 -23.75911,-46.36453 -23.75431,-46.36395 -23.75372,-46.36513 -23.75304,-46.36317 -23.75127,-46.36131 -23.7506,-46.35915 -23.74799,-46.35871 -23.74684,-46.35876 -23.74456,-46.35905 -23.74368,-46.35964 -23.74331)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-joaquim-eugenio-de-lima'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Las Vegas', 'jardim-las-vegas', 'sp-santo-andre-jardim-las-vegas', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.532 -23.70106,-46.53387 -23.69957,-46.53431 -23.69765,-46.53686 -23.69632,-46.53689 -23.69413,-46.53765 -23.69047,-46.53928 -23.68858,-46.53675 -23.68911,-46.53371 -23.68858,-46.53002 -23.69201,-46.52829 -23.69236,-46.52779 -23.69438,-46.52804 -23.69472,-46.52701 -23.69602,-46.52648 -23.69704,-46.52677 -23.69723,-46.52522 -23.69966,-46.5258 -23.70011,-46.525 -23.70172,-46.52906 -23.70345,-46.53014 -23.70164,-46.532 -23.70106)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-las-vegas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Marek', 'jardim-marek', 'sp-santo-andre-jardim-marek', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4917 -23.67691,-46.49191 -23.67759,-46.49324 -23.67824,-46.49244 -23.67456,-46.49306 -23.67438,-46.49295 -23.67348,-46.49367 -23.67256,-46.49591 -23.67284,-46.49631 -23.671,-46.49381 -23.67061,-46.4919 -23.67201,-46.49049 -23.67402,-46.49038 -23.67375,-46.48941 -23.67445,-46.48848 -23.67345,-46.48807 -23.67572,-46.48856 -23.67727,-46.48917 -23.67728,-46.49006 -23.67845,-46.4917 -23.67691)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-marek'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Rina', 'jardim-rina', 'sp-santo-andre-jardim-rina', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4963 -23.64528,-46.49566 -23.64391,-46.49276 -23.64598,-46.49337 -23.6476,-46.49282 -23.64829,-46.49331 -23.64867,-46.49401 -23.6477,-46.49418 -23.64847,-46.49483 -23.64862,-46.4945 -23.64928,-46.49471 -23.64955,-46.49539 -23.64932,-46.49604 -23.64873,-46.49736 -23.64902,-46.49804 -23.64825,-46.49818 -23.6456,-46.4963 -23.64528)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-rina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Santa Cristina', 'jardim-santa-cristina', 'sp-santo-andre-jardim-santa-cristina', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51088 -23.69963,-46.5103 -23.69914,-46.50979 -23.69968,-46.50981 -23.70031,-46.5151 -23.70313,-46.51833 -23.70424,-46.51877 -23.7037,-46.51881 -23.70108,-46.51591 -23.69928,-46.51443 -23.69674,-46.51321 -23.6988,-46.51278 -23.69853,-46.5118 -23.69871,-46.51088 -23.69963)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-santa-cristina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Santo Alberto', 'jardim-santo-alberto', 'sp-santo-andre-jardim-santo-alberto', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4948 -23.63555,-46.49745 -23.6259,-46.4952 -23.62618,-46.49466 -23.62801,-46.4942 -23.6277,-46.49359 -23.62915,-46.49231 -23.63221,-46.49139 -23.63245,-46.48976 -23.63655,-46.49147 -23.63865,-46.49454 -23.63654,-46.4948 -23.63555)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-santo-alberto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Santo André', 'jardim-santo-andre', 'sp-santo-andre-jardim-santo-andre', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50061 -23.71122,-46.5031 -23.70667,-46.50417 -23.70039,-46.50214 -23.69998,-46.50174 -23.70275,-46.50082 -23.70249,-46.49989 -23.70144,-46.49883 -23.70232,-46.49996 -23.70363,-46.49868 -23.70359,-46.49788 -23.70423,-46.4973 -23.70543,-46.49786 -23.7055,-46.49836 -23.70637,-46.49906 -23.70613,-46.49952 -23.70707,-46.498 -23.70772,-46.49673 -23.70885,-46.4972 -23.71212,-46.50038 -23.71185,-46.50061 -23.71122)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-santo-andre'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Santo André CDHU', 'jardim-santo-andre-cdhu', 'sp-santo-andre-jardim-santo-andre-cdhu', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4972 -23.71212,-46.49673 -23.70885,-46.498 -23.70772,-46.49952 -23.70707,-46.49906 -23.70613,-46.49836 -23.70637,-46.49786 -23.7055,-46.4973 -23.70543,-46.49755 -23.70474,-46.49868 -23.70359,-46.49996 -23.70363,-46.49883 -23.70232,-46.49989 -23.70144,-46.50082 -23.70249,-46.50174 -23.70275,-46.50211 -23.69966,-46.49973 -23.6997,-46.4997 -23.69922,-46.49576 -23.69869,-46.49499 -23.69754,-46.49355 -23.69778,-46.49325 -23.69852,-46.49242 -23.69818,-46.49162 -23.69887,-46.49101 -23.69862,-46.49025 -23.69996,-46.49094 -23.70276,-46.49098 -23.70481,-46.49072 -23.70562,-46.48906 -23.70679,-46.4912 -23.70781,-46.49175 -23.70897,-46.48981 -23.71139,-46.49028 -23.71194,-46.49039 -23.71341,-46.49115 -23.71435,-46.49352 -23.71568,-46.49682 -23.71495,-46.49785 -23.71411,-46.49937 -23.71339,-46.50005 -23.7136,-46.50042 -23.71311,-46.50038 -23.71185,-46.4972 -23.71212)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-santo-andre-cdhu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Santo Antônio', 'jardim-santo-antonio', 'sp-santo-andre-jardim-santo-antonio', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51768 -23.6268,-46.51595 -23.62811,-46.51565 -23.6292,-46.52271 -23.63311,-46.52779 -23.63124,-46.52711 -23.6294,-46.52676 -23.62815,-46.52468 -23.62475,-46.5242 -23.62274,-46.52115 -23.6234,-46.51947 -23.62649,-46.51768 -23.6268)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-santo-antonio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Stella', 'jardim-stella', 'sp-santo-andre-jardim-stella', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53944 -23.68758,-46.54143 -23.68573,-46.54459 -23.68386,-46.54704 -23.68429,-46.5458 -23.68326,-46.5436 -23.6825,-46.54137 -23.6811,-46.53903 -23.67956,-46.53649 -23.67684,-46.53466 -23.67768,-46.53414 -23.67867,-46.53373 -23.68047,-46.53426 -23.68398,-46.53279 -23.68544,-46.53628 -23.68784,-46.53907 -23.68842,-46.53944 -23.68758)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-stella'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Telles de Menezes', 'jardim-telles-de-menezes', 'sp-santo-andre-jardim-telles-de-menezes', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51129 -23.69913,-46.51266 -23.69854,-46.51321 -23.6988,-46.51443 -23.69674,-46.5134 -23.69557,-46.50964 -23.69354,-46.50868 -23.69295,-46.50821 -23.69329,-46.50689 -23.69272,-46.50594 -23.69834,-46.50981 -23.70031,-46.50979 -23.69968,-46.5103 -23.69914,-46.51088 -23.69963,-46.51129 -23.69913)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-telles-de-menezes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Utinga', 'jardim-utinga', 'sp-santo-andre-jardim-utinga', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51563 -23.61942,-46.51502 -23.61951,-46.51753 -23.62169,-46.51943 -23.62098,-46.52119 -23.62284,-46.52115 -23.6234,-46.5242 -23.62274,-46.5227 -23.61851,-46.52216 -23.61566,-46.52286 -23.61386,-46.52147 -23.61395,-46.52073 -23.61519,-46.51832 -23.61613,-46.51741 -23.6176,-46.51597 -23.61825,-46.51481 -23.61831,-46.51563 -23.61942)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-utinga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Vila Rica', 'jardim-vila-rica', 'sp-santo-andre-jardim-vila-rica', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50414 -23.7141,-46.50479 -23.71259,-46.50145 -23.7097,-46.50038 -23.71185,-46.50042 -23.71311,-46.50198 -23.7141,-46.50341 -23.71574,-46.50533 -23.71628,-46.50485 -23.71467,-46.50436 -23.71508,-46.50392 -23.71429,-46.50414 -23.7141)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-vila-rica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Miami / Riviera', 'miami-riviera', 'sp-santo-andre-miami-riviera', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49632 -23.74721,-46.49745 -23.74673,-46.49783 -23.74703,-46.49912 -23.74614,-46.50011 -23.74594,-46.49984 -23.74531,-46.49895 -23.7454,-46.4987 -23.74471,-46.49748 -23.7447,-46.49739 -23.744,-46.49636 -23.743,-46.49656 -23.74193,-46.49706 -23.74157,-46.49844 -23.74262,-46.49925 -23.74379,-46.50031 -23.74371,-46.50064 -23.74354,-46.50013 -23.74256,-46.50179 -23.74147,-46.50268 -23.74221,-46.50318 -23.74179,-46.50338 -23.74109,-46.5027 -23.74121,-46.50238 -23.74073,-46.50355 -23.73978,-46.50215 -23.73973,-46.49852 -23.7381,-46.4981 -23.73748,-46.49819 -23.73671,-46.49643 -23.73592,-46.49671 -23.73541,-46.49562 -23.73563,-46.49289 -23.73435,-46.49273 -23.73259,-46.49198 -23.73134,-46.49351 -23.73029,-46.49451 -23.73045,-46.49345 -23.72946,-46.49161 -23.73014,-46.49104 -23.72988,-46.49064 -23.73017,-46.49083 -23.73113,-46.49124 -23.73268,-46.49121 -23.7348,-46.49068 -23.73581,-46.49142 -23.73552,-46.49036 -23.73762,-46.48828 -23.73913,-46.48924 -23.73924,-46.48878 -23.73978,-46.48866 -23.74172,-46.4898 -23.74249,-46.49117 -23.74163,-46.49308 -23.73936,-46.49379 -23.73997,-46.49449 -23.73998,-46.49314 -23.7405,-46.49266 -23.7411,-46.49227 -23.74279,-46.49102 -23.74295,-46.48968 -23.74412,-46.48987 -23.74497,-46.49056 -23.74527,-46.48996 -23.74567,-46.49058 -23.74627,-46.49053 -23.74655,-46.48928 -23.74665,-46.48871 -23.74831,-46.48988 -23.74908,-46.48904 -23.74935,-46.48886 -23.75008,-46.48915 -23.75042,-46.49131 -23.74957,-46.49188 -23.74984,-46.49113 -23.75037,-46.49118 -23.75093,-46.49368 -23.75107,-46.49466 -23.7502,-46.49558 -23.7479,-46.49632 -23.74721)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'miami-riviera'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Novo Homero Thon', 'novo-homero-thon', 'sp-santo-andre-novo-homero-thon', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50079 -23.66556,-46.50424 -23.66338,-46.50779 -23.6645,-46.50949 -23.66422,-46.5122 -23.66303,-46.5145 -23.66448,-46.51475 -23.66253,-46.51577 -23.6626,-46.51722 -23.66028,-46.52141 -23.65649,-46.52113 -23.65606,-46.50212 -23.66083,-46.49941 -23.66089,-46.49726 -23.6604,-46.49721 -23.6608,-46.49724 -23.66106,-46.49337 -23.65996,-46.4927 -23.66018,-46.49257 -23.66095,-46.48974 -23.66198,-46.48931 -23.6639,-46.4902 -23.66379,-46.49017 -23.66456,-46.494 -23.66581,-46.49743 -23.66597,-46.49713 -23.66822,-46.50079 -23.66556)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'novo-homero-thon'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Paraíso', 'paraiso', 'sp-santo-andre-paraiso', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53376 -23.67833,-46.53419 -23.67855,-46.53543 -23.67714,-46.53699 -23.67683,-46.53645 -23.67534,-46.53657 -23.6726,-46.53575 -23.67101,-46.53471 -23.67,-46.53272 -23.66828,-46.53129 -23.67157,-46.53077 -23.67206,-46.53043 -23.67193,-46.52648 -23.67563,-46.53094 -23.68135,-46.53376 -23.67833)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'paraiso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Paranapiacaba', 'paranapiacaba', 'sp-santo-andre-paranapiacaba', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.2989 -23.77427,-46.29754 -23.7756,-46.29688 -23.77531,-46.29609 -23.77625,-46.29673 -23.77887,-46.29811 -23.77939,-46.29877 -23.7813,-46.30022 -23.78097,-46.30164 -23.78163,-46.30136 -23.78175,-46.30335 -23.78206,-46.3042 -23.78191,-46.30458 -23.78049,-46.30889 -23.78414,-46.30986 -23.7854,-46.31428 -23.7817,-46.3108 -23.78202,-46.31087 -23.78082,-46.30665 -23.77932,-46.30712 -23.77879,-46.30758 -23.77559,-46.30703 -23.7751,-46.30702 -23.77442,-46.30764 -23.77332,-46.30581 -23.77281,-46.30449 -23.77286,-46.30343 -23.77332,-46.30238 -23.77452,-46.30063 -23.77462,-46.29997 -23.77368,-46.2989 -23.77427)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'paranapiacaba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque América', 'parque-america', 'sp-santo-andre-parque-america', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.40973 -23.77316,-46.41338 -23.77241,-46.41532 -23.77098,-46.41542 -23.76929,-46.41192 -23.77004,-46.4073 -23.76977,-46.40408 -23.76806,-46.40025 -23.76764,-46.40041 -23.78441,-46.4152 -23.78517,-46.41604 -23.78306,-46.41536 -23.78049,-46.41034 -23.77614,-46.40964 -23.77463,-46.40973 -23.77316)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-america'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Capuava', 'parque-capuava', 'sp-santo-andre-parque-capuava', true, 48)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49329 -23.6518,-46.49692 -23.64893,-46.49604 -23.64873,-46.49471 -23.64955,-46.49449 -23.64921,-46.49483 -23.64862,-46.49418 -23.64847,-46.49401 -23.6477,-46.49331 -23.64867,-46.49282 -23.64829,-46.49337 -23.6476,-46.49276 -23.64598,-46.49566 -23.64391,-46.49328 -23.64108,-46.49192 -23.64108,-46.49149 -23.63967,-46.49288 -23.63837,-46.49185 -23.63831,-46.49147 -23.63865,-46.49008 -23.637,-46.48937 -23.6359,-46.4887 -23.63677,-46.48854 -23.63576,-46.48697 -23.63405,-46.48669 -23.63417,-46.4865 -23.63736,-46.48867 -23.64448,-46.48901 -23.65002,-46.49166 -23.65078,-46.49291 -23.65197,-46.49329 -23.6518)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-capuava'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque das Garças', 'parque-das-garcas', 'sp-santo-andre-parque-das-garcas', true, 49)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43099 -23.78857,-46.43113 -23.7894,-46.43228 -23.79086,-46.43281 -23.79269,-46.43296 -23.79448,-46.43247 -23.79617,-46.43408 -23.79737,-46.43493 -23.79733,-46.43738 -23.80013,-46.43894 -23.80045,-46.44183 -23.79998,-46.44151 -23.79978,-46.44332 -23.79793,-46.44439 -23.79716,-46.44509 -23.79753,-46.44635 -23.79595,-46.44688 -23.79603,-46.44543 -23.7945,-46.44291 -23.79404,-46.44173 -23.79447,-46.44053 -23.79549,-46.43879 -23.79579,-46.44025 -23.79457,-46.44085 -23.79312,-46.44159 -23.79248,-46.44363 -23.79145,-46.44434 -23.79169,-46.44521 -23.79128,-46.44574 -23.79194,-46.44691 -23.79187,-46.44747 -23.79083,-46.44795 -23.79107,-46.44782 -23.7918,-46.44825 -23.79201,-46.44967 -23.79099,-46.44999 -23.79152,-46.45013 -23.7908,-46.44992 -23.78906,-46.45178 -23.78808,-46.45156 -23.78764,-46.45078 -23.78744,-46.45002 -23.7882,-46.44989 -23.78761,-46.44947 -23.78751,-46.44874 -23.78866,-46.44791 -23.78809,-46.44729 -23.78861,-46.44606 -23.7888,-46.44559 -23.78859,-46.44552 -23.78761,-46.44498 -23.78874,-46.44371 -23.7887,-46.44329 -23.78956,-46.44246 -23.78895,-46.44184 -23.78978,-46.44087 -23.78951,-46.44049 -23.78881,-46.44079 -23.78799,-46.44047 -23.7878,-46.43968 -23.78821,-46.43977 -23.78931,-46.43923 -23.78972,-46.43712 -23.78822,-46.43667 -23.78843,-46.43764 -23.78741,-46.43768 -23.78682,-46.43648 -23.78619,-46.43609 -23.78545,-46.4346 -23.786,-46.43154 -23.78614,-46.43099 -23.78857)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-das-garcas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque das Nações', 'parque-das-nacoes', 'sp-santo-andre-parque-das-nacoes', true, 50)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52252 -23.64076,-46.52892 -23.63883,-46.52874 -23.63804,-46.52952 -23.63718,-46.52986 -23.63286,-46.52917 -23.63096,-46.52375 -23.63258,-46.52102 -23.63447,-46.51926 -23.63429,-46.51739 -23.63484,-46.51589 -23.63494,-46.51244 -23.63392,-46.51292 -23.63513,-46.51348 -23.63553,-46.51215 -23.63707,-46.51139 -23.63674,-46.51001 -23.63806,-46.51237 -23.64102,-46.51544 -23.64062,-46.51934 -23.64159,-46.52252 -23.64076)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-das-nacoes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque do Pedroso', 'parque-do-pedroso', 'sp-santo-andre-parque-do-pedroso', true, 51)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50005 -23.7136,-46.49937 -23.71339,-46.49682 -23.71495,-46.49312 -23.71567,-46.49115 -23.71435,-46.49039 -23.71341,-46.49028 -23.71194,-46.48981 -23.71139,-46.48375 -23.71123,-46.48471 -23.71332,-46.48431 -23.71503,-46.48535 -23.71575,-46.48531 -23.71705,-46.48701 -23.71957,-46.48835 -23.71988,-46.48956 -23.72172,-46.48961 -23.72257,-46.48999 -23.72225,-46.49008 -23.72032,-46.49071 -23.72064,-46.49038 -23.7225,-46.48979 -23.72371,-46.48939 -23.72357,-46.48965 -23.72415,-46.48901 -23.72482,-46.48972 -23.7247,-46.49042 -23.7252,-46.48843 -23.7261,-46.48702 -23.72853,-46.48738 -23.72977,-46.48792 -23.72997,-46.48842 -23.73084,-46.48797 -23.73177,-46.48813 -23.73302,-46.48869 -23.73313,-46.48896 -23.73362,-46.48772 -23.73437,-46.48721 -23.73727,-46.48907 -23.73645,-46.48952 -23.73676,-46.48861 -23.73727,-46.48828 -23.73913,-46.49036 -23.73762,-46.49142 -23.73552,-46.49068 -23.73581,-46.49121 -23.7348,-46.49124 -23.73268,-46.49064 -23.73017,-46.49345 -23.72946,-46.49451 -23.73045,-46.49351 -23.73029,-46.49198 -23.73134,-46.49273 -23.73259,-46.49289 -23.73435,-46.49562 -23.73563,-46.49671 -23.73541,-46.49643 -23.73592,-46.49819 -23.73671,-46.4981 -23.73748,-46.49852 -23.7381,-46.50215 -23.73973,-46.50355 -23.73978,-46.50238 -23.74073,-46.5027 -23.74121,-46.50338 -23.74109,-46.50277 -23.74219,-46.50179 -23.74147,-46.50013 -23.74256,-46.50064 -23.74354,-46.50031 -23.74371,-46.49925 -23.74379,-46.49844 -23.74262,-46.49706 -23.74157,-46.49656 -23.74193,-46.49636 -23.743,-46.49778 -23.74491,-46.49819 -23.74453,-46.4987 -23.74471,-46.49895 -23.7454,-46.49984 -23.74531,-46.50011 -23.74594,-46.50096 -23.74627,-46.50186 -23.74583,-46.50232 -23.74501,-46.50401 -23.74479,-46.50673 -23.74339,-46.50753 -23.74516,-46.50931 -23.74664,-46.51133 -23.74757,-46.51216 -23.74761,-46.51355 -23.74678,-46.51455 -23.74763,-46.51836 -23.74814,-46.51906 -23.74917,-46.52121 -23.74909,-46.52266 -23.75009,-46.52483 -23.74987,-46.52624 -23.74892,-46.52792 -23.74839,-46.52756 -23.74708,-46.52644 -23.74589,-46.52556 -23.74563,-46.52305 -23.74609,-46.52111 -23.74582,-46.51955 -23.74477,-46.51754 -23.7422,-46.51848 -23.74003,-46.51775 -23.7377,-46.51943 -23.7358,-46.52031 -23.73534,-46.52033 -23.73485,-46.51957 -23.73316,-46.51784 -23.73116,-46.51688 -23.72781,-46.51695 -23.72672,-46.51449 -23.72705,-46.5142 -23.72636,-46.51222 -23.72552,-46.51193 -23.72176,-46.51077 -23.71989,-46.51199 -23.71886,-46.5113 -23.71905,-46.5105 -23.71842,-46.50932 -23.71873,-46.50843 -23.71997,-46.50771 -23.7201,-46.50672 -23.71753,-46.50614 -23.7175,-46.50664 -23.71593,-46.50521 -23.71631,-46.50341 -23.71574,-46.50195 -23.71408,-46.50032 -23.71328,-46.50005 -23.7136)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-do-pedroso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Erasmo Assunção', 'parque-erasmo-assuncao', 'sp-santo-andre-parque-erasmo-assuncao', true, 52)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49941 -23.64565,-46.50239 -23.64555,-46.50564 -23.64309,-46.507 -23.64088,-46.50821 -23.64065,-46.50846 -23.63966,-46.51028 -23.6378,-46.50816 -23.63629,-46.50703 -23.63593,-46.50293 -23.63472,-46.50259 -23.63612,-46.49995 -23.63959,-46.49723 -23.6416,-46.49566 -23.64391,-46.4963 -23.64528,-46.49818 -23.6456,-46.49814 -23.64768,-46.49861 -23.64611,-46.49892 -23.64563,-46.49941 -23.64565)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-erasmo-assuncao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Gerassi', 'parque-gerassi', 'sp-santo-andre-parque-gerassi', true, 53)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49493 -23.68267,-46.4958 -23.68256,-46.49617 -23.68131,-46.49819 -23.67815,-46.49675 -23.67665,-46.4969 -23.67741,-46.49598 -23.67914,-46.4947 -23.67923,-46.49452 -23.6783,-46.49255 -23.67791,-46.49182 -23.67749,-46.4917 -23.67691,-46.49006 -23.67845,-46.49175 -23.68219,-46.49298 -23.68292,-46.49493 -23.68267)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-gerassi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Jaçatuba', 'parque-jacatuba', 'sp-santo-andre-parque-jacatuba', true, 54)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51341 -23.64584,-46.51291 -23.6453,-46.51156 -23.64756,-46.51072 -23.64689,-46.51029 -23.64775,-46.51106 -23.6523,-46.51294 -23.65196,-46.51851 -23.65254,-46.52023 -23.65231,-46.52543 -23.64851,-46.52492 -23.64748,-46.52214 -23.64727,-46.51994 -23.64819,-46.51835 -23.64736,-46.51553 -23.6477,-46.51341 -23.64584)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-jacatuba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque João Ramalho', 'parque-joao-ramalho', 'sp-santo-andre-parque-joao-ramalho', true, 55)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49828 -23.6494,-46.49926 -23.65066,-46.50174 -23.64981,-46.50186 -23.65073,-46.50243 -23.65056,-46.5024 -23.65091,-46.49947 -23.6518,-46.50077 -23.65203,-46.50616 -23.65046,-46.50849 -23.65338,-46.51108 -23.6521,-46.51012 -23.64588,-46.50927 -23.64503,-46.50858 -23.64427,-46.50784 -23.64194,-46.50905 -23.64195,-46.50817 -23.64069,-46.50718 -23.64076,-46.50564 -23.64309,-46.50239 -23.64555,-46.49892 -23.64563,-46.49804 -23.64825,-46.49735 -23.64888,-46.49828 -23.6494)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-joao-ramalho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Marajoara', 'parque-marajoara', 'sp-santo-andre-parque-marajoara', true, 56)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49078 -23.67359,-46.4919 -23.67201,-46.49345 -23.67077,-46.49631 -23.671,-46.49743 -23.66597,-46.494 -23.66581,-46.49017 -23.66456,-46.4902 -23.66379,-46.48931 -23.6639,-46.48889 -23.66445,-46.48694 -23.66515,-46.48651 -23.66593,-46.48543 -23.66759,-46.48516 -23.6694,-46.48227 -23.67113,-46.4905 -23.67056,-46.4887 -23.67189,-46.49049 -23.67402,-46.49078 -23.67359)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-marajoara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Novo Oratório', 'parque-novo-oratorio', 'sp-santo-andre-parque-novo-oratorio', true, 57)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49995 -23.63959,-46.50275 -23.63579,-46.50299 -23.6324,-46.50365 -23.63052,-46.50365 -23.62701,-46.50475 -23.62559,-46.50272 -23.62542,-46.50014 -23.62382,-46.49862 -23.62382,-46.4977 -23.62484,-46.49573 -23.62434,-46.49593 -23.62614,-46.49745 -23.6259,-46.49454 -23.63654,-46.49185 -23.63831,-46.49288 -23.63837,-46.49149 -23.63967,-46.49192 -23.64108,-46.49328 -23.64108,-46.49566 -23.64391,-46.49747 -23.64135,-46.49995 -23.63959)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-novo-oratorio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Oratório', 'parque-oratorio', 'sp-santo-andre-parque-oratorio', true, 58)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50365 -23.62701,-46.50377 -23.62932,-46.50299 -23.6324,-46.50293 -23.63472,-46.50816 -23.63629,-46.51028 -23.6378,-46.51139 -23.63674,-46.51215 -23.63707,-46.51348 -23.63553,-46.51292 -23.63513,-46.51244 -23.63392,-46.5117 -23.63354,-46.51161 -23.62937,-46.51147 -23.62613,-46.50985 -23.62374,-46.50623 -23.62578,-46.5046 -23.62567,-46.50365 -23.62701)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-oratorio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Represa Billings II', 'parque-represa-billings-ii', 'sp-santo-andre-parque-represa-billings-ii', true, 59)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45844 -23.76027,-46.45953 -23.76105,-46.4612 -23.75888,-46.46351 -23.75864,-46.4657 -23.7592,-46.46685 -23.75807,-46.46477 -23.75833,-46.46271 -23.75808,-46.46398 -23.7573,-46.4659 -23.75777,-46.46715 -23.75636,-46.46697 -23.75547,-46.46514 -23.75478,-46.46557 -23.75435,-46.46685 -23.75433,-46.46653 -23.75331,-46.46575 -23.75256,-46.45844 -23.76027)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-represa-billings-ii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Represa Billings III', 'parque-represa-billings-iii', 'sp-santo-andre-parque-represa-billings-iii', true, 60)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46842 -23.77683,-46.46886 -23.77598,-46.47023 -23.77519,-46.47192 -23.77275,-46.47378 -23.7723,-46.47423 -23.77149,-46.46377 -23.76405,-46.46319 -23.76507,-46.46332 -23.76714,-46.46288 -23.76764,-46.4602 -23.7681,-46.46019 -23.7695,-46.4598 -23.76993,-46.46054 -23.77085,-46.46085 -23.77276,-46.46192 -23.77306,-46.46027 -23.77534,-46.4618 -23.7763,-46.46213 -23.77827,-46.46252 -23.7785,-46.46383 -23.77802,-46.46457 -23.77896,-46.46559 -23.77816,-46.46778 -23.77752,-46.46842 -23.77683)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-represa-billings-iii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Rio Grande', 'parque-rio-grande', 'sp-santo-andre-parque-rio-grande', true, 61)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42679 -23.77275,-46.42589 -23.77406,-46.42494 -23.7735,-46.4243 -23.77224,-46.42289 -23.77308,-46.42171 -23.77166,-46.4211 -23.77146,-46.42031 -23.77162,-46.41941 -23.77295,-46.41875 -23.77293,-46.41732 -23.77203,-46.41582 -23.7731,-46.41532 -23.77098,-46.41338 -23.77241,-46.40973 -23.77316,-46.40964 -23.77463,-46.41034 -23.77614,-46.41536 -23.78049,-46.41604 -23.78306,-46.41565 -23.78441,-46.41601 -23.78476,-46.41702 -23.78471,-46.41895 -23.78418,-46.4189 -23.78371,-46.41932 -23.7839,-46.41919 -23.78341,-46.42184 -23.78325,-46.42149 -23.78244,-46.42196 -23.78137,-46.42255 -23.78225,-46.42389 -23.78219,-46.42497 -23.78274,-46.42514 -23.78325,-46.42669 -23.7822,-46.42728 -23.7806,-46.42862 -23.78079,-46.4289 -23.78177,-46.43007 -23.78185,-46.43068 -23.7809,-46.43119 -23.78078,-46.43171 -23.77956,-46.43232 -23.77516,-46.43014 -23.77583,-46.42791 -23.76771,-46.42638 -23.76832,-46.42537 -23.7694,-46.42581 -23.77038,-46.42705 -23.77155,-46.42679 -23.77275)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-rio-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Pinheirinho', 'pinheirinho', 'sp-santo-andre-pinheirinho', true, 62)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54197 -23.67795,-46.54377 -23.67692,-46.54174 -23.67413,-46.54002 -23.6741,-46.53747 -23.67639,-46.53649 -23.67684,-46.53912 -23.67963,-46.54197 -23.67795)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'pinheirinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Pólo Petroquímico de Capuava', 'polo-petroquimico-de-capuava', 'sp-santo-andre-polo-petroquimico-de-capuava', true, 63)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4832 -23.62712,-46.48281 -23.6302,-46.48405 -23.63219,-46.48635 -23.6401,-46.4842 -23.64371,-46.48345 -23.646,-46.48149 -23.64827,-46.48242 -23.6495,-46.48329 -23.6492,-46.48483 -23.64947,-46.48657 -23.6488,-46.48749 -23.64918,-46.48901 -23.65002,-46.48867 -23.64448,-46.48644 -23.63674,-46.48657 -23.63362,-46.48786 -23.63376,-46.48662 -23.63011,-46.48697 -23.62998,-46.48633 -23.62657,-46.48684 -23.62481,-46.48467 -23.62468,-46.48364 -23.62575,-46.4832 -23.62712)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'polo-petroquimico-de-capuava'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Recreio da Borda do Campo', 'recreio-da-borda-do-campo', 'sp-santo-andre-recreio-da-borda-do-campo', true, 64)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48204 -23.73562,-46.48304 -23.73567,-46.48556 -23.73144,-46.486 -23.73127,-46.4881 -23.72648,-46.49042 -23.7252,-46.48972 -23.7247,-46.48901 -23.72482,-46.48965 -23.72415,-46.48939 -23.72357,-46.48979 -23.72371,-46.49038 -23.7225,-46.49071 -23.72064,-46.49008 -23.72032,-46.48999 -23.72225,-46.48961 -23.72257,-46.48956 -23.72172,-46.48835 -23.71988,-46.48701 -23.71957,-46.48531 -23.71705,-46.48535 -23.71575,-46.48431 -23.71503,-46.48471 -23.71332,-46.48375 -23.71123,-46.48312 -23.71192,-46.48326 -23.71431,-46.48334 -23.71619,-46.48137 -23.71816,-46.4806 -23.71848,-46.47877 -23.72342,-46.47078 -23.73448,-46.47054 -23.7355,-46.47016 -23.73551,-46.46987 -23.73664,-46.47139 -23.73797,-46.4715 -23.73905,-46.46871 -23.74019,-46.46732 -23.74148,-46.46949 -23.74109,-46.46805 -23.74233,-46.46799 -23.74296,-46.46714 -23.74354,-46.46704 -23.74426,-46.4681 -23.74673,-46.46928 -23.74817,-46.46943 -23.74931,-46.47012 -23.74976,-46.4711 -23.74782,-46.47255 -23.74617,-46.47313 -23.74635,-46.47204 -23.74771,-46.47176 -23.74886,-46.47253 -23.74983,-46.47535 -23.74694,-46.4762 -23.74506,-46.48244 -23.7364,-46.48204 -23.73562)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'recreio-da-borda-do-campo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Rio Bonito', 'rio-bonito', 'sp-santo-andre-rio-bonito', true, 65)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32588 -23.7536,-46.3243 -23.75554,-46.3215 -23.75783,-46.32001 -23.76119,-46.32054 -23.76271,-46.31978 -23.76499,-46.31975 -23.76465,-46.31921 -23.76461,-46.31718 -23.7651,-46.31688 -23.76424,-46.31563 -23.76345,-46.3112 -23.76377,-46.31059 -23.76442,-46.31146 -23.76518,-46.31156 -23.76577,-46.31103 -23.76592,-46.31033 -23.76548,-46.30573 -23.76986,-46.30552 -23.76966,-46.30511 -23.77026,-46.30633 -23.77113,-46.30774 -23.77315,-46.30702 -23.77442,-46.30703 -23.7751,-46.30757 -23.77553,-46.3073 -23.77689,-46.31501 -23.77317,-46.31971 -23.77317,-46.32216 -23.77435,-46.32326 -23.77445,-46.33703 -23.77096,-46.34078 -23.7694,-46.34278 -23.76902,-46.34223 -23.76728,-46.34155 -23.76697,-46.33907 -23.76368,-46.33999 -23.76128,-46.33878 -23.76058,-46.33941 -23.75944,-46.33678 -23.75569,-46.33623 -23.75593,-46.33633 -23.754,-46.33565 -23.75416,-46.3356 -23.75331,-46.33279 -23.75227,-46.33163 -23.75252,-46.33113 -23.75325,-46.33137 -23.75344,-46.32588 -23.7536)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'rio-bonito'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Rio Grande', 'rio-grande', 'sp-santo-andre-rio-grande', true, 66)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.30511 -23.77026,-46.31033 -23.76548,-46.31103 -23.76592,-46.31156 -23.76577,-46.31146 -23.76518,-46.31059 -23.76442,-46.3112 -23.76377,-46.31563 -23.76345,-46.31688 -23.76424,-46.31718 -23.7651,-46.31921 -23.76461,-46.31975 -23.76465,-46.31978 -23.76499,-46.32054 -23.76271,-46.32001 -23.76119,-46.3215 -23.75783,-46.3243 -23.75554,-46.32588 -23.7536,-46.32536 -23.75243,-46.32258 -23.75003,-46.32076 -23.74975,-46.32029 -23.74882,-46.32046 -23.74796,-46.31868 -23.74503,-46.31558 -23.74446,-46.31335 -23.7455,-46.3122 -23.74731,-46.31046 -23.74742,-46.30865 -23.74832,-46.30657 -23.74781,-46.30614 -23.748,-46.30415 -23.74915,-46.3024 -23.75124,-46.30031 -23.7508,-46.29851 -23.75102,-46.29736 -23.74924,-46.2967 -23.74872,-46.29544 -23.7485,-46.29391 -23.74925,-46.29294 -23.75105,-46.29121 -23.75207,-46.28955 -23.75409,-46.288 -23.75481,-46.28574 -23.75805,-46.28528 -23.76059,-46.28549 -23.76293,-46.28349 -23.76452,-46.28382 -23.76608,-46.28348 -23.76693,-46.27885 -23.76987,-46.27839 -23.77031,-46.2787 -23.77079,-46.28351 -23.77531,-46.28457 -23.77673,-46.2872 -23.77802,-46.28887 -23.77969,-46.29133 -23.78121,-46.29384 -23.7837,-46.29666 -23.78775,-46.29797 -23.78814,-46.29905 -23.78693,-46.30061 -23.78714,-46.30328 -23.78835,-46.3049 -23.79,-46.30986 -23.7854,-46.30889 -23.78414,-46.30458 -23.78049,-46.3042 -23.78191,-46.30335 -23.78206,-46.30136 -23.78175,-46.30164 -23.78163,-46.30022 -23.78097,-46.29877 -23.7813,-46.29811 -23.77939,-46.29673 -23.77887,-46.29609 -23.77625,-46.29688 -23.77531,-46.29754 -23.7756,-46.29997 -23.77368,-46.30063 -23.77462,-46.30238 -23.77452,-46.30343 -23.77332,-46.30449 -23.77286,-46.30581 -23.77281,-46.30764 -23.77332,-46.30633 -23.77113,-46.30511 -23.77026)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'rio-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Rio Mogi', 'rio-mogi', 'sp-santo-andre-rio-mogi', true, 67)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.31428 -23.7817,-46.3049 -23.79,-46.30893 -23.79364,-46.30877 -23.79469,-46.31066 -23.79658,-46.31182 -23.79709,-46.31432 -23.7993,-46.31569 -23.80064,-46.31632 -23.80184,-46.31934 -23.80236,-46.32029 -23.8031,-46.32029 -23.78519,-46.3234 -23.78538,-46.32496 -23.78471,-46.32527 -23.78423,-46.3268 -23.78403,-46.32755 -23.78334,-46.32869 -23.78344,-46.32943 -23.78238,-46.33133 -23.78212,-46.33178 -23.78126,-46.33556 -23.78125,-46.33872 -23.78172,-46.34324 -23.78453,-46.34517 -23.78746,-46.34841 -23.78783,-46.34917 -23.78716,-46.35363 -23.78848,-46.35357 -23.79051,-46.35444 -23.79147,-46.3558 -23.79134,-46.3564 -23.7906,-46.35866 -23.79215,-46.35995 -23.79203,-46.36107 -23.79247,-46.36239 -23.7912,-46.36743 -23.79249,-46.36856 -23.79211,-46.36912 -23.79133,-46.37053 -23.79105,-46.37209 -23.7897,-46.37246 -23.78977,-46.37281 -23.79073,-46.37437 -23.79165,-46.37601 -23.79327,-46.37707 -23.79359,-46.37712 -23.79503,-46.37454 -23.79462,-46.37367 -23.79489,-46.37333 -23.79555,-46.37496 -23.79826,-46.37546 -23.80013,-46.37677 -23.8017,-46.37778 -23.8044,-46.38068 -23.80611,-46.38082 -23.8068,-46.38166 -23.80767,-46.38231 -23.80752,-46.38251 -23.80889,-46.3834 -23.80964,-46.38507 -23.80976,-46.38629 -23.80928,-46.38921 -23.80984,-46.39303 -23.81243,-46.39299 -23.81183,-46.39143 -23.80992,-46.39126 -23.80263,-46.39079 -23.80019,-46.39015 -23.79979,-46.38774 -23.79955,-46.38708 -23.79779,-46.38947 -23.79562,-46.38963 -23.7949,-46.38905 -23.79427,-46.38618 -23.79439,-46.38497 -23.79318,-46.38682 -23.79066,-46.3868 -23.78988,-46.3855 -23.78872,-46.38469 -23.78738,-46.38553 -23.78533,-46.38509 -23.78452,-46.38462 -23.78019,-46.38131 -23.77948,-46.38176 -23.77768,-46.38079 -23.77738,-46.38004 -23.77821,-46.37881 -23.77872,-46.37847 -23.77958,-46.37876 -23.78096,-46.37817 -23.78201,-46.37665 -23.78221,-46.37396 -23.78018,-46.37045 -23.78244,-46.36935 -23.78221,-46.36585 -23.78271,-46.36419 -23.78242,-46.36358 -23.78195,-46.36236 -23.77994,-46.36037 -23.78042,-46.35676 -23.77942,-46.35573 -23.7797,-46.3547 -23.78177,-46.35261 -23.78027,-46.35162 -23.77547,-46.3503 -23.77354,-46.34911 -23.77349,-46.34764 -23.7751,-46.34705 -23.77433,-46.34612 -23.77455,-46.34504 -23.77393,-46.34474 -23.77329,-46.3441 -23.77349,-46.34434 -23.77463,-46.34344 -23.77476,-46.34374 -23.77438,-46.34318 -23.77306,-46.34469 -23.7722,-46.34278 -23.76902,-46.34078 -23.7694,-46.33777 -23.77076,-46.32326 -23.77445,-46.32216 -23.77435,-46.31971 -23.77317,-46.31501 -23.77317,-46.3073 -23.77689,-46.30712 -23.77879,-46.30665 -23.77932,-46.31087 -23.78082,-46.3108 -23.78202,-46.31428 -23.7817)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'rio-mogi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Rio Pequeno', 'rio-pequeno', 'sp-santo-andre-rio-pequeno', true, 68)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39303 -23.81243,-46.3944 -23.81436,-46.39605 -23.81178,-46.39759 -23.81205,-46.40231 -23.81174,-46.40325 -23.81225,-46.40408 -23.81188,-46.40773 -23.81298,-46.40889 -23.81513,-46.4103 -23.81538,-46.4113 -23.81482,-46.41217 -23.8156,-46.41391 -23.81587,-46.41691 -23.81491,-46.41777 -23.81312,-46.41955 -23.81379,-46.4202 -23.81364,-46.42048 -23.81277,-46.42101 -23.81255,-46.42285 -23.81313,-46.42417 -23.8125,-46.42641 -23.81288,-46.42781 -23.81186,-46.42987 -23.81153,-46.43117 -23.81071,-46.43267 -23.80811,-46.43215 -23.80599,-46.43065 -23.8041,-46.43023 -23.80245,-46.43036 -23.80143,-46.43403 -23.80121,-46.43738 -23.80013,-46.4348 -23.79737,-46.43408 -23.79737,-46.43247 -23.79617,-46.43296 -23.79448,-46.43228 -23.79086,-46.43113 -23.7894,-46.43099 -23.78857,-46.42974 -23.78783,-46.4274 -23.78903,-46.42785 -23.79094,-46.42724 -23.79177,-46.4279 -23.79273,-46.4275 -23.79385,-46.42699 -23.79325,-46.42634 -23.79339,-46.42589 -23.79213,-46.42485 -23.79153,-46.42362 -23.79138,-46.42182 -23.79212,-46.42243 -23.79096,-46.42209 -23.79066,-46.41884 -23.79228,-46.4198 -23.79113,-46.41946 -23.78995,-46.42014 -23.78888,-46.42113 -23.78875,-46.42123 -23.78963,-46.42162 -23.78978,-46.42234 -23.78803,-46.42389 -23.78692,-46.42286 -23.78681,-46.42313 -23.78599,-46.42177 -23.78397,-46.42184 -23.78325,-46.41919 -23.78341,-46.41932 -23.7839,-46.4189 -23.78371,-46.41895 -23.78418,-46.41839 -23.7841,-46.41715 -23.78476,-46.41678 -23.7845,-46.41601 -23.78476,-46.41565 -23.78441,-46.4152 -23.78517,-46.40041 -23.78441,-46.40035 -23.78113,-46.38803 -23.78077,-46.38462 -23.78019,-46.38509 -23.78452,-46.38553 -23.78533,-46.38469 -23.78738,-46.3855 -23.78872,-46.3868 -23.78988,-46.38682 -23.79066,-46.38497 -23.79318,-46.38618 -23.79439,-46.38905 -23.79427,-46.38963 -23.7949,-46.38947 -23.79562,-46.38708 -23.79779,-46.38774 -23.79955,-46.39015 -23.79979,-46.39079 -23.80019,-46.39126 -23.80263,-46.39143 -23.80992,-46.39299 -23.81183,-46.39303 -23.81243)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'rio-pequeno'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Santa Maria', 'santa-maria', 'sp-santo-andre-santa-maria', true, 69)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55241 -23.65044,-46.55535 -23.64876,-46.55469 -23.64408,-46.55235 -23.64288,-46.55019 -23.64613,-46.54603 -23.6476,-46.54592 -23.64797,-46.54855 -23.65128,-46.54888 -23.65524,-46.54989 -23.65464,-46.55224 -23.65121,-46.55291 -23.65104,-46.55241 -23.65044)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'santa-maria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Santa Terezinha', 'santa-terezinha', 'sp-santo-andre-santa-terezinha', true, 70)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53014 -23.64038,-46.52944 -23.64355,-46.53219 -23.64579,-46.53639 -23.63883,-46.53505 -23.63816,-46.53414 -23.63819,-46.53502 -23.63516,-46.53574 -23.63458,-46.53632 -23.63425,-46.53721 -23.63239,-46.52929 -23.63124,-46.52984 -23.63246,-46.52959 -23.63667,-46.52877 -23.63843,-46.53014 -23.64038)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'santa-terezinha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Silveira', 'silveira', 'sp-santo-andre-silveira', true, 71)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51384 -23.6644,-46.51143 -23.66448,-46.51189 -23.66688,-46.51098 -23.66915,-46.51381 -23.67027,-46.51597 -23.67095,-46.51687 -23.67087,-46.51686 -23.66706,-46.5172 -23.66544,-46.51384 -23.6644)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'silveira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Sítio dos Teco', 'sitio-dos-teco', 'sp-santo-andre-sitio-dos-teco', true, 72)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45396 -23.75713,-46.45844 -23.76027,-46.46575 -23.75256,-46.46428 -23.75091,-46.46296 -23.75012,-46.46111 -23.74977,-46.46139 -23.74868,-46.46111 -23.7484,-46.45783 -23.75066,-46.45716 -23.75154,-46.45692 -23.75293,-46.45796 -23.75477,-46.45791 -23.75567,-46.45731 -23.7562,-46.45396 -23.75713)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'sitio-dos-teco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Sítio dos Vianas', 'sitio-dos-vianas', 'sp-santo-andre-sitio-dos-vianas', true, 73)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51484 -23.70572,-46.51332 -23.70738,-46.51419 -23.70803,-46.51316 -23.7079,-46.51203 -23.70942,-46.51253 -23.71064,-46.51362 -23.71106,-46.5137 -23.7132,-46.51558 -23.7135,-46.51798 -23.71291,-46.5188 -23.71059,-46.51727 -23.70974,-46.51778 -23.70831,-46.51767 -23.70708,-46.51687 -23.7066,-46.51659 -23.70574,-46.51793 -23.70401,-46.51638 -23.70357,-46.51484 -23.70572)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'sitio-dos-vianas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Sítio Taquaral', 'sitio-taquaral', 'sp-santo-andre-sitio-taquaral', true, 74)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45396 -23.75714,-46.45334 -23.75782,-46.45291 -23.75941,-46.45789 -23.76355,-46.45797 -23.76398,-46.457 -23.76546,-46.45701 -23.76667,-46.4576 -23.76821,-46.46021 -23.7672,-46.4602 -23.7681,-46.46278 -23.76767,-46.46346 -23.76687,-46.46319 -23.76507,-46.46377 -23.76405,-46.45396 -23.75714)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'sitio-taquaral'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Três Divisas', 'tres-divisas', 'sp-santo-andre-tres-divisas', true, 75)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.47211 -23.72204,-46.47027 -23.7234,-46.46885 -23.72586,-46.46979 -23.72711,-46.46943 -23.72861,-46.4696 -23.73016,-46.46875 -23.73218,-46.46914 -23.73277,-46.46929 -23.73444,-46.46993 -23.73516,-46.47054 -23.7355,-46.47078 -23.73448,-46.47877 -23.72342,-46.4806 -23.71848,-46.47897 -23.7194,-46.47722 -23.71959,-46.4758 -23.71912,-46.47498 -23.71829,-46.47387 -23.72066,-46.47211 -23.72204)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'tres-divisas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Várzea do Tamanduateí', 'varzea-do-tamanduatei', 'sp-santo-andre-varzea-do-tamanduatei', true, 76)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52603 -23.65401,-46.52635 -23.65383,-46.52356 -23.65005,-46.5213 -23.65181,-46.51944 -23.6525,-46.51294 -23.65196,-46.51028 -23.65255,-46.5072 -23.65402,-46.49948 -23.65666,-46.49839 -23.65838,-46.49726 -23.6604,-46.49941 -23.66089,-46.50212 -23.66083,-46.51941 -23.65673,-46.52603 -23.65401)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'varzea-do-tamanduatei'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Alice', 'vila-alice', 'sp-santo-andre-vila-alice', true, 77)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54114 -23.66265,-46.54056 -23.66376,-46.54158 -23.66553,-46.54367 -23.66463,-46.54703 -23.66198,-46.54604 -23.6615,-46.54426 -23.66036,-46.54253 -23.66042,-46.54251 -23.6609,-46.54082 -23.66155,-46.54114 -23.66265)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-alice'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;
COMMIT;
