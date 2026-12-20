-- =============================================================================
-- ISKRA v4.4 — Bairros IBGE CD2022 (SP) · Lote 10
-- Pré-requisito: migration 202612200004_iskra_v4_territory_boundaries_uniqueness.sql
-- Idempotente (ON CONFLICT) · PostGIS qualificado em `extensions` · EPSG:4326
-- =============================================================================

BEGIN;
INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Barra Seca (Praias Vermelha e Alto)', 'barra-seca-praias-vermelha-e-alto', 'sp-ubatuba-barra-seca-praias-vermelha-e-alto', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.04768 -23.4179,-45.0493 -23.41725,-45.05323 -23.41682,-45.05327 -23.41631,-45.05469 -23.41589,-45.05591 -23.41606,-45.05631 -23.41419,-45.05782 -23.41314,-45.05755 -23.41197,-45.05532 -23.41165,-45.0546 -23.41251,-45.05353 -23.41266,-45.05145 -23.41124,-45.04748 -23.41049,-45.04493 -23.4112,-45.04198 -23.41334,-45.03986 -23.41348,-45.03828 -23.41283,-45.03805 -23.41238,-45.03843 -23.41043,-45.03807 -23.40933,-45.03737 -23.40927,-45.03571 -23.41003,-45.03494 -23.40983,-45.03401 -23.40912,-45.03396 -23.40737,-45.03351 -23.40709,-45.03062 -23.40902,-45.02954 -23.40914,-45.0277 -23.40868,-45.02528 -23.41019,-45.02358 -23.41014,-45.02206 -23.40928,-45.02159 -23.40949,-45.02083 -23.4109,-45.01765 -23.41298,-45.01278 -23.41751,-45.01352 -23.41826,-45.01498 -23.41872,-45.01877 -23.41821,-45.02043 -23.41873,-45.02301 -23.41875,-45.02238 -23.41775,-45.02243 -23.41684,-45.02219 -23.41492,-45.02394 -23.4138,-45.02502 -23.41436,-45.02624 -23.41412,-45.03045 -23.415,-45.03141 -23.41374,-45.03269 -23.414,-45.03565 -23.4163,-45.03916 -23.4201,-45.03937 -23.42113,-45.03842 -23.42159,-45.03887 -23.42307,-45.03989 -23.42288,-45.04107 -23.42204,-45.042 -23.42199,-45.04364 -23.42353,-45.04367 -23.4255,-45.04526 -23.42586,-45.04595 -23.42534,-45.0477 -23.42559,-45.04806 -23.42507,-45.04802 -23.42364,-45.04634 -23.42193,-45.04495 -23.42122,-45.04542 -23.4196,-45.04768 -23.4179)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'barra-seca-praias-vermelha-e-alto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Bela Vista', 'bela-vista', 'sp-ubatuba-bela-vista', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.10339 -23.44145,-45.10164 -23.44109,-45.10092 -23.44162,-45.10051 -23.4414,-45.09935 -23.44177,-45.09853 -23.44106,-45.09727 -23.44116,-45.0974 -23.4418,-45.09822 -23.44255,-45.09992 -23.44336,-45.10334 -23.44452,-45.10384 -23.44461,-45.10394 -23.44415,-45.10534 -23.44447,-45.10738 -23.44565,-45.10832 -23.44564,-45.10579 -23.44343,-45.10618 -23.44194,-45.10507 -23.44033,-45.10339 -23.44145)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'bela-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Camburi', 'camburi', 'sp-ubatuba-camburi', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-44.77071 -23.37005,-44.77038 -23.37081,-44.76824 -23.3696,-44.76601 -23.36943,-44.76206 -23.36791,-44.75936 -23.36624,-44.75735 -23.36612,-44.75422 -23.36422,-44.75147 -23.36332,-44.74696 -23.36455,-44.74376 -23.36405,-44.73468 -23.36651,-44.7323 -23.36635,-44.72808 -23.36893,-44.72686 -23.36887,-44.72375 -23.36749,-44.72399 -23.36861,-44.72603 -23.36986,-44.72719 -23.36971,-44.72812 -23.37028,-44.72867 -23.36979,-44.73151 -23.3695,-44.73201 -23.36905,-44.73517 -23.36955,-44.73495 -23.36872,-44.73549 -23.3688,-44.73614 -23.36787,-44.73968 -23.36712,-44.74184 -23.36588,-44.74313 -23.36606,-44.74645 -23.36749,-44.74842 -23.36618,-44.75057 -23.36604,-44.75253 -23.36746,-44.75689 -23.36858,-44.75951 -23.37023,-44.76127 -23.37011,-44.7632 -23.37074,-44.76604 -23.37263,-44.76923 -23.37228,-44.77051 -23.37302,-44.77356 -23.37364,-44.77453 -23.3743,-44.77956 -23.37562,-44.78243 -23.37748,-44.78506 -23.37803,-44.78516 -23.37713,-44.7834 -23.37575,-44.78275 -23.37471,-44.78264 -23.37375,-44.78363 -23.37335,-44.78424 -23.37315,-44.7845 -23.37211,-44.78382 -23.37131,-44.78594 -23.36974,-44.78733 -23.36976,-44.7877 -23.37009,-44.78782 -23.37123,-44.78928 -23.37165,-44.7893 -23.37013,-44.79089 -23.36908,-44.79183 -23.36895,-44.79277 -23.36984,-44.79468 -23.37034,-44.79556 -23.36941,-44.79659 -23.36898,-44.8001 -23.37046,-44.80215 -23.37313,-44.8022 -23.37385,-44.79958 -23.37508,-44.79967 -23.3756,-44.80163 -23.37618,-44.80675 -23.37938,-44.80844 -23.37901,-44.81024 -23.37989,-44.81176 -23.38015,-44.81232 -23.37991,-44.81658 -23.38141,-44.81907 -23.38135,-44.82187 -23.3802,-44.82287 -23.37728,-44.82169 -23.37343,-44.81913 -23.37003,-44.81712 -23.37016,-44.81502 -23.36862,-44.80968 -23.36713,-44.80809 -23.36706,-44.80598 -23.36789,-44.80283 -23.36762,-44.79986 -23.365,-44.79889 -23.36501,-44.79652 -23.36594,-44.79353 -23.36482,-44.79097 -23.36438,-44.78793 -23.36267,-44.786 -23.36042,-44.78421 -23.35983,-44.78295 -23.36023,-44.78193 -23.36231,-44.77907 -23.36228,-44.7773 -23.36055,-44.77307 -23.35955,-44.76969 -23.35594,-44.77178 -23.36219,-44.77168 -23.36423,-44.77386 -23.36474,-44.77494 -23.36639,-44.7749 -23.36734,-44.77554 -23.36852,-44.77189 -23.36722,-44.77033 -23.36706,-44.76973 -23.36804,-44.77071 -23.37005)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'camburi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Centro', 'centro', 'sp-ubatuba-centro', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.06896 -23.43209,-45.06861 -23.43261,-45.0692 -23.43401,-45.06938 -23.43713,-45.06843 -23.44296,-45.07105 -23.44366,-45.07091 -23.44537,-45.07245 -23.44581,-45.07287 -23.44433,-45.07502 -23.44231,-45.08043 -23.44395,-45.08116 -23.44186,-45.08006 -23.44153,-45.07789 -23.44076,-45.07738 -23.43466,-45.07873 -23.43468,-45.07824 -23.43134,-45.08016 -23.43147,-45.08031 -23.43073,-45.07928 -23.43011,-45.07804 -23.42714,-45.07615 -23.42632,-45.07344 -23.4268,-45.07037 -23.42972,-45.06896 -23.43209)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Corcovado', 'corcovado', 'sp-ubatuba-corcovado', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.19554 -23.47672,-45.19615 -23.47672,-45.19641 -23.47129,-45.19136 -23.47125,-45.1905 -23.47091,-45.1878 -23.47159,-45.18703 -23.4709,-45.18598 -23.47109,-45.18161 -23.4703,-45.18058 -23.46921,-45.17935 -23.47048,-45.17863 -23.47063,-45.17809 -23.47027,-45.17724 -23.47347,-45.17774 -23.47543,-45.17617 -23.47903,-45.17641 -23.4811,-45.17583 -23.48217,-45.1743 -23.48294,-45.17428 -23.48352,-45.17383 -23.48423,-45.17502 -23.48459,-45.17501 -23.48678,-45.17418 -23.48707,-45.17397 -23.48774,-45.1718 -23.48826,-45.17127 -23.48914,-45.17246 -23.49181,-45.17698 -23.49077,-45.17915 -23.48787,-45.18182 -23.48683,-45.18335 -23.48529,-45.18543 -23.48484,-45.1916 -23.48204,-45.19321 -23.48345,-45.19511 -23.48361,-45.19554 -23.47909,-45.19509 -23.47751,-45.19554 -23.47672)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'corcovado'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Enseada', 'enseada', 'sp-ubatuba-enseada', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.08894 -23.49325,-45.09476 -23.49254,-45.09859 -23.49272,-45.09929 -23.49139,-45.10006 -23.49089,-45.0998 -23.48604,-45.09848 -23.48599,-45.098 -23.48562,-45.0975 -23.48619,-45.09739 -23.48503,-45.09505 -23.48691,-45.09408 -23.48875,-45.09194 -23.48889,-45.08841 -23.48719,-45.08536 -23.48773,-45.08399 -23.48984,-45.0819 -23.49438,-45.08112 -23.49738,-45.08332 -23.49708,-45.08335 -23.49612,-45.08462 -23.49488,-45.08894 -23.49325)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'enseada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Estufa I', 'estufa-i', 'sp-ubatuba-estufa-i', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.07719 -23.45047,-45.08532 -23.44264,-45.08476 -23.44247,-45.08429 -23.44288,-45.08182 -23.44323,-45.08096 -23.44411,-45.07565 -23.44252,-45.07519 -23.44492,-45.0761 -23.4457,-45.07633 -23.44644,-45.07508 -23.44723,-45.07551 -23.44803,-45.07462 -23.45032,-45.07431 -23.45085,-45.07326 -23.45039,-45.07195 -23.45344,-45.07325 -23.45425,-45.07719 -23.45047)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'estufa-i'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Estufa II', 'estufa-ii', 'sp-ubatuba-estufa-ii', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.08128 -23.45955,-45.08229 -23.45992,-45.08325 -23.45967,-45.08414 -23.46034,-45.08536 -23.45941,-45.08645 -23.45782,-45.08799 -23.45852,-45.0883 -23.4582,-45.08816 -23.45648,-45.08909 -23.45602,-45.08816 -23.45481,-45.08832 -23.45457,-45.09117 -23.45448,-45.09122 -23.45361,-45.09055 -23.45206,-45.08851 -23.45146,-45.08782 -23.45089,-45.08889 -23.45017,-45.0897 -23.44898,-45.09084 -23.44931,-45.08948 -23.44811,-45.08579 -23.44388,-45.08532 -23.44264,-45.06772 -23.45957,-45.06827 -23.4602,-45.07118 -23.46017,-45.07224 -23.4617,-45.07825 -23.46027,-45.07974 -23.45952,-45.08128 -23.45955)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'estufa-ii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Figueira (Pé da Serra)', 'figueira-pe-da-serra', 'sp-ubatuba-figueira-pe-da-serra', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.12947 -23.39579,-45.13065 -23.39446,-45.13028 -23.39258,-45.13143 -23.39215,-45.13115 -23.39089,-45.12742 -23.39048,-45.12727 -23.38822,-45.12641 -23.38706,-45.12521 -23.3864,-45.12456 -23.38495,-45.12239 -23.38488,-45.12187 -23.38417,-45.1213 -23.38452,-45.11779 -23.38471,-45.11681 -23.38419,-45.11646 -23.38555,-45.11729 -23.38698,-45.11714 -23.38739,-45.118 -23.38801,-45.11774 -23.3899,-45.11811 -23.394,-45.11608 -23.4005,-45.11379 -23.40327,-45.11281 -23.40357,-45.1118 -23.40161,-45.11188 -23.39944,-45.11052 -23.39886,-45.11039 -23.39735,-45.10846 -23.39861,-45.10695 -23.39881,-45.10684 -23.39992,-45.10586 -23.4015,-45.10556 -23.40327,-45.10757 -23.40347,-45.10866 -23.40466,-45.10942 -23.40758,-45.10926 -23.40853,-45.10867 -23.4089,-45.10785 -23.40881,-45.10571 -23.40696,-45.10484 -23.40645,-45.10448 -23.40674,-45.10549 -23.40958,-45.10726 -23.41051,-45.10836 -23.41312,-45.10985 -23.41395,-45.11034 -23.41388,-45.11045 -23.41298,-45.11118 -23.41203,-45.11348 -23.41231,-45.11552 -23.4118,-45.11756 -23.40936,-45.11896 -23.40972,-45.12001 -23.40936,-45.12089 -23.40749,-45.12246 -23.40666,-45.12282 -23.40537,-45.12423 -23.4048,-45.1261 -23.40336,-45.12574 -23.40324,-45.12391 -23.40443,-45.12161 -23.40432,-45.12187 -23.40362,-45.12495 -23.40046,-45.12666 -23.39935,-45.12859 -23.3989,-45.12781 -23.39761,-45.12947 -23.39579)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'figueira-pe-da-serra'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Flamengo/Praias: Ribeira e Sete Fortes', 'flamengo-praias-ribeira-e-sete-fortes', 'sp-ubatuba-flamengo-praias-ribeira-e-sete-fortes', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.12381 -23.51503,-45.11885 -23.50886,-45.12161 -23.50487,-45.11824 -23.50495,-45.1177 -23.50525,-45.11663 -23.50503,-45.11548 -23.50647,-45.11355 -23.50775,-45.11205 -23.50803,-45.11155 -23.50687,-45.11034 -23.50739,-45.10786 -23.50747,-45.10753 -23.50791,-45.1072 -23.50987,-45.10925 -23.51118,-45.11002 -23.51118,-45.11055 -23.51253,-45.1101 -23.51417,-45.10959 -23.51472,-45.10773 -23.51375,-45.10692 -23.51434,-45.10674 -23.51493,-45.10886 -23.51678,-45.10875 -23.51727,-45.10747 -23.51747,-45.1075 -23.51943,-45.10656 -23.52268,-45.10592 -23.52297,-45.10572 -23.52365,-45.1061 -23.52425,-45.10891 -23.52513,-45.10916 -23.52486,-45.11008 -23.52558,-45.113 -23.52637,-45.11359 -23.52549,-45.11328 -23.52299,-45.11228 -23.52064,-45.11244 -23.52022,-45.11423 -23.51909,-45.1161 -23.51901,-45.11857 -23.52024,-45.11989 -23.52138,-45.12111 -23.52106,-45.12179 -23.51977,-45.12117 -23.51742,-45.12171 -23.51633,-45.12381 -23.51503)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'flamengo-praias-ribeira-e-sete-fortes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Folha Seca', 'folha-seca', 'sp-ubatuba-folha-seca', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.16829 -23.48693,-45.16951 -23.48705,-45.17196 -23.4883,-45.17397 -23.48774,-45.17418 -23.48707,-45.17501 -23.48678,-45.17502 -23.48459,-45.17424 -23.48452,-45.17383 -23.48395,-45.17428 -23.48387,-45.1743 -23.48294,-45.17583 -23.48217,-45.17641 -23.4811,-45.17617 -23.47903,-45.17774 -23.47543,-45.17724 -23.47347,-45.17809 -23.47027,-45.17703 -23.46927,-45.17737 -23.46806,-45.175 -23.46865,-45.17182 -23.46567,-45.1717 -23.46491,-45.17085 -23.46619,-45.16967 -23.46612,-45.1686 -23.46707,-45.16574 -23.46766,-45.16566 -23.46835,-45.15838 -23.46721,-45.15892 -23.46637,-45.16028 -23.46562,-45.15963 -23.46493,-45.15978 -23.46374,-45.16096 -23.4633,-45.16052 -23.46245,-45.16169 -23.46088,-45.16102 -23.46046,-45.16029 -23.45899,-45.15872 -23.45937,-45.15631 -23.46283,-45.15639 -23.46364,-45.15588 -23.46414,-45.1564 -23.48176,-45.15587 -23.4818,-45.15588 -23.48236,-45.15754 -23.48247,-45.15692 -23.48414,-45.15749 -23.48482,-45.15879 -23.48452,-45.1576 -23.48615,-45.15813 -23.4862,-45.15893 -23.48561,-45.15955 -23.48647,-45.15943 -23.48725,-45.16024 -23.48676,-45.15977 -23.48887,-45.15847 -23.48869,-45.15826 -23.48899,-45.15901 -23.49024,-45.15783 -23.49052,-45.15774 -23.49084,-45.15869 -23.49137,-45.15972 -23.49137,-45.16001 -23.49038,-45.16094 -23.48993,-45.16126 -23.4901,-45.16118 -23.49115,-45.16172 -23.4915,-45.16338 -23.4906,-45.16385 -23.49087,-45.16375 -23.49011,-45.16432 -23.48941,-45.16673 -23.48819,-45.16849 -23.48801,-45.16805 -23.48711,-45.16829 -23.48693)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'folha-seca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Horto (Morro das Moças)', 'horto-morro-das-mocas', 'sp-ubatuba-horto-morro-das-mocas', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.11458 -23.41203,-45.111 -23.41222,-45.10978 -23.41515,-45.10694 -23.41801,-45.10715 -23.42039,-45.10583 -23.42162,-45.10593 -23.42215,-45.11022 -23.42546,-45.11054 -23.42632,-45.11397 -23.42459,-45.11646 -23.42272,-45.11763 -23.42248,-45.11689 -23.42138,-45.11722 -23.42118,-45.1227 -23.42424,-45.13029 -23.42488,-45.13185 -23.42594,-45.13427 -23.42532,-45.13806 -23.42644,-45.13999 -23.42651,-45.13967 -23.42558,-45.14054 -23.42476,-45.13933 -23.42387,-45.13881 -23.42297,-45.13621 -23.42295,-45.13432 -23.4221,-45.13382 -23.42148,-45.13326 -23.42155,-45.13094 -23.4199,-45.13121 -23.418,-45.12991 -23.41603,-45.12838 -23.41757,-45.12502 -23.41837,-45.12437 -23.418,-45.12286 -23.41812,-45.12218 -23.41891,-45.12168 -23.41872,-45.12074 -23.4164,-45.11972 -23.41552,-45.1193 -23.41528,-45.11903 -23.41564,-45.11944 -23.41714,-45.11848 -23.41671,-45.11791 -23.41563,-45.11782 -23.41372,-45.11836 -23.41296,-45.12006 -23.41324,-45.12101 -23.41223,-45.12178 -23.41198,-45.12459 -23.41258,-45.12682 -23.4124,-45.12657 -23.41094,-45.12691 -23.40922,-45.12532 -23.40557,-45.1261 -23.40336,-45.12423 -23.4048,-45.12282 -23.40537,-45.12246 -23.40666,-45.12089 -23.40749,-45.12001 -23.40936,-45.11896 -23.40972,-45.11756 -23.40936,-45.11552 -23.4118,-45.11458 -23.41203)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'horto-morro-das-mocas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Ipiranguinha', 'ipiranguinha', 'sp-ubatuba-ipiranguinha', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.10554 -23.42738,-45.10553 -23.4285,-45.10484 -23.42912,-45.10481 -23.42963,-45.10716 -23.43061,-45.10654 -23.43132,-45.11029 -23.43323,-45.1108 -23.43316,-45.11141 -23.43216,-45.11177 -23.4324,-45.11525 -23.43208,-45.11916 -23.43355,-45.12236 -23.43285,-45.12503 -23.43327,-45.1255 -23.43101,-45.12617 -23.43074,-45.12641 -23.42973,-45.12707 -23.4293,-45.1289 -23.42951,-45.13357 -23.42897,-45.13636 -23.43105,-45.13751 -23.43149,-45.1388 -23.43112,-45.13704 -23.42948,-45.13412 -23.42824,-45.13143 -23.42636,-45.12915 -23.42658,-45.12868 -23.42545,-45.12777 -23.42561,-45.12657 -23.42493,-45.11956 -23.42495,-45.11814 -23.42421,-45.11713 -23.42431,-45.11717 -23.42288,-45.11763 -23.42248,-45.11646 -23.42272,-45.11397 -23.42459,-45.11059 -23.42634,-45.11022 -23.42546,-45.10581 -23.42204,-45.10508 -23.42417,-45.10554 -23.42738)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'ipiranguinha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Itaguá', 'itagua', 'sp-ubatuba-itagua', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.06734 -23.45991,-45.07325 -23.45425,-45.07195 -23.45344,-45.07326 -23.45039,-45.06679 -23.44749,-45.06503 -23.45052,-45.06092 -23.45538,-45.05983 -23.45648,-45.06196 -23.45967,-45.06364 -23.45834,-45.06457 -23.45983,-45.06443 -23.46043,-45.06549 -23.46173,-45.06734 -23.45991)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'itagua'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Lagoinha', 'lagoinha', 'sp-ubatuba-lagoinha', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.19031 -23.52179,-45.19234 -23.5208,-45.19487 -23.52031,-45.19816 -23.52029,-45.20223 -23.52083,-45.20696 -23.52241,-45.21219 -23.52499,-45.2149 -23.52783,-45.21626 -23.5259,-45.21561 -23.52556,-45.21546 -23.52052,-45.21444 -23.52038,-45.21395 -23.5199,-45.21311 -23.52009,-45.21216 -23.5194,-45.21173 -23.51884,-45.21193 -23.5183,-45.21097 -23.51708,-45.20968 -23.51744,-45.20848 -23.51717,-45.20789 -23.51651,-45.20735 -23.51463,-45.20634 -23.51398,-45.20507 -23.51342,-45.20319 -23.51363,-45.20337 -23.51267,-45.20402 -23.51233,-45.20452 -23.51139,-45.20536 -23.51127,-45.20541 -23.51079,-45.20509 -23.5092,-45.20435 -23.50854,-45.20301 -23.50847,-45.20318 -23.50793,-45.20496 -23.50735,-45.20517 -23.50636,-45.20329 -23.50556,-45.19849 -23.5076,-45.19717 -23.50903,-45.1932 -23.5109,-45.18259 -23.51132,-45.18106 -23.51379,-45.18215 -23.51467,-45.18342 -23.51688,-45.18602 -23.51915,-45.18611 -23.52035,-45.18737 -23.52089,-45.18959 -23.52293,-45.18954 -23.52338,-45.18827 -23.52418,-45.18263 -23.52514,-45.18219 -23.52567,-45.18244 -23.52684,-45.18159 -23.52713,-45.18149 -23.5276,-45.18622 -23.53219,-45.18957 -23.53403,-45.1896 -23.53329,-45.18799 -23.5317,-45.18662 -23.52887,-45.18755 -23.52704,-45.19056 -23.52424,-45.19077 -23.52314,-45.19031 -23.52179)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'lagoinha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Lázaro (Domingas Dias)', 'lazaro-domingas-dias', 'sp-ubatuba-lazaro-domingas-dias', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.13185 -23.51,-45.13361 -23.50904,-45.13759 -23.51174,-45.13841 -23.51075,-45.13873 -23.51093,-45.13845 -23.51017,-45.13869 -23.5091,-45.13776 -23.50859,-45.13649 -23.5087,-45.13485 -23.5081,-45.13471 -23.50511,-45.13589 -23.50312,-45.13726 -23.50188,-45.13722 -23.50136,-45.13523 -23.50183,-45.13453 -23.49898,-45.13404 -23.49822,-45.13484 -23.49781,-45.13468 -23.49731,-45.13379 -23.49617,-45.13299 -23.49601,-45.13086 -23.49153,-45.1293 -23.49144,-45.12867 -23.49439,-45.12904 -23.49565,-45.12854 -23.49656,-45.12944 -23.50624,-45.12865 -23.50632,-45.12905 -23.50789,-45.12539 -23.51122,-45.12157 -23.51195,-45.12381 -23.51503,-45.12709 -23.51513,-45.12735 -23.5146,-45.12879 -23.51374,-45.12976 -23.51187,-45.13169 -23.51111,-45.13185 -23.51)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'lazaro-domingas-dias'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Marafunda', 'marafunda', 'sp-ubatuba-marafunda', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.101 -23.43826,-45.10101 -23.44153,-45.10164 -23.44109,-45.10369 -23.44146,-45.10496 -23.44024,-45.10618 -23.44194,-45.10579 -23.44343,-45.10832 -23.44564,-45.10851 -23.44477,-45.11044 -23.44382,-45.11053 -23.44121,-45.11206 -23.43992,-45.11304 -23.43983,-45.11563 -23.44198,-45.11883 -23.44694,-45.12311 -23.44758,-45.12483 -23.44672,-45.12595 -23.44659,-45.12659 -23.44754,-45.12752 -23.44713,-45.1283 -23.44724,-45.12858 -23.44817,-45.12924 -23.4487,-45.13311 -23.4491,-45.13487 -23.44761,-45.1339 -23.44654,-45.13266 -23.4461,-45.13223 -23.44516,-45.13036 -23.44359,-45.13129 -23.44251,-45.13226 -23.44184,-45.13104 -23.44127,-45.12976 -23.44157,-45.12921 -23.4411,-45.12869 -23.44128,-45.12602 -23.43944,-45.12509 -23.4391,-45.1241 -23.43924,-45.12198 -23.43819,-45.12089 -23.43667,-45.11909 -23.43593,-45.11486 -23.43215,-45.11177 -23.4324,-45.11141 -23.43216,-45.1108 -23.43316,-45.11029 -23.43323,-45.10657 -23.43134,-45.10721 -23.43064,-45.1064 -23.4305,-45.10447 -23.43097,-45.10433 -23.43128,-45.10515 -23.43242,-45.10477 -23.43321,-45.10336 -23.43359,-45.10306 -23.43269,-45.10237 -23.43312,-45.1024 -23.43374,-45.10162 -23.43487,-45.10083 -23.43509,-45.09915 -23.43473,-45.09931 -23.43678,-45.10089 -23.43684,-45.101 -23.43826)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'marafunda'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Maranduba', 'maranduba', 'sp-ubatuba-maranduba', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.23875 -23.5472,-45.24205 -23.5479,-45.24154 -23.54503,-45.24034 -23.54239,-45.24469 -23.53932,-45.24241 -23.53774,-45.23704 -23.53249,-45.23607 -23.53273,-45.23386 -23.53221,-45.23353 -23.533,-45.23245 -23.5331,-45.23284 -23.53403,-45.23213 -23.53394,-45.23225 -23.53459,-45.2302 -23.53571,-45.22813 -23.53638,-45.22794 -23.53607,-45.22722 -23.53663,-45.22801 -23.53856,-45.22936 -23.54421,-45.23046 -23.54672,-45.23064 -23.54809,-45.2302 -23.55034,-45.22965 -23.55107,-45.22817 -23.55177,-45.22627 -23.55113,-45.22345 -23.55174,-45.22263 -23.55162,-45.22251 -23.55229,-45.2236 -23.55281,-45.22305 -23.55373,-45.22521 -23.55446,-45.22704 -23.55643,-45.22801 -23.5587,-45.22941 -23.5582,-45.23064 -23.559,-45.23235 -23.55922,-45.23302 -23.55842,-45.23521 -23.55786,-45.23558 -23.55702,-45.23668 -23.55727,-45.23683 -23.55568,-45.23576 -23.55234,-45.23689 -23.55224,-45.23713 -23.5507,-45.23851 -23.55062,-45.23875 -23.5472)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'maranduba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Mato Dentro (Carolina, Trevo, Samambaia)', 'mato-dentro-carolina-trevo-samambaia', 'sp-ubatuba-mato-dentro-carolina-trevo-samambaia', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.09425 -23.4472,-45.09536 -23.44678,-45.09582 -23.44603,-45.09597 -23.445,-45.09677 -23.44404,-45.09733 -23.44242,-45.09731 -23.44109,-45.09853 -23.44106,-45.09935 -23.44177,-45.10101 -23.44153,-45.10089 -23.43684,-45.09931 -23.43678,-45.09915 -23.43473,-45.09443 -23.43691,-45.09173 -23.4348,-45.09028 -23.43425,-45.08977 -23.43345,-45.08857 -23.43357,-45.08784 -23.43277,-45.08814 -23.43016,-45.08705 -23.43028,-45.08616 -23.43117,-45.08562 -23.43024,-45.08352 -23.43099,-45.08723 -23.43557,-45.08776 -23.43725,-45.08775 -23.43885,-45.08716 -23.44057,-45.08532 -23.44264,-45.08579 -23.44388,-45.08837 -23.4467,-45.08895 -23.44783,-45.09125 -23.44967,-45.09483 -23.45104,-45.09542 -23.45016,-45.09605 -23.45002,-45.09425 -23.4472)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'mato-dentro-carolina-trevo-samambaia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Monte Valério', 'monte-valerio', 'sp-ubatuba-monte-valerio', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.11837 -23.4567,-45.11625 -23.45595,-45.11496 -23.45373,-45.10596 -23.44689,-45.10384 -23.44461,-45.09992 -23.44336,-45.0974 -23.4418,-45.09564 -23.44634,-45.09425 -23.4472,-45.09683 -23.45079,-45.09733 -23.45141,-45.09879 -23.45187,-45.10002 -23.4515,-45.1015 -23.45165,-45.10183 -23.45188,-45.10113 -23.45307,-45.10139 -23.4534,-45.10398 -23.45403,-45.10553 -23.45612,-45.1068 -23.45538,-45.10774 -23.45549,-45.1138 -23.45767,-45.1183 -23.45767,-45.11872 -23.45713,-45.11837 -23.4567)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'monte-valerio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Pedra Verde (Domingas Dias)', 'pedra-verde-domingas-dias', 'sp-ubatuba-pedra-verde-domingas-dias', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.13484 -23.49781,-45.13404 -23.49822,-45.13523 -23.50183,-45.13722 -23.50136,-45.13726 -23.50188,-45.13977 -23.50068,-45.14221 -23.50024,-45.14263 -23.50031,-45.14322 -23.50141,-45.14524 -23.50209,-45.14574 -23.50192,-45.14585 -23.50128,-45.14375 -23.49992,-45.14415 -23.49855,-45.14634 -23.49665,-45.14731 -23.49716,-45.14821 -23.49762,-45.1493 -23.4974,-45.15186 -23.49901,-45.15414 -23.49941,-45.15572 -23.49137,-45.1549 -23.49111,-45.15328 -23.49158,-45.15156 -23.49152,-45.14871 -23.49258,-45.14427 -23.49151,-45.14174 -23.48895,-45.141 -23.4887,-45.14059 -23.49125,-45.13933 -23.49253,-45.13587 -23.4922,-45.13313 -23.49113,-45.13086 -23.49153,-45.13299 -23.49601,-45.13379 -23.49617,-45.13484 -23.49781)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'pedra-verde-domingas-dias'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Pedreira', 'pedreira', 'sp-ubatuba-pedreira', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.07939 -23.4211,-45.0782 -23.42008,-45.07642 -23.41974,-45.07571 -23.41786,-45.07365 -23.41612,-45.07314 -23.4162,-45.07272 -23.41695,-45.07016 -23.41637,-45.0676 -23.41697,-45.0677 -23.41728,-45.06915 -23.4195,-45.07813 -23.4265,-45.07879 -23.42604,-45.07837 -23.42479,-45.08068 -23.42372,-45.07939 -23.4211)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'pedreira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Perequê-Açu', 'pereque-acu', 'sp-ubatuba-pereque-acu', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.0698 -23.43101,-45.07037 -23.42972,-45.07344 -23.4268,-45.07565 -23.42631,-45.07804 -23.42714,-45.07823 -23.42687,-45.06845 -23.41869,-45.06752 -23.41663,-45.06778 -23.41311,-45.06735 -23.41207,-45.06214 -23.40852,-45.06038 -23.40844,-45.05751 -23.41195,-45.05782 -23.41314,-45.05631 -23.41419,-45.05614 -23.4158,-45.05352 -23.41616,-45.05319 -23.41654,-45.05614 -23.41722,-45.0597 -23.41873,-45.06102 -23.41983,-45.06446 -23.42502,-45.06463 -23.42635,-45.06408 -23.42777,-45.0615 -23.42777,-45.05938 -23.42956,-45.06019 -23.43115,-45.06361 -23.43162,-45.06432 -23.43221,-45.06465 -23.43128,-45.06541 -23.43119,-45.06753 -23.43249,-45.06861 -23.43261,-45.0698 -23.43101)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'pereque-acu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Perequê-Mirim', 'pereque-mirim', 'sp-ubatuba-pereque-mirim', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.1033 -23.47959,-45.10208 -23.47984,-45.1007 -23.47914,-45.10006 -23.48055,-45.09838 -23.48129,-45.09739 -23.48503,-45.0975 -23.48619,-45.098 -23.48562,-45.09848 -23.48599,-45.0998 -23.48604,-45.10006 -23.49089,-45.10081 -23.49009,-45.10297 -23.48996,-45.10494 -23.48893,-45.10679 -23.48869,-45.10713 -23.49054,-45.10678 -23.49141,-45.10727 -23.4927,-45.1087 -23.4941,-45.10941 -23.4943,-45.11026 -23.49541,-45.11259 -23.49676,-45.11562 -23.49749,-45.11738 -23.49871,-45.11794 -23.49819,-45.11851 -23.49451,-45.11381 -23.49151,-45.11165 -23.48926,-45.11123 -23.48729,-45.11317 -23.48439,-45.10983 -23.48244,-45.10749 -23.48325,-45.10714 -23.48229,-45.10817 -23.48184,-45.10847 -23.48034,-45.10629 -23.47812,-45.1033 -23.47959)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'pereque-mirim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Picinguaba', 'picinguaba', 'sp-ubatuba-picinguaba', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-44.84133 -23.38005,-44.84082 -23.38021,-44.84052 -23.37969,-44.83926 -23.37976,-44.83857 -23.3794,-44.83816 -23.3784,-44.83846 -23.37692,-44.83938 -23.3754,-44.83998 -23.37509,-44.83912 -23.37482,-44.83728 -23.37327,-44.8362 -23.37297,-44.83543 -23.37149,-44.83322 -23.37239,-44.83255 -23.37184,-44.82916 -23.37072,-44.82812 -23.37075,-44.82747 -23.3712,-44.82523 -23.37027,-44.82248 -23.37015,-44.82152 -23.37061,-44.82074 -23.37017,-44.81965 -23.37045,-44.81923 -23.37019,-44.82169 -23.37343,-44.82287 -23.37728,-44.82187 -23.3802,-44.81935 -23.38129,-44.81966 -23.38178,-44.82103 -23.38234,-44.8267 -23.38392,-44.82693 -23.38478,-44.8256 -23.38608,-44.82644 -23.38761,-44.82962 -23.38759,-44.82938 -23.38683,-44.8297 -23.38552,-44.83199 -23.38495,-44.83223 -23.38549,-44.83357 -23.38579,-44.83404 -23.38676,-44.83546 -23.38682,-44.83607 -23.38741,-44.83685 -23.38696,-44.83737 -23.38716,-44.83784 -23.38646,-44.83887 -23.38653,-44.84027 -23.3884,-44.84064 -23.3881,-44.84201 -23.38814,-44.84258 -23.38749,-44.84323 -23.3877,-44.84362 -23.38705,-44.84405 -23.38732,-44.84423 -23.38703,-44.8441 -23.38609,-44.84348 -23.38585,-44.84301 -23.38481,-44.84372 -23.38369,-44.84368 -23.38307,-44.84223 -23.3807,-44.84133 -23.38005)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'picinguaba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Ponta Grossa', 'ponta-grossa', 'sp-ubatuba-ponta-grossa', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.04403 -23.46144,-45.04508 -23.4602,-45.05001 -23.45907,-45.05295 -23.45752,-45.05023 -23.45655,-45.0484 -23.45346,-45.04727 -23.45274,-45.04654 -23.45161,-45.04528 -23.451,-45.04447 -23.44936,-45.04212 -23.4494,-45.04112 -23.44907,-45.04043 -23.44832,-45.03796 -23.44787,-45.03607 -23.44869,-45.0355 -23.44934,-45.03597 -23.4499,-45.03628 -23.45196,-45.03567 -23.45631,-45.03488 -23.45756,-45.03507 -23.45948,-45.03342 -23.45982,-45.0312 -23.45927,-45.02964 -23.45932,-45.02933 -23.46098,-45.02857 -23.46134,-45.02564 -23.46038,-45.02208 -23.45933,-45.01847 -23.45984,-45.01794 -23.46086,-45.01874 -23.46157,-45.01922 -23.46137,-45.0202 -23.46196,-45.02124 -23.46192,-45.02135 -23.46163,-45.02182 -23.46184,-45.02191 -23.46137,-45.02385 -23.46195,-45.02485 -23.46288,-45.02543 -23.46268,-45.02651 -23.46317,-45.02743 -23.46286,-45.02914 -23.46333,-45.02986 -23.46266,-45.03047 -23.46267,-45.03151 -23.46333,-45.0316 -23.46509,-45.03245 -23.46567,-45.03258 -23.46447,-45.03504 -23.46454,-45.03597 -23.46367,-45.03645 -23.4638,-45.03763 -23.46244,-45.03897 -23.4621,-45.04006 -23.46257,-45.04217 -23.4619,-45.04362 -23.46228,-45.04403 -23.46144)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'ponta-grossa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Praia da Caçandoca (Pulso e Raposa)', 'praia-da-cacandoca-pulso-e-raposa', 'sp-ubatuba-praia-da-cacandoca-pulso-e-raposa', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.22801 -23.5587,-45.22691 -23.55624,-45.22521 -23.55446,-45.22305 -23.55373,-45.2236 -23.55281,-45.22251 -23.55229,-45.22032 -23.55443,-45.22021 -23.55486,-45.2208 -23.5556,-45.21889 -23.55761,-45.21609 -23.55624,-45.21438 -23.55605,-45.21495 -23.55678,-45.21827 -23.55857,-45.21854 -23.55923,-45.21899 -23.55937,-45.21893 -23.5605,-45.21675 -23.56446,-45.21589 -23.56469,-45.21548 -23.56526,-45.21382 -23.56551,-45.21076 -23.56394,-45.20957 -23.56476,-45.21009 -23.56518,-45.21049 -23.56481,-45.21159 -23.56501,-45.21282 -23.56658,-45.21541 -23.56862,-45.21268 -23.57024,-45.21156 -23.57011,-45.21015 -23.5707,-45.21056 -23.57163,-45.21135 -23.57209,-45.21079 -23.57273,-45.21101 -23.57373,-45.20988 -23.57473,-45.21021 -23.57576,-45.21024 -23.57623,-45.20959 -23.57655,-45.20984 -23.57751,-45.20954 -23.57807,-45.20805 -23.57813,-45.20771 -23.5785,-45.20981 -23.5798,-45.2101 -23.58171,-45.2108 -23.58262,-45.21164 -23.58296,-45.21234 -23.58266,-45.21277 -23.58038,-45.21191 -23.58041,-45.21181 -23.57999,-45.21248 -23.57742,-45.21232 -23.57536,-45.21383 -23.57411,-45.21342 -23.57322,-45.21446 -23.57185,-45.21584 -23.57113,-45.2173 -23.57102,-45.2177 -23.56985,-45.21922 -23.57016,-45.22032 -23.56979,-45.21916 -23.5682,-45.21916 -23.56704,-45.22474 -23.56684,-45.22558 -23.56552,-45.22622 -23.56526,-45.22731 -23.56594,-45.22958 -23.56612,-45.23023 -23.56787,-45.23268 -23.56767,-45.23388 -23.56807,-45.23446 -23.56684,-45.2371 -23.56639,-45.23818 -23.56573,-45.23729 -23.56463,-45.23445 -23.56454,-45.23269 -23.56366,-45.23217 -23.56294,-45.23236 -23.5621,-45.22996 -23.56072,-45.22906 -23.5596,-45.22799 -23.55971,-45.22662 -23.56068,-45.22559 -23.56036,-45.22444 -23.56078,-45.22428 -23.56021,-45.22474 -23.56035,-45.22801 -23.5587)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'praia-da-cacandoca-pulso-e-raposa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Praia da Fazenda', 'praia-da-fazenda', 'sp-ubatuba-praia-da-fazenda', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-44.87776 -23.35619,-44.88029 -23.35811,-44.87903 -23.35661,-44.87913 -23.3561,-44.88116 -23.35563,-44.88111 -23.35519,-44.88205 -23.35541,-44.88428 -23.35467,-44.88496 -23.35489,-44.88375 -23.35343,-44.88255 -23.35387,-44.87948 -23.35296,-44.87764 -23.35098,-44.8775 -23.34948,-44.8755 -23.34763,-44.87465 -23.3426,-44.86949 -23.34785,-44.86479 -23.34893,-44.85973 -23.35207,-44.8534 -23.35261,-44.83391 -23.35941,-44.82173 -23.36914,-44.81913 -23.37003,-44.81965 -23.37045,-44.82074 -23.37017,-44.82152 -23.37061,-44.82248 -23.37015,-44.82523 -23.37027,-44.82747 -23.3712,-44.82812 -23.37075,-44.82916 -23.37072,-44.83356 -23.3724,-44.83531 -23.37144,-44.8362 -23.37297,-44.83728 -23.37327,-44.83912 -23.37482,-44.83954 -23.37473,-44.83684 -23.37229,-44.83687 -23.36959,-44.84319 -23.36392,-44.84543 -23.36268,-44.84987 -23.36107,-44.86517 -23.35696,-44.86677 -23.35805,-44.87057 -23.35873,-44.87092 -23.35932,-44.87067 -23.36024,-44.87131 -23.36088,-44.87309 -23.36156,-44.8732 -23.36213,-44.87444 -23.36294,-44.87406 -23.36397,-44.87493 -23.36444,-44.87744 -23.36051,-44.87776 -23.35619)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'praia-da-fazenda'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Praia da Fortaleza', 'praia-da-fortaleza', 'sp-ubatuba-praia-da-fortaleza', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.17345 -23.52787,-45.1735 -23.52714,-45.17198 -23.5258,-45.17193 -23.52509,-45.17345 -23.52453,-45.17508 -23.52497,-45.17629 -23.52476,-45.17768 -23.52222,-45.17646 -23.51733,-45.16291 -23.5179,-45.16323 -23.51875,-45.16411 -23.51949,-45.16589 -23.51939,-45.16651 -23.52077,-45.16659 -23.52414,-45.16714 -23.5248,-45.16663 -23.52814,-45.16552 -23.53003,-45.16353 -23.53165,-45.16234 -23.53199,-45.1595 -23.53061,-45.15805 -23.52925,-45.15766 -23.52944,-45.1578 -23.52983,-45.15949 -23.53143,-45.15976 -23.53313,-45.15958 -23.53413,-45.15919 -23.53434,-45.15833 -23.53397,-45.15788 -23.53524,-45.15916 -23.53852,-45.15988 -23.539,-45.16087 -23.53886,-45.16128 -23.53932,-45.16112 -23.53967,-45.16203 -23.54055,-45.16201 -23.54151,-45.1651 -23.53915,-45.1634 -23.53834,-45.16294 -23.53758,-45.16297 -23.53669,-45.16565 -23.5363,-45.16784 -23.53512,-45.16846 -23.53434,-45.16847 -23.53344,-45.16946 -23.53246,-45.16898 -23.5298,-45.17073 -23.53071,-45.1719 -23.53055,-45.17305 -23.52952,-45.17345 -23.52787)),((-45.15408 -23.53405,-45.15439 -23.53396,-45.15402 -23.5336,-45.15408 -23.53405)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'praia-da-fortaleza'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Praia da Porta (Lag, Fig, Galheta)', 'praia-da-porta-lag-fig-galheta', 'sp-ubatuba-praia-da-porta-lag-fig-galheta', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.24003 -23.57406,-45.24629 -23.58234,-45.24625 -23.58353,-45.24758 -23.58673,-45.24762 -23.58866,-45.24997 -23.59118,-45.24971 -23.59163,-45.24847 -23.59177,-45.24843 -23.59242,-45.24985 -23.59256,-45.25162 -23.59397,-45.25302 -23.59454,-45.25348 -23.59423,-45.25238 -23.59201,-45.25278 -23.59143,-45.25416 -23.59014,-45.25547 -23.58952,-45.25726 -23.5896,-45.25793 -23.58993,-45.25842 -23.59123,-45.25959 -23.59218,-45.25971 -23.59392,-45.26163 -23.5964,-45.26326 -23.59664,-45.26103 -23.59188,-45.26402 -23.58884,-45.26636 -23.58806,-45.26894 -23.5878,-45.27032 -23.58844,-45.27044 -23.5892,-45.2711 -23.58863,-45.27147 -23.58681,-45.27265 -23.58642,-45.27611 -23.58732,-45.27746 -23.58869,-45.27842 -23.58825,-45.27924 -23.58677,-45.2801 -23.58433,-45.27932 -23.58329,-45.27759 -23.58305,-45.27717 -23.58199,-45.27747 -23.57985,-45.27668 -23.57834,-45.27532 -23.57921,-45.27339 -23.57935,-45.27242 -23.5785,-45.26645 -23.57605,-45.26002 -23.574,-45.26036 -23.57475,-45.25939 -23.57521,-45.25707 -23.57351,-45.24857 -23.57331,-45.24665 -23.57375,-45.24331 -23.57308,-45.24168 -23.57331,-45.24003 -23.57406)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'praia-da-porta-lag-fig-galheta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Praia do Félix (Praia do Lúcio)', 'praia-do-felix-praia-do-lucio', 'sp-ubatuba-praia-do-felix-praia-do-lucio', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-44.98102 -23.38802,-44.9822 -23.38661,-44.98097 -23.38676,-44.98097 -23.38606,-44.98022 -23.38574,-44.98 -23.38431,-44.97792 -23.38462,-44.9764 -23.38431,-44.97194 -23.38148,-44.97179 -23.38079,-44.9722 -23.38022,-44.97543 -23.38059,-44.97607 -23.38039,-44.97615 -23.37963,-44.97453 -23.37914,-44.97481 -23.37789,-44.97356 -23.37741,-44.97387 -23.37627,-44.97325 -23.37608,-44.97298 -23.37518,-44.97091 -23.37496,-44.97053 -23.37443,-44.97061 -23.37326,-44.96995 -23.37289,-44.96894 -23.37449,-44.96976 -23.37553,-44.96964 -23.37595,-44.96873 -23.37636,-44.96722 -23.37563,-44.96654 -23.37579,-44.96762 -23.37675,-44.96945 -23.37735,-44.96958 -23.37768,-44.96897 -23.37835,-44.96915 -23.37901,-44.9682 -23.37948,-44.96811 -23.38014,-44.96648 -23.38169,-44.96631 -23.3823,-44.96697 -23.38321,-44.96336 -23.38499,-44.96349 -23.38538,-44.96279 -23.38592,-44.96309 -23.38634,-44.96546 -23.3871,-44.96684 -23.38632,-44.97109 -23.38891,-44.97215 -23.39008,-44.97265 -23.39165,-44.97213 -23.39292,-44.97087 -23.3926,-44.97061 -23.39395,-44.97396 -23.39528,-44.97624 -23.39818,-44.97709 -23.40029,-44.98085 -23.40124,-44.97944 -23.39871,-44.97873 -23.39926,-44.97811 -23.39916,-44.97638 -23.3956,-44.97976 -23.39059,-44.98233 -23.38964,-44.98142 -23.38905,-44.98149 -23.3882,-44.98102 -23.38802)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'praia-do-felix-praia-do-lucio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Praia do Frade (Saco das Bananas)', 'praia-do-frade-saco-das-bananas', 'sp-ubatuba-praia-do-frade-saco-das-bananas', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.21627 -23.57932,-45.2156 -23.57887,-45.21277 -23.58038,-45.21234 -23.58266,-45.21312 -23.58172,-45.21421 -23.58163,-45.21505 -23.58066,-45.21599 -23.58055,-45.22017 -23.58264,-45.22136 -23.5825,-45.22196 -23.5812,-45.22425 -23.58331,-45.22498 -23.58289,-45.22865 -23.58408,-45.22889 -23.58341,-45.22814 -23.58254,-45.22815 -23.58189,-45.23056 -23.58169,-45.23188 -23.58249,-45.235 -23.58325,-45.24133 -23.58787,-45.24368 -23.59316,-45.24434 -23.5916,-45.24392 -23.5904,-45.24402 -23.58716,-45.24234 -23.58268,-45.24024 -23.58256,-45.23896 -23.58139,-45.23723 -23.58158,-45.23555 -23.57975,-45.23338 -23.58106,-45.23283 -23.58082,-45.2317 -23.57913,-45.22827 -23.57893,-45.22541 -23.58083,-45.22499 -23.5805,-45.22474 -23.57802,-45.22294 -23.57813,-45.22136 -23.57761,-45.21953 -23.57852,-45.21927 -23.58023,-45.21627 -23.57932)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'praia-do-frade-saco-das-bananas'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Praia do Itamambuca', 'praia-do-itamambuca', 'sp-ubatuba-praia-do-itamambuca', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.0084 -23.41372,-45.00846 -23.41301,-45.00803 -23.41329,-45.0084 -23.41372)),((-45.00852 -23.39251,-45.00943 -23.39126,-45.00976 -23.38729,-45.00777 -23.38756,-45.00575 -23.38704,-45.00594 -23.38789,-45.00358 -23.38809,-45.00353 -23.38868,-45.00299 -23.389,-44.99822 -23.38757,-44.99124 -23.38744,-44.98972 -23.38771,-44.98871 -23.38739,-44.98709 -23.38776,-44.9856 -23.38698,-44.98318 -23.38756,-44.98258 -23.3874,-44.9822 -23.38661,-44.98102 -23.38802,-44.98149 -23.3882,-44.98142 -23.38905,-44.98233 -23.38964,-44.97976 -23.39059,-44.97638 -23.3956,-44.97811 -23.39916,-44.97873 -23.39926,-44.97944 -23.39871,-44.98085 -23.40124,-44.98129 -23.40069,-44.98062 -23.3998,-44.98171 -23.39817,-44.98306 -23.3972,-44.98419 -23.39703,-44.98667 -23.39781,-44.98771 -23.39845,-44.98804 -23.39914,-44.98856 -23.39887,-44.98999 -23.39906,-44.99277 -23.39731,-44.99867 -23.40009,-45.00802 -23.40529,-45.00957 -23.40682,-45.00841 -23.4082,-45.00873 -23.4088,-45.00838 -23.40947,-45.00915 -23.41164,-45.00898 -23.41247,-45.01014 -23.41336,-45.01249 -23.41306,-45.01237 -23.41479,-45.01167 -23.41516,-45.01162 -23.41576,-45.01278 -23.41751,-45.01765 -23.41298,-45.02083 -23.4109,-45.02159 -23.40949,-45.02206 -23.40928,-45.02097 -23.40269,-45.01992 -23.40263,-45.01899 -23.40203,-45.0211 -23.40027,-45.02133 -23.39926,-45.02018 -23.39813,-45.00852 -23.39251)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'praia-do-itamambuca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Praia do Puruba', 'praia-do-puruba', 'sp-ubatuba-praia-do-puruba', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-44.95284 -23.34861,-44.95257 -23.34817,-44.95006 -23.34965,-44.94865 -23.34964,-44.948 -23.35035,-44.94682 -23.34909,-44.94618 -23.35007,-44.94695 -23.35007,-44.94669 -23.35082,-44.94735 -23.35129,-44.94628 -23.35265,-44.9448 -23.35299,-44.94291 -23.35416,-44.94097 -23.35395,-44.93807 -23.35484,-44.93641 -23.35429,-44.93527 -23.35276,-44.93207 -23.35293,-44.92662 -23.35105,-44.92628 -23.35121,-44.92651 -23.35231,-44.92616 -23.35286,-44.9269 -23.35246,-44.93236 -23.35385,-44.93679 -23.35502,-44.94215 -23.35706,-44.94384 -23.36029,-44.94553 -23.36182,-44.94732 -23.36272,-44.94849 -23.36406,-44.94806 -23.36445,-44.94844 -23.36562,-44.94805 -23.36586,-44.94834 -23.36647,-44.94759 -23.36711,-44.94789 -23.36803,-44.94837 -23.36914,-44.94974 -23.37056,-44.95069 -23.37272,-44.94945 -23.37386,-44.9494 -23.37486,-44.95145 -23.37443,-44.9571 -23.37022,-44.95344 -23.37151,-44.95143 -23.37022,-44.95002 -23.36859,-44.95022 -23.36788,-44.95176 -23.36787,-44.95004 -23.36578,-44.95006 -23.36485,-44.95111 -23.36464,-44.95378 -23.36565,-44.95392 -23.36433,-44.95567 -23.36436,-44.95559 -23.36365,-44.956 -23.36326,-44.95528 -23.36259,-44.9555 -23.36192,-44.95459 -23.36167,-44.95442 -23.36099,-44.95254 -23.36073,-44.95126 -23.35935,-44.95032 -23.35969,-44.94823 -23.35943,-44.94755 -23.36056,-44.94687 -23.36054,-44.94499 -23.35863,-44.94527 -23.35799,-44.94685 -23.35725,-44.94702 -23.35544,-44.9491 -23.35424,-44.94958 -23.35139,-44.95203 -23.35041,-44.95375 -23.35028,-44.95284 -23.34861)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'praia-do-puruba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Praia do Sapê', 'praia-do-sape', 'sp-ubatuba-praia-do-sape', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.22802 -23.53606,-45.22813 -23.53638,-45.2299 -23.53582,-45.23225 -23.53459,-45.23213 -23.53394,-45.23284 -23.53403,-45.23245 -23.5331,-45.23353 -23.533,-45.23386 -23.53221,-45.23607 -23.53273,-45.23704 -23.53249,-45.23873 -23.53006,-45.24217 -23.52647,-45.24106 -23.52586,-45.23907 -23.52663,-45.23867 -23.52741,-45.23613 -23.5255,-45.23466 -23.52649,-45.23364 -23.52509,-45.23431 -23.52474,-45.23414 -23.52394,-45.22884 -23.51984,-45.22738 -23.52147,-45.22533 -23.52265,-45.2241 -23.52111,-45.22314 -23.52115,-45.22267 -23.52197,-45.22103 -23.52317,-45.22004 -23.52227,-45.21968 -23.52117,-45.21546 -23.52052,-45.21561 -23.52556,-45.21626 -23.5259,-45.2149 -23.52783,-45.21551 -23.52841,-45.21836 -23.52858,-45.22009 -23.52934,-45.22429 -23.53262,-45.22722 -23.53663,-45.22802 -23.53606)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'praia-do-sape'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Praia Dura', 'praia-dura', 'sp-ubatuba-praia-dura', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.16829 -23.48693,-45.16805 -23.48711,-45.16849 -23.48801,-45.16673 -23.48819,-45.16432 -23.48941,-45.16375 -23.49011,-45.16393 -23.49132,-45.16252 -23.49168,-45.16139 -23.49246,-45.15888 -23.4925,-45.15572 -23.49137,-45.15414 -23.49941,-45.15454 -23.49918,-45.15453 -23.49773,-45.15541 -23.49774,-45.15611 -23.49726,-45.1575 -23.49747,-45.15821 -23.49919,-45.15985 -23.50001,-45.16203 -23.49927,-45.16286 -23.49818,-45.16425 -23.4975,-45.16469 -23.49536,-45.16509 -23.49491,-45.16461 -23.49393,-45.16515 -23.4932,-45.16709 -23.49253,-45.16908 -23.49279,-45.17095 -23.49374,-45.17389 -23.49632,-45.17484 -23.49846,-45.1749 -23.50066,-45.17447 -23.50151,-45.17267 -23.50151,-45.17251 -23.50236,-45.17159 -23.50223,-45.17106 -23.50302,-45.17309 -23.50265,-45.17461 -23.50419,-45.18263 -23.50494,-45.18316 -23.50207,-45.18472 -23.49838,-45.18372 -23.49787,-45.18313 -23.49596,-45.18052 -23.49493,-45.17843 -23.4926,-45.17727 -23.49182,-45.17698 -23.49077,-45.17246 -23.49181,-45.17125 -23.48943,-45.1718 -23.48826,-45.16951 -23.48705,-45.16829 -23.48693)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'praia-dura'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Praia Grande', 'praia-grande', 'sp-ubatuba-praia-grande', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.07111 -23.48006,-45.07321 -23.47873,-45.07727 -23.4777,-45.07438 -23.47514,-45.07282 -23.47255,-45.07408 -23.46771,-45.07373 -23.46607,-45.07266 -23.46442,-45.07463 -23.46119,-45.07224 -23.4617,-45.07118 -23.46017,-45.06827 -23.4602,-45.06772 -23.45957,-45.06488 -23.46228,-45.06422 -23.46256,-45.06366 -23.46221,-45.06095 -23.4646,-45.05966 -23.4671,-45.06026 -23.46653,-45.06127 -23.46678,-45.0648 -23.47026,-45.07084 -23.47863,-45.07081 -23.4804,-45.07111 -23.48006)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'praia-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Praia Grande do Bonete (Praia Deserto)', 'praia-grande-do-bonete-praia-deserto', 'sp-ubatuba-praia-grande-do-bonete-praia-deserto', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.1651 -23.53915,-45.16201 -23.54151,-45.16201 -23.54189,-45.16562 -23.54172,-45.16602 -23.54038,-45.16921 -23.5392,-45.17092 -23.53982,-45.17131 -23.54077,-45.17443 -23.54302,-45.1757 -23.54207,-45.1763 -23.5405,-45.17739 -23.54002,-45.17687 -23.53852,-45.17834 -23.53779,-45.18277 -23.53861,-45.18502 -23.53975,-45.1854 -23.54103,-45.18624 -23.54076,-45.18674 -23.53981,-45.18667 -23.53862,-45.18598 -23.5368,-45.18673 -23.53593,-45.18772 -23.53566,-45.18804 -23.53571,-45.18957 -23.53403,-45.18622 -23.53219,-45.18697 -23.5335,-45.18137 -23.53321,-45.1814 -23.53368,-45.18245 -23.53478,-45.18217 -23.53533,-45.18105 -23.53476,-45.17961 -23.53466,-45.17885 -23.5338,-45.17768 -23.53393,-45.1736 -23.53515,-45.173 -23.53805,-45.17098 -23.53708,-45.16978 -23.53701,-45.1651 -23.53915)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'praia-grande-do-bonete-praia-deserto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Praia Vermelha', 'praia-vermelha', 'sp-ubatuba-praia-vermelha', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.17106 -23.50302,-45.17263 -23.50299,-45.17328 -23.504,-45.17329 -23.50481,-45.17267 -23.50488,-45.17192 -23.50589,-45.17297 -23.50672,-45.17321 -23.50768,-45.17313 -23.51112,-45.17207 -23.51227,-45.17102 -23.51201,-45.16882 -23.51294,-45.16788 -23.51238,-45.16591 -23.51292,-45.16615 -23.5132,-45.16589 -23.51424,-45.16672 -23.51525,-45.16619 -23.51609,-45.16526 -23.51678,-45.16403 -23.51619,-45.16315 -23.51627,-45.16269 -23.51687,-45.16291 -23.5179,-45.17646 -23.51733,-45.17568 -23.51505,-45.17757 -23.51473,-45.17766 -23.51334,-45.17886 -23.51383,-45.18106 -23.51379,-45.18259 -23.51132,-45.18263 -23.50494,-45.17461 -23.50419,-45.17309 -23.50265,-45.17106 -23.50302)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'praia-vermelha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Promirim', 'promirim', 'sp-ubatuba-promirim', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-44.9571 -23.37022,-44.95145 -23.37443,-44.94926 -23.37473,-44.94933 -23.37864,-44.95193 -23.37957,-44.95439 -23.37889,-44.95978 -23.37987,-44.96097 -23.38066,-44.96164 -23.38169,-44.96046 -23.38328,-44.96234 -23.38405,-44.96336 -23.38499,-44.96697 -23.38321,-44.9665 -23.38283,-44.96648 -23.38169,-44.96794 -23.38036,-44.9682 -23.37948,-44.96915 -23.37901,-44.96897 -23.37835,-44.96958 -23.37768,-44.96654 -23.37588,-44.96722 -23.37563,-44.96873 -23.37636,-44.96976 -23.37578,-44.96894 -23.37449,-44.96995 -23.37289,-44.96834 -23.37198,-44.96881 -23.37087,-44.96748 -23.37041,-44.96711 -23.37182,-44.96604 -23.37234,-44.96485 -23.37219,-44.96242 -23.371,-44.96222 -23.37216,-44.9619 -23.37227,-44.96041 -23.37105,-44.95794 -23.37016,-44.9571 -23.37022)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'promirim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Puruba', 'puruba', 'sp-ubatuba-puruba', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-44.92662 -23.35105,-44.93207 -23.35293,-44.93527 -23.35276,-44.93641 -23.35429,-44.93807 -23.35484,-44.94097 -23.35395,-44.94291 -23.35416,-44.9448 -23.35299,-44.94628 -23.35265,-44.94735 -23.35129,-44.94669 -23.35082,-44.94695 -23.35007,-44.94618 -23.35007,-44.94682 -23.34909,-44.93759 -23.34195,-44.93325 -23.33626,-44.93164 -23.3352,-44.92211 -23.33177,-44.91192 -23.34098,-44.91274 -23.34154,-44.91332 -23.34226,-44.9129 -23.34286,-44.91377 -23.34355,-44.91396 -23.34422,-44.91601 -23.34562,-44.9164 -23.34669,-44.91765 -23.34818,-44.91977 -23.34952,-44.92103 -23.35092,-44.9227 -23.35148,-44.92568 -23.35324,-44.92651 -23.35231,-44.92628 -23.35121,-44.92662 -23.35105)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'puruba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Ressaca', 'ressaca', 'sp-ubatuba-ressaca', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.08526 -23.43044,-45.08575 -23.43026,-45.08616 -23.43117,-45.08705 -23.43028,-45.08814 -23.43016,-45.08782 -23.43298,-45.08857 -23.43357,-45.08977 -23.43345,-45.09028 -23.43425,-45.09173 -23.4348,-45.09263 -23.43561,-45.09264 -23.42947,-45.09254 -23.42685,-45.0914 -23.42611,-45.09259 -23.42412,-45.09177 -23.42435,-45.09083 -23.42603,-45.08993 -23.42667,-45.08865 -23.42685,-45.08803 -23.42773,-45.08504 -23.43002,-45.08526 -23.43044)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'ressaca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Rio da Prata', 'rio-da-prata', 'sp-ubatuba-rio-da-prata', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.25784 -23.56208,-45.2593 -23.56086,-45.25939 -23.56035,-45.26122 -23.55978,-45.26223 -23.55998,-45.264 -23.55908,-45.26474 -23.55812,-45.26471 -23.55729,-45.26354 -23.5552,-45.26367 -23.55373,-45.26253 -23.55301,-45.2631 -23.55258,-45.26294 -23.55206,-45.26344 -23.55111,-45.25548 -23.5457,-45.24469 -23.53932,-45.24034 -23.54239,-45.24154 -23.54503,-45.24205 -23.5479,-45.23875 -23.5472,-45.23851 -23.55062,-45.23917 -23.55083,-45.23981 -23.54998,-45.24048 -23.54992,-45.2433 -23.55142,-45.2446 -23.55098,-45.2458 -23.55076,-45.24707 -23.5512,-45.24783 -23.55395,-45.24709 -23.55588,-45.24783 -23.55801,-45.24715 -23.55888,-45.2478 -23.55965,-45.24877 -23.56002,-45.24712 -23.56377,-45.24781 -23.56455,-45.25272 -23.56647,-45.25301 -23.56581,-45.25352 -23.56598,-45.25784 -23.56208)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'rio-da-prata'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Rio Escuro', 'rio-escuro', 'sp-ubatuba-rio-escuro', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.15453 -23.49117,-45.16012 -23.49257,-45.16139 -23.49246,-45.16252 -23.49168,-45.16393 -23.49132,-45.16338 -23.4906,-45.16172 -23.4915,-45.16118 -23.49115,-45.16126 -23.4901,-45.16094 -23.48993,-45.16035 -23.49004,-45.15972 -23.49137,-45.15928 -23.49153,-45.15774 -23.49084,-45.15783 -23.49052,-45.15901 -23.49024,-45.15834 -23.4893,-45.15847 -23.48869,-45.15977 -23.48887,-45.16037 -23.48727,-45.16024 -23.48676,-45.15943 -23.48725,-45.15955 -23.48647,-45.15893 -23.48561,-45.15813 -23.4862,-45.1576 -23.48615,-45.15879 -23.48452,-45.15749 -23.48482,-45.15692 -23.48414,-45.15754 -23.48247,-45.15588 -23.48236,-45.15587 -23.4818,-45.1564 -23.48176,-45.15588 -23.46414,-45.15337 -23.46276,-45.15302 -23.46193,-45.15029 -23.45991,-45.14982 -23.46024,-45.14972 -23.46129,-45.14863 -23.46174,-45.14773 -23.46069,-45.14814 -23.45991,-45.14859 -23.4593,-45.14598 -23.45667,-45.14563 -23.45565,-45.1433 -23.45849,-45.14122 -23.45804,-45.14084 -23.45887,-45.14229 -23.4602,-45.14319 -23.46027,-45.1439 -23.46148,-45.14264 -23.46202,-45.1415 -23.46188,-45.14023 -23.46117,-45.1398 -23.46027,-45.13925 -23.46093,-45.13852 -23.46041,-45.13869 -23.46141,-45.13565 -23.46167,-45.13464 -23.46264,-45.13217 -23.4627,-45.13224 -23.46324,-45.13349 -23.464,-45.13305 -23.46519,-45.13668 -23.46899,-45.13668 -23.46962,-45.1357 -23.47004,-45.13308 -23.4724,-45.132 -23.47396,-45.13192 -23.47539,-45.1328 -23.47646,-45.13315 -23.47773,-45.13723 -23.47678,-45.13951 -23.47793,-45.14017 -23.47974,-45.13919 -23.48209,-45.1392 -23.48315,-45.13856 -23.48351,-45.13892 -23.48437,-45.14166 -23.48577,-45.14355 -23.48596,-45.14544 -23.48556,-45.14589 -23.48583,-45.14672 -23.48833,-45.14632 -23.4888,-45.14454 -23.48922,-45.14427 -23.49151,-45.14871 -23.49258,-45.1514 -23.49156,-45.15328 -23.49158,-45.15453 -23.49117)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'rio-escuro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Saco da Ribeira (Praia do Lambert)', 'saco-da-ribeira-praia-do-lambert', 'sp-ubatuba-saco-da-ribeira-praia-do-lambert', true, 48)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.12905 -23.50789,-45.12865 -23.50632,-45.12944 -23.50624,-45.12854 -23.49656,-45.12733 -23.4972,-45.12549 -23.49664,-45.12405 -23.49697,-45.12067 -23.49502,-45.11851 -23.49451,-45.11794 -23.49819,-45.11738 -23.49871,-45.11917 -23.50124,-45.11982 -23.50116,-45.12023 -23.50062,-45.12086 -23.5005,-45.1226 -23.50109,-45.12434 -23.50337,-45.12407 -23.50322,-45.12391 -23.50384,-45.12243 -23.5035,-45.12306 -23.50373,-45.12315 -23.50444,-45.12207 -23.50423,-45.12261 -23.50507,-45.12161 -23.50487,-45.11885 -23.50886,-45.12157 -23.51195,-45.12539 -23.51122,-45.12905 -23.50789)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'saco-da-ribeira-praia-do-lambert'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Santa Rita', 'santa-rita', 'sp-ubatuba-santa-rita', true, 49)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.10223 -23.49964,-45.10262 -23.49929,-45.10239 -23.49866,-45.10195 -23.49902,-45.10223 -23.49964)),((-45.10228 -23.48981,-45.10075 -23.49014,-45.10051 -23.49067,-45.09929 -23.49139,-45.09857 -23.49285,-45.09958 -23.49447,-45.10069 -23.49443,-45.10295 -23.49652,-45.1034 -23.49694,-45.10325 -23.49758,-45.10451 -23.49807,-45.10471 -23.49685,-45.10282 -23.49517,-45.10287 -23.49303,-45.10374 -23.49166,-45.10297 -23.48996,-45.10228 -23.48981)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'santa-rita'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Sertão da Quina', 'sertao-da-quina', 'sp-ubatuba-sertao-da-quina', true, 50)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.24645 -23.53571,-45.25027 -23.53462,-45.25167 -23.53379,-45.25316 -23.53386,-45.25449 -23.53446,-45.2556 -23.53542,-45.25611 -23.53649,-45.25709 -23.53551,-45.258 -23.53421,-45.25796 -23.53369,-45.25601 -23.53135,-45.25663 -23.53116,-45.25869 -23.53157,-45.25848 -23.53062,-45.25986 -23.52946,-45.26032 -23.52845,-45.25992 -23.52827,-45.25782 -23.52908,-45.25778 -23.52738,-45.25567 -23.52821,-45.25407 -23.52783,-45.25305 -23.52756,-45.25389 -23.52614,-45.25517 -23.52692,-45.25574 -23.52649,-45.25574 -23.52564,-45.25504 -23.5249,-45.25382 -23.52444,-45.2534 -23.5232,-45.2523 -23.52332,-45.25137 -23.52273,-45.25074 -23.52122,-45.2509 -23.52078,-45.24977 -23.51993,-45.25097 -23.51938,-45.24961 -23.51785,-45.24331 -23.52306,-45.24217 -23.52647,-45.23873 -23.53006,-45.23704 -23.53249,-45.24283 -23.53799,-45.24503 -23.53618,-45.24645 -23.53571)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'sertao-da-quina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Sertão do Arariba', 'sertao-do-arariba', 'sp-ubatuba-sertao-do-arariba', true, 51)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.25543 -23.53525,-45.25327 -23.53389,-45.25167 -23.53379,-45.25027 -23.53462,-45.24503 -23.53618,-45.24283 -23.53799,-45.25548 -23.5457,-45.26344 -23.55111,-45.26329 -23.55039,-45.26433 -23.54952,-45.26359 -23.54791,-45.26445 -23.54723,-45.26584 -23.5446,-45.26505 -23.54453,-45.26332 -23.54556,-45.2618 -23.5459,-45.26107 -23.54575,-45.26055 -23.544,-45.26071 -23.54342,-45.26133 -23.54293,-45.26431 -23.54236,-45.26593 -23.54267,-45.26639 -23.54171,-45.26503 -23.54045,-45.26609 -23.53917,-45.26387 -23.53809,-45.26302 -23.53854,-45.2623 -23.53815,-45.25924 -23.53807,-45.25709 -23.53551,-45.25611 -23.53649,-45.25543 -23.53525)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'sertao-do-arariba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Sertão do Engenho Velho', 'sertao-do-engenho-velho', 'sp-ubatuba-sertao-do-engenho-velho', true, 52)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.18472 -23.49838,-45.18287 -23.50326,-45.18259 -23.51132,-45.1932 -23.5109,-45.19717 -23.50903,-45.19849 -23.5076,-45.20329 -23.50556,-45.20272 -23.50479,-45.20283 -23.50352,-45.20167 -23.50257,-45.20091 -23.50228,-45.19945 -23.50253,-45.19991 -23.49977,-45.19948 -23.49839,-45.19785 -23.49745,-45.19613 -23.49702,-45.19526 -23.49614,-45.19497 -23.49454,-45.19576 -23.49264,-45.19613 -23.49078,-45.19591 -23.49006,-45.19442 -23.48947,-45.19292 -23.48755,-45.19139 -23.48674,-45.1904 -23.48569,-45.18979 -23.48563,-45.18885 -23.48661,-45.18653 -23.48721,-45.18582 -23.48951,-45.18435 -23.49026,-45.18436 -23.4908,-45.18507 -23.4914,-45.18729 -23.49085,-45.18837 -23.49106,-45.19009 -23.49324,-45.18913 -23.49477,-45.18619 -23.49557,-45.18634 -23.49734,-45.1858 -23.4981,-45.18472 -23.49838)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'sertao-do-engenho-velho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Sertão do Ingá', 'sertao-do-inga', 'sp-ubatuba-sertao-do-inga', true, 53)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.22884 -23.51984,-45.23414 -23.52394,-45.23431 -23.52474,-45.23364 -23.52509,-45.23466 -23.52649,-45.23613 -23.5255,-45.23867 -23.52741,-45.23907 -23.52663,-45.24106 -23.52586,-45.24217 -23.52647,-45.24299 -23.52427,-45.24188 -23.52398,-45.2419 -23.52313,-45.24091 -23.52128,-45.24039 -23.52078,-45.23977 -23.52118,-45.2385 -23.52085,-45.23793 -23.5213,-45.23733 -23.52174,-45.23391 -23.51944,-45.23276 -23.51707,-45.23161 -23.51803,-45.23073 -23.51702,-45.22861 -23.51676,-45.22884 -23.51984)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'sertao-do-inga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Sertão do Meio', 'sertao-do-meio', 'sp-ubatuba-sertao-do-meio', true, 54)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.24331 -23.52306,-45.24961 -23.51785,-45.24855 -23.51826,-45.2482 -23.51792,-45.2493 -23.51585,-45.24936 -23.51487,-45.24757 -23.51615,-45.24638 -23.51538,-45.24732 -23.51081,-45.24596 -23.5117,-45.24505 -23.51299,-45.24431 -23.51298,-45.24191 -23.5105,-45.24161 -23.51136,-45.24008 -23.51166,-45.24041 -23.51427,-45.24186 -23.51918,-45.24166 -23.52031,-45.2432 -23.52124,-45.24331 -23.52306)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'sertao-do-meio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Sertão do Perequê-Mirim', 'sertao-do-pereque-mirim', 'sp-ubatuba-sertao-do-pereque-mirim', true, 55)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.10795 -23.47986,-45.10847 -23.48043,-45.10817 -23.48184,-45.10714 -23.48229,-45.10749 -23.48325,-45.10937 -23.48241,-45.11317 -23.48439,-45.11688 -23.48451,-45.12257 -23.48378,-45.12482 -23.48416,-45.1239 -23.48276,-45.12388 -23.48196,-45.1268 -23.47909,-45.12612 -23.47898,-45.12263 -23.47997,-45.12091 -23.47894,-45.12111 -23.47813,-45.12247 -23.47826,-45.12391 -23.47849,-45.12039 -23.47663,-45.11972 -23.47574,-45.12011 -23.47481,-45.12214 -23.47344,-45.12222 -23.47249,-45.12135 -23.47162,-45.11828 -23.47026,-45.11637 -23.47129,-45.11352 -23.47142,-45.11165 -23.47322,-45.10925 -23.47368,-45.10787 -23.47449,-45.10721 -23.47624,-45.10553 -23.47743,-45.10795 -23.47986)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'sertao-do-pereque-mirim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Sesmaria', 'sesmaria', 'sp-ubatuba-sesmaria', true, 56)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.09447 -23.47213,-45.0977 -23.46959,-45.09866 -23.46955,-45.09962 -23.47014,-45.10139 -23.46967,-45.10066 -23.46863,-45.10089 -23.46754,-45.09727 -23.46551,-45.09708 -23.46443,-45.09445 -23.4634,-45.09194 -23.45919,-45.08909 -23.45602,-45.08816 -23.45648,-45.0883 -23.4582,-45.08799 -23.45852,-45.08674 -23.45772,-45.08414 -23.46034,-45.08344 -23.45975,-45.08271 -23.45974,-45.07987 -23.4595,-45.07854 -23.46018,-45.07463 -23.46119,-45.07266 -23.46442,-45.07373 -23.46607,-45.07408 -23.46771,-45.07614 -23.46843,-45.07697 -23.46834,-45.07581 -23.46549,-45.08077 -23.46697,-45.08336 -23.46635,-45.08829 -23.47072,-45.0907 -23.47125,-45.0928 -23.47231,-45.09447 -23.47213)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'sesmaria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Silop', 'silop', 'sp-ubatuba-silop', true, 57)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.08545 -23.44187,-45.0859 -23.43409,-45.08555 -23.43356,-45.08344 -23.43266,-45.08303 -23.4328,-45.0834 -23.43785,-45.08347 -23.43932,-45.08273 -23.43935,-45.08286 -23.44317,-45.08476 -23.44247,-45.08528 -23.44261,-45.08545 -23.44187)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'silop'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Sumaré', 'sumare', 'sp-ubatuba-sumare', true, 58)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.08776 -23.43725,-45.08723 -23.43557,-45.0859 -23.43409,-45.0856 -23.4394,-45.08532 -23.44264,-45.08716 -23.44057,-45.08775 -23.43885,-45.08776 -23.43725)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'sumare'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Sumidouro', 'sumidouro', 'sp-ubatuba-sumidouro', true, 59)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.0656 -23.4042,-45.06421 -23.40354,-45.06274 -23.4054,-45.05964 -23.405,-45.05961 -23.40545,-45.06057 -23.40553,-45.06018 -23.40627,-45.0606 -23.40657,-45.06047 -23.40685,-45.05956 -23.40644,-45.05926 -23.40719,-45.05954 -23.40768,-45.059 -23.40779,-45.05876 -23.40713,-45.05798 -23.40796,-45.05747 -23.40799,-45.05857 -23.40978,-45.05826 -23.41039,-45.05749 -23.41059,-45.05751 -23.41195,-45.06022 -23.40852,-45.06134 -23.40829,-45.06242 -23.40867,-45.06749 -23.41226,-45.06778 -23.41311,-45.06744 -23.4151,-45.0676 -23.41697,-45.07016 -23.41637,-45.0706 -23.41543,-45.07072 -23.41243,-45.07166 -23.41113,-45.07004 -23.40738,-45.07105 -23.40609,-45.07183 -23.40661,-45.07517 -23.40676,-45.07267 -23.40479,-45.06991 -23.40529,-45.0692 -23.40471,-45.06837 -23.40507,-45.06693 -23.40496,-45.0659 -23.40451,-45.06578 -23.40397,-45.0656 -23.4042)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'sumidouro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Tabatinga', 'tabatinga', 'sp-ubatuba-tabatinga', true, 60)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.25784 -23.56208,-45.24905 -23.56985,-45.25039 -23.57181,-45.24857 -23.57331,-45.25707 -23.57351,-45.25971 -23.57523,-45.26036 -23.57475,-45.26002 -23.574,-45.26645 -23.57605,-45.27242 -23.5785,-45.27339 -23.57935,-45.27617 -23.5789,-45.27668 -23.57834,-45.27608 -23.57813,-45.27563 -23.57785,-45.27445 -23.57822,-45.27361 -23.57736,-45.27472 -23.5757,-45.27594 -23.57594,-45.27624 -23.57556,-45.27503 -23.57495,-45.27396 -23.57554,-45.27415 -23.57428,-45.27265 -23.57334,-45.27383 -23.57287,-45.27385 -23.57256,-45.27347 -23.57231,-45.27253 -23.57278,-45.27213 -23.57259,-45.27418 -23.57158,-45.27387 -23.5699,-45.27426 -23.56914,-45.2732 -23.56869,-45.27366 -23.56714,-45.27351 -23.5662,-45.27204 -23.56502,-45.27185 -23.5622,-45.2729 -23.56152,-45.27184 -23.55999,-45.26817 -23.56163,-45.2671 -23.56258,-45.26561 -23.56303,-45.26394 -23.56455,-45.26324 -23.56452,-45.26243 -23.56288,-45.2593 -23.56086,-45.25784 -23.56208)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'tabatinga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Taquaral', 'taquaral', 'sp-ubatuba-taquaral', true, 61)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.07983 -23.40287,-45.07504 -23.4008,-45.07948 -23.40102,-45.08479 -23.39955,-45.08768 -23.39792,-45.08996 -23.39861,-45.09273 -23.39849,-45.09295 -23.39773,-45.08735 -23.39544,-45.08715 -23.39457,-45.08834 -23.39262,-45.08804 -23.39042,-45.08667 -23.39088,-45.08447 -23.39098,-45.08171 -23.39223,-45.08 -23.39216,-45.07938 -23.39357,-45.0787 -23.3929,-45.07736 -23.39332,-45.0768 -23.39308,-45.07676 -23.39205,-45.0786 -23.39178,-45.08021 -23.38969,-45.0789 -23.3884,-45.07877 -23.38758,-45.08044 -23.38555,-45.08025 -23.38301,-45.08075 -23.38195,-45.08071 -23.38097,-45.07953 -23.38293,-45.07294 -23.39012,-45.07202 -23.39332,-45.07082 -23.39359,-45.06834 -23.39509,-45.06573 -23.39793,-45.0645 -23.40006,-45.06506 -23.40126,-45.06435 -23.40227,-45.06421 -23.40354,-45.0656 -23.4042,-45.06578 -23.40397,-45.0659 -23.40451,-45.06737 -23.40506,-45.0692 -23.40471,-45.06991 -23.40529,-45.0708 -23.40527,-45.07267 -23.40479,-45.07517 -23.40676,-45.07476 -23.40542,-45.07495 -23.40451,-45.07983 -23.40287)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'taquaral'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Tenório (Praia Vermelha)', 'tenorio-praia-vermelha', 'sp-ubatuba-tenorio-praia-vermelha', true, 62)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.05814 -23.46787,-45.05835 -23.46832,-45.05874 -23.46823,-45.0587 -23.46789,-45.05814 -23.46787)),((-45.05963 -23.4629,-45.05729 -23.46157,-45.05661 -23.46156,-45.05597 -23.46067,-45.05433 -23.4605,-45.055 -23.45842,-45.05292 -23.45752,-45.05001 -23.45907,-45.04508 -23.4602,-45.04403 -23.46144,-45.04478 -23.46109,-45.04503 -23.46153,-45.04657 -23.46136,-45.05027 -23.4645,-45.05159 -23.4658,-45.05155 -23.46714,-45.05215 -23.46798,-45.05336 -23.46785,-45.05298 -23.46679,-45.0535 -23.46557,-45.05627 -23.46492,-45.05815 -23.46541,-45.05843 -23.46587,-45.05778 -23.46648,-45.05823 -23.46683,-45.05836 -23.46773,-45.05887 -23.4678,-45.05966 -23.4671,-45.06095 -23.4646,-45.05963 -23.4629)),((-45.05247 -23.46864,-45.05275 -23.4684,-45.05253 -23.4682,-45.05218 -23.46808,-45.05247 -23.46864)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'tenorio-praia-vermelha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Toninhas (Praias Godói, Xanda e Fora)', 'toninhas-praias-godoi-xanda-e-fora', 'sp-ubatuba-toninhas-praias-godoi-xanda-e-fora', true, 63)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.08238 -23.49361,-45.08399 -23.48984,-45.0822 -23.49048,-45.08163 -23.49018,-45.08125 -23.48931,-45.08144 -23.48816,-45.08276 -23.48615,-45.08258 -23.4845,-45.08134 -23.48307,-45.07758 -23.48162,-45.07676 -23.48092,-45.07727 -23.4777,-45.07321 -23.47873,-45.07111 -23.48006,-45.07081 -23.4804,-45.07169 -23.48079,-45.07398 -23.48644,-45.07428 -23.48893,-45.0738 -23.49119,-45.07234 -23.49358,-45.06957 -23.49268,-45.06796 -23.49293,-45.06706 -23.49257,-45.0668 -23.4929,-45.06753 -23.49394,-45.06757 -23.49487,-45.07043 -23.4971,-45.07149 -23.49722,-45.0724 -23.49851,-45.07346 -23.49899,-45.07377 -23.50088,-45.07441 -23.50084,-45.07555 -23.50211,-45.07694 -23.50255,-45.07739 -23.5038,-45.07726 -23.50455,-45.07708 -23.50505,-45.07619 -23.50538,-45.07688 -23.50688,-45.07913 -23.5084,-45.0811 -23.50914,-45.08044 -23.5107,-45.08139 -23.5128,-45.07977 -23.51312,-45.08106 -23.51499,-45.08024 -23.51655,-45.0816 -23.5185,-45.08147 -23.51991,-45.08194 -23.52071,-45.08142 -23.52133,-45.08328 -23.52147,-45.08319 -23.51521,-45.08369 -23.51212,-45.08323 -23.5095,-45.0829 -23.50864,-45.08196 -23.50851,-45.08115 -23.50731,-45.08131 -23.50466,-45.08097 -23.5038,-45.07687 -23.50129,-45.07659 -23.50074,-45.07669 -23.49924,-45.07931 -23.49709,-45.08112 -23.49738,-45.08238 -23.49361)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'toninhas-praias-godoi-xanda-e-fora'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Ubatumirim', 'ubatumirim', 'sp-ubatuba-ubatumirim', true, 64)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-44.88319 -23.34572,-44.88467 -23.34289,-44.88708 -23.34004,-44.88722 -23.33903,-44.88764 -23.33872,-44.88926 -23.33875,-44.89444 -23.33658,-44.90311 -23.3344,-44.90801 -23.33407,-44.90892 -23.33556,-44.91157 -23.33624,-44.91234 -23.3375,-44.91096 -23.3386,-44.91192 -23.34098,-44.92211 -23.33177,-44.91601 -23.32959,-44.91334 -23.3282,-44.91115 -23.3262,-44.90907 -23.32298,-44.90764 -23.32061,-44.90623 -23.31911,-44.90431 -23.31815,-44.90097 -23.31746,-44.89344 -23.31816,-44.88814 -23.3214,-44.88398 -23.32784,-44.8815 -23.33324,-44.87465 -23.3426,-44.8755 -23.34763,-44.87716 -23.34897,-44.87764 -23.35098,-44.87948 -23.35296,-44.88255 -23.35387,-44.88375 -23.35343,-44.88496 -23.35489,-44.88799 -23.355,-44.8876 -23.35403,-44.88512 -23.35257,-44.88439 -23.35155,-44.8839 -23.35129,-44.88296 -23.35199,-44.88237 -23.35108,-44.88217 -23.34876,-44.88319 -23.34572)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'ubatumirim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ubatuba', 'ubatuba', 'Umuarama', 'umuarama', 'sp-ubatuba-umuarama', true, 65)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ubatuba', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.07747 -23.43555,-45.07791 -23.44084,-45.08116 -23.44186,-45.08043 -23.44395,-45.08096 -23.44411,-45.08182 -23.44323,-45.08288 -23.44321,-45.08273 -23.43935,-45.08347 -23.43932,-45.08313 -23.43527,-45.08303 -23.4328,-45.08386 -23.43275,-45.0855 -23.43348,-45.08352 -23.43099,-45.08031 -23.43073,-45.08016 -23.43147,-45.07824 -23.43134,-45.07873 -23.43468,-45.07738 -23.43466,-45.07747 -23.43555)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ubatuba' AND n.slug = 'umuarama'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Vinhedo (3556701) — 19 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'vinhedo', 'Vinhedo', '/maps/sp-vinhedo.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'Benedito Storani/Distrito Industrial', 'benedito-storani-distrito-industrial', 'sp-vinhedo-benedito-storani-distrito-industrial', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.01509 -23.0611,-47.0134 -23.0613,-47.01303 -23.06046,-47.01207 -23.06017,-47.00902 -23.06062,-47.00905 -23.06021,-47.0082 -23.06,-47.00803 -23.05951,-47.00722 -23.05988,-47.00671 -23.05924,-47.00585 -23.05918,-47.0058 -23.05851,-47.00513 -23.05832,-47.00531 -23.05735,-47.00652 -23.05681,-47.00719 -23.05508,-47.00713 -23.05381,-47.0066 -23.05352,-47.00592 -23.05385,-47.00537 -23.05318,-47.00501 -23.05365,-47.00357 -23.05359,-47.00163 -23.05188,-47.0005 -23.05239,-46.9994 -23.05408,-46.99948 -23.05498,-46.99853 -23.05675,-46.99857 -23.06079,-46.99809 -23.06175,-46.99467 -23.06167,-46.99381 -23.06134,-46.98136 -23.07775,-46.98187 -23.07817,-46.98359 -23.07829,-46.98361 -23.07979,-46.98429 -23.08085,-46.98455 -23.08048,-46.98597 -23.0809,-46.98652 -23.08218,-46.98832 -23.08148,-46.98937 -23.08177,-46.9897 -23.08259,-46.98958 -23.08461,-46.99066 -23.08656,-46.99115 -23.08719,-46.99287 -23.08652,-46.99447 -23.08685,-46.9951 -23.08866,-46.99526 -23.09055,-46.99692 -23.09074,-46.99784 -23.09148,-47.01224 -23.07918,-47.01393 -23.0791,-47.01803 -23.07747,-47.02812 -23.0659,-47.03328 -23.06215,-47.03728 -23.06042,-47.03774 -23.05704,-47.03754 -23.05644,-47.03686 -23.05643,-47.03549 -23.05564,-47.03452 -23.05581,-47.03208 -23.05722,-47.03144 -23.05732,-47.031 -23.05697,-47.03078 -23.05745,-47.03029 -23.05733,-47.02968 -23.05642,-47.02863 -23.05622,-47.02728 -23.0572,-47.02722 -23.06009,-47.02674 -23.05999,-47.02631 -23.06043,-47.02599 -23.06138,-47.02436 -23.06171,-47.02367 -23.0599,-47.02313 -23.06051,-47.02301 -23.06149,-47.02246 -23.06168,-47.02079 -23.06118,-47.02067 -23.06056,-47.01949 -23.06067,-47.01873 -23.06027,-47.01731 -23.06022,-47.01715 -23.0608,-47.0157 -23.06056,-47.01553 -23.06096,-47.01524 -23.06062,-47.01488 -23.06084,-47.01509 -23.0611)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'benedito-storani-distrito-industrial'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'Bosque', 'bosque', 'sp-vinhedo-bosque', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.9733 -23.0091,-46.97491 -23.00721,-46.97701 -23.00706,-46.97838 -23.0064,-46.96356 -23.00659,-46.96324 -23.01049,-46.95737 -23.02319,-46.95667 -23.02368,-46.95824 -23.02482,-46.95975 -23.02507,-46.96522 -23.02735,-46.96628 -23.02782,-46.96666 -23.02912,-46.96664 -23.0284,-46.96794 -23.02563,-46.96998 -23.02379,-46.97113 -23.02132,-46.9733 -23.02085,-46.9743 -23.01944,-46.97707 -23.01728,-46.97401 -23.01599,-46.97456 -23.01523,-46.97194 -23.01413,-46.97376 -23.01389,-46.9733 -23.0091)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'bosque'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'Buracão', 'buracao', 'sp-vinhedo-buracao', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.95735 -23.06362,-46.95718 -23.06471,-46.95646 -23.06586,-46.95749 -23.06711,-46.95868 -23.06742,-46.95931 -23.0681,-46.96076 -23.06752,-46.96155 -23.06619,-46.96244 -23.06598,-46.9641 -23.06439,-46.96615 -23.06394,-46.9675 -23.06498,-46.96776 -23.06455,-46.96954 -23.06424,-46.96993 -23.06382,-46.97003 -23.06299,-46.96967 -23.06257,-46.97054 -23.06011,-46.96659 -23.0589,-46.96348 -23.05577,-46.96205 -23.05602,-46.95965 -23.05833,-46.95934 -23.05968,-46.95843 -23.06059,-46.95735 -23.06362)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'buracao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'Cachoeira', 'cachoeira', 'sp-vinhedo-cachoeira', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.95041 -23.03776,-46.94841 -23.03814,-46.94686 -23.04058,-46.94542 -23.04092,-46.94425 -23.04215,-46.94469 -23.04281,-46.94442 -23.04526,-46.94529 -23.04573,-46.94705 -23.04591,-46.94792 -23.04526,-46.94925 -23.04281,-46.9516 -23.04169,-46.95247 -23.04192,-46.95316 -23.04128,-46.95324 -23.04068,-46.95525 -23.03941,-46.95615 -23.03977,-46.95602 -23.04071,-46.95587 -23.04166,-46.95725 -23.04335,-46.95627 -23.04452,-46.96179 -23.0498,-46.9626 -23.04847,-46.96629 -23.0365,-46.97049 -23.03047,-46.96744 -23.03008,-46.96676 -23.02938,-46.96625 -23.0278,-46.9633 -23.02653,-46.96187 -23.02936,-46.95859 -23.03351,-46.95449 -23.03503,-46.95303 -23.03517,-46.95041 -23.03776)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'cachoeira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'Caixa D''água', 'caixa-d-agua', 'sp-vinhedo-caixa-d-agua', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.92171 -23.042,-46.92256 -23.03944,-46.92694 -23.03769,-46.92703 -23.03536,-46.92787 -23.03399,-46.92164 -23.03083,-46.92026 -23.03232,-46.9196 -23.03493,-46.91838 -23.03694,-46.91685 -23.03749,-46.91554 -23.03689,-46.9165 -23.03363,-46.91805 -23.03215,-46.91831 -23.03135,-46.91925 -23.03104,-46.91928 -23.03039,-46.91978 -23.02996,-46.92109 -23.03058,-46.92456 -23.02674,-46.92065 -23.02539,-46.91947 -23.02706,-46.91737 -23.0281,-46.91618 -23.02978,-46.91555 -23.0294,-46.91468 -23.02975,-46.91404 -23.03061,-46.91312 -23.03536,-46.91266 -23.0356,-46.91254 -23.03463,-46.90835 -23.03133,-46.90788 -23.03103,-46.90519 -23.03113,-46.9054 -23.03314,-46.90508 -23.03438,-46.90354 -23.03578,-46.90343 -23.03631,-46.90485 -23.03857,-46.90679 -23.03848,-46.90886 -23.03915,-46.91088 -23.03921,-46.91243 -23.04042,-46.91321 -23.04187,-46.91477 -23.04102,-46.9155 -23.04118,-46.91681 -23.04197,-46.918 -23.04357,-46.91884 -23.04353,-46.92154 -23.04475,-46.9218 -23.04555,-46.92348 -23.04749,-46.92895 -23.04598,-46.92841 -23.04235,-46.92413 -23.04673,-46.9229 -23.0452,-46.92152 -23.04469,-46.92171 -23.042)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'caixa-d-agua'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'Capela', 'capela', 'sp-vinhedo-capela', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.00895 -23.05322,-47.01042 -23.05408,-47.01091 -23.05483,-47.01035 -23.0563,-47.0111 -23.05616,-47.0118 -23.05681,-47.01213 -23.05842,-47.01356 -23.05836,-47.01295 -23.05559,-47.01401 -23.05382,-47.01398 -23.05217,-47.01608 -23.05011,-47.0158 -23.04998,-47.01679 -23.04764,-47.01616 -23.04688,-47.01715 -23.0467,-47.01701 -23.04495,-47.0178 -23.04342,-47.01831 -23.04351,-47.01779 -23.04283,-47.01812 -23.04176,-47.01741 -23.04122,-47.01412 -23.04075,-47.01492 -23.03915,-47.0156 -23.03859,-47.0144 -23.03792,-47.01479 -23.0377,-47.01555 -23.03566,-47.00996 -23.03564,-47.00964 -23.03645,-47.00918 -23.03624,-47.00974 -23.03474,-47.00969 -23.03323,-47.00783 -23.03126,-47.00587 -23.03229,-47.00438 -23.03364,-47.00227 -23.03358,-47.00194 -23.03609,-46.99968 -23.0388,-47.0009 -23.03986,-47.00297 -23.0431,-47.00273 -23.04499,-47.00348 -23.04661,-46.99868 -23.05447,-46.99371 -23.06129,-46.99467 -23.06167,-46.99809 -23.06175,-46.99857 -23.06079,-46.9985 -23.05945,-46.99871 -23.0581,-46.99837 -23.0579,-46.99878 -23.0576,-46.99853 -23.05675,-46.99948 -23.05498,-46.9994 -23.05408,-47.0005 -23.05239,-47.00152 -23.05186,-47.00357 -23.05359,-47.00501 -23.05365,-47.00537 -23.05318,-47.00592 -23.05385,-47.0066 -23.05352,-47.00713 -23.05381,-47.00719 -23.05508,-47.00652 -23.05681,-47.00531 -23.05735,-47.00513 -23.05832,-47.0058 -23.05851,-47.00585 -23.05918,-47.00671 -23.05924,-47.00722 -23.05988,-47.00803 -23.05951,-47.0082 -23.06,-47.00905 -23.06021,-47.00902 -23.06062,-47.01084 -23.06047,-47.00916 -23.05944,-47.0087 -23.0587,-47.00926 -23.05456,-47.00895 -23.05322)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'capela'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'Centro', 'centro', 'sp-vinhedo-centro', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.97168 -23.03835,-46.97211 -23.03765,-46.97439 -23.03955,-46.97749 -23.03615,-46.977 -23.03601,-46.97725 -23.03413,-46.97846 -23.03207,-46.97924 -23.02688,-46.9811 -23.02406,-46.98049 -23.02367,-46.98087 -23.02258,-46.98023 -23.02118,-46.98033 -23.02058,-46.97483 -23.01912,-46.97297 -23.02094,-46.97113 -23.02132,-46.96998 -23.02379,-46.96799 -23.02554,-46.96662 -23.02849,-46.96676 -23.02938,-46.96744 -23.03008,-46.97049 -23.03047,-46.96744 -23.03461,-46.96781 -23.03568,-46.96725 -23.03615,-46.96731 -23.03886,-46.96796 -23.04062,-46.96896 -23.03976,-46.97083 -23.04001,-46.97168 -23.03835)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'Do Moinho', 'do-moinho', 'sp-vinhedo-do-moinho', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.01155 -23.09913,-47.01232 -23.09913,-47.0132 -23.09848,-47.01448 -23.09691,-47.01508 -23.09476,-47.01629 -23.09338,-47.0164 -23.09175,-47.01564 -23.08724,-47.016 -23.0866,-47.01839 -23.08495,-47.01969 -23.0857,-47.02076 -23.08494,-47.02177 -23.08481,-47.02209 -23.08397,-47.02398 -23.08385,-47.02439 -23.08279,-47.02447 -23.07975,-47.02723 -23.0769,-47.02947 -23.07592,-47.02762 -23.07229,-47.02772 -23.07136,-47.02918 -23.07048,-47.02979 -23.0692,-47.03043 -23.06882,-47.03474 -23.06887,-47.03516 -23.06688,-47.03618 -23.06597,-47.03805 -23.06556,-47.03821 -23.06483,-47.03739 -23.0624,-47.03763 -23.06144,-47.03728 -23.06042,-47.03328 -23.06215,-47.02812 -23.0659,-47.01803 -23.07747,-47.01393 -23.0791,-47.01224 -23.07918,-46.99784 -23.09148,-46.99848 -23.09314,-46.99809 -23.09407,-46.99709 -23.09479,-46.99814 -23.09551,-46.9994 -23.09561,-46.99859 -23.09686,-46.99904 -23.09766,-46.99838 -23.09903,-46.99752 -23.09918,-46.99638 -23.10104,-46.99599 -23.10288,-46.99612 -23.10462,-46.99493 -23.10469,-46.99421 -23.1066,-46.99296 -23.10776,-46.99463 -23.10857,-46.99435 -23.10977,-46.99566 -23.11144,-46.99501 -23.11204,-46.9954 -23.11371,-46.99473 -23.11488,-46.99539 -23.11546,-46.99722 -23.11317,-47.00004 -23.11151,-47.00139 -23.10967,-47.00287 -23.10866,-47.00353 -23.10749,-47.00384 -23.10403,-47.00496 -23.10211,-47.00696 -23.10187,-47.00843 -23.10013,-47.01155 -23.09913)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'do-moinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'João XXIII', 'joao-xxiii', 'sp-vinhedo-joao-xxiii', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.97649 -23.00712,-46.97483 -23.00725,-46.9733 -23.0091,-46.97376 -23.01389,-46.97194 -23.01413,-46.97456 -23.01523,-46.97401 -23.01599,-46.97707 -23.01728,-46.97483 -23.01912,-46.98035 -23.02059,-46.98023 -23.02118,-46.98087 -23.02258,-46.98052 -23.02357,-46.98098 -23.02398,-46.98129 -23.02357,-46.98219 -23.02123,-46.98148 -23.01614,-46.98164 -23.01435,-46.98315 -23.01069,-46.98613 -23.0063,-46.97838 -23.0064,-46.97649 -23.00712)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'joao-xxiii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'Marambaia', 'marambaia', 'sp-vinhedo-marambaia', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.99685 -23.05714,-47.00326 -23.04725,-47.00347 -23.04624,-47.00273 -23.04494,-47.00299 -23.04317,-47.0009 -23.03986,-46.99928 -23.03835,-46.99716 -23.03709,-46.99508 -23.03703,-46.99436 -23.0349,-46.99323 -23.03399,-46.99287 -23.03255,-46.99081 -23.03177,-46.98795 -23.03254,-46.98712 -23.03254,-46.98415 -23.04222,-46.98492 -23.04485,-46.98499 -23.04776,-46.98603 -23.04953,-46.98615 -23.05207,-46.98731 -23.05362,-46.98941 -23.05498,-46.99371 -23.06129,-46.99685 -23.05714)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'marambaia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'Nova Vinhedo', 'nova-vinhedo', 'sp-vinhedo-nova-vinhedo', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.99107 -23.02703,-46.99463 -23.02552,-46.99169 -23.0227,-46.98956 -23.01879,-46.98906 -23.01618,-46.9896 -23.01221,-46.98802 -23.00837,-46.98624 -23.01355,-46.98559 -23.01343,-46.98586 -23.0122,-46.98372 -23.01179,-46.98362 -23.01225,-46.98257 -23.01201,-46.98147 -23.01528,-46.98216 -23.02145,-46.9811 -23.02406,-46.9793 -23.02669,-46.9819 -23.02646,-46.98435 -23.0288,-46.98583 -23.02905,-46.98789 -23.03024,-46.98879 -23.02838,-46.98983 -23.02745,-46.99107 -23.02703)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'nova-vinhedo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'Observatório', 'observatorio', 'sp-vinhedo-observatorio', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.95711 -23.00667,-46.95661 -23.00796,-46.95512 -23.00945,-46.95464 -23.01184,-46.95299 -23.01272,-46.95134 -23.01604,-46.95056 -23.01629,-46.94929 -23.01573,-46.9477 -23.01688,-46.94535 -23.01745,-46.94993 -23.01809,-46.95128 -23.01898,-46.95288 -23.0216,-46.95546 -23.02281,-46.95667 -23.02368,-46.95737 -23.02319,-46.96328 -23.01034,-46.96356 -23.00659,-46.95711 -23.00667)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'observatorio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'Paiol Velho', 'paiol-velho', 'sp-vinhedo-paiol-velho', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.9561 -23.06556,-46.95646 -23.06586,-46.95718 -23.06471,-46.9576 -23.06262,-46.95843 -23.06059,-46.95934 -23.05968,-46.95965 -23.05833,-46.96205 -23.05602,-46.96363 -23.05569,-46.96459 -23.05274,-46.96577 -23.05182,-46.96347 -23.05059,-46.96153 -23.05127,-46.96236 -23.05026,-46.96319 -23.04757,-46.9648 -23.0449,-46.96401 -23.04563,-46.96354 -23.04543,-46.96235 -23.04901,-46.96092 -23.05053,-46.95919 -23.05089,-46.95592 -23.05029,-46.95398 -23.05096,-46.94988 -23.05596,-46.94539 -23.06027,-46.94476 -23.06148,-46.94485 -23.06568,-46.94564 -23.06516,-46.94742 -23.06523,-46.94912 -23.06359,-46.95266 -23.06426,-46.95387 -23.0637,-46.95423 -23.06546,-46.9561 -23.06556)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'paiol-velho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'Pinheirinho', 'pinheirinho', 'sp-vinhedo-pinheirinho', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.97097 -23.05912,-46.97721 -23.05399,-46.97824 -23.04906,-46.97896 -23.04816,-46.98024 -23.04773,-46.98092 -23.04646,-46.98255 -23.04517,-46.98439 -23.0419,-46.98524 -23.03899,-46.98477 -23.03899,-46.98459 -23.03967,-46.98367 -23.03875,-46.98152 -23.04045,-46.98016 -23.04021,-46.97671 -23.03703,-46.97439 -23.03955,-46.97346 -23.03883,-46.97211 -23.03765,-46.97083 -23.04001,-46.96896 -23.03976,-46.96796 -23.04062,-46.96731 -23.03886,-46.96725 -23.03615,-46.96781 -23.03568,-46.96744 -23.03461,-46.96606 -23.03711,-46.96354 -23.04543,-46.96409 -23.04563,-46.9648 -23.0449,-46.96319 -23.04757,-46.96236 -23.05026,-46.96153 -23.05127,-46.96347 -23.05059,-46.96577 -23.05182,-46.96459 -23.05274,-46.96427 -23.05434,-46.96348 -23.05577,-46.96659 -23.0589,-46.97054 -23.06011,-46.97025 -23.06144,-46.97243 -23.06386,-46.97415 -23.06111,-46.9735 -23.06111,-46.97295 -23.06061,-46.97317 -23.06009,-46.97083 -23.05932,-46.97097 -23.05912)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'pinheirinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'Santa Cândida', 'santa-candida', 'sp-vinhedo-santa-candida', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.02938 -23.05636,-47.03072 -23.05745,-47.031 -23.05697,-47.03144 -23.05732,-47.03208 -23.05722,-47.03527 -23.05564,-47.03754 -23.05644,-47.03722 -23.0548,-47.0375 -23.0533,-47.03872 -23.052,-47.04158 -23.05058,-47.03973 -23.04906,-47.0389 -23.04739,-47.03611 -23.04417,-47.03531 -23.04404,-47.03296 -23.04495,-47.03209 -23.04459,-47.03252 -23.04113,-47.03114 -23.03912,-47.03324 -23.03609,-47.03364 -23.0345,-47.03326 -23.03422,-47.03078 -23.03511,-47.02942 -23.0349,-47.02804 -23.03389,-47.02724 -23.0317,-47.02385 -23.02973,-47.02276 -23.03009,-47.02173 -23.03124,-47.02042 -23.03153,-47.01944 -23.0328,-47.01858 -23.02999,-47.01531 -23.02971,-47.0135 -23.02811,-47.01152 -23.03158,-47.00996 -23.03564,-47.01555 -23.03566,-47.01479 -23.0377,-47.0144 -23.03792,-47.0156 -23.03859,-47.01492 -23.03915,-47.01412 -23.04075,-47.01741 -23.04122,-47.01812 -23.04176,-47.01779 -23.04283,-47.01831 -23.04351,-47.0178 -23.04342,-47.01701 -23.04495,-47.01715 -23.0467,-47.01616 -23.04688,-47.01679 -23.04764,-47.0158 -23.04998,-47.01608 -23.05011,-47.01398 -23.05217,-47.01401 -23.05382,-47.01295 -23.05559,-47.01356 -23.05836,-47.01213 -23.05842,-47.0118 -23.05681,-47.0111 -23.05616,-47.01035 -23.0563,-47.01091 -23.05483,-47.01042 -23.05408,-47.00895 -23.05322,-47.00926 -23.05456,-47.00884 -23.05602,-47.00878 -23.05892,-47.01084 -23.06047,-47.01207 -23.06017,-47.01303 -23.06046,-47.0134 -23.0613,-47.01461 -23.06131,-47.01524 -23.06062,-47.01553 -23.06096,-47.0157 -23.06056,-47.01715 -23.0608,-47.01731 -23.06022,-47.01873 -23.06027,-47.01949 -23.06067,-47.02067 -23.06056,-47.02079 -23.06118,-47.02246 -23.06168,-47.02301 -23.06149,-47.02313 -23.06051,-47.02373 -23.0599,-47.0237 -23.06064,-47.02465 -23.06179,-47.02614 -23.0613,-47.02592 -23.06101,-47.02631 -23.06043,-47.02674 -23.05999,-47.0272 -23.06013,-47.02731 -23.05717,-47.02855 -23.05625,-47.02938 -23.05636)),((-46.9912 -23.00969,-46.9896 -23.01049,-46.99002 -23.01111,-46.99039 -23.0108,-46.99185 -23.00969,-46.99267 -23.00978,-46.99331 -23.00919,-46.99218 -23.0091,-46.9912 -23.00969)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'santa-candida'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'Santa Claudina', 'santa-claudina', 'sp-vinhedo-santa-claudina', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.99216 -23.01624,-46.99465 -23.0136,-46.99538 -23.01385,-46.99593 -23.01319,-46.99884 -23.01199,-46.99895 -23.01155,-47.00073 -23.01163,-47.00097 -23.01071,-47.00362 -23.01127,-47.00383 -23.00938,-47.00208 -23.007,-47.00116 -23.00611,-46.98613 -23.0063,-46.98258 -23.01201,-46.98362 -23.01225,-46.98372 -23.01179,-46.98586 -23.0122,-46.98559 -23.01343,-46.98624 -23.01355,-46.98802 -23.00837,-46.9896 -23.01221,-46.98906 -23.01618,-46.98956 -23.01879,-46.99136 -23.01711,-46.99106 -23.01677,-46.99167 -23.0168,-46.99216 -23.01624),(-46.9912 -23.00969,-46.99218 -23.0091,-46.99331 -23.00919,-46.99267 -23.00978,-46.99185 -23.00969,-46.99039 -23.0108,-46.99002 -23.01111,-46.9896 -23.01049,-46.9912 -23.00969)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'santa-claudina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'Santa Rosa', 'santa-rosa', 'sp-vinhedo-santa-rosa', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.98357 -23.03882,-46.98459 -23.03967,-46.98477 -23.03899,-46.98516 -23.03906,-46.98789 -23.03024,-46.98583 -23.02905,-46.98435 -23.0288,-46.98192 -23.02646,-46.98095 -23.0265,-46.9793 -23.02669,-46.97846 -23.03207,-46.97725 -23.03413,-46.977 -23.03601,-46.97749 -23.03615,-46.97671 -23.03703,-46.98016 -23.04021,-46.98152 -23.04045,-46.98357 -23.03882)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'santa-rosa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'São Joaquim', 'sao-joaquim', 'sp-vinhedo-sao-joaquim', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.98875 -23.06813,-46.99381 -23.06134,-46.98941 -23.05498,-46.98734 -23.05364,-46.98634 -23.0525,-46.98602 -23.04949,-46.98499 -23.04776,-46.9849 -23.04471,-46.98411 -23.04237,-46.98255 -23.04517,-46.98153 -23.04599,-46.98024 -23.04773,-46.97896 -23.04816,-46.97824 -23.04906,-46.97788 -23.05178,-46.97709 -23.05414,-46.97083 -23.05932,-46.97317 -23.06009,-46.97295 -23.06061,-46.9735 -23.06111,-46.97415 -23.06111,-46.97243 -23.06386,-46.97359 -23.0649,-46.97708 -23.06611,-46.9779 -23.06735,-46.97837 -23.06922,-46.98049 -23.07178,-46.98003 -23.07337,-46.98129 -23.07415,-46.98107 -23.07721,-46.98136 -23.07775,-46.98875 -23.06813)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'sao-joaquim'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Vinhedo', 'vinhedo', 'Vista Alegre', 'vista-alegre', 'sp-vinhedo-vista-alegre', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'vinhedo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.00227 -23.03358,-47.00438 -23.03364,-47.00587 -23.03229,-47.00783 -23.03126,-47.00969 -23.03323,-47.00974 -23.03474,-47.00918 -23.03624,-47.00964 -23.03645,-47.01152 -23.03158,-47.0135 -23.02811,-47.0125 -23.02671,-47.01186 -23.02233,-47.01031 -23.02008,-47.00908 -23.01958,-47.00772 -23.01963,-47.00485 -23.02124,-47.0035 -23.02135,-47.00162 -23.01977,-47.00119 -23.01852,-47.00127 -23.01599,-47.00207 -23.01359,-47.00362 -23.01127,-47.00097 -23.01071,-47.00073 -23.01163,-46.99895 -23.01155,-46.99884 -23.01199,-46.99593 -23.01319,-46.99538 -23.01385,-46.99465 -23.0136,-46.9919 -23.01669,-46.99106 -23.01677,-46.99136 -23.01711,-46.98956 -23.01879,-46.99169 -23.0227,-46.99463 -23.02552,-46.99231 -23.02674,-46.9904 -23.02718,-46.98853 -23.02871,-46.98712 -23.03254,-46.98949 -23.03232,-46.99081 -23.03177,-46.99285 -23.03254,-46.99323 -23.03399,-46.99436 -23.0349,-46.99529 -23.0372,-46.99716 -23.03709,-46.99968 -23.0388,-47.00194 -23.03609,-47.00227 -23.03358)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'vinhedo' AND n.slug = 'vista-alegre'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;
COMMIT;
