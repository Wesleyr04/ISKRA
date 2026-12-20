-- =============================================================================
-- ISKRA v4.4 — Bairros IBGE CD2022 (SP) · Lote 09
-- Pré-requisito: migration 202612200004_iskra_v4_territory_boundaries_uniqueness.sql
-- Idempotente (ON CONFLICT) · PostGIS qualificado em `extensions` · EPSG:4326
-- =============================================================================

BEGIN;
INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 17', 'setor-socioeconomico-17', 'sp-sao-jose-dos-campos-setor-socioeconomico-17', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.9283 -23.23186,-45.92871 -23.22753,-45.92818 -23.2269,-45.92651 -23.22624,-45.92261 -23.22287,-45.92145 -23.21936,-45.91982 -23.2177,-45.91867 -23.21708,-45.91847 -23.2173,-45.9178 -23.21668,-45.91646 -23.21946,-45.91129 -23.22192,-45.91286 -23.2317,-45.92783 -23.24522,-45.94779 -23.25802,-45.95106 -23.25711,-45.95063 -23.25283,-45.95017 -23.25193,-45.94274 -23.24771,-45.94264 -23.24835,-45.93929 -23.24648,-45.93718 -23.24266,-45.93402 -23.23905,-45.93186 -23.23775,-45.93237 -23.23688,-45.93106 -23.23586,-45.9283 -23.23186)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-17'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 17A', 'setor-socioeconomico-17a', 'sp-sao-jose-dos-campos-setor-socioeconomico-17a', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.9324 -23.23805,-45.93402 -23.23905,-45.93736 -23.24287,-45.93929 -23.24648,-45.94264 -23.24835,-45.94274 -23.24771,-45.95 -23.25175,-45.95063 -23.25283,-45.95099 -23.25651,-45.95106 -23.25711,-45.9526 -23.25732,-45.95403 -23.25593,-45.95483 -23.25394,-45.95376 -23.25415,-45.95267 -23.25331,-45.94921 -23.24701,-45.95018 -23.24581,-45.9501 -23.24519,-45.9516 -23.24345,-45.94864 -23.23843,-45.94388 -23.23566,-45.94311 -23.23696,-45.93832 -23.23232,-45.9324 -23.23805)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-17a'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 18', 'setor-socioeconomico-18', 'sp-sao-jose-dos-campos-setor-socioeconomico-18', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.9537 -23.20781,-45.95376 -23.20719,-45.95266 -23.20521,-45.95423 -23.20402,-45.95586 -23.20393,-45.96058 -23.20564,-45.96243 -23.20562,-45.96356 -23.20459,-45.96505 -23.20205,-45.96708 -23.20215,-45.96876 -23.2001,-45.96943 -23.19983,-45.97227 -23.20159,-45.97485 -23.2015,-45.97708 -23.20213,-45.98038 -23.2047,-45.98145 -23.20464,-45.98172 -23.20387,-45.98121 -23.20167,-45.964 -23.18748,-45.94562 -23.17094,-45.94343 -23.16999,-45.94101 -23.16952,-45.93412 -23.17052,-45.93367 -23.16843,-45.93306 -23.16791,-45.93323 -23.16649,-45.93252 -23.16407,-45.92978 -23.16413,-45.92828 -23.16471,-45.92706 -23.1644,-45.92539 -23.16474,-45.92477 -23.16538,-45.92345 -23.16506,-45.9234 -23.16653,-45.92258 -23.16695,-45.92211 -23.16679,-45.92184 -23.16583,-45.92124 -23.16583,-45.92083 -23.1666,-45.92162 -23.16769,-45.92134 -23.16815,-45.91852 -23.16813,-45.91769 -23.16773,-45.91673 -23.16813,-45.91548 -23.16796,-45.91387 -23.16917,-45.91476 -23.17156,-45.91472 -23.17368,-45.91418 -23.17394,-45.91263 -23.17346,-45.91365 -23.17478,-45.91417 -23.17673,-45.9159 -23.18021,-45.91557 -23.181,-45.91456 -23.18186,-45.91088 -23.18377,-45.91061 -23.1849,-45.91085 -23.18588,-45.91139 -23.18643,-45.91311 -23.18632,-45.91408 -23.18517,-45.91453 -23.18339,-45.91719 -23.18236,-45.91814 -23.18283,-45.9185 -23.18347,-45.91782 -23.18426,-45.91885 -23.18411,-45.92096 -23.18502,-45.92382 -23.18708,-45.92943 -23.18952,-45.93029 -23.19044,-45.92986 -23.19309,-45.93063 -23.19677,-45.93318 -23.19786,-45.93433 -23.20103,-45.93766 -23.20208,-45.93822 -23.20494,-45.94162 -23.20625,-45.94186 -23.20908,-45.94293 -23.21042,-45.94424 -23.2105,-45.94757 -23.2097,-45.94909 -23.20997,-45.94926 -23.20903,-45.94979 -23.20849,-45.95104 -23.20814,-45.95331 -23.20823,-45.9537 -23.20781)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-18'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 19', 'setor-socioeconomico-19', 'sp-sao-jose-dos-campos-setor-socioeconomico-19', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.90063 -23.2203,-45.91287 -23.23141,-45.91129 -23.22192,-45.91646 -23.21946,-45.9178 -23.21668,-45.91847 -23.2173,-45.91867 -23.21708,-45.91999 -23.21781,-45.92151 -23.21948,-45.92261 -23.22287,-45.92651 -23.22624,-45.92818 -23.2269,-45.92871 -23.22753,-45.9283 -23.23186,-45.93106 -23.23586,-45.93237 -23.23688,-45.93186 -23.23775,-45.9324 -23.23805,-45.93314 -23.23763,-45.93832 -23.23232,-45.94311 -23.23696,-45.94388 -23.23566,-45.94864 -23.23843,-45.9516 -23.24345,-45.9501 -23.24519,-45.95018 -23.24581,-45.94921 -23.24701,-45.95267 -23.25331,-45.95376 -23.25415,-45.95483 -23.25394,-45.95512 -23.25321,-45.95954 -23.24892,-45.96367 -23.24539,-45.96505 -23.24174,-45.96525 -23.23946,-45.9631 -23.23876,-45.96291 -23.23824,-45.96326 -23.23722,-45.96412 -23.23624,-45.96583 -23.23546,-45.9685 -23.23483,-45.97013 -23.23489,-45.9714 -23.23397,-45.97137 -23.2334,-45.97078 -23.23285,-45.96601 -23.23177,-45.96452 -23.23089,-45.96401 -23.23007,-45.96409 -23.22861,-45.96582 -23.22699,-45.96607 -23.22596,-45.96501 -23.22487,-45.96438 -23.22481,-45.96311 -23.22549,-45.96163 -23.22545,-45.96088 -23.22454,-45.96156 -23.22172,-45.96053 -23.22004,-45.95829 -23.21939,-45.9554 -23.22113,-45.95457 -23.22015,-45.95496 -23.21771,-45.95416 -23.21612,-45.9533 -23.21585,-45.95087 -23.21628,-45.94934 -23.21551,-45.94813 -23.21309,-45.94856 -23.21146,-45.94963 -23.21082,-45.94909 -23.20997,-45.94757 -23.2097,-45.94424 -23.2105,-45.94293 -23.21042,-45.94186 -23.20908,-45.94162 -23.20625,-45.93801 -23.20473,-45.93419 -23.20708,-45.93031 -23.2025,-45.92941 -23.19998,-45.92643 -23.19949,-45.92733 -23.19736,-45.92861 -23.19694,-45.92914 -23.19592,-45.92775 -23.1942,-45.92369 -23.19224,-45.92243 -23.19266,-45.91521 -23.19858,-45.9135 -23.19842,-45.91311 -23.19869,-45.90694 -23.20445,-45.90324 -23.20852,-45.90072 -23.20964,-45.89282 -23.21131,-45.89178 -23.21203,-45.90063 -23.2203)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-19'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 20', 'setor-socioeconomico-20', 'sp-sao-jose-dos-campos-setor-socioeconomico-20', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.89735 -23.21036,-45.8977 -23.21028,-45.89818 -23.20916,-45.90021 -23.20852,-45.90109 -23.20737,-45.89932 -23.20542,-45.89893 -23.20573,-45.89828 -23.20505,-45.89868 -23.20473,-45.8977 -23.20368,-45.89695 -23.20345,-45.89544 -23.19974,-45.89982 -23.19858,-45.89469 -23.19362,-45.89409 -23.19423,-45.89397 -23.19301,-45.89245 -23.19209,-45.88994 -23.1921,-45.88946 -23.19177,-45.8888 -23.19243,-45.8883 -23.19398,-45.88564 -23.19448,-45.88617 -23.19711,-45.88576 -23.20004,-45.8849 -23.20309,-45.88369 -23.20433,-45.89178 -23.21203,-45.89282 -23.21131,-45.89735 -23.21036)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-20'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 21', 'setor-socioeconomico-21', 'sp-sao-jose-dos-campos-setor-socioeconomico-21', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.96089 -22.91465,-45.96149 -22.91551,-45.96263 -22.91551,-45.96299 -22.91505,-45.9627 -22.9137,-45.96187 -22.91322,-45.96148 -22.9125,-45.9618 -22.91185,-45.96163 -22.91088,-45.96387 -22.90953,-45.9633 -22.90861,-45.96328 -22.90695,-45.96247 -22.90689,-45.96256 -22.90643,-45.96127 -22.90679,-45.95961 -22.9097,-45.95802 -22.90951,-45.9577 -22.91015,-45.9572 -22.91023,-45.95628 -22.90972,-45.95486 -22.90739,-45.94916 -22.90719,-45.94597 -22.90627,-45.94092 -22.90649,-45.94044 -22.90704,-45.94034 -22.9079,-45.9407 -22.90845,-45.94032 -22.90916,-45.93975 -22.90892,-45.93933 -22.90939,-45.93995 -22.91068,-45.93999 -22.91142,-45.93955 -22.91197,-45.93985 -22.91263,-45.93742 -22.91227,-45.93662 -22.91428,-45.93589 -22.91393,-45.93466 -22.91419,-45.9334 -22.91538,-45.93335 -22.91637,-45.92916 -22.91826,-45.92962 -22.91961,-45.92879 -22.92143,-45.92627 -22.92156,-45.92483 -22.92288,-45.92355 -22.92225,-45.92253 -22.92241,-45.92186 -22.92365,-45.92275 -22.92509,-45.92188 -22.92548,-45.92262 -22.92597,-45.92266 -22.92698,-45.91928 -22.92782,-45.92002 -22.92972,-45.91882 -22.92966,-45.91837 -22.93016,-45.91944 -22.93079,-45.92024 -22.93208,-45.91938 -22.9321,-45.91594 -22.93415,-45.91743 -22.93594,-45.91547 -22.93798,-45.91616 -22.93912,-45.91742 -22.94333,-45.91736 -22.94455,-45.91653 -22.94468,-45.91622 -22.94615,-45.91952 -22.94763,-45.92283 -22.95087,-45.92388 -22.95065,-45.92463 -22.95174,-45.92539 -22.95152,-45.92604 -22.95068,-45.92793 -22.95409,-45.92805 -22.95509,-45.93048 -22.95539,-45.93161 -22.95618,-45.93179 -22.95726,-45.93268 -22.95752,-45.93566 -22.95609,-45.93707 -22.95722,-45.93815 -22.95976,-45.93942 -22.96073,-45.94063 -22.9612,-45.9429 -22.96126,-45.94461 -22.96198,-45.94433 -22.9627,-45.94495 -22.96249,-45.94587 -22.96298,-45.94712 -22.96229,-45.94655 -22.96056,-45.95179 -22.95931,-45.95073 -22.95813,-45.95072 -22.9565,-45.95134 -22.95601,-45.95241 -22.95596,-45.95265 -22.955,-45.95358 -22.95487,-45.95445 -22.95424,-45.95428 -22.95349,-45.956 -22.95091,-45.95647 -22.94823,-45.95601 -22.94751,-45.95791 -22.94617,-45.95634 -22.94124,-45.95685 -22.93974,-45.95686 -22.93676,-45.95611 -22.93615,-45.95491 -22.93369,-45.95467 -22.93191,-45.9541 -22.93103,-45.95498 -22.93045,-45.95421 -22.92973,-45.95338 -22.92716,-45.95548 -22.92671,-45.95529 -22.92591,-45.95624 -22.9231,-45.95568 -22.92103,-45.95595 -22.91943,-45.95682 -22.9193,-45.95805 -22.9181,-45.95843 -22.91683,-45.96089 -22.91465)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-21'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 25', 'setor-socioeconomico-25', 'sp-sao-jose-dos-campos-setor-socioeconomico-25', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.90207 -23.13846,-45.90202 -23.13713,-45.90259 -23.13541,-45.90406 -23.1339,-45.90535 -23.13147,-45.90542 -23.12983,-45.90371 -23.1249,-45.90471 -23.12304,-45.90469 -23.12218,-45.90013 -23.12307,-45.89826 -23.12238,-45.89692 -23.12389,-45.89465 -23.12396,-45.89346 -23.12354,-45.89227 -23.12244,-45.88992 -23.12183,-45.88836 -23.12055,-45.88587 -23.1174,-45.8844 -23.11371,-45.88249 -23.11172,-45.88239 -23.11035,-45.87997 -23.1066,-45.8772 -23.10594,-45.87652 -23.10512,-45.87485 -23.10833,-45.86244 -23.11151,-45.85875 -23.10973,-45.85714 -23.10951,-45.85694 -23.109,-45.85606 -23.10897,-45.85574 -23.10786,-45.85427 -23.10676,-45.85707 -23.1052,-45.85765 -23.10445,-45.85716 -23.10395,-45.85706 -23.09979,-45.8563 -23.09697,-45.85562 -23.09631,-45.85584 -23.09506,-45.85328 -23.09192,-45.85225 -23.0917,-45.851 -23.0947,-45.84935 -23.09547,-45.84844 -23.09442,-45.84703 -23.09397,-45.8435 -23.09569,-45.8424 -23.09881,-45.8297 -23.09306,-45.82375 -23.09336,-45.82337 -23.0988,-45.8291 -23.1014,-45.83165 -23.10185,-45.8333 -23.10427,-45.83986 -23.10684,-45.84063 -23.10761,-45.84318 -23.10948,-45.84553 -23.11014,-45.84831 -23.11283,-45.85174 -23.1153,-45.85463 -23.11571,-45.85789 -23.11685,-45.85945 -23.11804,-45.8608 -23.12007,-45.86243 -23.12112,-45.86334 -23.12361,-45.86627 -23.12556,-45.86726 -23.12664,-45.86904 -23.12626,-45.87165 -23.12707,-45.87194 -23.13068,-45.87331 -23.13378,-45.87463 -23.13488,-45.87635 -23.13561,-45.8781 -23.13795,-45.88055 -23.13998,-45.88197 -23.14244,-45.88382 -23.1434,-45.88485 -23.14614,-45.88669 -23.14897,-45.88888 -23.14951,-45.89394 -23.15202,-45.8949 -23.15169,-45.89533 -23.15064,-45.89823 -23.1498,-45.89844 -23.14908,-45.90021 -23.14744,-45.90245 -23.14335,-45.90262 -23.14262,-45.90181 -23.14041,-45.90207 -23.13846)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-25'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 25A', 'setor-socioeconomico-25a', 'sp-sao-jose-dos-campos-setor-socioeconomico-25a', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.80019 -23.09872,-45.79901 -23.09882,-45.79909 -23.0997,-45.79858 -23.10053,-45.79961 -23.10171,-45.80109 -23.10123,-45.80176 -23.1017,-45.80464 -23.10439,-45.80515 -23.10585,-45.80445 -23.10652,-45.80342 -23.10669,-45.8012 -23.10619,-45.80025 -23.1064,-45.79978 -23.10681,-45.79966 -23.10771,-45.80041 -23.10888,-45.80358 -23.10996,-45.80488 -23.10986,-45.80574 -23.10881,-45.80577 -23.10573,-45.8068 -23.10403,-45.80878 -23.10308,-45.8105 -23.10316,-45.81156 -23.1044,-45.81152 -23.10588,-45.80814 -23.10795,-45.80686 -23.1092,-45.80676 -23.10993,-45.8074 -23.11027,-45.81027 -23.10989,-45.81247 -23.11096,-45.81581 -23.1084,-45.82036 -23.10847,-45.82091 -23.1109,-45.82193 -23.11304,-45.82158 -23.11398,-45.81989 -23.11488,-45.81882 -23.11609,-45.81817 -23.1171,-45.81831 -23.11826,-45.8224 -23.12063,-45.82422 -23.11958,-45.82602 -23.11948,-45.82844 -23.12126,-45.8294 -23.1215,-45.83098 -23.12112,-45.83346 -23.11845,-45.835 -23.11802,-45.83672 -23.11895,-45.83696 -23.11994,-45.83635 -23.12132,-45.83536 -23.12223,-45.83455 -23.12382,-45.83449 -23.12516,-45.83502 -23.12634,-45.8359 -23.12739,-45.83699 -23.12744,-45.83916 -23.12495,-45.84004 -23.12483,-45.84228 -23.13104,-45.84173 -23.13222,-45.83858 -23.13278,-45.8377 -23.13336,-45.83714 -23.13439,-45.83724 -23.13573,-45.83787 -23.13696,-45.83929 -23.13774,-45.84079 -23.13764,-45.84344 -23.13626,-45.84494 -23.13667,-45.84535 -23.13792,-45.8446 -23.14047,-45.84708 -23.14108,-45.84836 -23.14266,-45.8484 -23.14435,-45.84787 -23.14675,-45.84824 -23.14797,-45.84912 -23.14818,-45.85004 -23.14787,-45.85159 -23.14512,-45.85337 -23.14392,-45.85837 -23.14335,-45.85937 -23.14368,-45.85936 -23.14574,-45.85989 -23.14626,-45.86095 -23.14617,-45.86329 -23.14498,-45.86413 -23.14503,-45.86501 -23.1455,-45.86686 -23.14811,-45.86796 -23.14877,-45.87333 -23.14865,-45.87519 -23.14922,-45.87713 -23.15176,-45.87773 -23.15428,-45.87777 -23.15672,-45.87684 -23.16003,-45.87686 -23.16167,-45.87761 -23.16267,-45.87884 -23.16317,-45.88047 -23.16317,-45.8819 -23.1625,-45.88518 -23.15851,-45.89086 -23.15487,-45.89321 -23.15174,-45.88902 -23.14957,-45.88648 -23.14883,-45.88485 -23.14614,-45.88411 -23.1438,-45.88151 -23.14184,-45.88055 -23.13998,-45.8781 -23.13795,-45.87672 -23.13596,-45.87331 -23.13378,-45.87194 -23.13068,-45.87164 -23.12848,-45.87188 -23.12753,-45.87158 -23.12701,-45.86904 -23.12626,-45.86726 -23.12664,-45.86627 -23.12556,-45.86334 -23.12361,-45.86243 -23.12112,-45.8608 -23.12007,-45.85945 -23.11804,-45.85789 -23.11685,-45.85463 -23.11571,-45.8516 -23.11522,-45.84831 -23.11283,-45.84553 -23.11014,-45.84311 -23.10944,-45.83986 -23.10684,-45.8333 -23.10427,-45.83165 -23.10185,-45.8291 -23.1014,-45.82337 -23.0988,-45.81946 -23.09893,-45.81615 -23.09808,-45.81408 -23.0982,-45.81106 -23.09769,-45.80799 -23.09659,-45.80302 -23.09893,-45.80144 -23.09919,-45.80019 -23.09872)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-25a'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 26', 'setor-socioeconomico-26', 'sp-sao-jose-dos-campos-setor-socioeconomico-26', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.90493 -23.20683,-45.90694 -23.20445,-45.91311 -23.19869,-45.9135 -23.19842,-45.91521 -23.19858,-45.92243 -23.19266,-45.92361 -23.19224,-45.92775 -23.1942,-45.92914 -23.19592,-45.92861 -23.19694,-45.92733 -23.19736,-45.92643 -23.19949,-45.92941 -23.19998,-45.93031 -23.2025,-45.93419 -23.20708,-45.93801 -23.20473,-45.93766 -23.20208,-45.93433 -23.20103,-45.93318 -23.19786,-45.93063 -23.19677,-45.92994 -23.19395,-45.93035 -23.19079,-45.92995 -23.19007,-45.92895 -23.1892,-45.92382 -23.18708,-45.92096 -23.18502,-45.91885 -23.18411,-45.91782 -23.18426,-45.91832 -23.18381,-45.91839 -23.18313,-45.91751 -23.18243,-45.91487 -23.18308,-45.91369 -23.18589,-45.91259 -23.18649,-45.91139 -23.18643,-45.91061 -23.1849,-45.90914 -23.18491,-45.90917 -23.1882,-45.91047 -23.19301,-45.90862 -23.19539,-45.90339 -23.19182,-45.8946 -23.19153,-45.89419 -23.19251,-45.89333 -23.19253,-45.89397 -23.19301,-45.89409 -23.19423,-45.89469 -23.19362,-45.89982 -23.19858,-45.89544 -23.19974,-45.89695 -23.20345,-45.8977 -23.20368,-45.89868 -23.20473,-45.89828 -23.20505,-45.89893 -23.20573,-45.89932 -23.20542,-45.90109 -23.20737,-45.90021 -23.20852,-45.89818 -23.20916,-45.8977 -23.21028,-45.90221 -23.20912,-45.90366 -23.20824,-45.90493 -23.20683)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-26'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 27', 'setor-socioeconomico-27', 'sp-sao-jose-dos-campos-setor-socioeconomico-27', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.78759 -23.20476,-45.7998 -23.20577,-45.80466 -23.20532,-45.8054 -23.20234,-45.80542 -23.19864,-45.80588 -23.19698,-45.8069 -23.19574,-45.80768 -23.19278,-45.80662 -23.18986,-45.80654 -23.18851,-45.80422 -23.18403,-45.80446 -23.17964,-45.80422 -23.17765,-45.80625 -23.17454,-45.79395 -23.16894,-45.77962 -23.16146,-45.78275 -23.15923,-45.78753 -23.15313,-45.75701 -23.13776,-45.75774 -23.13912,-45.75843 -23.13954,-45.75985 -23.14241,-45.76041 -23.14565,-45.76002 -23.14656,-45.76034 -23.1486,-45.75929 -23.15233,-45.75911 -23.15448,-45.75668 -23.15777,-45.75672 -23.1586,-45.75779 -23.1594,-45.75832 -23.16106,-45.75916 -23.16147,-45.7591 -23.16316,-45.75953 -23.16374,-45.75992 -23.16637,-45.76278 -23.16308,-45.76438 -23.16217,-45.76636 -23.16248,-45.76905 -23.16476,-45.7725 -23.16497,-45.77318 -23.16533,-45.77456 -23.1675,-45.77687 -23.16951,-45.77869 -23.17318,-45.77901 -23.17548,-45.78157 -23.1728,-45.78161 -23.17322,-45.78424 -23.17547,-45.7848 -23.1775,-45.78683 -23.17895,-45.78737 -23.18015,-45.78872 -23.18112,-45.78981 -23.18322,-45.79057 -23.18379,-45.78809 -23.18693,-45.78383 -23.18905,-45.78077 -23.19122,-45.78002 -23.19348,-45.7817 -23.19464,-45.78141 -23.19537,-45.78169 -23.19723,-45.78112 -23.19846,-45.78452 -23.20025,-45.78283 -23.20157,-45.78001 -23.2066,-45.78262 -23.20836,-45.78537 -23.20951,-45.7856 -23.21049,-45.7846 -23.2101,-45.7843 -23.21064,-45.78506 -23.21265,-45.78662 -23.21405,-45.78788 -23.21344,-45.78917 -23.21182,-45.79085 -23.20867,-45.79047 -23.20788,-45.78812 -23.20626,-45.78759 -23.20476)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-27'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 28', 'setor-socioeconomico-28', 'sp-sao-jose-dos-campos-setor-socioeconomico-28', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.88403 -23.21914,-45.89178 -23.21203,-45.88374 -23.20438,-45.88284 -23.2053,-45.88204 -23.20729,-45.88213 -23.2079,-45.88449 -23.20877,-45.88373 -23.20995,-45.88326 -23.21392,-45.86957 -23.2311,-45.86695 -23.24312,-45.86186 -23.24795,-45.86203 -23.25031,-45.8654 -23.25137,-45.86508 -23.25395,-45.86773 -23.25441,-45.86933 -23.25528,-45.87154 -23.25135,-45.87143 -23.25081,-45.87245 -23.25023,-45.87224 -23.24976,-45.87299 -23.24966,-45.87303 -23.2492,-45.87355 -23.24928,-45.87346 -23.24856,-45.87415 -23.24871,-45.87457 -23.24765,-45.87629 -23.24686,-45.8776 -23.24404,-45.87755 -23.24329,-45.8769 -23.2424,-45.8767 -23.23761,-45.87642 -23.23709,-45.87551 -23.2372,-45.87479 -23.23653,-45.87567 -23.23439,-45.87514 -23.23289,-45.87589 -23.23249,-45.87646 -23.23052,-45.87753 -23.22956,-45.87808 -23.22581,-45.87893 -23.22398,-45.88403 -23.21914)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-28'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 29', 'setor-socioeconomico-29', 'sp-sao-jose-dos-campos-setor-socioeconomico-29', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.8297 -23.26145,-45.84001 -23.25439,-45.8617 -23.24717,-45.85563 -23.249,-45.85211 -23.24922,-45.84536 -23.24562,-45.84377 -23.2455,-45.84522 -23.2443,-45.84593 -23.24039,-45.84782 -23.23932,-45.84854 -23.23833,-45.8491 -23.23535,-45.84989 -23.23464,-45.85236 -23.23489,-45.85349 -23.23314,-45.85436 -23.22988,-45.85574 -23.22834,-45.85599 -23.22755,-45.85525 -23.22643,-45.85292 -23.22559,-45.85358 -23.22367,-45.8538 -23.2214,-45.85264 -23.22159,-45.85203 -23.2203,-45.85051 -23.21966,-45.84615 -23.22454,-45.8453 -23.22655,-45.84484 -23.22556,-45.84617 -23.21854,-45.84558 -23.21577,-45.84409 -23.21715,-45.84183 -23.22028,-45.83957 -23.22128,-45.83841 -23.22241,-45.83481 -23.22982,-45.82923 -23.22643,-45.8271 -23.22392,-45.8203 -23.23636,-45.81334 -23.24437,-45.81241 -23.24454,-45.81191 -23.24504,-45.81012 -23.24325,-45.80901 -23.24093,-45.80013 -23.23372,-45.80009 -23.2357,-45.80059 -23.23697,-45.79999 -23.2382,-45.79997 -23.24023,-45.79954 -23.241,-45.80031 -23.24215,-45.80036 -23.24413,-45.79773 -23.2465,-45.79528 -23.24752,-45.79341 -23.24919,-45.80507 -23.26063,-45.8075 -23.2624,-45.81085 -23.26404,-45.8206 -23.26719,-45.8297 -23.26145)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-29'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 30', 'setor-socioeconomico-30', 'sp-sao-jose-dos-campos-setor-socioeconomico-30', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.78153 -23.22149,-45.78356 -23.21953,-45.78484 -23.21716,-45.78788 -23.21344,-45.78662 -23.21405,-45.7854 -23.21313,-45.7843 -23.21064,-45.7846 -23.2101,-45.7856 -23.21049,-45.78537 -23.20951,-45.78262 -23.20836,-45.78001 -23.2066,-45.78283 -23.20157,-45.78452 -23.20025,-45.78112 -23.19846,-45.78169 -23.19723,-45.78141 -23.19537,-45.7817 -23.19464,-45.78002 -23.19348,-45.78025 -23.19226,-45.78077 -23.19122,-45.78383 -23.18905,-45.78809 -23.18693,-45.79057 -23.18379,-45.78981 -23.18322,-45.78872 -23.18112,-45.78737 -23.18015,-45.78683 -23.17895,-45.7848 -23.1775,-45.78424 -23.17547,-45.78161 -23.17322,-45.78157 -23.1728,-45.77901 -23.17548,-45.77869 -23.17318,-45.77687 -23.16951,-45.77456 -23.1675,-45.77283 -23.16509,-45.76905 -23.16476,-45.76666 -23.16268,-45.7655 -23.16215,-45.76375 -23.16238,-45.76234 -23.16354,-45.75992 -23.16637,-45.75664 -23.17189,-45.75209 -23.17808,-45.75203 -23.18009,-45.75077 -23.18417,-45.75054 -23.18656,-45.75097 -23.19239,-45.74757 -23.19905,-45.74647 -23.19947,-45.7424 -23.19889,-45.74164 -23.19918,-45.74139 -23.19976,-45.74152 -23.20042,-45.74089 -23.20101,-45.74128 -23.20182,-45.73972 -23.20282,-45.73863 -23.20465,-45.73959 -23.20677,-45.73898 -23.20846,-45.73773 -23.21024,-45.73818 -23.21349,-45.73755 -23.21676,-45.73444 -23.21929,-45.73415 -23.22091,-45.732 -23.22367,-45.73171 -23.22469,-45.73187 -23.22706,-45.73051 -23.22917,-45.72936 -23.23015,-45.72697 -23.23103,-45.72642 -23.23214,-45.72423 -23.23427,-45.723 -23.23684,-45.72128 -23.23795,-45.72222 -23.23902,-45.72326 -23.23941,-45.72747 -23.23854,-45.73015 -23.23902,-45.73344 -23.24143,-45.73596 -23.24447,-45.74157 -23.24584,-45.74339 -23.24725,-45.74404 -23.24892,-45.74388 -23.25085,-45.74442 -23.25194,-45.74629 -23.25281,-45.74756 -23.25231,-45.74823 -23.25355,-45.74829 -23.25513,-45.74948 -23.25371,-45.75084 -23.2549,-45.75245 -23.25447,-45.75347 -23.25372,-45.75286 -23.25169,-45.75484 -23.24826,-45.75484 -23.24549,-45.75557 -23.24209,-45.75558 -23.24015,-45.75635 -23.23895,-45.75822 -23.23783,-45.75968 -23.23407,-45.76104 -23.23341,-45.76201 -23.23393,-45.76439 -23.23373,-45.76587 -23.23458,-45.76754 -23.23442,-45.7684 -23.23352,-45.76897 -23.23112,-45.76852 -23.22928,-45.7673 -23.22777,-45.76737 -23.22727,-45.76935 -23.22625,-45.76965 -23.22516,-45.77497 -23.22214,-45.77857 -23.22302,-45.78043 -23.22245,-45.78153 -23.22149)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-30'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 31', 'setor-socioeconomico-31', 'sp-sao-jose-dos-campos-setor-socioeconomico-31', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.79379 -23.22283,-45.79244 -23.22274,-45.78826 -23.22134,-45.78665 -23.21991,-45.78512 -23.21949,-45.78212 -23.22065,-45.78137 -23.22182,-45.7799 -23.22267,-45.77811 -23.22298,-45.77497 -23.22214,-45.76957 -23.22525,-45.7828 -23.23467,-45.78447 -23.2362,-45.79341 -23.24919,-45.79528 -23.24752,-45.79773 -23.2465,-45.80036 -23.24413,-45.80031 -23.24215,-45.79954 -23.241,-45.79997 -23.24023,-45.79996 -23.23837,-45.80036 -23.2374,-45.80058 -23.23676,-45.80009 -23.2357,-45.80013 -23.23372,-45.80901 -23.24093,-45.81012 -23.24325,-45.81082 -23.24367,-45.81163 -23.24499,-45.81334 -23.24437,-45.8203 -23.23636,-45.8271 -23.22392,-45.8318 -23.21635,-45.83142 -23.20934,-45.83269 -23.20716,-45.83581 -23.2045,-45.83664 -23.20144,-45.83419 -23.20224,-45.83031 -23.20255,-45.82959 -23.2032,-45.82525 -23.20251,-45.82384 -23.20263,-45.82035 -23.20473,-45.82005 -23.20596,-45.81909 -23.20739,-45.8177 -23.20786,-45.81495 -23.20963,-45.81724 -23.2123,-45.81272 -23.21876,-45.81219 -23.219,-45.80462 -23.2136,-45.79516 -23.22077,-45.79379 -23.22283)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-31'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: São Manuel (3550100) — 9 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'sao-manuel', 'São Manuel', '/maps/sp-sao-manuel.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Manuel', 'sao-manuel', 'Aparecida de São Manuel', 'aparecida-de-sao-manuel', 'sp-sao-manuel-aparecida-de-sao-manuel', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-manuel', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.60987 -22.72735,-48.59899 -22.73224,-48.61214 -22.74837,-48.6262 -22.75809,-48.62306 -22.75253,-48.62286 -22.75146,-48.62498 -22.74832,-48.62944 -22.7443,-48.62318 -22.74007,-48.62127 -22.73737,-48.62282 -22.73383,-48.62388 -22.73418,-48.62451 -22.73271,-48.6238 -22.73244,-48.6253 -22.7305,-48.61991 -22.729,-48.61589 -22.72671,-48.61519 -22.72485,-48.61114 -22.72677,-48.61186 -22.72428,-48.60978 -22.7247,-48.60942 -22.72635,-48.60987 -22.72735)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-manuel' AND n.slug = 'aparecida-de-sao-manuel'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Manuel', 'sao-manuel', 'Centro', 'centro', 'sp-sao-manuel-centro', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-manuel', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.5697 -22.73635,-48.57033 -22.73705,-48.5739 -22.73408,-48.57636 -22.73683,-48.57597 -22.73529,-48.5745 -22.73358,-48.57624 -22.73215,-48.5748 -22.73023,-48.5737 -22.72907,-48.57122 -22.72772,-48.57018 -22.72768,-48.57018 -22.72714,-48.56956 -22.728,-48.56889 -22.72658,-48.56449 -22.73241,-48.56508 -22.73324,-48.56367 -22.73403,-48.56237 -22.73555,-48.56116 -22.7358,-48.56277 -22.73598,-48.56577 -22.73452,-48.56524 -22.73504,-48.56792 -22.73791,-48.5697 -22.73635)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-manuel' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Manuel', 'sao-manuel', 'Flamboyants', 'flamboyants', 'sp-sao-manuel-flamboyants', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-manuel', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.57268 -22.75471,-48.57614 -22.75217,-48.59306 -22.74462,-48.59107 -22.74371,-48.58954 -22.74132,-48.58763 -22.74106,-48.58632 -22.74002,-48.58278 -22.73958,-48.58082 -22.73792,-48.57796 -22.73697,-48.57764 -22.73608,-48.57789 -22.73474,-48.57728 -22.73398,-48.5761 -22.73278,-48.57624 -22.73215,-48.5745 -22.73358,-48.57597 -22.73529,-48.57636 -22.73683,-48.5739 -22.73408,-48.57033 -22.73705,-48.57178 -22.73865,-48.56952 -22.73955,-48.56541 -22.74304,-48.56468 -22.7439,-48.56417 -22.74579,-48.56449 -22.74675,-48.56398 -22.74679,-48.5652 -22.75,-48.56961 -22.75902,-48.57268 -22.75471)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-manuel' AND n.slug = 'flamboyants'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Manuel', 'sao-manuel', 'Ipês', 'ipes', 'sp-sao-manuel-ipes', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-manuel', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.58327 -22.72837,-48.58528 -22.72891,-48.59011 -22.73154,-48.59326 -22.73255,-48.59734 -22.73299,-48.60407 -22.72943,-48.60446 -22.72725,-48.60325 -22.7226,-48.60154 -22.71904,-48.60011 -22.71701,-48.59022 -22.71574,-48.58828 -22.71214,-48.58663 -22.71563,-48.5786 -22.71537,-48.57882 -22.71594,-48.57757 -22.71773,-48.57633 -22.71865,-48.57568 -22.71869,-48.57183 -22.72089,-48.571 -22.72252,-48.57011 -22.7231,-48.5702 -22.72431,-48.56963 -22.72581,-48.57017 -22.72684,-48.57131 -22.7269,-48.57122 -22.72772,-48.57445 -22.72978,-48.57624 -22.73215,-48.5761 -22.73278,-48.57659 -22.73327,-48.57739 -22.73282,-48.57724 -22.73239,-48.5791 -22.73132,-48.57945 -22.73192,-48.58361 -22.72979,-48.58327 -22.72837)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-manuel' AND n.slug = 'ipes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Manuel', 'sao-manuel', 'Jequitibás', 'jequitibas', 'sp-sao-manuel-jequitibas', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-manuel', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.56365 -22.73047,-48.56522 -22.73142,-48.56889 -22.72658,-48.56953 -22.72802,-48.57018 -22.72714,-48.57018 -22.72768,-48.57122 -22.72772,-48.57131 -22.7269,-48.57017 -22.72684,-48.56963 -22.72581,-48.5702 -22.72431,-48.57011 -22.7231,-48.571 -22.72252,-48.57183 -22.72089,-48.5766 -22.71842,-48.57757 -22.71773,-48.57882 -22.71594,-48.5786 -22.71537,-48.55698 -22.71465,-48.55713 -22.71545,-48.55525 -22.72101,-48.55549 -22.72396,-48.55502 -22.72468,-48.54911 -22.72931,-48.5568 -22.73191,-48.5576 -22.73257,-48.55799 -22.73212,-48.5586 -22.73222,-48.5606 -22.7343,-48.56271 -22.73367,-48.56373 -22.73296,-48.5625 -22.73179,-48.56365 -22.73047)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-manuel' AND n.slug = 'jequitibas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Manuel', 'sao-manuel', 'Paineiras', 'paineiras', 'sp-sao-manuel-paineiras', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-manuel', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.5576 -22.73257,-48.5568 -22.73191,-48.54911 -22.72931,-48.54689 -22.73382,-48.54062 -22.7342,-48.54 -22.73243,-48.53619 -22.73033,-48.53653 -22.73866,-48.53848 -22.74644,-48.54122 -22.75385,-48.5446 -22.75939,-48.54718 -22.76891,-48.55331 -22.76899,-48.55335 -22.76875,-48.55497 -22.76214,-48.55602 -22.75429,-48.55708 -22.75218,-48.55853 -22.7506,-48.55939 -22.74842,-48.55981 -22.746,-48.55916 -22.7369,-48.55957 -22.73549,-48.5606 -22.7343,-48.5586 -22.73222,-48.55799 -22.73212,-48.5576 -22.73257)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-manuel' AND n.slug = 'paineiras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Manuel', 'sao-manuel', 'Pau Brasil', 'pau-brasil', 'sp-sao-manuel-pau-brasil', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-manuel', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.56293 -22.73943,-48.56492 -22.73975,-48.56408 -22.7422,-48.56595 -22.74257,-48.57002 -22.7392,-48.57178 -22.73865,-48.5697 -22.73635,-48.56792 -22.73791,-48.56524 -22.73504,-48.56577 -22.73452,-48.56277 -22.73598,-48.56116 -22.7358,-48.56237 -22.73555,-48.56367 -22.73403,-48.56518 -22.73307,-48.56449 -22.73241,-48.56522 -22.73142,-48.56365 -22.73047,-48.5625 -22.73179,-48.56373 -22.73296,-48.56271 -22.73367,-48.56011 -22.73455,-48.55916 -22.7369,-48.55981 -22.746,-48.55939 -22.74842,-48.55853 -22.7506,-48.55708 -22.75218,-48.55602 -22.75429,-48.55497 -22.76214,-48.55331 -22.76899,-48.55847 -22.76908,-48.55889 -22.76802,-48.56021 -22.76736,-48.56022 -22.7625,-48.56195 -22.75506,-48.56113 -22.75279,-48.56122 -22.75124,-48.56233 -22.74576,-48.56359 -22.7421,-48.56293 -22.73943)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-manuel' AND n.slug = 'pau-brasil'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Manuel', 'sao-manuel', 'Quaresmeiras', 'quaresmeiras', 'sp-sao-manuel-quaresmeiras', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-manuel', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.57302 -22.75437,-48.56961 -22.75902,-48.57015 -22.76019,-48.57088 -22.76077,-48.57172 -22.76021,-48.57161 -22.75972,-48.57453 -22.7591,-48.57531 -22.76243,-48.5765 -22.76317,-48.5772 -22.76314,-48.57902 -22.76469,-48.58448 -22.76718,-48.58612 -22.76847,-48.58776 -22.77122,-48.59083 -22.77143,-48.59033 -22.76965,-48.59439 -22.77146,-48.59891 -22.77462,-48.60309 -22.77605,-48.60275 -22.77219,-48.60196 -22.77062,-48.60109 -22.76904,-48.60239 -22.76487,-48.60039 -22.76125,-48.60057 -22.75597,-48.61628 -22.75577,-48.61596 -22.75428,-48.61393 -22.75137,-48.61095 -22.74953,-48.59472 -22.74388,-48.57614 -22.75217,-48.57302 -22.75437)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-manuel' AND n.slug = 'quaresmeiras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Manuel', 'sao-manuel', 'Sibipirunas', 'sibipirunas', 'sp-sao-manuel-sibipirunas', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-manuel', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-48.57531 -22.76243,-48.57453 -22.7591,-48.57161 -22.75972,-48.57172 -22.76021,-48.57088 -22.76077,-48.57015 -22.76019,-48.5652 -22.75,-48.56398 -22.74679,-48.56449 -22.74675,-48.56417 -22.74579,-48.56233 -22.74576,-48.56113 -22.75213,-48.56195 -22.75506,-48.56022 -22.7625,-48.56024 -22.76724,-48.55889 -22.76802,-48.55847 -22.76908,-48.56759 -22.76956,-48.56889 -22.76658,-48.5701 -22.76611,-48.57667 -22.76895,-48.57999 -22.77158,-48.58123 -22.77311,-48.58805 -22.77428,-48.58818 -22.77254,-48.58757 -22.77061,-48.58612 -22.76847,-48.58448 -22.76718,-48.57902 -22.76469,-48.5772 -22.76314,-48.5765 -22.76317,-48.57531 -22.76243)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-manuel' AND n.slug = 'sibipirunas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: São Sebastião (3550704) — 37 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'sao-sebastiao', 'São Sebastião', '/maps/sp-sao-sebastiao.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Arrastão', 'arrastao', 'sp-sao-sebastiao-arrastao', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.40072 -23.77415,-45.40391 -23.77447,-45.40718 -23.77528,-45.40895 -23.77362,-45.40912 -23.77301,-45.41056 -23.77306,-45.40816 -23.77085,-45.40256 -23.7681,-45.40294 -23.76902,-45.40326 -23.77002,-45.40303 -23.77089,-45.40022 -23.77368,-45.40072 -23.77415)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'arrastao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Baleia', 'baleia', 'sp-sao-sebastiao-baleia', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.66081 -23.77486,-45.66032 -23.77628,-45.6605 -23.77848,-45.66628 -23.78573,-45.66664 -23.78511,-45.66538 -23.78295,-45.66567 -23.78267,-45.66381 -23.7798,-45.66408 -23.77899,-45.66622 -23.77713,-45.66882 -23.7758,-45.67184 -23.77496,-45.67532 -23.77457,-45.68205 -23.77476,-45.68482 -23.77556,-45.68488 -23.77849,-45.68684 -23.77861,-45.68662 -23.77169,-45.68692 -23.77092,-45.68673 -23.77043,-45.68565 -23.76994,-45.68608 -23.76912,-45.68548 -23.76851,-45.68596 -23.76777,-45.68547 -23.76769,-45.6858 -23.7669,-45.68513 -23.76681,-45.68451 -23.76593,-45.68514 -23.76553,-45.68428 -23.76514,-45.68455 -23.76451,-45.68549 -23.76421,-45.6854 -23.76358,-45.68634 -23.76335,-45.68587 -23.76279,-45.68659 -23.76141,-45.68623 -23.7597,-45.6855 -23.76,-45.68559 -23.75927,-45.68488 -23.75789,-45.68396 -23.75772,-45.68418 -23.75661,-45.68381 -23.75606,-45.68471 -23.75554,-45.68415 -23.75387,-45.6835 -23.75331,-45.68399 -23.74811,-45.68307 -23.74773,-45.6827 -23.74931,-45.68028 -23.75004,-45.67724 -23.75003,-45.67211 -23.7477,-45.67175 -23.74705,-45.67183 -23.74595,-45.67069 -23.74408,-45.66973 -23.74612,-45.66813 -23.74613,-45.667 -23.74505,-45.66637 -23.74589,-45.66523 -23.74613,-45.66418 -23.7478,-45.66047 -23.75096,-45.66103 -23.75552,-45.65896 -23.75523,-45.65996 -23.76205,-45.65413 -23.76387,-45.65049 -23.76659,-45.65056 -23.76866,-45.6522 -23.76862,-45.65255 -23.76971,-45.65138 -23.76967,-45.65166 -23.77072,-45.65473 -23.77404,-45.65776 -23.77396,-45.66081 -23.77486)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'baleia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Barequeçaba', 'barequecaba', 'sp-sao-sebastiao-barequecaba', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.43289 -23.82902,-45.43828 -23.82694,-45.44074 -23.8267,-45.44125 -23.82689,-45.44167 -23.82827,-45.4417 -23.82997,-45.44198 -23.83013,-45.44238 -23.82956,-45.44321 -23.8299,-45.44508 -23.8321,-45.44647 -23.83297,-45.44535 -23.82967,-45.44296 -23.82856,-45.44276 -23.82647,-45.44162 -23.82352,-45.44141 -23.82137,-45.44086 -23.81998,-45.441 -23.81933,-45.43842 -23.81727,-45.43561 -23.81626,-45.43318 -23.81684,-45.43305 -23.81762,-45.43066 -23.82014,-45.42922 -23.8225,-45.42813 -23.82262,-45.42713 -23.82222,-45.42712 -23.82347,-45.42614 -23.82486,-45.42583 -23.82633,-45.42301 -23.82925,-45.42349 -23.82966,-45.42382 -23.82886,-45.42472 -23.82937,-45.4254 -23.82891,-45.42674 -23.82974,-45.4272 -23.83073,-45.43226 -23.83313,-45.43243 -23.83264,-45.43115 -23.83051,-45.43289 -23.82902)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'barequecaba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Barra do Sahy', 'barra-do-sahy', 'sp-sao-sebastiao-barra-do-sahy', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.69383 -23.77613,-45.69499 -23.77493,-45.69963 -23.77281,-45.7022 -23.77287,-45.70259 -23.77352,-45.70225 -23.77419,-45.70275 -23.77451,-45.70281 -23.77402,-45.70355 -23.77423,-45.70483 -23.77329,-45.70449 -23.76975,-45.70388 -23.76937,-45.70376 -23.76792,-45.70214 -23.76816,-45.70237 -23.76656,-45.69947 -23.76511,-45.69749 -23.76532,-45.696 -23.76412,-45.69534 -23.76253,-45.69119 -23.76332,-45.68891 -23.76772,-45.68831 -23.76805,-45.68775 -23.76771,-45.68869 -23.76518,-45.6908 -23.76269,-45.69205 -23.75981,-45.69543 -23.75861,-45.69345 -23.75719,-45.69234 -23.75697,-45.69032 -23.75571,-45.69079 -23.75262,-45.69203 -23.75259,-45.69391 -23.75351,-45.6955 -23.75355,-45.69748 -23.75089,-45.6968 -23.74984,-45.69492 -23.75011,-45.69384 -23.7507,-45.69313 -23.75028,-45.69416 -23.74532,-45.69344 -23.74408,-45.6946 -23.74307,-45.69364 -23.74251,-45.69402 -23.74131,-45.69307 -23.74117,-45.6933 -23.73983,-45.69263 -23.73986,-45.69198 -23.73918,-45.69149 -23.73969,-45.69057 -23.73967,-45.69017 -23.74076,-45.68873 -23.74069,-45.68869 -23.74216,-45.68645 -23.74213,-45.6868 -23.74278,-45.68881 -23.74372,-45.68899 -23.74428,-45.68645 -23.74515,-45.68672 -23.74657,-45.68548 -23.74707,-45.68478 -23.74818,-45.68399 -23.74811,-45.68384 -23.74873,-45.6835 -23.75331,-45.68471 -23.75507,-45.68456 -23.75583,-45.68381 -23.75606,-45.68418 -23.75661,-45.68396 -23.75772,-45.68488 -23.75789,-45.68559 -23.75927,-45.6855 -23.76,-45.68623 -23.7597,-45.68659 -23.76141,-45.68587 -23.76279,-45.68634 -23.76335,-45.6854 -23.76358,-45.68549 -23.76421,-45.68455 -23.76451,-45.68427 -23.76521,-45.68514 -23.76553,-45.68451 -23.76593,-45.68502 -23.76678,-45.6858 -23.7669,-45.68547 -23.76769,-45.68597 -23.76786,-45.68548 -23.76851,-45.68608 -23.76912,-45.68565 -23.76994,-45.68673 -23.77043,-45.68692 -23.77092,-45.68662 -23.77169,-45.68684 -23.77861,-45.68815 -23.77818,-45.68931 -23.77871,-45.69046 -23.78043,-45.69058 -23.78198,-45.6911 -23.78237,-45.69261 -23.78274,-45.69494 -23.78243,-45.69686 -23.78015,-45.69455 -23.77681,-45.69377 -23.77673,-45.69383 -23.77613)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'barra-do-sahy'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Barra do Una', 'barra-do-una', 'sp-sao-sebastiao-barra-do-una', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.76095 -23.76651,-45.76088 -23.76495,-45.76246 -23.7634,-45.76428 -23.76276,-45.76752 -23.76243,-45.7764 -23.76306,-45.77738 -23.76377,-45.77758 -23.76505,-45.77965 -23.76614,-45.78049 -23.76584,-45.78033 -23.76453,-45.7792 -23.76352,-45.77869 -23.76075,-45.78056 -23.7621,-45.78238 -23.76251,-45.78243 -23.75636,-45.78338 -23.75639,-45.78332 -23.76268,-45.78496 -23.76282,-45.78528 -23.76248,-45.78539 -23.75185,-45.77592 -23.75366,-45.76815 -23.75393,-45.76676 -23.75365,-45.76677 -23.7516,-45.76455 -23.75065,-45.76383 -23.7513,-45.76543 -23.75225,-45.76542 -23.7536,-45.76186 -23.75371,-45.76176 -23.75109,-45.76322 -23.74636,-45.7542 -23.74188,-45.7538 -23.72627,-45.7541 -23.7254,-45.75367 -23.72436,-45.75495 -23.72165,-45.75486 -23.72065,-45.7561 -23.71927,-45.75579 -23.71819,-45.75531 -23.7189,-45.75461 -23.71827,-45.75423 -23.71858,-45.75359 -23.71828,-45.75313 -23.71964,-45.75254 -23.72002,-45.7526 -23.7212,-45.7522 -23.72146,-45.7496 -23.72048,-45.749 -23.71915,-45.748 -23.71972,-45.74736 -23.71917,-45.74615 -23.71964,-45.74559 -23.71925,-45.74561 -23.71851,-45.74493 -23.71855,-45.74464 -23.71771,-45.74203 -23.71998,-45.74122 -23.7196,-45.74109 -23.71872,-45.73985 -23.71868,-45.73968 -23.71794,-45.73857 -23.71821,-45.73779 -23.71735,-45.7374 -23.71758,-45.73723 -23.71944,-45.73689 -23.71976,-45.7346 -23.71914,-45.73285 -23.71912,-45.73205 -23.71884,-45.7314 -23.71767,-45.7297 -23.71771,-45.72964 -23.71645,-45.72888 -23.716,-45.72808 -23.71367,-45.72747 -23.71477,-45.72734 -23.71711,-45.72378 -23.71607,-45.7233 -23.71505,-45.7223 -23.71544,-45.72197 -23.71465,-45.72088 -23.71555,-45.71999 -23.71454,-45.71896 -23.71578,-45.71807 -23.71496,-45.71751 -23.7159,-45.71658 -23.71613,-45.71602 -23.71527,-45.7163 -23.71406,-45.71563 -23.71404,-45.71433 -23.7132,-45.7134 -23.71389,-45.71409 -23.71496,-45.71421 -23.7171,-45.71573 -23.71796,-45.7171 -23.72002,-45.71792 -23.71965,-45.71831 -23.72041,-45.71953 -23.72036,-45.71968 -23.72225,-45.72173 -23.72186,-45.72332 -23.72237,-45.72428 -23.72371,-45.72385 -23.72501,-45.72561 -23.72611,-45.7259 -23.72751,-45.72796 -23.72773,-45.72909 -23.72849,-45.72932 -23.72985,-45.72863 -23.73091,-45.72932 -23.73166,-45.72842 -23.73311,-45.72906 -23.73513,-45.73096 -23.73685,-45.73087 -23.73728,-45.72977 -23.73795,-45.7326 -23.73895,-45.73337 -23.73973,-45.73284 -23.74086,-45.73066 -23.74146,-45.7304 -23.7419,-45.73449 -23.74422,-45.73652 -23.74647,-45.73902 -23.74808,-45.73987 -23.74941,-45.74189 -23.74976,-45.74324 -23.75128,-45.7455 -23.75174,-45.74612 -23.75344,-45.74901 -23.75368,-45.75059 -23.75526,-45.75116 -23.75449,-45.75167 -23.75445,-45.75448 -23.75655,-45.75633 -23.75915,-45.75684 -23.76119,-45.75644 -23.76157,-45.7544 -23.76129,-45.75369 -23.76232,-45.75362 -23.76351,-45.75643 -23.76534,-45.75907 -23.76894,-45.76037 -23.76874,-45.76152 -23.76772,-45.76243 -23.76756,-45.76206 -23.76701,-45.76083 -23.76684,-45.76095 -23.76651)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'barra-do-una'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Boiçucanga', 'boicucanga', 'sp-sao-sebastiao-boicucanga', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.60813 -23.76331,-45.60694 -23.76247,-45.60578 -23.76237,-45.60574 -23.76366,-45.60407 -23.76417,-45.60487 -23.76547,-45.60369 -23.76651,-45.60474 -23.7685,-45.60451 -23.76903,-45.6038 -23.7693,-45.60033 -23.76786,-45.59869 -23.76593,-45.59576 -23.76473,-45.5954 -23.76425,-45.59408 -23.76437,-45.59263 -23.76362,-45.59049 -23.76351,-45.58795 -23.76254,-45.58688 -23.76251,-45.5863 -23.76165,-45.58271 -23.76044,-45.57927 -23.7598,-45.57904 -23.76016,-45.57918 -23.76094,-45.58147 -23.76187,-45.58173 -23.76296,-45.58277 -23.76307,-45.58444 -23.76455,-45.58462 -23.7653,-45.58626 -23.76546,-45.5894 -23.76778,-45.59079 -23.76809,-45.59175 -23.76908,-45.59278 -23.76945,-45.5935 -23.77044,-45.5945 -23.77038,-45.59634 -23.77335,-45.59754 -23.77359,-45.5982 -23.77514,-45.6001 -23.77466,-45.60046 -23.7751,-45.60041 -23.77641,-45.60126 -23.77701,-45.6025 -23.77625,-45.60275 -23.77745,-45.60362 -23.77748,-45.60487 -23.77849,-45.607 -23.77909,-45.60726 -23.78047,-45.60923 -23.78029,-45.60998 -23.78141,-45.60993 -23.78267,-45.6106 -23.783,-45.61158 -23.78278,-45.61186 -23.78313,-45.61179 -23.78369,-45.61073 -23.78452,-45.61141 -23.78527,-45.61082 -23.78608,-45.61169 -23.78667,-45.61296 -23.78509,-45.61439 -23.78539,-45.61524 -23.78515,-45.61547 -23.78578,-45.61459 -23.78859,-45.61535 -23.7902,-45.61682 -23.79079,-45.61923 -23.79033,-45.61962 -23.79063,-45.61975 -23.7915,-45.62095 -23.79134,-45.62173 -23.79227,-45.62321 -23.79224,-45.6231 -23.79393,-45.62206 -23.7956,-45.62186 -23.79658,-45.62353 -23.79934,-45.62193 -23.8003,-45.62162 -23.80106,-45.62215 -23.80194,-45.62162 -23.80253,-45.6228 -23.80502,-45.62311 -23.80508,-45.62327 -23.80437,-45.6238 -23.80412,-45.62362 -23.80291,-45.62426 -23.80219,-45.62487 -23.80218,-45.62476 -23.80169,-45.6259 -23.80131,-45.62656 -23.80006,-45.62627 -23.79892,-45.62405 -23.79583,-45.6242 -23.79534,-45.6247 -23.79523,-45.62454 -23.79494,-45.62581 -23.79478,-45.62503 -23.79412,-45.62451 -23.79149,-45.62483 -23.79111,-45.62753 -23.79074,-45.62657 -23.78998,-45.62514 -23.78994,-45.62491 -23.78946,-45.62509 -23.78777,-45.62602 -23.78654,-45.62825 -23.78498,-45.63329 -23.78361,-45.63866 -23.78327,-45.6414 -23.78411,-45.6416 -23.78458,-45.64214 -23.78437,-45.63882 -23.78275,-45.63882 -23.78207,-45.6375 -23.78202,-45.63451 -23.78082,-45.63278 -23.77802,-45.63155 -23.77775,-45.63101 -23.77874,-45.62802 -23.77889,-45.62674 -23.7776,-45.62535 -23.77518,-45.62246 -23.77368,-45.62048 -23.77067,-45.61565 -23.77178,-45.61433 -23.77247,-45.61359 -23.77217,-45.61246 -23.77048,-45.61089 -23.77087,-45.60999 -23.77038,-45.60868 -23.77091,-45.60823 -23.77035,-45.60858 -23.7679,-45.60944 -23.76642,-45.60868 -23.76579,-45.60891 -23.76385,-45.60813 -23.76331)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'boicucanga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Boracéia', 'boraceia', 'sp-sao-sebastiao-boraceia', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.81323 -23.75814,-45.82416 -23.75735,-45.8424 -23.7582,-45.82004 -23.73693,-45.81984 -23.73956,-45.81962 -23.74034,-45.81827 -23.74159,-45.8186 -23.74196,-45.81725 -23.74279,-45.81557 -23.74266,-45.81569 -23.74166,-45.81331 -23.74163,-45.81314 -23.75534,-45.80577 -23.75678,-45.79531 -23.7504,-45.7953 -23.76969,-45.79651 -23.76977,-45.79645 -23.76871,-45.79778 -23.76792,-45.79892 -23.76844,-45.80067 -23.76969,-45.8042 -23.76981,-45.80449 -23.76789,-45.80402 -23.76651,-45.80354 -23.7658,-45.80295 -23.76594,-45.80165 -23.7638,-45.80222 -23.76196,-45.8036 -23.76074,-45.80771 -23.75911,-45.81323 -23.75814)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'boraceia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Calhetas', 'calhetas', 'sp-sao-sebastiao-calhetas', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.51612 -23.82995,-45.52084 -23.83102,-45.52219 -23.83294,-45.52284 -23.8332,-45.52296 -23.8328,-45.52182 -23.83136,-45.52193 -23.83088,-45.52243 -23.82954,-45.51976 -23.82832,-45.51954 -23.82605,-45.51509 -23.82831,-45.51612 -23.82995)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'calhetas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Camburi', 'camburi', 'sp-sao-sebastiao-camburi', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.62313 -23.75444,-45.6209 -23.75419,-45.61969 -23.75287,-45.616 -23.75101,-45.61588 -23.75196,-45.61648 -23.75304,-45.61612 -23.7539,-45.61159 -23.75447,-45.61183 -23.75631,-45.61329 -23.75801,-45.6142 -23.75852,-45.61545 -23.76091,-45.61684 -23.76011,-45.61918 -23.76022,-45.62207 -23.76301,-45.62527 -23.76389,-45.62526 -23.76465,-45.62198 -23.76557,-45.62162 -23.76764,-45.62356 -23.7674,-45.62608 -23.76804,-45.62847 -23.76686,-45.62891 -23.76749,-45.62907 -23.7689,-45.63235 -23.7716,-45.63238 -23.77379,-45.63119 -23.77508,-45.63203 -23.77556,-45.63316 -23.7755,-45.63405 -23.77495,-45.63644 -23.77441,-45.63892 -23.77618,-45.6397 -23.77942,-45.63918 -23.78034,-45.63882 -23.78275,-45.64138 -23.78388,-45.64064 -23.78189,-45.64133 -23.78095,-45.64154 -23.77877,-45.64246 -23.77888,-45.6422 -23.77821,-45.64312 -23.77773,-45.64482 -23.7775,-45.64644 -23.77785,-45.6464 -23.77952,-45.64789 -23.78017,-45.64812 -23.78001,-45.64782 -23.77953,-45.64826 -23.77952,-45.64797 -23.77872,-45.64878 -23.77814,-45.65339 -23.77823,-45.65823 -23.77897,-45.65997 -23.78104,-45.66009 -23.78205,-45.66112 -23.78251,-45.66271 -23.78235,-45.6629 -23.78508,-45.66535 -23.78587,-45.66628 -23.78573,-45.6605 -23.77848,-45.66032 -23.77628,-45.66081 -23.77486,-45.65776 -23.77396,-45.65473 -23.77404,-45.65166 -23.77072,-45.65138 -23.76967,-45.65255 -23.76971,-45.6522 -23.76862,-45.65056 -23.76866,-45.65049 -23.76659,-45.65279 -23.76463,-45.65439 -23.76376,-45.65996 -23.76205,-45.65896 -23.75523,-45.66103 -23.75552,-45.66047 -23.75096,-45.66 -23.7514,-45.6584 -23.75147,-45.65749 -23.75067,-45.65621 -23.75073,-45.65571 -23.75035,-45.65579 -23.74998,-45.65692 -23.74945,-45.65765 -23.74766,-45.65665 -23.74564,-45.65518 -23.74435,-45.65349 -23.74359,-45.65401 -23.74282,-45.65248 -23.74225,-45.65226 -23.74076,-45.65047 -23.7407,-45.6494 -23.74129,-45.64922 -23.74208,-45.64977 -23.74349,-45.64931 -23.74398,-45.64767 -23.74367,-45.64674 -23.74259,-45.64599 -23.74285,-45.64587 -23.74368,-45.64512 -23.74429,-45.64552 -23.74573,-45.6467 -23.74722,-45.64652 -23.74793,-45.64459 -23.74776,-45.64402 -23.74727,-45.64317 -23.74582,-45.64273 -23.74347,-45.64215 -23.74392,-45.64146 -23.74375,-45.64134 -23.74456,-45.63784 -23.74679,-45.63486 -23.74754,-45.6366 -23.7503,-45.63881 -23.75217,-45.63909 -23.75338,-45.64027 -23.75516,-45.63997 -23.75622,-45.6385 -23.75681,-45.63704 -23.75625,-45.63425 -23.75393,-45.63405 -23.75199,-45.63458 -23.75138,-45.63292 -23.75014,-45.63126 -23.74744,-45.63092 -23.74537,-45.63021 -23.745,-45.63015 -23.74438,-45.62796 -23.74515,-45.62823 -23.74344,-45.62772 -23.74157,-45.62861 -23.74051,-45.62908 -23.73865,-45.62775 -23.73772,-45.62666 -23.73526,-45.62596 -23.73636,-45.62513 -23.73634,-45.62444 -23.73787,-45.62287 -23.73834,-45.6223 -23.74042,-45.62064 -23.7396,-45.61878 -23.73799,-45.61748 -23.73788,-45.61896 -23.74043,-45.61819 -23.74394,-45.61952 -23.74593,-45.62074 -23.74592,-45.62162 -23.74684,-45.62211 -23.74802,-45.62156 -23.74876,-45.62163 -23.75027,-45.62381 -23.75244,-45.62376 -23.75358,-45.62313 -23.75444)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'camburi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Canto do Mar', 'canto-do-mar', 'sp-sao-sebastiao-canto-do-mar', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.42387 -23.71704,-45.42311 -23.71885,-45.42545 -23.71984,-45.43034 -23.72177,-45.43116 -23.72049,-45.43876 -23.72326,-45.43913 -23.7214,-45.43781 -23.72026,-45.43505 -23.71903,-45.43604 -23.71693,-45.43317 -23.71322,-45.43215 -23.71322,-45.43028 -23.71292,-45.42748 -23.71151,-45.42814 -23.70905,-45.42704 -23.70842,-45.42719 -23.70933,-45.42571 -23.71166,-45.42387 -23.71704)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'canto-do-mar'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Centro', 'centro', 'sp-sao-sebastiao-centro', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.40167 -23.80637,-45.40364 -23.80417,-45.40143 -23.79773,-45.39889 -23.7985,-45.39766 -23.79928,-45.39768 -23.7996,-45.39811 -23.79947,-45.3985 -23.79988,-45.39779 -23.80198,-45.39795 -23.80307,-45.39693 -23.80384,-45.39673 -23.80536,-45.39637 -23.80753,-45.39858 -23.80751,-45.39869 -23.80785,-45.39628 -23.80813,-45.39613 -23.80911,-45.39737 -23.80928,-45.39938 -23.80852,-45.40167 -23.80637)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Cigarras', 'cigarras', 'sp-sao-sebastiao-cigarras', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.40596 -23.72971,-45.40412 -23.7267,-45.40764 -23.72869,-45.40808 -23.72797,-45.40905 -23.72753,-45.40991 -23.72402,-45.40914 -23.72412,-45.40808 -23.72579,-45.40661 -23.72637,-45.40446 -23.72488,-45.40175 -23.72536,-45.40121 -23.72482,-45.40067 -23.7251,-45.4002 -23.72466,-45.39956 -23.72474,-45.39774 -23.723,-45.39713 -23.72366,-45.3973 -23.72428,-45.39697 -23.72485,-45.39796 -23.7264,-45.39701 -23.72679,-45.39752 -23.72829,-45.39802 -23.72859,-45.39837 -23.72808,-45.39901 -23.72826,-45.3995 -23.72925,-45.39887 -23.73185,-45.39804 -23.73251,-45.3989 -23.73317,-45.39936 -23.73584,-45.39926 -23.73647,-45.39874 -23.73665,-45.401 -23.73787,-45.40386 -23.73603,-45.402 -23.73559,-45.40138 -23.73447,-45.40574 -23.73454,-45.40585 -23.73395,-45.40657 -23.73372,-45.40601 -23.73241,-45.40657 -23.73169,-45.40596 -23.72971)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'cigarras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Engenho', 'engenho', 'sp-sao-sebastiao-engenho', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.78033 -23.76453,-45.7814 -23.76423,-45.78316 -23.76444,-45.7839 -23.76497,-45.78365 -23.76566,-45.78477 -23.7665,-45.78552 -23.7665,-45.78539 -23.761,-45.78506 -23.76275,-45.78332 -23.76268,-45.78338 -23.75639,-45.78243 -23.75636,-45.78238 -23.76251,-45.78056 -23.7621,-45.77869 -23.76075,-45.77927 -23.76373,-45.78033 -23.76453)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'engenho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Enseada', 'enseada', 'sp-sao-sebastiao-enseada', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.42096 -23.72938,-45.4223 -23.72906,-45.42377 -23.72767,-45.42586 -23.72858,-45.42648 -23.72849,-45.42803 -23.72762,-45.42869 -23.7268,-45.42941 -23.72667,-45.42954 -23.72618,-45.4291 -23.72544,-45.42968 -23.72418,-45.42801 -23.72385,-45.42843 -23.72296,-45.43001 -23.72331,-45.43069 -23.72155,-45.43034 -23.72177,-45.42311 -23.71885,-45.42041 -23.72462,-45.41929 -23.72616,-45.41795 -23.72565,-45.41589 -23.72614,-45.4152 -23.72596,-45.41446 -23.72483,-45.41279 -23.72349,-45.4117 -23.72496,-45.41026 -23.72444,-45.40991 -23.72402,-45.40905 -23.72753,-45.40935 -23.72633,-45.4098 -23.72605,-45.41144 -23.7264,-45.41342 -23.72757,-45.41402 -23.72695,-45.41486 -23.72734,-45.41633 -23.72884,-45.41617 -23.72919,-45.41494 -23.72956,-45.41605 -23.73079,-45.41664 -23.73068,-45.4186 -23.73154,-45.41933 -23.73232,-45.419 -23.73336,-45.4208 -23.73466,-45.42328 -23.73506,-45.42438 -23.73665,-45.42482 -23.73323,-45.4224 -23.73192,-45.42127 -23.73058,-45.42096 -23.72938)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'enseada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Guaecá', 'guaeca', 'sp-sao-sebastiao-guaeca', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.4691 -23.81417,-45.46869 -23.81321,-45.46719 -23.8133,-45.46579 -23.81243,-45.46407 -23.81281,-45.46312 -23.81406,-45.46282 -23.81326,-45.46085 -23.8122,-45.46034 -23.81221,-45.45985 -23.81335,-45.45832 -23.81301,-45.45526 -23.81075,-45.45449 -23.80898,-45.45125 -23.80662,-45.45003 -23.80638,-45.44939 -23.80556,-45.44734 -23.80492,-45.44649 -23.80361,-45.44573 -23.80414,-45.4452 -23.80336,-45.44378 -23.80472,-45.44295 -23.80302,-45.4413 -23.80422,-45.44195 -23.80534,-45.44181 -23.80595,-45.44117 -23.80602,-45.44059 -23.80548,-45.43971 -23.80686,-45.43661 -23.80697,-45.43629 -23.80728,-45.4379 -23.80892,-45.43935 -23.8087,-45.43988 -23.80897,-45.43923 -23.80999,-45.43955 -23.81069,-45.44093 -23.81031,-45.44163 -23.81059,-45.44109 -23.81208,-45.44252 -23.81206,-45.44202 -23.81362,-45.44288 -23.81375,-45.4432 -23.81447,-45.44465 -23.81506,-45.44556 -23.81759,-45.44674 -23.8191,-45.44737 -23.82084,-45.44995 -23.82205,-45.45026 -23.82339,-45.4499 -23.82402,-45.4477 -23.82394,-45.44418 -23.8224,-45.44284 -23.82432,-45.44295 -23.82533,-45.44413 -23.82777,-45.44535 -23.82933,-45.44646 -23.83286,-45.44657 -23.83186,-45.44773 -23.8302,-45.44673 -23.82816,-45.44713 -23.8273,-45.46019 -23.82107,-45.46508 -23.8192,-45.46698 -23.81907,-45.46845 -23.81961,-45.46883 -23.81998,-45.46852 -23.82086,-45.46881 -23.82255,-45.47046 -23.82316,-45.47161 -23.82308,-45.47253 -23.82444,-45.47269 -23.82501,-45.47349 -23.82561,-45.47378 -23.82424,-45.47492 -23.8241,-45.47806 -23.82823,-45.48056 -23.82926,-45.48262 -23.82972,-45.4844 -23.82933,-45.48567 -23.83025,-45.48823 -23.82966,-45.49007 -23.83007,-45.49186 -23.83481,-45.49195 -23.83573,-45.49139 -23.8361,-45.49128 -23.83744,-45.49205 -23.83717,-45.4933 -23.83815,-45.49399 -23.83745,-45.49472 -23.83744,-45.49778 -23.83905,-45.49928 -23.83858,-45.50239 -23.84112,-45.50246 -23.84257,-45.50377 -23.84154,-45.50751 -23.8411,-45.50859 -23.84055,-45.50956 -23.84063,-45.50978 -23.84021,-45.51237 -23.84185,-45.51457 -23.84208,-45.50949 -23.83873,-45.50929 -23.83923,-45.50699 -23.84012,-45.50394 -23.8401,-45.49955 -23.83747,-45.49681 -23.83737,-45.49547 -23.83653,-45.4934 -23.83613,-45.49309 -23.83535,-45.49368 -23.83407,-45.49292 -23.83341,-45.49209 -23.83154,-45.49104 -23.82758,-45.48837 -23.82773,-45.48735 -23.82731,-45.48654 -23.82764,-45.48389 -23.82759,-45.48114 -23.8283,-45.4797 -23.82777,-45.47752 -23.82597,-45.4768 -23.82494,-45.4769 -23.82429,-45.47588 -23.82302,-45.47439 -23.82237,-45.47452 -23.82058,-45.47393 -23.82049,-45.47367 -23.81992,-45.47304 -23.81984,-45.47237 -23.81914,-45.47144 -23.81891,-45.4711 -23.81835,-45.46951 -23.81815,-45.46927 -23.81733,-45.47035 -23.8158,-45.4691 -23.81417)),((-45.47003 -23.82392,-45.4702 -23.82381,-45.47008 -23.82356,-45.46992 -23.8235,-45.47003 -23.82392)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'guaeca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Industrial', 'industrial', 'sp-sao-sebastiao-industrial', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.40735 -23.80856,-45.40951 -23.80773,-45.41121 -23.80846,-45.41272 -23.80787,-45.41153 -23.80585,-45.41521 -23.80363,-45.41492 -23.80319,-45.41648 -23.80324,-45.41879 -23.80234,-45.42211 -23.80392,-45.4246 -23.80302,-45.42486 -23.80254,-45.42322 -23.80109,-45.42217 -23.80126,-45.42141 -23.80052,-45.42042 -23.80022,-45.41938 -23.7989,-45.41774 -23.79905,-45.41701 -23.79875,-45.41686 -23.79815,-45.41587 -23.79763,-45.41387 -23.79524,-45.40895 -23.79176,-45.40044 -23.79503,-45.40147 -23.7978,-45.40216 -23.79998,-45.40856 -23.79681,-45.40943 -23.79901,-45.40599 -23.80064,-45.40757 -23.80317,-45.4049 -23.80462,-45.40451 -23.80418,-45.40361 -23.80437,-45.39938 -23.80852,-45.39737 -23.80928,-45.39905 -23.81035,-45.39834 -23.81085,-45.39751 -23.81083,-45.39695 -23.81035,-45.39658 -23.81071,-45.39769 -23.81166,-45.3988 -23.81117,-45.39937 -23.81271,-45.40055 -23.814,-45.40596 -23.80966,-45.40649 -23.80958,-45.40735 -23.80856)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'industrial'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Itatinga', 'itatinga', 'sp-sao-sebastiao-itatinga', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.41784 -23.81754,-45.42232 -23.81651,-45.42365 -23.81517,-45.42412 -23.81407,-45.42385 -23.81276,-45.42296 -23.81146,-45.4202 -23.80921,-45.41801 -23.81008,-45.41397 -23.81203,-45.41241 -23.81161,-45.4119 -23.81376,-45.41346 -23.81505,-45.41531 -23.81807,-45.41784 -23.81754)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'itatinga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Jaraguá', 'jaragua', 'sp-sao-sebastiao-jaragua', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.43876 -23.72326,-45.43116 -23.72049,-45.43002 -23.72315,-45.43122 -23.72395,-45.4327 -23.72397,-45.43436 -23.7222,-45.43439 -23.72541,-45.43403 -23.72542,-45.43402 -23.72585,-45.43282 -23.72579,-45.43151 -23.72655,-45.42879 -23.72676,-45.42773 -23.72781,-45.42871 -23.72885,-45.42682 -23.73215,-45.42568 -23.73773,-45.42677 -23.73717,-45.42734 -23.73493,-45.42904 -23.73102,-45.42977 -23.73087,-45.43024 -23.73132,-45.4299 -23.73257,-45.4301 -23.73501,-45.43098 -23.73485,-45.4328 -23.73581,-45.43419 -23.73721,-45.43566 -23.73356,-45.43521 -23.73233,-45.43628 -23.73262,-45.43768 -23.73217,-45.43872 -23.73021,-45.44126 -23.7316,-45.44126 -23.73344,-45.44402 -23.7325,-45.44606 -23.7353,-45.44681 -23.7349,-45.44779 -23.73299,-45.44916 -23.73322,-45.44931 -23.73352,-45.44816 -23.73522,-45.44814 -23.7359,-45.44967 -23.73612,-45.4506 -23.7376,-45.45218 -23.73639,-45.45169 -23.73844,-45.45271 -23.7386,-45.45334 -23.73932,-45.45465 -23.73789,-45.45588 -23.73785,-45.45622 -23.73865,-45.45602 -23.74064,-45.45686 -23.74078,-45.4567 -23.74185,-45.45753 -23.7428,-45.45855 -23.74113,-45.45809 -23.73931,-45.45847 -23.73848,-45.45844 -23.7363,-45.45897 -23.73527,-45.4589 -23.73352,-45.45727 -23.73277,-45.45761 -23.7314,-45.45619 -23.73014,-45.45588 -23.72869,-45.45373 -23.72712,-45.45312 -23.7259,-45.45231 -23.72527,-45.44551 -23.72473,-45.44359 -23.7237,-45.44247 -23.72261,-45.43913 -23.7214,-45.43876 -23.72326)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'jaragua'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Juqueí', 'juquei', 'sp-sao-sebastiao-juquei', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.75344 -23.76969,-45.75384 -23.7696,-45.75358 -23.76942,-45.75344 -23.76969)),((-45.74682 -23.77195,-45.74725 -23.77188,-45.74654 -23.77144,-45.74682 -23.77195)),((-45.72653 -23.76996,-45.73252 -23.76869,-45.74306 -23.76755,-45.75033 -23.7675,-45.75358 -23.76792,-45.75479 -23.76839,-45.75482 -23.76949,-45.75658 -23.77064,-45.75721 -23.77051,-45.75666 -23.77018,-45.75847 -23.76955,-45.75866 -23.76869,-45.75907 -23.76894,-45.75643 -23.76534,-45.75362 -23.76351,-45.75182 -23.76385,-45.75098 -23.76251,-45.74998 -23.76193,-45.74849 -23.76169,-45.74734 -23.76233,-45.74576 -23.76413,-45.74198 -23.76386,-45.74153 -23.76325,-45.74203 -23.76188,-45.74082 -23.76022,-45.74076 -23.75929,-45.73984 -23.75921,-45.73934 -23.7603,-45.73822 -23.76054,-45.73695 -23.76044,-45.73433 -23.75942,-45.73377 -23.75865,-45.73418 -23.75737,-45.73277 -23.75576,-45.73232 -23.75609,-45.73153 -23.75862,-45.73017 -23.75895,-45.72813 -23.75833,-45.72788 -23.75771,-45.7286 -23.75615,-45.72766 -23.75507,-45.72729 -23.7537,-45.72787 -23.75231,-45.7278 -23.7504,-45.7283 -23.74846,-45.72917 -23.74709,-45.72951 -23.74532,-45.72736 -23.74524,-45.72734 -23.7456,-45.72833 -23.74615,-45.72812 -23.74711,-45.72782 -23.74704,-45.72633 -23.74918,-45.72468 -23.74962,-45.72392 -23.75046,-45.72347 -23.75029,-45.72278 -23.74903,-45.72093 -23.74806,-45.72127 -23.74938,-45.72252 -23.74939,-45.72302 -23.75051,-45.7228 -23.75091,-45.72413 -23.75145,-45.72429 -23.75213,-45.72391 -23.7528,-45.7242 -23.75375,-45.72395 -23.75457,-45.72318 -23.75489,-45.72276 -23.75558,-45.7212 -23.75504,-45.72317 -23.75704,-45.72308 -23.75751,-45.72266 -23.75726,-45.72176 -23.75795,-45.72108 -23.75609,-45.71618 -23.75681,-45.71613 -23.75726,-45.71727 -23.7586,-45.71734 -23.75911,-45.71688 -23.75937,-45.71548 -23.75824,-45.71484 -23.75671,-45.71168 -23.75499,-45.7107 -23.75552,-45.70788 -23.75519,-45.70826 -23.75796,-45.70625 -23.76028,-45.70551 -23.76046,-45.70326 -23.75929,-45.70245 -23.75935,-45.70305 -23.7603,-45.70627 -23.76257,-45.70791 -23.76268,-45.71511 -23.76634,-45.71713 -23.76846,-45.71993 -23.7699,-45.7201 -23.77056,-45.71956 -23.77071,-45.71813 -23.76973,-45.71388 -23.76904,-45.71327 -23.76847,-45.70637 -23.76876,-45.70449 -23.76975,-45.70483 -23.77329,-45.70532 -23.77317,-45.70586 -23.7714,-45.71047 -23.77071,-45.71265 -23.77185,-45.7137 -23.77173,-45.71479 -23.77238,-45.71518 -23.77307,-45.71645 -23.77309,-45.71697 -23.77437,-45.71768 -23.77463,-45.71849 -23.774,-45.71852 -23.77336,-45.72017 -23.7729,-45.72165 -23.77181,-45.72173 -23.77137,-45.72653 -23.76996)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'juquei'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Jureia', 'jureia', 'sp-sao-sebastiao-jureia', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.78539 -23.75185,-45.78543 -23.76562,-45.78727 -23.76531,-45.79078 -23.76609,-45.7912 -23.76769,-45.7924 -23.76921,-45.79415 -23.76915,-45.7953 -23.76969,-45.79531 -23.7504,-45.7938 -23.75024,-45.79003 -23.75073,-45.78539 -23.75185)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'jureia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Maresias', 'maresias', 'sp-sao-sebastiao-maresias', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.56726 -23.79206,-45.58646 -23.79251,-45.58756 -23.79267,-45.588 -23.79387,-45.58986 -23.79182,-45.58921 -23.78956,-45.59048 -23.78838,-45.59137 -23.78508,-45.59202 -23.78433,-45.58732 -23.78279,-45.58649 -23.78339,-45.58573 -23.78533,-45.58474 -23.78568,-45.58067 -23.78429,-45.57885 -23.7841,-45.57835 -23.78349,-45.57924 -23.78198,-45.57921 -23.78131,-45.57701 -23.78173,-45.57464 -23.78063,-45.57249 -23.78101,-45.57143 -23.78008,-45.56927 -23.78004,-45.56888 -23.77968,-45.56945 -23.77895,-45.56923 -23.77835,-45.56781 -23.77855,-45.56719 -23.7782,-45.56777 -23.77691,-45.56745 -23.77581,-45.56648 -23.77588,-45.56254 -23.77361,-45.56005 -23.77322,-45.55818 -23.77153,-45.55666 -23.77081,-45.55368 -23.7699,-45.5527 -23.7703,-45.55138 -23.76984,-45.54765 -23.76821,-45.5481 -23.77049,-45.5472 -23.77137,-45.54872 -23.77308,-45.54877 -23.77384,-45.54967 -23.77445,-45.54997 -23.776,-45.5513 -23.77658,-45.55352 -23.77878,-45.5547 -23.78263,-45.55456 -23.78323,-45.55351 -23.78383,-45.55507 -23.78396,-45.55536 -23.78565,-45.55492 -23.78663,-45.55374 -23.78702,-45.54983 -23.78576,-45.54827 -23.78602,-45.54727 -23.78737,-45.55025 -23.79046,-45.55033 -23.79158,-45.54953 -23.79351,-45.55139 -23.79631,-45.55317 -23.79696,-45.55438 -23.79694,-45.55516 -23.79609,-45.55515 -23.79501,-45.55811 -23.79327,-45.56237 -23.79209,-45.56726 -23.79206)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'maresias'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Morro do Abrigo', 'morro-do-abrigo', 'sp-sao-sebastiao-morro-do-abrigo', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.4165 -23.76072,-45.41548 -23.76216,-45.41445 -23.76272,-45.41272 -23.76163,-45.41236 -23.76197,-45.42069 -23.76674,-45.42041 -23.76742,-45.42239 -23.76827,-45.42322 -23.76774,-45.4233 -23.76647,-45.42429 -23.76524,-45.42535 -23.76408,-45.42448 -23.76313,-45.42404 -23.76197,-45.42254 -23.76056,-45.42292 -23.75956,-45.41865 -23.75853,-45.41836 -23.75911,-45.41629 -23.75977,-45.4165 -23.76072)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'morro-do-abrigo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Olaria (São Francisco da Praia)', 'olaria-sao-francisco-da-praia', 'sp-sao-sebastiao-olaria-sao-francisco-da-praia', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.41574 -23.77196,-45.41652 -23.77151,-45.41475 -23.76973,-45.41421 -23.76824,-45.40764 -23.76426,-45.40664 -23.76379,-45.40502 -23.76582,-45.40256 -23.7681,-45.40816 -23.77085,-45.41056 -23.77306,-45.41359 -23.77298,-45.41574 -23.77196)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'olaria-sao-francisco-da-praia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Olaria (São Sebastião)', 'olaria-sao-sebastiao', 'sp-sao-sebastiao-olaria-sao-sebastiao', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.41579 -23.80754,-45.416 -23.80795,-45.41707 -23.80811,-45.41927 -23.8071,-45.41813 -23.80542,-45.41578 -23.80385,-45.41521 -23.80363,-45.41153 -23.80585,-45.41272 -23.80787,-45.41355 -23.80753,-45.41409 -23.80869,-45.4153 -23.80822,-45.41513 -23.80784,-45.41579 -23.80754)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'olaria-sao-sebastiao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Paúba', 'pauba', 'sp-sao-sebastiao-pauba', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.54536 -23.803,-45.54646 -23.8045,-45.54737 -23.80509,-45.54791 -23.80468,-45.54886 -23.80492,-45.5501 -23.80357,-45.55206 -23.80487,-45.55317 -23.80193,-45.55396 -23.80095,-45.55453 -23.80089,-45.55342 -23.79918,-45.55162 -23.79926,-45.54903 -23.79716,-45.54433 -23.79644,-45.54244 -23.79475,-45.5413 -23.79436,-45.53692 -23.79547,-45.53484 -23.79668,-45.53791 -23.79844,-45.54323 -23.80024,-45.54536 -23.803)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'pauba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Pitangueiras', 'pitangueiras', 'sp-sao-sebastiao-pitangueiras', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.41587 -23.81888,-45.41501 -23.82026,-45.4113 -23.8224,-45.41194 -23.82476,-45.41253 -23.82458,-45.41363 -23.82497,-45.41382 -23.82355,-45.41669 -23.82315,-45.41743 -23.82394,-45.41928 -23.824,-45.41961 -23.82459,-45.42133 -23.82516,-45.4218 -23.82582,-45.42198 -23.82727,-45.42115 -23.8282,-45.42202 -23.82851,-45.42254 -23.82801,-45.42311 -23.82813,-45.42336 -23.82856,-45.42301 -23.82925,-45.42583 -23.82633,-45.42614 -23.82486,-45.42564 -23.8252,-45.42524 -23.82491,-45.42521 -23.82287,-45.42477 -23.82235,-45.42463 -23.8212,-45.42494 -23.82024,-45.42423 -23.82006,-45.4235 -23.81906,-45.42245 -23.81872,-45.42081 -23.819,-45.41803 -23.81853,-45.41587 -23.81888)),((-45.41287 -23.82795,-45.41278 -23.82828,-45.41338 -23.82833,-45.41287 -23.82795)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'pitangueiras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Pontal da Cruz', 'pontal-da-cruz', 'sp-sao-sebastiao-pontal-da-cruz', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.39775 -23.7825,-45.39895 -23.78264,-45.40042 -23.78375,-45.40107 -23.78344,-45.40268 -23.78481,-45.40691 -23.78612,-45.40669 -23.78528,-45.40727 -23.7851,-45.41156 -23.78664,-45.41152 -23.78547,-45.40994 -23.78327,-45.40856 -23.78185,-45.40783 -23.7817,-45.40685 -23.78082,-45.40893 -23.7805,-45.40995 -23.78096,-45.41097 -23.78055,-45.4119 -23.781,-45.41176 -23.78014,-45.40912 -23.77775,-45.40692 -23.77666,-45.40503 -23.77653,-45.40511 -23.77582,-45.40195 -23.77546,-45.40203 -23.77435,-45.40072 -23.77415,-45.40103 -23.77557,-45.40077 -23.77662,-45.39687 -23.78057,-45.39756 -23.78267,-45.39895 -23.7839,-45.39775 -23.7825)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'pontal-da-cruz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Porto Grande', 'porto-grande', 'sp-sao-sebastiao-porto-grande', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.40492 -23.78923,-45.40426 -23.78866,-45.40428 -23.78807,-45.40347 -23.78787,-45.40081 -23.78836,-45.39881 -23.78937,-45.39858 -23.78895,-45.39813 -23.78918,-45.39795 -23.78815,-45.39727 -23.78791,-45.3986 -23.79303,-45.39945 -23.79495,-45.39949 -23.79692,-45.39889 -23.7985,-45.39943 -23.79848,-45.40143 -23.79773,-45.40044 -23.79503,-45.40895 -23.79176,-45.40651 -23.78963,-45.40492 -23.78923)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'porto-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Praia Deserta', 'praia-deserta', 'sp-sao-sebastiao-praia-deserta', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.40081 -23.78836,-45.40464 -23.78794,-45.40621 -23.78891,-45.40732 -23.78881,-45.40587 -23.78714,-45.40605 -23.78647,-45.40691 -23.78612,-45.40268 -23.78481,-45.40107 -23.78344,-45.40042 -23.78375,-45.39916 -23.78282,-45.39775 -23.7825,-45.39893 -23.78386,-45.39892 -23.78443,-45.39823 -23.7866,-45.39727 -23.78791,-45.39795 -23.78815,-45.39813 -23.78918,-45.39858 -23.78895,-45.39881 -23.78937,-45.40081 -23.78836)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'praia-deserta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Reserve Du Moulin', 'reserve-du-moulin', 'sp-sao-sebastiao-reserve-du-moulin', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.40718 -23.77528,-45.40203 -23.77435,-45.40195 -23.77546,-45.40511 -23.77582,-45.40503 -23.77653,-45.40692 -23.77666,-45.40912 -23.77775,-45.41411 -23.77908,-45.41862 -23.7815,-45.41541 -23.77836,-45.41601 -23.77788,-45.41857 -23.77761,-45.41744 -23.77623,-45.41629 -23.77637,-45.41377 -23.77574,-45.4137 -23.7748,-45.41264 -23.77527,-45.41121 -23.7752,-45.41147 -23.77413,-45.41098 -23.77377,-45.40895 -23.77362,-45.40718 -23.77528)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'reserve-du-moulin'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Santiago', 'santiago', 'sp-sao-sebastiao-santiago', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.54002 -23.81208,-45.54449 -23.80907,-45.54508 -23.80915,-45.5453 -23.80797,-45.54427 -23.80678,-45.54384 -23.80513,-45.54044 -23.80613,-45.53918 -23.8061,-45.53827 -23.80757,-45.53808 -23.80878,-45.5389 -23.81053,-45.53803 -23.81146,-45.54002 -23.81208)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'santiago'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'São Francisco', 'sao-francisco', 'sp-sao-sebastiao-sao-francisco', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.4165 -23.76072,-45.41629 -23.75977,-45.41836 -23.75911,-45.41837 -23.75859,-45.42163 -23.7594,-45.42219 -23.75721,-45.42018 -23.75712,-45.41995 -23.7564,-45.4187 -23.75595,-45.41836 -23.75525,-45.41792 -23.75514,-45.41698 -23.75317,-45.41607 -23.75275,-45.41598 -23.7516,-45.41536 -23.75093,-45.41577 -23.75027,-45.41459 -23.75,-45.41391 -23.74932,-45.41323 -23.74579,-45.41233 -23.74577,-45.41223 -23.74521,-45.4111 -23.74496,-45.40529 -23.73935,-45.40376 -23.73927,-45.40371 -23.73687,-45.40417 -23.73633,-45.40386 -23.73603,-45.401 -23.73787,-45.40147 -23.73844,-45.40139 -23.73964,-45.4022 -23.74078,-45.40454 -23.74159,-45.40519 -23.74289,-45.4067 -23.74404,-45.40732 -23.74457,-45.40803 -23.74655,-45.40863 -23.74701,-45.40893 -23.74837,-45.40979 -23.7484,-45.41142 -23.74956,-45.41144 -23.75205,-45.41248 -23.75367,-45.41009 -23.75856,-45.40652 -23.7635,-45.40664 -23.76379,-45.41404 -23.76813,-45.41414 -23.76748,-45.41513 -23.7666,-45.41882 -23.7677,-45.42041 -23.76742,-45.42069 -23.76674,-45.41236 -23.76197,-45.41272 -23.76163,-45.41445 -23.76272,-45.41548 -23.76216,-45.4165 -23.76072)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'sao-francisco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Topolândia', 'topolandia', 'sp-sao-sebastiao-topolandia', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.41241 -23.81161,-45.41397 -23.81203,-45.41492 -23.81167,-45.41479 -23.81139,-45.4202 -23.80921,-45.41963 -23.80767,-45.41927 -23.8071,-45.41707 -23.80811,-45.416 -23.80795,-45.41579 -23.80754,-45.41513 -23.80784,-45.4153 -23.80822,-45.41409 -23.80869,-45.41355 -23.80753,-45.41121 -23.80846,-45.40951 -23.80773,-45.40663 -23.80911,-45.40675 -23.81057,-45.40839 -23.81197,-45.40846 -23.81257,-45.40788 -23.81293,-45.40858 -23.8129,-45.40883 -23.8136,-45.40948 -23.8136,-45.40917 -23.81279,-45.41037 -23.81222,-45.4119 -23.81376,-45.41241 -23.81161)),((-45.40613 -23.81376,-45.40572 -23.8139,-45.40585 -23.81424,-45.40613 -23.81376)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'topolandia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Toque-Toque Grande', 'toque-toque-grande', 'sp-sao-sebastiao-toque-toque-grande', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.50949 -23.83873,-45.51457 -23.84208,-45.51469 -23.8409,-45.51433 -23.84013,-45.51321 -23.83957,-45.51314 -23.83868,-45.5111 -23.83653,-45.5112 -23.83406,-45.51177 -23.83252,-45.51322 -23.83152,-45.51858 -23.83275,-45.51972 -23.83122,-45.52077 -23.83137,-45.52092 -23.83196,-45.52113 -23.83225,-45.52082 -23.83247,-45.52123 -23.8329,-45.52219 -23.83294,-45.52144 -23.83154,-45.52059 -23.83093,-45.51612 -23.82995,-45.51518 -23.83034,-45.51261 -23.82919,-45.50861 -23.82904,-45.50764 -23.82861,-45.50517 -23.83057,-45.49804 -23.83264,-45.50005 -23.83592,-45.50348 -23.83901,-45.50637 -23.83949,-45.50824 -23.83828,-45.50949 -23.83873)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'toque-toque-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Toque-Toque Pequeno', 'toque-toque-pequeno', 'sp-sao-sebastiao-toque-toque-pequeno', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.54182 -23.82731,-45.54123 -23.8284,-45.54202 -23.82832,-45.54268 -23.82887,-45.54254 -23.82774,-45.54182 -23.82731)),((-45.53448 -23.81857,-45.53729 -23.8147,-45.53646 -23.81427,-45.53371 -23.81432,-45.53456 -23.81329,-45.53285 -23.81276,-45.5295 -23.81253,-45.529 -23.8115,-45.52742 -23.81191,-45.52696 -23.8131,-45.52416 -23.81523,-45.52725 -23.81777,-45.52732 -23.81823,-45.5264 -23.81883,-45.52625 -23.81938,-45.52803 -23.82063,-45.52838 -23.82171,-45.5289 -23.82333,-45.53062 -23.82476,-45.5331 -23.82575,-45.53451 -23.82815,-45.53849 -23.82932,-45.53846 -23.82891,-45.5397 -23.82883,-45.53877 -23.82771,-45.5369 -23.82732,-45.53638 -23.82684,-45.53602 -23.82507,-45.5348 -23.82463,-45.53339 -23.82336,-45.53379 -23.8201,-45.53448 -23.81857)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'toque-toque-pequeno'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Varadouro', 'varadouro', 'sp-sao-sebastiao-varadouro', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.41173 -23.82207,-45.41561 -23.81963,-45.41426 -23.81948,-45.41372 -23.81808,-45.41423 -23.8171,-45.41356 -23.81629,-45.41384 -23.81557,-45.41037 -23.81222,-45.40917 -23.81279,-45.40948 -23.8136,-45.40883 -23.8136,-45.40845 -23.8144,-45.40873 -23.81561,-45.40645 -23.81745,-45.40496 -23.81936,-45.40492 -23.81998,-45.40524 -23.81991,-45.40625 -23.82102,-45.40774 -23.82103,-45.40952 -23.82173,-45.41048 -23.82144,-45.4113 -23.8224,-45.41173 -23.82207)),((-45.40723 -23.81481,-45.40649 -23.81533,-45.40753 -23.81487,-45.40723 -23.81481)),((-45.40621 -23.81633,-45.40636 -23.8164,-45.40643 -23.81634,-45.40641 -23.81624,-45.40621 -23.81633)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'varadouro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Sebastião', 'sao-sebastiao', 'Vila Amélia', 'vila-amelia', 'sp-sao-sebastiao-vila-amelia', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-sebastiao', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.40627 -23.80111,-45.40599 -23.80064,-45.40943 -23.79901,-45.40856 -23.79681,-45.40216 -23.79998,-45.40292 -23.80211,-45.40361 -23.80437,-45.40451 -23.80418,-45.4049 -23.80462,-45.40757 -23.80317,-45.40627 -23.80111)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-sebastiao' AND n.slug = 'vila-amelia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: São Vicente (3551009) — 29 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'sao-vicente', 'São Vicente', '/maps/sp-sao-vicente.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Beira Mar', 'beira-mar', 'sp-sao-vicente-beira-mar', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.40632 -23.96087,-46.41018 -23.96076,-46.4146 -23.96131,-46.40732 -23.956,-46.40706 -23.95539,-46.39687 -23.96036,-46.39649 -23.96089,-46.39607 -23.96077,-46.39346 -23.96202,-46.40632 -23.96087)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'beira-mar'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Boa Vista', 'boa-vista', 'sp-sao-vicente-boa-vista', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37318 -23.97319,-46.374 -23.97182,-46.37391 -23.97128,-46.37523 -23.97053,-46.37508 -23.96994,-46.37636 -23.96941,-46.37748 -23.96941,-46.37586 -23.96683,-46.37571 -23.96654,-46.3691 -23.96896,-46.37229 -23.97415,-46.37318 -23.97319)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'boa-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Catiapoã', 'catiapoa', 'sp-sao-vicente-catiapoa', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.38641 -23.96275,-46.39215 -23.96213,-46.39492 -23.95835,-46.3915 -23.95125,-46.38974 -23.95025,-46.3859 -23.94991,-46.38398 -23.95104,-46.38334 -23.96074,-46.38273 -23.96158,-46.38251 -23.96039,-46.38052 -23.96288,-46.3824 -23.96398,-46.38641 -23.96275)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'catiapoa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Centro', 'centro', 'sp-sao-vicente-centro', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.38537 -23.96863,-46.38625 -23.96997,-46.38715 -23.96933,-46.38762 -23.97008,-46.38855 -23.9703,-46.39016 -23.96973,-46.39017 -23.97054,-46.3907 -23.97052,-46.39069 -23.97149,-46.3916 -23.97153,-46.39163 -23.96301,-46.39346 -23.96202,-46.38553 -23.96291,-46.38015 -23.96493,-46.38263 -23.96884,-46.38372 -23.9683,-46.38421 -23.96907,-46.38537 -23.96863)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Cidade Náutica', 'cidade-nautica', 'sp-sao-vicente-cidade-nautica', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4118 -23.93997,-46.40759 -23.9394,-46.40715 -23.93897,-46.40567 -23.93901,-46.40447 -23.94004,-46.40425 -23.94134,-46.40635 -23.94261,-46.40669 -23.94356,-46.40598 -23.94413,-46.4042 -23.94456,-46.40519 -23.94633,-46.40728 -23.94809,-46.40626 -23.95555,-46.40712 -23.9554,-46.40732 -23.956,-46.41364 -23.96034,-46.41458 -23.96112,-46.41509 -23.95894,-46.41773 -23.9532,-46.41914 -23.9482,-46.41992 -23.94768,-46.42199 -23.94497,-46.42386 -23.94373,-46.4252 -23.93989,-46.42409 -23.93639,-46.42378 -23.93627,-46.4232 -23.93693,-46.422 -23.93609,-46.42001 -23.93596,-46.41723 -23.93703,-46.41619 -23.93826,-46.4134 -23.93993,-46.4118 -23.93997)),((-46.40943 -23.93623,-46.40897 -23.93485,-46.40833 -23.93491,-46.40739 -23.93537,-46.40735 -23.93573,-46.40943 -23.93623)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'cidade-nautica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Esplanada dos Barreiros', 'esplanada-dos-barreiros', 'sp-sao-vicente-esplanada-dos-barreiros', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.40292 -23.96786,-46.41319 -23.96121,-46.40902 -23.96073,-46.40457 -23.96105,-46.39737 -23.96178,-46.39842 -23.96285,-46.40026 -23.96943,-46.40292 -23.96786)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'esplanada-dos-barreiros'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Gonzaguinha', 'gonzaguinha', 'sp-sao-vicente-gonzaguinha', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37665 -23.96808,-46.37748 -23.96941,-46.38172 -23.97072,-46.3838 -23.97184,-46.38582 -23.97437,-46.38878 -23.97484,-46.39018 -23.97411,-46.39107 -23.97298,-46.3916 -23.97153,-46.39069 -23.97149,-46.3907 -23.97052,-46.39017 -23.97054,-46.39016 -23.96973,-46.38855 -23.9703,-46.38762 -23.97008,-46.38715 -23.96933,-46.38625 -23.96997,-46.38537 -23.96863,-46.38421 -23.96907,-46.38372 -23.9683,-46.38263 -23.96884,-46.38015 -23.96493,-46.37571 -23.96654,-46.37665 -23.96808)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'gonzaguinha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Humaitá', 'humaita', 'sp-sao-vicente-humaita', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.44995 -23.952,-46.45101 -23.95489,-46.46557 -23.95016,-46.46738 -23.9549,-46.47483 -23.95255,-46.47435 -23.95116,-46.47244 -23.94864,-46.47196 -23.94691,-46.47269 -23.9451,-46.47612 -23.94118,-46.47611 -23.94022,-46.47384 -23.9389,-46.47083 -23.93966,-46.46895 -23.93937,-46.46718 -23.93816,-46.46493 -23.93521,-46.45631 -23.93215,-46.45518 -23.93223,-46.454 -23.93148,-46.45415 -23.93292,-46.45277 -23.93639,-46.45079 -23.93933,-46.44814 -23.94112,-46.44522 -23.94146,-46.44235 -23.93926,-46.43941 -23.93782,-46.43392 -23.93793,-46.43239 -23.93897,-46.43044 -23.94122,-46.43071 -23.94371,-46.42951 -23.94783,-46.43281 -23.9487,-46.4332 -23.94968,-46.42883 -23.95024,-46.42777 -23.95127,-46.42712 -23.95299,-46.42794 -23.95407,-46.43017 -23.95423,-46.43521 -23.95204,-46.43695 -23.95236,-46.43823 -23.95338,-46.43982 -23.95706,-46.4409 -23.95739,-46.44175 -23.95692,-46.44163 -23.95542,-46.44227 -23.95456,-46.44677 -23.9516,-46.44801 -23.95134,-46.4486 -23.95144,-46.44889 -23.9522,-46.44995 -23.952)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'humaita'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Itararé', 'itarare', 'sp-sao-vicente-itarare', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37168 -23.9753,-46.37229 -23.97415,-46.36917 -23.96911,-46.36955 -23.96877,-46.36911 -23.96804,-46.36832 -23.9678,-46.36801 -23.96695,-46.36832 -23.96637,-46.36949 -23.96651,-46.36903 -23.96531,-46.36841 -23.96497,-46.36845 -23.9644,-46.36915 -23.96364,-46.36769 -23.96326,-46.36785 -23.96254,-46.36707 -23.96225,-46.36514 -23.96296,-46.36566 -23.96177,-46.36487 -23.9613,-46.36408 -23.96185,-46.36296 -23.96114,-46.36217 -23.9601,-46.3624 -23.95949,-46.36025 -23.95803,-46.3567 -23.96729,-46.35629 -23.96718,-46.35616 -23.96813,-46.35586 -23.96813,-46.35611 -23.96882,-46.35513 -23.97107,-46.35774 -23.97095,-46.36339 -23.97201,-46.36596 -23.97286,-46.36869 -23.97486,-46.36979 -23.97682,-46.36983 -23.9776,-46.36881 -23.97766,-46.36773 -23.97868,-46.36726 -23.98113,-46.368 -23.98178,-46.36911 -23.98183,-46.37049 -23.98062,-46.37126 -23.98093,-46.37241 -23.98033,-46.37275 -23.97871,-46.3722 -23.97826,-46.37168 -23.97652,-46.37269 -23.97605,-46.37194 -23.9758,-46.37168 -23.9753)),((-46.36778 -23.98251,-46.36836 -23.98225,-46.3678 -23.98203,-46.36778 -23.98251)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'itarare'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Japuí', 'japui', 'sp-sao-vicente-japui', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39482 -23.99437,-46.3964 -23.99359,-46.39777 -23.98917,-46.39882 -23.98791,-46.39882 -23.98698,-46.40076 -23.98462,-46.39994 -23.98505,-46.40036 -23.98453,-46.40012 -23.9842,-46.39501 -23.98274,-46.39258 -23.98157,-46.39091 -23.98,-46.389 -23.97624,-46.38606 -23.97776,-46.38402 -23.97838,-46.38204 -23.97717,-46.38111 -23.97718,-46.38057 -23.9777,-46.38076 -23.97839,-46.38043 -23.9792,-46.37911 -23.97934,-46.3785 -23.97987,-46.37935 -23.98254,-46.37846 -23.98461,-46.37458 -23.9854,-46.37451 -23.98673,-46.37522 -23.98887,-46.37565 -23.98912,-46.37629 -23.9907,-46.37827 -23.99235,-46.37848 -23.99322,-46.378 -23.99378,-46.38132 -23.99422,-46.38416 -23.99557,-46.38691 -23.99515,-46.3899 -23.9967,-46.39209 -23.99863,-46.39284 -23.99534,-46.39482 -23.99437)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'japui'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Jardim Guassu', 'jardim-guassu', 'sp-sao-vicente-jardim-guassu', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37423 -23.95292,-46.37483 -23.95466,-46.3839 -23.9521,-46.38396 -23.95032,-46.38315 -23.94953,-46.3827 -23.94966,-46.37344 -23.95128,-46.37423 -23.95292)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'jardim-guassu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Jardim Independência', 'jardim-independencia', 'sp-sao-vicente-jardim-independencia', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37101 -23.96469,-46.37493 -23.96337,-46.37638 -23.96127,-46.37157 -23.96036,-46.37142 -23.96113,-46.36938 -23.96231,-46.36487 -23.9613,-46.36507 -23.96148,-46.36566 -23.96177,-46.36514 -23.96296,-46.36707 -23.96225,-46.36785 -23.96254,-46.36769 -23.96326,-46.36915 -23.96364,-46.36845 -23.9644,-46.36841 -23.96497,-46.36903 -23.96531,-46.36949 -23.96651,-46.36832 -23.96637,-46.36801 -23.96695,-46.36832 -23.9678,-46.36911 -23.96804,-46.36955 -23.96877,-46.37008 -23.96856,-46.3705 -23.96556,-46.37101 -23.96469)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'jardim-independencia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Jardim Irmã Dolores', 'jardim-irma-dolores', 'sp-sao-vicente-jardim-irma-dolores', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46575 -23.98968,-46.46696 -23.99088,-46.46609 -23.98953,-46.46897 -23.98696,-46.46234 -23.98455,-46.47785 -23.97305,-46.47263 -23.96825,-46.46738 -23.9549,-46.45513 -23.95872,-46.45346 -23.95737,-46.44942 -23.95871,-46.44877 -23.95824,-46.4475 -23.95864,-46.44727 -23.95796,-46.44806 -23.95712,-46.44747 -23.95698,-46.44706 -23.95735,-46.44697 -23.95665,-46.44639 -23.95652,-46.4487 -23.95262,-46.44884 -23.95178,-46.4486 -23.95144,-46.44743 -23.95137,-46.44597 -23.95211,-46.44227 -23.95456,-46.44163 -23.95542,-46.44175 -23.95692,-46.44054 -23.95734,-46.43982 -23.95706,-46.43923 -23.95614,-46.43823 -23.95338,-46.43695 -23.95236,-46.43521 -23.95204,-46.43017 -23.95423,-46.42874 -23.9543,-46.42748 -23.95365,-46.42718 -23.95256,-46.42831 -23.95053,-46.42937 -23.95002,-46.4332 -23.94968,-46.43281 -23.9487,-46.42951 -23.94783,-46.42766 -23.94817,-46.42635 -23.94912,-46.42411 -23.95233,-46.41978 -23.96192,-46.42279 -23.96392,-46.4239 -23.96657,-46.42279 -23.97588,-46.4248 -23.97696,-46.42471 -23.97812,-46.42594 -23.97859,-46.42906 -23.97837,-46.43164 -23.97754,-46.43316 -23.97789,-46.43362 -23.97891,-46.43325 -23.98142,-46.43359 -23.98315,-46.43462 -23.98439,-46.43585 -23.98485,-46.4398 -23.98504,-46.44145 -23.98468,-46.44446 -23.98228,-46.4456 -23.9819,-46.44662 -23.98263,-46.44871 -23.98552,-46.4546 -23.99066,-46.45915 -23.99151,-46.46405 -23.9934,-46.46575 -23.98968)),((-46.42008 -23.9789,-46.41992 -23.9797,-46.42102 -23.97793,-46.42015 -23.97763,-46.42008 -23.9789)),((-46.41984 -23.97751,-46.41847 -23.97768,-46.41785 -23.97825,-46.41778 -23.98014,-46.41818 -23.98082,-46.41883 -23.98074,-46.41938 -23.9801,-46.42008 -23.97809,-46.41984 -23.97751)),((-46.40928 -23.97868,-46.4082 -23.98031,-46.40886 -23.98021,-46.41269 -23.97804,-46.40928 -23.97868)),((-46.41344 -23.98031,-46.41348 -23.97934,-46.41252 -23.97863,-46.40827 -23.98057,-46.4083 -23.98161,-46.41007 -23.98179,-46.4115 -23.98074,-46.41344 -23.98031)),((-46.41341 -23.98074,-46.41285 -23.9808,-46.41287 -23.98108,-46.41341 -23.98074)),((-46.40703 -23.98412,-46.40715 -23.98348,-46.40774 -23.98368,-46.4082 -23.98254,-46.40758 -23.98056,-46.40437 -23.9824,-46.40396 -23.98328,-46.40429 -23.98358,-46.40424 -23.98498,-46.40641 -23.98514,-46.40703 -23.98412)),((-46.40672 -23.98565,-46.40751 -23.98581,-46.40822 -23.98494,-46.40751 -23.98463,-46.40651 -23.98554,-46.40672 -23.98565)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'jardim-irma-dolores'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Jardim Rio Branco', 'jardim-rio-branco', 'sp-sao-vicente-jardim-rio-branco', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.47262 -23.97689,-46.46234 -23.98455,-46.4768 -23.98956,-46.49654 -23.97463,-46.49282 -23.96887,-46.49226 -23.96734,-46.49048 -23.96543,-46.4893 -23.96506,-46.48596 -23.96548,-46.48408 -23.96527,-46.48035 -23.96375,-46.47971 -23.96272,-46.47953 -23.96095,-46.48072 -23.9591,-46.48049 -23.95752,-46.47555 -23.9538,-46.47483 -23.95255,-46.46738 -23.9549,-46.47263 -23.96825,-46.47785 -23.97305,-46.47262 -23.97689)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'jardim-rio-branco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Jóckey Club', 'jockey-club', 'sp-sao-vicente-jockey-club', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.3928 -23.95118,-46.40103 -23.95035,-46.40153 -23.94902,-46.40085 -23.94877,-46.40279 -23.94497,-46.40598 -23.94413,-46.40674 -23.94328,-46.4061 -23.9424,-46.40425 -23.94134,-46.40447 -23.94004,-46.4041 -23.93964,-46.39877 -23.93811,-46.39258 -23.9379,-46.39022 -23.93722,-46.38756 -23.93559,-46.38686 -23.93624,-46.39162 -23.94043,-46.39164 -23.94122,-46.39037 -23.94253,-46.38818 -23.94378,-46.38545 -23.94391,-46.38445 -23.94566,-46.38256 -23.94686,-46.38375 -23.94926,-46.38315 -23.94953,-46.38396 -23.95032,-46.38398 -23.95086,-46.3859 -23.94991,-46.38935 -23.95016,-46.39114 -23.95116,-46.3928 -23.95118)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'jockey-club'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Nova São Vicente', 'nova-sao-vicente', 'sp-sao-vicente-nova-sao-vicente', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48607 -23.99067,-46.49431 -23.98983,-46.49321 -23.98681,-46.4913 -23.98482,-46.48264 -23.99098,-46.48607 -23.99067)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'nova-sao-vicente'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Parque Bitaru', 'parque-bitaru', 'sp-sao-vicente-parque-bitaru', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39441 -23.96204,-46.39346 -23.96202,-46.39163 -23.96301,-46.39141 -23.97263,-46.39296 -23.97257,-46.39664 -23.97673,-46.39593 -23.97752,-46.39713 -23.97786,-46.3994 -23.97749,-46.39958 -23.97667,-46.40125 -23.97553,-46.40143 -23.97257,-46.40049 -23.96965,-46.40076 -23.96929,-46.40026 -23.96943,-46.39842 -23.96285,-46.39737 -23.96178,-46.39441 -23.96204)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'parque-bitaru'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Parque Continental', 'parque-continental', 'sp-sao-vicente-parque-continental', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.44932 -23.95542,-46.44785 -23.95586,-46.44688 -23.95567,-46.44639 -23.95652,-46.44697 -23.95665,-46.44706 -23.95735,-46.44747 -23.95698,-46.44806 -23.95712,-46.44727 -23.95796,-46.4475 -23.95864,-46.44877 -23.95824,-46.44942 -23.95871,-46.45346 -23.95737,-46.45513 -23.95872,-46.46003 -23.95715,-46.46738 -23.9549,-46.46557 -23.95016,-46.44932 -23.95542)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'parque-continental'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Parque das Bandeiras', 'parque-das-bandeiras', 'sp-sao-vicente-parque-das-bandeiras', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4837 -23.9843,-46.4768 -23.98956,-46.4812 -23.99101,-46.48264 -23.99098,-46.4913 -23.98482,-46.49344 -23.98723,-46.49643 -23.99629,-46.49726 -23.99576,-46.50604 -23.99012,-46.50658 -23.98934,-46.50895 -23.98815,-46.50934 -23.98695,-46.50899 -23.98589,-46.5104 -23.98464,-46.50848 -23.98314,-46.50251 -23.98097,-46.50042 -23.97966,-46.49654 -23.97463,-46.4837 -23.9843)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'parque-das-bandeiras'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Parque São Vicente', 'parque-sao-vicente', 'sp-sao-vicente-parque-sao-vicente', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.3945 -23.96155,-46.39607 -23.96077,-46.39649 -23.96089,-46.39687 -23.96036,-46.40061 -23.95847,-46.40004 -23.95408,-46.40047 -23.95402,-46.40021 -23.95286,-46.40103 -23.95035,-46.3915 -23.95125,-46.39494 -23.95849,-46.39215 -23.96213,-46.3945 -23.96155)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'parque-sao-vicente'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Samarita', 'samarita', 'sp-sao-vicente-samarita', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48524 -24.00065,-46.48576 -23.99952,-46.48622 -23.99951,-46.48946 -24.00232,-46.48993 -24.00198,-46.48941 -24.00071,-46.49019 -24.00077,-46.49164 -24.00208,-46.49222 -24.00359,-46.49601 -24.00214,-46.49611 -24.00177,-46.49496 -24.00092,-46.49506 -24.00048,-46.49636 -23.99959,-46.49501 -23.99917,-46.49524 -23.99714,-46.49254 -23.99503,-46.48938 -23.99374,-46.48177 -23.99151,-46.48264 -23.99098,-46.4812 -23.99101,-46.46897 -23.98696,-46.46889 -23.98721,-46.46609 -23.98953,-46.46696 -23.99088,-46.46575 -23.98968,-46.46405 -23.9934,-46.46476 -23.99452,-46.4633 -23.99742,-46.46371 -23.99854,-46.46515 -23.99882,-46.4678 -23.99694,-46.46947 -23.99506,-46.4703 -23.99517,-46.47068 -23.99603,-46.46813 -24.00148,-46.46846 -24.0024,-46.47028 -24.00263,-46.47269 -24.00197,-46.4735 -24.00221,-46.47561 -24.00518,-46.47636 -24.00534,-46.47874 -24.00529,-46.4818 -24.00451,-46.48305 -24.00658,-46.48363 -24.00645,-46.48445 -24.00534,-46.48455 -24.0047,-46.48395 -24.0039,-46.48367 -24.00245,-46.48571 -24.00192,-46.48524 -24.00065)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'samarita'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Vila Ema', 'vila-ema', 'sp-sao-vicente-vila-ema', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48417 -23.99205,-46.49254 -23.99503,-46.49524 -23.99714,-46.49546 -23.99667,-46.49643 -23.99629,-46.49431 -23.98983,-46.48264 -23.99098,-46.48177 -23.99151,-46.48417 -23.99205)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'vila-ema'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Vila Margarida', 'vila-margarida', 'sp-sao-vicente-vila-margarida', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.40906 -23.97495,-46.41005 -23.97436,-46.411 -23.97419,-46.41121 -23.97467,-46.41217 -23.97437,-46.41194 -23.97378,-46.41404 -23.9725,-46.41423 -23.97189,-46.41367 -23.97151,-46.41433 -23.97126,-46.41462 -23.97009,-46.41405 -23.96365,-46.4146 -23.96131,-46.41319 -23.96121,-46.40625 -23.9657,-46.40048 -23.96958,-46.40143 -23.97257,-46.40125 -23.97553,-46.40019 -23.97628,-46.39972 -23.97716,-46.4017 -23.97684,-46.40229 -23.9761,-46.40234 -23.97635,-46.4058 -23.97536,-46.40906 -23.97495)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'vila-margarida'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Vila Melo', 'vila-melo', 'sp-sao-vicente-vila-melo', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37617 -23.95847,-46.37715 -23.96086,-46.38052 -23.96288,-46.38251 -23.96039,-46.38273 -23.96158,-46.38338 -23.96019,-46.3839 -23.9521,-46.37483 -23.95466,-46.37617 -23.95847)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'vila-melo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Vila Nossa Senhora de Fátima', 'vila-nossa-senhora-de-fatima', 'sp-sao-vicente-vila-nossa-senhora-de-fatima', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4039 -23.95677,-46.40626 -23.95555,-46.40728 -23.94809,-46.40519 -23.94633,-46.4042 -23.94456,-46.40279 -23.94497,-46.40128 -23.94784,-46.40083 -23.94882,-46.40153 -23.94902,-46.40021 -23.95286,-46.40047 -23.95402,-46.40004 -23.95408,-46.40061 -23.95847,-46.4039 -23.95677)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'vila-nossa-senhora-de-fatima'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Vila Nova Mariana', 'vila-nova-mariana', 'sp-sao-vicente-vila-nova-mariana', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.44948 -23.95537,-46.45101 -23.95489,-46.45025 -23.95283,-46.44995 -23.952,-46.44889 -23.9522,-46.44688 -23.95567,-46.44785 -23.95586,-46.44948 -23.95537)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'vila-nova-mariana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Vila São Jorge', 'vila-sao-jorge', 'sp-sao-vicente-vila-sao-jorge', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36828 -23.95216,-46.36602 -23.95253,-46.36899 -23.9577,-46.36978 -23.95765,-46.37413 -23.95951,-46.37697 -23.96067,-46.37344 -23.95128,-46.36828 -23.95216)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'vila-sao-jorge'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Vila Valença', 'vila-valenca', 'sp-sao-vicente-vila-valenca', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37671 -23.96617,-46.3824 -23.96398,-46.37697 -23.96067,-46.37547 -23.96278,-46.37467 -23.96349,-46.37088 -23.96479,-46.37008 -23.96856,-46.37671 -23.96617)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'vila-valenca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Vicente', 'sao-vicente', 'Vila Voturuá', 'vila-voturua', 'sp-sao-vicente-vila-voturua', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-vicente', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36899 -23.9577,-46.36602 -23.95253,-46.36239 -23.95263,-46.36025 -23.95803,-46.3624 -23.95949,-46.36217 -23.9601,-46.36264 -23.96079,-46.36408 -23.96185,-46.36469 -23.96133,-46.3655 -23.9613,-46.36938 -23.96231,-46.37142 -23.96113,-46.37153 -23.96037,-46.37312 -23.96049,-46.37307 -23.96081,-46.37375 -23.96057,-46.37641 -23.96135,-46.37697 -23.96067,-46.36978 -23.95765,-46.36899 -23.9577)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-vicente' AND n.slug = 'vila-voturua'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Sumaré (3552403) — 6 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'sumare', 'Sumaré', '/maps/sp-sumare.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Sumaré', 'sumare', 'AR1 - Administração Regional do Centro', 'ar1-administracao-regional-do-centro', 'sp-sumare-ar1-administracao-regional-do-centro', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sumare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.25657 -22.83843,-47.26018 -22.84183,-47.26032 -22.84145,-47.26742 -22.84047,-47.26773 -22.84127,-47.26901 -22.84085,-47.26942 -22.84192,-47.27283 -22.84171,-47.2716 -22.83991,-47.27304 -22.83933,-47.27277 -22.83896,-47.2716 -22.83948,-47.27083 -22.83865,-47.27493 -22.83639,-47.27517 -22.83679,-47.27897 -22.83533,-47.28224 -22.8346,-47.28294 -22.83254,-47.28418 -22.83094,-47.28418 -22.83001,-47.285 -22.82876,-47.2815 -22.82445,-47.28134 -22.82406,-47.28189 -22.8237,-47.28161 -22.82327,-47.28228 -22.82298,-47.28375 -22.82355,-47.28546 -22.82644,-47.2901 -22.82369,-47.28902 -22.82239,-47.29035 -22.8216,-47.2924 -22.82454,-47.2968 -22.8224,-47.29427 -22.81873,-47.29456 -22.81856,-47.29381 -22.81739,-47.2964 -22.81581,-47.29336 -22.81305,-47.29112 -22.80998,-47.29005 -22.80947,-47.28904 -22.80768,-47.28812 -22.80713,-47.28499 -22.80373,-47.28459 -22.8028,-47.2838 -22.80181,-47.28232 -22.80295,-47.2793 -22.80899,-47.27819 -22.80858,-47.27758 -22.80769,-47.27464 -22.80974,-47.27372 -22.81097,-47.26946 -22.81168,-47.26438 -22.81765,-47.26382 -22.81762,-47.26294 -22.81893,-47.2622 -22.8191,-47.26289 -22.81957,-47.26167 -22.82096,-47.25977 -22.82473,-47.25933 -22.82674,-47.2595 -22.82775,-47.25773 -22.8316,-47.25471 -22.83548,-47.25175 -22.83649,-47.25177 -22.83796,-47.25301 -22.84081,-47.25267 -22.84186,-47.25534 -22.84151,-47.25657 -22.83843)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sumare' AND n.slug = 'ar1-administracao-regional-do-centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Sumaré', 'sumare', 'AR2 - Administração Regional de Nova Veneza', 'ar2-administracao-regional-de-nova-veneza', 'sp-sumare-ar2-administracao-regional-de-nova-veneza', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sumare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.23356 -22.82604,-47.23494 -22.82806,-47.23475 -22.82856,-47.23506 -22.82891,-47.23525 -22.84001,-47.23671 -22.84002,-47.23844 -22.84116,-47.24036 -22.84638,-47.2452 -22.84339,-47.25176 -22.84562,-47.25301 -22.84081,-47.25177 -22.83796,-47.25175 -22.83649,-47.25471 -22.83548,-47.25773 -22.8316,-47.2595 -22.82775,-47.25933 -22.82674,-47.25977 -22.82473,-47.26167 -22.82096,-47.26289 -22.81957,-47.2622 -22.81935,-47.26246 -22.81902,-47.25859 -22.81339,-47.25774 -22.81056,-47.25597 -22.80914,-47.25571 -22.80927,-47.25264 -22.80706,-47.24785 -22.80685,-47.2446 -22.80523,-47.2329 -22.79738,-47.23333 -22.7967,-47.23385 -22.79683,-47.23534 -22.79721,-47.23861 -22.79625,-47.23523 -22.79536,-47.23548 -22.79453,-47.23508 -22.79372,-47.23418 -22.79328,-47.23412 -22.79252,-47.23296 -22.7911,-47.23062 -22.78949,-47.22999 -22.78691,-47.2293 -22.78672,-47.22738 -22.78816,-47.22702 -22.79069,-47.22614 -22.79134,-47.22618 -22.79238,-47.22181 -22.80099,-47.21605 -22.80752,-47.21628 -22.80773,-47.21565 -22.80847,-47.21489 -22.80871,-47.21153 -22.81198,-47.20797 -22.81455,-47.19634 -22.82086,-47.19708 -22.82285,-47.20048 -22.82614,-47.20224 -22.82974,-47.2062 -22.83519,-47.20703 -22.84233,-47.20816 -22.84639,-47.21257 -22.84852,-47.21328 -22.84801,-47.21355 -22.84146,-47.21452 -22.83938,-47.2155 -22.83867,-47.21963 -22.83735,-47.22173 -22.83369,-47.22386 -22.83217,-47.22839 -22.82701,-47.22923 -22.82692,-47.23079 -22.8256,-47.23356 -22.82604)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sumare' AND n.slug = 'ar2-administracao-regional-de-nova-veneza'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Sumaré', 'sumare', 'AR3 - Administração Regional do Matão', 'ar3-administracao-regional-do-matao', 'sp-sumare-ar3-administracao-regional-do-matao', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sumare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.17021 -22.83995,-47.1804 -22.82957,-47.18343 -22.82755,-47.19087 -22.82377,-47.19048 -22.82275,-47.19781 -22.8159,-47.19779 -22.81421,-47.19689 -22.81204,-47.19596 -22.81197,-47.19473 -22.81086,-47.19159 -22.80971,-47.18879 -22.80711,-47.18524 -22.80455,-47.18566 -22.80434,-47.18522 -22.80379,-47.18326 -22.80268,-47.18219 -22.80117,-47.18221 -22.80084,-47.18674 -22.7985,-47.1893 -22.79754,-47.1889 -22.79699,-47.18773 -22.79734,-47.18648 -22.79675,-47.18395 -22.79678,-47.18254 -22.79722,-47.18175 -22.79901,-47.18114 -22.80194,-47.17717 -22.8039,-47.17722 -22.80476,-47.17594 -22.80488,-47.17549 -22.80592,-47.17402 -22.80699,-47.17417 -22.80775,-47.17282 -22.80848,-47.17211 -22.80846,-47.17174 -22.80869,-47.16898 -22.80766,-47.16859 -22.80786,-47.1684 -22.80746,-47.16794 -22.80772,-47.16726 -22.80712,-47.16689 -22.80731,-47.1663 -22.80643,-47.16462 -22.80662,-47.16442 -22.80616,-47.16386 -22.80622,-47.16388 -22.80541,-47.1631 -22.80611,-47.16259 -22.80594,-47.16166 -22.8092,-47.16191 -22.8114,-47.16035 -22.81208,-47.16063 -22.81328,-47.16028 -22.81377,-47.16022 -22.81655,-47.15812 -22.81935,-47.15852 -22.82086,-47.15817 -22.82109,-47.15816 -22.82344,-47.154 -22.83031,-47.15341 -22.83232,-47.15406 -22.834,-47.15641 -22.83515,-47.15847 -22.84167,-47.15601 -22.84351,-47.1563 -22.84408,-47.15606 -22.84482,-47.15839 -22.84725,-47.15962 -22.84985,-47.16374 -22.84669,-47.17021 -22.83995)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sumare' AND n.slug = 'ar3-administracao-regional-do-matao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Sumaré', 'sumare', 'AR4 - Administração Regional da Área Cura', 'ar4-administracao-regional-da-area-cura', 'sp-sumare-ar4-administracao-regional-da-area-cura', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sumare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.17908 -22.85844,-47.17985 -22.85959,-47.18108 -22.86004,-47.1888 -22.85862,-47.19293 -22.85444,-47.19227 -22.85218,-47.20366 -22.84519,-47.20313 -22.84385,-47.20325 -22.84243,-47.20421 -22.84113,-47.20506 -22.84113,-47.20533 -22.84265,-47.20702 -22.84226,-47.20617 -22.83512,-47.20224 -22.82974,-47.20048 -22.82614,-47.19759 -22.82351,-47.19673 -22.82214,-47.19634 -22.82086,-47.18315 -22.82772,-47.17843 -22.83129,-47.1644 -22.84607,-47.15962 -22.84985,-47.16283 -22.85353,-47.15875 -22.85626,-47.15804 -22.85756,-47.15834 -22.85795,-47.15612 -22.86012,-47.1561 -22.86055,-47.1574 -22.86104,-47.15947 -22.85932,-47.16678 -22.85804,-47.17752 -22.85767,-47.17908 -22.85844)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sumare' AND n.slug = 'ar4-administracao-regional-da-area-cura'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Sumaré', 'sumare', 'AR5 - Administração Regional do Maria Antônia', 'ar5-administracao-regional-do-maria-antonia', 'sp-sumare-ar5-administracao-regional-do-maria-antonia', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sumare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.20063 -22.81858,-47.2086 -22.81415,-47.21177 -22.81177,-47.21489 -22.80871,-47.21536 -22.80877,-47.21628 -22.80773,-47.21605 -22.80752,-47.22138 -22.80166,-47.22438 -22.79576,-47.2235 -22.79629,-47.22189 -22.79653,-47.21709 -22.79562,-47.21267 -22.79552,-47.20273 -22.79109,-47.20095 -22.78801,-47.19938 -22.78735,-47.19524 -22.79013,-47.19273 -22.79477,-47.1926 -22.79644,-47.19224 -22.79697,-47.1906 -22.79713,-47.18981 -22.79674,-47.1889 -22.79699,-47.1893 -22.79754,-47.18674 -22.7985,-47.18221 -22.80084,-47.18219 -22.80117,-47.18326 -22.80268,-47.18522 -22.80379,-47.18566 -22.80434,-47.18524 -22.80455,-47.18879 -22.80711,-47.19159 -22.80971,-47.19473 -22.81086,-47.19602 -22.812,-47.1968 -22.81199,-47.19741 -22.81299,-47.19781 -22.8159,-47.19048 -22.82275,-47.19087 -22.82377,-47.20063 -22.81858)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sumare' AND n.slug = 'ar5-administracao-regional-do-maria-antonia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Sumaré', 'sumare', 'AR6 - Administração Regional do Picerno', 'ar6-administracao-regional-do-picerno', 'sp-sumare-ar6-administracao-regional-do-picerno', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sumare', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.27653 -22.80849,-47.27758 -22.80769,-47.27819 -22.80858,-47.2793 -22.80899,-47.2819 -22.8035,-47.2838 -22.80181,-47.28326 -22.80096,-47.28561 -22.79518,-47.28505 -22.79471,-47.28546 -22.7942,-47.28568 -22.79205,-47.28461 -22.79101,-47.27784 -22.79026,-47.27728 -22.7895,-47.27578 -22.7894,-47.27507 -22.79017,-47.2752 -22.79225,-47.27382 -22.79352,-47.2726 -22.79351,-47.26803 -22.79642,-47.26636 -22.79626,-47.26422 -22.79704,-47.26197 -22.79636,-47.25881 -22.79708,-47.25667 -22.7955,-47.25556 -22.79551,-47.25308 -22.79437,-47.25063 -22.7954,-47.24923 -22.79552,-47.24876 -22.79496,-47.24835 -22.79503,-47.24652 -22.79685,-47.24492 -22.79686,-47.24398 -22.79747,-47.24424 -22.79872,-47.24358 -22.80016,-47.2437 -22.8007,-47.24201 -22.8036,-47.24752 -22.80673,-47.25264 -22.80706,-47.25571 -22.80927,-47.25597 -22.80914,-47.25774 -22.81056,-47.25855 -22.81331,-47.26234 -22.81897,-47.26294 -22.81893,-47.26382 -22.81762,-47.26438 -22.81765,-47.26946 -22.81168,-47.27372 -22.81097,-47.27464 -22.80974,-47.27653 -22.80849)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sumare' AND n.slug = 'ar6-administracao-regional-do-picerno'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Tambaú (3553302) — 23 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'tambau', 'Tambaú', '/maps/sp-tambau.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', '10', '10', 'sp-tambau-10', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.26152 -21.71004,-47.26682 -21.7089,-47.26524 -21.7013,-47.26068 -21.69987,-47.25635 -21.69857,-47.25637 -21.70671,-47.25698 -21.71122,-47.25923 -21.71029,-47.26152 -21.71004)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = '10'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', '11', '11', 'sp-tambau-11', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.2641 -21.70952,-47.26449 -21.71224,-47.26731 -21.71186,-47.2669 -21.70952,-47.26682 -21.7089,-47.2641 -21.70952)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = '11'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', '12', '12', 'sp-tambau-12', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.26731 -21.71186,-47.26775 -21.71423,-47.2721 -21.71343,-47.27194 -21.71234,-47.27225 -21.71212,-47.27158 -21.71117,-47.27104 -21.71019,-47.26914 -21.71041,-47.26935 -21.7118,-47.26731 -21.71186)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = '12'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', '13', '13', 'sp-tambau-13', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.27254 -21.71226,-47.27194 -21.71234,-47.2721 -21.71343,-47.27029 -21.71375,-47.27072 -21.71676,-47.27332 -21.71696,-47.27244 -21.71814,-47.27203 -21.71951,-47.27208 -21.72105,-47.27266 -21.72257,-47.27566 -21.72228,-47.27576 -21.71899,-47.27689 -21.71904,-47.28006 -21.7202,-47.27979 -21.72104,-47.28169 -21.72084,-47.28193 -21.7165,-47.28031 -21.71479,-47.27673 -21.71257,-47.27524 -21.71283,-47.27254 -21.71226)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = '13'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', '14', '14', 'sp-tambau-14', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.29122 -21.72163,-47.29282 -21.72022,-47.29106 -21.71543,-47.28888 -21.71522,-47.287 -21.70975,-47.28181 -21.70926,-47.28189 -21.71852,-47.2804 -21.73253,-47.28096 -21.73621,-47.28316 -21.73674,-47.28298 -21.73826,-47.2872 -21.73855,-47.28825 -21.7359,-47.28923 -21.73456,-47.28999 -21.7323,-47.29022 -21.73007,-47.28775 -21.72334,-47.29122 -21.72163)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = '14'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', '15', '15', 'sp-tambau-15', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.2887 -21.7086,-47.28911 -21.70752,-47.29151 -21.70861,-47.29249 -21.70769,-47.29267 -21.70428,-47.29294 -21.70442,-47.29286 -21.70014,-47.28843 -21.69984,-47.28157 -21.69744,-47.2815 -21.70137,-47.28181 -21.70926,-47.28815 -21.70985,-47.2887 -21.7086)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = '15'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', '16', '16', 'sp-tambau-16', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.27278 -21.69371,-47.27068 -21.69219,-47.26969 -21.69379,-47.26726 -21.69564,-47.26884 -21.69654,-47.27081 -21.69709,-47.28157 -21.69744,-47.2814 -21.68781,-47.28153 -21.68714,-47.27524 -21.68685,-47.27479 -21.6905,-47.27278 -21.69371)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = '16'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', '17', '17', 'sp-tambau-17', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.27213 -21.68935,-47.27237 -21.69158,-47.27409 -21.69192,-47.27431 -21.69147,-47.27487 -21.69027,-47.27505 -21.68858,-47.27213 -21.68935)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = '17'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', '18', '18', 'sp-tambau-18', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.27213 -21.68935,-47.27505 -21.68858,-47.27513 -21.68772,-47.27524 -21.68685,-47.27325 -21.68692,-47.27213 -21.68935)),((-47.2721 -21.68933,-47.27068 -21.69219,-47.27278 -21.69371,-47.27409 -21.69192,-47.27337 -21.69161,-47.27237 -21.69158,-47.2721 -21.68933)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = '18'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', '19', '19', 'sp-tambau-19', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.25667 -21.69582,-47.26053 -21.69705,-47.25996 -21.6938,-47.25967 -21.69367,-47.25751 -21.69369,-47.25667 -21.69582)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = '19'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', '20', '20', 'sp-tambau-20', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.25635 -21.69857,-47.2613 -21.70009,-47.26053 -21.69705,-47.25667 -21.69582,-47.25751 -21.69369,-47.25996 -21.6938,-47.25947 -21.69188,-47.25783 -21.69067,-47.25797 -21.6901,-47.25534 -21.6878,-47.24833 -21.68361,-47.24774 -21.68037,-47.24411 -21.67302,-47.24077 -21.67016,-47.2332 -21.66847,-47.23267 -21.66708,-47.22611 -21.66772,-47.22525 -21.66797,-47.22418 -21.66907,-47.21995 -21.65897,-47.2186 -21.65751,-47.217 -21.65461,-47.2141 -21.65136,-47.20669 -21.64713,-47.20261 -21.65015,-47.19887 -21.65101,-47.19751 -21.65252,-47.19635 -21.65301,-47.19399 -21.65498,-47.19091 -21.65485,-47.18966 -21.65441,-47.18838 -21.6527,-47.1876 -21.65224,-47.18492 -21.65228,-47.18284 -21.65075,-47.18181 -21.64935,-47.17895 -21.64841,-47.17803 -21.64736,-47.17601 -21.64633,-47.17458 -21.64661,-47.17257 -21.64785,-47.17117 -21.64776,-47.16731 -21.64519,-47.16568 -21.64528,-47.16369 -21.64385,-47.16303 -21.6471,-47.16329 -21.64818,-47.16271 -21.64942,-47.16299 -21.65031,-47.16277 -21.65252,-47.16172 -21.65526,-47.16229 -21.65681,-47.16177 -21.65835,-47.1626 -21.65928,-47.16284 -21.66137,-47.16421 -21.66292,-47.16497 -21.66606,-47.16783 -21.66844,-47.17143 -21.66873,-47.17281 -21.67105,-47.17642 -21.67265,-47.17713 -21.67338,-47.17892 -21.67735,-47.18197 -21.67993,-47.18361 -21.6828,-47.18422 -21.68506,-47.18615 -21.68827,-47.18541 -21.68945,-47.18515 -21.69113,-47.1854 -21.69263,-47.1863 -21.69436,-47.18934 -21.69718,-47.19744 -21.69883,-47.19897 -21.70131,-47.20327 -21.70597,-47.20582 -21.70485,-47.20817 -21.70518,-47.20979 -21.70463,-47.21565 -21.69983,-47.22011 -21.70045,-47.22276 -21.70166,-47.22658 -21.7044,-47.22894 -21.70521,-47.24251 -21.705,-47.24511 -21.70406,-47.25077 -21.69959,-47.25635 -21.69857)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = '20'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', '21', '21', 'sp-tambau-21', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.2708 -21.71681,-47.27029 -21.71375,-47.26775 -21.71423,-47.26731 -21.71186,-47.26449 -21.71224,-47.2641 -21.70952,-47.25923 -21.71029,-47.25771 -21.71103,-47.25698 -21.71122,-47.2575 -21.71641,-47.2607 -21.7163,-47.25894 -21.72306,-47.2686 -21.72107,-47.27208 -21.72078,-47.27221 -21.71864,-47.27332 -21.71696,-47.2708 -21.71681)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = '21'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', '22', '22', 'sp-tambau-22', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.29132 -21.71447,-47.29205 -21.71444,-47.29199 -21.71318,-47.29277 -21.71172,-47.29249 -21.70769,-47.29151 -21.70861,-47.28911 -21.70752,-47.28828 -21.70981,-47.287 -21.70975,-47.28706 -21.71023,-47.28888 -21.71522,-47.29141 -21.71548,-47.29132 -21.71447)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = '22'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', '23', '23', 'sp-tambau-23', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.25994 -21.69421,-47.2613 -21.70009,-47.26786 -21.70209,-47.26773 -21.70115,-47.26669 -21.69828,-47.26447 -21.69726,-47.26381 -21.69596,-47.26389 -21.69532,-47.26305 -21.69449,-47.25996 -21.6938,-47.25994 -21.69421)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = '23'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', 'Bairro 1', 'bairro-1', 'sp-tambau-bairro-1', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.26536 -21.69772,-47.26669 -21.69828,-47.2674 -21.69977,-47.26786 -21.70209,-47.26939 -21.70285,-47.26998 -21.70447,-47.2712 -21.70411,-47.27232 -21.70728,-47.27472 -21.7066,-47.27416 -21.70498,-47.27453 -21.70488,-47.27425 -21.70409,-47.27354 -21.70205,-47.27284 -21.701,-47.27211 -21.70121,-47.2714 -21.69921,-47.26933 -21.69911,-47.26725 -21.69736,-47.26536 -21.69772)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = 'bairro-1'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', 'Bairro 2', 'bairro-2', 'sp-tambau-bairro-2', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.26585 -21.70402,-47.26668 -21.70807,-47.27232 -21.70728,-47.2712 -21.70411,-47.26998 -21.70447,-47.26939 -21.70285,-47.26524 -21.7013,-47.26585 -21.70402)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = 'bairro-2'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', 'Bairro 3', 'bairro-3', 'sp-tambau-bairro-3', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.26668 -21.70807,-47.26731 -21.71186,-47.26935 -21.7118,-47.26914 -21.71041,-47.271 -21.71019,-47.27083 -21.70921,-47.27288 -21.70889,-47.27232 -21.70728,-47.26668 -21.70807)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = 'bairro-3'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', 'Bairro 4', 'bairro-4', 'sp-tambau-bairro-4', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.27453 -21.70488,-47.27416 -21.70498,-47.27472 -21.7066,-47.27232 -21.70728,-47.27288 -21.70889,-47.27083 -21.70921,-47.27106 -21.71033,-47.27218 -21.71206,-47.27343 -21.71263,-47.27524 -21.71283,-47.27642 -21.71251,-47.27537 -21.70985,-47.27578 -21.70974,-47.2755 -21.70897,-47.27631 -21.70874,-47.27656 -21.70948,-47.27748 -21.70924,-47.27589 -21.70448,-47.27453 -21.70488)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = 'bairro-4'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', 'Bairro 5', 'bairro-5', 'sp-tambau-bairro-5', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.28181 -21.70926,-47.28153 -21.70674,-47.27779 -21.70653,-47.27667 -21.70688,-47.27748 -21.70924,-47.27656 -21.70948,-47.27631 -21.70874,-47.2755 -21.70897,-47.27578 -21.70974,-47.27537 -21.70985,-47.27642 -21.71251,-47.27994 -21.71444,-47.28193 -21.7165,-47.28181 -21.70926)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = 'bairro-5'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', 'Bairro 6', 'bairro-6', 'sp-tambau-bairro-6', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.27807 -21.70383,-47.27589 -21.70448,-47.27667 -21.70688,-47.27779 -21.70653,-47.28128 -21.70686,-47.28175 -21.70606,-47.28168 -21.70302,-47.28146 -21.70146,-47.27992 -21.70232,-47.27905 -21.70355,-47.27807 -21.70383)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = 'bairro-6'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', 'Bairro 7', 'bairro-7', 'sp-tambau-bairro-7', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.27707 -21.6997,-47.27458 -21.70048,-47.27511 -21.7021,-47.27682 -21.7016,-47.27735 -21.70315,-47.2779 -21.70298,-47.27807 -21.70383,-47.27905 -21.70355,-47.27992 -21.70232,-47.28089 -21.7017,-47.28164 -21.70117,-47.28161 -21.69971,-47.27707 -21.6997)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = 'bairro-7'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', 'Bairro 8', 'bairro-8', 'sp-tambau-bairro-8', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.27511 -21.7021,-47.27458 -21.70048,-47.27707 -21.6997,-47.2763 -21.69898,-47.27232 -21.69849,-47.2714 -21.69921,-47.27211 -21.70121,-47.27284 -21.701,-47.27453 -21.70488,-47.27807 -21.70383,-47.2779 -21.70298,-47.27735 -21.70315,-47.27682 -21.7016,-47.27511 -21.7021)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = 'bairro-8'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tambaú', 'tambau', 'Bairro 9', 'bairro-9', 'sp-tambau-bairro-9', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tambau', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.25996 -21.6938,-47.26305 -21.69449,-47.26389 -21.69532,-47.26381 -21.69596,-47.26447 -21.69726,-47.26536 -21.69772,-47.26725 -21.69736,-47.26933 -21.69911,-47.2714 -21.69921,-47.27232 -21.69849,-47.27435 -21.69858,-47.2763 -21.69898,-47.27742 -21.69985,-47.28028 -21.69951,-47.28161 -21.69971,-47.28157 -21.69744,-47.27003 -21.69694,-47.26768 -21.69595,-47.26354 -21.69295,-47.26023 -21.69173,-47.25786 -21.69032,-47.25783 -21.69067,-47.25942 -21.69178,-47.25996 -21.6938)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tambau' AND n.slug = 'bairro-9'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Tatuí (3554003) — 98 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'tatui', 'Tatuí', '/maps/sp-tatui.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Alto da Santa Cruz', 'alto-da-santa-cruz', 'sp-tatui-alto-da-santa-cruz', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85955 -23.35788,-47.86374 -23.36023,-47.86411 -23.35956,-47.85999 -23.35723,-47.85955 -23.35788)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'alto-da-santa-cruz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Andrea Ville', 'andrea-ville', 'sp-tatui-andrea-ville', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.87773 -23.36109,-47.87971 -23.36178,-47.87972 -23.36148,-47.88141 -23.36107,-47.88145 -23.35943,-47.8777 -23.35871,-47.87773 -23.36109)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'andrea-ville'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Andréa Ville II', 'andrea-ville-ii', 'sp-tatui-andrea-ville-ii', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.88036 -23.3614,-47.87972 -23.36148,-47.88003 -23.36356,-47.88128 -23.36332,-47.8818 -23.36267,-47.88309 -23.36265,-47.88328 -23.36147,-47.88149 -23.36127,-47.88149 -23.36092,-47.88036 -23.3614)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'andrea-ville-ii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Bairro Bela Vista', 'bairro-bela-vista', 'sp-tatui-bairro-bela-vista', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.82077 -23.33585,-47.82162 -23.33597,-47.82245 -23.33103,-47.81904 -23.33051,-47.8167 -23.33018,-47.81574 -23.33522,-47.82077 -23.33585)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'bairro-bela-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Bairro de Americana', 'bairro-de-americana', 'sp-tatui-bairro-de-americana', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.79391 -23.33503,-47.79557 -23.33197,-47.79632 -23.33195,-47.79748 -23.33109,-47.79781 -23.33009,-47.79707 -23.32897,-47.79808 -23.32692,-47.79892 -23.32355,-47.79796 -23.31985,-47.799 -23.31052,-47.78679 -23.3054,-47.76746 -23.29818,-47.7665 -23.29961,-47.76731 -23.30106,-47.76702 -23.30194,-47.76274 -23.30111,-47.76255 -23.30205,-47.76481 -23.30302,-47.76516 -23.30478,-47.76565 -23.30523,-47.76722 -23.30568,-47.76883 -23.30477,-47.76922 -23.30491,-47.76908 -23.30553,-47.76731 -23.30685,-47.76656 -23.30796,-47.76617 -23.30933,-47.76639 -23.31006,-47.7687 -23.31121,-47.77074 -23.3137,-47.7744 -23.31487,-47.77934 -23.31483,-47.77994 -23.31575,-47.77992 -23.31784,-47.77877 -23.32044,-47.77716 -23.3217,-47.77328 -23.32334,-47.76914 -23.32768,-47.77343 -23.34104,-47.775 -23.34016,-47.77895 -23.33534,-47.78055 -23.33423,-47.78025 -23.33357,-47.78186 -23.33322,-47.78343 -23.33339,-47.78715 -23.33658,-47.79018 -23.33831,-47.79032 -23.33752,-47.79109 -23.33655,-47.79391 -23.33503)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'bairro-de-americana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Bairro Junqueira', 'bairro-junqueira', 'sp-tatui-bairro-junqueira', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84667 -23.34267,-47.84682 -23.34119,-47.8423 -23.34066,-47.84012 -23.34024,-47.83946 -23.3421,-47.84118 -23.34265,-47.84517 -23.34491,-47.84667 -23.34267)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'bairro-junqueira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Bosque do Junqueira', 'bosque-do-junqueira', 'sp-tatui-bosque-do-junqueira', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.83845 -23.34016,-47.84334 -23.34074,-47.8441 -23.33687,-47.84432 -23.33633,-47.84222 -23.33499,-47.83896 -23.33391,-47.83845 -23.34016)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'bosque-do-junqueira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'CDHU Engenheiro Orlando Lisboa de Almeida', 'cdhu-engenheiro-orlando-lisboa-de-almeida', 'sp-tatui-cdhu-engenheiro-orlando-lisboa-de-almeida', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.87033 -23.34825,-47.87157 -23.34756,-47.86965 -23.34441,-47.86765 -23.34553,-47.86608 -23.34691,-47.86756 -23.34976,-47.87033 -23.34825)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'cdhu-engenheiro-orlando-lisboa-de-almeida'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'CDHU Oswaldo Del Fiol', 'cdhu-oswaldo-del-fiol', 'sp-tatui-cdhu-oswaldo-del-fiol', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85015 -23.38325,-47.84877 -23.38512,-47.85057 -23.38614,-47.85085 -23.38485,-47.85187 -23.38358,-47.85135 -23.38312,-47.8514 -23.38267,-47.85224 -23.38219,-47.85248 -23.38152,-47.85187 -23.37896,-47.85083 -23.3808,-47.85015 -23.38325)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'cdhu-oswaldo-del-fiol'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Cecap', 'cecap', 'sp-tatui-cecap', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.83845 -23.34016,-47.83684 -23.34017,-47.83774 -23.34312,-47.83834 -23.34314,-47.84069 -23.34369,-47.84107 -23.3426,-47.83946 -23.3421,-47.84012 -23.34024,-47.83845 -23.34016)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'cecap'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Centro', 'centro', 'sp-tatui-centro', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.8424 -23.35075,-47.8417 -23.35165,-47.84697 -23.35467,-47.84676 -23.35505,-47.84768 -23.35579,-47.84959 -23.35642,-47.85101 -23.35765,-47.85039 -23.35923,-47.85155 -23.35934,-47.85231 -23.35683,-47.85315 -23.35711,-47.85366 -23.35635,-47.856 -23.35785,-47.85616 -23.35756,-47.85784 -23.35832,-47.85806 -23.35777,-47.85929 -23.35827,-47.85999 -23.35723,-47.85823 -23.35623,-47.85911 -23.35482,-47.86313 -23.35709,-47.86336 -23.35651,-47.86436 -23.35671,-47.86449 -23.35583,-47.86602 -23.35592,-47.86605 -23.35563,-47.86198 -23.35504,-47.85901 -23.35351,-47.86085 -23.35063,-47.86379 -23.35225,-47.86437 -23.35139,-47.8641 -23.35105,-47.8612 -23.35042,-47.85679 -23.34766,-47.85136 -23.34521,-47.85226 -23.3437,-47.85157 -23.34214,-47.85242 -23.34148,-47.85464 -23.34086,-47.85326 -23.33933,-47.85107 -23.34039,-47.84954 -23.34045,-47.84932 -23.34119,-47.84827 -23.34049,-47.84573 -23.3408,-47.84343 -23.34048,-47.84334 -23.34074,-47.84688 -23.34137,-47.84671 -23.3426,-47.84517 -23.34491,-47.84634 -23.34559,-47.84469 -23.34779,-47.84223 -23.34823,-47.84147 -23.34779,-47.84069 -23.34369,-47.83911 -23.34319,-47.8387 -23.34899,-47.83452 -23.35016,-47.8367 -23.35096,-47.83817 -23.35052,-47.8424 -23.35075)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Colina Verde', 'colina-verde', 'sp-tatui-colina-verde', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.82923 -23.34351,-47.82969 -23.34354,-47.83017 -23.34282,-47.8308 -23.34085,-47.82652 -23.33966,-47.82593 -23.33781,-47.82283 -23.3391,-47.82341 -23.34098,-47.82304 -23.34111,-47.82364 -23.34204,-47.82333 -23.3424,-47.82373 -23.34276,-47.82738 -23.34383,-47.82923 -23.34351)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'colina-verde'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Condomínio Portal de Tatuí', 'condominio-portal-de-tatui', 'sp-tatui-condominio-portal-de-tatui', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86101 -23.33387,-47.86184 -23.33313,-47.86017 -23.33158,-47.8593 -23.33232,-47.86101 -23.33387)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'condominio-portal-de-tatui'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Conjunto Habitacional Amaro Padilha - Inocoop', 'conjunto-habitacional-amaro-padilha-inocoop', 'sp-tatui-conjunto-habitacional-amaro-padilha-inocoop', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86413 -23.36421,-47.86362 -23.36429,-47.86359 -23.36504,-47.86245 -23.36584,-47.86239 -23.36828,-47.86339 -23.3684,-47.86323 -23.36922,-47.86483 -23.36976,-47.86525 -23.36399,-47.86413 -23.36421)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'conjunto-habitacional-amaro-padilha-inocoop'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Aeroporto', 'jardim-aeroporto', 'sp-tatui-jardim-aeroporto', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86538 -23.3308,-47.8675 -23.33544,-47.86926 -23.33434,-47.86819 -23.33294,-47.8661 -23.33012,-47.86538 -23.3308)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-aeroporto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim América', 'jardim-america', 'sp-tatui-jardim-america', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.83199 -23.35287,-47.83356 -23.35178,-47.8335 -23.35133,-47.83166 -23.35154,-47.82975 -23.35198,-47.83066 -23.35619,-47.83215 -23.35587,-47.83107 -23.35335,-47.83199 -23.35287)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-america'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim das Garças', 'jardim-das-garcas', 'sp-tatui-jardim-das-garcas', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85961 -23.34123,-47.85991 -23.34224,-47.86118 -23.34178,-47.86083 -23.3413,-47.85961 -23.34123)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-das-garcas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim das Perdizes', 'jardim-das-perdizes', 'sp-tatui-jardim-das-perdizes', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86252 -23.34077,-47.86461 -23.33946,-47.86493 -23.33935,-47.86475 -23.33832,-47.86165 -23.33969,-47.86252 -23.34077)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-das-perdizes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Europa', 'jardim-europa', 'sp-tatui-jardim-europa', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86517 -23.33927,-47.86344 -23.34006,-47.86187 -23.34147,-47.86274 -23.3422,-47.86667 -23.34174,-47.86739 -23.34281,-47.87145 -23.34055,-47.87285 -23.3411,-47.87441 -23.34169,-47.87524 -23.3413,-47.8731 -23.33997,-47.86693 -23.33851,-47.86517 -23.33927)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-europa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Fortunato Minghini', 'jardim-fortunato-minghini', 'sp-tatui-jardim-fortunato-minghini', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.87569 -23.36113,-47.87639 -23.3608,-47.87773 -23.36109,-47.8777 -23.35871,-47.87465 -23.35816,-47.87435 -23.35983,-47.87393 -23.36159,-47.87484 -23.3618,-47.87569 -23.36113)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-fortunato-minghini'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Fundação Manoel Guedes', 'jardim-fundacao-manoel-guedes', 'sp-tatui-jardim-fundacao-manoel-guedes', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86981 -23.36151,-47.87 -23.3661,-47.87071 -23.36615,-47.8707 -23.36564,-47.87184 -23.36561,-47.87155 -23.36076,-47.86977 -23.36016,-47.86981 -23.36151)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-fundacao-manoel-guedes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Gonzaga', 'jardim-gonzaga', 'sp-tatui-jardim-gonzaga', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.87398 -23.32297,-47.87567 -23.32138,-47.87705 -23.31929,-47.87509 -23.31819,-47.87471 -23.31796,-47.87269 -23.32046,-47.8731 -23.32208,-47.87398 -23.32297)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-gonzaga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Gramado', 'jardim-gramado', 'sp-tatui-jardim-gramado', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.83158 -23.41259,-47.83509 -23.40887,-47.83567 -23.40911,-47.83618 -23.40825,-47.83643 -23.40834,-47.83657 -23.40751,-47.83754 -23.40644,-47.83682 -23.40602,-47.83601 -23.40416,-47.83276 -23.40056,-47.83036 -23.4007,-47.82936 -23.40155,-47.82858 -23.4006,-47.82764 -23.40048,-47.82518 -23.40189,-47.82141 -23.40588,-47.8221 -23.40817,-47.82255 -23.41194,-47.82193 -23.41578,-47.82103 -23.41737,-47.82311 -23.41861,-47.8243 -23.42023,-47.83158 -23.41259)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-gramado'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Lírio', 'jardim-lirio', 'sp-tatui-jardim-lirio', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.81487 -23.34249,-47.81421 -23.34077,-47.81355 -23.3411,-47.81233 -23.34015,-47.81201 -23.34015,-47.81073 -23.34212,-47.80915 -23.34521,-47.81099 -23.34557,-47.81503 -23.34279,-47.81487 -23.34249)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-lirio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Lucila', 'jardim-lucila', 'sp-tatui-jardim-lucila', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86758 -23.35388,-47.86838 -23.35252,-47.86437 -23.35139,-47.86379 -23.35225,-47.86258 -23.35398,-47.86711 -23.35466,-47.86758 -23.35388)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-lucila'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Manoel de Abreu', 'jardim-manoel-de-abreu', 'sp-tatui-jardim-manoel-de-abreu', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.82101 -23.34935,-47.82416 -23.3457,-47.82249 -23.34521,-47.82151 -23.3462,-47.82068 -23.34708,-47.82009 -23.34656,-47.81981 -23.34728,-47.82101 -23.34935)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-manoel-de-abreu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Nossa Senhora de Fátima', 'jardim-nossa-senhora-de-fatima', 'sp-tatui-jardim-nossa-senhora-de-fatima', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86954 -23.36008,-47.87048 -23.35855,-47.86986 -23.35822,-47.87078 -23.3567,-47.86903 -23.35628,-47.86782 -23.35717,-47.86743 -23.35697,-47.86702 -23.35764,-47.86639 -23.35732,-47.86572 -23.35697,-47.86451 -23.35887,-47.86981 -23.36151,-47.86954 -23.36008)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-nossa-senhora-de-fatima'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'sp-tatui-jardim-novo-horizonte', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84894 -23.39987,-47.8495 -23.40032,-47.85243 -23.39713,-47.85125 -23.39529,-47.85078 -23.38884,-47.84837 -23.39248,-47.84969 -23.39351,-47.84524 -23.39872,-47.84633 -23.39982,-47.84833 -23.40051,-47.84894 -23.39987)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-novo-horizonte'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Palmira', 'jardim-palmira', 'sp-tatui-jardim-palmira', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.82324 -23.34676,-47.82101 -23.34935,-47.82116 -23.3497,-47.82245 -23.35061,-47.82472 -23.34906,-47.8263 -23.34873,-47.82953 -23.34901,-47.8297 -23.34847,-47.83041 -23.34846,-47.827 -23.34737,-47.82416 -23.3457,-47.82324 -23.34676)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-palmira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Paulista', 'jardim-paulista', 'sp-tatui-jardim-paulista', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.83541 -23.34019,-47.83689 -23.34017,-47.83845 -23.34016,-47.83896 -23.33391,-47.83685 -23.33349,-47.83629 -23.33933,-47.83541 -23.34019)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-paulista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Planalto', 'jardim-planalto', 'sp-tatui-jardim-planalto', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86707 -23.34588,-47.87455 -23.34166,-47.87305 -23.34116,-47.87145 -23.34055,-47.86739 -23.34281,-47.8642 -23.34376,-47.86554 -23.34585,-47.86707 -23.34588)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-planalto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Primavera', 'jardim-primavera', 'sp-tatui-jardim-primavera', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.83611 -23.35859,-47.83777 -23.36036,-47.83864 -23.35967,-47.83734 -23.35835,-47.83688 -23.35798,-47.83611 -23.35859)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-primavera'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Progresso', 'jardim-progresso', 'sp-tatui-jardim-progresso', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86198 -23.35504,-47.86651 -23.35567,-47.8668 -23.35518,-47.86711 -23.35466,-47.86258 -23.35398,-47.86198 -23.35504)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-progresso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Rosa Garcia', 'jardim-rosa-garcia', 'sp-tatui-jardim-rosa-garcia', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85454 -23.36023,-47.85088 -23.36092,-47.85193 -23.36214,-47.85438 -23.36343,-47.85538 -23.36442,-47.85615 -23.36637,-47.85749 -23.36552,-47.85735 -23.36434,-47.8579 -23.36399,-47.85724 -23.36039,-47.85648 -23.35974,-47.85454 -23.36023)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-rosa-garcia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Rosa Garcia II', 'jardim-rosa-garcia-ii', 'sp-tatui-jardim-rosa-garcia-ii', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85236 -23.36857,-47.85615 -23.36637,-47.85519 -23.36416,-47.85323 -23.36284,-47.85322 -23.36331,-47.85079 -23.36378,-47.84882 -23.36285,-47.84854 -23.36387,-47.84952 -23.36577,-47.84889 -23.36991,-47.85184 -23.37003,-47.85236 -23.36857)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-rosa-garcia-ii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Sabá', 'jardim-saba', 'sp-tatui-jardim-saba', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.88149 -23.36127,-47.88328 -23.36147,-47.88332 -23.35964,-47.88145 -23.35943,-47.88149 -23.36127)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-saba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Santa Emilia', 'jardim-santa-emilia', 'sp-tatui-jardim-santa-emilia', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86333 -23.35192,-47.86085 -23.35063,-47.85901 -23.35351,-47.8597 -23.35386,-47.86198 -23.35504,-47.86379 -23.35225,-47.86333 -23.35192)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-santa-emilia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Santa Rita de Cássia', 'jardim-santa-rita-de-cassia', 'sp-tatui-jardim-santa-rita-de-cassia', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84845 -23.38559,-47.85039 -23.38292,-47.85083 -23.3808,-47.85237 -23.37797,-47.85201 -23.37667,-47.85031 -23.37416,-47.84561 -23.37936,-47.84122 -23.38474,-47.84532 -23.39027,-47.84845 -23.38559)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-santa-rita-de-cassia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Santa Rosa', 'jardim-santa-rosa', 'sp-tatui-jardim-santa-rosa', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84742 -23.36817,-47.84918 -23.36873,-47.84945 -23.36551,-47.84894 -23.36504,-47.84756 -23.36624,-47.84742 -23.36817)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-santa-rosa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim São João', 'jardim-sao-joao', 'sp-tatui-jardim-sao-joao', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.88556 -23.36231,-47.88612 -23.36545,-47.88691 -23.36541,-47.88688 -23.36501,-47.88665 -23.36232,-47.88556 -23.36231)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-sao-joao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim São Judas Tadeu', 'jardim-sao-judas-tadeu', 'sp-tatui-jardim-sao-judas-tadeu', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86716 -23.36218,-47.86743 -23.36296,-47.8695 -23.364,-47.86991 -23.36401,-47.86986 -23.36285,-47.86981 -23.36151,-47.86635 -23.35981,-47.86716 -23.36218)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-sao-judas-tadeu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim São Luiz', 'jardim-sao-luiz', 'sp-tatui-jardim-sao-luiz', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.8744 -23.36255,-47.87428 -23.36168,-47.87226 -23.361,-47.87155 -23.36076,-47.8718 -23.3623,-47.87465 -23.36308,-47.8744 -23.36255)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-sao-luiz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim São Paulo', 'jardim-sao-paulo', 'sp-tatui-jardim-sao-paulo', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84389 -23.34418,-47.84107 -23.3426,-47.84074 -23.34443,-47.84157 -23.34776,-47.84223 -23.34823,-47.84469 -23.34779,-47.84634 -23.34559,-47.84389 -23.34418)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-sao-paulo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Tatuí', 'jardim-tatui', 'sp-tatui-jardim-tatui', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.87502 -23.35823,-47.8777 -23.35871,-47.87818 -23.35731,-47.87575 -23.35636,-47.87502 -23.35823)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-tatui'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Ternura', 'jardim-ternura', 'sp-tatui-jardim-ternura', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85072 -23.33616,-47.85081 -23.33408,-47.84948 -23.33405,-47.84949 -23.33446,-47.84946 -23.33799,-47.85071 -23.33791,-47.85072 -23.33616)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-ternura'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Thomas Guedes', 'jardim-thomas-guedes', 'sp-tatui-jardim-thomas-guedes', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.83727 -23.36076,-47.83777 -23.36036,-47.83611 -23.35859,-47.8354 -23.35833,-47.8329 -23.36082,-47.83323 -23.36132,-47.8337 -23.36202,-47.83537 -23.3608,-47.83616 -23.36157,-47.83727 -23.36076)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-thomas-guedes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Tókio', 'jardim-tokio', 'sp-tatui-jardim-tokio', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84949 -23.33305,-47.84948 -23.33405,-47.85081 -23.33408,-47.85096 -23.33251,-47.84953 -23.33176,-47.84949 -23.33305)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-tokio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim Wanderley', 'jardim-wanderley', 'sp-tatui-jardim-wanderley', true, 48)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86756 -23.34976,-47.86609 -23.34684,-47.86559 -23.34747,-47.86583 -23.34897,-47.86437 -23.35139,-47.86701 -23.35192,-47.8709 -23.35368,-47.87136 -23.35378,-47.87195 -23.353,-47.87362 -23.35341,-47.87528 -23.35246,-47.87371 -23.3473,-47.87208 -23.34818,-47.87166 -23.34752,-47.86756 -23.34976)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-wanderley'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardim XI de Agosto', 'jardim-xi-de-agosto', 'sp-tatui-jardim-xi-de-agosto', true, 49)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86758 -23.35388,-47.86651 -23.35567,-47.87078 -23.3567,-47.8721 -23.35357,-47.87161 -23.35343,-47.87132 -23.35378,-47.86838 -23.35252,-47.86758 -23.35388)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardim-xi-de-agosto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Jardins de Tatuí', 'jardins-de-tatui', 'sp-tatui-jardins-de-tatui', true, 50)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86998 -23.32661,-47.872 -23.32476,-47.86858 -23.32272,-47.86599 -23.32476,-47.86532 -23.32469,-47.86687 -23.32943,-47.86998 -23.32661)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'jardins-de-tatui'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Loteamento Donato Flores', 'loteamento-donato-flores', 'sp-tatui-loteamento-donato-flores', true, 51)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86725 -23.36566,-47.86722 -23.36405,-47.86525 -23.36399,-47.86483 -23.36976,-47.86617 -23.36943,-47.86607 -23.36883,-47.867 -23.36872,-47.86711 -23.36785,-47.86788 -23.36733,-47.86781 -23.36565,-47.86725 -23.36566)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'loteamento-donato-flores'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Loteamento Industrial Astória', 'loteamento-industrial-astoria', 'sp-tatui-loteamento-industrial-astoria', true, 52)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.82244 -23.31074,-47.82806 -23.32067,-47.83432 -23.31489,-47.82901 -23.3107,-47.82144 -23.30462,-47.81956 -23.3057,-47.82244 -23.31074)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'loteamento-industrial-astoria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Loteamento Modena', 'loteamento-modena', 'sp-tatui-loteamento-modena', true, 53)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85864 -23.35559,-47.85823 -23.35623,-47.86411 -23.35956,-47.865 -23.35811,-47.85911 -23.35482,-47.85864 -23.35559)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'loteamento-modena'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Loteamento Monte Verde', 'loteamento-monte-verde', 'sp-tatui-loteamento-monte-verde', true, 54)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84531 -23.33818,-47.84551 -23.33674,-47.84718 -23.33736,-47.84755 -23.33887,-47.849 -23.33891,-47.84838 -23.33645,-47.8477 -23.33484,-47.84654 -23.33566,-47.8428 -23.33411,-47.84283 -23.33542,-47.84432 -23.33633,-47.84387 -23.338,-47.84531 -23.33818)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'loteamento-monte-verde'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Loteamento Nelson Fiúza', 'loteamento-nelson-fiuza', 'sp-tatui-loteamento-nelson-fiuza', true, 55)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84457 -23.33314,-47.84606 -23.33411,-47.84745 -23.33429,-47.84676 -23.33218,-47.84457 -23.33314)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'loteamento-nelson-fiuza'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Loteamento Santa Cruz', 'loteamento-santa-cruz', 'sp-tatui-loteamento-santa-cruz', true, 56)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85533 -23.35828,-47.85568 -23.35818,-47.8572 -23.36012,-47.8579 -23.36399,-47.85735 -23.36434,-47.85749 -23.36552,-47.85615 -23.36637,-47.85722 -23.36834,-47.85865 -23.36919,-47.85899 -23.36859,-47.85891 -23.36588,-47.85934 -23.36348,-47.85839 -23.36196,-47.85886 -23.36094,-47.85784 -23.35832,-47.85522 -23.3575,-47.85533 -23.35828)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'loteamento-santa-cruz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Morro Grande', 'morro-grande', 'sp-tatui-morro-grande', true, 57)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84947 -23.34052,-47.85081 -23.34044,-47.85128 -23.33795,-47.84946 -23.33799,-47.84948 -23.33602,-47.84834 -23.336,-47.849 -23.33891,-47.84755 -23.33887,-47.84728 -23.33751,-47.84551 -23.33674,-47.84531 -23.33818,-47.84387 -23.338,-47.84343 -23.34048,-47.84573 -23.3408,-47.84827 -23.34049,-47.84932 -23.34119,-47.84947 -23.34052)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'morro-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Nova Tatuí', 'nova-tatui', 'sp-tatui-nova-tatui', true, 58)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85748 -23.34508,-47.85923 -23.34635,-47.86084 -23.34548,-47.86122 -23.34594,-47.86251 -23.34484,-47.86519 -23.34531,-47.8642 -23.34376,-47.86739 -23.34281,-47.86667 -23.34174,-47.86274 -23.3422,-47.86217 -23.3415,-47.85898 -23.34254,-47.8569 -23.34281,-47.85345 -23.34494,-47.85226 -23.3437,-47.85136 -23.34521,-47.85612 -23.34744,-47.85748 -23.34508)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'nova-tatui'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Parque Gerbeli', 'parque-gerbeli', 'sp-tatui-parque-gerbeli', true, 59)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86602 -23.35592,-47.86572 -23.35697,-47.86702 -23.35764,-47.86743 -23.35697,-47.86782 -23.35717,-47.86858 -23.35658,-47.86903 -23.35628,-47.86647 -23.35567,-47.86602 -23.35592)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'parque-gerbeli'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Parque Industrial Tatuí I', 'parque-industrial-tatui-i', 'sp-tatui-parque-industrial-tatui-i', true, 60)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.83664 -23.35094,-47.83152 -23.34926,-47.8263 -23.34873,-47.82419 -23.3493,-47.82196 -23.35084,-47.82255 -23.35159,-47.82346 -23.35291,-47.83283 -23.35102,-47.83664 -23.35094)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'parque-industrial-tatui-i'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Parque Marajoara', 'parque-marajoara', 'sp-tatui-parque-marajoara', true, 61)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84951 -23.3329,-47.84953 -23.33176,-47.84609 -23.33037,-47.84745 -23.33429,-47.84838 -23.33645,-47.84834 -23.336,-47.84948 -23.33602,-47.84951 -23.3329)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'parque-marajoara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Parque Residencial Colina das Estrelas', 'parque-residencial-colina-das-estrelas', 'sp-tatui-parque-residencial-colina-das-estrelas', true, 62)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.79997 -23.37132,-47.80266 -23.36878,-47.8041 -23.36648,-47.7947 -23.36371,-47.79109 -23.3659,-47.79002 -23.36629,-47.79037 -23.36831,-47.79139 -23.37014,-47.79124 -23.37112,-47.7908 -23.37226,-47.78924 -23.37419,-47.79544 -23.37486,-47.79997 -23.37132)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'parque-residencial-colina-das-estrelas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Parque Residencial Guedes', 'parque-residencial-guedes', 'sp-tatui-parque-residencial-guedes', true, 63)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.83697 -23.35798,-47.83864 -23.35967,-47.83792 -23.36024,-47.83894 -23.36138,-47.83961 -23.36083,-47.84162 -23.35911,-47.83896 -23.35626,-47.83697 -23.35798)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'parque-residencial-guedes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Parque San Raphael', 'parque-san-raphael', 'sp-tatui-parque-san-raphael', true, 64)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.8461 -23.36376,-47.84846 -23.36202,-47.84681 -23.36078,-47.84583 -23.36145,-47.84491 -23.3606,-47.84414 -23.36114,-47.84097 -23.36342,-47.8432 -23.36557,-47.8461 -23.36376)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'parque-san-raphael'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Parque Três Marias', 'parque-tres-marias', 'sp-tatui-parque-tres-marias', true, 65)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.82249 -23.34521,-47.82466 -23.34593,-47.82546 -23.34424,-47.82402 -23.34396,-47.8232 -23.34408,-47.82249 -23.34521)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'parque-tres-marias'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Residencial Alvorada', 'residencial-alvorada', 'sp-tatui-residencial-alvorada', true, 66)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86088 -23.34655,-47.85921 -23.34863,-47.86159 -23.35004,-47.86253 -23.34828,-47.86088 -23.34655)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'residencial-alvorada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Residencial Astória', 'residencial-astoria', 'sp-tatui-residencial-astoria', true, 67)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.81808 -23.30305,-47.8139 -23.29561,-47.81106 -23.29702,-47.81547 -23.30493,-47.81949 -23.31212,-47.82244 -23.31074,-47.81808 -23.30305)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'residencial-astoria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Residencial Atlanta', 'residencial-atlanta', 'sp-tatui-residencial-atlanta', true, 68)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86965 -23.34441,-47.87208 -23.34818,-47.87371 -23.3473,-47.87559 -23.34623,-47.87309 -23.34241,-47.86965 -23.34441)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'residencial-atlanta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Residencial Europark', 'residencial-europark', 'sp-tatui-residencial-europark', true, 69)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84457 -23.33314,-47.84681 -23.33217,-47.84623 -23.3307,-47.84254 -23.3318,-47.84266 -23.33211,-47.84336 -23.3319,-47.84362 -23.33253,-47.84423 -23.33242,-47.84457 -23.33314)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'residencial-europark'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Residencial Mantovani', 'residencial-mantovani', 'sp-tatui-residencial-mantovani', true, 70)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86716 -23.36218,-47.86635 -23.35981,-47.86544 -23.35937,-47.8647 -23.36147,-47.86519 -23.364,-47.86722 -23.36405,-47.86725 -23.36566,-47.86781 -23.36565,-47.86786 -23.36668,-47.86854 -23.36649,-47.86851 -23.36589,-47.86937 -23.36587,-47.86918 -23.36411,-47.86946 -23.36399,-47.86743 -23.36296,-47.86716 -23.36218)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'residencial-mantovani'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Residencial São Marcos', 'residencial-sao-marcos', 'sp-tatui-residencial-sao-marcos', true, 71)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.79129 -23.37979,-47.79544 -23.37486,-47.7905 -23.37444,-47.78804 -23.37753,-47.79129 -23.37979)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'residencial-sao-marcos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Sabesp', 'sabesp', 'sp-tatui-sabesp', true, 72)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86411 -23.35956,-47.86341 -23.36077,-47.8647 -23.36147,-47.86507 -23.36049,-47.86544 -23.35937,-47.86451 -23.35887,-47.86411 -23.35956)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'sabesp'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'San Marino', 'san-marino', 'sp-tatui-san-marino', true, 73)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84912 -23.36228,-47.84882 -23.36285,-47.85044 -23.36371,-47.85322 -23.36331,-47.85323 -23.36284,-47.85171 -23.36196,-47.85022 -23.35968,-47.84912 -23.36228)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'san-marino'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'São Conrado', 'sao-conrado', 'sp-tatui-sao-conrado', true, 74)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.83075 -23.35661,-47.82975 -23.35198,-47.82872 -23.35222,-47.82938 -23.35507,-47.82745 -23.35549,-47.82938 -23.36004,-47.82974 -23.35992,-47.83046 -23.35979,-47.83072 -23.36038,-47.83154 -23.36014,-47.83075 -23.35661)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'sao-conrado'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vale da Lua', 'vale-da-lua', 'sp-tatui-vale-da-lua', true, 75)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.83687 -23.36514,-47.83982 -23.36282,-47.84011 -23.36311,-47.84042 -23.36289,-47.83792 -23.36024,-47.83722 -23.36081,-47.83481 -23.36274,-47.83687 -23.36514)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vale-da-lua'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vale dos Lagos', 'vale-dos-lagos', 'sp-tatui-vale-dos-lagos', true, 76)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.8954 -23.36012,-47.89763 -23.36151,-47.90068 -23.36443,-47.90223 -23.36535,-47.9108 -23.36815,-47.91184 -23.36621,-47.91288 -23.36731,-47.91593 -23.36876,-47.91702 -23.36872,-47.91767 -23.36777,-47.91349 -23.36577,-47.91393 -23.36297,-47.91215 -23.36216,-47.9107 -23.35944,-47.90841 -23.35987,-47.90162 -23.35912,-47.8954 -23.36012)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vale-dos-lagos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila Angélica', 'vila-angelica', 'sp-tatui-vila-angelica', true, 77)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86646 -23.32979,-47.86687 -23.32943,-47.86532 -23.32469,-47.86366 -23.32501,-47.86218 -23.32589,-47.86142 -23.3266,-47.86167 -23.32672,-47.86397 -23.33117,-47.86069 -23.33417,-47.86097 -23.33484,-47.86646 -23.32979)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-angelica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila Bandeirantes', 'vila-bandeirantes', 'sp-tatui-vila-bandeirantes', true, 78)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85418 -23.33807,-47.85877 -23.33714,-47.86057 -23.33721,-47.85779 -23.33632,-47.85386 -23.33383,-47.85235 -23.33996,-47.85303 -23.33961,-47.85418 -23.33807)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-bandeirantes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila Bela Vista', 'vila-bela-vista', 'sp-tatui-vila-bela-vista', true, 79)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85359 -23.33485,-47.85386 -23.33383,-47.85097 -23.33234,-47.85082 -23.334,-47.85072 -23.33609,-47.85322 -23.33636,-47.85359 -23.33485)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-bela-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila Brasil', 'vila-brasil', 'sp-tatui-vila-brasil', true, 80)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86556 -23.34818,-47.86559 -23.34747,-47.86677 -23.34611,-47.86554 -23.34585,-47.86519 -23.34531,-47.86251 -23.34484,-47.86122 -23.34594,-47.8614 -23.34625,-47.86088 -23.34655,-47.86253 -23.34828,-47.86271 -23.34782,-47.86573 -23.34868,-47.86556 -23.34818)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-brasil'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila Doutor Laurindo', 'vila-doutor-laurindo', 'sp-tatui-vila-doutor-laurindo', true, 81)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.83475 -23.34992,-47.8387 -23.34899,-47.83911 -23.34319,-47.83774 -23.34312,-47.8368 -23.34015,-47.83456 -23.34041,-47.83356 -23.34141,-47.83047 -23.34329,-47.82923 -23.34351,-47.82944 -23.34387,-47.83028 -23.34368,-47.83022 -23.34748,-47.82929 -23.34745,-47.82998 -23.34769,-47.82977 -23.34825,-47.83041 -23.34846,-47.8297 -23.34847,-47.82953 -23.34901,-47.83452 -23.35016,-47.83475 -23.34992)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-doutor-laurindo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila Esperança', 'vila-esperanca', 'sp-tatui-vila-esperanca', true, 82)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85713 -23.34276,-47.85991 -23.34224,-47.85961 -23.34123,-47.85863 -23.34106,-47.85541 -23.34071,-47.85484 -23.34109,-47.85526 -23.34159,-47.854 -23.34251,-47.85518 -23.34394,-47.85713 -23.34276)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-esperanca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila Ezequiel', 'vila-ezequiel', 'sp-tatui-vila-ezequiel', true, 83)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84741 -23.36465,-47.84676 -23.36521,-47.84756 -23.36624,-47.84894 -23.36504,-47.84872 -23.36469,-47.84787 -23.36422,-47.84741 -23.36465)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-ezequiel'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila Juca Menezes', 'vila-juca-menezes', 'sp-tatui-vila-juca-menezes', true, 84)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85251 -23.36062,-47.8531 -23.3605,-47.85272 -23.35907,-47.85315 -23.35711,-47.85231 -23.35683,-47.85155 -23.35934,-47.85039 -23.35923,-47.85022 -23.35968,-47.85088 -23.36092,-47.85251 -23.36062)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-juca-menezes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila Minghini', 'vila-minghini', 'sp-tatui-vila-minghini', true, 85)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84143 -23.35201,-47.8424 -23.35075,-47.83817 -23.35052,-47.83683 -23.35093,-47.8382 -23.35221,-47.84037 -23.35341,-47.84143 -23.35201)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-minghini'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila Nova Esperança', 'vila-nova-esperanca', 'sp-tatui-vila-nova-esperanca', true, 86)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85464 -23.34206,-47.85526 -23.34159,-47.85464 -23.34086,-47.85242 -23.34148,-47.85157 -23.34214,-47.85194 -23.34268,-47.85218 -23.3436,-47.85345 -23.34494,-47.85518 -23.34394,-47.854 -23.34251,-47.85464 -23.34206)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-nova-esperanca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila Parque Santa Maria', 'vila-parque-santa-maria', 'sp-tatui-vila-parque-santa-maria', true, 87)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.83022 -23.34646,-47.83028 -23.34368,-47.82944 -23.34387,-47.82923 -23.34351,-47.82758 -23.34446,-47.82465 -23.34348,-47.82183 -23.34424,-47.82148 -23.34505,-47.82249 -23.34521,-47.82327 -23.34404,-47.82462 -23.34391,-47.82546 -23.34424,-47.82466 -23.34593,-47.827 -23.34737,-47.82977 -23.34825,-47.82998 -23.34769,-47.82929 -23.34745,-47.83022 -23.34748,-47.83022 -23.34646)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-parque-santa-maria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila Paulina', 'vila-paulina', 'sp-tatui-vila-paulina', true, 88)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.87342 -23.35771,-47.87078 -23.3567,-47.86986 -23.35822,-47.87048 -23.35855,-47.86954 -23.36008,-47.87294 -23.36127,-47.87393 -23.36159,-47.87465 -23.35816,-47.87342 -23.35771)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-paulina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila Primavera', 'vila-primavera', 'sp-tatui-vila-primavera', true, 89)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84037 -23.35341,-47.8382 -23.35221,-47.83954 -23.35533,-47.84089 -23.35652,-47.84239 -23.35698,-47.84488 -23.35686,-47.84617 -23.35471,-47.84143 -23.35201,-47.84037 -23.35341)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-primavera'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila Santa Adélia', 'vila-santa-adelia', 'sp-tatui-vila-santa-adelia', true, 90)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85308 -23.33697,-47.85322 -23.33636,-47.85072 -23.33609,-47.85071 -23.33791,-47.85128 -23.33795,-47.85083 -23.34044,-47.85235 -23.33996,-47.85308 -23.33697)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-santa-adelia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila Santa Helena', 'vila-santa-helena', 'sp-tatui-vila-santa-helena', true, 91)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84676 -23.35505,-47.84697 -23.35467,-47.84251 -23.35211,-47.8417 -23.35165,-47.84143 -23.35201,-47.84617 -23.35471,-47.84488 -23.3568,-47.84626 -23.35682,-47.84878 -23.35763,-47.85022 -23.35968,-47.85101 -23.35765,-47.8497 -23.35648,-47.84768 -23.35579,-47.84676 -23.35505)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-santa-helena'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila Santa Luzia', 'vila-santa-luzia', 'sp-tatui-vila-santa-luzia', true, 92)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.83706 -23.35301,-47.83636 -23.35295,-47.83509 -23.35453,-47.83603 -23.35548,-47.83626 -23.35569,-47.83809 -23.35343,-47.83774 -23.35257,-47.83706 -23.35301)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-santa-luzia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila São Cristóvão', 'vila-sao-cristovao', 'sp-tatui-vila-sao-cristovao', true, 93)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85807 -23.33995,-47.86112 -23.33734,-47.8669 -23.33854,-47.86642 -23.33614,-47.8675 -23.33544,-47.86553 -23.33092,-47.85992 -23.33576,-47.85798 -23.33641,-47.86056 -23.33727,-47.85852 -23.3372,-47.85429 -23.33802,-47.85339 -23.33913,-47.85484 -23.34109,-47.85544 -23.34071,-47.85826 -23.34104,-47.85807 -23.33995)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-sao-cristovao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila São Lázaro', 'vila-sao-lazaro', 'sp-tatui-vila-sao-lazaro', true, 94)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84748 -23.36277,-47.84619 -23.36371,-47.84741 -23.36465,-47.84787 -23.36422,-47.84866 -23.36458,-47.84856 -23.36364,-47.84912 -23.36228,-47.84846 -23.36202,-47.84748 -23.36277)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-sao-lazaro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila São Paulo', 'vila-sao-paulo', 'sp-tatui-vila-sao-paulo', true, 95)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85875 -23.34606,-47.85748 -23.34508,-47.85612 -23.34744,-47.85887 -23.34876,-47.8612 -23.35042,-47.86358 -23.35084,-47.86437 -23.35139,-47.86455 -23.35097,-47.86097 -23.34988,-47.85921 -23.34863,-47.86046 -23.34737,-47.86051 -23.34679,-47.8614 -23.34625,-47.86084 -23.34548,-47.85923 -23.34635,-47.85875 -23.34606)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-sao-paulo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Vila Vicente Correa', 'vila-vicente-correa', 'sp-tatui-vila-vicente-correa', true, 96)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85533 -23.35828,-47.85511 -23.35706,-47.85366 -23.35635,-47.85308 -23.35721,-47.85272 -23.35907,-47.8531 -23.3605,-47.85648 -23.35974,-47.85724 -23.36039,-47.85568 -23.35818,-47.85533 -23.35828)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'vila-vicente-correa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Village Engenheiro Campos', 'village-engenheiro-campos', 'sp-tatui-village-engenheiro-campos', true, 97)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86253 -23.34828,-47.86159 -23.35004,-47.86463 -23.35102,-47.86569 -23.34927,-47.86573 -23.34868,-47.86271 -23.34782,-47.86253 -23.34828)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'village-engenheiro-campos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Tatuí', 'tatui', 'Village Vitória', 'village-vitoria', 'sp-tatui-village-vitoria', true, 98)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'tatui', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.86313 -23.35709,-47.865 -23.35811,-47.86583 -23.3568,-47.86602 -23.35592,-47.86449 -23.35583,-47.86436 -23.35671,-47.86336 -23.35651,-47.86313 -23.35709)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'tatui' AND n.slug = 'village-vitoria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Taubaté (3554102) — 23 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'taubate', 'Taubaté', '/maps/sp-taubate.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Água Quente', 'agua-quente', 'sp-taubate-agua-quente', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.53692 -23.00837,-45.53995 -23.00457,-45.54002 -23.00389,-45.54095 -23.00309,-45.54122 -23.00338,-45.54223 -23.00285,-45.54488 -23.0052,-45.54525 -23.00444,-45.54618 -23.00395,-45.54539 -23.00307,-45.54611 -23.00219,-45.54538 -22.99845,-45.53451 -22.99338,-45.52798 -22.99051,-45.52749 -22.99241,-45.52745 -23.00393,-45.52592 -23.00841,-45.52505 -23.00915,-45.52523 -23.01066,-45.52554 -23.01068,-45.52473 -23.01253,-45.52717 -23.0128,-45.53437 -23.0104,-45.53678 -23.00902,-45.53692 -23.00837)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'agua-quente'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Alto de São João', 'alto-de-sao-joao', 'sp-taubate-alto-de-sao-joao', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.55014 -23.02871,-45.54731 -23.02763,-45.54635 -23.02943,-45.55698 -23.03683,-45.55697 -23.03379,-45.55676 -23.03204,-45.55409 -23.03004,-45.5531 -23.02793,-45.55186 -23.0268,-45.55014 -23.02871)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'alto-de-sao-joao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Alto de São Pedro', 'alto-de-sao-pedro', 'sp-taubate-alto-de-sao-pedro', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.54631 -23.03645,-45.54743 -23.03684,-45.54792 -23.0357,-45.55089 -23.03268,-45.53758 -23.0231,-45.53759 -23.02373,-45.54006 -23.02688,-45.54084 -23.02947,-45.54076 -23.03336,-45.54254 -23.03528,-45.54267 -23.03618,-45.54566 -23.03727,-45.54631 -23.03645)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'alto-de-sao-pedro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Areão', 'areao', 'sp-taubate-areao', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.56026 -23.01396,-45.56323 -23.01087,-45.56525 -23.0113,-45.56637 -23.01006,-45.56657 -23.00728,-45.56708 -23.00718,-45.56685 -23.00515,-45.56734 -23.00288,-45.56728 -23.00052,-45.56819 -22.99813,-45.56757 -22.99793,-45.56818 -22.99714,-45.56938 -22.99686,-45.57115 -22.99555,-45.57284 -22.99344,-45.57298 -22.99066,-45.57195 -22.99099,-45.57004 -22.98725,-45.56566 -22.98931,-45.54584 -22.99866,-45.54538 -22.99845,-45.54611 -23.00219,-45.54539 -23.00307,-45.54618 -23.00395,-45.54525 -23.00444,-45.54488 -23.0052,-45.55046 -23.01102,-45.55181 -23.01358,-45.55327 -23.01362,-45.55336 -23.01198,-45.55506 -23.01297,-45.55599 -23.0149,-45.55789 -23.01643,-45.56026 -23.01396)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'areao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Barranco', 'barranco', 'sp-taubate-barranco', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.57904 -23.02898,-45.57991 -23.03033,-45.57984 -23.03183,-45.5834 -23.03395,-45.58441 -23.03051,-45.58493 -23.03006,-45.58862 -23.03176,-45.59204 -23.0318,-45.59393 -23.03238,-45.59529 -23.03207,-45.59693 -23.02903,-45.59632 -23.02904,-45.59676 -23.02784,-45.5977 -23.02651,-45.59666 -23.0259,-45.5969 -23.02353,-45.59929 -23.01942,-45.59701 -23.0177,-45.59769 -23.01558,-45.59652 -23.01288,-45.59338 -23.01059,-45.59583 -23.00731,-45.59462 -23.00637,-45.59412 -23.00545,-45.59325 -23.00356,-45.59313 -23.00183,-45.58929 -22.99941,-45.58881 -22.99806,-45.58482 -22.99515,-45.58427 -22.99549,-45.58461 -22.9983,-45.58369 -22.9989,-45.58316 -23.00047,-45.58293 -23.0002,-45.58362 -22.99761,-45.58301 -22.99762,-45.58287 -22.99504,-45.58205 -22.99325,-45.57997 -22.99135,-45.5778 -22.99009,-45.57727 -22.98919,-45.57741 -22.9886,-45.57004 -22.98725,-45.57195 -22.99099,-45.57298 -22.99066,-45.57284 -22.99344,-45.57204 -22.99442,-45.57115 -22.99555,-45.56938 -22.99686,-45.56818 -22.99714,-45.56757 -22.99793,-45.56819 -22.99813,-45.56728 -23.00052,-45.56734 -23.00288,-45.56685 -23.00515,-45.56708 -23.00718,-45.56657 -23.00728,-45.56637 -23.01006,-45.56528 -23.01125,-45.56757 -23.012,-45.5703 -23.01229,-45.57266 -23.0093,-45.575 -23.01081,-45.57718 -23.01124,-45.57571 -23.01431,-45.57691 -23.01486,-45.57797 -23.01344,-45.5803 -23.01313,-45.57959 -23.01577,-45.57976 -23.01778,-45.58024 -23.01865,-45.57998 -23.01911,-45.58023 -23.01997,-45.58126 -23.02092,-45.57977 -23.02424,-45.58159 -23.02546,-45.57926 -23.02693,-45.57888 -23.0279,-45.57904 -23.02898)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'barranco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Belém', 'belem', 'sp-taubate-belem', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.55704 -23.05182,-45.55747 -23.05115,-45.55757 -23.04985,-45.55804 -23.04998,-45.55839 -23.04864,-45.5592 -23.04871,-45.55957 -23.04779,-45.55915 -23.04761,-45.55938 -23.04708,-45.55988 -23.04715,-45.56015 -23.04662,-45.5591 -23.04344,-45.56 -23.04389,-45.56036 -23.04291,-45.5619 -23.04237,-45.56282 -23.03939,-45.55698 -23.03683,-45.55665 -23.0377,-45.55577 -23.03768,-45.55481 -23.03827,-45.55121 -23.04087,-45.55153 -23.04116,-45.54988 -23.04077,-45.54928 -23.04279,-45.54999 -23.04328,-45.55034 -23.04334,-45.55002 -23.04566,-45.54657 -23.05142,-45.54772 -23.05505,-45.54852 -23.05559,-45.54867 -23.05728,-45.54813 -23.05994,-45.54959 -23.06273,-45.55008 -23.06187,-45.55088 -23.06171,-45.55071 -23.06086,-45.55155 -23.05967,-45.55263 -23.06077,-45.55466 -23.06194,-45.55565 -23.06169,-45.55585 -23.06114,-45.55649 -23.06128,-45.55769 -23.06067,-45.55834 -23.05562,-45.55946 -23.05255,-45.55778 -23.05238,-45.55704 -23.05182)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'belem'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Caixa d''Água', 'caixa-d-agua', 'sp-taubate-caixa-d-agua', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.56469 -23.05646,-45.56709 -23.05613,-45.56896 -23.05649,-45.56994 -23.0545,-45.57105 -23.05598,-45.57135 -23.05579,-45.57197 -23.05479,-45.57155 -23.05454,-45.57743 -23.04798,-45.57795 -23.04806,-45.57843 -23.04341,-45.56282 -23.03939,-45.56175 -23.04228,-45.56218 -23.04242,-45.56204 -23.0428,-45.56068 -23.0434,-45.56087 -23.04372,-45.56164 -23.0435,-45.56303 -23.04461,-45.56286 -23.04545,-45.56234 -23.04643,-45.55967 -23.04494,-45.56015 -23.04662,-45.55988 -23.04715,-45.55938 -23.04708,-45.55915 -23.04761,-45.55957 -23.04779,-45.5592 -23.04871,-45.55839 -23.04864,-45.55804 -23.04998,-45.55757 -23.04985,-45.55747 -23.05115,-45.55704 -23.05182,-45.55778 -23.05238,-45.55946 -23.05255,-45.55834 -23.05562,-45.55779 -23.06042,-45.55734 -23.061,-45.55571 -23.06124,-45.55591 -23.06297,-45.55759 -23.06284,-45.55972 -23.06331,-45.55983 -23.06101,-45.56286 -23.05952,-45.56338 -23.05896,-45.56385 -23.05664,-45.56469 -23.05646)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'caixa-d-agua'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Cataguá', 'catagua', 'sp-taubate-catagua', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.55398 -23.08651,-45.56304 -23.08374,-45.56338 -23.08202,-45.56414 -23.08069,-45.56821 -23.07781,-45.56863 -23.07498,-45.57178 -23.0715,-45.57175 -23.07113,-45.57113 -23.07111,-45.57181 -23.06888,-45.5717 -23.06763,-45.57071 -23.06558,-45.57057 -23.06386,-45.5727 -23.06347,-45.5714 -23.06181,-45.57205 -23.06152,-45.57258 -23.06081,-45.57236 -23.06035,-45.57342 -23.05916,-45.57253 -23.05861,-45.57179 -23.05696,-45.56994 -23.0545,-45.56896 -23.05649,-45.56709 -23.05613,-45.56385 -23.05664,-45.56338 -23.05896,-45.55983 -23.06101,-45.55961 -23.06292,-45.55972 -23.06331,-45.55621 -23.0628,-45.55606 -23.06316,-45.55685 -23.06496,-45.55638 -23.06788,-45.55523 -23.06917,-45.55303 -23.07057,-45.5525 -23.07214,-45.54987 -23.07577,-45.54688 -23.08193,-45.5441 -23.08273,-45.54327 -23.08472,-45.54317 -23.08551,-45.55656 -23.09189,-45.55546 -23.09071,-45.55413 -23.08824,-45.55398 -23.08651)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'catagua'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Cavarucanguera', 'cavarucanguera', 'sp-taubate-cavarucanguera', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.53692 -23.00837,-45.53678 -23.00902,-45.53437 -23.0104,-45.52717 -23.0128,-45.52473 -23.01253,-45.52471 -23.01389,-45.54635 -23.02943,-45.54883 -23.02349,-45.54853 -23.02256,-45.54892 -23.02124,-45.54855 -23.01868,-45.54734 -23.01624,-45.54679 -23.01563,-45.54688 -23.01493,-45.55025 -23.01352,-45.54867 -23.00931,-45.54339 -23.00365,-45.54304 -23.00394,-45.5405 -23.00389,-45.53692 -23.00837)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'cavarucanguera'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Centro', 'centro', 'sp-taubate-centro', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.54837 -23.01831,-45.5489 -23.02081,-45.54853 -23.02256,-45.54883 -23.02349,-45.54694 -23.02746,-45.55014 -23.02871,-45.55186 -23.0268,-45.5531 -23.02793,-45.55409 -23.03004,-45.55676 -23.03204,-45.55698 -23.03683,-45.5583 -23.03754,-45.56453 -23.03989,-45.56479 -23.03856,-45.56444 -23.03599,-45.56482 -23.03468,-45.56625 -23.0329,-45.56947 -23.03076,-45.5703 -23.02931,-45.57193 -23.02716,-45.56892 -23.02552,-45.55817 -23.02123,-45.55392 -23.01878,-45.55257 -23.01663,-45.55097 -23.01173,-45.54706 -23.00747,-45.54877 -23.00947,-45.55025 -23.01352,-45.54688 -23.01493,-45.54679 -23.01563,-45.54837 -23.01831)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Estiva', 'estiva', 'sp-taubate-estiva', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.57631 -23.02424,-45.57986 -23.02443,-45.58126 -23.02092,-45.58023 -23.01997,-45.57998 -23.01911,-45.58024 -23.01865,-45.57976 -23.01778,-45.57959 -23.01577,-45.5803 -23.01313,-45.57797 -23.01344,-45.57691 -23.01486,-45.57571 -23.01431,-45.57688 -23.01197,-45.57718 -23.01124,-45.575 -23.01081,-45.57253 -23.00932,-45.56777 -23.01537,-45.56849 -23.01658,-45.56738 -23.01751,-45.56684 -23.01749,-45.56699 -23.01887,-45.56599 -23.01933,-45.56706 -23.02037,-45.56687 -23.02178,-45.56536 -23.02317,-45.56491 -23.02407,-45.56898 -23.02554,-45.57631 -23.02424)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'estiva'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Imaculada Conceição', 'imaculada-conceicao', 'sp-taubate-imaculada-conceicao', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.54988 -23.04077,-45.55153 -23.04116,-45.55121 -23.04087,-45.55481 -23.03827,-45.55577 -23.03768,-45.55665 -23.0377,-45.55698 -23.03683,-45.55089 -23.03268,-45.54792 -23.0357,-45.54743 -23.03684,-45.54631 -23.03645,-45.54592 -23.03724,-45.54429 -23.03696,-45.54263 -23.03614,-45.54243 -23.03712,-45.54192 -23.03759,-45.54281 -23.03883,-45.5428 -23.04074,-45.54366 -23.0447,-45.54442 -23.0468,-45.54546 -23.04698,-45.54549 -23.04873,-45.54794 -23.04942,-45.54991 -23.04591,-45.55034 -23.04334,-45.54952 -23.04312,-45.54927 -23.04263,-45.54988 -23.04077)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'imaculada-conceicao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Independência', 'independencia', 'sp-taubate-independencia', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.57331 -23.04212,-45.5925 -23.04704,-45.59833 -23.04894,-45.60011 -23.04785,-45.60138 -23.04639,-45.60096 -23.04438,-45.59419 -23.04035,-45.59731 -23.03812,-45.59781 -23.03627,-45.59815 -23.03329,-45.59741 -23.03158,-45.59673 -23.03112,-45.59665 -23.02951,-45.59534 -23.03202,-45.59403 -23.03238,-45.59204 -23.0318,-45.58862 -23.03176,-45.58493 -23.03006,-45.58441 -23.03051,-45.5834 -23.03395,-45.57193 -23.02716,-45.56947 -23.03076,-45.56638 -23.03281,-45.56938 -23.03478,-45.5731 -23.03624,-45.5713 -23.04162,-45.57331 -23.04212)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'independencia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Itaim', 'itaim', 'sp-taubate-itaim', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.52923 -23.04605,-45.53221 -23.04753,-45.53401 -23.04932,-45.53514 -23.04868,-45.53338 -23.04696,-45.53312 -23.04506,-45.53196 -23.04498,-45.53112 -23.04585,-45.53018 -23.04532,-45.53118 -23.04351,-45.53056 -23.04306,-45.5298 -23.04314,-45.52945 -23.04198,-45.52916 -23.04202,-45.53107 -23.04015,-45.5328 -23.03954,-45.53484 -23.03672,-45.53761 -23.04031,-45.53941 -23.03923,-45.54002 -23.04001,-45.54195 -23.03995,-45.54144 -23.03928,-45.5419 -23.03874,-45.54131 -23.03798,-45.54243 -23.03712,-45.54263 -23.03554,-45.54076 -23.03336,-45.54084 -23.02947,-45.54046 -23.02768,-45.53759 -23.02373,-45.53758 -23.0231,-45.52157 -23.01165,-45.52133 -23.01228,-45.51843 -23.01016,-45.51582 -23.00962,-45.51569 -23.02312,-45.51769 -23.02546,-45.51692 -23.02572,-45.51517 -23.02758,-45.51421 -23.02808,-45.51018 -23.02959,-45.50858 -23.02916,-45.50807 -23.02974,-45.50795 -23.03077,-45.50733 -23.03094,-45.50762 -23.03287,-45.50731 -23.03358,-45.5063 -23.0343,-45.50655 -23.03482,-45.50587 -23.03527,-45.50613 -23.03602,-45.50713 -23.03619,-45.50641 -23.0367,-45.50729 -23.0369,-45.50698 -23.03768,-45.50752 -23.03815,-45.50745 -23.03896,-45.50788 -23.03941,-45.50749 -23.04192,-45.50782 -23.04277,-45.50701 -23.04463,-45.50818 -23.04524,-45.51289 -23.04455,-45.51403 -23.04651,-45.51439 -23.04537,-45.51594 -23.04685,-45.51537 -23.04708,-45.51573 -23.04744,-45.51618 -23.04718,-45.51828 -23.04982,-45.52575 -23.0561,-45.52729 -23.05232,-45.52826 -23.05142,-45.52982 -23.04863,-45.52923 -23.04605)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'itaim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Itapecerica', 'itapecerica', 'sp-taubate-itapecerica', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.5368 -23.08033,-45.53692 -23.08064,-45.53781 -23.08055,-45.54055 -23.07994,-45.5411 -23.07874,-45.54375 -23.07547,-45.54417 -23.07441,-45.54409 -23.07328,-45.5488 -23.06895,-45.54928 -23.06914,-45.54957 -23.06855,-45.55212 -23.06971,-45.55301 -23.07066,-45.55523 -23.06917,-45.55638 -23.06788,-45.55684 -23.06464,-45.55574 -23.06267,-45.55565 -23.06169,-45.55433 -23.06182,-45.55155 -23.05967,-45.55071 -23.06086,-45.55088 -23.06171,-45.55008 -23.06187,-45.54959 -23.06273,-45.54842 -23.06096,-45.54813 -23.05994,-45.54867 -23.05728,-45.54852 -23.05559,-45.54772 -23.05505,-45.54657 -23.0517,-45.5467 -23.05089,-45.54794 -23.04942,-45.54664 -23.04882,-45.54549 -23.04873,-45.54581 -23.04931,-45.54568 -23.05036,-45.54384 -23.05214,-45.5455 -23.05375,-45.54602 -23.05665,-45.54486 -23.05893,-45.54265 -23.05713,-45.54024 -23.04934,-45.53878 -23.04774,-45.53659 -23.04786,-45.53401 -23.04932,-45.53221 -23.04753,-45.52923 -23.04605,-45.52982 -23.04863,-45.52826 -23.05142,-45.52729 -23.05232,-45.52575 -23.0561,-45.52563 -23.05756,-45.52457 -23.05865,-45.52446 -23.05955,-45.52383 -23.06005,-45.52376 -23.06147,-45.52295 -23.06256,-45.52189 -23.06683,-45.52414 -23.0689,-45.52529 -23.07081,-45.52651 -23.07447,-45.52715 -23.07968,-45.52839 -23.08059,-45.52887 -23.08155,-45.53404 -23.08042,-45.5368 -23.08033)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'itapecerica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Lavadouro de Areia', 'lavadouro-de-areia', 'sp-taubate-lavadouro-de-areia', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.57474 -23.02457,-45.56898 -23.02554,-45.57984 -23.03183,-45.57991 -23.03033,-45.57904 -23.02898,-45.57888 -23.0279,-45.57926 -23.02693,-45.58156 -23.0256,-45.58143 -23.02511,-45.57973 -23.02441,-45.5757 -23.02421,-45.57474 -23.02457)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'lavadouro-de-areia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Monção', 'moncao', 'sp-taubate-moncao', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.55761 -23.01621,-45.55599 -23.0149,-45.55506 -23.01297,-45.55336 -23.01198,-45.55327 -23.01362,-45.55181 -23.01358,-45.55257 -23.01663,-45.55365 -23.01846,-45.55504 -23.01969,-45.55817 -23.02123,-45.56491 -23.02407,-45.56536 -23.02317,-45.56672 -23.02209,-45.56706 -23.02074,-45.56599 -23.01933,-45.56699 -23.01887,-45.56684 -23.01749,-45.56738 -23.01751,-45.56849 -23.01658,-45.56777 -23.01537,-45.57027 -23.01226,-45.56757 -23.012,-45.56323 -23.01087,-45.55789 -23.01643,-45.55761 -23.01621)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'moncao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Pinhão', 'pinhao', 'sp-taubate-pinhao', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.61049 -23.01045,-45.60952 -23.00911,-45.60811 -23.00887,-45.60237 -23.0112,-45.60244 -23.0102,-45.60207 -23.00987,-45.59683 -23.00989,-45.59448 -23.00895,-45.59338 -23.01059,-45.59652 -23.01288,-45.59769 -23.01558,-45.59701 -23.0177,-45.59929 -23.01942,-45.59682 -23.02384,-45.59666 -23.0259,-45.59787 -23.02652,-45.60409 -23.02723,-45.60929 -23.02723,-45.61431 -23.02784,-45.61462 -23.02754,-45.61694 -23.02767,-45.61718 -23.02392,-45.62075 -23.01991,-45.61897 -23.01779,-45.61737 -23.01689,-45.61773 -23.01602,-45.61521 -23.01505,-45.61137 -23.0113,-45.61106 -23.01038,-45.61049 -23.01045)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'pinhao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Piracangaguá', 'piracangagua', 'sp-taubate-piracangagua', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.60174 -23.08778,-45.60469 -23.09066,-45.60978 -23.09221,-45.61224 -23.0934,-45.61759 -23.09429,-45.62005 -23.09535,-45.62641 -23.09909,-45.62971 -23.1004,-45.63477 -23.09374,-45.63617 -23.08995,-45.63183 -23.08719,-45.63175 -23.08362,-45.63096 -23.08131,-45.6314 -23.08079,-45.63252 -23.0807,-45.63403 -23.07986,-45.63536 -23.07798,-45.63569 -23.07658,-45.63749 -23.07452,-45.6383 -23.06631,-45.63984 -23.06312,-45.64115 -23.06177,-45.64477 -23.06077,-45.64997 -23.05366,-45.64478 -23.04953,-45.64472 -23.04654,-45.64261 -23.04505,-45.64192 -23.04256,-45.63945 -23.04042,-45.63774 -23.03623,-45.63651 -23.03525,-45.63542 -23.03369,-45.63486 -23.02866,-45.63083 -23.03509,-45.63128 -23.03751,-45.63176 -23.03804,-45.6276 -23.03583,-45.627 -23.03462,-45.62712 -23.03205,-45.62626 -23.03109,-45.62264 -23.03069,-45.62135 -23.031,-45.61959 -23.03082,-45.61956 -23.03043,-45.61685 -23.02948,-45.61362 -23.02755,-45.60409 -23.02723,-45.60164 -23.0268,-45.59771 -23.02648,-45.59676 -23.02784,-45.59632 -23.02904,-45.59694 -23.02898,-45.59652 -23.03002,-45.59673 -23.03112,-45.59741 -23.03158,-45.59806 -23.03293,-45.59794 -23.03566,-45.59731 -23.03812,-45.59419 -23.04035,-45.60096 -23.04438,-45.60138 -23.04639,-45.60011 -23.04785,-45.59833 -23.04894,-45.60294 -23.05089,-45.60184 -23.05148,-45.6012 -23.05262,-45.60022 -23.05222,-45.59936 -23.05299,-45.59722 -23.05228,-45.59586 -23.05317,-45.59414 -23.05742,-45.5923 -23.05972,-45.58931 -23.05791,-45.58732 -23.05979,-45.58425 -23.05805,-45.58342 -23.05836,-45.58204 -23.06009,-45.57879 -23.05732,-45.58009 -23.05579,-45.57868 -23.05496,-45.57468 -23.06116,-45.57289 -23.06318,-45.57307 -23.06515,-45.57277 -23.06586,-45.57325 -23.06715,-45.57286 -23.06912,-45.57178 -23.0715,-45.56863 -23.07498,-45.56821 -23.07781,-45.56841 -23.07897,-45.56926 -23.07956,-45.56976 -23.0805,-45.57044 -23.0835,-45.57324 -23.08833,-45.57253 -23.09032,-45.57278 -23.09232,-45.57481 -23.09268,-45.5789 -23.09231,-45.58146 -23.09288,-45.58168 -23.09252,-45.59043 -23.09053,-45.59486 -23.08868,-45.59545 -23.08935,-45.59681 -23.08925,-45.59888 -23.08824,-45.60174 -23.08778)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'piracangagua'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Quiririm', 'quiririm', 'sp-taubate-quiririm', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.62819 -23.02502,-45.62309 -23.02319,-45.6222 -23.02245,-45.62075 -23.01991,-45.61718 -23.02392,-45.61694 -23.02767,-45.61431 -23.02773,-45.61685 -23.02948,-45.61956 -23.03043,-45.61959 -23.03082,-45.62135 -23.031,-45.62264 -23.03069,-45.62626 -23.03109,-45.62712 -23.03205,-45.62699 -23.03354,-45.627 -23.03462,-45.6276 -23.03583,-45.63176 -23.03804,-45.63128 -23.03751,-45.63083 -23.03509,-45.63574 -23.02714,-45.63654 -23.02225,-45.63753 -23.02009,-45.63263 -23.02509,-45.63123 -23.0254,-45.62819 -23.02502)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'quiririm'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Santa Luzia', 'santa-luzia', 'sp-taubate-santa-luzia', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.56482 -23.03468,-45.56444 -23.03599,-45.56479 -23.03856,-45.56453 -23.03989,-45.5713 -23.04162,-45.5731 -23.0363,-45.56938 -23.03478,-45.56638 -23.03281,-45.56482 -23.03468)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'santa-luzia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'São Gonçalo', 'sao-goncalo', 'sp-taubate-sao-goncalo', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.58425 -23.05805,-45.58732 -23.05979,-45.58931 -23.05791,-45.5923 -23.05972,-45.59414 -23.05742,-45.59586 -23.05317,-45.59722 -23.05228,-45.59936 -23.05299,-45.60022 -23.05222,-45.6012 -23.05262,-45.60184 -23.05148,-45.60299 -23.0508,-45.5925 -23.04704,-45.57939 -23.04366,-45.57843 -23.04341,-45.57795 -23.04806,-45.57743 -23.04798,-45.5737 -23.05215,-45.58009 -23.05579,-45.57879 -23.05732,-45.58204 -23.06009,-45.58342 -23.05836,-45.58425 -23.05805)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'sao-goncalo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Taubaté', 'taubate', 'Una', 'una', 'sp-taubate-una', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'taubate', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.5249 -23.01361,-45.5248 -23.01219,-45.52554 -23.01068,-45.52523 -23.01066,-45.52505 -23.00915,-45.52592 -23.00841,-45.52745 -23.00393,-45.52749 -22.99241,-45.52822 -22.99037,-45.51777 -22.98554,-45.51413 -22.99253,-45.51252 -23.00027,-45.51212 -23.00293,-45.51243 -23.00361,-45.51233 -23.0058,-45.51198 -23.006,-45.50055 -23.00035,-45.49651 -23.01307,-45.50125 -23.0184,-45.50895 -23.02832,-45.50732 -23.02953,-45.50764 -23.02999,-45.50734 -23.03091,-45.50795 -23.03077,-45.50807 -23.02974,-45.50858 -23.02916,-45.51018 -23.02959,-45.51421 -23.02808,-45.51517 -23.02758,-45.51692 -23.02572,-45.51769 -23.02546,-45.51569 -23.02312,-45.51582 -23.00962,-45.51843 -23.01016,-45.5207 -23.01198,-45.52133 -23.01228,-45.52157 -23.01165,-45.52471 -23.01389,-45.5249 -23.01361)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'taubate' AND n.slug = 'una'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Ubatuba (3555406) — 65 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'ubatuba', 'Ubatuba', '/maps/sp-ubatuba.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Acaraú', 'acarau', 'sp-ubatuba-acarau', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.06196 -23.45967,-45.05983 -23.45648,-45.05889 -23.45683,-45.05638 -23.45899,-45.05557 -23.45926,-45.05494 -23.45902,-45.05433 -23.4605,-45.05597 -23.46067,-45.05661 -23.46156,-45.05729 -23.46157,-45.05963 -23.4629,-45.06095 -23.4646,-45.06358 -23.46226,-45.06443 -23.46254,-45.06549 -23.46173,-45.06443 -23.46043,-45.06457 -23.45983,-45.06364 -23.45834,-45.06196 -23.45967)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'acarau'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Almada', 'almada', 'sp-ubatuba-almada', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-44.8901 -23.37265,-44.89205 -23.37108,-44.89232 -23.37017,-44.89123 -23.36896,-44.89007 -23.36881,-44.88959 -23.36742,-44.88749 -23.36574,-44.88731 -23.36496,-44.88914 -23.35967,-44.89057 -23.35946,-44.89063 -23.3587,-44.88963 -23.35806,-44.88812 -23.35621,-44.88799 -23.355,-44.88439 -23.35466,-44.88205 -23.35541,-44.88111 -23.35519,-44.88116 -23.35563,-44.87903 -23.35624,-44.88029 -23.35811,-44.87776 -23.35619,-44.87744 -23.36051,-44.87493 -23.36444,-44.87549 -23.36431,-44.87646 -23.36288,-44.88223 -23.36332,-44.88322 -23.36516,-44.88494 -23.36679,-44.88446 -23.36908,-44.88478 -23.36975,-44.88899 -23.37244,-44.8901 -23.37265)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'almada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Barra da Lagoa', 'barra-da-lagoa', 'sp-ubatuba-barra-da-lagoa', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.07524 -23.44708,-45.07633 -23.44644,-45.0761 -23.4457,-45.07517 -23.44507,-45.07565 -23.44252,-45.07502 -23.44231,-45.07287 -23.44433,-45.07245 -23.44581,-45.07091 -23.44537,-45.07105 -23.44366,-45.06843 -23.44296,-45.06679 -23.44749,-45.07431 -23.45085,-45.07549 -23.44818,-45.07524 -23.44708)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'barra-da-lagoa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;
COMMIT;
