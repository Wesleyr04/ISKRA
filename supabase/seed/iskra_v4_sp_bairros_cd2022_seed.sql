-- =============================================================================
-- ISKRA v4.4 — Fase 3 Seed de Geometrias Reais IBGE CD2022 (SP_bairros_CD2022)
-- Fonte: IBGE Censo Demográfico 2022 (GCS_SIRGAS_2000 -> WGS84 / SRID 4326)
-- PostGIS qualificado no esquema `extensions`.
-- Idempotente: seguro para re-execução no Supabase SQL Editor.
-- =============================================================================

BEGIN;

-- Município: Barueri (SP) — 16 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'barueri', 'Barueri', '/maps/sp-barueri.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Aldeia', 'aldeia', 'sp-barueri-aldeia', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'barueri' AND slug = 'aldeia' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86295 -23.51412,-46.86453 -23.5131,-46.86503 -23.51219,-46.86464 -23.51027,-46.86375 -23.50919,-46.86365 -23.50843,-46.86412 -23.50724,-46.86317 -23.5065,-46.85987 -23.50566,-46.85695 -23.50866,-46.85389 -23.51025,-46.85272 -23.51051,-46.83848 -23.51062,-46.83921 -23.51111,-46.84008 -23.51264,-46.84131 -23.51385,-46.84201 -23.51397,-46.84455 -23.51559,-46.84699 -23.51616,-46.85412 -23.51651,-46.85296 -23.51424,-46.85312 -23.51304,-46.85384 -23.51256,-46.85514 -23.51264,-46.85761 -23.51392,-46.85953 -23.5144,-46.86135 -23.51449,-46.86295 -23.51412)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'aldeia';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Aldeia da Serra', 'aldeia-da-serra', 'sp-barueri-aldeia-da-serra', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'barueri' AND slug = 'aldeia-da-serra' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.95995 -23.50155,-46.96221 -23.49957,-46.96525 -23.49836,-46.96525 -23.49648,-46.96428 -23.49478,-46.96333 -23.49466,-46.96349 -23.49373,-46.96151 -23.4926,-46.96057 -23.49289,-46.95941 -23.4921,-46.95727 -23.49134,-46.95665 -23.49023,-46.95572 -23.48948,-46.95648 -23.48781,-46.95573 -23.48727,-46.95565 -23.4863,-46.95603 -23.48545,-46.9551 -23.48536,-46.95419 -23.48614,-46.95332 -23.48498,-46.95336 -23.48384,-46.94872 -23.48515,-46.94713 -23.4849,-46.94468 -23.48624,-46.94411 -23.48783,-46.94334 -23.48757,-46.94254 -23.48621,-46.94176 -23.48656,-46.94166 -23.48711,-46.9422 -23.48758,-46.94181 -23.48831,-46.94273 -23.48887,-46.94283 -23.49012,-46.94314 -23.49027,-46.94238 -23.49108,-46.94228 -23.49261,-46.94201 -23.49358,-46.94118 -23.49423,-46.9357 -23.49566,-46.93433 -23.49546,-46.93307 -23.49628,-46.92942 -23.49721,-46.92605 -23.49977,-46.92427 -23.50053,-46.9247 -23.50221,-46.92662 -23.50382,-46.92663 -23.50473,-46.92748 -23.5057,-46.92818 -23.50827,-46.92938 -23.51081,-46.92935 -23.51319,-46.92956 -23.51283,-46.93124 -23.51309,-46.93276 -23.51277,-46.93568 -23.51136,-46.94183 -23.50756,-46.94388 -23.50761,-46.94558 -23.50466,-46.94797 -23.50533,-46.94933 -23.50448,-46.95165 -23.50468,-46.95246 -23.50548,-46.95384 -23.50475,-46.95495 -23.5046,-46.95623 -23.50352,-46.95859 -23.50316,-46.95995 -23.50155)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'aldeia-da-serra';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Alphaville', 'alphaville', 'sp-barueri-alphaville', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'barueri' AND slug = 'alphaville' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8497 -23.48179,-46.84866 -23.48092,-46.84708 -23.48178,-46.84647 -23.48276,-46.84425 -23.48183,-46.84169 -23.48299,-46.84077 -23.4828,-46.83977 -23.48335,-46.83886 -23.48254,-46.83715 -23.48284,-46.83543 -23.48449,-46.83717 -23.48612,-46.83719 -23.48657,-46.83332 -23.48804,-46.83372 -23.48801,-46.83392 -23.4884,-46.83477 -23.492,-46.8345 -23.49262,-46.83507 -23.49271,-46.84005 -23.49124,-46.84121 -23.49292,-46.84276 -23.5001,-46.84446 -23.49952,-46.84507 -23.50297,-46.84634 -23.50287,-46.84655 -23.50483,-46.84715 -23.50449,-46.84732 -23.50545,-46.8484 -23.5056,-46.84839 -23.50614,-46.84721 -23.50651,-46.84701 -23.50728,-46.85156 -23.50873,-46.85222 -23.50981,-46.85356 -23.50955,-46.85389 -23.51025,-46.85695 -23.50866,-46.86023 -23.50503,-46.8606 -23.50191,-46.86102 -23.50111,-46.86445 -23.49899,-46.86599 -23.49732,-46.86618 -23.49338,-46.8668 -23.49125,-46.86825 -23.48965,-46.87324 -23.48663,-46.87762 -23.48008,-46.87156 -23.47831,-46.86973 -23.47738,-46.86795 -23.47812,-46.86794 -23.47882,-46.86723 -23.47933,-46.86689 -23.47913,-46.86627 -23.47937,-46.86517 -23.48127,-46.86306 -23.48114,-46.86148 -23.48293,-46.85319 -23.48398,-46.85013 -23.48259,-46.8497 -23.48179)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'alphaville';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Altos', 'altos', 'sp-barueri-altos', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'barueri' AND slug = 'altos' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.90391 -23.50093,-46.90102 -23.50155,-46.90075 -23.50242,-46.8993 -23.503,-46.894 -23.50253,-46.88841 -23.50255,-46.88787 -23.50281,-46.88829 -23.50355,-46.88783 -23.50448,-46.88792 -23.50564,-46.89957 -23.50705,-46.91453 -23.51139,-46.91818 -23.51272,-46.92094 -23.5142,-46.92185 -23.51401,-46.92339 -23.51296,-46.92397 -23.51425,-46.92521 -23.51455,-46.92935 -23.51319,-46.92945 -23.51176,-46.92929 -23.51054,-46.92818 -23.50827,-46.92748 -23.5057,-46.92663 -23.50473,-46.92668 -23.50391,-46.92475 -23.50229,-46.92427 -23.50053,-46.92605 -23.49977,-46.92942 -23.49721,-46.93366 -23.49594,-46.93433 -23.49546,-46.93563 -23.49566,-46.93737 -23.49535,-46.93847 -23.49477,-46.94069 -23.49442,-46.94192 -23.49369,-46.94245 -23.49214,-46.94238 -23.49108,-46.94314 -23.49027,-46.94283 -23.49012,-46.94273 -23.48887,-46.94183 -23.48835,-46.9422 -23.48758,-46.94159 -23.48692,-46.94254 -23.48621,-46.94182 -23.48596,-46.9397 -23.48628,-46.93857 -23.48724,-46.93658 -23.48784,-46.93532 -23.48712,-46.93244 -23.48685,-46.9311 -23.48734,-46.9302 -23.48834,-46.92843 -23.48794,-46.92545 -23.48879,-46.92404 -23.48869,-46.91971 -23.48707,-46.91898 -23.48767,-46.91791 -23.48793,-46.91542 -23.48809,-46.9147 -23.48864,-46.91458 -23.48976,-46.91538 -23.49484,-46.90941 -23.49594,-46.9077 -23.49718,-46.90391 -23.50093)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'altos';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Belval', 'belval', 'sp-barueri-belval', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'barueri' AND slug = 'belval' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88952 -23.51036,-46.88893 -23.51251,-46.88975 -23.51705,-46.89161 -23.51686,-46.89264 -23.51764,-46.89423 -23.51977,-46.89522 -23.52209,-46.89527 -23.52454,-46.89607 -23.52426,-46.897 -23.52493,-46.89769 -23.52428,-46.89831 -23.52451,-46.89993 -23.52394,-46.90152 -23.52249,-46.90344 -23.51941,-46.90573 -23.5203,-46.9072 -23.52002,-46.90837 -23.52148,-46.91043 -23.52155,-46.91324 -23.52017,-46.91442 -23.51857,-46.91442 -23.51672,-46.91525 -23.51453,-46.91519 -23.51247,-46.91704 -23.5124,-46.91403 -23.51123,-46.89922 -23.50696,-46.88792 -23.50564,-46.88843 -23.5073,-46.88825 -23.50931,-46.88952 -23.51036)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'belval';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Boa Vista', 'boa-vista', 'sp-barueri-boa-vista', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'barueri' AND slug = 'boa-vista' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86164 -23.50064,-46.86074 -23.50145,-46.86023 -23.50465,-46.87684 -23.5048,-46.87833 -23.50372,-46.87859 -23.50285,-46.87801 -23.50008,-46.87614 -23.49722,-46.87614 -23.4963,-46.87531 -23.49602,-46.87269 -23.49546,-46.87216 -23.49441,-46.87129 -23.49389,-46.86952 -23.49508,-46.87022 -23.49529,-46.87092 -23.49653,-46.86857 -23.49552,-46.86619 -23.49598,-46.86599 -23.49732,-46.86525 -23.4983,-46.86164 -23.50064)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'boa-vista';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Califórnia', 'california', 'sp-barueri-california', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'barueri' AND slug = 'california' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88071 -23.5035,-46.88506 -23.50459,-46.88596 -23.50437,-46.88857 -23.50252,-46.8999 -23.50291,-46.90077 -23.5024,-46.90102 -23.50155,-46.90391 -23.50093,-46.9077 -23.49718,-46.90941 -23.49594,-46.91538 -23.49484,-46.91458 -23.48976,-46.91383 -23.49063,-46.91191 -23.49141,-46.90928 -23.49129,-46.90611 -23.49057,-46.90064 -23.49156,-46.89949 -23.4914,-46.89898 -23.49107,-46.89889 -23.49049,-46.89733 -23.49006,-46.89268 -23.49057,-46.88685 -23.4931,-46.88662 -23.49269,-46.88473 -23.49342,-46.88256 -23.49546,-46.87862 -23.49647,-46.87881 -23.49679,-46.87844 -23.49711,-46.87821 -23.49835,-46.87693 -23.49829,-46.87801 -23.50008,-46.87855 -23.50336,-46.87684 -23.5048,-46.87796 -23.50516,-46.88107 -23.50518,-46.87905 -23.50442,-46.87967 -23.5037,-46.88071 -23.5035)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'california';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Centro', 'centro', 'sp-barueri-centro', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'barueri' AND slug = 'centro' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87816 -23.51295,-46.87938 -23.51279,-46.88638 -23.51022,-46.88816 -23.51084,-46.88893 -23.51251,-46.88952 -23.51036,-46.88825 -23.50931,-46.88843 -23.5073,-46.88779 -23.50469,-46.88829 -23.50355,-46.88787 -23.50281,-46.88565 -23.50449,-46.88464 -23.50456,-46.88071 -23.5035,-46.87926 -23.50394,-46.87908 -23.50448,-46.88107 -23.50518,-46.87796 -23.50516,-46.87684 -23.5048,-46.86221 -23.50456,-46.86023 -23.50465,-46.85987 -23.50566,-46.86391 -23.50688,-46.86412 -23.50724,-46.86365 -23.50843,-46.86375 -23.50919,-46.8648 -23.51073,-46.86503 -23.51219,-46.86474 -23.51289,-46.86502 -23.51321,-46.86668 -23.51038,-46.8685 -23.50962,-46.8699 -23.51003,-46.87257 -23.51226,-46.87816 -23.51295)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'centro';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Cruz Preta', 'cruz-preta', 'sp-barueri-cruz-preta', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'barueri' AND slug = 'cruz-preta' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86741 -23.49041,-46.86638 -23.49224,-46.86619 -23.49598,-46.86857 -23.49552,-46.87092 -23.49653,-46.87022 -23.49529,-46.86952 -23.49508,-46.87129 -23.49389,-46.87216 -23.49441,-46.87269 -23.49546,-46.87611 -23.49626,-46.87604 -23.49701,-46.87693 -23.49829,-46.87821 -23.49835,-46.87844 -23.49711,-46.87881 -23.49679,-46.87862 -23.49647,-46.88256 -23.49546,-46.88473 -23.49342,-46.88341 -23.49202,-46.88053 -23.49323,-46.88121 -23.49173,-46.88082 -23.49003,-46.87885 -23.48996,-46.87899 -23.4904,-46.87964 -23.49026,-46.87979 -23.49091,-46.8787 -23.49113,-46.8778 -23.48834,-46.87807 -23.487,-46.8777 -23.48471,-46.87842 -23.48465,-46.87855 -23.48435,-46.88109 -23.48431,-46.884 -23.48186,-46.88668 -23.48201,-46.88847 -23.48154,-46.88887 -23.48085,-46.88839 -23.47917,-46.88873 -23.47551,-46.88836 -23.47469,-46.88612 -23.47401,-46.88539 -23.47296,-46.88099 -23.47234,-46.87917 -23.47083,-46.87854 -23.47239,-46.87852 -23.47362,-46.87923 -23.47636,-46.87871 -23.47883,-46.8771 -23.48055,-46.87324 -23.48663,-46.86741 -23.49041)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'cruz-preta';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Engenho Novo', 'engenho-novo', 'sp-barueri-engenho-novo', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'barueri' AND slug = 'engenho-novo' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88662 -23.49269,-46.88685 -23.4931,-46.89268 -23.49057,-46.89733 -23.49006,-46.89889 -23.49049,-46.89878 -23.48986,-46.89618 -23.48613,-46.89659 -23.485,-46.8931 -23.48405,-46.88867 -23.48413,-46.88903 -23.48088,-46.88875 -23.48011,-46.88887 -23.48105,-46.88844 -23.48156,-46.88652 -23.48204,-46.88429 -23.48182,-46.88369 -23.48212,-46.88109 -23.48431,-46.87855 -23.48435,-46.87842 -23.48465,-46.8777 -23.48471,-46.87807 -23.487,-46.87783 -23.48845,-46.8787 -23.49113,-46.87979 -23.49091,-46.87964 -23.49026,-46.87899 -23.4904,-46.87885 -23.48996,-46.88082 -23.49003,-46.88121 -23.49173,-46.88053 -23.49323,-46.88341 -23.49202,-46.88473 -23.49342,-46.88662 -23.49269)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'engenho-novo';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Fazenda Militar', 'fazenda-militar', 'sp-barueri-fazenda-militar', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'barueri' AND slug = 'fazenda-militar' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.86611 -23.52842,-46.86995 -23.52883,-46.87256 -23.53193,-46.87371 -23.53102,-46.87563 -23.53144,-46.87684 -23.53225,-46.87992 -23.53122,-46.87919 -23.52972,-46.8793 -23.52787,-46.87805 -23.52601,-46.87819 -23.52385,-46.87941 -23.52278,-46.88486 -23.5199,-46.88751 -23.51773,-46.88975 -23.51705,-46.88884 -23.51202,-46.88799 -23.51071,-46.88623 -23.51023,-46.87914 -23.51286,-46.87621 -23.51288,-46.87257 -23.51226,-46.8699 -23.51003,-46.86832 -23.50963,-46.86668 -23.51038,-46.86502 -23.51321,-46.86474 -23.51289,-46.86295 -23.51412,-46.86135 -23.51449,-46.85953 -23.5144,-46.85433 -23.51251,-46.85348 -23.51274,-46.85295 -23.51348,-46.85296 -23.51424,-46.85412 -23.51651,-46.85498 -23.517,-46.85537 -23.51812,-46.8563 -23.51853,-46.85699 -23.52,-46.85886 -23.52085,-46.86015 -23.52245,-46.8601 -23.52325,-46.86162 -23.52194,-46.86293 -23.52275,-46.86241 -23.5231,-46.86227 -23.52434,-46.86261 -23.5251,-46.86152 -23.52594,-46.86053 -23.52613,-46.86029 -23.52663,-46.86056 -23.52737,-46.86251 -23.5279,-46.86406 -23.52711,-46.86514 -23.52888,-46.86611 -23.52842)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'fazenda-militar';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Jubran', 'jubran', 'sp-barueri-jubran', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'barueri' AND slug = 'jubran' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.83332 -23.48804,-46.83706 -23.48664,-46.8372 -23.48617,-46.83543 -23.48449,-46.8341 -23.48446,-46.83331 -23.48348,-46.83224 -23.48344,-46.83199 -23.48264,-46.82939 -23.48232,-46.82865 -23.48184,-46.82707 -23.4824,-46.82643 -23.4817,-46.82453 -23.48139,-46.82417 -23.4809,-46.82348 -23.48093,-46.82236 -23.48161,-46.82162 -23.48141,-46.82083 -23.48049,-46.82033 -23.48139,-46.81958 -23.48225,-46.82234 -23.48594,-46.82912 -23.49235,-46.82881 -23.4936,-46.82948 -23.49547,-46.82999 -23.49537,-46.83033 -23.49579,-46.83032 -23.49664,-46.8324 -23.50298,-46.83702 -23.50175,-46.8372 -23.50372,-46.83632 -23.50382,-46.8364 -23.50559,-46.83667 -23.50558,-46.83674 -23.50693,-46.83799 -23.50684,-46.83848 -23.51062,-46.85272 -23.51051,-46.85389 -23.51025,-46.85356 -23.50955,-46.85222 -23.50981,-46.85156 -23.50873,-46.84701 -23.50728,-46.84705 -23.50666,-46.84839 -23.50614,-46.8484 -23.5056,-46.84732 -23.50545,-46.84715 -23.50449,-46.84655 -23.50483,-46.84634 -23.50287,-46.84507 -23.50297,-46.84446 -23.49952,-46.84276 -23.5001,-46.84104 -23.49259,-46.84005 -23.49124,-46.83507 -23.49271,-46.8345 -23.49262,-46.83477 -23.492,-46.83392 -23.4884,-46.83372 -23.48801,-46.83332 -23.48804)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'jubran';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Mutinga', 'mutinga', 'sp-barueri-mutinga', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'barueri' AND slug = 'mutinga' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80931 -23.50521,-46.80812 -23.50719,-46.80845 -23.50995,-46.80917 -23.51052,-46.8103 -23.51247,-46.81555 -23.51524,-46.81776 -23.51314,-46.81696 -23.51297,-46.8164 -23.51181,-46.81696 -23.51098,-46.8174 -23.5109,-46.8172 -23.50964,-46.82155 -23.50905,-46.82172 -23.50845,-46.82148 -23.50282,-46.82058 -23.50046,-46.81905 -23.49878,-46.81211 -23.49325,-46.81246 -23.49212,-46.81456 -23.48905,-46.81601 -23.48829,-46.81568 -23.48611,-46.81397 -23.48605,-46.8135 -23.48468,-46.81259 -23.48441,-46.81057 -23.48553,-46.80824 -23.4847,-46.80688 -23.48213,-46.80711 -23.48063,-46.80645 -23.4789,-46.80669 -23.47811,-46.80655 -23.47617,-46.80546 -23.47452,-46.80248 -23.4733,-46.80124 -23.47171,-46.80069 -23.47036,-46.79991 -23.47085,-46.79953 -23.47138,-46.79975 -23.47413,-46.79873 -23.47676,-46.79894 -23.47719,-46.80046 -23.47777,-46.80129 -23.47859,-46.80176 -23.4807,-46.80141 -23.48195,-46.80026 -23.48258,-46.79975 -23.48369,-46.80038 -23.48414,-46.8004 -23.48476,-46.80161 -23.48473,-46.80433 -23.48595,-46.80558 -23.48863,-46.80542 -23.49015,-46.80597 -23.49069,-46.80692 -23.49308,-46.80904 -23.4946,-46.80948 -23.49571,-46.81122 -23.49711,-46.81222 -23.49906,-46.81211 -23.50157,-46.81106 -23.50229,-46.81029 -23.50417,-46.80931 -23.50521)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'mutinga';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Silveira', 'silveira', 'sp-barueri-silveira', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'barueri' AND slug = 'silveira' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.88201 -23.53309,-46.88053 -23.53328,-46.88012 -23.53638,-46.8805 -23.53765,-46.88222 -23.54037,-46.88448 -23.54141,-46.88403 -23.54666,-46.88478 -23.54751,-46.88578 -23.54771,-46.88735 -23.5487,-46.88821 -23.55075,-46.88895 -23.55152,-46.89105 -23.54977,-46.89095 -23.54774,-46.89006 -23.54549,-46.8907 -23.54457,-46.89053 -23.5434,-46.89268 -23.54035,-46.89459 -23.53926,-46.89452 -23.53813,-46.89316 -23.53476,-46.89218 -23.53381,-46.89178 -23.53149,-46.89337 -23.52865,-46.89411 -23.5258,-46.89527 -23.52454,-46.89523 -23.52216,-46.89423 -23.51977,-46.89264 -23.51764,-46.8915 -23.5168,-46.88751 -23.51773,-46.88486 -23.5199,-46.87941 -23.52278,-46.87819 -23.52385,-46.87801 -23.52581,-46.8793 -23.52787,-46.87922 -23.52981,-46.87992 -23.53122,-46.88176 -23.53027,-46.88208 -23.53139,-46.88125 -23.5321,-46.88261 -23.53192,-46.88243 -23.53304,-46.88201 -23.53309)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'silveira';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Tamboré', 'tambore', 'sp-barueri-tambore', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'barueri' AND slug = 'tambore' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8337 -23.51166,-46.83563 -23.5108,-46.83848 -23.51062,-46.83799 -23.50684,-46.83674 -23.50693,-46.83667 -23.50558,-46.8364 -23.50559,-46.83632 -23.50382,-46.8372 -23.50372,-46.83702 -23.50175,-46.8324 -23.50298,-46.83032 -23.49664,-46.83033 -23.49579,-46.82999 -23.49537,-46.82948 -23.49547,-46.82881 -23.4936,-46.82912 -23.49235,-46.82234 -23.48594,-46.81958 -23.48225,-46.81665 -23.4828,-46.81637 -23.48338,-46.81516 -23.48389,-46.81455 -23.48619,-46.81565 -23.48607,-46.81603 -23.48824,-46.81456 -23.48905,-46.81246 -23.49212,-46.81211 -23.49325,-46.81987 -23.49954,-46.82114 -23.50151,-46.82148 -23.50282,-46.82182 -23.50721,-46.82155 -23.50905,-46.8172 -23.50964,-46.8174 -23.5109,-46.81696 -23.51098,-46.8164 -23.51181,-46.81696 -23.51297,-46.81776 -23.51314,-46.81555 -23.51524,-46.81429 -23.5147,-46.81598 -23.51637,-46.81698 -23.51792,-46.81753 -23.51951,-46.81739 -23.52072,-46.81804 -23.52045,-46.81868 -23.52133,-46.81952 -23.52179,-46.82145 -23.52174,-46.82233 -23.52101,-46.82325 -23.51881,-46.82818 -23.51721,-46.83224 -23.51399,-46.8322 -23.51268,-46.8337 -23.51166)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'tambore';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Barueri', 'barueri', 'Votupoca', 'votupoca', 'sp-barueri-votupoca', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'barueri' AND slug = 'votupoca' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'barueri', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.87256 -23.53193,-46.86985 -23.52879,-46.86617 -23.52841,-46.86522 -23.52893,-46.86406 -23.52711,-46.86188 -23.52794,-46.86056 -23.52737,-46.86029 -23.52663,-46.86007 -23.52698,-46.86017 -23.52905,-46.86219 -23.53006,-46.86249 -23.53061,-46.86192 -23.532,-46.86072 -23.53283,-46.86195 -23.53467,-46.86129 -23.53539,-46.86148 -23.53581,-46.86078 -23.53707,-46.86209 -23.53743,-46.86211 -23.53875,-46.86269 -23.53976,-46.86172 -23.54041,-46.86212 -23.54145,-46.8629 -23.54193,-46.86221 -23.54283,-46.86194 -23.54497,-46.86063 -23.54484,-46.86476 -23.54637,-46.86614 -23.5472,-46.86713 -23.54835,-46.86978 -23.54857,-46.8731 -23.55052,-46.87396 -23.55039,-46.87557 -23.54945,-46.87573 -23.54872,-46.87636 -23.54846,-46.87755 -23.54885,-46.88044 -23.55097,-46.88144 -23.55243,-46.88576 -23.55332,-46.888 -23.55246,-46.88895 -23.55152,-46.88821 -23.55075,-46.88735 -23.5487,-46.88578 -23.54771,-46.88478 -23.54751,-46.88403 -23.54666,-46.88461 -23.54184,-46.88421 -23.54118,-46.88222 -23.54037,-46.88056 -23.53781,-46.88012 -23.53638,-46.88053 -23.53303,-46.87992 -23.53122,-46.87684 -23.53225,-46.87563 -23.53144,-46.87371 -23.53102,-46.87256 -23.53193)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'barueri' AND n.slug = 'votupoca';

-- Município: Diadema (SP) — 11 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'diadema', 'Diadema', '/maps/sp-diadema.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Campanário', 'campanario', 'sp-diadema-campanario', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'diadema' AND slug = 'campanario' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.62438 -23.6759,-46.62757 -23.67487,-46.63055 -23.6725,-46.63004 -23.67175,-46.6285 -23.67087,-46.62817 -23.66981,-46.62704 -23.66844,-46.62632 -23.65945,-46.62507 -23.65929,-46.62278 -23.66131,-46.62237 -23.66053,-46.62097 -23.65977,-46.62088 -23.66085,-46.62031 -23.66162,-46.62 -23.66194,-46.62 -23.6628,-46.62116 -23.66542,-46.61912 -23.66649,-46.61803 -23.66802,-46.61709 -23.66834,-46.61629 -23.66955,-46.6134 -23.67081,-46.61416 -23.67234,-46.61458 -23.67739,-46.6145 -23.67806,-46.61421 -23.67788,-46.61255 -23.67892,-46.61285 -23.67931,-46.61448 -23.67839,-46.61446 -23.67878,-46.61617 -23.67802,-46.62438 -23.6759)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'campanario';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Canhema', 'canhema', 'sp-diadema-canhema', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'diadema' AND slug = 'canhema' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.59897 -23.68452,-46.60004 -23.68529,-46.60668 -23.68668,-46.60841 -23.6846,-46.6082 -23.68426,-46.61003 -23.68184,-46.61234 -23.67966,-46.61141 -23.67836,-46.61191 -23.67813,-46.61184 -23.67785,-46.6113 -23.6781,-46.61036 -23.6767,-46.60886 -23.67764,-46.60779 -23.67727,-46.60539 -23.67229,-46.6021 -23.67308,-46.60226 -23.67266,-46.60182 -23.67275,-46.60034 -23.67064,-46.59125 -23.67738,-46.59279 -23.6788,-46.59603 -23.68027,-46.5955 -23.68127,-46.59897 -23.68452)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'canhema';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Casa Grande', 'casa-grande', 'sp-diadema-casa-grande', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'diadema' AND slug = 'casa-grande' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.58981 -23.70245,-46.59088 -23.70501,-46.59031 -23.70598,-46.59077 -23.70689,-46.59351 -23.70911,-46.59484 -23.70953,-46.59699 -23.71084,-46.59795 -23.71217,-46.59928 -23.71283,-46.60049 -23.71535,-46.60029 -23.71572,-46.60064 -23.71642,-46.60197 -23.71739,-46.60382 -23.71803,-46.60422 -23.71785,-46.60488 -23.71846,-46.60505 -23.72023,-46.60622 -23.72394,-46.60613 -23.72697,-46.60703 -23.72796,-46.60725 -23.72677,-46.60776 -23.72671,-46.60778 -23.72543,-46.60699 -23.72234,-46.60697 -23.72047,-46.60582 -23.71938,-46.60209 -23.70208,-46.60229 -23.6985,-46.60376 -23.69243,-46.59727 -23.69674,-46.5971 -23.69652,-46.59657 -23.6969,-46.59343 -23.69617,-46.59074 -23.69614,-46.59122 -23.69568,-46.58875 -23.69517,-46.58738 -23.69359,-46.584 -23.69237,-46.58364 -23.69253,-46.58396 -23.69367,-46.58512 -23.69514,-46.58688 -23.69698,-46.58794 -23.6973,-46.58876 -23.69847,-46.58842 -23.69972,-46.58984 -23.70092,-46.58981 -23.70245)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'casa-grande';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Centro', 'centro', 'sp-diadema-centro', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'diadema' AND slug = 'centro' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.62001 -23.67711,-46.61617 -23.67802,-46.61446 -23.67878,-46.61448 -23.67839,-46.61234 -23.67966,-46.61003 -23.68184,-46.6082 -23.68426,-46.60841 -23.6846,-46.60668 -23.68668,-46.61468 -23.68876,-46.62118 -23.69323,-46.62251 -23.69238,-46.62339 -23.69258,-46.62533 -23.69356,-46.62827 -23.69709,-46.62915 -23.69766,-46.63018 -23.69743,-46.63172 -23.6964,-46.63165 -23.69375,-46.63251 -23.6932,-46.63262 -23.69167,-46.63513 -23.69133,-46.63563 -23.69058,-46.63566 -23.68995,-46.63499 -23.6888,-46.63386 -23.68802,-46.63322 -23.68619,-46.63301 -23.68451,-46.63357 -23.68285,-46.63346 -23.68183,-46.6323 -23.68068,-46.63059 -23.67994,-46.63044 -23.67726,-46.63105 -23.67673,-46.63079 -23.67535,-46.63111 -23.67299,-46.63078 -23.67241,-46.62875 -23.67416,-46.62658 -23.67531,-46.62001 -23.67711)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'centro';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Conceição', 'conceicao', 'sp-diadema-conceicao', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'diadema' AND slug = 'conceicao' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60515 -23.69255,-46.6067 -23.69528,-46.60766 -23.69619,-46.60837 -23.69885,-46.61229 -23.69947,-46.61432 -23.70026,-46.61566 -23.70157,-46.61703 -23.70492,-46.62115 -23.70538,-46.62437 -23.70521,-46.62387 -23.70354,-46.62396 -23.70248,-46.6246 -23.70252,-46.62503 -23.70207,-46.62627 -23.70288,-46.62724 -23.70113,-46.62865 -23.70011,-46.62915 -23.69766,-46.62827 -23.69709,-46.62533 -23.69356,-46.62251 -23.69238,-46.62118 -23.69323,-46.61468 -23.68876,-46.60668 -23.68668,-46.60495 -23.68919,-46.60406 -23.69121,-46.60515 -23.69255)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'conceicao';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Eldorado', 'eldorado', 'sp-diadema-eldorado', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'diadema' AND slug = 'eldorado' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60824 -23.72114,-46.60697 -23.72047,-46.60682 -23.72084,-46.60778 -23.72543,-46.60776 -23.72671,-46.60725 -23.72677,-46.6065 -23.72961,-46.60549 -23.73128,-46.6076 -23.73351,-46.60834 -23.73312,-46.60934 -23.73395,-46.61138 -23.73737,-46.61268 -23.73789,-46.61621 -23.73818,-46.61736 -23.73754,-46.61924 -23.73905,-46.62093 -23.73838,-46.62464 -23.73596,-46.62608 -23.73739,-46.62645 -23.73683,-46.62758 -23.73683,-46.62831 -23.73625,-46.62861 -23.73549,-46.62913 -23.73533,-46.63037 -23.73559,-46.63101 -23.73509,-46.63411 -23.73616,-46.636 -23.73383,-46.6385 -23.73383,-46.63985 -23.73168,-46.64284 -23.73219,-46.64421 -23.7318,-46.64658 -23.73204,-46.64949 -23.73145,-46.65129 -23.73101,-46.64914 -23.7297,-46.64027 -23.72728,-46.63655 -23.72525,-46.6322 -23.72093,-46.63056 -23.72001,-46.63019 -23.71924,-46.62937 -23.71879,-46.62939 -23.71827,-46.62853 -23.71763,-46.62844 -23.71717,-46.62799 -23.71718,-46.62778 -23.71635,-46.62307 -23.71603,-46.61819 -23.71271,-46.61765 -23.7118,-46.61479 -23.71214,-46.61326 -23.71425,-46.61326 -23.71506,-46.61229 -23.7165,-46.61423 -23.71662,-46.6147 -23.71712,-46.61521 -23.71715,-46.61595 -23.71856,-46.61736 -23.71888,-46.61936 -23.72036,-46.61941 -23.71939,-46.62054 -23.72042,-46.61927 -23.72141,-46.61644 -23.72251,-46.61483 -23.72207,-46.61287 -23.72262,-46.6124 -23.72169,-46.61282 -23.72134,-46.61277 -23.72065,-46.60992 -23.72011,-46.60824 -23.72114)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'eldorado';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Inamar', 'inamar', 'sp-diadema-inamar', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'diadema' AND slug = 'inamar' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60464 -23.71054,-46.60417 -23.70936,-46.60372 -23.70963,-46.60586 -23.7195,-46.60738 -23.72078,-46.60824 -23.72114,-46.60992 -23.72011,-46.61277 -23.72065,-46.61282 -23.72134,-46.6124 -23.72169,-46.61312 -23.72265,-46.61483 -23.72207,-46.61617 -23.72249,-46.61708 -23.72234,-46.61927 -23.72141,-46.62054 -23.72042,-46.61941 -23.71939,-46.61943 -23.72032,-46.61736 -23.71888,-46.61595 -23.71856,-46.61521 -23.71715,-46.6147 -23.71712,-46.61423 -23.71662,-46.61229 -23.7165,-46.61326 -23.71506,-46.61326 -23.71425,-46.61479 -23.71214,-46.61664 -23.71174,-46.61362 -23.71091,-46.61098 -23.71127,-46.60953 -23.71222,-46.60909 -23.71113,-46.60746 -23.71128,-46.60464 -23.71054)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'inamar';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Piraporinha', 'piraporinha', 'sp-diadema-piraporinha', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'diadema' AND slug = 'piraporinha' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.58838 -23.69246,-46.58915 -23.69107,-46.59006 -23.69055,-46.59074 -23.68879,-46.59368 -23.68476,-46.59603 -23.68027,-46.59279 -23.6788,-46.59067 -23.67685,-46.58805 -23.67621,-46.58647 -23.67411,-46.5856 -23.67356,-46.58303 -23.67248,-46.57875 -23.67276,-46.57751 -23.67198,-46.57926 -23.67585,-46.5804 -23.67658,-46.58064 -23.67721,-46.57937 -23.67843,-46.57862 -23.68018,-46.57995 -23.68321,-46.58019 -23.68485,-46.5791 -23.68747,-46.57868 -23.68921,-46.57887 -23.69031,-46.5811 -23.69256,-46.58396 -23.69367,-46.58359 -23.69263,-46.584 -23.69237,-46.58758 -23.69369,-46.58838 -23.69246)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'piraporinha';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Serraria', 'serraria', 'sp-diadema-serraria', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'diadema' AND slug = 'serraria' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60981 -23.69911,-46.60837 -23.69885,-46.60766 -23.69619,-46.6067 -23.69528,-46.6055 -23.69296,-46.60406 -23.69121,-46.60205 -23.70034,-46.60229 -23.70329,-46.60372 -23.70963,-46.60417 -23.70936,-46.60464 -23.71054,-46.60519 -23.71071,-46.60746 -23.71128,-46.60923 -23.71119,-46.60953 -23.71222,-46.61098 -23.71127,-46.61398 -23.71095,-46.61765 -23.7118,-46.6163 -23.71033,-46.61704 -23.70839,-46.61854 -23.70735,-46.62119 -23.70723,-46.62287 -23.70544,-46.62356 -23.70591,-46.62437 -23.70521,-46.62115 -23.70538,-46.61703 -23.70492,-46.61566 -23.70157,-46.61432 -23.70026,-46.61229 -23.69947,-46.60981 -23.69911)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'serraria';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Taboão', 'taboao', 'sp-diadema-taboao', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'diadema' AND slug = 'taboao' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60034 -23.67064,-46.60182 -23.67275,-46.60226 -23.67266,-46.6021 -23.67308,-46.60539 -23.67229,-46.60799 -23.67757,-46.60891 -23.67763,-46.61036 -23.6767,-46.6113 -23.6781,-46.61184 -23.67785,-46.61191 -23.67813,-46.61141 -23.67836,-46.61234 -23.67966,-46.61285 -23.67931,-46.61255 -23.67892,-46.61421 -23.67788,-46.6145 -23.67806,-46.61416 -23.67234,-46.6134 -23.67081,-46.61629 -23.66955,-46.61709 -23.66834,-46.61803 -23.66802,-46.61912 -23.66649,-46.62116 -23.66542,-46.61998 -23.66268,-46.62 -23.66194,-46.62088 -23.66085,-46.62097 -23.65977,-46.61996 -23.65931,-46.61971 -23.65844,-46.61723 -23.65734,-46.61634 -23.65797,-46.61633 -23.65949,-46.61482 -23.66224,-46.61372 -23.66294,-46.61304 -23.66356,-46.6133 -23.66566,-46.61304 -23.66642,-46.61031 -23.66826,-46.61051 -23.66857,-46.60909 -23.66951,-46.60585 -23.6674,-46.60487 -23.66554,-46.60169 -23.66278,-46.59983 -23.66258,-46.59894 -23.66319,-46.59633 -23.66343,-46.59814 -23.66709,-46.59911 -23.66829,-46.59901 -23.66907,-46.60006 -23.67077,-46.60034 -23.67064)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'taboao';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Diadema', 'diadema', 'Vila Nogueira', 'vila-nogueira', 'sp-diadema-vila-nogueira', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'diadema' AND slug = 'vila-nogueira' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'diadema', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.59482 -23.68247,-46.59223 -23.68702,-46.59074 -23.68879,-46.59006 -23.69055,-46.58915 -23.69107,-46.58758 -23.69369,-46.58875 -23.69517,-46.59122 -23.69568,-46.59074 -23.69614,-46.59601 -23.69657,-46.59657 -23.6969,-46.5971 -23.69652,-46.59727 -23.69674,-46.60376 -23.69243,-46.60495 -23.68919,-46.60668 -23.68668,-46.60004 -23.68529,-46.59541 -23.68121,-46.59482 -23.68247)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'diadema' AND n.slug = 'vila-nogueira';

-- Município: Guarulhos (SP) — 47 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'guarulhos', 'Guarulhos', '/maps/sp-guarulhos.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Aeroporto Internacional', 'aeroporto-internacional', 'sp-guarulhos-aeroporto-internacional', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'aeroporto-internacional' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46937 -23.44274,-46.47196 -23.44784,-46.48024 -23.45107,-46.48218 -23.45139,-46.48539 -23.45308,-46.48604 -23.4541,-46.48609 -23.45548,-46.48691 -23.4567,-46.48922 -23.45812,-46.49129 -23.45841,-46.49086 -23.45621,-46.49104 -23.45446,-46.49474 -23.44663,-46.49571 -23.44279,-46.49565 -23.44055,-46.49488 -23.43782,-46.49338 -23.42681,-46.49275 -23.42493,-46.49224 -23.42413,-46.48854 -23.42114,-46.47664 -23.4178,-46.47387 -23.41741,-46.47124 -23.41846,-46.47045 -23.4192,-46.47 -23.4197,-46.46422 -23.42064,-46.46093 -23.4201,-46.45873 -23.42149,-46.45735 -23.42326,-46.45647 -23.4235,-46.45514 -23.42296,-46.44946 -23.41859,-46.44913 -23.41846,-46.44815 -23.42003,-46.44355 -23.41787,-46.43748 -23.42802,-46.44459 -23.43164,-46.44486 -23.4317,-46.44563 -23.43037,-46.4476 -23.43136,-46.44856 -23.43111,-46.44889 -23.43228,-46.44977 -23.43268,-46.4542 -23.43266,-46.45531 -23.43314,-46.45772 -23.4333,-46.45821 -23.43351,-46.45936 -23.43508,-46.46182 -23.43491,-46.46641 -23.43668,-46.46767 -23.43777,-46.46937 -23.44274)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'aeroporto-internacional';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Água Azul', 'agua-azul', 'sp-guarulhos-agua-azul', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'agua-azul' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.40124 -23.35194,-46.39976 -23.35239,-46.39978 -23.35372,-46.39876 -23.35464,-46.39883 -23.3556,-46.39797 -23.35744,-46.39576 -23.35856,-46.39354 -23.36098,-46.39303 -23.36065,-46.3931 -23.36163,-46.39224 -23.36381,-46.39241 -23.36454,-46.39319 -23.36525,-46.39602 -23.3663,-46.39639 -23.36862,-46.39558 -23.36945,-46.39447 -23.36942,-46.39437 -23.37033,-46.39542 -23.37098,-46.39325 -23.37078,-46.39287 -23.37106,-46.39461 -23.37198,-46.39482 -23.37249,-46.39049 -23.3735,-46.39039 -23.37398,-46.41437 -23.36802,-46.41356 -23.36672,-46.41388 -23.36475,-46.41314 -23.36445,-46.41242 -23.36335,-46.41268 -23.35849,-46.41124 -23.35713,-46.4104 -23.35497,-46.4078 -23.35417,-46.40694 -23.35278,-46.40458 -23.35101,-46.40426 -23.34758,-46.40195 -23.34838,-46.40124 -23.35194)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'agua-azul';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Água Chata', 'agua-chata', 'sp-guarulhos-agua-chata', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'agua-chata' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39528 -23.44638,-46.39686 -23.44612,-46.39728 -23.44647,-46.39718 -23.44707,-46.39857 -23.44628,-46.39974 -23.44736,-46.39902 -23.44068,-46.39943 -23.44053,-46.39981 -23.44138,-46.40566 -23.44219,-46.40632 -23.44237,-46.40606 -23.44279,-46.40788 -23.44297,-46.40702 -23.43764,-46.40556 -23.4354,-46.40521 -23.43366,-46.40556 -23.43082,-46.40633 -23.42901,-46.40808 -23.42752,-46.39918 -23.42397,-46.38397 -23.41967,-46.38269 -23.42541,-46.37391 -23.42805,-46.37519 -23.43158,-46.37974 -23.43406,-46.38275 -23.43313,-46.38369 -23.4347,-46.38704 -23.43604,-46.38792 -23.437,-46.38812 -23.43779,-46.38747 -23.43891,-46.38652 -23.43942,-46.38474 -23.43964,-46.38395 -23.44051,-46.38424 -23.44087,-46.38353 -23.44388,-46.3836 -23.44453,-46.38433 -23.44516,-46.38577 -23.44566,-46.38876 -23.44516,-46.3892 -23.44615,-46.38918 -23.44809,-46.39091 -23.44887,-46.39365 -23.44873,-46.39417 -23.44813,-46.3942 -23.4472,-46.39528 -23.44638)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'agua-chata';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Aracília', 'aracilia', 'sp-guarulhos-aracilia', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'aracilia' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37011 -23.43409,-46.37152 -23.43378,-46.372 -23.43273,-46.3732 -23.43315,-46.37581 -23.43218,-46.37614 -23.43229,-46.37617 -23.43287,-46.37805 -23.43298,-46.37488 -23.43123,-46.37384 -23.42809,-46.38269 -23.42541,-46.38397 -23.41967,-46.37139 -23.41616,-46.37103 -23.41781,-46.37011 -23.41818,-46.36905 -23.41983,-46.369 -23.42054,-46.36734 -23.42292,-46.36771 -23.42294,-46.36725 -23.42609,-46.36762 -23.42842,-46.36679 -23.43014,-46.36487 -23.43133,-46.35984 -23.43668,-46.35842 -23.43728,-46.35895 -23.43836,-46.35952 -23.43861,-46.36221 -23.43564,-46.36381 -23.43517,-46.36534 -23.4359,-46.36629 -23.43755,-46.36726 -23.43754,-46.36923 -23.43624,-46.37011 -23.43409)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'aracilia';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Bananal', 'bananal', 'sp-guarulhos-bananal', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'bananal' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46188 -23.40727,-46.46109 -23.40779,-46.46215 -23.40871,-46.46343 -23.4092,-46.4633 -23.41037,-46.46479 -23.41106,-46.46479 -23.41168,-46.46542 -23.41224,-46.46719 -23.41268,-46.46807 -23.41353,-46.46952 -23.41311,-46.47194 -23.41413,-46.47353 -23.41436,-46.47663 -23.41619,-46.47796 -23.41814,-46.48776 -23.42084,-46.48878 -23.41911,-46.4876 -23.41703,-46.4877 -23.41559,-46.48718 -23.41414,-46.48553 -23.41282,-46.48562 -23.41223,-46.4849 -23.41143,-46.48481 -23.40875,-46.48082 -23.40841,-46.47977 -23.40342,-46.48527 -23.40419,-46.48536 -23.40454,-46.48563 -23.40423,-46.4859 -23.40326,-46.48528 -23.40253,-46.48506 -23.40149,-46.48253 -23.39971,-46.48225 -23.3991,-46.48391 -23.39708,-46.48383 -23.39249,-46.48334 -23.392,-46.48306 -23.39314,-46.4796 -23.39305,-46.47664 -23.39246,-46.47667 -23.38868,-46.47604 -23.3875,-46.47596 -23.38623,-46.4712 -23.38456,-46.47104 -23.3859,-46.46904 -23.38519,-46.46793 -23.38219,-46.46803 -23.38144,-46.4643 -23.38038,-46.46278 -23.37873,-46.4604 -23.3777,-46.46098 -23.37698,-46.45903 -23.37485,-46.45822 -23.37475,-46.45808 -23.37533,-46.45852 -23.37672,-46.45722 -23.37873,-46.45715 -23.38154,-46.45757 -23.38249,-46.45664 -23.38637,-46.45729 -23.38754,-46.45843 -23.38797,-46.45788 -23.38831,-46.45834 -23.38926,-46.45788 -23.39121,-46.45525 -23.39297,-46.45655 -23.39453,-46.45497 -23.39528,-46.4547 -23.39608,-46.45669 -23.40144,-46.45776 -23.40301,-46.45752 -23.40538,-46.45886 -23.40567,-46.45971 -23.40625,-46.46102 -23.40586,-46.46188 -23.40727)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'bananal';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Bela Vista', 'bela-vista', 'sp-guarulhos-bela-vista', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'bela-vista' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51386 -23.43982,-46.51503 -23.43887,-46.51833 -23.43767,-46.51633 -23.43269,-46.51616 -23.43071,-46.51504 -23.42915,-46.51383 -23.42833,-46.51263 -23.42687,-46.51212 -23.42709,-46.51249 -23.42753,-46.51112 -23.42836,-46.50996 -23.42793,-46.5094 -23.4282,-46.50886 -23.42801,-46.50896 -23.43208,-46.50857 -23.43438,-46.5053 -23.43515,-46.50772 -23.43885,-46.5078 -23.43983,-46.50988 -23.43969,-46.5124 -23.44148,-46.51386 -23.43982)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'bela-vista';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Bom Clima', 'bom-clima', 'sp-guarulhos-bom-clima', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'bom-clima' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.513 -23.4536,-46.5127 -23.45349,-46.51199 -23.45519,-46.52013 -23.45699,-46.52043 -23.45757,-46.52127 -23.45665,-46.52159 -23.45502,-46.52142 -23.45403,-46.52195 -23.45347,-46.52317 -23.44907,-46.52083 -23.44931,-46.52098 -23.44812,-46.5201 -23.44564,-46.51947 -23.44581,-46.51854 -23.44488,-46.51774 -23.44489,-46.51774 -23.44422,-46.51454 -23.44421,-46.51478 -23.44548,-46.51443 -23.44977,-46.513 -23.4536)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'bom-clima';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Bonsucesso', 'bonsucesso', 'sp-guarulhos-bonsucesso', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'bonsucesso' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41385 -23.43632,-46.41632 -23.43959,-46.4155 -23.44012,-46.4149 -23.43912,-46.41431 -23.43992,-46.41507 -23.44083,-46.41461 -23.44113,-46.41523 -23.44436,-46.41996 -23.44622,-46.42094 -23.44473,-46.42112 -23.44385,-46.42307 -23.44172,-46.42362 -23.44009,-46.42329 -23.43991,-46.42357 -23.43868,-46.42333 -23.43503,-46.42276 -23.43481,-46.42277 -23.43407,-46.42331 -23.43379,-46.42333 -23.4319,-46.42664 -23.43177,-46.42706 -23.43066,-46.42774 -23.43085,-46.42945 -23.42606,-46.42589 -23.42449,-46.42364 -23.42423,-46.42339 -23.41958,-46.42615 -23.41569,-46.42727 -23.41469,-46.43098 -23.41399,-46.4328 -23.41426,-46.43184 -23.41059,-46.43184 -23.4087,-46.43215 -23.40741,-46.43353 -23.4065,-46.42832 -23.40159,-46.42922 -23.39759,-46.4277 -23.3974,-46.42599 -23.39921,-46.42519 -23.40068,-46.42234 -23.39987,-46.42077 -23.39745,-46.41949 -23.39356,-46.41639 -23.391,-46.41589 -23.38967,-46.41304 -23.38746,-46.4109 -23.39038,-46.40933 -23.3936,-46.40769 -23.39759,-46.40713 -23.40011,-46.40581 -23.40125,-46.4033 -23.40013,-46.4019 -23.40051,-46.40068 -23.40135,-46.39973 -23.40057,-46.39838 -23.3973,-46.39739 -23.396,-46.39774 -23.39488,-46.39723 -23.39172,-46.39695 -23.39022,-46.3964 -23.39046,-46.39473 -23.38939,-46.39287 -23.38742,-46.39175 -23.38505,-46.38952 -23.38281,-46.39053 -23.38107,-46.39008 -23.37909,-46.38936 -23.37813,-46.3889 -23.37791,-46.38754 -23.38042,-46.38282 -23.38059,-46.38194 -23.3805,-46.38057 -23.37954,-46.37767 -23.37862,-46.37558 -23.37852,-46.37352 -23.37741,-46.37112 -23.37739,-46.37032 -23.37704,-46.37 -23.37875,-46.37126 -23.38134,-46.37037 -23.38211,-46.37038 -23.38322,-46.37126 -23.38454,-46.37265 -23.3854,-46.37285 -23.38601,-46.37055 -23.3874,-46.37058 -23.38926,-46.36936 -23.39063,-46.3687 -23.39251,-46.36858 -23.39422,-46.37054 -23.39474,-46.37273 -23.39328,-46.37547 -23.39269,-46.38169 -23.39365,-46.3819 -23.39433,-46.38422 -23.3948,-46.38427 -23.39798,-46.38541 -23.39985,-46.38715 -23.4005,-46.38838 -23.39999,-46.3891 -23.40184,-46.38841 -23.40392,-46.38835 -23.40567,-46.38509 -23.41451,-46.3819 -23.41906,-46.39629 -23.42304,-46.40808 -23.42752,-46.40647 -23.42876,-46.40556 -23.43082,-46.40521 -23.43366,-46.4059 -23.43595,-46.40813 -23.43531,-46.41385 -23.43632)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'bonsucesso';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Cabuçu', 'cabucu', 'sp-guarulhos-cabucu', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'cabucu' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54539 -23.43057,-46.54304 -23.43319,-46.54577 -23.4346,-46.54611 -23.43516,-46.54798 -23.43422,-46.54825 -23.43482,-46.5486 -23.43415,-46.55005 -23.4346,-46.55025 -23.4341,-46.55068 -23.43425,-46.5506 -23.43455,-46.55088 -23.43433,-46.55116 -23.43457,-46.5519 -23.43315,-46.55251 -23.43336,-46.55303 -23.43251,-46.55277 -23.43692,-46.55352 -23.4375,-46.55506 -23.43979,-46.55918 -23.44067,-46.55955 -23.44211,-46.56323 -23.44283,-46.56299 -23.44372,-46.56415 -23.444,-46.56433 -23.44335,-46.56557 -23.4435,-46.56613 -23.44189,-46.56531 -23.44151,-46.56531 -23.43881,-46.56477 -23.43589,-46.56656 -23.43501,-46.56743 -23.43317,-46.56827 -23.43285,-46.56846 -23.43241,-46.56728 -23.43087,-46.56699 -23.42932,-46.56563 -23.42694,-46.56627 -23.42531,-46.56574 -23.42427,-46.56643 -23.42371,-46.56674 -23.422,-46.5661 -23.41882,-46.56536 -23.41801,-46.5669 -23.41614,-46.566 -23.41472,-46.565 -23.41454,-46.56345 -23.41354,-46.56313 -23.41314,-46.56161 -23.41311,-46.56161 -23.41231,-46.56078 -23.41212,-46.55981 -23.41084,-46.5591 -23.41066,-46.55812 -23.41106,-46.55738 -23.41002,-46.55644 -23.40959,-46.55606 -23.40818,-46.55652 -23.40705,-46.55652 -23.40513,-46.55595 -23.40321,-46.55496 -23.4019,-46.55635 -23.39859,-46.55633 -23.39768,-46.5521 -23.39243,-46.5501 -23.39105,-46.54712 -23.38773,-46.54548 -23.38672,-46.54383 -23.38781,-46.54008 -23.39151,-46.53802 -23.39487,-46.5335 -23.39832,-46.53416 -23.39989,-46.5341 -23.401,-46.53498 -23.40303,-46.53396 -23.40306,-46.53302 -23.40403,-46.53225 -23.40344,-46.53209 -23.40276,-46.53248 -23.40137,-46.53172 -23.39989,-46.52963 -23.39828,-46.52999 -23.3966,-46.52867 -23.39595,-46.52457 -23.38959,-46.52028 -23.38944,-46.51522 -23.39091,-46.51258 -23.3906,-46.50651 -23.39283,-46.50475 -23.39393,-46.50307 -23.39428,-46.49654 -23.39336,-46.49828 -23.39627,-46.50009 -23.3982,-46.50178 -23.39942,-46.50407 -23.40044,-46.50483 -23.40146,-46.50565 -23.40178,-46.50746 -23.40592,-46.50744 -23.40749,-46.50817 -23.40918,-46.50783 -23.41021,-46.52171 -23.41582,-46.52316 -23.41607,-46.52426 -23.41687,-46.52448 -23.4165,-46.52545 -23.41757,-46.52571 -23.41687,-46.52644 -23.41755,-46.53071 -23.41897,-46.53602 -23.41651,-46.5359 -23.41863,-46.53491 -23.42052,-46.5418 -23.42303,-46.54044 -23.42576,-46.54419 -23.42619,-46.54433 -23.42775,-46.5452 -23.42796,-46.54446 -23.42837,-46.54591 -23.42995,-46.54539 -23.43057)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'cabucu';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Cabuçu de Cima', 'cabucu-de-cima', 'sp-guarulhos-cabucu-de-cima', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'cabucu-de-cima' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50675 -23.35264,-46.5046 -23.35202,-46.50236 -23.35205,-46.49991 -23.35147,-46.49769 -23.35017,-46.49594 -23.34823,-46.49423 -23.34838,-46.4937 -23.34887,-46.49271 -23.34869,-46.48988 -23.3498,-46.48852 -23.3498,-46.48736 -23.35076,-46.48677 -23.35415,-46.48709 -23.35637,-46.48646 -23.35835,-46.48228 -23.36017,-46.48084 -23.3621,-46.47988 -23.36217,-46.47928 -23.36182,-46.47954 -23.36336,-46.48185 -23.36455,-46.4826 -23.36455,-46.48328 -23.36526,-46.48303 -23.36834,-46.48215 -23.36994,-46.48183 -23.37287,-46.48247 -23.3738,-46.484 -23.37475,-46.48448 -23.37558,-46.4867 -23.37592,-46.48754 -23.37639,-46.48778 -23.3789,-46.49006 -23.38229,-46.49311 -23.3826,-46.49452 -23.3845,-46.49639 -23.3861,-46.49617 -23.38842,-46.49532 -23.38897,-46.49406 -23.38873,-46.49342 -23.38939,-46.49369 -23.39165,-46.49535 -23.391,-46.49636 -23.39202,-46.49654 -23.39336,-46.50307 -23.39428,-46.50475 -23.39393,-46.50651 -23.39283,-46.51258 -23.3906,-46.51522 -23.39091,-46.52028 -23.38944,-46.52457 -23.38959,-46.52867 -23.39595,-46.52999 -23.3966,-46.52963 -23.39828,-46.53172 -23.39989,-46.53248 -23.40137,-46.53209 -23.40276,-46.53225 -23.40344,-46.53302 -23.40403,-46.53396 -23.40306,-46.53498 -23.40303,-46.5341 -23.401,-46.53416 -23.39989,-46.5335 -23.39832,-46.53802 -23.39487,-46.54008 -23.39151,-46.54383 -23.38781,-46.54548 -23.38672,-46.54576 -23.38601,-46.54453 -23.38415,-46.54465 -23.38118,-46.54519 -23.37873,-46.54512 -23.3762,-46.54459 -23.37544,-46.54196 -23.37389,-46.53886 -23.37057,-46.53723 -23.36958,-46.53711 -23.36881,-46.53775 -23.36631,-46.53645 -23.36386,-46.53477 -23.36296,-46.53366 -23.36187,-46.53111 -23.36141,-46.52873 -23.35982,-46.52559 -23.35863,-46.52186 -23.35589,-46.52052 -23.35452,-46.51871 -23.35467,-46.51585 -23.35423,-46.51049 -23.35553,-46.50868 -23.35491,-46.50675 -23.35264)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'cabucu-de-cima';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Capelinha', 'capelinha', 'sp-guarulhos-capelinha', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'capelinha' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.44007 -23.36383,-46.44267 -23.3632,-46.44451 -23.36401,-46.44626 -23.36387,-46.44769 -23.36292,-46.44498 -23.36023,-46.44482 -23.35821,-46.44423 -23.35643,-46.44501 -23.35421,-46.44833 -23.35062,-46.44846 -23.34972,-46.44659 -23.34695,-46.44502 -23.34554,-46.44459 -23.34403,-46.44376 -23.34323,-46.4443 -23.34083,-46.44317 -23.34051,-46.44121 -23.342,-46.43909 -23.34199,-46.43943 -23.34068,-46.43862 -23.33945,-46.4353 -23.33739,-46.43372 -23.33684,-46.43167 -23.33515,-46.42743 -23.33625,-46.42173 -23.33871,-46.41899 -23.3413,-46.41497 -23.34337,-46.40892 -23.34616,-46.40426 -23.34758,-46.40458 -23.35101,-46.40694 -23.35278,-46.4078 -23.35417,-46.4104 -23.35497,-46.41116 -23.357,-46.41215 -23.35819,-46.41271 -23.3586,-46.41242 -23.36335,-46.41314 -23.36445,-46.41386 -23.36471,-46.41361 -23.3669,-46.41397 -23.36775,-46.41486 -23.36841,-46.41502 -23.36932,-46.41569 -23.37027,-46.41429 -23.37162,-46.41447 -23.37366,-46.43548 -23.3805,-46.43629 -23.3802,-46.43411 -23.37595,-46.431 -23.37405,-46.43089 -23.37324,-46.43329 -23.36943,-46.43724 -23.3683,-46.43799 -23.3667,-46.43976 -23.36671,-46.44076 -23.36477,-46.44007 -23.36383)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'capelinha';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Cecap', 'cecap', 'sp-guarulhos-cecap', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'cecap' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49547 -23.45886,-46.49614 -23.45772,-46.49736 -23.45693,-46.49795 -23.45584,-46.50177 -23.45727,-46.50255 -23.45369,-46.50363 -23.45164,-46.50385 -23.45031,-46.5022 -23.44926,-46.49905 -23.44969,-46.49431 -23.44836,-46.49398 -23.4483,-46.49218 -23.4525,-46.49145 -23.45306,-46.49104 -23.45446,-46.49086 -23.45621,-46.49129 -23.45841,-46.49101 -23.4585,-46.49055 -23.46181,-46.49615 -23.4639,-46.49746 -23.46246,-46.49773 -23.46151,-46.49812 -23.46143,-46.49694 -23.45988,-46.49547 -23.45886)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'cecap';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Centro', 'centro', 'sp-guarulhos-centro', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'centro' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53417 -23.47596,-46.53351 -23.47378,-46.53766 -23.4711,-46.53842 -23.46976,-46.53857 -23.46717,-46.5382 -23.46723,-46.53602 -23.46512,-46.53833 -23.46215,-46.53882 -23.46003,-46.54064 -23.45834,-46.54161 -23.45611,-46.53882 -23.45496,-46.53976 -23.45416,-46.53823 -23.45338,-46.53728 -23.45439,-46.53779 -23.45528,-46.53749 -23.45577,-46.53654 -23.45541,-46.53612 -23.45498,-46.53639 -23.45387,-46.53459 -23.45354,-46.53406 -23.45418,-46.53319 -23.459,-46.5303 -23.46436,-46.53028 -23.46532,-46.527 -23.46329,-46.52663 -23.46436,-46.52441 -23.46637,-46.51767 -23.47137,-46.52086 -23.47303,-46.53219 -23.48007,-46.53297 -23.47899,-46.53327 -23.47655,-46.53433 -23.47629,-46.53417 -23.47596)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'centro';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Cocaia', 'cocaia', 'sp-guarulhos-cocaia', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'cocaia' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51783 -23.43648,-46.51833 -23.43767,-46.51503 -23.43887,-46.5133 -23.44055,-46.51384 -23.44092,-46.51438 -23.44083,-46.51453 -23.44125,-46.51454 -23.44421,-46.51774 -23.44422,-46.51774 -23.44489,-46.51854 -23.44488,-46.51947 -23.44581,-46.5201 -23.44564,-46.52098 -23.44812,-46.52083 -23.44931,-46.52495 -23.44885,-46.52547 -23.44767,-46.52497 -23.44572,-46.52571 -23.44505,-46.52572 -23.44394,-46.52602 -23.44363,-46.52586 -23.44273,-46.5263 -23.44215,-46.52571 -23.44076,-46.5264 -23.43957,-46.52301 -23.43948,-46.52386 -23.43648,-46.52544 -23.43451,-46.52609 -23.43429,-46.52565 -23.43336,-46.52451 -23.43474,-46.5224 -23.43433,-46.52196 -23.43423,-46.52143 -23.43118,-46.51746 -23.43161,-46.51624 -23.43211,-46.51783 -23.43648)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'cocaia';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Cumbíca', 'cumbica', 'sp-guarulhos-cumbica', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'cumbica' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48716 -23.47272,-46.4879 -23.46797,-46.48786 -23.46492,-46.49039 -23.46271,-46.49103 -23.45844,-46.48922 -23.45812,-46.48691 -23.4567,-46.48609 -23.45548,-46.48604 -23.4541,-46.48539 -23.45308,-46.48218 -23.45139,-46.48024 -23.45107,-46.47196 -23.44784,-46.47138 -23.44711,-46.47102 -23.44551,-46.46953 -23.44313,-46.46786 -23.43817,-46.46717 -23.43716,-46.46182 -23.43491,-46.45936 -23.43508,-46.45821 -23.43351,-46.45772 -23.4333,-46.45531 -23.43314,-46.4542 -23.43266,-46.45155 -23.4325,-46.45017 -23.43279,-46.44857 -23.4323,-46.44476 -23.43378,-46.44352 -23.43366,-46.4419 -23.43495,-46.43941 -23.43619,-46.43901 -23.43706,-46.43473 -23.43815,-46.43467 -23.43894,-46.43566 -23.44034,-46.43597 -23.44215,-46.43527 -23.44321,-46.43525 -23.4457,-46.43264 -23.44949,-46.43026 -23.4512,-46.43 -23.45222,-46.42869 -23.45363,-46.42872 -23.4544,-46.43088 -23.45442,-46.4321 -23.45555,-46.43416 -23.45669,-46.43855 -23.45723,-46.44005 -23.45937,-46.44089 -23.45993,-46.44274 -23.46024,-46.44216 -23.46044,-46.44158 -23.46129,-46.44274 -23.46279,-46.44292 -23.4644,-46.44016 -23.46451,-46.43846 -23.46567,-46.43903 -23.46933,-46.4416 -23.47241,-46.44205 -23.47357,-46.44178 -23.47463,-46.44105 -23.47468,-46.44088 -23.4764,-46.43783 -23.47987,-46.43956 -23.48008,-46.44055 -23.47953,-46.44197 -23.47945,-46.4464 -23.48077,-46.4562 -23.48264,-46.45829 -23.48249,-46.46082 -23.48304,-46.46327 -23.48283,-46.46844 -23.48145,-46.47485 -23.47838,-46.4782 -23.47767,-46.48 -23.47691,-46.48518 -23.47702,-46.4878 -23.47755,-46.48731 -23.47578,-46.48716 -23.47272)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'cumbica';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Fátima', 'fatima', 'sp-guarulhos-fatima', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'fatima' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50616 -23.45305,-46.50289 -23.45263,-46.50177 -23.45727,-46.50479 -23.45783,-46.50499 -23.45899,-46.50448 -23.4609,-46.50534 -23.4608,-46.50571 -23.46159,-46.50497 -23.46199,-46.50589 -23.46302,-46.50648 -23.46321,-46.50662 -23.46268,-46.50834 -23.46316,-46.50748 -23.46446,-46.51049 -23.4654,-46.51281 -23.46478,-46.51358 -23.4652,-46.51379 -23.46473,-46.5127 -23.46209,-46.5134 -23.46084,-46.51185 -23.45592,-46.51387 -23.45115,-46.50983 -23.45291,-46.50616 -23.45305)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'fatima';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Fortaleza', 'fortaleza', 'sp-guarulhos-fortaleza', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'fortaleza' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4583 -23.38881,-46.45788 -23.38831,-46.45843 -23.38797,-46.45729 -23.38754,-46.45664 -23.38637,-46.45757 -23.38249,-46.45715 -23.38154,-46.45722 -23.37873,-46.45852 -23.37672,-46.45809 -23.37493,-46.45592 -23.3742,-46.45372 -23.37176,-46.45207 -23.37095,-46.45146 -23.36887,-46.45152 -23.36629,-46.45118 -23.36543,-46.45038 -23.36441,-46.44869 -23.36423,-46.44794 -23.36378,-46.44769 -23.36292,-46.44626 -23.36387,-46.44451 -23.36401,-46.44267 -23.3632,-46.44007 -23.36383,-46.44076 -23.36477,-46.43976 -23.36671,-46.43799 -23.3667,-46.43724 -23.3683,-46.43308 -23.3696,-46.43089 -23.37324,-46.431 -23.37405,-46.43411 -23.37595,-46.43629 -23.3802,-46.43533 -23.38043,-46.4363 -23.38356,-46.44047 -23.38638,-46.44211 -23.38829,-46.44268 -23.38953,-46.44945 -23.39215,-46.45258 -23.39374,-46.45332 -23.39416,-46.45386 -23.39582,-46.45651 -23.39467,-46.45525 -23.39297,-46.45788 -23.39121,-46.4583 -23.38881)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'fortaleza';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Gopoúva', 'gopouva', 'sp-guarulhos-gopouva', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'gopouva' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5434 -23.4721,-46.54399 -23.47237,-46.54411 -23.47159,-46.54471 -23.4716,-46.54475 -23.47204,-46.54611 -23.47219,-46.54594 -23.47173,-46.54724 -23.47136,-46.54947 -23.47739,-46.55142 -23.4741,-46.55154 -23.47202,-46.55124 -23.47148,-46.55275 -23.47116,-46.55245 -23.46892,-46.55119 -23.46454,-46.55174 -23.46435,-46.55037 -23.46211,-46.54793 -23.46078,-46.54822 -23.45948,-46.54564 -23.45909,-46.54541 -23.45871,-46.54251 -23.45828,-46.54228 -23.45851,-46.54092 -23.45786,-46.53882 -23.46003,-46.53833 -23.46215,-46.53602 -23.46512,-46.5382 -23.46723,-46.53857 -23.46717,-46.53823 -23.47041,-46.53859 -23.47064,-46.53932 -23.47004,-46.5406 -23.47027,-46.54066 -23.47124,-46.54032 -23.47171,-46.54138 -23.47239,-46.54189 -23.47161,-46.5434 -23.4721)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'gopouva';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Invernada', 'invernada', 'sp-guarulhos-invernada', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'invernada' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49107 -23.41222,-46.49255 -23.41107,-46.49329 -23.40937,-46.49433 -23.40851,-46.4989 -23.40851,-46.50125 -23.40798,-46.50134 -23.40671,-46.50223 -23.40662,-46.5025 -23.40624,-46.50453 -23.40704,-46.50498 -23.40646,-46.50589 -23.40649,-46.50744 -23.40737,-46.50743 -23.40581,-46.50589 -23.40221,-46.50407 -23.40044,-46.50178 -23.39942,-46.50009 -23.3982,-46.49828 -23.39627,-46.49643 -23.39318,-46.4965 -23.39231,-46.49575 -23.3912,-46.49511 -23.39102,-46.49365 -23.39161,-46.49342 -23.38939,-46.49406 -23.38873,-46.49516 -23.38898,-46.496 -23.38869,-46.49646 -23.38627,-46.49452 -23.3845,-46.49311 -23.3826,-46.49089 -23.38256,-46.48976 -23.38199,-46.48778 -23.3789,-46.48754 -23.37639,-46.4867 -23.37592,-46.48513 -23.3758,-46.48413 -23.37523,-46.48302 -23.3764,-46.48241 -23.375,-46.48015 -23.37408,-46.47844 -23.3742,-46.47606 -23.37269,-46.47693 -23.37185,-46.47476 -23.36969,-46.47387 -23.36922,-46.47231 -23.36964,-46.47058 -23.36929,-46.4702 -23.37207,-46.47163 -23.37227,-46.47266 -23.37228,-46.47486 -23.37433,-46.47506 -23.37503,-46.47366 -23.37544,-46.47425 -23.37708,-46.47512 -23.37669,-46.47495 -23.37847,-46.47296 -23.38044,-46.47127 -23.38102,-46.47022 -23.38301,-46.46859 -23.38121,-46.46803 -23.38144,-46.46793 -23.38219,-46.46904 -23.38519,-46.47104 -23.3859,-46.4712 -23.38456,-46.47596 -23.38623,-46.47604 -23.3875,-46.47667 -23.38868,-46.47664 -23.39246,-46.4796 -23.39305,-46.48306 -23.39314,-46.48334 -23.392,-46.48387 -23.39249,-46.48395 -23.39695,-46.48366 -23.39765,-46.48238 -23.39875,-46.4823 -23.39941,-46.48506 -23.40149,-46.48587 -23.40341,-46.48536 -23.40454,-46.48527 -23.40419,-46.47977 -23.40342,-46.48019 -23.40614,-46.48082 -23.40841,-46.48481 -23.40875,-46.4849 -23.41143,-46.48562 -23.41223,-46.48553 -23.41282,-46.48718 -23.41414,-46.4877 -23.41559,-46.4876 -23.41703,-46.48878 -23.41911,-46.48776 -23.42084,-46.49042 -23.42255,-46.4902 -23.4213,-46.48814 -23.41708,-46.48859 -23.41634,-46.49068 -23.41492,-46.49107 -23.41222)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'invernada';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Itaím', 'itaim', 'sp-guarulhos-itaim', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'itaim' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39535 -23.46341,-46.39146 -23.46261,-46.39095 -23.4639,-46.38955 -23.46557,-46.38846 -23.47019,-46.38912 -23.47094,-46.38635 -23.47317,-46.38713 -23.47413,-46.38631 -23.47563,-46.38705 -23.4768,-46.38631 -23.47958,-46.38761 -23.48182,-46.38856 -23.4823,-46.3919 -23.48056,-46.39495 -23.48249,-46.39689 -23.48429,-46.39754 -23.48424,-46.39897 -23.48294,-46.39973 -23.48316,-46.40023 -23.48339,-46.40144 -23.48526,-46.40234 -23.48479,-46.40304 -23.48536,-46.40384 -23.48486,-46.40473 -23.48606,-46.40602 -23.4859,-46.40655 -23.48507,-46.40663 -23.48396,-46.40616 -23.48155,-46.40563 -23.48129,-46.40449 -23.48142,-46.40395 -23.48094,-46.40568 -23.479,-46.40441 -23.4782,-46.40529 -23.47736,-46.40536 -23.47627,-46.40589 -23.47634,-46.40641 -23.4775,-46.40694 -23.47772,-46.40822 -23.47679,-46.40849 -23.47547,-46.40997 -23.47509,-46.41014 -23.47454,-46.40762 -23.47271,-46.40622 -23.47265,-46.40464 -23.47103,-46.4041 -23.47106,-46.40333 -23.4692,-46.4041 -23.46808,-46.4033 -23.46669,-46.4039 -23.46422,-46.40187 -23.46397,-46.39812 -23.46425,-46.39535 -23.46341)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'itaim';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Itapegica', 'itapegica', 'sp-guarulhos-itapegica', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'itapegica' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54824 -23.48123,-46.54768 -23.48208,-46.54774 -23.483,-46.54732 -23.48396,-46.54644 -23.48427,-46.54576 -23.48559,-46.5447 -23.48608,-46.5436 -23.48764,-46.56208 -23.50002,-46.56205 -23.4992,-46.56054 -23.49649,-46.56002 -23.49378,-46.55995 -23.48947,-46.56087 -23.48822,-46.56119 -23.48694,-46.56145 -23.48444,-46.5612 -23.48334,-46.56101 -23.48147,-46.56131 -23.4792,-46.56079 -23.47791,-46.56077 -23.47671,-46.56163 -23.47469,-46.55985 -23.47374,-46.55863 -23.47219,-46.55599 -23.47208,-46.55603 -23.47238,-46.55487 -23.47343,-46.55299 -23.472,-46.55275 -23.47116,-46.55124 -23.47148,-46.55154 -23.47202,-46.55142 -23.4741,-46.54903 -23.47813,-46.54907 -23.47915,-46.54824 -23.48123)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'itapegica';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Jardim Vila Galvão', 'jardim-vila-galvao', 'sp-guarulhos-jardim-vila-galvao', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'jardim-vila-galvao' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55988 -23.4611,-46.55894 -23.46019,-46.55811 -23.45829,-46.55778 -23.45827,-46.55723 -23.45956,-46.55758 -23.46008,-46.55705 -23.46012,-46.55718 -23.4606,-46.55599 -23.46106,-46.55442 -23.46087,-46.55447 -23.46298,-46.55418 -23.46313,-46.55658 -23.47219,-46.55863 -23.47219,-46.55985 -23.47374,-46.56163 -23.47469,-46.56163 -23.47312,-46.56343 -23.47053,-46.56548 -23.46851,-46.56662 -23.46564,-46.56779 -23.46469,-46.5684 -23.46327,-46.56794 -23.46303,-46.56715 -23.46346,-46.55988 -23.4611)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'jardim-vila-galvao';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Lavras', 'lavras', 'sp-guarulhos-lavras', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'lavras' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42867 -23.402,-46.43353 -23.4065,-46.43215 -23.40741,-46.43184 -23.4087,-46.43184 -23.41059,-46.4328 -23.41426,-46.43794 -23.41624,-46.43959 -23.41613,-46.4401 -23.41692,-46.44254 -23.41638,-46.44595 -23.41718,-46.44946 -23.41859,-46.45246 -23.42069,-46.45385 -23.41837,-46.45182 -23.41532,-46.452 -23.41471,-46.44889 -23.41411,-46.4493 -23.4137,-46.44649 -23.41178,-46.44385 -23.41008,-46.44163 -23.40764,-46.43618 -23.40545,-46.43719 -23.40095,-46.43833 -23.39989,-46.43862 -23.39904,-46.43466 -23.39734,-46.43545 -23.39298,-46.43398 -23.39285,-46.432 -23.39191,-46.43094 -23.39234,-46.43031 -23.39508,-46.42905 -23.39751,-46.42829 -23.40144,-46.42867 -23.402)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'lavras';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Macedo', 'macedo', 'sp-guarulhos-macedo', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'macedo' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5131 -23.45982,-46.5134 -23.46108,-46.5127 -23.46209,-46.51379 -23.46473,-46.51358 -23.4652,-46.51281 -23.46478,-46.51223 -23.46495,-46.51068 -23.46783,-46.50934 -23.4677,-46.50919 -23.46848,-46.51767 -23.47137,-46.52032 -23.46945,-46.52638 -23.46465,-46.527 -23.46329,-46.5233 -23.46087,-46.52102 -23.4587,-46.52013 -23.45699,-46.51199 -23.45519,-46.51192 -23.45628,-46.5131 -23.45982)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'macedo';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Maia', 'maia', 'sp-guarulhos-maia', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'maia' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5319 -23.46148,-46.53319 -23.459,-46.53406 -23.45418,-46.53448 -23.45392,-46.53518 -23.45095,-46.53694 -23.44855,-46.53693 -23.44604,-46.53527 -23.44723,-46.53451 -23.44712,-46.53413 -23.44627,-46.53319 -23.4464,-46.52436 -23.46171,-46.53028 -23.46532,-46.5303 -23.46436,-46.5319 -23.46148)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'maia';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Mato das Cobras', 'mato-das-cobras', 'sp-guarulhos-mato-das-cobras', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'mato-das-cobras' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41304 -23.38746,-46.41589 -23.38967,-46.41639 -23.391,-46.41949 -23.39356,-46.42077 -23.39745,-46.42234 -23.39987,-46.42519 -23.40068,-46.42699 -23.39805,-46.42782 -23.39735,-46.42905 -23.39751,-46.42993 -23.3961,-46.43083 -23.3925,-46.43196 -23.392,-46.43182 -23.39138,-46.4327 -23.39,-46.43237 -23.38947,-46.433 -23.38878,-46.43268 -23.38853,-46.43271 -23.38889,-46.43212 -23.38943,-46.43056 -23.3874,-46.43311 -23.38472,-46.43363 -23.38225,-46.43479 -23.38136,-46.43533 -23.38043,-46.41738 -23.37467,-46.41447 -23.37346,-46.41429 -23.37162,-46.41569 -23.37027,-46.41502 -23.36932,-46.41486 -23.36841,-46.41437 -23.36802,-46.39039 -23.37398,-46.39031 -23.37433,-46.39212 -23.37447,-46.39352 -23.37645,-46.39235 -23.37731,-46.39195 -23.37625,-46.39134 -23.37578,-46.38978 -23.37579,-46.3889 -23.37791,-46.38986 -23.37862,-46.39051 -23.38088,-46.39046 -23.38149,-46.38947 -23.3825,-46.38952 -23.38281,-46.39175 -23.38505,-46.39287 -23.38742,-46.39473 -23.38939,-46.3964 -23.39046,-46.39695 -23.39022,-46.39774 -23.39488,-46.39739 -23.396,-46.39859 -23.39772,-46.39931 -23.4,-46.40068 -23.40135,-46.40303 -23.4001,-46.40581 -23.40125,-46.40713 -23.40011,-46.40769 -23.39759,-46.40933 -23.3936,-46.4109 -23.39038,-46.41304 -23.38746)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'mato-das-cobras';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Monte Carmelo', 'monte-carmelo', 'sp-guarulhos-monte-carmelo', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'monte-carmelo' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51162 -23.44116,-46.50988 -23.43969,-46.5078 -23.43983,-46.50761 -23.44354,-46.50825 -23.44642,-46.51269 -23.44644,-46.51282 -23.44688,-46.51401 -23.44764,-46.51412 -23.44814,-46.51455 -23.44814,-46.5147 -23.44682,-46.51469 -23.44236,-46.51438 -23.44083,-46.51384 -23.44092,-46.5133 -23.44055,-46.51252 -23.44144,-46.51162 -23.44116)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'monte-carmelo';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Morro Grande', 'morro-grande', 'sp-guarulhos-morro-grande', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'morro-grande' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.38978 -23.37579,-46.39134 -23.37578,-46.39195 -23.37625,-46.39235 -23.37731,-46.39352 -23.37645,-46.39212 -23.37447,-46.39031 -23.37433,-46.39049 -23.3735,-46.39482 -23.37249,-46.39461 -23.37198,-46.39286 -23.37089,-46.39533 -23.37103,-46.39546 -23.37081,-46.39437 -23.37033,-46.3945 -23.36936,-46.39552 -23.36948,-46.39636 -23.36891,-46.39602 -23.3663,-46.39319 -23.36525,-46.39241 -23.36454,-46.39224 -23.36381,-46.3931 -23.36163,-46.39303 -23.36065,-46.39354 -23.36098,-46.39576 -23.35856,-46.39797 -23.35744,-46.39883 -23.3556,-46.39876 -23.35464,-46.39978 -23.35372,-46.39976 -23.35239,-46.40124 -23.35194,-46.40195 -23.34838,-46.40892 -23.34616,-46.41899 -23.3413,-46.42173 -23.33871,-46.42743 -23.33625,-46.43167 -23.33515,-46.43266 -23.33413,-46.43385 -23.33125,-46.4333 -23.33033,-46.43105 -23.32943,-46.43042 -23.32879,-46.4288 -23.32468,-46.42764 -23.32349,-46.42688 -23.32328,-46.42596 -23.32366,-46.42546 -23.32339,-46.42428 -23.32035,-46.42292 -23.31932,-46.42373 -23.31726,-46.42328 -23.31641,-46.42171 -23.31546,-46.41867 -23.31638,-46.4178 -23.31594,-46.41715 -23.3151,-46.41627 -23.3133,-46.41392 -23.31023,-46.4135 -23.30832,-46.41093 -23.30648,-46.4105 -23.30579,-46.41031 -23.30431,-46.4121 -23.30272,-46.41227 -23.30202,-46.41199 -23.30167,-46.4083 -23.30029,-46.40508 -23.30097,-46.40274 -23.29912,-46.40263 -23.29839,-46.40344 -23.29615,-46.40114 -23.29585,-46.40064 -23.29532,-46.40075 -23.29157,-46.39997 -23.28878,-46.39824 -23.28771,-46.39625 -23.28582,-46.39497 -23.28593,-46.39033 -23.28752,-46.38742 -23.28693,-46.38698 -23.28657,-46.38653 -23.28507,-46.38469 -23.28379,-46.38421 -23.28117,-46.38179 -23.27828,-46.3814 -23.27806,-46.38007 -23.27856,-46.37872 -23.27871,-46.37609 -23.27833,-46.3717 -23.27567,-46.36932 -23.27501,-46.36716 -23.27517,-46.36549 -23.27385,-46.36416 -23.27408,-46.36238 -23.27599,-46.362 -23.27709,-46.36265 -23.27875,-46.36181 -23.28279,-46.36088 -23.284,-46.35928 -23.28499,-46.35847 -23.28626,-46.35658 -23.28803,-46.35621 -23.28926,-46.35639 -23.28988,-46.35784 -23.29092,-46.35821 -23.2921,-46.35718 -23.29565,-46.35591 -23.29682,-46.35542 -23.29833,-46.35608 -23.29968,-46.35639 -23.30287,-46.35808 -23.30422,-46.35876 -23.30526,-46.35807 -23.30782,-46.35658 -23.30858,-46.35533 -23.31011,-46.35586 -23.31444,-46.35751 -23.31597,-46.35817 -23.31723,-46.35685 -23.32153,-46.35417 -23.32471,-46.35379 -23.3267,-46.35176 -23.32772,-46.35042 -23.329,-46.34538 -23.32936,-46.34012 -23.32866,-46.33678 -23.3291,-46.33587 -23.33025,-46.33615 -23.33118,-46.336 -23.33299,-46.33654 -23.33476,-46.33829 -23.33469,-46.33986 -23.33511,-46.33995 -23.33637,-46.34046 -23.33665,-46.3415 -23.33838,-46.34079 -23.33913,-46.34205 -23.33988,-46.34162 -23.3408,-46.34176 -23.34127,-46.34259 -23.34173,-46.34415 -23.34181,-46.34424 -23.34226,-46.3434 -23.34276,-46.34338 -23.34328,-46.34505 -23.34414,-46.34443 -23.34506,-46.34605 -23.34608,-46.34697 -23.34784,-46.34851 -23.34842,-46.34988 -23.3498,-46.35025 -23.34927,-46.35145 -23.34997,-46.35168 -23.35102,-46.35133 -23.35158,-46.35205 -23.35187,-46.35211 -23.35244,-46.35373 -23.35203,-46.35407 -23.35239,-46.35502 -23.35241,-46.35539 -23.35304,-46.35589 -23.35317,-46.35593 -23.35366,-46.35782 -23.35541,-46.35748 -23.3556,-46.3574 -23.35709,-46.35839 -23.35781,-46.35824 -23.3585,-46.35888 -23.35843,-46.35967 -23.35928,-46.36143 -23.35989,-46.36287 -23.35947,-46.36329 -23.36013,-46.36296 -23.36065,-46.36315 -23.36132,-46.36463 -23.36267,-46.36617 -23.36371,-46.36736 -23.36386,-46.36996 -23.36508,-46.37095 -23.367,-46.37204 -23.3674,-46.37242 -23.36904,-46.37229 -23.37008,-46.36995 -23.37478,-46.37032 -23.37704,-46.37112 -23.37739,-46.37352 -23.37741,-46.37558 -23.37852,-46.37767 -23.37862,-46.38057 -23.37954,-46.38194 -23.3805,-46.38554 -23.38064,-46.38754 -23.38042,-46.38796 -23.38002,-46.38978 -23.37579)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'morro-grande';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Morros', 'morros', 'sp-guarulhos-morros', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'morros' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51524 -23.42961,-46.51616 -23.43071,-46.51624 -23.43211,-46.51967 -23.43119,-46.52143 -23.43118,-46.52196 -23.43423,-46.52451 -23.43474,-46.52565 -23.43336,-46.52609 -23.43429,-46.52695 -23.43354,-46.52829 -23.43329,-46.52759 -23.4322,-46.52828 -23.43169,-46.53002 -23.43265,-46.53191 -23.4312,-46.53267 -23.42873,-46.53389 -23.4259,-46.53407 -23.42609,-46.53409 -23.42502,-46.53358 -23.42386,-46.5359 -23.41863,-46.53602 -23.41651,-46.53071 -23.41897,-46.52644 -23.41755,-46.52565 -23.41689,-46.52545 -23.41757,-46.52448 -23.4165,-46.52426 -23.41687,-46.52316 -23.41607,-46.52171 -23.41582,-46.51752 -23.414,-46.5165 -23.41511,-46.51376 -23.4169,-46.51295 -23.41709,-46.51305 -23.41867,-46.51357 -23.41972,-46.51304 -23.41975,-46.51233 -23.42237,-46.51104 -23.42404,-46.5095 -23.42494,-46.51224 -23.42594,-46.51271 -23.42703,-46.51524 -23.42961)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'morros';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Paraventi', 'paraventi', 'sp-guarulhos-paraventi', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'paraventi' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52593 -23.45894,-46.53185 -23.44838,-46.53027 -23.44848,-46.53007 -23.44884,-46.52526 -23.44799,-46.52481 -23.44897,-46.52317 -23.44907,-46.52237 -23.45161,-46.52195 -23.45347,-46.52142 -23.45403,-46.52159 -23.45502,-46.52129 -23.45659,-46.52043 -23.45757,-46.52058 -23.45788,-46.52102 -23.4587,-46.52436 -23.46171,-46.52593 -23.45894)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'paraventi';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Picanço', 'picanco', 'sp-guarulhos-picanco', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'picanco' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54579 -23.45207,-46.54767 -23.45032,-46.54792 -23.4498,-46.54765 -23.44896,-46.5486 -23.44876,-46.55191 -23.44656,-46.55355 -23.44462,-46.55333 -23.44435,-46.55556 -23.4438,-46.55756 -23.44403,-46.55804 -23.44458,-46.5589 -23.44361,-46.55908 -23.44177,-46.55944 -23.4418,-46.55918 -23.44067,-46.55506 -23.43979,-46.55352 -23.4375,-46.55277 -23.43692,-46.55303 -23.43251,-46.55251 -23.43336,-46.5519 -23.43315,-46.55116 -23.43457,-46.55088 -23.43433,-46.5506 -23.43455,-46.55068 -23.43425,-46.55025 -23.4341,-46.55005 -23.4346,-46.5486 -23.43415,-46.54825 -23.43482,-46.54798 -23.43422,-46.54611 -23.43516,-46.54456 -23.43384,-46.54294 -23.43656,-46.54262 -23.4363,-46.54239 -23.43657,-46.54118 -23.43801,-46.54093 -23.43785,-46.54046 -23.43838,-46.53988 -23.43987,-46.54027 -23.44224,-46.53871 -23.44322,-46.53692 -23.44622,-46.53694 -23.44855,-46.53518 -23.45095,-46.53459 -23.45354,-46.53639 -23.45387,-46.53613 -23.45508,-46.53749 -23.45577,-46.53789 -23.45504,-46.53728 -23.45439,-46.53823 -23.45338,-46.53976 -23.45416,-46.53882 -23.45496,-46.54162 -23.45601,-46.5419 -23.45528,-46.54317 -23.45457,-46.54292 -23.45434,-46.54327 -23.45389,-46.54579 -23.45207)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'picanco';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Pimentas', 'pimentas', 'sp-guarulhos-pimentas', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'pimentas' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39299 -23.45802,-46.39197 -23.45887,-46.39237 -23.46083,-46.39146 -23.46261,-46.39636 -23.46353,-46.39812 -23.46425,-46.40187 -23.46397,-46.4039 -23.46422,-46.4033 -23.46669,-46.4041 -23.46808,-46.40333 -23.4692,-46.4041 -23.47106,-46.40464 -23.47103,-46.40622 -23.47265,-46.40762 -23.47271,-46.4079 -23.47211,-46.41013 -23.47161,-46.41037 -23.47122,-46.41017 -23.47065,-46.41072 -23.47037,-46.41205 -23.47042,-46.41521 -23.47258,-46.41516 -23.47294,-46.4143 -23.47316,-46.41404 -23.4736,-46.41429 -23.47409,-46.41503 -23.47438,-46.4156 -23.47419,-46.41623 -23.47288,-46.4171 -23.47242,-46.41838 -23.47304,-46.41837 -23.47416,-46.41889 -23.47439,-46.4217 -23.47311,-46.42478 -23.47274,-46.42706 -23.47201,-46.43005 -23.47367,-46.42984 -23.47604,-46.43164 -23.47642,-46.43146 -23.47703,-46.43077 -23.4775,-46.43092 -23.4779,-46.43328 -23.47725,-46.43347 -23.47644,-46.43391 -23.47617,-46.43608 -23.47575,-46.43649 -23.47618,-46.43631 -23.47691,-46.43501 -23.47793,-46.43495 -23.47835,-46.43783 -23.47987,-46.44088 -23.4764,-46.44105 -23.47468,-46.44178 -23.47463,-46.44198 -23.47403,-46.44189 -23.47284,-46.43903 -23.46933,-46.43846 -23.46567,-46.44016 -23.46451,-46.44292 -23.4644,-46.44274 -23.46279,-46.44158 -23.46129,-46.44216 -23.46044,-46.44274 -23.46024,-46.44089 -23.45993,-46.44005 -23.45937,-46.43842 -23.45717,-46.43416 -23.45669,-46.4321 -23.45555,-46.43103 -23.45447,-46.42872 -23.4544,-46.42869 -23.45363,-46.43 -23.45222,-46.43026 -23.4512,-46.43247 -23.44968,-46.43525 -23.4457,-46.43527 -23.44321,-46.43597 -23.44215,-46.43571 -23.44055,-46.43463 -23.43866,-46.43394 -23.43837,-46.43157 -23.43766,-46.43068 -23.43856,-46.42684 -23.43858,-46.42594 -23.43877,-46.42473 -23.43962,-46.42399 -23.43952,-46.42262 -23.44246,-46.42112 -23.44385,-46.42094 -23.44473,-46.41996 -23.44622,-46.41523 -23.44436,-46.41461 -23.44113,-46.41507 -23.44083,-46.41431 -23.43992,-46.4149 -23.43912,-46.4155 -23.44012,-46.41632 -23.43959,-46.41366 -23.43608,-46.40813 -23.43531,-46.40592 -23.4359,-46.40702 -23.43764,-46.40788 -23.44297,-46.40606 -23.44279,-46.40632 -23.44237,-46.40566 -23.44219,-46.39981 -23.44138,-46.39943 -23.44053,-46.39902 -23.44068,-46.39974 -23.44736,-46.39857 -23.44628,-46.39718 -23.44707,-46.39727 -23.4478,-46.39628 -23.44914,-46.39541 -23.45156,-46.39271 -23.4539,-46.39247 -23.45453,-46.39266 -23.45587,-46.39326 -23.45719,-46.39299 -23.45802)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'pimentas';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Ponte Grande', 'ponte-grande', 'sp-guarulhos-ponte-grande', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'ponte-grande' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55145 -23.49273,-46.54553 -23.48888,-46.54573 -23.48974,-46.539 -23.49099,-46.53848 -23.4915,-46.53708 -23.491,-46.53652 -23.49006,-46.53756 -23.4891,-46.53683 -23.48693,-46.536 -23.48712,-46.53517 -23.4884,-46.53392 -23.4887,-46.53261 -23.48795,-46.53226 -23.48367,-46.5315 -23.48378,-46.53128 -23.48528,-46.53043 -23.48582,-46.52551 -23.48133,-46.51906 -23.47823,-46.51773 -23.47715,-46.51652 -23.47513,-46.5153 -23.47489,-46.51417 -23.48033,-46.51836 -23.4822,-46.52016 -23.48413,-46.52176 -23.48433,-46.52278 -23.4849,-46.5261 -23.48909,-46.52854 -23.4912,-46.53374 -23.49332,-46.53576 -23.49596,-46.54104 -23.49993,-46.54207 -23.50194,-46.5459 -23.50585,-46.54722 -23.5065,-46.55246 -23.50744,-46.5542 -23.50845,-46.55547 -23.5101,-46.55924 -23.50691,-46.55951 -23.50601,-46.55937 -23.50442,-46.56208 -23.50002,-46.55145 -23.49273)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'ponte-grande';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Porto da Igreja', 'porto-da-igreja', 'sp-guarulhos-porto-da-igreja', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'porto-da-igreja' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51483 -23.47356,-46.51522 -23.47393,-46.5153 -23.47489,-46.51652 -23.47513,-46.51812 -23.47753,-46.52028 -23.4789,-46.52551 -23.48133,-46.53043 -23.48582,-46.53128 -23.48528,-46.5315 -23.48378,-46.53226 -23.48367,-46.53261 -23.48795,-46.53438 -23.48876,-46.53526 -23.48833,-46.53643 -23.48687,-46.53706 -23.48711,-46.53728 -23.48769,-46.53754 -23.48933,-46.53653 -23.49026,-46.53708 -23.491,-46.53848 -23.4915,-46.539 -23.49099,-46.54573 -23.48974,-46.54553 -23.48888,-46.53219 -23.48007,-46.51927 -23.47216,-46.51602 -23.47072,-46.51483 -23.47356)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'porto-da-igreja';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Presidente Dutra', 'presidente-dutra', 'sp-guarulhos-presidente-dutra', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'presidente-dutra' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43394 -23.43837,-46.43463 -23.43866,-46.43473 -23.43815,-46.43533 -23.43784,-46.43901 -23.43706,-46.43941 -23.43619,-46.4419 -23.43495,-46.44338 -23.43372,-46.44476 -23.43378,-46.44768 -23.43255,-46.44737 -23.43148,-46.44768 -23.4314,-46.44563 -23.43037,-46.44486 -23.4317,-46.44459 -23.43164,-46.43748 -23.42802,-46.44355 -23.41787,-46.44815 -23.42003,-46.44913 -23.41846,-46.44335 -23.41648,-46.44203 -23.4164,-46.4401 -23.41692,-46.43959 -23.41613,-46.43819 -23.4163,-46.43154 -23.41398,-46.42777 -23.41454,-46.42646 -23.41531,-46.42338 -23.41963,-46.42364 -23.42423,-46.42589 -23.42449,-46.42945 -23.42606,-46.42774 -23.43085,-46.42706 -23.43066,-46.42664 -23.43177,-46.42333 -23.4319,-46.42331 -23.43379,-46.42277 -23.43407,-46.42276 -23.43481,-46.42333 -23.43503,-46.42357 -23.43868,-46.42329 -23.43991,-46.42362 -23.44009,-46.42399 -23.43952,-46.42473 -23.43962,-46.42594 -23.43877,-46.42684 -23.43858,-46.43068 -23.43856,-46.43157 -23.43766,-46.43394 -23.43837)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'presidente-dutra';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Sadokim', 'sadokim', 'sp-guarulhos-sadokim', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'sadokim' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.372 -23.41234,-46.37139 -23.41616,-46.3819 -23.41906,-46.38509 -23.41451,-46.38835 -23.40567,-46.38841 -23.40392,-46.3891 -23.40184,-46.38838 -23.39999,-46.38715 -23.4005,-46.38541 -23.39985,-46.38427 -23.39798,-46.38433 -23.39568,-46.38422 -23.3948,-46.3819 -23.39433,-46.38169 -23.39365,-46.37652 -23.39271,-46.37323 -23.39308,-46.37054 -23.39474,-46.37678 -23.39709,-46.37717 -23.39777,-46.37694 -23.3989,-46.37761 -23.40152,-46.37707 -23.40323,-46.37523 -23.40504,-46.37562 -23.40785,-46.372 -23.41234)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'sadokim';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'São João', 'sao-joao', 'sp-guarulhos-sao-joao', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'sao-joao' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43674 -23.39828,-46.43862 -23.39904,-46.43833 -23.39989,-46.43719 -23.40095,-46.43618 -23.40545,-46.44163 -23.40764,-46.44385 -23.41008,-46.4493 -23.4137,-46.44889 -23.41411,-46.452 -23.41471,-46.45182 -23.41532,-46.45385 -23.41837,-46.45246 -23.42069,-46.45596 -23.42341,-46.45716 -23.42339,-46.45913 -23.42114,-46.46127 -23.42001,-46.4638 -23.42068,-46.47 -23.4197,-46.47124 -23.41846,-46.47387 -23.41741,-46.47796 -23.41814,-46.47663 -23.41619,-46.47353 -23.41436,-46.47194 -23.41413,-46.46952 -23.41311,-46.46807 -23.41353,-46.46719 -23.41268,-46.46542 -23.41224,-46.46479 -23.41168,-46.46479 -23.41106,-46.4633 -23.41037,-46.46343 -23.4092,-46.46215 -23.40871,-46.46112 -23.40782,-46.46188 -23.40727,-46.46105 -23.40588,-46.45971 -23.40625,-46.45886 -23.40567,-46.45769 -23.40562,-46.45745 -23.40527,-46.45776 -23.40301,-46.45669 -23.40144,-46.45595 -23.39907,-46.45539 -23.39832,-46.45474 -23.39628,-46.4548 -23.39543,-46.45386 -23.39582,-46.45332 -23.39416,-46.45258 -23.39374,-46.44945 -23.39215,-46.44268 -23.38953,-46.44211 -23.38829,-46.44047 -23.38638,-46.43642 -23.38371,-46.43533 -23.38043,-46.43479 -23.38136,-46.43363 -23.38225,-46.43311 -23.38472,-46.43056 -23.3874,-46.43212 -23.38943,-46.43271 -23.38889,-46.43268 -23.38853,-46.433 -23.38878,-46.43235 -23.38953,-46.4327 -23.39,-46.43182 -23.39138,-46.432 -23.39191,-46.43398 -23.39285,-46.43545 -23.39298,-46.43466 -23.39734,-46.43674 -23.39828)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'sao-joao';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'São Roque', 'sao-roque', 'sp-guarulhos-sao-roque', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'sao-roque' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50486 -23.45937,-46.50479 -23.45783,-46.50173 -23.45725,-46.49795 -23.45584,-46.49736 -23.45693,-46.49614 -23.45772,-46.49547 -23.45886,-46.49694 -23.45988,-46.49812 -23.46143,-46.49773 -23.46151,-46.49746 -23.46246,-46.49615 -23.4639,-46.50568 -23.46734,-46.50919 -23.46848,-46.50934 -23.4677,-46.51068 -23.46783,-46.51223 -23.46495,-46.51049 -23.4654,-46.50748 -23.46446,-46.50834 -23.46316,-46.50662 -23.46268,-46.50648 -23.46321,-46.50529 -23.46239,-46.50497 -23.46199,-46.50571 -23.46159,-46.50534 -23.4608,-46.50448 -23.4609,-46.50486 -23.45937)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'sao-roque';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Taboão', 'taboao', 'sp-guarulhos-taboao', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'taboao' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49069 -23.4228,-46.49224 -23.42413,-46.49321 -23.42596,-46.49488 -23.43782,-46.49565 -23.44055,-46.49571 -23.44279,-46.50776 -23.44021,-46.50772 -23.43885,-46.5053 -23.43515,-46.50857 -23.43438,-46.50896 -23.43208,-46.50888 -23.42796,-46.5094 -23.4282,-46.50996 -23.42793,-46.51112 -23.42836,-46.51249 -23.42753,-46.51212 -23.42713,-46.51263 -23.42687,-46.51224 -23.42594,-46.5095 -23.42494,-46.51104 -23.42404,-46.51233 -23.42237,-46.51304 -23.41975,-46.51357 -23.41972,-46.51305 -23.41867,-46.51295 -23.41709,-46.51376 -23.4169,-46.5165 -23.41511,-46.51746 -23.41419,-46.5173 -23.41393,-46.50783 -23.41021,-46.50817 -23.40918,-46.50744 -23.40737,-46.50589 -23.40649,-46.50498 -23.40646,-46.50453 -23.40704,-46.5025 -23.40624,-46.50223 -23.40662,-46.50134 -23.40671,-46.50125 -23.40798,-46.4989 -23.40851,-46.49433 -23.40851,-46.49329 -23.40937,-46.49255 -23.41107,-46.49125 -23.4118,-46.49068 -23.41492,-46.48818 -23.41685,-46.49069 -23.4228)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'taboao';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'TANQUE GRANDE', 'tanque-grande', 'sp-guarulhos-tanque-grande', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'tanque-grande' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46247 -23.35761,-46.45799 -23.35656,-46.45437 -23.35705,-46.45399 -23.3576,-46.45231 -23.35828,-46.44796 -23.35765,-46.44529 -23.3587,-46.44492 -23.35866,-46.44482 -23.35821,-46.44476 -23.35892,-46.44498 -23.36023,-46.44769 -23.36292,-46.44794 -23.36378,-46.44869 -23.36423,-46.45038 -23.36441,-46.45118 -23.36543,-46.45152 -23.36629,-46.45148 -23.36897,-46.45224 -23.37115,-46.45372 -23.37176,-46.45592 -23.3742,-46.45809 -23.37493,-46.45903 -23.37485,-46.46098 -23.37698,-46.4604 -23.3777,-46.46278 -23.37873,-46.4643 -23.38038,-46.46708 -23.38127,-46.46859 -23.38121,-46.47022 -23.38301,-46.47127 -23.38102,-46.47296 -23.38044,-46.47495 -23.37847,-46.47512 -23.37669,-46.47425 -23.37708,-46.47366 -23.37544,-46.47506 -23.37503,-46.47488 -23.37437,-46.47248 -23.37221,-46.4702 -23.37209,-46.47058 -23.36929,-46.47221 -23.36964,-46.47346 -23.36923,-46.47443 -23.36949,-46.47693 -23.37185,-46.47602 -23.37255,-46.4768 -23.37334,-46.47844 -23.3742,-46.48015 -23.37408,-46.48241 -23.375,-46.48302 -23.3764,-46.48413 -23.37523,-46.48408 -23.37484,-46.48247 -23.3738,-46.48183 -23.37287,-46.48175 -23.37176,-46.48215 -23.36994,-46.48303 -23.36834,-46.48314 -23.36493,-46.47957 -23.36338,-46.47928 -23.36182,-46.47817 -23.36118,-46.4774 -23.36117,-46.47572 -23.36206,-46.47393 -23.36153,-46.47166 -23.35862,-46.46998 -23.3582,-46.46951 -23.35717,-46.46854 -23.35656,-46.46714 -23.3573,-46.46514 -23.35712,-46.46247 -23.35761)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'tanque-grande';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Torres Tibagy', 'torres-tibagy', 'sp-guarulhos-torres-tibagy', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'torres-tibagy' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54125 -23.45695,-46.54092 -23.45786,-46.54224 -23.4585,-46.54251 -23.45828,-46.54541 -23.45871,-46.54564 -23.45909,-46.54822 -23.45948,-46.54793 -23.46078,-46.54974 -23.46195,-46.55092 -23.46198,-46.55186 -23.46043,-46.55304 -23.46036,-46.55599 -23.46106,-46.55718 -23.4606,-46.55705 -23.46012,-46.55758 -23.46008,-46.55723 -23.45956,-46.5576 -23.45916,-46.55763 -23.45834,-46.55811 -23.45829,-46.55769 -23.45764,-46.55915 -23.45572,-46.55703 -23.45481,-46.55582 -23.45381,-46.55477 -23.45299,-46.54987 -23.45108,-46.54864 -23.44914,-46.54765 -23.44896,-46.54792 -23.4498,-46.54767 -23.45032,-46.54327 -23.45389,-46.54286 -23.45487,-46.54264 -23.45466,-46.5419 -23.45528,-46.54125 -23.45695)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'torres-tibagy';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Tranquilidade', 'tranquilidade', 'sp-guarulhos-tranquilidade', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'tranquilidade' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55418 -23.46313,-46.55447 -23.46298,-46.55442 -23.46087,-46.55304 -23.46036,-46.55186 -23.46043,-46.55092 -23.46198,-46.55037 -23.46211,-46.55174 -23.46435,-46.55119 -23.46454,-46.55214 -23.46793,-46.55292 -23.47188,-46.55509 -23.47349,-46.55599 -23.47208,-46.5565 -23.47192,-46.55418 -23.46313)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'tranquilidade';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Várzea do Palácio', 'varzea-do-palacio', 'sp-guarulhos-varzea-do-palacio', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'varzea-do-palacio' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51483 -23.47356,-46.51602 -23.47072,-46.50528 -23.4672,-46.49055 -23.46181,-46.49039 -23.46271,-46.48786 -23.46492,-46.4879 -23.46797,-46.48715 -23.47287,-46.48737 -23.47615,-46.48805 -23.47761,-46.49382 -23.476,-46.5111 -23.47879,-46.51417 -23.48033,-46.5153 -23.47489,-46.51522 -23.47393,-46.51483 -23.47356)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'varzea-do-palacio';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Vila Augusta', 'vila-augusta', 'sp-guarulhos-vila-augusta', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'vila-augusta' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5444 -23.48659,-46.54485 -23.48597,-46.54576 -23.48559,-46.54644 -23.48427,-46.54745 -23.48374,-46.54768 -23.48208,-46.54861 -23.48078,-46.54913 -23.47891,-46.54903 -23.47813,-46.54947 -23.47739,-46.54724 -23.47136,-46.54594 -23.47173,-46.54611 -23.47219,-46.54475 -23.47204,-46.54471 -23.4716,-46.54411 -23.47159,-46.54409 -23.47224,-46.54189 -23.47161,-46.54138 -23.47239,-46.54032 -23.47171,-46.54066 -23.47124,-46.5406 -23.47027,-46.53932 -23.47004,-46.53859 -23.47064,-46.53823 -23.47041,-46.53766 -23.4711,-46.53351 -23.47378,-46.53433 -23.47629,-46.53327 -23.47655,-46.53297 -23.47899,-46.53219 -23.48007,-46.5436 -23.48764,-46.5444 -23.48659)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'vila-augusta';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Vila Barros', 'vila-barros', 'sp-guarulhos-vila-barros', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'vila-barros' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49835 -23.44933,-46.49905 -23.44969,-46.5022 -23.44926,-46.50385 -23.45031,-46.50363 -23.45164,-46.50289 -23.45263,-46.50579 -23.45311,-46.50983 -23.45291,-46.51387 -23.45115,-46.51443 -23.44977,-46.51452 -23.44821,-46.51412 -23.44814,-46.51312 -23.44682,-46.51282 -23.44688,-46.51269 -23.44644,-46.50825 -23.44642,-46.50761 -23.44354,-46.50776 -23.44021,-46.49571 -23.44279,-46.49521 -23.44532,-46.49398 -23.4483,-46.49835 -23.44933)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'vila-barros';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Vila Galvão', 'vila-galvao', 'sp-guarulhos-vila-galvao', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'vila-galvao' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54928 -23.4504,-46.55017 -23.45124,-46.55477 -23.45299,-46.55703 -23.45481,-46.55915 -23.45572,-46.55769 -23.45764,-46.55894 -23.46019,-46.55988 -23.4611,-46.56715 -23.46346,-46.56794 -23.46303,-46.5684 -23.46327,-46.56928 -23.46072,-46.57045 -23.45888,-46.57068 -23.45691,-46.57029 -23.45595,-46.57028 -23.4536,-46.56855 -23.45172,-46.56832 -23.45029,-46.56863 -23.44943,-46.56805 -23.44793,-46.56698 -23.44661,-46.56691 -23.4433,-46.56657 -23.44208,-46.56613 -23.44189,-46.56557 -23.4435,-46.56433 -23.44335,-46.56415 -23.444,-46.56299 -23.44372,-46.56323 -23.44283,-46.55964 -23.44217,-46.55908 -23.44177,-46.5589 -23.44361,-46.55804 -23.44458,-46.55756 -23.44403,-46.55556 -23.4438,-46.55333 -23.44435,-46.55355 -23.44462,-46.55247 -23.44609,-46.54818 -23.44888,-46.54864 -23.44914,-46.54928 -23.4504)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'vila-galvao';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Guarulhos', 'guarulhos', 'Vila Rio', 'vila-rio', 'sp-guarulhos-vila-rio', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'guarulhos' AND slug = 'vila-rio' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'guarulhos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53413 -23.44627,-46.53471 -23.44727,-46.53582 -23.44699,-46.53658 -23.44609,-46.53692 -23.44622,-46.53871 -23.44322,-46.54027 -23.44224,-46.53988 -23.43987,-46.54046 -23.43838,-46.54093 -23.43785,-46.54118 -23.43801,-46.54262 -23.4363,-46.54294 -23.43656,-46.54456 -23.43384,-46.54304 -23.43319,-46.54591 -23.42995,-46.54446 -23.42837,-46.5452 -23.42796,-46.54433 -23.42775,-46.54419 -23.42619,-46.54044 -23.42576,-46.5418 -23.42303,-46.53491 -23.42052,-46.53358 -23.42386,-46.53409 -23.42502,-46.53407 -23.42609,-46.53389 -23.4259,-46.53267 -23.42873,-46.53191 -23.4312,-46.53002 -23.43265,-46.52828 -23.43169,-46.52759 -23.4322,-46.52829 -23.43329,-46.52695 -23.43354,-46.52645 -23.43416,-46.52527 -23.43468,-46.52386 -23.43648,-46.52301 -23.43948,-46.5264 -23.43957,-46.52571 -23.44076,-46.5263 -23.44215,-46.52586 -23.44273,-46.52571 -23.44505,-46.52497 -23.44572,-46.52522 -23.44745,-46.52545 -23.4474,-46.52526 -23.44799,-46.53007 -23.44884,-46.53027 -23.44848,-46.53185 -23.44838,-46.53319 -23.4464,-46.53413 -23.44627)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'guarulhos' AND n.slug = 'vila-rio';

-- Município: Mauá (SP) — 14 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'maua', 'Mauá', '/maps/sp-maua.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP1 (Regiões de Planejamento)', 'rp1-regioes-de-planejamento', 'sp-maua-rp1-regioes-de-planejamento', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'maua' AND slug = 'rp1-regioes-de-planejamento' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45068 -23.67351,-46.45521 -23.67268,-46.4566 -23.67114,-46.45657 -23.67247,-46.45962 -23.66937,-46.46845 -23.66367,-46.46825 -23.6629,-46.46649 -23.66377,-46.46551 -23.66387,-46.46364 -23.66236,-46.46227 -23.66215,-46.46072 -23.66238,-46.45817 -23.66417,-46.45569 -23.66467,-46.45389 -23.66437,-46.45243 -23.66253,-46.45139 -23.66245,-46.45061 -23.66321,-46.44934 -23.66356,-46.45014 -23.6644,-46.4466 -23.66543,-46.44618 -23.66691,-46.44749 -23.66997,-46.44717 -23.67461,-46.44804 -23.6746,-46.4487 -23.67405,-46.45068 -23.67351)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp1-regioes-de-planejamento';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP10 (Regiões de Planejamento)', 'rp10-regioes-de-planejamento', 'sp-maua-rp10-regioes-de-planejamento', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'maua' AND slug = 'rp10-regioes-de-planejamento' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43726 -23.68671,-46.43943 -23.68554,-46.43975 -23.6845,-46.44081 -23.68415,-46.4433 -23.6803,-46.44804 -23.6746,-46.44717 -23.67461,-46.44749 -23.66997,-46.44618 -23.66691,-46.44678 -23.66553,-46.44377 -23.66515,-46.44134 -23.66572,-46.44137 -23.66508,-46.43694 -23.66493,-46.43697 -23.66135,-46.43786 -23.65877,-46.43738 -23.65779,-46.43553 -23.65965,-46.43502 -23.6585,-46.43377 -23.65812,-46.43402 -23.65631,-46.43331 -23.65665,-46.43288 -23.65786,-46.43335 -23.65944,-46.43201 -23.65906,-46.43076 -23.66049,-46.43052 -23.66167,-46.43143 -23.66452,-46.43487 -23.6654,-46.43291 -23.66622,-46.43275 -23.6705,-46.43209 -23.67335,-46.43237 -23.67364,-46.43232 -23.67457,-46.43291 -23.67528,-46.4306 -23.6769,-46.43172 -23.67748,-46.43137 -23.67774,-46.43179 -23.67831,-46.43138 -23.67831,-46.43101 -23.67885,-46.42917 -23.67892,-46.42859 -23.67859,-46.4279 -23.6791,-46.42849 -23.67964,-46.43004 -23.68018,-46.43072 -23.68229,-46.43037 -23.68417,-46.43068 -23.68488,-46.43209 -23.68539,-46.43502 -23.68507,-46.43551 -23.68535,-46.43627 -23.68742,-46.43726 -23.68671)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp10-regioes-de-planejamento';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP11 (Regiões de Planejamento)', 'rp11-regioes-de-planejamento', 'sp-maua-rp11-regioes-de-planejamento', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'maua' AND slug = 'rp11-regioes-de-planejamento' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42316 -23.64571,-46.42291 -23.645,-46.42331 -23.6449,-46.4235 -23.64436,-46.42138 -23.64377,-46.42269 -23.64459,-46.42128 -23.6457,-46.41891 -23.6462,-46.41812 -23.64674,-46.41674 -23.64648,-46.41634 -23.64742,-46.414 -23.64888,-46.41401 -23.64977,-46.41462 -23.65101,-46.41429 -23.65124,-46.41436 -23.65175,-46.41516 -23.65248,-46.41309 -23.65372,-46.41048 -23.65396,-46.4093 -23.6547,-46.40912 -23.65553,-46.41057 -23.65625,-46.41297 -23.65683,-46.41508 -23.6585,-46.41493 -23.65897,-46.41941 -23.66188,-46.42176 -23.66093,-46.42261 -23.66136,-46.42297 -23.66019,-46.42357 -23.66022,-46.42642 -23.66209,-46.42715 -23.66261,-46.42912 -23.66287,-46.42977 -23.66181,-46.4294 -23.66095,-46.42994 -23.66115,-46.42991 -23.66243,-46.43115 -23.66474,-46.43164 -23.66471,-46.43048 -23.66093,-46.43201 -23.65906,-46.43335 -23.65944,-46.43288 -23.65786,-46.43319 -23.65689,-46.4349 -23.65543,-46.43315 -23.65422,-46.43308 -23.65342,-46.4324 -23.6546,-46.4305 -23.65254,-46.4289 -23.6531,-46.42785 -23.65305,-46.42514 -23.65202,-46.4239 -23.64998,-46.42316 -23.64571)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp11-regioes-de-planejamento';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP12 (Regiões de Planejamento)', 'rp12-regioes-de-planejamento', 'sp-maua-rp12-regioes-de-planejamento', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'maua' AND slug = 'rp12-regioes-de-planejamento' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41541 -23.67334,-46.41495 -23.67388,-46.41611 -23.67574,-46.41847 -23.67525,-46.41968 -23.67598,-46.41956 -23.67634,-46.42215 -23.67847,-46.42277 -23.67842,-46.42371 -23.67908,-46.4244 -23.67895,-46.426 -23.67764,-46.42712 -23.67768,-46.4279 -23.6791,-46.42859 -23.67859,-46.42917 -23.67892,-46.43101 -23.67885,-46.43138 -23.67831,-46.43179 -23.67831,-46.43137 -23.67774,-46.43172 -23.67748,-46.4306 -23.6769,-46.43291 -23.67528,-46.43232 -23.67457,-46.43237 -23.67364,-46.43209 -23.67335,-46.43275 -23.6705,-46.43291 -23.66622,-46.43487 -23.6654,-46.43115 -23.66474,-46.43026 -23.66297,-46.42991 -23.66243,-46.42994 -23.66115,-46.4294 -23.66095,-46.42974 -23.66199,-46.42945 -23.6627,-46.42902 -23.66287,-46.42715 -23.66261,-46.42357 -23.66022,-46.4229 -23.6602,-46.42266 -23.66133,-46.42176 -23.66093,-46.4212 -23.66133,-46.41964 -23.66434,-46.42031 -23.6661,-46.42002 -23.66624,-46.41962 -23.66564,-46.41846 -23.66581,-46.41951 -23.66727,-46.41597 -23.66512,-46.4151 -23.66531,-46.41652 -23.66608,-46.4145 -23.66815,-46.41438 -23.6708,-46.4149 -23.67199,-46.41468 -23.67261,-46.41541 -23.67334)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp12-regioes-de-planejamento';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP13 (Regiões de Planejamento)', 'rp13-regioes-de-planejamento', 'sp-maua-rp13-regioes-de-planejamento', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'maua' AND slug = 'rp13-regioes-de-planejamento' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.41591 -23.68284,-46.41741 -23.68155,-46.41936 -23.68145,-46.4205 -23.67988,-46.42215 -23.67847,-46.41956 -23.67634,-46.41968 -23.67598,-46.41847 -23.67525,-46.41611 -23.67574,-46.41495 -23.67388,-46.41541 -23.67334,-46.41472 -23.67274,-46.4149 -23.67199,-46.41438 -23.6708,-46.4145 -23.66815,-46.41652 -23.66608,-46.4151 -23.66531,-46.41597 -23.66512,-46.41951 -23.66727,-46.41846 -23.66581,-46.41962 -23.66564,-46.42002 -23.66624,-46.42031 -23.6661,-46.41959 -23.66458,-46.4212 -23.66133,-46.41941 -23.66188,-46.41493 -23.65897,-46.41508 -23.6585,-46.41297 -23.65683,-46.41057 -23.65625,-46.4096 -23.65796,-46.41022 -23.66028,-46.41128 -23.66147,-46.41152 -23.66234,-46.40996 -23.66213,-46.40938 -23.6614,-46.40721 -23.66183,-46.4046 -23.66077,-46.40409 -23.66122,-46.4038 -23.66242,-46.40222 -23.66313,-46.40119 -23.66102,-46.39729 -23.65863,-46.39607 -23.66027,-46.39541 -23.66188,-46.39545 -23.66272,-46.39495 -23.66317,-46.39454 -23.66436,-46.39281 -23.66632,-46.39295 -23.66857,-46.39192 -23.6692,-46.39285 -23.67031,-46.39355 -23.67203,-46.39411 -23.67208,-46.39641 -23.67093,-46.39828 -23.67352,-46.39926 -23.67364,-46.40141 -23.67473,-46.40317 -23.67613,-46.40446 -23.67552,-46.40491 -23.67563,-46.40682 -23.67921,-46.40997 -23.68026,-46.4118 -23.68171,-46.41217 -23.68461,-46.41532 -23.68367,-46.41591 -23.68284)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp13-regioes-de-planejamento';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP14 (Regiões de Planejamento)', 'rp14-regioes-de-planejamento', 'sp-maua-rp14-regioes-de-planejamento', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'maua' AND slug = 'rp14-regioes-de-planejamento' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.40502 -23.6608,-46.40721 -23.66183,-46.40938 -23.6614,-46.40996 -23.66213,-46.41152 -23.66234,-46.41128 -23.66147,-46.41022 -23.66028,-46.4096 -23.65796,-46.41057 -23.65625,-46.40912 -23.65553,-46.40917 -23.65489,-46.41075 -23.65385,-46.41309 -23.65372,-46.41516 -23.65248,-46.41436 -23.65175,-46.41429 -23.65124,-46.41462 -23.65101,-46.41401 -23.64977,-46.414 -23.64888,-46.41634 -23.64742,-46.41674 -23.64648,-46.41812 -23.64674,-46.41891 -23.6462,-46.42128 -23.6457,-46.42269 -23.64459,-46.42105 -23.64362,-46.42135 -23.6432,-46.42127 -23.64236,-46.42037 -23.64099,-46.41814 -23.6414,-46.41589 -23.64045,-46.41449 -23.63918,-46.4138 -23.63597,-46.41179 -23.63547,-46.4106 -23.63417,-46.40875 -23.63351,-46.40832 -23.63287,-46.40712 -23.63242,-46.40644 -23.62978,-46.40745 -23.62868,-46.40803 -23.62705,-46.40664 -23.62364,-46.40545 -23.62312,-46.40354 -23.62371,-46.40114 -23.62218,-46.40022 -23.62035,-46.39816 -23.61901,-46.39777 -23.61593,-46.39555 -23.6144,-46.39536 -23.61308,-46.39478 -23.61252,-46.38993 -23.6123,-46.38899 -23.61331,-46.38461 -23.61532,-46.38455 -23.61671,-46.38389 -23.61772,-46.38455 -23.61817,-46.38552 -23.61974,-46.38787 -23.62141,-46.38826 -23.62289,-46.38997 -23.62546,-46.39092 -23.62552,-46.39205 -23.6265,-46.39202 -23.62758,-46.39263 -23.62818,-46.39223 -23.62932,-46.39303 -23.63017,-46.39404 -23.63062,-46.39415 -23.63242,-46.3937 -23.63304,-46.39455 -23.63471,-46.39436 -23.63707,-46.39618 -23.63854,-46.39913 -23.64269,-46.39955 -23.64421,-46.40004 -23.64475,-46.39979 -23.6453,-46.40001 -23.64582,-46.39946 -23.64679,-46.39956 -23.64793,-46.39913 -23.64838,-46.39946 -23.64907,-46.39868 -23.64965,-46.39841 -23.65073,-46.39902 -23.65352,-46.39849 -23.65515,-46.39733 -23.6562,-46.39729 -23.65863,-46.40119 -23.66102,-46.40222 -23.66313,-46.40372 -23.6625,-46.40419 -23.66106,-46.40502 -23.6608)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp14-regioes-de-planejamento';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP2 (Regiões de Planejamento)', 'rp2-regioes-de-planejamento', 'sp-maua-rp2-regioes-de-planejamento', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'maua' AND slug = 'rp2-regioes-de-planejamento' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48383 -23.71123,-46.48981 -23.71139,-46.49162 -23.70928,-46.49147 -23.70805,-46.48905 -23.70671,-46.49089 -23.70527,-46.49105 -23.70364,-46.49025 -23.69996,-46.49118 -23.69807,-46.48915 -23.69492,-46.4861 -23.69382,-46.48577 -23.69323,-46.48572 -23.69011,-46.48529 -23.68904,-46.47763 -23.68305,-46.47714 -23.68136,-46.47761 -23.6771,-46.47676 -23.67444,-46.46964 -23.67594,-46.46946 -23.68219,-46.46859 -23.6822,-46.46879 -23.68351,-46.46685 -23.68571,-46.46704 -23.68646,-46.46461 -23.68873,-46.46285 -23.69097,-46.46141 -23.69377,-46.45998 -23.6957,-46.45973 -23.69777,-46.45993 -23.6989,-46.45915 -23.70021,-46.45921 -23.70108,-46.45868 -23.70155,-46.45844 -23.70247,-46.45826 -23.70459,-46.45861 -23.70579,-46.4583 -23.70655,-46.45922 -23.70678,-46.45983 -23.70606,-46.46093 -23.7066,-46.46133 -23.70698,-46.46207 -23.70966,-46.46582 -23.7103,-46.46799 -23.71231,-46.4686 -23.71248,-46.46838 -23.71416,-46.4693 -23.7163,-46.47414 -23.71613,-46.47613 -23.71644,-46.47498 -23.71829,-46.47651 -23.71948,-46.47897 -23.7194,-46.48137 -23.71816,-46.48334 -23.71619,-46.48355 -23.71553,-46.48312 -23.71192,-46.48383 -23.71123)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp2-regioes-de-planejamento';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP3 (Regiões de Planejamento)', 'rp3-regioes-de-planejamento', 'sp-maua-rp3-regioes-de-planejamento', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'maua' AND slug = 'rp3-regioes-de-planejamento' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4701 -23.67547,-46.47011 -23.67588,-46.47676 -23.67444,-46.47761 -23.6771,-46.47714 -23.68136,-46.47763 -23.68305,-46.48294 -23.68704,-46.48365 -23.68605,-46.48333 -23.68502,-46.48136 -23.68277,-46.48028 -23.68072,-46.48102 -23.67367,-46.48163 -23.67181,-46.48257 -23.67074,-46.48424 -23.67016,-46.4852 -23.66933,-46.48581 -23.66682,-46.48685 -23.6652,-46.48918 -23.66421,-46.48999 -23.66172,-46.49257 -23.66095,-46.49259 -23.66025,-46.49331 -23.65996,-46.49724 -23.66106,-46.49726 -23.6604,-46.48647 -23.65734,-46.48405 -23.65709,-46.48033 -23.65799,-46.47133 -23.66193,-46.46845 -23.66367,-46.46893 -23.66521,-46.46997 -23.66622,-46.46931 -23.66836,-46.4701 -23.67547)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp3-regioes-de-planejamento';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP4 (Regiões de Planejamento)', 'rp4-regioes-de-planejamento', 'sp-maua-rp4-regioes-de-planejamento', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'maua' AND slug = 'rp4-regioes-de-planejamento' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45437 -23.67518,-46.45188 -23.68557,-46.44957 -23.69063,-46.44799 -23.6932,-46.44633 -23.69511,-46.44465 -23.69571,-46.44271 -23.69586,-46.4431 -23.69676,-46.44516 -23.69766,-46.44587 -23.699,-46.44745 -23.69943,-46.44884 -23.7005,-46.44955 -23.70128,-46.44947 -23.70212,-46.44984 -23.70275,-46.45179 -23.7039,-46.45597 -23.70485,-46.4583 -23.70655,-46.45861 -23.70579,-46.45826 -23.70459,-46.45844 -23.70247,-46.45868 -23.70155,-46.45921 -23.70108,-46.45914 -23.70036,-46.45993 -23.6989,-46.45979 -23.69676,-46.46028 -23.69498,-46.46141 -23.69377,-46.46346 -23.69004,-46.46704 -23.68646,-46.46685 -23.68571,-46.46879 -23.68351,-46.46859 -23.6822,-46.46946 -23.68219,-46.46959 -23.68173,-46.46964 -23.67594,-46.47011 -23.67588,-46.46931 -23.66836,-46.46998 -23.66631,-46.46893 -23.66521,-46.46845 -23.66367,-46.45962 -23.66937,-46.45437 -23.67518)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp4-regioes-de-planejamento';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP5 (Regiões de Planejamento)', 'rp5-regioes-de-planejamento', 'sp-maua-rp5-regioes-de-planejamento', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'maua' AND slug = 'rp5-regioes-de-planejamento' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49102 -23.65866,-46.49726 -23.6604,-46.49948 -23.65666,-46.49798 -23.65699,-46.49589 -23.6562,-46.49381 -23.65297,-46.49184 -23.65085,-46.48873 -23.64994,-46.48682 -23.6488,-46.48483 -23.64947,-46.48329 -23.6492,-46.48242 -23.6495,-46.48149 -23.64827,-46.48345 -23.646,-46.4842 -23.64371,-46.48635 -23.6401,-46.48405 -23.63219,-46.48287 -23.63038,-46.48083 -23.63033,-46.48054 -23.63143,-46.47632 -23.63829,-46.47552 -23.63856,-46.47534 -23.63801,-46.47366 -23.6364,-46.47367 -23.63726,-46.47234 -23.63882,-46.471 -23.63857,-46.4671 -23.63888,-46.46675 -23.63843,-46.466 -23.63883,-46.4653 -23.63839,-46.46318 -23.63878,-46.45824 -23.64186,-46.45781 -23.64197,-46.4565 -23.64134,-46.45702 -23.64233,-46.45777 -23.64597,-46.46074 -23.64988,-46.46268 -23.6512,-46.46661 -23.65246,-46.46921 -23.65421,-46.47111 -23.65611,-46.47171 -23.65822,-46.47212 -23.65788,-46.47368 -23.6609,-46.48033 -23.65799,-46.48313 -23.65715,-46.48557 -23.65715,-46.49102 -23.65866)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp5-regioes-de-planejamento';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP6 (Regiões de Planejamento)', 'rp6-regioes-de-planejamento', 'sp-maua-rp6-regioes-de-planejamento', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'maua' AND slug = 'rp6-regioes-de-planejamento' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.47677 -23.63751,-46.48054 -23.63143,-46.48083 -23.63033,-46.48287 -23.63038,-46.48286 -23.62801,-46.48364 -23.62575,-46.48463 -23.62476,-46.48485 -23.62348,-46.48545 -23.62298,-46.4847 -23.62296,-46.48437 -23.62381,-46.48217 -23.62374,-46.4803 -23.62481,-46.47726 -23.62599,-46.47678 -23.62897,-46.47543 -23.63088,-46.47566 -23.63118,-46.47537 -23.63384,-46.47366 -23.6364,-46.47534 -23.63801,-46.47552 -23.63856,-46.47632 -23.63829,-46.47677 -23.63751)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp6-regioes-de-planejamento';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP7 (Regiões de Planejamento)', 'rp7-regioes-de-planejamento', 'sp-maua-rp7-regioes-de-planejamento', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'maua' AND slug = 'rp7-regioes-de-planejamento' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45933 -23.66332,-46.46072 -23.66238,-46.46227 -23.66215,-46.46364 -23.66236,-46.46551 -23.66387,-46.46649 -23.66377,-46.46825 -23.6629,-46.46845 -23.66367,-46.47368 -23.6609,-46.47212 -23.65788,-46.47171 -23.65822,-46.47111 -23.65611,-46.46921 -23.65421,-46.46661 -23.65246,-46.46268 -23.6512,-46.46074 -23.64988,-46.45777 -23.64597,-46.45702 -23.64233,-46.4565 -23.64134,-46.4543 -23.64087,-46.4538 -23.64124,-46.45242 -23.64248,-46.45113 -23.64248,-46.44831 -23.64363,-46.44848 -23.64528,-46.44733 -23.64808,-46.44783 -23.6483,-46.44814 -23.64754,-46.45114 -23.64862,-46.45099 -23.64824,-46.45141 -23.6481,-46.45174 -23.6495,-46.45038 -23.65135,-46.44937 -23.65192,-46.44776 -23.65382,-46.44761 -23.65475,-46.44845 -23.65605,-46.44853 -23.65746,-46.44943 -23.65881,-46.44961 -23.66096,-46.45122 -23.66236,-46.45243 -23.66253,-46.45362 -23.66424,-46.45569 -23.66467,-46.45817 -23.66417,-46.45933 -23.66332)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp7-regioes-de-planejamento';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP8 (Regiões de Planejamento)', 'rp8-regioes-de-planejamento', 'sp-maua-rp8-regioes-de-planejamento', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'maua' AND slug = 'rp8-regioes-de-planejamento' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43375 -23.65464,-46.4349 -23.65543,-46.43402 -23.65631,-46.43377 -23.65812,-46.43502 -23.6585,-46.43553 -23.65965,-46.43738 -23.65779,-46.43786 -23.65877,-46.43697 -23.66135,-46.43694 -23.66493,-46.44137 -23.66508,-46.44134 -23.66572,-46.44169 -23.66573,-46.44377 -23.66515,-46.4466 -23.66543,-46.4503 -23.66425,-46.44934 -23.66356,-46.45061 -23.66321,-46.45139 -23.66245,-46.44961 -23.66096,-46.44943 -23.65881,-46.44853 -23.65746,-46.44845 -23.65605,-46.4476 -23.65468,-46.44794 -23.6536,-46.45169 -23.64978,-46.45169 -23.64859,-46.45141 -23.6481,-46.45099 -23.64824,-46.45114 -23.64862,-46.44814 -23.64754,-46.44783 -23.6483,-46.44733 -23.64808,-46.44848 -23.64528,-46.44824 -23.64404,-46.44855 -23.64338,-46.44643 -23.64406,-46.44535 -23.64369,-46.44311 -23.64393,-46.44262 -23.64367,-46.44152 -23.64252,-46.44001 -23.64187,-46.43827 -23.64195,-46.43596 -23.64133,-46.43434 -23.64186,-46.43289 -23.64178,-46.43152 -23.6411,-46.43136 -23.64042,-46.43194 -23.6387,-46.43176 -23.6376,-46.43011 -23.63613,-46.42921 -23.63678,-46.42784 -23.6371,-46.42458 -23.64008,-46.42434 -23.64347,-46.42291 -23.645,-46.42377 -23.64794,-46.42385 -23.64982,-46.42443 -23.65117,-46.42514 -23.65202,-46.42785 -23.65305,-46.4289 -23.6531,-46.4305 -23.65254,-46.4324 -23.6546,-46.43308 -23.65342,-46.43302 -23.65408,-46.43375 -23.65464)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp8-regioes-de-planejamento';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Mauá', 'maua', 'RP9 (Regiões de Planejamento)', 'rp9-regioes-de-planejamento', 'sp-maua-rp9-regioes-de-planejamento', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'maua' AND slug = 'rp9-regioes-de-planejamento' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'maua', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.44588 -23.69531,-46.44707 -23.69446,-46.44799 -23.6932,-46.44974 -23.69031,-46.45175 -23.68595,-46.45328 -23.68061,-46.45384 -23.67647,-46.45483 -23.67441,-46.45657 -23.67247,-46.4566 -23.67114,-46.45491 -23.67279,-46.45332 -23.67281,-46.4485 -23.67415,-46.44398 -23.6795,-46.44081 -23.68415,-46.43975 -23.6845,-46.43943 -23.68554,-46.43627 -23.68742,-46.44216 -23.69237,-46.44311 -23.69389,-46.4427 -23.69568,-46.44465 -23.69571,-46.44588 -23.69531)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'maua' AND n.slug = 'rp9-regioes-de-planejamento';

-- Município: Osasco (SP) — 60 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'osasco', 'Osasco', '/maps/sp-osasco.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Adalgisa', 'adalgisa', 'sp-osasco-adalgisa', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'adalgisa' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76498 -23.56298,-46.76542 -23.56352,-46.76642 -23.5638,-46.76751 -23.56261,-46.76869 -23.56264,-46.77041 -23.56473,-46.77192 -23.56505,-46.77247 -23.56851,-46.77305 -23.56928,-46.77313 -23.57018,-46.77741 -23.57085,-46.77762 -23.56931,-46.77598 -23.56927,-46.77623 -23.56734,-46.7751 -23.56715,-46.77557 -23.56339,-46.77611 -23.56242,-46.77319 -23.56225,-46.77342 -23.56169,-46.77269 -23.56127,-46.77434 -23.55669,-46.77473 -23.55652,-46.77092 -23.55544,-46.76943 -23.55438,-46.77135 -23.55229,-46.7717 -23.55192,-46.76981 -23.55041,-46.77023 -23.55003,-46.77007 -23.54976,-46.76908 -23.55005,-46.76851 -23.54943,-46.76791 -23.55023,-46.7664 -23.55025,-46.76604 -23.55063,-46.76682 -23.55222,-46.76603 -23.55237,-46.76457 -23.55375,-46.76244 -23.55492,-46.7607 -23.55542,-46.76223 -23.55676,-46.7624 -23.55817,-46.76351 -23.55946,-46.7636 -23.56096,-46.76468 -23.5614,-46.76498 -23.56298)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'adalgisa';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Aliança', 'alianca', 'sp-osasco-alianca', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'alianca' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78444 -23.51003,-46.78829 -23.5118,-46.78837 -23.50877,-46.78884 -23.50702,-46.78837 -23.50544,-46.79027 -23.50279,-46.78952 -23.50297,-46.78949 -23.50259,-46.78745 -23.50202,-46.78718 -23.50101,-46.78663 -23.50166,-46.78635 -23.50366,-46.78464 -23.50257,-46.78362 -23.50261,-46.78304 -23.50423,-46.78391 -23.50502,-46.78334 -23.50594,-46.78224 -23.50644,-46.78082 -23.50651,-46.77957 -23.50748,-46.78074 -23.50999,-46.78258 -23.51185,-46.78444 -23.51003)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'alianca';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Ayrosa', 'ayrosa', 'sp-osasco-ayrosa', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'ayrosa' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.75895 -23.51491,-46.75931 -23.51775,-46.75984 -23.51738,-46.76193 -23.5178,-46.76175 -23.51847,-46.76714 -23.51908,-46.76956 -23.51994,-46.76926 -23.52081,-46.77263 -23.52175,-46.77465 -23.52171,-46.77546 -23.52113,-46.77603 -23.5188,-46.77515 -23.51542,-46.77368 -23.51328,-46.77278 -23.5112,-46.76846 -23.51015,-46.76823 -23.50916,-46.76762 -23.50873,-46.76474 -23.50946,-46.7629 -23.50902,-46.76244 -23.50856,-46.76108 -23.50952,-46.76196 -23.50972,-46.76199 -23.5102,-46.76028 -23.51092,-46.75895 -23.51491)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'ayrosa';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Bandeiras', 'bandeiras', 'sp-osasco-bandeiras', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'bandeiras' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81089 -23.55663,-46.80893 -23.5581,-46.80678 -23.55816,-46.80628 -23.55896,-46.80646 -23.55968,-46.80601 -23.5601,-46.80607 -23.56072,-46.80923 -23.56154,-46.8094 -23.56105,-46.81309 -23.56151,-46.8135 -23.56233,-46.81678 -23.56259,-46.81818 -23.56159,-46.82061 -23.55882,-46.82069 -23.55801,-46.82005 -23.55714,-46.81998 -23.55403,-46.82077 -23.55282,-46.82062 -23.55215,-46.82183 -23.54887,-46.8206 -23.54692,-46.81959 -23.54721,-46.81989 -23.54827,-46.81938 -23.54955,-46.81511 -23.55046,-46.81392 -23.55189,-46.81251 -23.55283,-46.8123 -23.55487,-46.8117 -23.55605,-46.81089 -23.55663)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'bandeiras';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Baronesa', 'baronesa', 'sp-osasco-baronesa', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'baronesa' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78698 -23.50114,-46.7884 -23.49881,-46.7923 -23.49596,-46.79302 -23.49493,-46.79222 -23.49224,-46.78927 -23.49113,-46.78856 -23.49072,-46.78778 -23.49195,-46.78502 -23.49392,-46.78204 -23.49523,-46.78405 -23.49901,-46.78363 -23.50254,-46.78464 -23.50257,-46.78635 -23.50366,-46.78698 -23.50114)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'baronesa';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Bela Vista', 'bela-vista', 'sp-osasco-bela-vista', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'bela-vista' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78211 -23.55655,-46.7833 -23.55644,-46.79026 -23.55338,-46.78935 -23.55146,-46.78698 -23.55286,-46.7862 -23.554,-46.78584 -23.5521,-46.78232 -23.54512,-46.78143 -23.54437,-46.77963 -23.54461,-46.77779 -23.54418,-46.77622 -23.54525,-46.77567 -23.54495,-46.77556 -23.54411,-46.77517 -23.54479,-46.7751 -23.54685,-46.77541 -23.54731,-46.77512 -23.54762,-46.77602 -23.54838,-46.77741 -23.55182,-46.78046 -23.55447,-46.78141 -23.55657,-46.78211 -23.55655)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'bela-vista';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Bonança', 'bonanca', 'sp-osasco-bonanca', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'bonanca' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79724 -23.49171,-46.80008 -23.4907,-46.80016 -23.49106,-46.80552 -23.48898,-46.80433 -23.48595,-46.80204 -23.48506,-46.80084 -23.48545,-46.79961 -23.48488,-46.79854 -23.48521,-46.79701 -23.4871,-46.79587 -23.48706,-46.79568 -23.48616,-46.79335 -23.48572,-46.79341 -23.48469,-46.79222 -23.48445,-46.79262 -23.48387,-46.79051 -23.48518,-46.78989 -23.48597,-46.78995 -23.48646,-46.78732 -23.4872,-46.7873 -23.48759,-46.78688 -23.48775,-46.78735 -23.48907,-46.78876 -23.49091,-46.79197 -23.49224,-46.79547 -23.49157,-46.79656 -23.49194,-46.79724 -23.49171)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'bonanca';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Bonfim', 'bonfim', 'sp-osasco-bonfim', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'bonfim' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.77588 -23.52291,-46.77353 -23.52253,-46.77341 -23.5228,-46.77406 -23.52752,-46.77373 -23.52936,-46.77793 -23.52632,-46.77993 -23.52528,-46.78709 -23.5231,-46.78885 -23.52336,-46.79178 -23.52582,-46.79589 -23.52568,-46.79587 -23.52256,-46.79346 -23.52269,-46.78791 -23.52173,-46.77952 -23.52312,-46.77588 -23.52291)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'bonfim';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Bussocaba', 'bussocaba', 'sp-osasco-bussocaba', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'bussocaba' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79064 -23.56849,-46.79148 -23.56888,-46.79337 -23.56795,-46.79351 -23.56676,-46.79524 -23.56449,-46.79754 -23.56347,-46.79797 -23.56297,-46.79586 -23.56272,-46.79583 -23.56224,-46.79544 -23.5622,-46.79531 -23.56156,-46.79441 -23.56072,-46.79333 -23.56048,-46.79246 -23.56466,-46.79215 -23.56502,-46.79136 -23.56483,-46.79109 -23.56543,-46.79059 -23.5655,-46.79041 -23.56466,-46.78754 -23.56314,-46.7832 -23.56193,-46.78342 -23.56577,-46.78384 -23.56568,-46.78385 -23.56538,-46.7842 -23.56557,-46.78595 -23.56681,-46.78605 -23.56729,-46.7897 -23.56969,-46.79064 -23.56849)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'bussocaba';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Castelo Branco', 'castelo-branco', 'sp-osasco-castelo-branco', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'castelo-branco' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80164 -23.51248,-46.80922 -23.5106,-46.80739 -23.50935,-46.8044 -23.50885,-46.80498 -23.506,-46.80295 -23.50487,-46.80184 -23.50475,-46.79987 -23.50568,-46.79902 -23.50712,-46.79849 -23.50736,-46.79693 -23.50537,-46.79683 -23.50495,-46.79307 -23.50428,-46.79307 -23.50302,-46.79277 -23.50289,-46.79156 -23.50352,-46.79243 -23.50378,-46.79159 -23.50486,-46.79092 -23.50506,-46.79074 -23.50462,-46.78838 -23.50539,-46.78878 -23.50735,-46.79147 -23.50998,-46.79119 -23.51048,-46.79141 -23.51249,-46.79328 -23.51208,-46.79458 -23.51237,-46.79424 -23.51427,-46.79243 -23.51501,-46.7928 -23.51582,-46.80164 -23.51248)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'castelo-branco';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Centro', 'centro', 'sp-osasco-centro', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'centro' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.7797 -23.5395,-46.78236 -23.53814,-46.78476 -23.53415,-46.78664 -23.53211,-46.78654 -23.53162,-46.78827 -23.5328,-46.78995 -23.53162,-46.79202 -23.52629,-46.7953 -23.52675,-46.79904 -23.52635,-46.79898 -23.52579,-46.8008 -23.52551,-46.80067 -23.52518,-46.79221 -23.52594,-46.79097 -23.52541,-46.78921 -23.52357,-46.7902 -23.52527,-46.78947 -23.52523,-46.78902 -23.52558,-46.78757 -23.52957,-46.78176 -23.52876,-46.77993 -23.52528,-46.77509 -23.52828,-46.77373 -23.52936,-46.77361 -23.52995,-46.77304 -23.53308,-46.77274 -23.53839,-46.77184 -23.53907,-46.77228 -23.53921,-46.77196 -23.53955,-46.77266 -23.53966,-46.77258 -23.54228,-46.77204 -23.54474,-46.77277 -23.5468,-46.77512 -23.54762,-46.77541 -23.54731,-46.7751 -23.54685,-46.77517 -23.54479,-46.77586 -23.54323,-46.77651 -23.54256,-46.77829 -23.5417,-46.7797 -23.5395)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'centro';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Cidade das Flores', 'cidade-das-flores', 'sp-osasco-cidade-das-flores', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'cidade-das-flores' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8049 -23.53794,-46.80466 -23.54006,-46.80501 -23.54138,-46.80543 -23.5416,-46.80532 -23.54225,-46.8073 -23.54215,-46.80836 -23.54318,-46.80943 -23.54197,-46.80965 -23.54154,-46.81025 -23.5416,-46.80996 -23.5407,-46.81024 -23.53918,-46.81009 -23.53303,-46.80554 -23.53216,-46.8049 -23.53794)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'cidade-das-flores';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Cidade de Deus', 'cidade-de-deus', 'sp-osasco-cidade-de-deus', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'cidade-de-deus' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76777 -23.54536,-46.76737 -23.54592,-46.76543 -23.54666,-46.76569 -23.547,-46.76546 -23.54734,-46.7664 -23.54768,-46.76669 -23.54741,-46.76764 -23.549,-46.76908 -23.55005,-46.76993 -23.54973,-46.773 -23.55051,-46.77391 -23.54992,-46.77564 -23.55055,-46.77512 -23.54762,-46.77277 -23.5468,-46.77204 -23.54474,-46.77102 -23.54502,-46.77018 -23.54578,-46.77064 -23.54419,-46.76943 -23.54536,-46.76777 -23.54536)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'cidade-de-deus';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Cipava', 'cipava', 'sp-osasco-cipava', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'cipava' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78487 -23.55007,-46.78592 -23.55231,-46.7862 -23.554,-46.78698 -23.55286,-46.78935 -23.55146,-46.79026 -23.55338,-46.79248 -23.55288,-46.79033 -23.5476,-46.78929 -23.54459,-46.78826 -23.54278,-46.78489 -23.54423,-46.78558 -23.54312,-46.78553 -23.54251,-46.78372 -23.54385,-46.78143 -23.54437,-46.78261 -23.54541,-46.78487 -23.55007)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'cipava';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'City Bussocaba', 'city-bussocaba', 'sp-osasco-city-bussocaba', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'city-bussocaba' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.7842 -23.56557,-46.78385 -23.56538,-46.78384 -23.56568,-46.78342 -23.56577,-46.78327 -23.56531,-46.78334 -23.5627,-46.78238 -23.56306,-46.78285 -23.5642,-46.78237 -23.5644,-46.78372 -23.56885,-46.78329 -23.56952,-46.78163 -23.56877,-46.78094 -23.57009,-46.78037 -23.57047,-46.78009 -23.57184,-46.78134 -23.57347,-46.78183 -23.57475,-46.78514 -23.57417,-46.78603 -23.57453,-46.78668 -23.57527,-46.78903 -23.57472,-46.78996 -23.57414,-46.79082 -23.57438,-46.79048 -23.57026,-46.78605 -23.56729,-46.78595 -23.56681,-46.7842 -23.56557)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'city-bussocaba';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Helena Maria', 'helena-maria', 'sp-osasco-helena-maria', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'helena-maria' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79626 -23.50036,-46.79977 -23.4991,-46.80184 -23.49758,-46.80264 -23.49671,-46.80253 -23.49645,-46.80416 -23.49628,-46.80585 -23.4933,-46.80633 -23.49365,-46.8069 -23.49303,-46.80409 -23.49359,-46.80082 -23.49368,-46.79839 -23.49495,-46.79513 -23.49405,-46.79293 -23.49495,-46.7923 -23.49596,-46.78832 -23.49889,-46.78712 -23.50158,-46.78745 -23.50202,-46.78949 -23.50259,-46.78952 -23.50297,-46.79444 -23.50084,-46.79533 -23.5012,-46.79626 -23.50036)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'helena-maria';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Iapi', 'iapi', 'sp-osasco-iapi', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'iapi' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78653 -23.51831,-46.7928 -23.51582,-46.79243 -23.51501,-46.79424 -23.51427,-46.79455 -23.51339,-46.79451 -23.51233,-46.79328 -23.51208,-46.79141 -23.51249,-46.79119 -23.51048,-46.79147 -23.50998,-46.78878 -23.50735,-46.78837 -23.50877,-46.78829 -23.51156,-46.7879 -23.51176,-46.78444 -23.51003,-46.78258 -23.51185,-46.78439 -23.51445,-46.78553 -23.51857,-46.78653 -23.51831)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'iapi';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Industrial Altino', 'industrial-altino', 'sp-osasco-industrial-altino', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'industrial-altino' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.75643 -23.52498,-46.75699 -23.52639,-46.76018 -23.52936,-46.76031 -23.53034,-46.76174 -23.52839,-46.77013 -23.52148,-46.7675 -23.5215,-46.76528 -23.52212,-46.75643 -23.52498)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'industrial-altino';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Industrial Anhanguera', 'industrial-anhanguera', 'sp-osasco-industrial-anhanguera', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'industrial-anhanguera' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76829 -23.49596,-46.76926 -23.49362,-46.77366 -23.4934,-46.77629 -23.4938,-46.78325 -23.49389,-46.78306 -23.49336,-46.78076 -23.4929,-46.78083 -23.4918,-46.78493 -23.49227,-46.78558 -23.49257,-46.78492 -23.49332,-46.78569 -23.49344,-46.78778 -23.49195,-46.78845 -23.49081,-46.78647 -23.49065,-46.78585 -23.49172,-46.78479 -23.49125,-46.78186 -23.49169,-46.78064 -23.4913,-46.78494 -23.49095,-46.78538 -23.4906,-46.78665 -23.48768,-46.78688 -23.48775,-46.78615 -23.48575,-46.78706 -23.48449,-46.78624 -23.48442,-46.78588 -23.48385,-46.78661 -23.48114,-46.78507 -23.48034,-46.78385 -23.48063,-46.7832 -23.48003,-46.78316 -23.47915,-46.7841 -23.47763,-46.78392 -23.47728,-46.78272 -23.47655,-46.78255 -23.47581,-46.77938 -23.47596,-46.77949 -23.47487,-46.78013 -23.47413,-46.78008 -23.47238,-46.77952 -23.47069,-46.7789 -23.47034,-46.779 -23.46913,-46.77791 -23.46639,-46.77803 -23.46498,-46.77696 -23.46506,-46.77643 -23.4647,-46.77397 -23.46186,-46.7735 -23.46048,-46.77225 -23.45892,-46.77023 -23.45838,-46.76984 -23.45798,-46.76924 -23.45864,-46.77098 -23.45952,-46.77206 -23.46115,-46.77198 -23.462,-46.77267 -23.46294,-46.77482 -23.46444,-46.7758 -23.46858,-46.77499 -23.4706,-46.77508 -23.47183,-46.7738 -23.47244,-46.77314 -23.4734,-46.77172 -23.47363,-46.77003 -23.47574,-46.76981 -23.47733,-46.77046 -23.47993,-46.77003 -23.48114,-46.77011 -23.48357,-46.76768 -23.48713,-46.76633 -23.49129,-46.76385 -23.4926,-46.76388 -23.49296,-46.76493 -23.49294,-46.76529 -23.49352,-46.76614 -23.49353,-46.76535 -23.49442,-46.76528 -23.49503,-46.76743 -23.49646,-46.76823 -23.49801,-46.76869 -23.49805,-46.7689 -23.49728,-46.76829 -23.49596)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'industrial-anhanguera';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Industrial Autonomistas', 'industrial-autonomistas', 'sp-osasco-industrial-autonomistas', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'industrial-autonomistas' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76143 -23.53767,-46.76159 -23.53909,-46.76098 -23.53923,-46.76102 -23.54077,-46.7617 -23.54092,-46.7618 -23.54136,-46.76204 -23.54545,-46.7688 -23.54042,-46.77222 -23.53944,-46.77224 -23.53912,-46.77184 -23.53907,-46.77274 -23.53839,-46.77292 -23.5351,-46.77373 -23.52936,-46.77086 -23.53124,-46.76554 -23.53313,-46.76365 -23.53266,-46.76071 -23.52978,-46.76031 -23.53034,-46.75994 -23.53267,-46.76061 -23.53576,-46.76047 -23.5365,-46.76143 -23.53767)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'industrial-autonomistas';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Industrial Centro', 'industrial-centro', 'sp-osasco-industrial-centro', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'industrial-centro' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.77993 -23.52528,-46.78176 -23.52876,-46.78757 -23.52957,-46.78902 -23.52558,-46.78964 -23.52521,-46.7902 -23.52527,-46.78921 -23.52357,-46.78764 -23.52305,-46.77993 -23.52528)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'industrial-centro';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Industrial Mazzei', 'industrial-mazzei', 'sp-osasco-industrial-mazzei', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'industrial-mazzei' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.77281 -23.49702,-46.77166 -23.49864,-46.77167 -23.49957,-46.77303 -23.49955,-46.77413 -23.5004,-46.77475 -23.49984,-46.77545 -23.5005,-46.77582 -23.49943,-46.77652 -23.49925,-46.77778 -23.50032,-46.77673 -23.50158,-46.77723 -23.50236,-46.77739 -23.5027,-46.7766 -23.50322,-46.77665 -23.50363,-46.7801 -23.50328,-46.78304 -23.50423,-46.78361 -23.50265,-46.78405 -23.49901,-46.78131 -23.49384,-46.77483 -23.49362,-46.77281 -23.49702)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'industrial-mazzei';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Industrial Remédios', 'industrial-remedios', 'sp-osasco-industrial-remedios', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'industrial-remedios' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.75954 -23.52331,-46.76748 -23.52088,-46.76926 -23.52081,-46.76956 -23.51994,-46.76693 -23.51903,-46.76175 -23.51847,-46.76193 -23.5178,-46.75974 -23.51736,-46.75825 -23.51829,-46.75734 -23.51946,-46.75688 -23.5195,-46.75702 -23.52361,-46.75643 -23.52381,-46.7564 -23.5235,-46.75379 -23.52369,-46.75354 -23.52149,-46.75227 -23.52142,-46.75224 -23.52032,-46.75083 -23.52077,-46.74742 -23.5204,-46.74921 -23.52376,-46.7514 -23.52504,-46.75444 -23.52496,-46.75954 -23.52331)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'industrial-remedios';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Jaguaribe', 'jaguaribe', 'sp-osasco-jaguaribe', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'jaguaribe' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78215 -23.55826,-46.7832 -23.56193,-46.78754 -23.56314,-46.79041 -23.56466,-46.79082 -23.56557,-46.79136 -23.56483,-46.79227 -23.56499,-46.79249 -23.56367,-46.79395 -23.55727,-46.79355 -23.55521,-46.79248 -23.55288,-46.78968 -23.55357,-46.78313 -23.55649,-46.78141 -23.55657,-46.78107 -23.55582,-46.78036 -23.55594,-46.78078 -23.55715,-46.77866 -23.55817,-46.77928 -23.55917,-46.78006 -23.55934,-46.78148 -23.55841,-46.78126 -23.55797,-46.78196 -23.55774,-46.78215 -23.55826)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'jaguaribe';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Jardim Conceição', 'jardim-conceicao', 'sp-osasco-jardim-conceicao', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'jardim-conceicao' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79717 -23.58285,-46.79798 -23.5837,-46.79874 -23.58301,-46.80079 -23.58333,-46.8019 -23.58247,-46.80264 -23.58357,-46.8052 -23.5841,-46.80706 -23.57368,-46.80767 -23.57376,-46.80848 -23.57296,-46.80831 -23.57138,-46.80931 -23.5705,-46.80779 -23.57003,-46.80763 -23.5704,-46.8072 -23.57101,-46.80496 -23.57069,-46.80333 -23.57099,-46.79849 -23.57486,-46.79627 -23.57569,-46.79482 -23.57563,-46.79168 -23.57736,-46.79156 -23.57821,-46.79268 -23.58032,-46.79458 -23.58123,-46.79489 -23.58238,-46.79717 -23.58285)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'jardim-conceicao';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Jardim D''Abril', 'jardim-d-abril', 'sp-osasco-jardim-d-abril', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'jardim-d-abril' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.77928 -23.55917,-46.77866 -23.55817,-46.77587 -23.55944,-46.77456 -23.55903,-46.77425 -23.56126,-46.77386 -23.56194,-46.77319 -23.56225,-46.77611 -23.56242,-46.77557 -23.56339,-46.7751 -23.56715,-46.77623 -23.56734,-46.77598 -23.56927,-46.77762 -23.56931,-46.77741 -23.57085,-46.77857 -23.57103,-46.7796 -23.57077,-46.78008 -23.57218,-46.78033 -23.5706,-46.78163 -23.56877,-46.78329 -23.56952,-46.78372 -23.56885,-46.78237 -23.5644,-46.78285 -23.5642,-46.78238 -23.56306,-46.78334 -23.5627,-46.78283 -23.56006,-46.78196 -23.55774,-46.78126 -23.55797,-46.78148 -23.55841,-46.78006 -23.55934,-46.77928 -23.55917)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'jardim-d-abril';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Jardim das Flores', 'jardim-das-flores', 'sp-osasco-jardim-das-flores', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'jardim-das-flores' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.7948 -23.54101,-46.79657 -23.5403,-46.79993 -23.54013,-46.80033 -23.53601,-46.79986 -23.53595,-46.79949 -23.53392,-46.79906 -23.53405,-46.79825 -23.53333,-46.79154 -23.53261,-46.78982 -23.53248,-46.78896 -23.53314,-46.78827 -23.5328,-46.78758 -23.53431,-46.78825 -23.53896,-46.78872 -23.5387,-46.79119 -23.53963,-46.78951 -23.53992,-46.78952 -23.54107,-46.79027 -23.54127,-46.79019 -23.54221,-46.78963 -23.54232,-46.79041 -23.54283,-46.78942 -23.54292,-46.78886 -23.54247,-46.78826 -23.54278,-46.78885 -23.54385,-46.79173 -23.54336,-46.79355 -23.54438,-46.79342 -23.54344,-46.79504 -23.54337,-46.79465 -23.54238,-46.7948 -23.54101)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'jardim-das-flores';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Jardim Elvira', 'jardim-elvira', 'sp-osasco-jardim-elvira', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'jardim-elvira' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78946 -23.50394,-46.78862 -23.50509,-46.79074 -23.50462,-46.79092 -23.50506,-46.79159 -23.50486,-46.79243 -23.50378,-46.79156 -23.50352,-46.79277 -23.50289,-46.79307 -23.50302,-46.79307 -23.50428,-46.79683 -23.50495,-46.79673 -23.50538,-46.79773 -23.50655,-46.79813 -23.50657,-46.79812 -23.50615,-46.79931 -23.50664,-46.79987 -23.50568,-46.80179 -23.50499,-46.80148 -23.50428,-46.80171 -23.50263,-46.8003 -23.502,-46.80061 -23.50119,-46.80172 -23.5007,-46.80093 -23.49994,-46.80026 -23.50022,-46.79999 -23.49966,-46.80049 -23.49933,-46.80008 -23.49888,-46.79626 -23.50036,-46.79533 -23.5012,-46.79444 -23.50084,-46.7921 -23.50175,-46.79027 -23.50279,-46.78946 -23.50394)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'jardim-elvira';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Jardim Novo Osasco', 'jardim-novo-osasco', 'sp-osasco-jardim-novo-osasco', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'jardim-novo-osasco' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79482 -23.57563,-46.79627 -23.57569,-46.79849 -23.57486,-46.80333 -23.57099,-46.80058 -23.56869,-46.7974 -23.56735,-46.797 -23.56584,-46.79622 -23.56539,-46.7954 -23.56437,-46.7936 -23.56661,-46.79337 -23.56795,-46.79148 -23.56888,-46.79064 -23.56849,-46.7897 -23.56969,-46.79062 -23.57054,-46.79082 -23.57438,-46.78996 -23.57414,-46.78903 -23.57472,-46.78668 -23.57527,-46.78731 -23.57673,-46.78801 -23.57735,-46.78905 -23.57759,-46.79009 -23.57736,-46.7913 -23.57775,-46.79156 -23.57821,-46.79168 -23.57736,-46.79482 -23.57563)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'jardim-novo-osasco';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Jardim Roberto', 'jardim-roberto', 'sp-osasco-jardim-roberto', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'jardim-roberto' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8047 -23.55268,-46.80896 -23.54871,-46.80937 -23.54714,-46.8106 -23.54586,-46.81118 -23.54456,-46.81122 -23.54369,-46.80965 -23.54154,-46.80836 -23.54318,-46.8073 -23.54215,-46.80532 -23.54225,-46.80529 -23.54279,-46.80303 -23.5427,-46.80051 -23.54427,-46.80051 -23.54538,-46.799 -23.54652,-46.80008 -23.54959,-46.79975 -23.55107,-46.80201 -23.5556,-46.80252 -23.55455,-46.8047 -23.55268)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'jardim-roberto';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Km 18', 'km-18', 'sp-osasco-km-18', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'km-18' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79939 -23.53391,-46.79956 -23.5326,-46.79901 -23.53254,-46.79872 -23.53146,-46.80554 -23.53216,-46.80654 -23.52278,-46.80484 -23.52317,-46.80067 -23.52518,-46.8008 -23.52551,-46.79898 -23.52579,-46.79904 -23.52635,-46.79558 -23.52675,-46.79267 -23.52653,-46.79202 -23.52629,-46.79188 -23.52651,-46.78995 -23.53162,-46.78827 -23.5328,-46.78896 -23.53314,-46.78982 -23.53248,-46.79154 -23.53261,-46.79825 -23.53333,-46.79906 -23.53405,-46.79939 -23.53391)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'km-18';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Metalúrgicos', 'metalurgicos', 'sp-osasco-metalurgicos', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'metalurgicos' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81669 -23.56782,-46.81816 -23.56554,-46.8178 -23.5623,-46.81818 -23.56159,-46.81678 -23.56259,-46.81424 -23.56242,-46.8137 -23.56288,-46.81175 -23.56291,-46.80938 -23.56382,-46.80935 -23.56449,-46.80976 -23.56499,-46.80938 -23.5657,-46.80939 -23.56691,-46.80867 -23.56688,-46.80921 -23.56956,-46.8079 -23.56953,-46.80779 -23.57003,-46.80826 -23.5697,-46.80938 -23.56971,-46.81081 -23.56877,-46.81192 -23.5685,-46.81457 -23.56932,-46.81607 -23.56854,-46.81669 -23.56782)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'metalurgicos';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Munhoz Júnior', 'munhoz-junior', 'sp-osasco-munhoz-junior', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'munhoz-junior' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80721 -23.49338,-46.8069 -23.49303,-46.80633 -23.49365,-46.80585 -23.4933,-46.80425 -23.49621,-46.80253 -23.49645,-46.80264 -23.49671,-46.80184 -23.49758,-46.80008 -23.49888,-46.80049 -23.49933,-46.79999 -23.49966,-46.80026 -23.50022,-46.80093 -23.49994,-46.80172 -23.5007,-46.80061 -23.50119,-46.8003 -23.502,-46.80171 -23.50263,-46.80163 -23.50464,-46.80295 -23.50487,-46.80498 -23.506,-46.80438 -23.50872,-46.80464 -23.50896,-46.80707 -23.50925,-46.80845 -23.50995,-46.80821 -23.50676,-46.81029 -23.50417,-46.81106 -23.50229,-46.81199 -23.50179,-46.81236 -23.50063,-46.81194 -23.49821,-46.81122 -23.49711,-46.80948 -23.49571,-46.80904 -23.4946,-46.80721 -23.49338)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'munhoz-junior';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Mutinga', 'mutinga', 'sp-osasco-mutinga', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'mutinga' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76709 -23.5061,-46.76522 -23.50668,-46.76441 -23.50793,-46.76268 -23.50855,-46.76277 -23.5089,-46.76488 -23.50946,-46.76762 -23.50873,-46.76823 -23.50916,-46.76854 -23.51018,-46.77212 -23.51111,-46.77297 -23.51097,-46.77466 -23.50949,-46.77557 -23.5072,-46.77589 -23.50438,-46.77665 -23.50363,-46.7766 -23.50322,-46.77739 -23.5027,-46.77707 -23.50222,-46.77574 -23.50179,-46.77349 -23.50202,-46.77219 -23.50299,-46.77008 -23.50348,-46.76953 -23.50467,-46.76821 -23.50572,-46.76709 -23.5061)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'mutinga';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Padroeira', 'padroeira', 'sp-osasco-padroeira', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'padroeira' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8092 -23.5579,-46.8117 -23.55605,-46.8123 -23.55487,-46.81251 -23.55283,-46.81392 -23.55189,-46.81483 -23.55064,-46.81903 -23.54975,-46.81954 -23.54938,-46.81989 -23.54827,-46.81977 -23.54771,-46.81829 -23.54829,-46.81493 -23.54845,-46.81378 -23.5489,-46.81091 -23.55001,-46.81058 -23.55061,-46.80896 -23.54871,-46.80252 -23.55455,-46.80214 -23.55558,-46.80057 -23.55742,-46.80176 -23.55836,-46.8032 -23.55848,-46.80491 -23.55923,-46.80631 -23.55815,-46.80738 -23.55833,-46.8092 -23.5579)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'padroeira';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Paiva Ramos', 'paiva-ramos', 'sp-osasco-paiva-ramos', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'paiva-ramos' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78992 -23.48235,-46.79256 -23.4837,-46.79363 -23.4824,-46.79497 -23.48154,-46.79571 -23.48148,-46.79587 -23.48179,-46.79628 -23.48128,-46.79771 -23.4823,-46.79884 -23.48201,-46.80026 -23.48258,-46.8012 -23.48222,-46.80173 -23.48097,-46.80129 -23.47859,-46.80046 -23.47777,-46.79881 -23.47702,-46.79975 -23.47413,-46.79971 -23.47197,-46.7988 -23.47045,-46.79707 -23.4698,-46.79645 -23.46711,-46.79672 -23.46519,-46.79613 -23.46308,-46.79489 -23.46284,-46.79201 -23.46148,-46.79119 -23.46239,-46.78922 -23.46336,-46.78686 -23.46577,-46.7878 -23.46674,-46.78854 -23.46846,-46.78931 -23.46896,-46.78948 -23.4696,-46.78916 -23.47031,-46.78807 -23.47107,-46.7872 -23.47286,-46.78798 -23.47571,-46.78755 -23.4767,-46.78671 -23.47747,-46.78724 -23.47799,-46.78985 -23.47859,-46.79067 -23.47921,-46.7918 -23.47899,-46.79177 -23.47995,-46.79106 -23.48111,-46.78997 -23.48192,-46.78992 -23.48235)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'paiva-ramos';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Parque Continental', 'parque-continental', 'sp-osasco-parque-continental', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'parque-continental' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76041 -23.53675,-46.75979 -23.53769,-46.75964 -23.53871,-46.76052 -23.54281,-46.76071 -23.54557,-46.75891 -23.54885,-46.76108 -23.54784,-46.76258 -23.54532,-46.76201 -23.54535,-46.7617 -23.54092,-46.76102 -23.54077,-46.76098 -23.53923,-46.76159 -23.53909,-46.76143 -23.53767,-46.76047 -23.5365,-46.76041 -23.53675)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'parque-continental';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Pestana', 'pestana', 'sp-osasco-pestana', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'pestana' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80188 -23.54354,-46.80311 -23.54268,-46.80529 -23.54279,-46.80543 -23.5416,-46.80499 -23.54133,-46.80464 -23.53985,-46.80554 -23.53216,-46.79872 -23.53146,-46.79901 -23.53254,-46.79956 -23.5326,-46.79987 -23.53557,-46.79986 -23.53595,-46.80033 -23.53601,-46.79993 -23.54013,-46.79713 -23.54022,-46.79507 -23.54083,-46.79699 -23.54211,-46.79692 -23.54335,-46.79767 -23.54552,-46.799 -23.54652,-46.80051 -23.54538,-46.80051 -23.54427,-46.80188 -23.54354)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'pestana';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Piratininga', 'piratininga', 'sp-osasco-piratininga', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'piratininga' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80066 -23.51956,-46.80298 -23.51658,-46.80564 -23.51431,-46.80788 -23.51369,-46.81323 -23.51379,-46.8103 -23.51247,-46.80922 -23.5106,-46.80288 -23.51207,-46.7856 -23.51868,-46.78594 -23.52023,-46.7868 -23.52117,-46.79499 -23.52208,-46.79836 -23.52129,-46.80066 -23.51956)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'piratininga';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Platina', 'platina', 'sp-osasco-platina', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'platina' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76286 -23.50203,-46.76565 -23.50118,-46.76445 -23.50103,-46.76444 -23.50038,-46.76524 -23.49995,-46.7658 -23.49811,-46.76664 -23.49781,-46.76619 -23.49883,-46.76806 -23.49951,-46.76935 -23.49927,-46.76981 -23.49957,-46.76955 -23.49803,-46.7689 -23.49728,-46.76869 -23.49805,-46.76823 -23.49801,-46.76743 -23.49646,-46.76528 -23.49503,-46.76535 -23.49442,-46.76614 -23.49353,-46.76529 -23.49352,-46.76493 -23.49294,-46.76388 -23.49296,-46.76385 -23.4926,-46.76322 -23.49255,-46.76158 -23.49335,-46.76049 -23.49332,-46.75928 -23.49335,-46.75856 -23.49437,-46.75614 -23.49492,-46.7555 -23.49645,-46.75624 -23.49668,-46.75723 -23.49775,-46.75745 -23.49976,-46.7598 -23.49995,-46.76028 -23.50096,-46.76146 -23.50162,-46.76181 -23.5024,-46.76286 -23.50203)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'platina';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Portal D''Oeste', 'portal-d-oeste', 'sp-osasco-portal-d-oeste', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'portal-d-oeste' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80145 -23.49359,-46.80409 -23.49359,-46.80692 -23.49304,-46.80597 -23.49069,-46.80542 -23.49015,-46.80552 -23.48898,-46.80016 -23.49106,-46.80008 -23.4907,-46.79657 -23.49204,-46.79538 -23.49247,-46.79448 -23.49223,-46.79229 -23.4925,-46.79302 -23.49493,-46.79513 -23.49405,-46.79839 -23.49495,-46.80145 -23.49359)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'portal-d-oeste';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Presidente Altino', 'presidente-altino', 'sp-osasco-presidente-altino', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'presidente-altino' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76647 -23.53288,-46.77086 -23.53124,-46.77373 -23.52936,-46.77406 -23.52752,-46.77331 -23.52362,-46.7735 -23.5226,-46.77013 -23.52148,-46.76174 -23.52839,-46.76071 -23.52978,-46.76378 -23.53274,-46.7654 -23.53312,-46.76647 -23.53288)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'presidente-altino';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Quintaúna', 'quintauna', 'sp-osasco-quintauna', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'quintauna' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.81303 -23.53385,-46.81745 -23.53381,-46.81733 -23.53037,-46.81656 -23.52861,-46.81669 -23.52458,-46.8175 -23.52333,-46.81219 -23.52367,-46.80992 -23.52315,-46.8101 -23.53448,-46.81088 -23.53376,-46.81303 -23.53385)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'quintauna';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Raposo Tavares', 'raposo-tavares', 'sp-osasco-raposo-tavares', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'raposo-tavares' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80668 -23.58458,-46.80738 -23.58582,-46.80562 -23.5873,-46.80508 -23.58878,-46.80652 -23.59156,-46.80664 -23.59368,-46.80747 -23.5943,-46.80752 -23.59573,-46.809 -23.59865,-46.80891 -23.5999,-46.80759 -23.60205,-46.80917 -23.60278,-46.80803 -23.60382,-46.80752 -23.60488,-46.8081 -23.60628,-46.80744 -23.60836,-46.80777 -23.60907,-46.81037 -23.60494,-46.81175 -23.60488,-46.81303 -23.60467,-46.81596 -23.60314,-46.81795 -23.60023,-46.81805 -23.59964,-46.81765 -23.59893,-46.81461 -23.59548,-46.81326 -23.59324,-46.81352 -23.59105,-46.81328 -23.58879,-46.81648 -23.58821,-46.81671 -23.58778,-46.81629 -23.5866,-46.81219 -23.58637,-46.81115 -23.58602,-46.81007 -23.58485,-46.8076 -23.58489,-46.80668 -23.58458)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'raposo-tavares';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Remédios', 'remedios', 'sp-osasco-remedios', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'remedios' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.75688 -23.5195,-46.75762 -23.51936,-46.75825 -23.51829,-46.75931 -23.51775,-46.7589 -23.51523,-46.75986 -23.51243,-46.75797 -23.5131,-46.75799 -23.51382,-46.75746 -23.51395,-46.75773 -23.51438,-46.75782 -23.51564,-46.7575 -23.51606,-46.75466 -23.51655,-46.75297 -23.51725,-46.75317 -23.5196,-46.75224 -23.52032,-46.75227 -23.52142,-46.75354 -23.52149,-46.75379 -23.52369,-46.75702 -23.52361,-46.75688 -23.5195)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'remedios';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Rochdale', 'rochdale', 'sp-osasco-rochdale', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'rochdale' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78158 -23.52211,-46.7868 -23.52117,-46.78589 -23.52012,-46.78439 -23.51445,-46.78285 -23.51214,-46.78074 -23.50999,-46.77957 -23.50748,-46.77961 -23.50718,-46.7809 -23.50648,-46.78325 -23.50604,-46.78389 -23.50495,-46.78188 -23.50369,-46.7801 -23.50328,-46.77687 -23.50357,-46.77619 -23.50393,-46.7758 -23.50468,-46.77555 -23.5073,-46.77466 -23.50949,-46.77268 -23.51119,-46.773 -23.51127,-46.77333 -23.51264,-46.77515 -23.51542,-46.77603 -23.5188,-46.77546 -23.52113,-46.77402 -23.52186,-46.77858 -23.52266,-46.77853 -23.5224,-46.78158 -23.52211)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'rochdale';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Santa Fé', 'santa-fe', 'sp-osasco-santa-fe', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'santa-fe' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78255 -23.47581,-46.78272 -23.47655,-46.7841 -23.47757,-46.7835 -23.47875,-46.78445 -23.478,-46.78625 -23.4777,-46.78761 -23.4766,-46.78798 -23.47563,-46.7872 -23.47286,-46.78807 -23.47107,-46.78916 -23.47031,-46.78948 -23.4696,-46.78719 -23.46605,-46.78686 -23.46577,-46.78502 -23.46619,-46.78333 -23.46584,-46.78257 -23.4649,-46.78241 -23.46414,-46.7816 -23.46382,-46.78083 -23.46395,-46.78027 -23.46513,-46.778 -23.46501,-46.77787 -23.4662,-46.779 -23.46913,-46.7789 -23.47034,-46.77952 -23.47069,-46.78012 -23.47258,-46.78015 -23.47408,-46.77949 -23.47487,-46.77938 -23.47596,-46.78255 -23.47581)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'santa-fe';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Santa Maria', 'santa-maria', 'sp-osasco-santa-maria', true, 48)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'santa-maria' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80666 -23.57665,-46.8052 -23.5841,-46.80641 -23.58397,-46.80668 -23.58458,-46.80733 -23.58486,-46.81007 -23.58485,-46.81164 -23.58624,-46.81535 -23.58666,-46.81629 -23.5866,-46.81631 -23.58511,-46.81686 -23.58441,-46.81656 -23.58315,-46.81801 -23.58081,-46.8173 -23.58004,-46.81723 -23.57854,-46.81559 -23.57652,-46.81578 -23.57614,-46.8151 -23.57449,-46.81549 -23.574,-46.81537 -23.57316,-46.81463 -23.5724,-46.8146 -23.57165,-46.815 -23.57099,-46.81441 -23.56981,-46.81457 -23.56932,-46.81192 -23.5685,-46.81081 -23.56877,-46.80938 -23.56971,-46.80826 -23.5697,-46.80779 -23.57003,-46.80931 -23.5705,-46.80831 -23.57138,-46.80848 -23.57296,-46.80767 -23.57376,-46.80706 -23.57368,-46.80666 -23.57665)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'santa-maria';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Santo Antônio', 'santo-antonio', 'sp-osasco-santo-antonio', true, 49)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'santo-antonio' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.7952 -23.55228,-46.79339 -23.55241,-46.79248 -23.55288,-46.79355 -23.55521,-46.79395 -23.55727,-46.79314 -23.56053,-46.79382 -23.56044,-46.79453 -23.56093,-46.79531 -23.56156,-46.79544 -23.5622,-46.79583 -23.56224,-46.79586 -23.56272,-46.79797 -23.56297,-46.79895 -23.56161,-46.79897 -23.56071,-46.79995 -23.55818,-46.80201 -23.5556,-46.79973 -23.55089,-46.79752 -23.55212,-46.7952 -23.55228)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'santo-antonio';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'São Pedro', 'sao-pedro', 'sp-osasco-sao-pedro', true, 50)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'sao-pedro' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.8123 -23.54951,-46.81455 -23.54851,-46.81837 -23.54828,-46.81977 -23.54771,-46.81959 -23.54721,-46.8206 -23.54692,-46.82129 -23.5453,-46.82075 -23.54382,-46.8186 -23.54236,-46.81774 -23.54178,-46.81733 -23.53997,-46.81745 -23.53381,-46.81095 -23.53375,-46.8101 -23.53448,-46.81023 -23.53989,-46.80996 -23.5407,-46.81025 -23.5416,-46.80989 -23.5417,-46.8103 -23.54275,-46.81122 -23.54369,-46.81118 -23.54456,-46.8106 -23.54586,-46.80937 -23.54714,-46.80896 -23.54871,-46.81058 -23.55061,-46.81091 -23.55001,-46.8123 -23.54951)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'sao-pedro';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Setor Militar', 'setor-militar', 'sp-osasco-setor-militar', true, 51)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'setor-militar' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79587 -23.52256,-46.79589 -23.52568,-46.80067 -23.52518,-46.80484 -23.52317,-46.80654 -23.52278,-46.81219 -23.52367,-46.8175 -23.52333,-46.81723 -23.52172,-46.81755 -23.51967,-46.81709 -23.51816,-46.81633 -23.5168,-46.81407 -23.51442,-46.80736 -23.51436,-46.80528 -23.51547,-46.8004 -23.52079,-46.79883 -23.52183,-46.79587 -23.52256)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'setor-militar';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Três Montanhas', 'tres-montanhas', 'sp-osasco-tres-montanhas', true, 52)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'tres-montanhas' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78805 -23.47811,-46.78724 -23.47799,-46.7867 -23.47742,-46.78565 -23.47794,-46.78435 -23.47804,-46.78316 -23.47915,-46.7832 -23.48003,-46.7837 -23.48056,-46.78507 -23.48034,-46.78661 -23.48114,-46.78588 -23.48385,-46.78624 -23.48442,-46.78706 -23.48449,-46.78615 -23.48575,-46.78688 -23.48775,-46.78771 -23.48704,-46.78716 -23.48596,-46.78777 -23.48556,-46.78885 -23.4859,-46.7907 -23.48411,-46.79068 -23.48366,-46.79017 -23.48351,-46.78987 -23.48296,-46.78981 -23.48219,-46.79106 -23.48111,-46.79184 -23.47973,-46.79178 -23.47898,-46.79084 -23.47925,-46.78985 -23.47859,-46.78805 -23.47811)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'tres-montanhas';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Umuarama', 'umuarama', 'sp-osasco-umuarama', true, 53)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'umuarama' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.77322 -23.55599,-46.77473 -23.55652,-46.77422 -23.55862,-46.77567 -23.55948,-46.78078 -23.55715,-46.78036 -23.55594,-46.78107 -23.55582,-46.78059 -23.5547,-46.77741 -23.55182,-46.77597 -23.5483,-46.77512 -23.54762,-46.77564 -23.55055,-46.77391 -23.54992,-46.773 -23.55051,-46.77007 -23.54976,-46.77023 -23.55003,-46.7698 -23.55036,-46.7717 -23.55192,-46.76943 -23.55438,-46.77092 -23.55544,-46.77322 -23.55599)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'umuarama';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Veloso', 'veloso', 'sp-osasco-veloso', true, 54)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'veloso' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.804 -23.55896,-46.8032 -23.55848,-46.80176 -23.55836,-46.80057 -23.55742,-46.79946 -23.55927,-46.79893 -23.56165,-46.79754 -23.56347,-46.79555 -23.56429,-46.79575 -23.56501,-46.797 -23.56584,-46.7974 -23.56735,-46.80058 -23.56869,-46.80342 -23.57101,-46.80496 -23.57069,-46.80747 -23.5709,-46.80784 -23.56956,-46.80921 -23.56956,-46.80888 -23.56688,-46.80939 -23.56691,-46.80939 -23.56533,-46.80976 -23.56499,-46.80935 -23.56449,-46.80938 -23.56382,-46.81175 -23.56291,-46.8137 -23.56288,-46.81416 -23.56246,-46.81343 -23.56229,-46.81309 -23.56151,-46.8094 -23.56105,-46.80923 -23.56154,-46.80607 -23.56072,-46.80601 -23.5601,-46.80646 -23.55968,-46.80628 -23.55896,-46.80674 -23.55815,-46.80611 -23.55824,-46.80491 -23.55923,-46.804 -23.55896)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'veloso';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Vila Campesina', 'vila-campesina', 'sp-osasco-vila-campesina', true, 55)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'vila-campesina' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76777 -23.54536,-46.76943 -23.54536,-46.77064 -23.54419,-46.77018 -23.54578,-46.77102 -23.54502,-46.77204 -23.54474,-46.77262 -23.54187,-46.77246 -23.53964,-46.7688 -23.54042,-46.7631 -23.54447,-46.76267 -23.54519,-46.7638 -23.54497,-46.76543 -23.54666,-46.76737 -23.54592,-46.76777 -23.54536)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'vila-campesina';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Vila Menck', 'vila-menck', 'sp-osasco-vila-menck', true, 56)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'vila-menck' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.77008 -23.50348,-46.77219 -23.50299,-46.77367 -23.50197,-46.77574 -23.50179,-46.77681 -23.50204,-46.77683 -23.50139,-46.77778 -23.50032,-46.77647 -23.49923,-46.77569 -23.49959,-46.77545 -23.5005,-46.77475 -23.49984,-46.77413 -23.5004,-46.77303 -23.49955,-46.77165 -23.49954,-46.77166 -23.49864,-46.77483 -23.49362,-46.77366 -23.4934,-46.76926 -23.49362,-46.76828 -23.49619,-46.76955 -23.49803,-46.76981 -23.49957,-46.76935 -23.49927,-46.76825 -23.49952,-46.76619 -23.49883,-46.76664 -23.49781,-46.7658 -23.49811,-46.76524 -23.49995,-46.76444 -23.50038,-46.76445 -23.50103,-46.7656 -23.50124,-46.76181 -23.5024,-46.76401 -23.50615,-46.76244 -23.50856,-46.76436 -23.50796,-46.76528 -23.50664,-46.76841 -23.5056,-46.76988 -23.5043,-46.77008 -23.50348)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'vila-menck';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Vila Militar', 'vila-militar', 'sp-osasco-vila-militar', true, 57)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'vila-militar' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.80654 -23.52278,-46.80554 -23.53216,-46.81009 -23.53303,-46.80992 -23.52315,-46.80654 -23.52278)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'vila-militar';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Vila Osasco', 'vila-osasco', 'sp-osasco-vila-osasco', true, 58)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'vila-osasco' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.78561 -23.54266,-46.78489 -23.54423,-46.78886 -23.54247,-46.78942 -23.54292,-46.79041 -23.54283,-46.78963 -23.54232,-46.79019 -23.54221,-46.79027 -23.54127,-46.78952 -23.54107,-46.78951 -23.53992,-46.79134 -23.53957,-46.78872 -23.5387,-46.78825 -23.53896,-46.78758 -23.53431,-46.78827 -23.5328,-46.78654 -23.53162,-46.78664 -23.53211,-46.78476 -23.53415,-46.78249 -23.53779,-46.78236 -23.53814,-46.7797 -23.5395,-46.77829 -23.5417,-46.77601 -23.54302,-46.77556 -23.54411,-46.77567 -23.54495,-46.77643 -23.54522,-46.77773 -23.54419,-46.77984 -23.54462,-46.78295 -23.54413,-46.78561 -23.54266)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'vila-osasco';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Vila Yara', 'vila-yara', 'sp-osasco-vila-yara', true, 59)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'vila-yara' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.76404 -23.55405,-46.76603 -23.55237,-46.76682 -23.55222,-46.76609 -23.55056,-46.7664 -23.55025,-46.76782 -23.55028,-46.76851 -23.54943,-46.76764 -23.549,-46.76669 -23.54741,-46.7664 -23.54768,-46.76546 -23.54734,-46.76569 -23.547,-46.764 -23.54511,-46.76347 -23.54491,-46.76267 -23.54519,-46.76108 -23.54784,-46.75879 -23.54897,-46.75999 -23.54985,-46.75933 -23.55266,-46.76041 -23.55519,-46.7607 -23.55542,-46.7618 -23.55513,-46.76404 -23.55405)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'vila-yara';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Osasco', 'osasco', 'Vila Yolanda', 'vila-yolanda', 'sp-osasco-vila-yolanda', true, 60)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'osasco' AND slug = 'vila-yolanda' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'osasco', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.79339 -23.55241,-46.79833 -23.55184,-46.7997 -23.55096,-46.80009 -23.54973,-46.799 -23.54652,-46.79767 -23.54552,-46.79692 -23.54335,-46.79712 -23.54262,-46.79687 -23.54197,-46.79507 -23.54083,-46.79464 -23.54222,-46.79504 -23.54337,-46.79368 -23.54338,-46.79325 -23.54368,-46.79355 -23.54438,-46.79173 -23.54336,-46.78885 -23.54385,-46.79243 -23.5528,-46.7928 -23.55291,-46.79339 -23.55241)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'osasco' AND n.slug = 'vila-yolanda';

-- Município: Ribeirão Preto (SP) — 55 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'ribeirao-preto', 'Ribeirão Preto', '/maps/sp-ribeirao-preto.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Setor Central - C', 'setor-central-c', 'sp-ribeirao-preto-setor-central-c', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'setor-central-c' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.80874 -21.18696,-47.81649 -21.18136,-47.81667 -21.18081,-47.81727 -21.18171,-47.81679 -21.1829,-47.81761 -21.18317,-47.81768 -21.18419,-47.81859 -21.18405,-47.8191 -21.18502,-47.82048 -21.18448,-47.81983 -21.18354,-47.81983 -21.1811,-47.81925 -21.1799,-47.81746 -21.17875,-47.81498 -21.17615,-47.81108 -21.16922,-47.8043 -21.1744,-47.8015 -21.17759,-47.80049 -21.18024,-47.80714 -21.1881,-47.80874 -21.18696)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'setor-central-c';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 1 (L-1)', 'subsetor-leste-1-l-1', 'sp-ribeirao-preto-subsetor-leste-1-l-1', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-leste-1-l-1' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.80111 -21.19236,-47.80714 -21.1881,-47.80081 -21.18062,-47.80049 -21.18024,-47.79922 -21.18524,-47.7978 -21.18869,-47.79763 -21.19038,-47.79821 -21.19426,-47.80111 -21.19236)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-1-l-1';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 10 (L-10)', 'subsetor-leste-10-l-10', 'sp-ribeirao-preto-subsetor-leste-10-l-10', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-leste-10-l-10' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.72365 -21.16303,-47.7133 -21.18053,-47.72963 -21.17996,-47.73084 -21.18154,-47.73573 -21.1828,-47.73696 -21.18418,-47.7384 -21.18514,-47.74521 -21.18749,-47.7485 -21.18986,-47.75117 -21.19057,-47.75115 -21.19088,-47.75287 -21.19156,-47.75445 -21.19218,-47.75364 -21.19336,-47.75764 -21.19338,-47.75719 -21.18493,-47.7577 -21.18454,-47.75733 -21.18016,-47.75753 -21.17804,-47.75684 -21.17807,-47.75616 -21.16449,-47.75295 -21.16453,-47.75046 -21.16372,-47.74841 -21.16236,-47.74366 -21.15799,-47.74149 -21.15694,-47.73893 -21.15644,-47.7355 -21.15679,-47.72786 -21.15938,-47.72556 -21.16081,-47.72365 -21.16303)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-10-l-10';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 11 (L-11)', 'subsetor-leste-11-l-11', 'sp-ribeirao-preto-subsetor-leste-11-l-11', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-leste-11-l-11' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.73014 -21.20682,-47.75623 -21.20613,-47.75655 -21.20533,-47.75822 -21.20447,-47.75764 -21.19338,-47.75364 -21.19336,-47.75445 -21.19218,-47.75115 -21.19088,-47.75117 -21.19057,-47.7485 -21.18986,-47.74521 -21.18749,-47.7384 -21.18514,-47.73696 -21.18418,-47.73573 -21.1828,-47.73084 -21.18154,-47.72963 -21.17996,-47.71357 -21.18072,-47.7133 -21.18053,-47.72005 -21.16915,-47.71541 -21.16677,-47.709 -21.16127,-47.70115 -21.1571,-47.69754 -21.15375,-47.69114 -21.14696,-47.68152 -21.14798,-47.6792 -21.14115,-47.67791 -21.14163,-47.67755 -21.14299,-47.67935 -21.14823,-47.67666 -21.14847,-47.65926 -21.15525,-47.65933 -21.15611,-47.66052 -21.15648,-47.66121 -21.15713,-47.66226 -21.15734,-47.66241 -21.1579,-47.66334 -21.15812,-47.66357 -21.15882,-47.66504 -21.16045,-47.66442 -21.16069,-47.6652 -21.16147,-47.66425 -21.16284,-47.66439 -21.16355,-47.66384 -21.16387,-47.66349 -21.16518,-47.66382 -21.1661,-47.66348 -21.16817,-47.66411 -21.16895,-47.66433 -21.1704,-47.66388 -21.17095,-47.6641 -21.17176,-47.66495 -21.17249,-47.66482 -21.1744,-47.66579 -21.17509,-47.66608 -21.17598,-47.66593 -21.17731,-47.66546 -21.17736,-47.66515 -21.17809,-47.66543 -21.17913,-47.66494 -21.17963,-47.66546 -21.18,-47.66426 -21.18067,-47.66456 -21.1813,-47.66443 -21.18327,-47.66327 -21.18375,-47.66341 -21.18432,-47.66303 -21.18478,-47.66162 -21.18488,-47.66125 -21.18598,-47.6599 -21.18575,-47.65876 -21.1862,-47.65857 -21.1866,-47.65909 -21.187,-47.65861 -21.18737,-47.65859 -21.18853,-47.65971 -21.18923,-47.65934 -21.19041,-47.6599 -21.19125,-47.65989 -21.19208,-47.65953 -21.1925,-47.65989 -21.19303,-47.65926 -21.19353,-47.65961 -21.19482,-47.65913 -21.1958,-47.66014 -21.19618,-47.66084 -21.19717,-47.66533 -21.19997,-47.66686 -21.20551,-47.66687 -21.20758,-47.67369 -21.20817,-47.67845 -21.20816,-47.73014 -21.20682)),((-47.64969 -21.14143,-47.65164 -21.14359,-47.65425 -21.14219,-47.65297 -21.13988,-47.65333 -21.13955,-47.6526 -21.13844,-47.64969 -21.14143)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-11-l-11';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 12 (L-12)', 'subsetor-leste-12-l-12', 'sp-ribeirao-preto-subsetor-leste-12-l-12', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-leste-12-l-12' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.75883 -21.21661,-47.75842 -21.20818,-47.75684 -21.20752,-47.75623 -21.20613,-47.67845 -21.20816,-47.67369 -21.20817,-47.66687 -21.20758,-47.66741 -21.20852,-47.66803 -21.21164,-47.67033 -21.21307,-47.74511 -21.21191,-47.74497 -21.26743,-47.74933 -21.26952,-47.75087 -21.2698,-47.75296 -21.26945,-47.75591 -21.27076,-47.75604 -21.26748,-47.75434 -21.26033,-47.75423 -21.25776,-47.75939 -21.23389,-47.7595 -21.22953,-47.75883 -21.21661)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-12-l-12';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 13 (L-13)', 'subsetor-leste-13-l-13', 'sp-ribeirao-preto-subsetor-leste-13-l-13', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-leste-13-l-13' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.76977 -21.21075,-47.76708 -21.20934,-47.76086 -21.20713,-47.76028 -21.20708,-47.75979 -21.20782,-47.75842 -21.20818,-47.75918 -21.22326,-47.75989 -21.22323,-47.76524 -21.22376,-47.76558 -21.22331,-47.76628 -21.22332,-47.76781 -21.22396,-47.76961 -21.22146,-47.77305 -21.21503,-47.77168 -21.21264,-47.76977 -21.21075)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-13-l-13';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 2 (L-2)', 'subsetor-leste-2-l-2', 'sp-ribeirao-preto-subsetor-leste-2-l-2', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-leste-2-l-2' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.79157 -21.16981,-47.78928 -21.16725,-47.78444 -21.17304,-47.78126 -21.17546,-47.77974 -21.17779,-47.78039 -21.17759,-47.78273 -21.17902,-47.78328 -21.18442,-47.78382 -21.18516,-47.78369 -21.18623,-47.78448 -21.1864,-47.78434 -21.18737,-47.78516 -21.1878,-47.78596 -21.18724,-47.78818 -21.18847,-47.79178 -21.18885,-47.79781 -21.19198,-47.7978 -21.18869,-47.79922 -21.18524,-47.80049 -21.18024,-47.79698 -21.17598,-47.79506 -21.17488,-47.79509 -21.17387,-47.79157 -21.16981)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-2-l-2';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 3 (L-3)', 'subsetor-leste-3-l-3', 'sp-ribeirao-preto-subsetor-leste-3-l-3', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-leste-3-l-3' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.78086 -21.1905,-47.77703 -21.19322,-47.7766 -21.19396,-47.77754 -21.19489,-47.77917 -21.19781,-47.78071 -21.20084,-47.78106 -21.20233,-47.78182 -21.20266,-47.78158 -21.20357,-47.78596 -21.20622,-47.7903 -21.2073,-47.79137 -21.20641,-47.79613 -21.19999,-47.798 -21.19689,-47.79831 -21.19506,-47.79781 -21.19198,-47.79178 -21.18885,-47.78818 -21.18847,-47.78596 -21.18724,-47.78086 -21.1905)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-3-l-3';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 4 (L-4)', 'subsetor-leste-4-l-4', 'sp-ribeirao-preto-subsetor-leste-4-l-4', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-leste-4-l-4' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.78416 -21.1565,-47.78105 -21.15256,-47.78111 -21.15203,-47.78025 -21.15156,-47.76359 -21.16302,-47.76093 -21.16394,-47.75616 -21.16449,-47.75645 -21.17058,-47.77095 -21.17309,-47.77116 -21.17267,-47.77976 -21.17775,-47.78018 -21.17704,-47.78134 -21.17538,-47.78298 -21.17443,-47.78444 -21.17304,-47.78911 -21.16774,-47.78914 -21.16624,-47.78999 -21.16446,-47.78984 -21.16374,-47.78416 -21.1565)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-4-l-4';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 5 (L-5)', 'subsetor-leste-5-l-5', 'sp-ribeirao-preto-subsetor-leste-5-l-5', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-leste-5-l-5' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.77536 -21.18315,-47.7737 -21.18454,-47.77209 -21.18498,-47.77391 -21.18872,-47.77424 -21.19007,-47.77469 -21.18999,-47.77703 -21.19231,-47.77641 -21.19296,-47.77682 -21.19346,-47.78491 -21.18781,-47.78422 -21.18708,-47.78448 -21.1864,-47.78369 -21.18623,-47.78364 -21.18504,-47.78328 -21.18442,-47.78273 -21.17902,-47.78039 -21.17759,-47.77974 -21.17779,-47.77783 -21.18059,-47.77536 -21.18315)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-5-l-5';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 6 (L-6)', 'subsetor-leste-6-l-6', 'sp-ribeirao-preto-subsetor-leste-6-l-6', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-leste-6-l-6' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.77476 -21.21201,-47.77595 -21.21133,-47.78851 -21.20904,-47.79045 -21.20742,-47.78954 -21.20695,-47.78596 -21.20622,-47.78167 -21.20368,-47.78182 -21.20266,-47.78106 -21.20233,-47.78071 -21.20084,-47.77917 -21.19781,-47.77754 -21.19489,-47.7766 -21.19396,-47.77563 -21.19387,-47.76722 -21.19989,-47.76709 -21.20071,-47.76631 -21.20063,-47.75981 -21.20508,-47.75855 -21.20446,-47.75735 -21.20475,-47.75628 -21.20577,-47.75656 -21.20719,-47.75733 -21.20788,-47.75849 -21.20819,-47.75979 -21.20782,-47.76028 -21.20708,-47.76086 -21.20713,-47.76822 -21.20982,-47.77093 -21.21177,-47.77308 -21.2151,-47.77476 -21.21201)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-6-l-6';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 7 (L-7)', 'subsetor-leste-7-l-7', 'sp-ribeirao-preto-subsetor-leste-7-l-7', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-leste-7-l-7' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.762 -21.17154,-47.75645 -21.17058,-47.75684 -21.17807,-47.75753 -21.17804,-47.75733 -21.18016,-47.7577 -21.18454,-47.75858 -21.18416,-47.76099 -21.1841,-47.76098 -21.18625,-47.76666 -21.18509,-47.77117 -21.18528,-47.7737 -21.18454,-47.77783 -21.18059,-47.77976 -21.17775,-47.77116 -21.17267,-47.77095 -21.17309,-47.762 -21.17154)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-7-l-7';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 8 (L-8)', 'subsetor-leste-8-l-8', 'sp-ribeirao-preto-subsetor-leste-8-l-8', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-leste-8-l-8' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.77191 -21.19653,-47.77563 -21.19387,-47.77649 -21.19407,-47.77682 -21.19346,-47.77641 -21.19296,-47.77708 -21.19249,-47.77469 -21.18999,-47.77424 -21.19007,-47.77391 -21.18872,-47.77209 -21.18498,-47.76967 -21.18537,-47.76644 -21.18503,-47.76104 -21.18624,-47.76099 -21.1841,-47.75834 -21.18421,-47.75719 -21.18493,-47.75822 -21.20447,-47.75981 -21.20508,-47.76626 -21.20057,-47.767 -21.20077,-47.76733 -21.20039,-47.76722 -21.19989,-47.77191 -21.19653)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-8-l-8';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Leste - 9 (L-9)', 'subsetor-leste-9-l-9', 'sp-ribeirao-preto-subsetor-leste-9-l-9', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-leste-9-l-9' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.75679 -21.13551,-47.75725 -21.13388,-47.75707 -21.13351,-47.75766 -21.13316,-47.75761 -21.13193,-47.76027 -21.12865,-47.76095 -21.12672,-47.7605 -21.12611,-47.76069 -21.1243,-47.75991 -21.12248,-47.75992 -21.12094,-47.75946 -21.12009,-47.75966 -21.1196,-47.7592 -21.11915,-47.75927 -21.1175,-47.75831 -21.11571,-47.75726 -21.11485,-47.75521 -21.11129,-47.75406 -21.1102,-47.75193 -21.11219,-47.74706 -21.11367,-47.73755 -21.11555,-47.73213 -21.11518,-47.73014 -21.11543,-47.72551 -21.11839,-47.72256 -21.11868,-47.72035 -21.11936,-47.71462 -21.123,-47.70784 -21.1254,-47.70446 -21.12755,-47.70111 -21.13021,-47.70164 -21.13116,-47.70405 -21.13208,-47.71447 -21.13075,-47.71735 -21.13105,-47.71971 -21.13179,-47.72194 -21.13304,-47.72346 -21.13471,-47.72454 -21.13677,-47.72462 -21.1416,-47.72371 -21.14641,-47.72233 -21.15027,-47.72246 -21.15457,-47.72598 -21.16047,-47.72852 -21.15912,-47.7355 -21.15679,-47.73723 -21.15645,-47.73974 -21.15651,-47.74149 -21.15694,-47.74366 -21.15799,-47.74841 -21.16236,-47.75046 -21.16372,-47.75295 -21.16453,-47.75616 -21.16449,-47.75665 -21.15625,-47.75593 -21.15599,-47.75553 -21.15529,-47.75536 -21.15268,-47.75457 -21.15011,-47.75488 -21.14998,-47.75461 -21.14858,-47.75492 -21.14786,-47.75481 -21.14658,-47.7544 -21.14636,-47.75404 -21.14525,-47.75454 -21.14456,-47.75454 -21.14337,-47.75412 -21.1428,-47.75473 -21.14065,-47.75478 -21.13843,-47.75679 -21.13551)),((-47.70955 -21.16176,-47.71065 -21.1626,-47.71247 -21.15722,-47.70979 -21.15574,-47.7091 -21.15536,-47.70827 -21.15655,-47.70977 -21.15756,-47.70886 -21.15929,-47.71051 -21.16021,-47.70955 -21.16176)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-leste-9-l-9';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 1 (N-1)', 'subsetor-norte-1-n-1', 'sp-ribeirao-preto-subsetor-norte-1-n-1', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-norte-1-n-1' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.80231 -21.17645,-47.8043 -21.1744,-47.80878 -21.17076,-47.81546 -21.16622,-47.81544 -21.1652,-47.81312 -21.16329,-47.81262 -21.16227,-47.81482 -21.16118,-47.81091 -21.15795,-47.80786 -21.14873,-47.80331 -21.14485,-47.80298 -21.14393,-47.80321 -21.14215,-47.79981 -21.14601,-47.79528 -21.14906,-47.79224 -21.15173,-47.79058 -21.15498,-47.79081 -21.15838,-47.79143 -21.16027,-47.79166 -21.16257,-47.79098 -21.1633,-47.78928 -21.16725,-47.79509 -21.17387,-47.79506 -21.17488,-47.79698 -21.17598,-47.80049 -21.18024,-47.80132 -21.17793,-47.80231 -21.17645)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-1-n-1';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 10 (N-10)', 'subsetor-norte-10-n-10', 'sp-ribeirao-preto-subsetor-norte-10-n-10', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-norte-10-n-10' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.79567 -21.11963,-47.79884 -21.11768,-47.80696 -21.10486,-47.801 -21.10134,-47.79849 -21.09901,-47.79448 -21.09283,-47.78349 -21.10816,-47.78967 -21.12774,-47.7897 -21.12651,-47.79041 -21.12498,-47.79567 -21.11963)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-10-n-10';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 11 (N-11)', 'subsetor-norte-11-n-11', 'sp-ribeirao-preto-subsetor-norte-11-n-11', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-norte-11-n-11' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.79032 -21.1298,-47.78349 -21.10816,-47.77565 -21.11909,-47.77637 -21.11963,-47.78101 -21.12896,-47.78651 -21.13998,-47.78705 -21.14017,-47.79305 -21.13868,-47.79032 -21.1298)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-11-n-11';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 12 (N-12)', 'subsetor-norte-12-n-12', 'sp-ribeirao-preto-subsetor-norte-12-n-12', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-norte-12-n-12' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.77503 -21.12645,-47.76892 -21.14608,-47.78322 -21.14147,-47.78629 -21.14048,-47.78651 -21.13998,-47.77689 -21.12064,-47.77503 -21.12645)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-12-n-12';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 13 (N-13)', 'subsetor-norte-13-n-13', 'sp-ribeirao-preto-subsetor-norte-13-n-13', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-norte-13-n-13' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.77014 -21.14184,-47.77689 -21.12064,-47.77608 -21.11938,-47.77565 -21.11909,-47.76436 -21.13505,-47.76038 -21.14273,-47.758 -21.14963,-47.76892 -21.14608,-47.77014 -21.14184)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-13-n-13';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 14 (N-14)', 'subsetor-norte-14-n-14', 'sp-ribeirao-preto-subsetor-norte-14-n-14', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-norte-14-n-14' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.76648 -21.1611,-47.77229 -21.15708,-47.7714 -21.15564,-47.77127 -21.15397,-47.77168 -21.15378,-47.7716 -21.15328,-47.77215 -21.15316,-47.77161 -21.15261,-47.77185 -21.15146,-47.77268 -21.15084,-47.7716 -21.14913,-47.77119 -21.14906,-47.77097 -21.14821,-47.77002 -21.14564,-47.758 -21.14963,-47.75652 -21.15722,-47.75616 -21.16449,-47.76207 -21.16367,-47.76648 -21.1611)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-14-n-14';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 15 (N-15)', 'subsetor-norte-15-n-15', 'sp-ribeirao-preto-subsetor-norte-15-n-15', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-norte-15-n-15' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85019 -21.12858,-47.85227 -21.12689,-47.85343 -21.12536,-47.85308 -21.12192,-47.85388 -21.11773,-47.85606 -21.11421,-47.85769 -21.11262,-47.86258 -21.10912,-47.86973 -21.10082,-47.8707 -21.0976,-47.87566 -21.09493,-47.87953 -21.08953,-47.88067 -21.08897,-47.87566 -21.07913,-47.87219 -21.07484,-47.87222 -21.07373,-47.8736 -21.07151,-47.87377 -21.07056,-47.87323 -21.06805,-47.87204 -21.06559,-47.87201 -21.06427,-47.86995 -21.06434,-47.86757 -21.06381,-47.86349 -21.06437,-47.85878 -21.06394,-47.84984 -21.06391,-47.82962 -21.0674,-47.82352 -21.06812,-47.82082 -21.06814,-47.81459 -21.06635,-47.81039 -21.06574,-47.80835 -21.06573,-47.80478 -21.06669,-47.80182 -21.06684,-47.80046 -21.06636,-47.79949 -21.06555,-47.79628 -21.06029,-47.79464 -21.0595,-47.79092 -21.06138,-47.78491 -21.06134,-47.78164 -21.06244,-47.77857 -21.06176,-47.77744 -21.06269,-47.77696 -21.06404,-47.77726 -21.06911,-47.77649 -21.07075,-47.77641 -21.07179,-47.77744 -21.07341,-47.78294 -21.07778,-47.78431 -21.07944,-47.78486 -21.0808,-47.78549 -21.08642,-47.78483 -21.08773,-47.78337 -21.08911,-47.78605 -21.0956,-47.78638 -21.09517,-47.79081 -21.09799,-47.79448 -21.09283,-47.79849 -21.09901,-47.80135 -21.10157,-47.84888 -21.12938,-47.85019 -21.12858)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-15-n-15';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 18 (N-18)', 'subsetor-norte-18-n-18', 'sp-ribeirao-preto-subsetor-norte-18-n-18', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-norte-18-n-18' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.78198 -21.10337,-47.78349 -21.10816,-47.79081 -21.09799,-47.78638 -21.09517,-47.78605 -21.0956,-47.78337 -21.08911,-47.78115 -21.0902,-47.78024 -21.09022,-47.77891 -21.0967,-47.78048 -21.09874,-47.78198 -21.10337)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-18-n-18';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 19 (N-19)', 'subsetor-norte-19-n-19', 'sp-ribeirao-preto-subsetor-norte-19-n-19', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-norte-19-n-19' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.7588 -21.14694,-47.76153 -21.14019,-47.76491 -21.13416,-47.78349 -21.10816,-47.78069 -21.09925,-47.77891 -21.0967,-47.78024 -21.09022,-47.78171 -21.09,-47.78337 -21.08911,-47.78356 -21.08865,-47.78104 -21.08956,-47.77901 -21.08918,-47.77673 -21.0878,-47.77453 -21.08576,-47.76943 -21.0821,-47.76739 -21.08177,-47.76391 -21.08041,-47.76117 -21.08032,-47.75758 -21.08132,-47.75501 -21.08249,-47.75461 -21.08376,-47.75502 -21.08567,-47.75805 -21.09085,-47.76009 -21.09275,-47.76206 -21.09384,-47.76276 -21.09541,-47.76259 -21.09718,-47.76138 -21.09972,-47.75864 -21.10103,-47.75748 -21.10248,-47.75546 -21.10792,-47.75406 -21.1102,-47.75521 -21.11129,-47.75726 -21.11485,-47.75831 -21.11571,-47.75927 -21.1175,-47.7592 -21.11915,-47.75966 -21.1196,-47.75946 -21.12009,-47.75992 -21.12094,-47.75991 -21.12248,-47.76069 -21.1243,-47.7605 -21.12611,-47.76095 -21.12672,-47.76027 -21.12865,-47.75954 -21.12952,-47.75761 -21.13193,-47.75766 -21.13316,-47.75707 -21.13351,-47.75697 -21.13516,-47.75478 -21.13843,-47.75473 -21.14065,-47.7542 -21.14175,-47.75454 -21.14456,-47.75404 -21.14561,-47.7548 -21.14655,-47.75492 -21.14786,-47.75461 -21.14858,-47.75488 -21.14998,-47.75457 -21.15011,-47.75536 -21.15268,-47.75556 -21.15542,-47.75593 -21.15599,-47.75665 -21.15625,-47.7588 -21.14694)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-19-n-19';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 2 (N-2)', 'subsetor-norte-2-n-2', 'sp-ribeirao-preto-subsetor-norte-2-n-2', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-norte-2-n-2' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.81886 -21.15118,-47.8245 -21.14686,-47.8259 -21.14695,-47.82949 -21.14812,-47.83137 -21.14655,-47.83197 -21.14486,-47.82942 -21.1433,-47.82416 -21.13701,-47.82375 -21.13487,-47.82387 -21.13379,-47.82338 -21.13236,-47.82358 -21.1318,-47.82317 -21.13205,-47.82298 -21.13222,-47.82334 -21.13272,-47.82298 -21.13329,-47.81996 -21.13621,-47.80765 -21.1456,-47.80808 -21.14638,-47.80657 -21.14751,-47.80786 -21.14873,-47.81121 -21.15833,-47.81195 -21.15837,-47.81256 -21.15793,-47.81272 -21.15705,-47.81474 -21.15438,-47.81886 -21.15118)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-2-n-2';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 3 (N-3)', 'subsetor-norte-3-n-3', 'sp-ribeirao-preto-subsetor-norte-3-n-3', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-norte-3-n-3' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.81614 -21.13899,-47.81996 -21.13621,-47.82298 -21.13329,-47.82335 -21.13267,-47.82298 -21.13222,-47.82358 -21.1318,-47.82198 -21.12712,-47.81918 -21.12409,-47.80631 -21.13421,-47.80608 -21.13403,-47.80436 -21.13532,-47.80437 -21.13579,-47.80361 -21.13637,-47.803 -21.14356,-47.80321 -21.14468,-47.80657 -21.14751,-47.80808 -21.14638,-47.80765 -21.1456,-47.81614 -21.13899)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-3-n-3';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 4 (N-4)', 'subsetor-norte-4-n-4', 'sp-ribeirao-preto-subsetor-norte-4-n-4', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-norte-4-n-4' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.797 -21.14773,-47.80026 -21.14561,-47.80321 -21.14215,-47.8036 -21.13716,-47.80197 -21.13701,-47.80133 -21.13642,-47.80102 -21.13424,-47.79978 -21.1316,-47.79943 -21.12904,-47.79826 -21.12621,-47.79757 -21.12556,-47.79353 -21.12424,-47.79073 -21.12491,-47.79003 -21.12571,-47.78964 -21.12697,-47.79026 -21.12959,-47.79297 -21.13823,-47.79308 -21.14002,-47.79213 -21.14281,-47.79119 -21.14391,-47.78919 -21.14536,-47.78961 -21.14618,-47.78928 -21.14682,-47.79017 -21.14727,-47.7924 -21.15164,-47.797 -21.14773)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-4-n-4';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 5 (N-5)', 'subsetor-norte-5-n-5', 'sp-ribeirao-preto-subsetor-norte-5-n-5', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-norte-5-n-5' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.78416 -21.1565,-47.78992 -21.16387,-47.78996 -21.16457,-47.78912 -21.16635,-47.78928 -21.16725,-47.79098 -21.1633,-47.79166 -21.16257,-47.79074 -21.15777,-47.79056 -21.15517,-47.79092 -21.15408,-47.7924 -21.15164,-47.79017 -21.14727,-47.78928 -21.14682,-47.78961 -21.14618,-47.78919 -21.14536,-47.78025 -21.15156,-47.78111 -21.15203,-47.78105 -21.15256,-47.78416 -21.1565)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-5-n-5';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 6 (N-6)', 'subsetor-norte-6-n-6', 'sp-ribeirao-preto-subsetor-norte-6-n-6', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-norte-6-n-6' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.82353 -21.13215,-47.82416 -21.13701,-47.82942 -21.1433,-47.83197 -21.14486,-47.83339 -21.14087,-47.83419 -21.1396,-47.83483 -21.13951,-47.83458 -21.13897,-47.83551 -21.13753,-47.84008 -21.13214,-47.84071 -21.13202,-47.84111 -21.13108,-47.84419 -21.12723,-47.84429 -21.12669,-47.82746 -21.11685,-47.8107 -21.10705,-47.80854 -21.1108,-47.8098 -21.11259,-47.81072 -21.1166,-47.81327 -21.12075,-47.81401 -21.12145,-47.81753 -21.12294,-47.82081 -21.12559,-47.82272 -21.12876,-47.82353 -21.13215)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-6-n-6';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 7 (N-7)', 'subsetor-norte-7-n-7', 'sp-ribeirao-preto-subsetor-norte-7-n-7', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-norte-7-n-7' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.80919 -21.13192,-47.81918 -21.12409,-47.81335 -21.12084,-47.81063 -21.11641,-47.80984 -21.11272,-47.80854 -21.1108,-47.80266 -21.11941,-47.80242 -21.12029,-47.80377 -21.13456,-47.80361 -21.13637,-47.80437 -21.13579,-47.80436 -21.13532,-47.80919 -21.13192)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-7-n-7';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 8 (N-8)', 'subsetor-norte-8-n-8', 'sp-ribeirao-preto-subsetor-norte-8-n-8', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-norte-8-n-8' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.80364 -21.11819,-47.81065 -21.10747,-47.8107 -21.10705,-47.80696 -21.10486,-47.79884 -21.11768,-47.79597 -21.11933,-47.79076 -21.12456,-47.79003 -21.12571,-47.79103 -21.12476,-47.79379 -21.12427,-47.79806 -21.12593,-47.79956 -21.1294,-47.79978 -21.1316,-47.80102 -21.13424,-47.80133 -21.13642,-47.80197 -21.13701,-47.8036 -21.13716,-47.80377 -21.13456,-47.80242 -21.12029,-47.80266 -21.11941,-47.80364 -21.11819)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-8-n-8';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Norte - 9 (N-9)', 'subsetor-norte-9-n-9', 'sp-ribeirao-preto-subsetor-norte-9-n-9', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-norte-9-n-9' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.77215 -21.15316,-47.7716 -21.15328,-47.77168 -21.15378,-47.77127 -21.15397,-47.7714 -21.15564,-47.77229 -21.15708,-47.79119 -21.14391,-47.79278 -21.14151,-47.79305 -21.13868,-47.78634 -21.1401,-47.78629 -21.14048,-47.77002 -21.14564,-47.77119 -21.14906,-47.7716 -21.14913,-47.77268 -21.15084,-47.77184 -21.15151,-47.77161 -21.15261,-47.77215 -21.15316)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-norte-9-n-9';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 1 (O-1)', 'subsetor-oeste-1-o-1', 'sp-ribeirao-preto-subsetor-oeste-1-o-1', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-oeste-1-o-1' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.82611 -21.19006,-47.83389 -21.18646,-47.83485 -21.18739,-47.84183 -21.18433,-47.8423 -21.18489,-47.84241 -21.18437,-47.84328 -21.18381,-47.84235 -21.18275,-47.84217 -21.18167,-47.84131 -21.18065,-47.84055 -21.17844,-47.83819 -21.17883,-47.8387 -21.17861,-47.83894 -21.17566,-47.82923 -21.17636,-47.82394 -21.17767,-47.82201 -21.17667,-47.82005 -21.17695,-47.81822 -21.17632,-47.81589 -21.17711,-47.81746 -21.17875,-47.81925 -21.1799,-47.81965 -21.1806,-47.81983 -21.18354,-47.82108 -21.18561,-47.82145 -21.18828,-47.82232 -21.19042,-47.82247 -21.19243,-47.8238 -21.1938,-47.82429 -21.19316,-47.82483 -21.19106,-47.82611 -21.19006)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-1-o-1';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 10 (O-10)', 'subsetor-oeste-10-o-10', 'sp-ribeirao-preto-subsetor-oeste-10-o-10', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-oeste-10-o-10' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85736 -21.17443,-47.85438 -21.1758,-47.85973 -21.1793,-47.86206 -21.18308,-47.86426 -21.18476,-47.86514 -21.18678,-47.86889 -21.19077,-47.87198 -21.19194,-47.87502 -21.19431,-47.87578 -21.19531,-47.87756 -21.19618,-47.88028 -21.19651,-47.8826 -21.19525,-47.88465 -21.19325,-47.89918 -21.16941,-47.89979 -21.16657,-47.87884 -21.16584,-47.87659 -21.16603,-47.86823 -21.16817,-47.85736 -21.17443)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-10-o-10';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 11 (N-11)', 'subsetor-oeste-11-n-11', 'sp-ribeirao-preto-subsetor-oeste-11-n-11', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-oeste-11-n-11' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84933 -21.15669,-47.8491 -21.15592,-47.8445 -21.15628,-47.84073 -21.15508,-47.83869 -21.15673,-47.83898 -21.157,-47.83878 -21.15748,-47.84203 -21.16108,-47.84655 -21.16819,-47.84642 -21.16914,-47.84448 -21.17157,-47.84476 -21.17239,-47.84385 -21.17262,-47.84386 -21.173,-47.84557 -21.17326,-47.84598 -21.17421,-47.84647 -21.17427,-47.85225 -21.17372,-47.85427 -21.17567,-47.85615 -21.17512,-47.86823 -21.16817,-47.87659 -21.16603,-47.87884 -21.16584,-47.89979 -21.16657,-47.89976 -21.16608,-47.89927 -21.16462,-47.8977 -21.16215,-47.89351 -21.15652,-47.89142 -21.15444,-47.87043 -21.14198,-47.86872 -21.14374,-47.86786 -21.14407,-47.86665 -21.14389,-47.86332 -21.14221,-47.86031 -21.14308,-47.85814 -21.14573,-47.85778 -21.14756,-47.85727 -21.14754,-47.85708 -21.15019,-47.85652 -21.15179,-47.85566 -21.15263,-47.8559 -21.15304,-47.84933 -21.15669)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-11-n-11';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 12 (O-12)', 'subsetor-oeste-12-o-12', 'sp-ribeirao-preto-subsetor-oeste-12-o-12', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-oeste-12-o-12' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84888 -21.12938,-47.84429 -21.12669,-47.84418 -21.12727,-47.84111 -21.13108,-47.84074 -21.13199,-47.84008 -21.13214,-47.83608 -21.13679,-47.83458 -21.13897,-47.83483 -21.13951,-47.83419 -21.1396,-47.83339 -21.14087,-47.83137 -21.14655,-47.82973 -21.14786,-47.83176 -21.14915,-47.83453 -21.15204,-47.83686 -21.15348,-47.84324 -21.15605,-47.84518 -21.15632,-47.8491 -21.15592,-47.84917 -21.15655,-47.8495 -21.15666,-47.8559 -21.15304,-47.85566 -21.15263,-47.85652 -21.15179,-47.85708 -21.15019,-47.85727 -21.14754,-47.85778 -21.14756,-47.85814 -21.14573,-47.86031 -21.14308,-47.86332 -21.14221,-47.86665 -21.14389,-47.86786 -21.14407,-47.86872 -21.14374,-47.87043 -21.14198,-47.84888 -21.12938)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-12-o-12';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 13 (O-13)', 'subsetor-oeste-13-o-13', 'sp-ribeirao-preto-subsetor-oeste-13-o-13', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-oeste-13-o-13' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.85475 -21.21674,-47.85584 -21.21685,-47.86595 -21.21278,-47.86794 -21.21467,-47.87015 -21.21331,-47.87404 -21.21166,-47.87343 -21.21048,-47.87522 -21.21044,-47.87508 -21.20899,-47.89142 -21.20156,-47.8904 -21.19926,-47.88893 -21.19755,-47.8863 -21.1969,-47.88443 -21.19748,-47.88343 -21.197,-47.8803 -21.19652,-47.83965 -21.21444,-47.8401 -21.21951,-47.84035 -21.21974,-47.85338 -21.22779,-47.85472 -21.22735,-47.85686 -21.22894,-47.8559 -21.22766,-47.85662 -21.22683,-47.85729 -21.2266,-47.85675 -21.22294,-47.85482 -21.22236,-47.85436 -21.2189,-47.8545 -21.21687,-47.85475 -21.21674)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-13-o-13';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 15 (O-15)', 'subsetor-oeste-15-o-15', 'sp-ribeirao-preto-subsetor-oeste-15-o-15', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-oeste-15-o-15' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.853 -21.13178,-47.8906 -21.15382,-47.89307 -21.156,-47.8977 -21.16215,-47.89927 -21.16462,-47.89979 -21.16657,-47.90206 -21.16665,-47.90179 -21.15961,-47.90254 -21.15926,-47.90684 -21.15937,-47.90896 -21.1586,-47.90988 -21.15756,-47.90972 -21.15571,-47.9072 -21.15245,-47.90622 -21.14867,-47.90931 -21.14274,-47.91049 -21.13923,-47.91143 -21.13195,-47.91091 -21.13018,-47.90938 -21.12753,-47.90955 -21.1256,-47.90907 -21.12352,-47.90951 -21.12234,-47.91122 -21.12039,-47.91304 -21.11932,-47.9128 -21.11743,-47.90829 -21.10925,-47.90491 -21.10413,-47.90358 -21.09742,-47.88293 -21.09779,-47.88067 -21.08897,-47.87953 -21.08953,-47.87566 -21.09493,-47.8707 -21.0976,-47.86973 -21.10082,-47.86258 -21.10912,-47.85769 -21.11262,-47.85586 -21.11449,-47.85388 -21.11773,-47.85308 -21.12192,-47.85343 -21.12536,-47.85194 -21.12722,-47.84888 -21.12938,-47.853 -21.13178)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-15-o-15';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 2 (O-2)', 'subsetor-oeste-2-o-2', 'sp-ribeirao-preto-subsetor-oeste-2-o-2', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-oeste-2-o-2' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.81339 -21.17343,-47.81498 -21.17615,-47.8162 -21.17714,-47.81822 -21.17632,-47.82005 -21.17695,-47.82201 -21.17667,-47.82394 -21.17767,-47.82923 -21.17636,-47.83236 -21.17629,-47.83464 -21.1758,-47.83671 -21.17591,-47.83666 -21.17472,-47.82993 -21.16686,-47.82365 -21.16481,-47.82177 -21.16462,-47.81882 -21.1646,-47.81707 -21.16384,-47.81622 -21.16103,-47.81399 -21.16013,-47.81374 -21.16036,-47.81479 -21.16129,-47.8128 -21.16194,-47.8127 -21.16261,-47.81544 -21.1652,-47.8156 -21.16598,-47.81305 -21.1681,-47.81108 -21.16922,-47.81339 -21.17343)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-2-o-2';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 3 (O-3)', 'subsetor-oeste-3-o-3', 'sp-ribeirao-preto-subsetor-oeste-3-o-3', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-oeste-3-o-3' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.82987 -21.2025,-47.83797 -21.19903,-47.83805 -21.19832,-47.83875 -21.19806,-47.8392 -21.19513,-47.83516 -21.18724,-47.83462 -21.18735,-47.83415 -21.18643,-47.82541 -21.19042,-47.82478 -21.19116,-47.82429 -21.19316,-47.8238 -21.1938,-47.82566 -21.19454,-47.8265 -21.19589,-47.82523 -21.19986,-47.82566 -21.20125,-47.82821 -21.20321,-47.82987 -21.2025)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-3-o-3';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 4 (O-4)', 'subsetor-oeste-4-o-4', 'sp-ribeirao-preto-subsetor-oeste-4-o-4', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-oeste-4-o-4' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84425 -21.20141,-47.85093 -21.19549,-47.85129 -21.19617,-47.85222 -21.19391,-47.84872 -21.19115,-47.84612 -21.18807,-47.84476 -21.18705,-47.84328 -21.18381,-47.84241 -21.18437,-47.8423 -21.18489,-47.84183 -21.18433,-47.83518 -21.18715,-47.83602 -21.1889,-47.83921 -21.19516,-47.83875 -21.19806,-47.83802 -21.19837,-47.83801 -21.19909,-47.83849 -21.1994,-47.83915 -21.1992,-47.84277 -21.20273,-47.84425 -21.20141)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-4-o-4';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 5 (O-5)', 'subsetor-oeste-5-o-5', 'sp-ribeirao-preto-subsetor-oeste-5-o-5', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-oeste-5-o-5' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.83158 -21.16216,-47.8267 -21.16594,-47.82993 -21.16686,-47.83666 -21.17472,-47.83671 -21.17591,-47.84088 -21.17553,-47.84364 -21.17426,-47.84598 -21.17421,-47.84557 -21.17326,-47.84386 -21.173,-47.84385 -21.17262,-47.84476 -21.17239,-47.84449 -21.17214,-47.84454 -21.17146,-47.8465 -21.16899,-47.84653 -21.16812,-47.84203 -21.16108,-47.83878 -21.15748,-47.83888 -21.1568,-47.83158 -21.16216)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-5-o-5';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 6 (O-6)', 'subsetor-oeste-6-o-6', 'sp-ribeirao-preto-subsetor-oeste-6-o-6', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-oeste-6-o-6' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.82949 -21.14812,-47.8259 -21.14695,-47.8245 -21.14686,-47.81474 -21.15438,-47.81272 -21.15705,-47.81256 -21.15793,-47.81195 -21.15837,-47.81121 -21.15833,-47.81387 -21.16024,-47.81616 -21.16097,-47.81709 -21.16345,-47.81707 -21.16384,-47.81851 -21.16453,-47.82335 -21.16474,-47.8267 -21.16594,-47.84067 -21.15524,-47.83542 -21.15274,-47.83151 -21.14894,-47.82974 -21.14792,-47.82949 -21.14812)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-6-o-6';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 7 (O-7)', 'subsetor-oeste-7-o-7', 'sp-ribeirao-preto-subsetor-oeste-7-o-7', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-oeste-7-o-7' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.83194 -21.20665,-47.83401 -21.2088,-47.83571 -21.21235,-47.83561 -21.21622,-47.85465 -21.20783,-47.85346 -21.20802,-47.85507 -21.20701,-47.85146 -21.20361,-47.85088 -21.20377,-47.85015 -21.203,-47.84802 -21.20293,-47.84277 -21.20273,-47.83915 -21.1992,-47.83849 -21.1994,-47.83797 -21.19903,-47.82821 -21.20321,-47.83068 -21.20482,-47.83194 -21.20665)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-7-o-7';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 8 (O-8)', 'subsetor-oeste-8-o-8', 'sp-ribeirao-preto-subsetor-oeste-8-o-8', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-oeste-8-o-8' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84557 -21.20026,-47.84277 -21.20273,-47.85015 -21.203,-47.85088 -21.20377,-47.85146 -21.20361,-47.85507 -21.20701,-47.85346 -21.20802,-47.85465 -21.20783,-47.86089 -21.20502,-47.85964 -21.1998,-47.8572 -21.19735,-47.85222 -21.19391,-47.85129 -21.19617,-47.85093 -21.19549,-47.84557 -21.20026)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-8-o-8';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Oeste - 9 (O-9)', 'subsetor-oeste-9-o-9', 'sp-ribeirao-preto-subsetor-oeste-9-o-9', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-oeste-9-o-9' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.84598 -21.17421,-47.84364 -21.17426,-47.84088 -21.17553,-47.83894 -21.17566,-47.8387 -21.17861,-47.83819 -21.17883,-47.84055 -21.17844,-47.84131 -21.18065,-47.84217 -21.18167,-47.84235 -21.18275,-47.84353 -21.18418,-47.84476 -21.18705,-47.84612 -21.18807,-47.84872 -21.19115,-47.85339 -21.1949,-47.8572 -21.19735,-47.85917 -21.19926,-47.85976 -21.19996,-47.86004 -21.20224,-47.8609 -21.20507,-47.86141 -21.20485,-47.88028 -21.19651,-47.87861 -21.19652,-47.87661 -21.19593,-47.87198 -21.19194,-47.86889 -21.19077,-47.86514 -21.18678,-47.86426 -21.18476,-47.86206 -21.18308,-47.85973 -21.1793,-47.85612 -21.17671,-47.85472 -21.17614,-47.85242 -21.17382,-47.84598 -21.17421)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-oeste-9-o-9';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 1 (S-1)', 'subsetor-sul-1-s-1', 'sp-ribeirao-preto-subsetor-sul-1-s-1', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-sul-1-s-1' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.81799 -21.19805,-47.82187 -21.19523,-47.82285 -21.19491,-47.8238 -21.1938,-47.82247 -21.19243,-47.8222 -21.18984,-47.82145 -21.18828,-47.82066 -21.18472,-47.82048 -21.18448,-47.8191 -21.18502,-47.81859 -21.18405,-47.81768 -21.18419,-47.81761 -21.18317,-47.81679 -21.1829,-47.81727 -21.18171,-47.81667 -21.18081,-47.81649 -21.18136,-47.80954 -21.18638,-47.80639 -21.18865,-47.80814 -21.19934,-47.81009 -21.20367,-47.81585 -21.19959,-47.81594 -21.19887,-47.81675 -21.19896,-47.81799 -21.19805)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-1-s-1';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 10 (S-10)', 'subsetor-sul-10-s-10', 'sp-ribeirao-preto-subsetor-sul-10-s-10', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-sul-10-s-10' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.8633 -21.21394,-47.85584 -21.21685,-47.8545 -21.21687,-47.85436 -21.2189,-47.85482 -21.22236,-47.85675 -21.22294,-47.85729 -21.2266,-47.85662 -21.22683,-47.8559 -21.22766,-47.85686 -21.22894,-47.85472 -21.22735,-47.85338 -21.22779,-47.84035 -21.21974,-47.8401 -21.21951,-47.83965 -21.21444,-47.83561 -21.21622,-47.83609 -21.21777,-47.83435 -21.21927,-47.83611 -21.22031,-47.83732 -21.22219,-47.83758 -21.22423,-47.84035 -21.2267,-47.84256 -21.22749,-47.84497 -21.22782,-47.8481 -21.22747,-47.85199 -21.22892,-47.85152 -21.22996,-47.85174 -21.23049,-47.85626 -21.23263,-47.85757 -21.23473,-47.86147 -21.23807,-47.87889 -21.24546,-47.88065 -21.24686,-47.88242 -21.25031,-47.88189 -21.25121,-47.88628 -21.25756,-47.88665 -21.26176,-47.88902 -21.26752,-47.88871 -21.26767,-47.88923 -21.26825,-47.88999 -21.27763,-47.89119 -21.28021,-47.89232 -21.2845,-47.89447 -21.28652,-47.89685 -21.28779,-47.89966 -21.28846,-47.90239 -21.28837,-47.90427 -21.29004,-47.90793 -21.2916,-47.90784 -21.29388,-47.90853 -21.29796,-47.90856 -21.30179,-47.90757 -21.30412,-47.91085 -21.30878,-47.91296 -21.30921,-47.91408 -21.31035,-47.9194 -21.31038,-47.92035 -21.3108,-47.92539 -21.30826,-47.92997 -21.30733,-47.93072 -21.30751,-47.93326 -21.31088,-47.93402 -21.31295,-47.93521 -21.31426,-47.93611 -21.316,-47.93651 -21.31744,-47.93783 -21.31911,-47.93821 -21.3232,-47.93914 -21.32485,-47.93949 -21.3281,-47.94049 -21.32887,-47.94151 -21.3306,-47.94372 -21.33074,-47.94831 -21.33432,-47.94883 -21.33648,-47.9486 -21.33997,-47.9492 -21.34362,-47.95045 -21.34307,-47.95115 -21.34345,-47.95289 -21.3432,-47.95369 -21.34366,-47.95502 -21.34365,-47.95577 -21.34282,-47.95666 -21.34311,-47.95735 -21.34223,-47.95795 -21.34263,-47.95841 -21.34223,-47.95963 -21.34204,-47.96225 -21.34217,-47.96255 -21.34121,-47.9634 -21.34108,-47.96313 -21.34047,-47.96371 -21.34043,-47.96368 -21.33959,-47.96438 -21.33963,-47.96404 -21.33833,-47.96466 -21.33807,-47.96464 -21.33774,-47.96348 -21.33609,-47.96376 -21.33501,-47.96454 -21.33525,-47.96482 -21.33492,-47.96381 -21.33165,-47.96414 -21.33116,-47.96399 -21.33014,-47.96503 -21.3294,-47.96553 -21.32675,-47.96668 -21.3258,-47.96698 -21.32503,-47.96724 -21.32505,-47.96744 -21.32588,-47.96848 -21.3256,-47.97153 -21.3262,-47.97264 -21.32587,-47.97277 -21.32515,-47.97315 -21.32495,-47.97359 -21.32516,-47.97384 -21.32615,-47.97522 -21.32633,-47.97542 -21.32561,-47.97613 -21.32571,-47.97629 -21.32485,-47.97697 -21.32485,-47.97849 -21.32381,-47.97861 -21.32272,-47.97944 -21.32232,-47.97978 -21.32167,-47.97959 -21.32033,-47.98016 -21.31925,-47.9799 -21.31848,-47.98108 -21.31746,-47.98041 -21.3167,-47.98118 -21.31526,-47.98488 -21.31434,-47.98653 -21.31274,-47.98764 -21.31297,-47.98808 -21.31068,-47.98915 -21.30937,-47.98768 -21.30909,-47.9831 -21.30689,-47.97941 -21.30324,-47.9755 -21.30254,-47.96595 -21.29775,-47.96034 -21.29321,-47.95867 -21.2923,-47.95728 -21.29198,-47.95526 -21.28938,-47.95289 -21.28784,-47.94882 -21.2839,-47.94658 -21.28318,-47.9436 -21.28057,-47.94151 -21.28013,-47.93821 -21.27794,-47.93617 -21.27768,-47.93309 -21.27558,-47.93182 -21.27448,-47.92873 -21.26915,-47.92769 -21.26807,-47.92637 -21.26729,-47.9198 -21.26564,-47.91882 -21.26486,-47.91776 -21.26282,-47.91614 -21.26165,-47.90998 -21.26117,-47.90783 -21.26048,-47.90687 -21.25976,-47.90642 -21.25885,-47.90659 -21.25689,-47.90751 -21.25548,-47.91261 -21.25238,-47.91525 -21.2496,-47.91633 -21.24785,-47.92137 -21.2428,-47.92294 -21.24048,-47.92336 -21.23908,-47.92324 -21.23649,-47.9211 -21.23027,-47.92121 -21.22905,-47.92314 -21.22601,-47.9259 -21.2233,-47.92684 -21.22137,-47.93013 -21.21277,-47.93042 -21.20737,-47.93176 -21.20373,-47.93534 -21.20076,-47.94005 -21.20079,-47.94342 -21.2003,-47.91659 -21.2007,-47.91842 -21.19028,-47.91794 -21.18851,-47.91477 -21.18766,-47.91255 -21.18642,-47.90834 -21.18338,-47.90713 -21.18204,-47.90443 -21.17812,-47.90377 -21.1764,-47.90262 -21.17181,-47.90206 -21.16665,-47.89979 -21.16657,-47.89918 -21.16941,-47.88519 -21.19246,-47.88311 -21.19485,-47.88028 -21.19651,-47.88343 -21.197,-47.88443 -21.19748,-47.8863 -21.1969,-47.88893 -21.19755,-47.8904 -21.19926,-47.89142 -21.20156,-47.87508 -21.20899,-47.87522 -21.21044,-47.87343 -21.21048,-47.87404 -21.21166,-47.87015 -21.21331,-47.86794 -21.21467,-47.86595 -21.21278,-47.8633 -21.21394)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-10-s-10';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 2 (S-2)', 'subsetor-sul-2-s-2', 'sp-ribeirao-preto-subsetor-sul-2-s-2', true, 48)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-sul-2-s-2' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.79985 -21.19902,-47.80871 -21.20296,-47.80941 -21.20242,-47.80814 -21.19934,-47.80721 -21.1938,-47.80639 -21.18865,-47.79821 -21.19426,-47.79822 -21.19624,-47.79718 -21.19831,-47.79985 -21.19902)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-2-s-2';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 3 (S-3)', 'subsetor-sul-3-s-3', 'sp-ribeirao-preto-subsetor-sul-3-s-3', true, 49)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-sul-3-s-3' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.80111 -21.21073,-47.80232 -21.21123,-47.80185 -21.21187,-47.80291 -21.21217,-47.80387 -21.2123,-47.80419 -21.21154,-47.80505 -21.21194,-47.80601 -21.21146,-47.80927 -21.20512,-47.8099 -21.20433,-47.8104 -21.20433,-47.80941 -21.20242,-47.8083 -21.203,-47.79992 -21.19909,-47.79718 -21.19831,-47.79045 -21.20742,-47.7933 -21.20895,-47.79448 -21.21027,-47.79573 -21.20959,-47.79709 -21.21164,-47.7989 -21.21196,-47.79936 -21.21239,-47.80038 -21.21233,-47.80111 -21.21073)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-3-s-3';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 4 (S-4)', 'subsetor-sul-4-s-4', 'sp-ribeirao-preto-subsetor-sul-4-s-4', true, 50)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-sul-4-s-4' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.81483 -21.2152,-47.81448 -21.21337,-47.8104 -21.20433,-47.80995 -21.2043,-47.8053 -21.21288,-47.80511 -21.21416,-47.80547 -21.21713,-47.80652 -21.22392,-47.80683 -21.22412,-47.80642 -21.22472,-47.8104 -21.22479,-47.8169 -21.22298,-47.81501 -21.21806,-47.81483 -21.2152)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-4-s-4';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 5 (S-5)', 'subsetor-sul-5-s-5', 'sp-ribeirao-preto-subsetor-sul-5-s-5', true, 51)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-sul-5-s-5' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.82278 -21.22134,-47.82739 -21.21981,-47.83561 -21.21622,-47.83585 -21.21348,-47.83514 -21.21094,-47.83359 -21.20827,-47.83217 -21.20711,-47.83068 -21.20482,-47.82627 -21.20197,-47.8254 -21.2008,-47.82523 -21.19986,-47.82652 -21.19605,-47.82566 -21.19454,-47.8238 -21.1938,-47.82285 -21.19491,-47.82174 -21.19533,-47.81675 -21.19896,-47.81594 -21.19887,-47.81585 -21.19959,-47.81009 -21.20367,-47.81472 -21.21396,-47.81501 -21.21806,-47.8169 -21.22298,-47.82278 -21.22134)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-5-s-5';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 6 (S-6)', 'subsetor-sul-6-s-6', 'sp-ribeirao-preto-subsetor-sul-6-s-6', true, 52)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-sul-6-s-6' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.79162 -21.21812,-47.79465 -21.21569,-47.79525 -21.21428,-47.79527 -21.21292,-47.79458 -21.21044,-47.79343 -21.20906,-47.79275 -21.20886,-47.79045 -21.20742,-47.78851 -21.20904,-47.77569 -21.21141,-47.77446 -21.21239,-47.77308 -21.2151,-47.77643 -21.22264,-47.78457 -21.22128,-47.78875 -21.2216,-47.78894 -21.22083,-47.79162 -21.21812)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-6-s-6';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 7 (S-7)', 'subsetor-sul-7-s-7', 'sp-ribeirao-preto-subsetor-sul-7-s-7', true, 53)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-sul-7-s-7' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.79462 -21.21019,-47.79462 -21.21138,-47.79527 -21.21292,-47.79505 -21.2151,-47.78894 -21.22083,-47.78883 -21.22221,-47.78928 -21.22198,-47.79196 -21.22217,-47.80642 -21.22472,-47.80676 -21.22403,-47.80511 -21.21416,-47.80525 -21.21301,-47.80601 -21.21146,-47.80505 -21.21194,-47.80419 -21.21154,-47.80387 -21.2123,-47.80291 -21.21217,-47.80185 -21.21187,-47.80232 -21.21123,-47.80111 -21.21073,-47.80038 -21.21233,-47.79949 -21.21242,-47.7989 -21.21196,-47.79709 -21.21164,-47.79573 -21.20959,-47.79462 -21.21019)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-7-s-7';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 8 (S-8)', 'subsetor-sul-8-s-8', 'sp-ribeirao-preto-subsetor-sul-8-s-8', true, 54)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-sul-8-s-8' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.78306 -21.23778,-47.77305 -21.21503,-47.76961 -21.22146,-47.76781 -21.22396,-47.76628 -21.22332,-47.76558 -21.22331,-47.76524 -21.22376,-47.75982 -21.22311,-47.75918 -21.22326,-47.75953 -21.23061,-47.75917 -21.23567,-47.75423 -21.25776,-47.75434 -21.26033,-47.75604 -21.26748,-47.75591 -21.27076,-47.75705 -21.2716,-47.75806 -21.27169,-47.76307 -21.27446,-47.76507 -21.27313,-47.76862 -21.26979,-47.77096 -21.26669,-47.7729 -21.26284,-47.77547 -21.25623,-47.78056 -21.25121,-47.78547 -21.24714,-47.78645 -21.24548,-47.78306 -21.23778)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-8-s-8';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Ribeirão Preto', 'ribeirao-preto', 'Subsetor Sul - 9 (S-9)', 'subsetor-sul-9-s-9', 'sp-ribeirao-preto-subsetor-sul-9-s-9', true, 55)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'ribeirao-preto' AND slug = 'subsetor-sul-9-s-9' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'ribeirao-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-47.78064 -21.23228,-47.78645 -21.24548,-47.78724 -21.2443,-47.792 -21.24215,-47.79266 -21.24101,-47.79331 -21.23117,-47.79396 -21.22979,-47.79649 -21.22884,-47.79952 -21.22821,-47.80378 -21.22803,-47.80876 -21.22725,-47.81128 -21.22648,-47.81471 -21.22466,-47.8169 -21.22298,-47.81067 -21.22473,-47.80753 -21.2249,-47.79196 -21.22217,-47.78928 -21.22198,-47.78883 -21.22221,-47.78875 -21.2216,-47.78656 -21.22125,-47.78399 -21.22135,-47.77643 -21.22264,-47.78064 -21.23228)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'ribeirao-preto' AND n.slug = 'subsetor-sul-9-s-9';

-- Município: Santo André (SP) — 113 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'santo-andre', 'Santo André', '/maps/sp-santo-andre.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Acampamento Anchieta', 'acampamento-anchieta', 'sp-santo-andre-acampamento-anchieta', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'acampamento-anchieta' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43232 -23.77516,-46.43171 -23.77956,-46.43119 -23.78078,-46.43159 -23.7812,-46.4314 -23.78178,-46.43174 -23.78241,-46.43256 -23.78246,-46.43324 -23.78124,-46.43362 -23.78162,-46.43351 -23.78211,-46.43415 -23.78259,-46.43452 -23.78242,-46.43472 -23.78158,-46.43534 -23.78293,-46.4365 -23.78294,-46.4361 -23.78114,-46.43705 -23.78198,-46.43785 -23.78096,-46.43737 -23.7825,-46.43857 -23.78247,-46.43834 -23.78286,-46.43916 -23.78348,-46.44024 -23.78339,-46.44089 -23.78291,-46.44107 -23.78336,-46.44159 -23.78331,-46.44105 -23.78448,-46.44173 -23.78499,-46.44217 -23.78446,-46.44256 -23.78563,-46.44363 -23.78543,-46.44381 -23.78469,-46.44463 -23.78495,-46.44461 -23.78443,-46.44495 -23.78453,-46.44514 -23.78515,-46.44548 -23.78515,-46.44606 -23.78428,-46.44597 -23.78378,-46.44758 -23.78213,-46.44748 -23.78463,-46.44856 -23.78485,-46.4495 -23.78349,-46.45014 -23.78532,-46.45131 -23.78474,-46.45141 -23.78437,-46.45135 -23.78241,-46.45197 -23.78181,-46.45222 -23.78045,-46.45142 -23.77989,-46.45103 -23.78003,-46.45107 -23.77951,-46.45051 -23.77897,-46.44937 -23.77905,-46.44872 -23.78017,-46.44868 -23.77888,-46.44707 -23.77846,-46.44632 -23.77777,-46.44392 -23.77751,-46.44396 -23.77657,-46.44427 -23.77692,-46.44517 -23.77666,-46.44518 -23.77541,-46.44637 -23.77723,-46.44758 -23.77755,-46.44797 -23.77719,-46.44783 -23.77784,-46.44846 -23.77813,-46.44918 -23.7777,-46.44916 -23.77845,-46.45145 -23.77817,-46.45154 -23.77704,-46.45222 -23.77581,-46.4525 -23.77592,-46.45224 -23.77815,-46.45267 -23.77913,-46.45338 -23.77852,-46.45382 -23.77861,-46.45424 -23.77713,-46.45456 -23.7773,-46.45433 -23.77916,-46.45257 -23.78126,-46.45291 -23.7818,-46.45452 -23.78161,-46.45465 -23.78389,-46.45623 -23.7831,-46.45773 -23.77959,-46.45825 -23.77998,-46.45779 -23.78178,-46.45943 -23.78209,-46.45714 -23.78307,-46.4559 -23.78445,-46.45723 -23.78635,-46.45696 -23.78504,-46.45728 -23.78457,-46.45872 -23.78419,-46.46029 -23.78476,-46.46117 -23.78398,-46.46197 -23.78253,-46.46404 -23.78125,-46.46457 -23.77896,-46.46383 -23.77802,-46.46252 -23.7785,-46.46213 -23.77827,-46.4618 -23.7763,-46.46027 -23.77534,-46.46192 -23.77306,-46.46085 -23.77276,-46.46054 -23.77085,-46.4598 -23.76993,-46.46019 -23.7695,-46.46021 -23.7672,-46.4576 -23.76821,-46.45723 -23.76745,-46.45533 -23.76747,-46.45395 -23.76857,-46.45186 -23.76941,-46.45058 -23.7709,-46.44799 -23.76954,-46.44472 -23.77027,-46.44465 -23.76904,-46.44423 -23.7687,-46.44215 -23.76923,-46.44174 -23.76765,-46.44109 -23.76687,-46.44018 -23.76716,-46.44018 -23.7677,-46.44063 -23.76795,-46.44078 -23.76942,-46.44033 -23.77052,-46.43838 -23.77136,-46.43781 -23.7713,-46.4376 -23.77091,-46.43695 -23.77105,-46.43746 -23.77427,-46.43685 -23.7756,-46.43698 -23.77648,-46.43232 -23.77516)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'acampamento-anchieta';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Araçaúva', 'aracauva', 'sp-santo-andre-aracauva', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'aracauva' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32809 -23.72839,-46.32487 -23.73099,-46.32436 -23.73322,-46.32225 -23.73545,-46.3203 -23.73621,-46.31874 -23.73602,-46.31731 -23.73697,-46.31678 -23.73923,-46.31933 -23.7425,-46.32195 -23.74418,-46.3217 -23.74473,-46.32039 -23.74527,-46.31868 -23.74503,-46.32046 -23.74796,-46.32029 -23.74882,-46.32076 -23.74975,-46.32277 -23.75014,-46.32536 -23.75243,-46.32588 -23.7536,-46.32769 -23.75344,-46.32887 -23.75372,-46.33137 -23.75344,-46.33113 -23.75325,-46.33163 -23.75252,-46.33279 -23.75227,-46.3356 -23.75331,-46.33565 -23.75416,-46.33633 -23.754,-46.33677 -23.73888,-46.33891 -23.73901,-46.34155 -23.73438,-46.34113 -23.73258,-46.33839 -23.7314,-46.33791 -23.72973,-46.33796 -23.72813,-46.33658 -23.72571,-46.33552 -23.72556,-46.33294 -23.72732,-46.33091 -23.72652,-46.32911 -23.72814,-46.32809 -23.72839)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'aracauva';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Bangú', 'bangu', 'sp-santo-andre-bangu', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'bangu' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52317 -23.64397,-46.52543 -23.64851,-46.52342 -23.6499,-46.52635 -23.65383,-46.52823 -23.65212,-46.53219 -23.64579,-46.53067 -23.64476,-46.52938 -23.64336,-46.53014 -23.64038,-46.52892 -23.63883,-46.52088 -23.64115,-46.52187 -23.64141,-46.52317 -23.64397)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'bangu';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Campestre', 'campestre', 'sp-santo-andre-campestre', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'campestre' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54446 -23.62541,-46.53639 -23.63883,-46.53864 -23.64016,-46.53873 -23.64195,-46.53944 -23.64328,-46.54592 -23.64797,-46.54603 -23.6476,-46.55019 -23.64613,-46.55235 -23.64288,-46.55168 -23.64253,-46.55194 -23.64169,-46.55166 -23.63919,-46.55084 -23.63832,-46.55059 -23.63738,-46.54971 -23.6312,-46.54846 -23.62756,-46.54501 -23.62458,-46.54446 -23.62541)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'campestre';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Campo Grande', 'campo-grande', 'sp-santo-andre-campo-grande', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'campo-grande' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.38185 -23.77772,-46.38145 -23.77805,-46.38123 -23.77935,-46.38243 -23.77981,-46.38803 -23.78077,-46.40035 -23.78113,-46.40011 -23.76682,-46.39915 -23.76644,-46.39805 -23.76741,-46.39667 -23.76766,-46.39121 -23.76406,-46.38731 -23.76401,-46.38677 -23.76231,-46.3857 -23.76195,-46.38479 -23.76216,-46.38351 -23.76022,-46.38102 -23.75853,-46.37923 -23.75868,-46.37788 -23.75834,-46.37643 -23.75886,-46.37547 -23.75814,-46.36917 -23.76181,-46.36692 -23.76004,-46.36491 -23.76004,-46.36409 -23.75965,-46.36407 -23.75905,-46.36325 -23.75911,-46.36327 -23.75878,-46.36243 -23.75815,-46.36266 -23.75773,-46.36174 -23.75638,-46.36116 -23.7563,-46.36071 -23.75576,-46.35973 -23.75624,-46.3588 -23.75682,-46.35813 -23.75669,-46.35793 -23.75727,-46.35677 -23.75768,-46.35496 -23.75739,-46.35394 -23.75784,-46.35085 -23.75554,-46.34925 -23.75638,-46.34781 -23.75587,-46.34703 -23.75654,-46.34549 -23.75684,-46.34492 -23.75823,-46.3442 -23.75824,-46.34354 -23.75771,-46.34239 -23.7587,-46.33921 -23.75959,-46.33878 -23.76058,-46.34 -23.76143,-46.33907 -23.76368,-46.34106 -23.76596,-46.34155 -23.76697,-46.34223 -23.76728,-46.3425 -23.76861,-46.34469 -23.7722,-46.34318 -23.77306,-46.34374 -23.77438,-46.34344 -23.77476,-46.34434 -23.77463,-46.3441 -23.77349,-46.34474 -23.77329,-46.34504 -23.77393,-46.34612 -23.77455,-46.34705 -23.77433,-46.34764 -23.7751,-46.34911 -23.77349,-46.3503 -23.77354,-46.35162 -23.77547,-46.35261 -23.78027,-46.3541 -23.7815,-46.3547 -23.78177,-46.35573 -23.7797,-46.35676 -23.77942,-46.36037 -23.78042,-46.36236 -23.77994,-46.36358 -23.78195,-46.36419 -23.78242,-46.36585 -23.78271,-46.36935 -23.78221,-46.37045 -23.78244,-46.37396 -23.78018,-46.37665 -23.78221,-46.37817 -23.78201,-46.37876 -23.78096,-46.37847 -23.77958,-46.37881 -23.77872,-46.38004 -23.77821,-46.38079 -23.77738,-46.38185 -23.77772)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'campo-grande';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Casa Branca', 'casa-branca', 'sp-santo-andre-casa-branca', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'casa-branca' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51954 -23.66406,-46.52092 -23.66398,-46.52168 -23.6634,-46.52262 -23.66057,-46.52246 -23.65896,-46.52109 -23.658,-46.52141 -23.65649,-46.51722 -23.66028,-46.51577 -23.6626,-46.51475 -23.66253,-46.5145 -23.66448,-46.5122 -23.66303,-46.50938 -23.6643,-46.51026 -23.66456,-46.51392 -23.66442,-46.51904 -23.66596,-46.51954 -23.66406)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'casa-branca';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Cata Preta', 'cata-preta', 'sp-santo-andre-cata-preta', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'cata-preta' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50852 -23.71557,-46.50664 -23.71593,-46.50614 -23.71689,-46.50614 -23.7175,-46.50672 -23.71753,-46.50771 -23.7201,-46.50843 -23.71997,-46.50932 -23.71873,-46.5105 -23.71842,-46.5113 -23.71905,-46.51186 -23.71871,-46.51077 -23.71989,-46.51193 -23.72176,-46.51222 -23.72552,-46.5142 -23.72636,-46.51449 -23.72705,-46.5166 -23.72677,-46.51695 -23.72672,-46.51773 -23.72443,-46.51839 -23.72383,-46.51728 -23.72151,-46.51745 -23.71942,-46.51672 -23.71778,-46.51715 -23.71626,-46.51703 -23.71445,-46.5158 -23.71556,-46.51147 -23.71617,-46.51113 -23.71463,-46.51069 -23.71504,-46.51057 -23.71481,-46.50852 -23.71557)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'cata-preta';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Centreville', 'centreville', 'sp-santo-andre-centreville', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'centreville' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49677 -23.67673,-46.49784 -23.6776,-46.49868 -23.67765,-46.4995 -23.67543,-46.49658 -23.67589,-46.49591 -23.67284,-46.49394 -23.6726,-46.49301 -23.67333,-46.49306 -23.67438,-46.49244 -23.67456,-46.49324 -23.67824,-46.49452 -23.6783,-46.4947 -23.67923,-46.49598 -23.67914,-46.4969 -23.67766,-46.49677 -23.67673)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'centreville';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Centro', 'centro', 'sp-santo-andre-centro', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'centro' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5221 -23.66609,-46.52839 -23.66057,-46.53401 -23.65786,-46.53523 -23.65647,-46.53208 -23.65539,-46.53119 -23.65465,-46.53166 -23.65383,-46.52969 -23.65283,-46.52988 -23.65249,-46.52888 -23.65197,-46.52844 -23.65178,-46.52823 -23.65212,-46.52603 -23.65401,-46.52113 -23.65606,-46.52141 -23.65649,-46.52109 -23.658,-46.52246 -23.65896,-46.52262 -23.66057,-46.52168 -23.6634,-46.52092 -23.66398,-46.51954 -23.66406,-46.51904 -23.66596,-46.52158 -23.667,-46.5221 -23.66609)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'centro';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Cidade São Jorge', 'cidade-sao-jorge', 'sp-santo-andre-cidade-sao-jorge', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'cidade-sao-jorge' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48611 -23.67093,-46.48227 -23.67113,-46.48144 -23.6723,-46.48102 -23.67367,-46.48026 -23.6806,-46.48211 -23.68362,-46.48328 -23.6849,-46.48365 -23.68605,-46.48294 -23.68704,-46.48305 -23.68735,-46.48529 -23.68904,-46.48572 -23.6908,-46.48678 -23.69088,-46.48865 -23.68993,-46.48694 -23.6888,-46.48592 -23.68755,-46.4853 -23.68522,-46.49175 -23.68219,-46.49006 -23.67845,-46.48917 -23.67728,-46.48856 -23.67727,-46.48807 -23.67572,-46.48848 -23.67345,-46.48941 -23.67445,-46.49038 -23.67375,-46.4887 -23.67189,-46.4905 -23.67056,-46.48611 -23.67093)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'cidade-sao-jorge';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Condomínio Maracanã', 'condominio-maracana', 'sp-santo-andre-condominio-maracana', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'condominio-maracana' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49491 -23.69754,-46.49576 -23.69869,-46.49629 -23.69881,-46.49582 -23.69759,-46.49651 -23.69676,-46.49614 -23.69566,-46.49646 -23.69414,-46.49744 -23.69297,-46.49847 -23.69261,-46.49836 -23.69186,-46.49824 -23.69134,-46.49766 -23.69142,-46.49754 -23.6895,-46.49466 -23.68903,-46.49479 -23.68985,-46.49398 -23.69166,-46.49399 -23.68998,-46.49326 -23.68982,-46.49283 -23.68955,-46.49244 -23.69071,-46.49135 -23.69003,-46.49147 -23.68969,-46.4901 -23.69022,-46.48943 -23.69001,-46.48973 -23.68924,-46.48935 -23.68925,-46.48748 -23.69063,-46.48572 -23.6908,-46.48577 -23.69323,-46.48652 -23.69417,-46.4884 -23.69452,-46.48946 -23.69525,-46.49114 -23.6979,-46.49105 -23.69886,-46.49162 -23.69887,-46.49242 -23.69818,-46.49325 -23.69852,-46.49339 -23.69787,-46.49491 -23.69754)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'condominio-maracana';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Estância Rio Grande', 'estancia-rio-grande', 'sp-santo-andre-estancia-rio-grande', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'estancia-rio-grande' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37138 -23.75268,-46.37026 -23.75429,-46.36972 -23.75412,-46.36854 -23.75264,-46.36691 -23.75327,-46.36513 -23.75304,-46.36395 -23.75372,-46.36453 -23.75431,-46.3637 -23.75911,-46.36407 -23.75905,-46.36409 -23.75965,-46.36491 -23.76004,-46.36692 -23.76004,-46.36939 -23.76177,-46.37547 -23.75814,-46.37374 -23.75576,-46.37306 -23.75264,-46.37208 -23.7524,-46.37138 -23.75268)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'estancia-rio-grande';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim', 'jardim', 'sp-santo-andre-jardim', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53805 -23.65401,-46.54055 -23.64981,-46.5433 -23.6512,-46.54515 -23.65085,-46.54611 -23.64931,-46.54558 -23.64814,-46.54592 -23.64797,-46.53944 -23.64328,-46.53873 -23.64195,-46.53864 -23.64016,-46.53656 -23.63893,-46.52844 -23.65178,-46.52988 -23.65249,-46.52969 -23.65283,-46.53166 -23.65383,-46.53119 -23.65465,-46.53208 -23.65539,-46.53689 -23.6572,-46.53805 -23.65401)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Alvorada', 'jardim-alvorada', 'sp-santo-andre-jardim-alvorada', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-alvorada' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52375 -23.70135,-46.525 -23.70172,-46.5258 -23.70011,-46.52522 -23.69966,-46.52677 -23.69723,-46.52648 -23.69704,-46.52701 -23.69602,-46.52804 -23.69472,-46.52779 -23.69438,-46.52829 -23.69236,-46.52699 -23.6923,-46.52437 -23.6912,-46.52345 -23.68961,-46.52214 -23.68932,-46.5193 -23.6978,-46.51944 -23.70077,-46.52033 -23.70062,-46.52101 -23.70171,-46.52261 -23.70276,-46.52375 -23.70135)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-alvorada';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Alzira Franco', 'jardim-alzira-franco', 'sp-santo-andre-jardim-alzira-franco', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-alzira-franco' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49736 -23.64902,-46.49672 -23.64891,-46.49393 -23.65159,-46.49291 -23.65197,-46.49581 -23.65613,-46.49835 -23.65703,-46.50849 -23.65338,-46.50766 -23.65272,-46.50616 -23.65046,-46.50403 -23.65085,-46.5014 -23.65195,-46.50023 -23.65196,-46.49947 -23.6518,-46.5024 -23.65091,-46.50243 -23.65056,-46.50186 -23.65073,-46.50174 -23.64981,-46.49926 -23.65066,-46.4985 -23.64954,-46.49736 -23.64902)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-alzira-franco';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Ana Maria', 'jardim-ana-maria', 'sp-santo-andre-jardim-ana-maria', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-ana-maria' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48898 -23.62901,-46.491 -23.62982,-46.49123 -23.62941,-46.49179 -23.63005,-46.49272 -23.62946,-46.49323 -23.62987,-46.4942 -23.6277,-46.49466 -23.62801,-46.4952 -23.62618,-46.49596 -23.62594,-46.49573 -23.62434,-46.49474 -23.62462,-46.49394 -23.62532,-46.49305 -23.62534,-46.49225 -23.62427,-46.48982 -23.62463,-46.48924 -23.62411,-46.48785 -23.62402,-46.48666 -23.62284,-46.48495 -23.62329,-46.48467 -23.6247,-46.48684 -23.62481,-46.48634 -23.62641,-46.48644 -23.62785,-46.48703 -23.63021,-46.48769 -23.63125,-46.48771 -23.63031,-46.48812 -23.63083,-46.48898 -23.62901)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-ana-maria';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Bela Vista', 'jardim-bela-vista', 'sp-santo-andre-jardim-bela-vista', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-bela-vista' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53269 -23.66158,-46.53164 -23.66199,-46.53211 -23.66378,-46.53145 -23.66421,-46.53191 -23.66655,-46.53586 -23.66788,-46.53943 -23.67044,-46.53971 -23.66956,-46.53897 -23.6693,-46.54089 -23.666,-46.54158 -23.66553,-46.54056 -23.66376,-46.54114 -23.66265,-46.54082 -23.66155,-46.54251 -23.6609,-46.54252 -23.66052,-46.54006 -23.65937,-46.53934 -23.66019,-46.53869 -23.65925,-46.53541 -23.66047,-46.53546 -23.66141,-46.53439 -23.6614,-46.53441 -23.66089,-46.53365 -23.66119,-46.53328 -23.66041,-46.5323 -23.66082,-46.53269 -23.66158)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-bela-vista';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Bom Pastor', 'jardim-bom-pastor', 'sp-santo-andre-jardim-bom-pastor', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-bom-pastor' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55197 -23.68418,-46.55316 -23.6837,-46.55387 -23.6829,-46.55466 -23.68017,-46.55459 -23.67923,-46.55356 -23.67828,-46.55326 -23.67713,-46.55322 -23.67446,-46.554 -23.67165,-46.55315 -23.66927,-46.55288 -23.66945,-46.55233 -23.67078,-46.55223 -23.67225,-46.55187 -23.67246,-46.55195 -23.67362,-46.55131 -23.67563,-46.54789 -23.67639,-46.54936 -23.68112,-46.54488 -23.6829,-46.54783 -23.68449,-46.54984 -23.68474,-46.55197 -23.68418)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-bom-pastor';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Cipreste', 'jardim-cipreste', 'sp-santo-andre-jardim-cipreste', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-cipreste' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5186 -23.71788,-46.5201 -23.71675,-46.52065 -23.71568,-46.52186 -23.71472,-46.5204 -23.71151,-46.5185 -23.71024,-46.51892 -23.71095,-46.51841 -23.7112,-46.51798 -23.71291,-46.51558 -23.7135,-46.5137 -23.7132,-46.51361 -23.71174,-46.51362 -23.71106,-46.51253 -23.71064,-46.51289 -23.71179,-46.51272 -23.71346,-46.51161 -23.71384,-46.51113 -23.71463,-46.51147 -23.71617,-46.5158 -23.71556,-46.51703 -23.71445,-46.51715 -23.71626,-46.51672 -23.71778,-46.51745 -23.71942,-46.51748 -23.72165,-46.51748 -23.71982,-46.5186 -23.71788)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-cipreste';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Clube de Campo', 'jardim-clube-de-campo', 'sp-santo-andre-jardim-clube-de-campo', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-clube-de-campo' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.47836 -23.7642,-46.47889 -23.76418,-46.48142 -23.76238,-46.48106 -23.76171,-46.47944 -23.76125,-46.47628 -23.76162,-46.47555 -23.7603,-46.4765 -23.76003,-46.47651 -23.75964,-46.47606 -23.75934,-46.47534 -23.75973,-46.47511 -23.75946,-46.47559 -23.75753,-46.47508 -23.75732,-46.47223 -23.75812,-46.47135 -23.75995,-46.47068 -23.75983,-46.47106 -23.75824,-46.47074 -23.75783,-46.46899 -23.75697,-46.4672 -23.7593,-46.4673 -23.75833,-46.46685 -23.75807,-46.4657 -23.7592,-46.46351 -23.75864,-46.4612 -23.75888,-46.45953 -23.76105,-46.47423 -23.77149,-46.4758 -23.76654,-46.47453 -23.76598,-46.47159 -23.76589,-46.47073 -23.76554,-46.47053 -23.76508,-46.47168 -23.76456,-46.4767 -23.76462,-46.47836 -23.7642)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-clube-de-campo';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Cristiane', 'jardim-cristiane', 'sp-santo-andre-jardim-cristiane', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-cristiane' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5259 -23.68524,-46.52613 -23.68655,-46.52553 -23.68697,-46.526 -23.69063,-46.52635 -23.6909,-46.52592 -23.69183,-46.52699 -23.6923,-46.5297 -23.69229,-46.53394 -23.6885,-46.53675 -23.68911,-46.53885 -23.68881,-46.53926 -23.68848,-46.53628 -23.68784,-46.52926 -23.68275,-46.52863 -23.68317,-46.52736 -23.68283,-46.52574 -23.68365,-46.52595 -23.68392,-46.52541 -23.68414,-46.52559 -23.68534,-46.5259 -23.68524)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-cristiane';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim das Maravilhas', 'jardim-das-maravilhas', 'sp-santo-andre-jardim-das-maravilhas', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-das-maravilhas' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51458 -23.62315,-46.51656 -23.62464,-46.51691 -23.62421,-46.51833 -23.6253,-46.5201 -23.62548,-46.52103 -23.62395,-46.52119 -23.62284,-46.51943 -23.62098,-46.51753 -23.62169,-46.51686 -23.62126,-46.51502 -23.61951,-46.51563 -23.61942,-46.51481 -23.61831,-46.51323 -23.61892,-46.51165 -23.62161,-46.51248 -23.6222,-46.51306 -23.62165,-46.514 -23.62348,-46.51458 -23.62315)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-das-maravilhas';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim do Estádio', 'jardim-do-estadio', 'sp-santo-andre-jardim-do-estadio', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-do-estadio' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51709 -23.68977,-46.51593 -23.68915,-46.51515 -23.68767,-46.51352 -23.68897,-46.51217 -23.68743,-46.51185 -23.68761,-46.51155 -23.68903,-46.5129 -23.69078,-46.51192 -23.69213,-46.50988 -23.69355,-46.5136 -23.69571,-46.5152 -23.69815,-46.51657 -23.69984,-46.51881 -23.70108,-46.519 -23.70286,-46.51877 -23.7037,-46.51931 -23.70366,-46.52004 -23.70071,-46.51944 -23.70077,-46.5193 -23.69766,-46.52181 -23.69059,-46.51709 -23.68977)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-do-estadio';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Guarará', 'jardim-guarara', 'sp-santo-andre-jardim-guarara', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-guarara' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50911 -23.70648,-46.512 -23.70802,-46.51265 -23.70813,-46.51282 -23.70778,-46.51393 -23.70814,-46.51419 -23.70803,-46.51332 -23.70738,-46.51483 -23.70584,-46.51638 -23.70357,-46.51077 -23.7008,-46.50948 -23.70283,-46.50938 -23.70369,-46.50915 -23.70358,-46.50834 -23.70481,-46.50722 -23.70435,-46.50703 -23.7049,-46.50911 -23.70648)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-guarara';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Guaripocaba', 'jardim-guaripocaba', 'sp-santo-andre-jardim-guaripocaba', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-guaripocaba' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42887 -23.76567,-46.42791 -23.76771,-46.43014 -23.77583,-46.43232 -23.77516,-46.43698 -23.77648,-46.43685 -23.7756,-46.43746 -23.77427,-46.43695 -23.77105,-46.4376 -23.77091,-46.43781 -23.7713,-46.43838 -23.77136,-46.43994 -23.7709,-46.44078 -23.76942,-46.4406 -23.76787,-46.44018 -23.7677,-46.44018 -23.76716,-46.44125 -23.76687,-46.44022 -23.76602,-46.4397 -23.76613,-46.43868 -23.76723,-46.43701 -23.76777,-46.43305 -23.76725,-46.43247 -23.76647,-46.43133 -23.76635,-46.43031 -23.76534,-46.42887 -23.76567)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-guaripocaba';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Ipanema', 'jardim-ipanema', 'sp-santo-andre-jardim-ipanema', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-ipanema' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49913 -23.68762,-46.49891 -23.69015,-46.49787 -23.6907,-46.49766 -23.69142,-46.49824 -23.69134,-46.4983 -23.69077,-46.50172 -23.69151,-46.50164 -23.69186,-46.50259 -23.69203,-46.50261 -23.69018,-46.50322 -23.68827,-46.50287 -23.68809,-46.50294 -23.68768,-46.50374 -23.68761,-46.50635 -23.68803,-46.5065 -23.68712,-46.50697 -23.68717,-46.50549 -23.68274,-46.50527 -23.68091,-46.50473 -23.6811,-46.50293 -23.68377,-46.5019 -23.68359,-46.50197 -23.6832,-46.4997 -23.68284,-46.49936 -23.68342,-46.49913 -23.68762)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-ipanema';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Irene', 'jardim-irene', 'sp-santo-andre-jardim-irene', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-irene' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50609 -23.70863,-46.50758 -23.70941,-46.5105 -23.71176,-46.51045 -23.71227,-46.51098 -23.71277,-46.51273 -23.71327,-46.51289 -23.71179,-46.51203 -23.70942,-46.51316 -23.7079,-46.512 -23.70802,-46.50973 -23.70689,-46.50703 -23.7049,-46.50518 -23.70437,-46.50321 -23.70473,-46.50332 -23.70722,-46.50545 -23.70926,-46.50609 -23.70863)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-irene';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Itapoan', 'jardim-itapoan', 'sp-santo-andre-jardim-itapoan', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-itapoan' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48937 -23.6359,-46.48974 -23.63619,-46.49139 -23.63245,-46.49231 -23.63221,-46.49323 -23.62987,-46.49272 -23.62946,-46.49179 -23.63005,-46.49123 -23.62941,-46.491 -23.62982,-46.48898 -23.62901,-46.48812 -23.63083,-46.48771 -23.63031,-46.48769 -23.63125,-46.48697 -23.62998,-46.48662 -23.63011,-46.48786 -23.63376,-46.48702 -23.63391,-46.48657 -23.63362,-46.48669 -23.63417,-46.48697 -23.63405,-46.48854 -23.63576,-46.4887 -23.63677,-46.48937 -23.6359)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-itapoan';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Jamaica', 'jardim-jamaica', 'sp-santo-andre-jardim-jamaica', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-jamaica' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53432 -23.68339,-46.53373 -23.68047,-46.53419 -23.67855,-46.53376 -23.67833,-46.53161 -23.68085,-46.53045 -23.68167,-46.52926 -23.68275,-46.53279 -23.68544,-46.53419 -23.68415,-46.53432 -23.68339)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-jamaica';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Joaquim Eugênio de Lima', 'jardim-joaquim-eugenio-de-lima', 'sp-santo-andre-jardim-joaquim-eugenio-de-lima', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-joaquim-eugenio-de-lima' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35964 -23.74331,-46.3613 -23.74335,-46.36171 -23.74307,-46.36078 -23.74017,-46.35877 -23.73941,-46.35761 -23.73985,-46.35689 -23.73972,-46.3553 -23.73883,-46.35451 -23.73722,-46.35017 -23.73557,-46.34911 -23.73631,-46.34578 -23.73677,-46.34396 -23.73826,-46.34338 -23.73787,-46.34343 -23.73512,-46.34155 -23.73438,-46.33891 -23.73901,-46.33677 -23.73888,-46.33623 -23.75593,-46.33678 -23.75569,-46.33941 -23.75944,-46.34239 -23.7587,-46.34354 -23.75771,-46.34439 -23.7583,-46.34507 -23.75801,-46.34499 -23.7575,-46.34549 -23.75684,-46.34703 -23.75654,-46.34781 -23.75587,-46.34925 -23.75638,-46.35085 -23.75554,-46.35394 -23.75784,-46.35496 -23.75739,-46.35677 -23.75768,-46.35793 -23.75727,-46.35813 -23.75669,-46.3588 -23.75682,-46.36052 -23.75573,-46.36174 -23.75638,-46.36266 -23.75773,-46.36243 -23.75815,-46.36327 -23.75878,-46.36325 -23.75911,-46.3637 -23.75911,-46.36453 -23.75431,-46.36395 -23.75372,-46.36513 -23.75304,-46.36317 -23.75127,-46.36131 -23.7506,-46.35915 -23.74799,-46.35871 -23.74684,-46.35876 -23.74456,-46.35905 -23.74368,-46.35964 -23.74331)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-joaquim-eugenio-de-lima';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Las Vegas', 'jardim-las-vegas', 'sp-santo-andre-jardim-las-vegas', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-las-vegas' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.532 -23.70106,-46.53387 -23.69957,-46.53431 -23.69765,-46.53686 -23.69632,-46.53689 -23.69413,-46.53765 -23.69047,-46.53928 -23.68858,-46.53675 -23.68911,-46.53455 -23.68849,-46.53371 -23.68858,-46.53002 -23.69201,-46.52952 -23.69235,-46.52829 -23.69236,-46.52779 -23.69438,-46.52804 -23.69472,-46.52701 -23.69602,-46.52648 -23.69704,-46.52677 -23.69723,-46.52522 -23.69966,-46.5258 -23.70011,-46.525 -23.70172,-46.52906 -23.70345,-46.53014 -23.70164,-46.532 -23.70106)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-las-vegas';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Marek', 'jardim-marek', 'sp-santo-andre-jardim-marek', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-marek' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4917 -23.67691,-46.49191 -23.67759,-46.49324 -23.67824,-46.49244 -23.67456,-46.49306 -23.67438,-46.49295 -23.67348,-46.49367 -23.67256,-46.49591 -23.67284,-46.49631 -23.671,-46.49381 -23.67061,-46.4919 -23.67201,-46.49049 -23.67402,-46.49038 -23.67375,-46.48941 -23.67445,-46.48848 -23.67345,-46.48807 -23.67572,-46.48856 -23.67727,-46.48917 -23.67728,-46.49006 -23.67845,-46.4917 -23.67691)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-marek';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Rina', 'jardim-rina', 'sp-santo-andre-jardim-rina', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-rina' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4963 -23.64528,-46.49566 -23.64391,-46.49276 -23.64598,-46.49337 -23.6476,-46.49282 -23.64829,-46.49331 -23.64867,-46.49401 -23.6477,-46.49418 -23.64847,-46.49483 -23.64862,-46.4945 -23.64928,-46.49471 -23.64955,-46.49539 -23.64932,-46.49604 -23.64873,-46.49736 -23.64902,-46.49804 -23.64825,-46.49818 -23.6456,-46.4963 -23.64528)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-rina';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Santa Cristina', 'jardim-santa-cristina', 'sp-santo-andre-jardim-santa-cristina', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-santa-cristina' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51088 -23.69963,-46.5103 -23.69914,-46.50979 -23.69968,-46.51004 -23.69994,-46.50981 -23.70031,-46.5151 -23.70313,-46.51833 -23.70424,-46.51877 -23.7037,-46.519 -23.70286,-46.51881 -23.70108,-46.51591 -23.69928,-46.51443 -23.69674,-46.51321 -23.6988,-46.51278 -23.69853,-46.5118 -23.69871,-46.51088 -23.69963)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-santa-cristina';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Santo Alberto', 'jardim-santo-alberto', 'sp-santo-andre-jardim-santo-alberto', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-santo-alberto' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4948 -23.63555,-46.49745 -23.6259,-46.4952 -23.62618,-46.49466 -23.62801,-46.4942 -23.6277,-46.49359 -23.62915,-46.49231 -23.63221,-46.49139 -23.63245,-46.48974 -23.63601,-46.48976 -23.63655,-46.49147 -23.63865,-46.49454 -23.63654,-46.4948 -23.63555)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-santo-alberto';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Santo André', 'jardim-santo-andre', 'sp-santo-andre-jardim-santo-andre', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-santo-andre' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50061 -23.71122,-46.5031 -23.70667,-46.50417 -23.70039,-46.50214 -23.69998,-46.50174 -23.70275,-46.50082 -23.70249,-46.49989 -23.70144,-46.49883 -23.70232,-46.49996 -23.70363,-46.49868 -23.70359,-46.49788 -23.70423,-46.4973 -23.70543,-46.49786 -23.7055,-46.49836 -23.70637,-46.49906 -23.70613,-46.49952 -23.70707,-46.498 -23.70772,-46.49673 -23.70885,-46.4972 -23.71212,-46.50038 -23.71185,-46.50061 -23.71122)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-santo-andre';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Santo André CDHU', 'jardim-santo-andre-cdhu', 'sp-santo-andre-jardim-santo-andre-cdhu', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-santo-andre-cdhu' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4972 -23.71212,-46.49673 -23.70885,-46.498 -23.70772,-46.49952 -23.70707,-46.49906 -23.70613,-46.49836 -23.70637,-46.49786 -23.7055,-46.4973 -23.70543,-46.49755 -23.70474,-46.49868 -23.70359,-46.49996 -23.70363,-46.49883 -23.70232,-46.49989 -23.70144,-46.50082 -23.70249,-46.50174 -23.70275,-46.50211 -23.69966,-46.49973 -23.6997,-46.4997 -23.69922,-46.49576 -23.69869,-46.49499 -23.69754,-46.49355 -23.69778,-46.49325 -23.69852,-46.49242 -23.69818,-46.49162 -23.69887,-46.49101 -23.69862,-46.49025 -23.69996,-46.49094 -23.70276,-46.49098 -23.70481,-46.49072 -23.70562,-46.48906 -23.70679,-46.4912 -23.70781,-46.49175 -23.70897,-46.48981 -23.71139,-46.49028 -23.71194,-46.49039 -23.71341,-46.49115 -23.71435,-46.49352 -23.71568,-46.49682 -23.71495,-46.49785 -23.71411,-46.49937 -23.71339,-46.50005 -23.7136,-46.50042 -23.71311,-46.50038 -23.71185,-46.4972 -23.71212)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-santo-andre-cdhu';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Santo Antônio', 'jardim-santo-antonio', 'sp-santo-andre-jardim-santo-antonio', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-santo-antonio' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51768 -23.6268,-46.51595 -23.62811,-46.51565 -23.6292,-46.52271 -23.63311,-46.52779 -23.63124,-46.52711 -23.6294,-46.52676 -23.62815,-46.52468 -23.62475,-46.5242 -23.62274,-46.52115 -23.6234,-46.51947 -23.62649,-46.51768 -23.6268)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-santo-antonio';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Stella', 'jardim-stella', 'sp-santo-andre-jardim-stella', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-stella' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53944 -23.68758,-46.54143 -23.68573,-46.54459 -23.68386,-46.54704 -23.68429,-46.5458 -23.68326,-46.5436 -23.6825,-46.54137 -23.6811,-46.53903 -23.67956,-46.53649 -23.67684,-46.53466 -23.67768,-46.53414 -23.67867,-46.53373 -23.68047,-46.53436 -23.68301,-46.53426 -23.68398,-46.53279 -23.68544,-46.53628 -23.68784,-46.53907 -23.68842,-46.53944 -23.68758)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-stella';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Telles de Menezes', 'jardim-telles-de-menezes', 'sp-santo-andre-jardim-telles-de-menezes', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-telles-de-menezes' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51129 -23.69913,-46.51266 -23.69854,-46.51321 -23.6988,-46.51443 -23.69674,-46.5134 -23.69557,-46.50964 -23.69354,-46.50868 -23.69295,-46.50821 -23.69329,-46.50689 -23.69272,-46.50594 -23.69834,-46.50981 -23.70031,-46.51004 -23.69994,-46.50979 -23.69968,-46.5103 -23.69914,-46.51088 -23.69963,-46.51129 -23.69913)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-telles-de-menezes';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Utinga', 'jardim-utinga', 'sp-santo-andre-jardim-utinga', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-utinga' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51563 -23.61942,-46.51502 -23.61951,-46.51753 -23.62169,-46.51943 -23.62098,-46.52119 -23.62284,-46.52115 -23.6234,-46.5242 -23.62274,-46.5227 -23.61851,-46.52216 -23.61566,-46.52286 -23.61386,-46.52147 -23.61395,-46.52073 -23.61519,-46.51832 -23.61613,-46.51741 -23.6176,-46.51597 -23.61825,-46.51481 -23.61831,-46.51563 -23.61942)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-utinga';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Jardim Vila Rica', 'jardim-vila-rica', 'sp-santo-andre-jardim-vila-rica', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'jardim-vila-rica' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50414 -23.7141,-46.50479 -23.71259,-46.50145 -23.7097,-46.50038 -23.71185,-46.50042 -23.71311,-46.50198 -23.7141,-46.50341 -23.71574,-46.50533 -23.71628,-46.50485 -23.71467,-46.50436 -23.71508,-46.50392 -23.71429,-46.50414 -23.7141)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'jardim-vila-rica';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Miami / Riviera', 'miami-riviera', 'sp-santo-andre-miami-riviera', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'miami-riviera' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49632 -23.74721,-46.49745 -23.74673,-46.49783 -23.74703,-46.49912 -23.74614,-46.50011 -23.74594,-46.49984 -23.74531,-46.49895 -23.7454,-46.4987 -23.74471,-46.49819 -23.74453,-46.49792 -23.74493,-46.49748 -23.7447,-46.49739 -23.744,-46.49636 -23.743,-46.49656 -23.74193,-46.49706 -23.74157,-46.49844 -23.74262,-46.49925 -23.74379,-46.50031 -23.74371,-46.50064 -23.74354,-46.50013 -23.74256,-46.50179 -23.74147,-46.50268 -23.74221,-46.50318 -23.74179,-46.50338 -23.74109,-46.5027 -23.74121,-46.50238 -23.74073,-46.50355 -23.73978,-46.50215 -23.73973,-46.50005 -23.73853,-46.49852 -23.7381,-46.4981 -23.73748,-46.49819 -23.73671,-46.49643 -23.73592,-46.49671 -23.73541,-46.49562 -23.73563,-46.49422 -23.73511,-46.49348 -23.73438,-46.49289 -23.73435,-46.4931 -23.73396,-46.49273 -23.73259,-46.49198 -23.73134,-46.49351 -23.73029,-46.49451 -23.73045,-46.49345 -23.72946,-46.49161 -23.73014,-46.49104 -23.72988,-46.49064 -23.73017,-46.49083 -23.73113,-46.49124 -23.73268,-46.49121 -23.7348,-46.49077 -23.73512,-46.49068 -23.73581,-46.49142 -23.73552,-46.49057 -23.73668,-46.49036 -23.73762,-46.48828 -23.73913,-46.48924 -23.73924,-46.48878 -23.73978,-46.48866 -23.74172,-46.4898 -23.74249,-46.49117 -23.74163,-46.49248 -23.73971,-46.49308 -23.73936,-46.49379 -23.73997,-46.49449 -23.73998,-46.49314 -23.7405,-46.49266 -23.7411,-46.49227 -23.74279,-46.49102 -23.74295,-46.48968 -23.74412,-46.48987 -23.74497,-46.49056 -23.74527,-46.48996 -23.74567,-46.49058 -23.74627,-46.49053 -23.74655,-46.48928 -23.74665,-46.48871 -23.74831,-46.48988 -23.74908,-46.48904 -23.74935,-46.48886 -23.75008,-46.48915 -23.75042,-46.49131 -23.74957,-46.49188 -23.74984,-46.49113 -23.75037,-46.49118 -23.75093,-46.49298 -23.75126,-46.49368 -23.75107,-46.49466 -23.7502,-46.49558 -23.7479,-46.49632 -23.74721)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'miami-riviera';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Novo Homero Thon', 'novo-homero-thon', 'sp-santo-andre-novo-homero-thon', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'novo-homero-thon' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50079 -23.66556,-46.50424 -23.66338,-46.50779 -23.6645,-46.50949 -23.66422,-46.5122 -23.66303,-46.5145 -23.66448,-46.51475 -23.66253,-46.51577 -23.6626,-46.51722 -23.66028,-46.52141 -23.65649,-46.52113 -23.65606,-46.51895 -23.65685,-46.50212 -23.66083,-46.49941 -23.66089,-46.49726 -23.6604,-46.49721 -23.6608,-46.49724 -23.66106,-46.49337 -23.65996,-46.4927 -23.66018,-46.49257 -23.66095,-46.48974 -23.66198,-46.48931 -23.6639,-46.4902 -23.66379,-46.49017 -23.66456,-46.494 -23.66581,-46.49743 -23.66597,-46.49713 -23.66822,-46.50079 -23.66556)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'novo-homero-thon';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Paraíso', 'paraiso', 'sp-santo-andre-paraiso', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'paraiso' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53376 -23.67833,-46.53419 -23.67855,-46.53543 -23.67714,-46.53699 -23.67683,-46.53645 -23.67534,-46.53657 -23.6726,-46.53575 -23.67101,-46.53471 -23.67,-46.53272 -23.66828,-46.53129 -23.67157,-46.53067 -23.67184,-46.53077 -23.67206,-46.53043 -23.67193,-46.52648 -23.67563,-46.53094 -23.68135,-46.53376 -23.67833)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'paraiso';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Paranapiacaba', 'paranapiacaba', 'sp-santo-andre-paranapiacaba', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'paranapiacaba' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.2989 -23.77427,-46.29754 -23.7756,-46.29688 -23.77531,-46.29609 -23.77625,-46.29673 -23.77887,-46.29811 -23.77939,-46.29877 -23.7813,-46.30022 -23.78097,-46.30164 -23.78163,-46.30136 -23.78175,-46.30335 -23.78206,-46.3042 -23.78191,-46.30458 -23.78049,-46.30889 -23.78414,-46.30986 -23.7854,-46.31428 -23.7817,-46.3108 -23.78202,-46.31087 -23.78082,-46.30665 -23.77932,-46.30712 -23.77879,-46.30758 -23.77559,-46.30703 -23.7751,-46.30702 -23.77442,-46.30764 -23.77332,-46.30581 -23.77281,-46.30449 -23.77286,-46.30343 -23.77332,-46.30238 -23.77452,-46.30063 -23.77462,-46.29997 -23.77368,-46.2989 -23.77427)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'paranapiacaba';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque América', 'parque-america', 'sp-santo-andre-parque-america', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'parque-america' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.40973 -23.77316,-46.41338 -23.77241,-46.41532 -23.77098,-46.41542 -23.76929,-46.41468 -23.7692,-46.41192 -23.77004,-46.4073 -23.76977,-46.40408 -23.76806,-46.40025 -23.76764,-46.40041 -23.78441,-46.4152 -23.78517,-46.41604 -23.78306,-46.41536 -23.78049,-46.41034 -23.77614,-46.40964 -23.77463,-46.40973 -23.77316)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-america';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Capuava', 'parque-capuava', 'sp-santo-andre-parque-capuava', true, 48)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'parque-capuava' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49329 -23.6518,-46.49393 -23.65159,-46.49579 -23.64959,-46.49692 -23.64893,-46.49604 -23.64873,-46.49471 -23.64955,-46.49449 -23.64921,-46.49483 -23.64862,-46.49418 -23.64847,-46.49401 -23.6477,-46.49331 -23.64867,-46.49282 -23.64829,-46.49337 -23.6476,-46.49276 -23.64598,-46.49566 -23.64391,-46.49328 -23.64108,-46.49192 -23.64108,-46.49149 -23.63967,-46.49288 -23.63837,-46.49185 -23.63831,-46.49147 -23.63865,-46.49008 -23.637,-46.48937 -23.6359,-46.4887 -23.63677,-46.48854 -23.63576,-46.48697 -23.63405,-46.48669 -23.63417,-46.4865 -23.63736,-46.48867 -23.64448,-46.48901 -23.65002,-46.49166 -23.65078,-46.49291 -23.65197,-46.49329 -23.6518)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-capuava';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque das Garças', 'parque-das-garcas', 'sp-santo-andre-parque-das-garcas', true, 49)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'parque-das-garcas' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.43099 -23.78857,-46.43113 -23.7894,-46.43228 -23.79086,-46.43281 -23.79269,-46.43296 -23.79448,-46.43247 -23.79617,-46.43408 -23.79737,-46.43493 -23.79733,-46.43738 -23.80013,-46.43894 -23.80045,-46.44183 -23.79998,-46.44151 -23.79978,-46.44332 -23.79793,-46.44439 -23.79716,-46.44509 -23.79753,-46.44542 -23.79674,-46.44596 -23.79682,-46.44635 -23.79595,-46.44688 -23.79603,-46.44543 -23.7945,-46.44291 -23.79404,-46.44173 -23.79447,-46.44053 -23.79549,-46.43964 -23.79587,-46.43879 -23.79579,-46.44025 -23.79457,-46.44081 -23.79385,-46.44085 -23.79312,-46.44159 -23.79248,-46.44363 -23.79145,-46.44434 -23.79169,-46.44521 -23.79128,-46.44574 -23.79194,-46.44691 -23.79187,-46.44747 -23.79083,-46.44795 -23.79107,-46.44782 -23.7918,-46.44825 -23.79201,-46.44967 -23.79099,-46.44999 -23.79152,-46.45013 -23.7908,-46.44992 -23.78906,-46.45178 -23.78808,-46.45156 -23.78764,-46.45078 -23.78744,-46.45002 -23.7882,-46.44989 -23.78761,-46.44947 -23.78751,-46.44874 -23.78866,-46.44791 -23.78809,-46.44729 -23.78861,-46.44606 -23.7888,-46.44559 -23.78859,-46.44578 -23.78787,-46.44552 -23.78761,-46.44498 -23.78874,-46.44371 -23.7887,-46.44329 -23.78956,-46.44246 -23.78895,-46.44184 -23.78978,-46.44087 -23.78951,-46.44091 -23.78912,-46.44049 -23.78881,-46.44079 -23.78799,-46.44047 -23.7878,-46.43968 -23.78821,-46.43977 -23.78931,-46.43923 -23.78972,-46.43712 -23.78822,-46.43667 -23.78843,-46.43764 -23.78741,-46.43768 -23.78682,-46.43648 -23.78619,-46.43609 -23.78545,-46.4346 -23.786,-46.43347 -23.78581,-46.43154 -23.78614,-46.43099 -23.78857)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-das-garcas';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque das Nações', 'parque-das-nacoes', 'sp-santo-andre-parque-das-nacoes', true, 50)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'parque-das-nacoes' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52252 -23.64076,-46.52892 -23.63883,-46.52874 -23.63804,-46.52952 -23.63718,-46.52986 -23.63286,-46.52917 -23.63096,-46.52375 -23.63258,-46.52102 -23.63447,-46.51926 -23.63429,-46.51739 -23.63484,-46.51589 -23.63494,-46.51244 -23.63392,-46.51292 -23.63513,-46.51348 -23.63553,-46.51215 -23.63707,-46.51139 -23.63674,-46.51001 -23.63806,-46.51237 -23.64102,-46.51301 -23.64071,-46.51544 -23.64062,-46.51934 -23.64159,-46.52252 -23.64076)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-das-nacoes';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque do Pedroso', 'parque-do-pedroso', 'sp-santo-andre-parque-do-pedroso', true, 51)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'parque-do-pedroso' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50005 -23.7136,-46.49937 -23.71339,-46.49682 -23.71495,-46.49312 -23.71567,-46.49115 -23.71435,-46.49039 -23.71341,-46.49028 -23.71194,-46.48981 -23.71139,-46.48375 -23.71123,-46.48471 -23.71332,-46.48419 -23.71456,-46.48431 -23.71503,-46.48535 -23.71575,-46.48531 -23.71705,-46.48701 -23.71957,-46.48835 -23.71988,-46.48956 -23.72172,-46.48961 -23.72257,-46.48999 -23.72225,-46.49008 -23.72032,-46.49071 -23.72064,-46.49038 -23.7225,-46.48979 -23.72371,-46.48939 -23.72357,-46.48965 -23.72415,-46.48901 -23.72482,-46.48972 -23.7247,-46.49042 -23.7252,-46.48843 -23.7261,-46.48702 -23.72853,-46.48738 -23.72977,-46.48792 -23.72997,-46.48842 -23.73084,-46.48842 -23.73137,-46.48797 -23.73177,-46.48813 -23.73302,-46.48869 -23.73313,-46.48896 -23.73362,-46.48772 -23.73437,-46.48721 -23.73727,-46.48907 -23.73645,-46.48952 -23.73676,-46.48861 -23.73727,-46.48828 -23.73913,-46.49036 -23.73762,-46.49057 -23.73668,-46.49142 -23.73552,-46.49068 -23.73581,-46.49077 -23.73512,-46.49121 -23.7348,-46.49124 -23.73268,-46.49064 -23.73017,-46.49345 -23.72946,-46.49451 -23.73045,-46.49351 -23.73029,-46.49198 -23.73134,-46.49273 -23.73259,-46.4931 -23.73396,-46.49289 -23.73435,-46.49348 -23.73438,-46.49422 -23.73511,-46.49562 -23.73563,-46.49671 -23.73541,-46.49643 -23.73592,-46.49819 -23.73671,-46.4981 -23.73748,-46.49852 -23.7381,-46.50005 -23.73853,-46.50215 -23.73973,-46.50355 -23.73978,-46.50238 -23.74073,-46.5027 -23.74121,-46.50338 -23.74109,-46.50277 -23.74219,-46.50179 -23.74147,-46.50013 -23.74256,-46.50064 -23.74354,-46.50031 -23.74371,-46.49925 -23.74379,-46.49844 -23.74262,-46.49706 -23.74157,-46.49656 -23.74193,-46.49636 -23.743,-46.49706 -23.74354,-46.49778 -23.74491,-46.49819 -23.74453,-46.4987 -23.74471,-46.49895 -23.7454,-46.49984 -23.74531,-46.50011 -23.74594,-46.50096 -23.74627,-46.50186 -23.74583,-46.50232 -23.74501,-46.50401 -23.74479,-46.50551 -23.74415,-46.5062 -23.7434,-46.50673 -23.74339,-46.50753 -23.74516,-46.50931 -23.74664,-46.51133 -23.74757,-46.51216 -23.74761,-46.51355 -23.74678,-46.51455 -23.74763,-46.51836 -23.74814,-46.51906 -23.74917,-46.52121 -23.74909,-46.52266 -23.75009,-46.52483 -23.74987,-46.52624 -23.74892,-46.52792 -23.74839,-46.52756 -23.74708,-46.52644 -23.74589,-46.52556 -23.74563,-46.52305 -23.74609,-46.52111 -23.74582,-46.51955 -23.74477,-46.51754 -23.7422,-46.51848 -23.74003,-46.51775 -23.7377,-46.51943 -23.7358,-46.52031 -23.73534,-46.52033 -23.73485,-46.51957 -23.73316,-46.51784 -23.73116,-46.51688 -23.72781,-46.51695 -23.72672,-46.51449 -23.72705,-46.5142 -23.72636,-46.51222 -23.72552,-46.51193 -23.72176,-46.51077 -23.71989,-46.51199 -23.71886,-46.5113 -23.71905,-46.5105 -23.71842,-46.50932 -23.71873,-46.50843 -23.71997,-46.50771 -23.7201,-46.50672 -23.71753,-46.50614 -23.7175,-46.50664 -23.71593,-46.50521 -23.71631,-46.50341 -23.71574,-46.50195 -23.71408,-46.50032 -23.71328,-46.50005 -23.7136)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-do-pedroso';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Erasmo Assunção', 'parque-erasmo-assuncao', 'sp-santo-andre-parque-erasmo-assuncao', true, 52)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'parque-erasmo-assuncao' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49941 -23.64565,-46.50239 -23.64555,-46.50564 -23.64309,-46.507 -23.64088,-46.50821 -23.64065,-46.50846 -23.63966,-46.51028 -23.6378,-46.50816 -23.63629,-46.50703 -23.63593,-46.50293 -23.63472,-46.50259 -23.63612,-46.49995 -23.63959,-46.49723 -23.6416,-46.49566 -23.64391,-46.4963 -23.64528,-46.49818 -23.6456,-46.49814 -23.64768,-46.49861 -23.64611,-46.49892 -23.64563,-46.49941 -23.64565)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-erasmo-assuncao';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Gerassi', 'parque-gerassi', 'sp-santo-andre-parque-gerassi', true, 53)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'parque-gerassi' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49493 -23.68267,-46.4958 -23.68256,-46.49617 -23.68131,-46.49819 -23.67815,-46.49675 -23.67665,-46.4969 -23.67741,-46.49598 -23.67914,-46.4947 -23.67923,-46.49452 -23.6783,-46.49255 -23.67791,-46.49182 -23.67749,-46.4917 -23.67691,-46.49006 -23.67845,-46.49175 -23.68219,-46.49298 -23.68292,-46.49493 -23.68267)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-gerassi';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Jaçatuba', 'parque-jacatuba', 'sp-santo-andre-parque-jacatuba', true, 54)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'parque-jacatuba' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51341 -23.64584,-46.51291 -23.6453,-46.51156 -23.64756,-46.51072 -23.64689,-46.51029 -23.64775,-46.51106 -23.6523,-46.51294 -23.65196,-46.51851 -23.65254,-46.52023 -23.65231,-46.5213 -23.65181,-46.52543 -23.64851,-46.52492 -23.64748,-46.52214 -23.64727,-46.51994 -23.64819,-46.51835 -23.64736,-46.51553 -23.6477,-46.51341 -23.64584)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-jacatuba';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque João Ramalho', 'parque-joao-ramalho', 'sp-santo-andre-parque-joao-ramalho', true, 55)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'parque-joao-ramalho' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49828 -23.6494,-46.49926 -23.65066,-46.50174 -23.64981,-46.50186 -23.65073,-46.50243 -23.65056,-46.5024 -23.65091,-46.49947 -23.6518,-46.50077 -23.65203,-46.50403 -23.65085,-46.50616 -23.65046,-46.50766 -23.65272,-46.50849 -23.65338,-46.51108 -23.6521,-46.51012 -23.64588,-46.50927 -23.64503,-46.50858 -23.64427,-46.50784 -23.64194,-46.50905 -23.64195,-46.50817 -23.64069,-46.50718 -23.64076,-46.50564 -23.64309,-46.50239 -23.64555,-46.49892 -23.64563,-46.49804 -23.64825,-46.49735 -23.64888,-46.49828 -23.6494)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-joao-ramalho';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Marajoara', 'parque-marajoara', 'sp-santo-andre-parque-marajoara', true, 56)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'parque-marajoara' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49078 -23.67359,-46.4919 -23.67201,-46.49345 -23.67077,-46.49631 -23.671,-46.49743 -23.66597,-46.494 -23.66581,-46.49017 -23.66456,-46.4902 -23.66379,-46.48931 -23.6639,-46.48889 -23.66445,-46.48694 -23.66515,-46.48651 -23.66593,-46.48543 -23.66759,-46.48516 -23.6694,-46.48424 -23.67016,-46.48299 -23.67044,-46.48227 -23.67113,-46.4905 -23.67056,-46.4887 -23.67189,-46.49049 -23.67402,-46.49078 -23.67359)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-marajoara';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Novo Oratório', 'parque-novo-oratorio', 'sp-santo-andre-parque-novo-oratorio', true, 57)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'parque-novo-oratorio' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49995 -23.63959,-46.50275 -23.63579,-46.50299 -23.6324,-46.50365 -23.63052,-46.50365 -23.62701,-46.50475 -23.62559,-46.50272 -23.62542,-46.50014 -23.62382,-46.49862 -23.62382,-46.4977 -23.62484,-46.49573 -23.62434,-46.49593 -23.62614,-46.49745 -23.6259,-46.49454 -23.63654,-46.49185 -23.63831,-46.49288 -23.63837,-46.49149 -23.63967,-46.49192 -23.64108,-46.49328 -23.64108,-46.49566 -23.64391,-46.49747 -23.64135,-46.49995 -23.63959)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-novo-oratorio';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Oratório', 'parque-oratorio', 'sp-santo-andre-parque-oratorio', true, 58)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'parque-oratorio' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50365 -23.62701,-46.50377 -23.62932,-46.50299 -23.6324,-46.50293 -23.63472,-46.50816 -23.63629,-46.51028 -23.6378,-46.51139 -23.63674,-46.51215 -23.63707,-46.51348 -23.63553,-46.51292 -23.63513,-46.51244 -23.63392,-46.5117 -23.63354,-46.51161 -23.62937,-46.51147 -23.62613,-46.50985 -23.62374,-46.50623 -23.62578,-46.5046 -23.62567,-46.50365 -23.62701)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-oratorio';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Represa Billings II', 'parque-represa-billings-ii', 'sp-santo-andre-parque-represa-billings-ii', true, 59)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'parque-represa-billings-ii' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45844 -23.76027,-46.45953 -23.76105,-46.4612 -23.75888,-46.46351 -23.75864,-46.4657 -23.7592,-46.46685 -23.75807,-46.46477 -23.75833,-46.46271 -23.75808,-46.46337 -23.75739,-46.46398 -23.7573,-46.4659 -23.75777,-46.46715 -23.75636,-46.46697 -23.75547,-46.46514 -23.75478,-46.46557 -23.75435,-46.46685 -23.75433,-46.46653 -23.75331,-46.46575 -23.75256,-46.45844 -23.76027)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-represa-billings-ii';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Represa Billings III', 'parque-represa-billings-iii', 'sp-santo-andre-parque-represa-billings-iii', true, 60)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'parque-represa-billings-iii' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.46842 -23.77683,-46.46886 -23.77598,-46.47023 -23.77519,-46.47192 -23.77275,-46.47378 -23.7723,-46.47423 -23.77149,-46.46377 -23.76405,-46.46319 -23.76507,-46.46332 -23.76714,-46.46288 -23.76764,-46.4602 -23.7681,-46.46019 -23.7695,-46.4598 -23.76993,-46.46054 -23.77085,-46.46085 -23.77276,-46.46192 -23.77306,-46.46027 -23.77534,-46.4618 -23.7763,-46.46213 -23.77827,-46.46252 -23.7785,-46.46383 -23.77802,-46.46457 -23.77896,-46.46559 -23.77816,-46.46778 -23.77752,-46.46842 -23.77683)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-represa-billings-iii';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Parque Rio Grande', 'parque-rio-grande', 'sp-santo-andre-parque-rio-grande', true, 61)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'parque-rio-grande' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.42679 -23.77275,-46.42589 -23.77406,-46.42494 -23.7735,-46.4243 -23.77224,-46.42289 -23.77308,-46.42171 -23.77166,-46.4211 -23.77146,-46.42031 -23.77162,-46.41941 -23.77295,-46.41875 -23.77293,-46.41732 -23.77203,-46.41582 -23.7731,-46.41532 -23.77098,-46.41338 -23.77241,-46.40973 -23.77316,-46.40964 -23.77463,-46.41034 -23.77614,-46.41536 -23.78049,-46.41604 -23.78306,-46.41565 -23.78441,-46.41601 -23.78476,-46.41702 -23.78471,-46.41839 -23.7841,-46.41895 -23.78418,-46.4189 -23.78371,-46.41932 -23.7839,-46.41919 -23.78341,-46.42184 -23.78325,-46.42149 -23.78244,-46.42196 -23.78137,-46.42255 -23.78225,-46.42389 -23.78219,-46.42497 -23.78274,-46.42514 -23.78325,-46.42669 -23.7822,-46.42728 -23.7806,-46.42862 -23.78079,-46.4289 -23.78177,-46.43007 -23.78185,-46.43068 -23.7809,-46.43119 -23.78078,-46.43171 -23.77956,-46.43232 -23.77516,-46.43014 -23.77583,-46.42791 -23.76771,-46.42638 -23.76832,-46.42537 -23.7694,-46.42581 -23.77038,-46.42705 -23.77155,-46.42679 -23.77275)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'parque-rio-grande';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Pinheirinho', 'pinheirinho', 'sp-santo-andre-pinheirinho', true, 62)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'pinheirinho' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54197 -23.67795,-46.54377 -23.67692,-46.54174 -23.67413,-46.54002 -23.6741,-46.53747 -23.67639,-46.53649 -23.67684,-46.53912 -23.67963,-46.54197 -23.67795)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'pinheirinho';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Pólo Petroquímico de Capuava', 'polo-petroquimico-de-capuava', 'sp-santo-andre-polo-petroquimico-de-capuava', true, 63)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'polo-petroquimico-de-capuava' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.4832 -23.62712,-46.48286 -23.62801,-46.48281 -23.6302,-46.48405 -23.63219,-46.48635 -23.6401,-46.4842 -23.64371,-46.48345 -23.646,-46.48149 -23.64827,-46.48242 -23.6495,-46.48329 -23.6492,-46.48483 -23.64947,-46.48657 -23.6488,-46.48749 -23.64918,-46.48901 -23.65002,-46.48867 -23.64448,-46.48644 -23.63674,-46.48657 -23.63362,-46.48702 -23.63391,-46.48786 -23.63376,-46.48662 -23.63011,-46.48697 -23.62998,-46.48633 -23.62657,-46.48684 -23.62481,-46.48467 -23.62468,-46.48364 -23.62575,-46.4832 -23.62712)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'polo-petroquimico-de-capuava';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Recreio da Borda do Campo', 'recreio-da-borda-do-campo', 'sp-santo-andre-recreio-da-borda-do-campo', true, 64)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'recreio-da-borda-do-campo' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48204 -23.73562,-46.48304 -23.73567,-46.48556 -23.73144,-46.486 -23.73127,-46.4881 -23.72648,-46.49042 -23.7252,-46.48972 -23.7247,-46.48901 -23.72482,-46.48965 -23.72415,-46.48939 -23.72357,-46.48979 -23.72371,-46.49038 -23.7225,-46.49071 -23.72064,-46.49008 -23.72032,-46.48999 -23.72225,-46.48961 -23.72257,-46.48956 -23.72172,-46.48835 -23.71988,-46.48701 -23.71957,-46.48531 -23.71705,-46.48535 -23.71575,-46.48431 -23.71503,-46.48419 -23.71456,-46.48471 -23.71332,-46.48375 -23.71123,-46.48312 -23.71192,-46.48326 -23.71431,-46.48355 -23.71553,-46.48334 -23.71619,-46.48137 -23.71816,-46.4806 -23.71848,-46.47877 -23.72342,-46.47078 -23.73448,-46.47054 -23.7355,-46.47016 -23.73551,-46.46987 -23.73664,-46.47139 -23.73797,-46.4715 -23.73905,-46.46871 -23.74019,-46.46732 -23.74148,-46.46949 -23.74109,-46.46936 -23.74149,-46.46805 -23.74233,-46.46799 -23.74296,-46.46714 -23.74354,-46.46704 -23.74426,-46.4681 -23.74673,-46.46928 -23.74817,-46.46943 -23.74931,-46.47012 -23.74976,-46.4711 -23.74782,-46.47255 -23.74617,-46.47313 -23.74635,-46.47204 -23.74771,-46.47176 -23.74886,-46.47253 -23.74983,-46.47535 -23.74694,-46.4762 -23.74506,-46.48244 -23.7364,-46.48204 -23.73562)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'recreio-da-borda-do-campo';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Rio Bonito', 'rio-bonito', 'sp-santo-andre-rio-bonito', true, 65)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'rio-bonito' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32588 -23.7536,-46.3243 -23.75554,-46.3215 -23.75783,-46.32001 -23.76119,-46.32054 -23.76271,-46.31978 -23.76499,-46.31975 -23.76465,-46.31921 -23.76461,-46.31718 -23.7651,-46.31688 -23.76424,-46.31563 -23.76345,-46.31428 -23.76331,-46.3112 -23.76377,-46.31059 -23.76442,-46.31146 -23.76518,-46.31156 -23.76577,-46.31103 -23.76592,-46.31033 -23.76548,-46.30573 -23.76986,-46.30552 -23.76966,-46.30511 -23.77026,-46.30633 -23.77113,-46.30774 -23.77315,-46.30702 -23.77442,-46.30703 -23.7751,-46.30757 -23.77553,-46.3073 -23.77689,-46.31501 -23.77317,-46.31971 -23.77317,-46.32216 -23.77435,-46.32326 -23.77445,-46.33703 -23.77096,-46.34078 -23.7694,-46.34278 -23.76902,-46.34223 -23.76728,-46.34155 -23.76697,-46.34106 -23.76596,-46.33907 -23.76368,-46.33999 -23.76128,-46.33878 -23.76058,-46.33878 -23.76011,-46.33941 -23.75944,-46.33678 -23.75569,-46.33623 -23.75593,-46.33633 -23.754,-46.33565 -23.75416,-46.3356 -23.75331,-46.33279 -23.75227,-46.33163 -23.75252,-46.33113 -23.75325,-46.33137 -23.75344,-46.32588 -23.7536)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'rio-bonito';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Rio Grande', 'rio-grande', 'sp-santo-andre-rio-grande', true, 66)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'rio-grande' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.30511 -23.77026,-46.31033 -23.76548,-46.31103 -23.76592,-46.31156 -23.76577,-46.31146 -23.76518,-46.31059 -23.76442,-46.3112 -23.76377,-46.31428 -23.76331,-46.31563 -23.76345,-46.31688 -23.76424,-46.31718 -23.7651,-46.31921 -23.76461,-46.31975 -23.76465,-46.31978 -23.76499,-46.32054 -23.76271,-46.32001 -23.76119,-46.3215 -23.75783,-46.3243 -23.75554,-46.32588 -23.7536,-46.32536 -23.75243,-46.32258 -23.75003,-46.32076 -23.74975,-46.32029 -23.74882,-46.32046 -23.74796,-46.31868 -23.74503,-46.31558 -23.74446,-46.31335 -23.7455,-46.3122 -23.74731,-46.31046 -23.74742,-46.30865 -23.74832,-46.30657 -23.74781,-46.30614 -23.748,-46.30415 -23.74915,-46.3024 -23.75124,-46.30031 -23.7508,-46.29851 -23.75102,-46.29736 -23.74924,-46.2967 -23.74872,-46.29544 -23.7485,-46.29391 -23.74925,-46.29294 -23.75105,-46.29121 -23.75207,-46.28955 -23.75409,-46.288 -23.75481,-46.28574 -23.75805,-46.28528 -23.76059,-46.28549 -23.76293,-46.28509 -23.76354,-46.28349 -23.76452,-46.28382 -23.76608,-46.28348 -23.76693,-46.27885 -23.76987,-46.27839 -23.77031,-46.2787 -23.77079,-46.28111 -23.77336,-46.28351 -23.77531,-46.28457 -23.77673,-46.2872 -23.77802,-46.28887 -23.77969,-46.29133 -23.78121,-46.29384 -23.7837,-46.29666 -23.78775,-46.29797 -23.78814,-46.29905 -23.78693,-46.30061 -23.78714,-46.30328 -23.78835,-46.3049 -23.79,-46.30986 -23.7854,-46.30889 -23.78414,-46.30458 -23.78049,-46.3042 -23.78191,-46.30335 -23.78206,-46.30136 -23.78175,-46.30164 -23.78163,-46.30022 -23.78097,-46.29877 -23.7813,-46.29811 -23.77939,-46.29673 -23.77887,-46.29609 -23.77625,-46.29688 -23.77531,-46.29754 -23.7756,-46.29997 -23.77368,-46.30063 -23.77462,-46.30238 -23.77452,-46.30343 -23.77332,-46.30449 -23.77286,-46.30581 -23.77281,-46.30764 -23.77332,-46.30633 -23.77113,-46.30511 -23.77026)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'rio-grande';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Rio Mogi', 'rio-mogi', 'sp-santo-andre-rio-mogi', true, 67)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'rio-mogi' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.31428 -23.7817,-46.3049 -23.79,-46.30893 -23.79364,-46.30877 -23.79469,-46.31066 -23.79658,-46.31182 -23.79709,-46.31432 -23.7993,-46.31569 -23.80064,-46.31632 -23.80184,-46.31934 -23.80236,-46.32029 -23.8031,-46.32029 -23.78519,-46.3234 -23.78538,-46.32496 -23.78471,-46.32527 -23.78423,-46.3268 -23.78403,-46.32755 -23.78334,-46.32869 -23.78344,-46.32943 -23.78238,-46.33133 -23.78212,-46.33178 -23.78126,-46.33556 -23.78125,-46.33872 -23.78172,-46.34324 -23.78453,-46.34517 -23.78746,-46.34841 -23.78783,-46.34917 -23.78716,-46.35363 -23.78848,-46.35357 -23.79051,-46.35444 -23.79147,-46.3558 -23.79134,-46.3564 -23.7906,-46.35866 -23.79215,-46.35995 -23.79203,-46.36107 -23.79247,-46.36239 -23.7912,-46.36743 -23.79249,-46.36856 -23.79211,-46.36912 -23.79133,-46.37053 -23.79105,-46.37209 -23.7897,-46.37246 -23.78977,-46.37281 -23.79073,-46.37437 -23.79165,-46.37601 -23.79327,-46.37707 -23.79359,-46.37712 -23.79503,-46.37454 -23.79462,-46.37367 -23.79489,-46.37333 -23.79555,-46.37496 -23.79826,-46.37546 -23.80013,-46.37677 -23.8017,-46.37778 -23.8044,-46.38068 -23.80611,-46.38082 -23.8068,-46.38166 -23.80767,-46.38231 -23.80752,-46.38251 -23.80889,-46.3834 -23.80964,-46.38507 -23.80976,-46.38629 -23.80928,-46.38921 -23.80984,-46.39303 -23.81243,-46.39299 -23.81183,-46.39143 -23.80992,-46.39126 -23.80263,-46.39079 -23.80019,-46.39015 -23.79979,-46.38774 -23.79955,-46.38708 -23.79779,-46.38947 -23.79562,-46.38963 -23.7949,-46.38905 -23.79427,-46.38618 -23.79439,-46.38497 -23.79318,-46.38682 -23.79066,-46.3868 -23.78988,-46.3855 -23.78872,-46.38469 -23.78738,-46.38553 -23.78533,-46.38509 -23.78452,-46.38462 -23.78019,-46.38131 -23.77948,-46.38176 -23.77768,-46.38079 -23.77738,-46.38004 -23.77821,-46.37881 -23.77872,-46.37847 -23.77958,-46.37876 -23.78096,-46.37817 -23.78201,-46.37665 -23.78221,-46.37396 -23.78018,-46.37045 -23.78244,-46.36935 -23.78221,-46.36585 -23.78271,-46.36419 -23.78242,-46.36358 -23.78195,-46.36236 -23.77994,-46.36037 -23.78042,-46.35676 -23.77942,-46.35573 -23.7797,-46.3547 -23.78177,-46.35261 -23.78027,-46.35162 -23.77547,-46.3503 -23.77354,-46.34911 -23.77349,-46.34764 -23.7751,-46.34705 -23.77433,-46.34612 -23.77455,-46.34504 -23.77393,-46.34474 -23.77329,-46.3441 -23.77349,-46.34434 -23.77463,-46.34344 -23.77476,-46.34374 -23.77438,-46.34318 -23.77306,-46.34469 -23.7722,-46.34278 -23.76902,-46.34078 -23.7694,-46.33777 -23.77076,-46.32326 -23.77445,-46.32216 -23.77435,-46.31971 -23.77317,-46.31501 -23.77317,-46.3073 -23.77689,-46.30712 -23.77879,-46.30665 -23.77932,-46.31087 -23.78082,-46.3108 -23.78202,-46.31428 -23.7817)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'rio-mogi';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Rio Pequeno', 'rio-pequeno', 'sp-santo-andre-rio-pequeno', true, 68)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'rio-pequeno' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39303 -23.81243,-46.3944 -23.81436,-46.39605 -23.81178,-46.39759 -23.81205,-46.40231 -23.81174,-46.40325 -23.81225,-46.40408 -23.81188,-46.40485 -23.81235,-46.40571 -23.81231,-46.40773 -23.81298,-46.40889 -23.81513,-46.4103 -23.81538,-46.4113 -23.81482,-46.41217 -23.8156,-46.41391 -23.81587,-46.41691 -23.81491,-46.41777 -23.81312,-46.41955 -23.81379,-46.4202 -23.81364,-46.42048 -23.81277,-46.42101 -23.81255,-46.42285 -23.81313,-46.42417 -23.8125,-46.42641 -23.81288,-46.42781 -23.81186,-46.42987 -23.81153,-46.43117 -23.81071,-46.43267 -23.80811,-46.43215 -23.80599,-46.43065 -23.8041,-46.43023 -23.80245,-46.43036 -23.80143,-46.43403 -23.80121,-46.43738 -23.80013,-46.4348 -23.79737,-46.43408 -23.79737,-46.43247 -23.79617,-46.43296 -23.79448,-46.43228 -23.79086,-46.43113 -23.7894,-46.43099 -23.78857,-46.42974 -23.78783,-46.4274 -23.78903,-46.4275 -23.79051,-46.42785 -23.79094,-46.42724 -23.79177,-46.4279 -23.79273,-46.4275 -23.79385,-46.42699 -23.79325,-46.42634 -23.79339,-46.42589 -23.79213,-46.42485 -23.79153,-46.42362 -23.79138,-46.42182 -23.79212,-46.42243 -23.79096,-46.42209 -23.79066,-46.42149 -23.79071,-46.42112 -23.79116,-46.42035 -23.79131,-46.4199 -23.79195,-46.41884 -23.79228,-46.4198 -23.79113,-46.41946 -23.78995,-46.42014 -23.78888,-46.42113 -23.78875,-46.42123 -23.78963,-46.42162 -23.78978,-46.42234 -23.78803,-46.42389 -23.78692,-46.42286 -23.78681,-46.42313 -23.78599,-46.42177 -23.78397,-46.42184 -23.78325,-46.41919 -23.78341,-46.41932 -23.7839,-46.4189 -23.78371,-46.41895 -23.78418,-46.41839 -23.7841,-46.41715 -23.78476,-46.41678 -23.7845,-46.41601 -23.78476,-46.41565 -23.78441,-46.4152 -23.78517,-46.40041 -23.78441,-46.40035 -23.78113,-46.38803 -23.78077,-46.38462 -23.78019,-46.38509 -23.78452,-46.38553 -23.78533,-46.38469 -23.78738,-46.3855 -23.78872,-46.3868 -23.78988,-46.38682 -23.79066,-46.38497 -23.79318,-46.38618 -23.79439,-46.38905 -23.79427,-46.38963 -23.7949,-46.38947 -23.79562,-46.38708 -23.79779,-46.38774 -23.79955,-46.39015 -23.79979,-46.39079 -23.80019,-46.39126 -23.80263,-46.39143 -23.80992,-46.39299 -23.81183,-46.39303 -23.81243)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'rio-pequeno';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Santa Maria', 'santa-maria', 'sp-santo-andre-santa-maria', true, 69)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'santa-maria' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55241 -23.65044,-46.55535 -23.64876,-46.55469 -23.64408,-46.55235 -23.64288,-46.55019 -23.64613,-46.54603 -23.6476,-46.54592 -23.64797,-46.54855 -23.65128,-46.54888 -23.65524,-46.54989 -23.65464,-46.55224 -23.65121,-46.55291 -23.65104,-46.55241 -23.65044)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'santa-maria';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Santa Terezinha', 'santa-terezinha', 'sp-santo-andre-santa-terezinha', true, 70)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'santa-terezinha' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53014 -23.64038,-46.52944 -23.64355,-46.53219 -23.64579,-46.53639 -23.63883,-46.53505 -23.63816,-46.53414 -23.63819,-46.53502 -23.63516,-46.53574 -23.63458,-46.53632 -23.63425,-46.53721 -23.63239,-46.52929 -23.63124,-46.52984 -23.63246,-46.52959 -23.63667,-46.52877 -23.63843,-46.53014 -23.64038)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'santa-terezinha';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Silveira', 'silveira', 'sp-santo-andre-silveira', true, 71)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'silveira' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51384 -23.6644,-46.51143 -23.66448,-46.51189 -23.66688,-46.51098 -23.66915,-46.51381 -23.67027,-46.51597 -23.67095,-46.51687 -23.67087,-46.51686 -23.66706,-46.5172 -23.66544,-46.51384 -23.6644)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'silveira';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Sítio dos Teco', 'sitio-dos-teco', 'sp-santo-andre-sitio-dos-teco', true, 72)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'sitio-dos-teco' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45396 -23.75713,-46.45844 -23.76027,-46.46575 -23.75256,-46.46428 -23.75091,-46.46296 -23.75012,-46.46111 -23.74977,-46.46139 -23.74868,-46.46111 -23.7484,-46.45783 -23.75066,-46.45716 -23.75154,-46.45692 -23.75293,-46.45796 -23.75477,-46.45791 -23.75567,-46.45731 -23.7562,-46.45396 -23.75713)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'sitio-dos-teco';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Sítio dos Vianas', 'sitio-dos-vianas', 'sp-santo-andre-sitio-dos-vianas', true, 73)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'sitio-dos-vianas' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51484 -23.70572,-46.51332 -23.70738,-46.51419 -23.70803,-46.51316 -23.7079,-46.51203 -23.70942,-46.51253 -23.71064,-46.51362 -23.71106,-46.5137 -23.7132,-46.51558 -23.7135,-46.51798 -23.71291,-46.51841 -23.7112,-46.51892 -23.71095,-46.5188 -23.71059,-46.51727 -23.70974,-46.51778 -23.70831,-46.51767 -23.70708,-46.51687 -23.7066,-46.51659 -23.70574,-46.51793 -23.70401,-46.51638 -23.70357,-46.51484 -23.70572)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'sitio-dos-vianas';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Sítio Taquaral', 'sitio-taquaral', 'sp-santo-andre-sitio-taquaral', true, 74)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'sitio-taquaral' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.45396 -23.75714,-46.45334 -23.75782,-46.45291 -23.75941,-46.45789 -23.76355,-46.45797 -23.76398,-46.457 -23.76546,-46.45701 -23.76667,-46.4576 -23.76821,-46.46021 -23.7672,-46.4602 -23.7681,-46.46278 -23.76767,-46.46346 -23.76687,-46.46319 -23.76507,-46.46377 -23.76405,-46.45396 -23.75714)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'sitio-taquaral';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Três Divisas', 'tres-divisas', 'sp-santo-andre-tres-divisas', true, 75)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'tres-divisas' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.47211 -23.72204,-46.47027 -23.7234,-46.46885 -23.72586,-46.46979 -23.72711,-46.46943 -23.72861,-46.4696 -23.73016,-46.46875 -23.73218,-46.46914 -23.73277,-46.46929 -23.73444,-46.46993 -23.73516,-46.47054 -23.7355,-46.47078 -23.73448,-46.47877 -23.72342,-46.4806 -23.71848,-46.47897 -23.7194,-46.47722 -23.71959,-46.4758 -23.71912,-46.47498 -23.71829,-46.47387 -23.72066,-46.47211 -23.72204)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'tres-divisas';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Várzea do Tamanduateí', 'varzea-do-tamanduatei', 'sp-santo-andre-varzea-do-tamanduatei', true, 76)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'varzea-do-tamanduatei' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52603 -23.65401,-46.52635 -23.65383,-46.52356 -23.65005,-46.5213 -23.65181,-46.51944 -23.6525,-46.51294 -23.65196,-46.51028 -23.65255,-46.5072 -23.65402,-46.49948 -23.65666,-46.49839 -23.65838,-46.49726 -23.6604,-46.49941 -23.66089,-46.50212 -23.66083,-46.51941 -23.65673,-46.52603 -23.65401)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'varzea-do-tamanduatei';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Alice', 'vila-alice', 'sp-santo-andre-vila-alice', true, 77)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-alice' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54114 -23.66265,-46.54056 -23.66376,-46.54158 -23.66553,-46.54367 -23.66463,-46.54703 -23.66198,-46.54604 -23.6615,-46.54426 -23.66036,-46.54253 -23.66042,-46.54251 -23.6609,-46.54082 -23.66155,-46.54114 -23.66265)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-alice';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Alpina', 'vila-alpina', 'sp-santo-andre-vila-alpina', true, 78)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-alpina' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54387 -23.65354,-46.54534 -23.654,-46.54713 -23.64938,-46.54582 -23.64801,-46.54558 -23.64814,-46.54611 -23.64931,-46.54529 -23.6507,-46.54356 -23.65117,-46.54055 -23.64981,-46.53831 -23.65401,-46.54363 -23.65415,-46.54387 -23.65354)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-alpina';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Alzira', 'vila-alzira', 'sp-santo-andre-vila-alzira', true, 79)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-alzira' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52236 -23.67286,-46.5223 -23.67235,-46.52284 -23.67228,-46.52241 -23.66988,-46.52031 -23.66914,-46.52158 -23.667,-46.5172 -23.66544,-46.51679 -23.67041,-46.51765 -23.67392,-46.51725 -23.67473,-46.51821 -23.67459,-46.51867 -23.67539,-46.51915 -23.67527,-46.5194 -23.67611,-46.51975 -23.67602,-46.52024 -23.6784,-46.52067 -23.68102,-46.52155 -23.68091,-46.52187 -23.6821,-46.52323 -23.68191,-46.52453 -23.68309,-46.52574 -23.68365,-46.52736 -23.68283,-46.52749 -23.68147,-46.52663 -23.67819,-46.52522 -23.67656,-46.52349 -23.6769,-46.52236 -23.67286)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-alzira';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila América', 'vila-america', 'sp-santo-andre-vila-america', true, 80)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-america' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51098 -23.66915,-46.51189 -23.66688,-46.51129 -23.66445,-46.50938 -23.6643,-46.50839 -23.66483,-46.50582 -23.66667,-46.50473 -23.66821,-46.50318 -23.66943,-46.50463 -23.67136,-46.50515 -23.67108,-46.50746 -23.67226,-46.50694 -23.67312,-46.50739 -23.6738,-46.50819 -23.67183,-46.51017 -23.67043,-46.51098 -23.66915)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-america';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Aquilino', 'vila-aquilino', 'sp-santo-andre-vila-aquilino', true, 81)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-aquilino' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55323 -23.65219,-46.55384 -23.65136,-46.55422 -23.65156,-46.55466 -23.65122,-46.55483 -23.64997,-46.55364 -23.65066,-46.55291 -23.65025,-46.55241 -23.65044,-46.55291 -23.65104,-46.55224 -23.65121,-46.54989 -23.65464,-46.54888 -23.65524,-46.54956 -23.65669,-46.55071 -23.65775,-46.5539 -23.65907,-46.5538 -23.65587,-46.5543 -23.65384,-46.55332 -23.6534,-46.5539 -23.65258,-46.55323 -23.65219)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-aquilino';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Assunção', 'vila-assuncao', 'sp-santo-andre-vila-assuncao', true, 82)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-assuncao' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52284 -23.67228,-46.5223 -23.67235,-46.52246 -23.67365,-46.52349 -23.6769,-46.52522 -23.67656,-46.52653 -23.67805,-46.52749 -23.68147,-46.52736 -23.68283,-46.52863 -23.68317,-46.53094 -23.68135,-46.52648 -23.67563,-46.53043 -23.67193,-46.53117 -23.67171,-46.53147 -23.67089,-46.53278 -23.66853,-46.53191 -23.66655,-46.53145 -23.66421,-46.53003 -23.66209,-46.52952 -23.65994,-46.52674 -23.66182,-46.5221 -23.66609,-46.52077 -23.66825,-46.52031 -23.66914,-46.52241 -23.66988,-46.52284 -23.67228)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-assuncao';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Bastos', 'vila-bastos', 'sp-santo-andre-vila-bastos', true, 83)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-bastos' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53441 -23.66089,-46.53439 -23.6614,-46.53546 -23.66141,-46.53541 -23.66047,-46.53869 -23.65925,-46.53934 -23.66019,-46.54006 -23.65937,-46.53689 -23.6572,-46.53523 -23.65647,-46.53402 -23.65785,-46.52952 -23.65994,-46.53003 -23.66209,-46.53145 -23.66421,-46.53211 -23.66378,-46.53164 -23.66199,-46.53269 -23.66158,-46.5323 -23.66082,-46.53328 -23.66041,-46.53365 -23.66119,-46.53441 -23.66089)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-bastos';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Camilópolis', 'vila-camilopolis', 'sp-santo-andre-vila-camilopolis', true, 84)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-camilopolis' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52376 -23.62165,-46.5245 -23.62306,-46.52468 -23.62475,-46.52676 -23.62815,-46.52779 -23.63124,-46.52917 -23.63096,-46.5303 -23.63141,-46.52991 -23.63053,-46.53016 -23.62893,-46.53201 -23.62752,-46.53048 -23.62585,-46.53123 -23.62185,-46.53163 -23.62195,-46.53121 -23.61915,-46.53276 -23.61869,-46.53196 -23.61617,-46.53324 -23.61425,-46.53208 -23.61409,-46.5311 -23.61467,-46.52933 -23.6138,-46.52286 -23.61386,-46.52216 -23.61566,-46.52376 -23.62165)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-camilopolis';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Curuçá', 'vila-curuca', 'sp-santo-andre-vila-curuca', true, 85)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-curuca' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51237 -23.64102,-46.51001 -23.63806,-46.50817 -23.64021,-46.50905 -23.64195,-46.50784 -23.64194,-46.50867 -23.64443,-46.51012 -23.64588,-46.51029 -23.64775,-46.51072 -23.64689,-46.51156 -23.64756,-46.51291 -23.6453,-46.51553 -23.6477,-46.51835 -23.64736,-46.51994 -23.64819,-46.52214 -23.64727,-46.52492 -23.64748,-46.52187 -23.64141,-46.52143 -23.6411,-46.51893 -23.6416,-46.51544 -23.64062,-46.51301 -23.64071,-46.51237 -23.64102)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-curuca';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Floresta', 'vila-floresta', 'sp-santo-andre-vila-floresta', true, 86)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-floresta' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54238 -23.67491,-46.54435 -23.67527,-46.54457 -23.67428,-46.54562 -23.67356,-46.54697 -23.67333,-46.54744 -23.67355,-46.54789 -23.67639,-46.55131 -23.67563,-46.55195 -23.67362,-46.55187 -23.67246,-46.55236 -23.6717,-46.55233 -23.67078,-46.5518 -23.67132,-46.55075 -23.67163,-46.54863 -23.67217,-46.54659 -23.67078,-46.54459 -23.67014,-46.54401 -23.66948,-46.54353 -23.66777,-46.54244 -23.66845,-46.54035 -23.66694,-46.53897 -23.6693,-46.53971 -23.66956,-46.53943 -23.67044,-46.5398 -23.67076,-46.53989 -23.67154,-46.54238 -23.67491)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-floresta';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Francisco Matarazzo', 'vila-francisco-matarazzo', 'sp-santo-andre-vila-francisco-matarazzo', true, 87)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-francisco-matarazzo' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51739 -23.63484,-46.51926 -23.63429,-46.52102 -23.63447,-46.52296 -23.63315,-46.51739 -23.63019,-46.51565 -23.6292,-46.51426 -23.63095,-46.51362 -23.63393,-46.51378 -23.6344,-46.51589 -23.63494,-46.51739 -23.63484)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-francisco-matarazzo';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Gilda', 'vila-gilda', 'sp-santo-andre-vila-gilda', true, 88)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-gilda' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53747 -23.67639,-46.54002 -23.6741,-46.54174 -23.67413,-46.54 -23.67174,-46.53965 -23.67055,-46.53623 -23.66809,-46.53433 -23.66723,-46.53209 -23.66662,-46.53272 -23.66828,-46.5352 -23.67042,-46.53632 -23.67196,-46.53665 -23.67314,-46.53645 -23.67534,-46.53699 -23.67683,-46.53747 -23.67639)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-gilda';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Guaraciaba', 'vila-guaraciaba', 'sp-santo-andre-vila-guaraciaba', true, 89)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-guaraciaba' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49466 -23.68903,-46.49754 -23.6895,-46.49767 -23.6909,-46.49891 -23.69015,-46.49928 -23.68508,-46.49586 -23.68241,-46.49298 -23.68292,-46.49175 -23.68219,-46.4853 -23.68522,-46.48592 -23.68755,-46.48694 -23.6888,-46.48865 -23.68993,-46.48973 -23.68924,-46.48943 -23.69001,-46.4901 -23.69022,-46.49147 -23.68969,-46.49135 -23.69003,-46.49244 -23.69071,-46.49283 -23.68955,-46.49399 -23.68998,-46.49398 -23.69166,-46.49479 -23.68985,-46.49466 -23.68903)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-guaraciaba';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Guarani', 'vila-guarani', 'sp-santo-andre-vila-guarani', true, 90)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-guarani' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49716 -23.67565,-46.4995 -23.67543,-46.50164 -23.66999,-46.49868 -23.67031,-46.49708 -23.67085,-46.4972 -23.67043,-46.49657 -23.67049,-46.49591 -23.67236,-46.49658 -23.67589,-46.49716 -23.67565)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-guarani';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Guiomar', 'vila-guiomar', 'sp-santo-andre-vila-guiomar', true, 91)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-guiomar' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53905 -23.65401,-46.53805 -23.65401,-46.53684 -23.65736,-46.54159 -23.66032,-46.54426 -23.66036,-46.54648 -23.66176,-46.54679 -23.66116,-46.54794 -23.66096,-46.54967 -23.65864,-46.5502 -23.65822,-46.55176 -23.65845,-46.55017 -23.65738,-46.54921 -23.65607,-46.54874 -23.65442,-46.54875 -23.65187,-46.54713 -23.64938,-46.54534 -23.654,-46.54387 -23.65354,-46.54363 -23.65415,-46.53905 -23.65401)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-guiomar';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Helena', 'vila-helena', 'sp-santo-andre-vila-helena', true, 92)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-helena' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51657 -23.68457,-46.51764 -23.68438,-46.51757 -23.68402,-46.52111 -23.68316,-46.52073 -23.68279,-46.52142 -23.68224,-46.52067 -23.68102,-46.51975 -23.67602,-46.5194 -23.67611,-46.51915 -23.67527,-46.51867 -23.67539,-46.51807 -23.67462,-46.51725 -23.67473,-46.51626 -23.67669,-46.51443 -23.67741,-46.51556 -23.67802,-46.51497 -23.67933,-46.51328 -23.6786,-46.51284 -23.6795,-46.51444 -23.6802,-46.51201 -23.6851,-46.51287 -23.68629,-46.51333 -23.6859,-46.51455 -23.68825,-46.51515 -23.68767,-46.51528 -23.6861,-46.51638 -23.68517,-46.51657 -23.68457)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-helena';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Homero Thon', 'vila-homero-thon', 'sp-santo-andre-vila-homero-thon', true, 93)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-homero-thon' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50194 -23.66997,-46.50297 -23.66967,-46.50462 -23.66841,-46.50582 -23.66667,-46.50949 -23.66422,-46.50741 -23.66444,-46.50424 -23.66338,-46.50055 -23.66573,-46.49713 -23.66822,-46.49657 -23.67049,-46.4972 -23.67043,-46.49708 -23.67085,-46.49868 -23.67031,-46.50194 -23.66997)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-homero-thon';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Humaitá', 'vila-humaita', 'sp-santo-andre-vila-humaita', true, 94)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-humaita' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50463 -23.67136,-46.50318 -23.66943,-46.50143 -23.67028,-46.49906 -23.67667,-46.50169 -23.67643,-46.50111 -23.6774,-46.50181 -23.67743,-46.50198 -23.67691,-46.5034 -23.67735,-46.50543 -23.67965,-46.50739 -23.6738,-46.50694 -23.67312,-46.50746 -23.67226,-46.50515 -23.67108,-46.50463 -23.67136)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-humaita';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila João Ramalho', 'vila-joao-ramalho', 'sp-santo-andre-vila-joao-ramalho', true, 95)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-joao-ramalho' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50664 -23.71593,-46.50722 -23.71601,-46.51057 -23.71481,-46.51069 -23.71504,-46.51161 -23.71384,-46.51272 -23.71346,-46.51098 -23.71277,-46.51045 -23.71227,-46.5105 -23.71176,-46.50709 -23.70918,-46.50609 -23.70863,-46.50545 -23.70926,-46.5031 -23.70667,-46.50145 -23.7097,-46.50479 -23.71259,-46.50392 -23.71429,-46.50436 -23.71508,-46.50485 -23.71467,-46.50524 -23.7162,-46.50664 -23.71593)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-joao-ramalho';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Junqueira', 'vila-junqueira', 'sp-santo-andre-vila-junqueira', true, 96)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-junqueira' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51176 -23.69216,-46.5129 -23.69078,-46.51155 -23.68903,-46.51185 -23.68761,-46.51143 -23.68755,-46.51079 -23.6886,-46.5098 -23.68914,-46.50872 -23.68909,-46.50868 -23.69057,-46.50835 -23.69125,-46.50868 -23.69295,-46.50917 -23.69346,-46.50988 -23.69355,-46.51176 -23.69216)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-junqueira';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Linda', 'vila-linda', 'sp-santo-andre-vila-linda', true, 97)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-linda' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51764 -23.68438,-46.51657 -23.68457,-46.51638 -23.68517,-46.51519 -23.68632,-46.51512 -23.68809,-46.51623 -23.68945,-46.52143 -23.69061,-46.52181 -23.69059,-46.52214 -23.68932,-46.52283 -23.68935,-46.52357 -23.68966,-46.5241 -23.691,-46.52592 -23.69183,-46.52635 -23.691,-46.52614 -23.69071,-46.52553 -23.68697,-46.52613 -23.68655,-46.52541 -23.68414,-46.52595 -23.68392,-46.52574 -23.68365,-46.52453 -23.68309,-46.52323 -23.68191,-46.52187 -23.6821,-46.52155 -23.68091,-46.52072 -23.68112,-46.52142 -23.68224,-46.52073 -23.68279,-46.52111 -23.68316,-46.51757 -23.68402,-46.51764 -23.68438)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-linda';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Lucinda', 'vila-lucinda', 'sp-santo-andre-vila-lucinda', true, 98)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-lucinda' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5115 -23.62673,-46.5117 -23.63354,-46.51378 -23.6344,-46.51364 -23.63376,-46.51426 -23.63095,-46.51555 -23.62956,-46.51595 -23.62811,-46.51733 -23.62692,-46.51947 -23.62649,-46.5201 -23.62548,-46.51833 -23.6253,-46.51781 -23.62484,-46.51691 -23.62421,-46.51656 -23.62464,-46.51458 -23.62315,-46.514 -23.62348,-46.51306 -23.62165,-46.51248 -23.6222,-46.51165 -23.62161,-46.50985 -23.62374,-46.51147 -23.62613,-46.5115 -23.62673)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-lucinda';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Lutécia', 'vila-lutecia', 'sp-santo-andre-vila-lutecia', true, 99)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-lutecia' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50259 -23.69203,-46.50164 -23.69186,-46.50172 -23.69151,-46.49808 -23.69094,-46.49847 -23.69261,-46.49974 -23.69312,-46.50015 -23.69272,-46.5005 -23.69303,-46.49933 -23.69452,-46.50004 -23.69478,-46.50289 -23.69449,-46.50414 -23.69469,-46.50357 -23.69792,-46.50374 -23.69872,-46.50406 -23.698,-46.50442 -23.69808,-46.50476 -23.69476,-46.50574 -23.69415,-46.50588 -23.69361,-46.50678 -23.6932,-46.50701 -23.69216,-46.50621 -23.69182,-46.50615 -23.69224,-46.50267 -23.69166,-46.50259 -23.69203)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-lutecia';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Luzita', 'vila-luzita', 'sp-santo-andre-vila-luzita', true, 100)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-luzita' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50722 -23.70435,-46.50834 -23.70481,-46.50915 -23.70358,-46.50938 -23.70369,-46.50948 -23.70283,-46.51077 -23.7008,-46.50594 -23.69834,-46.50678 -23.6932,-46.50489 -23.69452,-46.50465 -23.69524,-46.5043 -23.69736,-46.50447 -23.69948,-46.50321 -23.70473,-46.50518 -23.70437,-46.50703 -23.7049,-46.50722 -23.70435)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-luzita';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Metalúrgica', 'vila-metalurgica', 'sp-santo-andre-vila-metalurgica', true, 101)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-metalurgica' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53135 -23.62108,-46.53163 -23.62195,-46.53123 -23.62185,-46.53048 -23.62585,-46.53201 -23.62752,-46.53016 -23.62893,-46.52991 -23.63053,-46.53038 -23.63157,-46.53721 -23.63239,-46.53632 -23.63425,-46.53502 -23.63516,-46.53414 -23.63819,-46.53505 -23.63816,-46.53639 -23.63883,-46.54801 -23.61953,-46.54927 -23.61799,-46.55116 -23.61667,-46.55031 -23.61603,-46.54826 -23.61641,-46.54541 -23.61585,-46.54615 -23.61124,-46.54465 -23.61084,-46.54655 -23.60808,-46.54804 -23.60609,-46.54654 -23.6057,-46.54477 -23.60799,-46.53506 -23.61405,-46.53441 -23.61438,-46.53324 -23.61425,-46.53196 -23.61617,-46.53276 -23.61869,-46.53121 -23.61915,-46.53135 -23.62108)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-metalurgica';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Palmares', 'vila-palmares', 'sp-santo-andre-vila-palmares', true, 102)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-palmares' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55865 -23.64512,-46.55763 -23.64612,-46.55655 -23.6485,-46.55596 -23.64886,-46.55541 -23.64844,-46.55485 -23.64919,-46.55291 -23.65025,-46.55364 -23.65066,-46.55483 -23.64997,-46.55466 -23.65122,-46.55422 -23.65156,-46.56117 -23.65536,-46.56128 -23.65517,-46.5629 -23.6538,-46.56352 -23.65239,-46.56483 -23.65097,-46.56721 -23.65016,-46.56481 -23.64681,-46.56189 -23.64568,-46.5606 -23.64372,-46.55865 -23.64512)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-palmares';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Pires', 'vila-pires', 'sp-santo-andre-vila-pires', true, 103)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-pires' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51213 -23.66961,-46.51098 -23.66915,-46.51017 -23.67043,-46.50819 -23.67183,-46.50532 -23.68017,-46.50532 -23.68195,-46.506 -23.68441,-46.50637 -23.6837,-46.51041 -23.68425,-46.51232 -23.68442,-46.51444 -23.6802,-46.51284 -23.6795,-46.51328 -23.6786,-46.51497 -23.67933,-46.51556 -23.67802,-46.51443 -23.67741,-46.51626 -23.67669,-46.51765 -23.67392,-46.51687 -23.67087,-46.51379 -23.67049,-46.51213 -23.66961)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-pires';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Príncipe de Gales', 'vila-principe-de-gales', 'sp-santo-andre-vila-principe-de-gales', true, 104)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-principe-de-gales' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54703 -23.66198,-46.54621 -23.66264,-46.54827 -23.66377,-46.55154 -23.66683,-46.55315 -23.66742,-46.55984 -23.65771,-46.56005 -23.65736,-46.55975 -23.65691,-46.55855 -23.65841,-46.55902 -23.65866,-46.55839 -23.65949,-46.55538 -23.65995,-46.5526 -23.65848,-46.5502 -23.65822,-46.54794 -23.66096,-46.54679 -23.66116,-46.54642 -23.66188,-46.54703 -23.66198)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-principe-de-gales';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Progresso', 'vila-progresso', 'sp-santo-andre-vila-progresso', true, 105)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-progresso' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49936 -23.68342,-46.4997 -23.68284,-46.50197 -23.6832,-46.5019 -23.68359,-46.50293 -23.68377,-46.50473 -23.6811,-46.50527 -23.68091,-46.50543 -23.67965,-46.5034 -23.67735,-46.50198 -23.67691,-46.50181 -23.67743,-46.50111 -23.6774,-46.50169 -23.67643,-46.49906 -23.67667,-46.49868 -23.67765,-46.49784 -23.6776,-46.49819 -23.67815,-46.49617 -23.68131,-46.49586 -23.68241,-46.49928 -23.68508,-46.49936 -23.68342)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-progresso';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Sacadura Cabral', 'vila-sacadura-cabral', 'sp-santo-andre-vila-sacadura-cabral', true, 106)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-sacadura-cabral' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55607 -23.65986,-46.55839 -23.65949,-46.55902 -23.65866,-46.55855 -23.65841,-46.55975 -23.65691,-46.56005 -23.65736,-46.56117 -23.65536,-46.55587 -23.65244,-46.55384 -23.65136,-46.55323 -23.65219,-46.5539 -23.65258,-46.55332 -23.6534,-46.5543 -23.65384,-46.5538 -23.65587,-46.5539 -23.65907,-46.55496 -23.65982,-46.55607 -23.65986)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-sacadura-cabral';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Scarpelli', 'vila-scarpelli', 'sp-santo-andre-vila-scarpelli', true, 107)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-scarpelli' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54633 -23.68234,-46.54936 -23.68112,-46.54755 -23.67561,-46.54744 -23.67355,-46.54697 -23.67333,-46.54562 -23.67356,-46.54457 -23.67428,-46.54435 -23.67527,-46.54255 -23.67511,-46.54377 -23.67692,-46.53912 -23.67963,-46.54426 -23.68275,-46.54488 -23.6829,-46.54633 -23.68234)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-scarpelli';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Suíça', 'vila-suica', 'sp-santo-andre-vila-suica', true, 108)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-suica' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49633 -23.69586,-46.49651 -23.69676,-46.49582 -23.69759,-46.49631 -23.69875,-46.4997 -23.69922,-46.49973 -23.6997,-46.50211 -23.69966,-46.50214 -23.69998,-46.50417 -23.70039,-46.50447 -23.6986,-46.50442 -23.69808,-46.50406 -23.698,-46.50374 -23.69872,-46.50354 -23.69848,-46.50414 -23.69469,-46.50103 -23.69449,-46.50004 -23.69478,-46.49933 -23.69452,-46.50041 -23.69334,-46.50015 -23.69272,-46.49974 -23.69312,-46.49847 -23.69261,-46.49744 -23.69297,-46.49646 -23.69414,-46.49633 -23.69586)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-suica';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Tibiriçá', 'vila-tibirica', 'sp-santo-andre-vila-tibirica', true, 109)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-tibirica' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50403 -23.68764,-46.50269 -23.68794,-46.50322 -23.68827,-46.50261 -23.69018,-46.50267 -23.69166,-46.50407 -23.69189,-46.50615 -23.69224,-46.50621 -23.69182,-46.50701 -23.69216,-46.50736 -23.68941,-46.50697 -23.68717,-46.5065 -23.68712,-46.50635 -23.68803,-46.50403 -23.68764)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-tibirica';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Valparaíso', 'vila-valparaiso', 'sp-santo-andre-vila-valparaiso', true, 110)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-valparaiso' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54707 -23.66311,-46.54621 -23.66264,-46.54367 -23.66463,-46.54089 -23.666,-46.54035 -23.66694,-46.54244 -23.66845,-46.54353 -23.66777,-46.54401 -23.66948,-46.54459 -23.67014,-46.54659 -23.67078,-46.54863 -23.67217,-46.5498 -23.67189,-46.5518 -23.67132,-46.55233 -23.67078,-46.55315 -23.66927,-46.55315 -23.66742,-46.55088 -23.66637,-46.54854 -23.66398,-46.54707 -23.66311)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-valparaiso';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Vitória', 'vila-vitoria', 'sp-santo-andre-vila-vitoria', true, 111)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'vila-vitoria' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51143 -23.68755,-46.51217 -23.68743,-46.51352 -23.68897,-46.51455 -23.68825,-46.51333 -23.6859,-46.51287 -23.68629,-46.51201 -23.6851,-46.51232 -23.68442,-46.50637 -23.6837,-46.506 -23.68441,-46.50697 -23.68717,-46.50736 -23.68941,-46.50689 -23.69272,-46.50821 -23.69329,-46.50868 -23.69295,-46.50835 -23.69125,-46.50872 -23.68909,-46.5096 -23.6892,-46.51047 -23.68879,-46.51143 -23.68755)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-vitoria';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Waisberg I', 'waisberg-i', 'sp-santo-andre-waisberg-i', true, 112)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'waisberg-i' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48556 -23.73144,-46.48304 -23.73567,-46.48609 -23.73593,-46.48596 -23.73513,-46.48644 -23.7351,-46.48679 -23.73426,-46.48642 -23.73344,-46.48583 -23.73314,-46.48696 -23.73338,-46.48684 -23.73239,-46.48589 -23.73165,-46.48714 -23.73083,-46.48738 -23.72977,-46.48702 -23.72853,-46.486 -23.73127,-46.48556 -23.73144)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'waisberg-i';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Waisberg II', 'waisberg-ii', 'sp-santo-andre-waisberg-ii', true, 113)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santo-andre' AND slug = 'waisberg-ii' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.47755 -23.74326,-46.4762 -23.74506,-46.47535 -23.74694,-46.47191 -23.75038,-46.47197 -23.75111,-46.47351 -23.75285,-46.47412 -23.75437,-46.47468 -23.75427,-46.47507 -23.75371,-46.47495 -23.75185,-46.47549 -23.7491,-46.47695 -23.74791,-46.47611 -23.74936,-46.47577 -23.75096,-46.47593 -23.75128,-46.47764 -23.75087,-46.47618 -23.75194,-46.47607 -23.7531,-46.47914 -23.753,-46.47954 -23.75221,-46.48081 -23.75306,-46.48127 -23.75307,-46.4817 -23.75237,-46.48175 -23.75304,-46.48314 -23.75349,-46.48334 -23.75391,-46.48422 -23.75331,-46.48523 -23.7536,-46.48648 -23.75335,-46.48726 -23.75266,-46.48743 -23.75177,-46.48647 -23.75152,-46.48543 -23.75181,-46.48443 -23.75104,-46.48291 -23.75056,-46.48633 -23.7508,-46.48691 -23.74966,-46.48658 -23.74899,-46.4862 -23.74846,-46.48308 -23.74741,-46.48222 -23.74736,-46.48211 -23.74681,-46.48712 -23.74761,-46.48754 -23.74625,-46.48709 -23.74545,-46.48823 -23.74519,-46.48812 -23.74421,-46.48757 -23.7438,-46.48597 -23.74389,-46.48755 -23.74314,-46.48727 -23.74274,-46.48496 -23.74309,-46.48668 -23.74236,-46.48725 -23.74149,-46.48689 -23.7408,-46.48585 -23.74059,-46.48408 -23.74091,-46.48656 -23.73992,-46.48683 -23.73818,-46.48535 -23.73777,-46.48563 -23.73718,-46.48544 -23.73689,-46.48318 -23.73621,-46.48244 -23.7364,-46.47755 -23.74326)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'waisberg-ii';

-- Município: Santos (SP) — 70 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'santos', 'Santos', '/maps/sp-santos.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Alemoa', 'alemoa', 'sp-santos-alemoa', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'alemoa' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39622 -23.92486,-46.39956 -23.9234,-46.40056 -23.92246,-46.40149 -23.92083,-46.40106 -23.91976,-46.39975 -23.91914,-46.39831 -23.91907,-46.38888 -23.91955,-46.38389 -23.92072,-46.38216 -23.92054,-46.38059 -23.91978,-46.38077 -23.9225,-46.36315 -23.92511,-46.36286 -23.92567,-46.3624 -23.92578,-46.36227 -23.92432,-46.36109 -23.92452,-46.34879 -23.92664,-46.34892 -23.92783,-46.34961 -23.93069,-46.37738 -23.92652,-46.38511 -23.92679,-46.38492 -23.92552,-46.3925 -23.92436,-46.39418 -23.92438,-46.39564 -23.9251,-46.39622 -23.92486)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'alemoa';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Aparecida', 'aparecida', 'sp-santos-aparecida', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'aparecida' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.30128 -23.97783,-46.30972 -23.98408,-46.31592 -23.97835,-46.311 -23.97269,-46.30583 -23.96848,-46.30224 -23.97095,-46.3017 -23.9739,-46.29881 -23.97591,-46.30128 -23.97783)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'aparecida';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Areia Branca', 'areia-branca', 'sp-santos-areia-branca', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'areia-branca' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37176 -23.94924,-46.37344 -23.95128,-46.37702 -23.95062,-46.37714 -23.94615,-46.37653 -23.94364,-46.3755 -23.94167,-46.36917 -23.94601,-46.37176 -23.94924)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'areia-branca';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Bagres', 'bagres', 'sp-santos-bagres', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'bagres' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35044 -23.9074,-46.3507 -23.90807,-46.3516 -23.90855,-46.34472 -23.90755,-46.34212 -23.9084,-46.34137 -23.90896,-46.34297 -23.91104,-46.34331 -23.91428,-46.34438 -23.91539,-46.34795 -23.91617,-46.35587 -23.91647,-46.35806 -23.91625,-46.35873 -23.91424,-46.35851 -23.91249,-46.35676 -23.90918,-46.35635 -23.90788,-46.3565 -23.90703,-46.35449 -23.90636,-46.35331 -23.90632,-46.35178 -23.90666,-46.35044 -23.9074)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'bagres';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Bom Retiro', 'bom-retiro', 'sp-santos-bom-retiro', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'bom-retiro' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37828 -23.93983,-46.38124 -23.93779,-46.38072 -23.9368,-46.38281 -23.93527,-46.3814 -23.93388,-46.37982 -23.93316,-46.37919 -23.93329,-46.38075 -23.93454,-46.38077 -23.93528,-46.37919 -23.93513,-46.37864 -23.93569,-46.37859 -23.93633,-46.37783 -23.93626,-46.3774 -23.93687,-46.37553 -23.93599,-46.37236 -23.93412,-46.37057 -23.93449,-46.3696 -23.93547,-46.37419 -23.94086,-46.372 -23.94223,-46.37188 -23.9428,-46.37261 -23.94363,-46.37828 -23.93983)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'bom-retiro';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Boqueirão', 'boqueirao', 'sp-santos-boqueirao', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'boqueirao' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.31982 -23.96828,-46.32011 -23.97273,-46.32171 -23.97451,-46.32951 -23.97166,-46.32791 -23.95915,-46.32774 -23.95788,-46.3273 -23.95737,-46.32149 -23.95788,-46.31653 -23.96128,-46.3193 -23.96341,-46.31982 -23.96828)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'boqueirao';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Cabuçu', 'cabucu', 'sp-santos-cabucu', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'cabucu' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.2216 -23.89513,-46.22067 -23.89635,-46.221 -23.89661,-46.22057 -23.89729,-46.22149 -23.89768,-46.22188 -23.89829,-46.22192 -23.90048,-46.22133 -23.90177,-46.22151 -23.90283,-46.22209 -23.90281,-46.22286 -23.90212,-46.22283 -23.90082,-46.22366 -23.90073,-46.22448 -23.90009,-46.22403 -23.89937,-46.22307 -23.89915,-46.2228 -23.89865,-46.22256 -23.89739,-46.22324 -23.89732,-46.22259 -23.89659,-46.22274 -23.89624,-46.22305 -23.89612,-46.22332 -23.89649,-46.22362 -23.89601,-46.22452 -23.89593,-46.22471 -23.8956,-46.2263 -23.89615,-46.22694 -23.89652,-46.22674 -23.89752,-46.22755 -23.89821,-46.22923 -23.8969,-46.22923 -23.89378,-46.23055 -23.89391,-46.23183 -23.89517,-46.23304 -23.89455,-46.24276 -23.89462,-46.2442 -23.8936,-46.24505 -23.89556,-46.24547 -23.8954,-46.24548 -23.89473,-46.24697 -23.89388,-46.2494 -23.89374,-46.25195 -23.89164,-46.25451 -23.89097,-46.25488 -23.88983,-46.25384 -23.8889,-46.254 -23.88673,-46.25206 -23.88556,-46.25144 -23.88476,-46.25144 -23.88337,-46.25046 -23.88275,-46.24865 -23.88255,-46.24869 -23.88377,-46.24788 -23.8858,-46.24642 -23.88692,-46.24576 -23.88791,-46.24483 -23.88817,-46.24458 -23.88941,-46.24341 -23.89088,-46.23614 -23.88802,-46.23642 -23.88747,-46.23615 -23.88702,-46.23658 -23.88645,-46.23618 -23.88564,-46.23642 -23.88513,-46.23523 -23.88402,-46.2346 -23.88289,-46.23477 -23.88158,-46.23536 -23.88095,-46.23514 -23.87944,-46.23477 -23.87864,-46.23388 -23.87839,-46.23121 -23.87586,-46.23129 -23.87667,-46.23082 -23.87699,-46.23117 -23.87785,-46.23046 -23.87772,-46.23042 -23.87859,-46.22934 -23.87836,-46.22946 -23.87914,-46.22891 -23.87953,-46.2289 -23.88165,-46.22815 -23.8833,-46.22672 -23.88398,-46.22597 -23.88356,-46.22541 -23.88419,-46.22438 -23.88435,-46.22503 -23.88668,-46.22503 -23.88794,-46.22308 -23.88908,-46.22216 -23.88888,-46.22184 -23.88825,-46.22126 -23.88866,-46.22052 -23.88819,-46.21993 -23.88848,-46.22006 -23.88928,-46.21963 -23.8905,-46.22031 -23.89058,-46.2206 -23.89326,-46.22162 -23.89452,-46.2216 -23.89513)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'cabucu';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Campo Grande', 'campo-grande', 'sp-santos-campo-grande', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'campo-grande' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33868 -23.95392,-46.33106 -23.95233,-46.33183 -23.95894,-46.33838 -23.96136,-46.34547 -23.96419,-46.34436 -23.95514,-46.33868 -23.95392)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'campo-grande';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Caneleira', 'caneleira', 'sp-santos-caneleira', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'caneleira' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36383 -23.94684,-46.36807 -23.94467,-46.36443 -23.94016,-46.36244 -23.94055,-46.36261 -23.94102,-46.36069 -23.94089,-46.36111 -23.94147,-46.36181 -23.94159,-46.36264 -23.94375,-46.36219 -23.94428,-46.35951 -23.94482,-46.3596 -23.94633,-46.36042 -23.94679,-46.36072 -23.94747,-46.36209 -23.94812,-46.36258 -23.94806,-46.36383 -23.94684)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'caneleira';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Caruara', 'caruara', 'sp-santos-caruara', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'caruara' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.19424 -23.88754,-46.19562 -23.88706,-46.1953 -23.88621,-46.19589 -23.88603,-46.19784 -23.88619,-46.19885 -23.887,-46.19937 -23.88676,-46.20006 -23.88719,-46.20127 -23.88729,-46.20119 -23.88579,-46.20053 -23.88502,-46.20026 -23.88386,-46.19952 -23.88375,-46.19826 -23.8826,-46.19826 -23.88221,-46.1985 -23.88181,-46.20013 -23.88168,-46.19983 -23.88111,-46.2002 -23.88034,-46.19976 -23.87955,-46.19997 -23.87906,-46.20029 -23.87908,-46.19999 -23.87832,-46.2002 -23.87711,-46.20067 -23.87656,-46.20168 -23.87647,-46.20219 -23.87503,-46.20135 -23.87607,-46.20029 -23.87643,-46.19985 -23.87716,-46.19938 -23.87915,-46.19951 -23.88021,-46.19851 -23.88013,-46.1972 -23.88117,-46.19616 -23.8809,-46.19461 -23.88023,-46.19408 -23.88031,-46.19143 -23.88157,-46.19157 -23.88251,-46.19002 -23.88217,-46.1893 -23.88165,-46.18573 -23.8821,-46.18223 -23.88184,-46.18055 -23.88255,-46.17981 -23.88233,-46.17894 -23.88262,-46.17856 -23.8823,-46.17863 -23.88337,-46.17803 -23.88333,-46.17913 -23.88431,-46.17807 -23.88513,-46.1784 -23.88561,-46.17917 -23.88553,-46.17923 -23.88594,-46.17739 -23.88646,-46.17779 -23.88723,-46.17958 -23.88732,-46.18393 -23.88863,-46.18943 -23.89156,-46.18986 -23.88907,-46.19326 -23.89029,-46.19335 -23.88961,-46.19188 -23.88898,-46.19213 -23.88796,-46.19364 -23.88839,-46.19424 -23.88754)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'caruara';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Castelo', 'castelo', 'sp-santos-castelo', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'castelo' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.38107 -23.94995,-46.38375 -23.94926,-46.38346 -23.9482,-46.3825 -23.94701,-46.38436 -23.94576,-46.38511 -23.94461,-46.38468 -23.94431,-46.38449 -23.94471,-46.38365 -23.94446,-46.38262 -23.94343,-46.38075 -23.94472,-46.3802 -23.94381,-46.37773 -23.94308,-46.37725 -23.94131,-46.37742 -23.94042,-46.3755 -23.94167,-46.37653 -23.94364,-46.37711 -23.94578,-46.37702 -23.95062,-46.38107 -23.94995)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'castelo';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Centro', 'centro', 'sp-santos-centro', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'centro' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32208 -23.93325,-46.32267 -23.93804,-46.32558 -23.93747,-46.32598 -23.94078,-46.32667 -23.94038,-46.32633 -23.93947,-46.32672 -23.9385,-46.32958 -23.9374,-46.32981 -23.93703,-46.3308 -23.93709,-46.33171 -23.93723,-46.33172 -23.93696,-46.33252 -23.93691,-46.3355 -23.93424,-46.333 -23.93067,-46.33086 -23.93162,-46.32203 -23.93268,-46.32208 -23.93325)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'centro';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Chico de Paula', 'chico-de-paula', 'sp-santos-chico-de-paula', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'chico-de-paula' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35956 -23.9359,-46.36016 -23.93632,-46.36081 -23.93584,-46.36152 -23.93617,-46.36316 -23.93781,-46.36454 -23.94034,-46.36768 -23.93769,-46.36759 -23.9372,-46.37057 -23.93449,-46.37248 -23.93407,-46.37262 -23.9335,-46.37348 -23.9331,-46.37668 -23.93364,-46.37982 -23.93316,-46.37902 -23.93219,-46.37889 -23.93176,-46.37791 -23.9313,-46.3752 -23.93168,-46.37161 -23.93119,-46.37 -23.93154,-46.36881 -23.93228,-46.37009 -23.93115,-46.3719 -23.93041,-46.37486 -23.931,-46.37681 -23.92987,-46.37801 -23.93036,-46.37762 -23.92652,-46.35945 -23.92917,-46.36012 -23.92942,-46.35926 -23.93363,-46.35749 -23.93266,-46.35851 -23.93448,-46.35822 -23.93499,-46.35835 -23.93571,-46.35956 -23.9359)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'chico-de-paula';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Chinês', 'chines', 'sp-santos-chines', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'chines' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33456 -23.93309,-46.3355 -23.93424,-46.33528 -23.93442,-46.33598 -23.93422,-46.33805 -23.93276,-46.33829 -23.93197,-46.33978 -23.93038,-46.33456 -23.93309)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'chines';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Embaré', 'embare', 'sp-santos-embare', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'embare' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.30859 -23.97058,-46.31012 -23.97171,-46.31592 -23.97835,-46.32171 -23.97451,-46.32011 -23.97273,-46.31965 -23.96691,-46.31821 -23.96738,-46.31767 -23.96664,-46.31893 -23.96534,-46.31829 -23.96485,-46.31937 -23.96362,-46.31872 -23.96294,-46.31653 -23.96128,-46.31183 -23.96446,-46.31082 -23.96469,-46.31051 -23.96535,-46.30583 -23.96848,-46.30859 -23.97058)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'embare';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Encruzilhada', 'encruzilhada', 'sp-santos-encruzilhada', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'encruzilhada' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32132 -23.95591,-46.32149 -23.95788,-46.32697 -23.95732,-46.33185 -23.95907,-46.33156 -23.95662,-46.33065 -23.94934,-46.32077 -23.95041,-46.32132 -23.95591)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'encruzilhada';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Estuário', 'estuario', 'sp-santos-estuario', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'estuario' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.29657 -23.97746,-46.30162 -23.97401,-46.30224 -23.97095,-46.30583 -23.96848,-46.30238 -23.96587,-46.29425 -23.97574,-46.29398 -23.97911,-46.29657 -23.97746)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'estuario';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Gonzaga', 'gonzaga', 'sp-santos-gonzaga', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'gonzaga' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32898 -23.96785,-46.32951 -23.97166,-46.33608 -23.96978,-46.33917 -23.96943,-46.33831 -23.96134,-46.33316 -23.95944,-46.3273 -23.95737,-46.32774 -23.95788,-46.32898 -23.96785)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'gonzaga';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Guarapá', 'guarapa', 'sp-santos-guarapa', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'guarapa' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.28892 -23.90463,-46.28921 -23.90513,-46.29014 -23.90479,-46.29064 -23.90277,-46.29037 -23.9014,-46.29109 -23.90043,-46.2902 -23.89936,-46.28896 -23.89884,-46.28829 -23.89642,-46.28873 -23.8965,-46.28898 -23.89552,-46.28713 -23.89466,-46.28698 -23.88924,-46.29331 -23.88386,-46.29526 -23.88394,-46.29368 -23.88523,-46.29535 -23.88585,-46.29678 -23.88523,-46.29711 -23.88587,-46.29803 -23.88628,-46.29768 -23.89046,-46.30197 -23.89087,-46.3022 -23.89164,-46.29993 -23.89276,-46.30153 -23.89453,-46.30071 -23.89765,-46.3052 -23.89114,-46.30792 -23.88888,-46.31559 -23.88425,-46.31544 -23.88377,-46.31648 -23.8821,-46.31624 -23.88146,-46.31101 -23.87986,-46.31067 -23.87918,-46.30689 -23.88054,-46.30643 -23.88189,-46.30499 -23.88104,-46.30465 -23.88209,-46.30524 -23.88287,-46.30427 -23.8831,-46.30359 -23.88242,-46.30378 -23.88098,-46.30072 -23.88064,-46.2991 -23.87956,-46.29731 -23.87891,-46.29671 -23.87818,-46.29626 -23.87847,-46.29576 -23.87791,-46.29642 -23.87753,-46.29543 -23.87621,-46.29552 -23.87573,-46.29486 -23.87586,-46.29472 -23.87553,-46.2928 -23.87621,-46.28901 -23.87515,-46.28945 -23.87592,-46.2891 -23.87648,-46.28923 -23.87698,-46.28754 -23.87683,-46.28723 -23.87821,-46.28587 -23.87789,-46.2857 -23.87897,-46.28513 -23.87861,-46.28475 -23.8802,-46.28507 -23.881,-46.28457 -23.8816,-46.28472 -23.88239,-46.28386 -23.88298,-46.28353 -23.88377,-46.28203 -23.8844,-46.2816 -23.88594,-46.28193 -23.88799,-46.2829 -23.88919,-46.28095 -23.88861,-46.28049 -23.888,-46.28069 -23.88749,-46.28013 -23.88733,-46.27987 -23.88816,-46.27853 -23.88787,-46.27842 -23.88726,-46.27753 -23.88723,-46.27883 -23.88982,-46.27944 -23.89002,-46.28064 -23.89135,-46.28083 -23.89268,-46.28149 -23.89289,-46.28171 -23.89402,-46.28265 -23.8943,-46.28387 -23.89617,-46.28449 -23.89827,-46.28659 -23.89955,-46.28902 -23.90182,-46.28832 -23.90309,-46.28892 -23.90463)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'guarapa';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Ilha Barnabé', 'ilha-barnabe', 'sp-santos-ilha-barnabe', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'ilha-barnabe' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.31589 -23.91854,-46.31549 -23.91872,-46.31544 -23.91793,-46.3145 -23.91806,-46.3104 -23.91986,-46.3104 -23.92024,-46.31174 -23.92101,-46.31209 -23.92447,-46.31634 -23.9244,-46.31633 -23.92534,-46.32278 -23.92531,-46.3229 -23.92426,-46.3223 -23.92359,-46.32141 -23.92101,-46.31595 -23.91963,-46.31635 -23.91926,-46.32146 -23.92045,-46.32223 -23.9213,-46.32266 -23.92285,-46.32678 -23.9245,-46.32717 -23.92511,-46.32781 -23.92533,-46.32838 -23.92539,-46.33111 -23.92415,-46.33296 -23.92238,-46.33326 -23.92227,-46.33315 -23.92165,-46.33439 -23.92047,-46.33535 -23.91868,-46.3328 -23.91789,-46.33043 -23.91864,-46.32937 -23.91858,-46.32702 -23.91594,-46.32593 -23.91281,-46.32617 -23.91114,-46.32683 -23.90999,-46.32935 -23.90746,-46.33052 -23.90682,-46.33249 -23.90722,-46.3328 -23.90702,-46.33291 -23.90621,-46.33209 -23.90498,-46.32634 -23.90501,-46.323 -23.90658,-46.32276 -23.90733,-46.32201 -23.90784,-46.32011 -23.90797,-46.31939 -23.90859,-46.31851 -23.90842,-46.3155 -23.90929,-46.31514 -23.91122,-46.31551 -23.91174,-46.31803 -23.91265,-46.3185 -23.91314,-46.31902 -23.91626,-46.31841 -23.91731,-46.31632 -23.91797,-46.31589 -23.91854)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'ilha-barnabe';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Ilhéu Alto', 'ilheu-alto', 'sp-santos-ilheu-alto', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'ilheu-alto' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37723 -23.93359,-46.37303 -23.93322,-46.37236 -23.93412,-46.37408 -23.93521,-46.3774 -23.93687,-46.37783 -23.93626,-46.37859 -23.93633,-46.37864 -23.93569,-46.37919 -23.93513,-46.38077 -23.93528,-46.38075 -23.93454,-46.37935 -23.93332,-46.37723 -23.93359)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'ilheu-alto';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Iriri', 'iriri', 'sp-santos-iriri', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'iriri' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.20616 -23.8834,-46.20523 -23.88509,-46.20505 -23.88624,-46.20562 -23.88637,-46.20447 -23.88802,-46.20352 -23.88831,-46.20308 -23.88888,-46.20345 -23.89103,-46.20306 -23.89134,-46.20172 -23.89109,-46.20157 -23.89145,-46.20327 -23.89396,-46.20407 -23.89393,-46.20366 -23.89306,-46.20424 -23.89233,-46.20666 -23.89131,-46.20672 -23.89093,-46.20729 -23.89092,-46.20779 -23.89223,-46.20682 -23.89304,-46.20746 -23.89429,-46.20692 -23.89595,-46.20612 -23.89631,-46.208 -23.89646,-46.2091 -23.89744,-46.2093 -23.89824,-46.2104 -23.89866,-46.21086 -23.89953,-46.21157 -23.89976,-46.2121 -23.90068,-46.21168 -23.90127,-46.21158 -23.90287,-46.21216 -23.90286,-46.21412 -23.90153,-46.21433 -23.90056,-46.21402 -23.89948,-46.21381 -23.89908,-46.21404 -23.89812,-46.21484 -23.89684,-46.21466 -23.89603,-46.21225 -23.89514,-46.21127 -23.89382,-46.21119 -23.89221,-46.21203 -23.89088,-46.21293 -23.89059,-46.21281 -23.89002,-46.21334 -23.88976,-46.21303 -23.88878,-46.21176 -23.88856,-46.21121 -23.8881,-46.21166 -23.88733,-46.21106 -23.88645,-46.2106 -23.88444,-46.2109 -23.88364,-46.21004 -23.88365,-46.20999 -23.88319,-46.20928 -23.88281,-46.20877 -23.88391,-46.20616 -23.8834)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'iriri';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Jabaquara', 'jabaquara', 'sp-santos-jabaquara', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'jabaquara' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33858 -23.94026,-46.33737 -23.94072,-46.33722 -23.94034,-46.33629 -23.94008,-46.33608 -23.93939,-46.33534 -23.9394,-46.33533 -23.93911,-46.33388 -23.93971,-46.33581 -23.94685,-46.33805 -23.94829,-46.34348 -23.94772,-46.3419 -23.94651,-46.34156 -23.9458,-46.34256 -23.9452,-46.34302 -23.94395,-46.34364 -23.94392,-46.34436 -23.94322,-46.34218 -23.942,-46.34257 -23.94163,-46.34248 -23.94117,-46.34196 -23.94018,-46.34129 -23.93978,-46.33981 -23.93953,-46.33858 -23.94026)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'jabaquara';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'José Menino', 'jose-menino', 'sp-santos-jose-menino', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'jose-menino' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.3508 -23.97162,-46.35156 -23.97163,-46.35273 -23.97236,-46.35405 -23.97136,-46.35513 -23.97107,-46.35611 -23.96882,-46.35586 -23.96813,-46.35616 -23.96813,-46.35629 -23.96718,-46.3567 -23.96729,-46.35706 -23.96603,-46.35577 -23.96627,-46.35532 -23.96734,-46.35552 -23.9678,-46.3543 -23.96753,-46.35364 -23.96677,-46.35367 -23.96609,-46.34659 -23.96323,-46.34535 -23.96312,-46.34571 -23.96594,-46.34561 -23.96906,-46.3496 -23.969,-46.34965 -23.97216,-46.35047 -23.97244,-46.3508 -23.97162)),((-46.35263 -23.975,-46.35365 -23.97459,-46.35341 -23.97386,-46.35206 -23.97301,-46.35136 -23.97319,-46.35263 -23.975)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'jose-menino';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Macuco', 'macuco', 'sp-santos-macuco', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'macuco' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.30956 -23.96599,-46.31051 -23.96535,-46.31082 -23.96469,-46.31183 -23.96446,-46.32149 -23.95788,-46.32077 -23.95041,-46.31817 -23.9506,-46.31479 -23.9509,-46.31289 -23.95204,-46.31292 -23.95254,-46.31168 -23.95265,-46.31206 -23.95667,-46.30956 -23.95686,-46.30885 -23.95774,-46.30907 -23.96071,-46.30638 -23.9609,-46.30234 -23.96585,-46.30583 -23.96848,-46.30956 -23.96599)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'macuco';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Marapé', 'marape', 'sp-santos-marape', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'marape' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34623 -23.95044,-46.34358 -23.94933,-46.34323 -23.94868,-46.3439 -23.94886,-46.34415 -23.9484,-46.34326 -23.94763,-46.33813 -23.94834,-46.34397 -23.95214,-46.34535 -23.96312,-46.34659 -23.96323,-46.35367 -23.96609,-46.35214 -23.96411,-46.35008 -23.96223,-46.35018 -23.96189,-46.35006 -23.95957,-46.3514 -23.95747,-46.35119 -23.95726,-46.35302 -23.95509,-46.35287 -23.95356,-46.34997 -23.95212,-46.35012 -23.95191,-46.34934 -23.95121,-46.34729 -23.9503,-46.34623 -23.95044)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'marape';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Monte Cabrão', 'monte-cabrao', 'sp-santos-monte-cabrao', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'monte-cabrao' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.28488 -23.91015,-46.2846 -23.90974,-46.28319 -23.90997,-46.28245 -23.90933,-46.2824 -23.91034,-46.2761 -23.91038,-46.27605 -23.91225,-46.27747 -23.91307,-46.27874 -23.91609,-46.28047 -23.91686,-46.28058 -23.91848,-46.2812 -23.91944,-46.28538 -23.9209,-46.28694 -23.92137,-46.28905 -23.91563,-46.28758 -23.91466,-46.2875 -23.9113,-46.28713 -23.91167,-46.28632 -23.91142,-46.28488 -23.91015)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'monte-cabrao';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Monte Serrat', 'monte-serrat', 'sp-santos-monte-serrat', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'monte-serrat' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32658 -23.93975,-46.32667 -23.94038,-46.32617 -23.9409,-46.32688 -23.94154,-46.33177 -23.94201,-46.3338 -23.94159,-46.33394 -23.94205,-46.33437 -23.94208,-46.33388 -23.93971,-46.33337 -23.93947,-46.33309 -23.93851,-46.33205 -23.93771,-46.33212 -23.93727,-46.32995 -23.937,-46.32672 -23.9385,-46.32633 -23.93947,-46.32658 -23.93975)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'monte-serrat';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Cachoeira', 'morro-cachoeira', 'sp-santos-morro-cachoeira', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'morro-cachoeira' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35793 -23.94402,-46.35801 -23.94513,-46.35865 -23.94648,-46.36044 -23.94887,-46.36171 -23.94977,-46.36191 -23.95089,-46.36294 -23.95264,-46.36575 -23.95259,-46.36513 -23.95174,-46.36511 -23.95124,-46.36551 -23.95108,-46.36429 -23.94862,-46.36317 -23.94752,-46.36226 -23.94812,-46.36099 -23.94765,-46.35941 -23.94597,-46.35962 -23.94473,-46.36257 -23.94401,-46.35824 -23.94204,-46.3575 -23.94269,-46.35793 -23.94402)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-cachoeira';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Caneleira', 'morro-caneleira', 'sp-santos-morro-caneleira', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'morro-caneleira' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36073 -23.94078,-46.36261 -23.94102,-46.36244 -23.94055,-46.36443 -23.94016,-46.36048 -23.93764,-46.35973 -23.9382,-46.35964 -23.93926,-46.35858 -23.93885,-46.35832 -23.93986,-46.35711 -23.94129,-46.36257 -23.94401,-46.3626 -23.94311,-46.36181 -23.94159,-46.36111 -23.94147,-46.36073 -23.94078)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-caneleira';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Chico de Paula', 'morro-chico-de-paula', 'sp-santos-morro-chico-de-paula', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'morro-chico-de-paula' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.355 -23.93373,-46.35384 -23.93468,-46.35377 -23.93515,-46.35298 -23.93528,-46.35272 -23.93528,-46.35321 -23.93706,-46.35357 -23.93701,-46.35411 -23.93835,-46.35655 -23.9361,-46.35645 -23.935,-46.35694 -23.93291,-46.35667 -23.93273,-46.355 -23.93373)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-chico-de-paula';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Embaré', 'morro-embare', 'sp-santos-morro-embare', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'morro-embare' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35721 -23.95373,-46.35579 -23.95434,-46.35548 -23.95493,-46.35591 -23.95757,-46.35722 -23.95875,-46.35814 -23.95903,-46.35986 -23.95902,-46.36239 -23.95263,-46.36013 -23.95231,-46.35861 -23.95279,-46.35721 -23.95373)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-embare';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Fontana', 'morro-fontana', 'sp-santos-morro-fontana', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'morro-fontana' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33578 -23.93836,-46.33585 -23.93801,-46.33533 -23.93782,-46.33362 -23.93763,-46.33337 -23.93618,-46.33234 -23.93702,-46.33172 -23.93696,-46.33171 -23.93723,-46.33212 -23.93727,-46.33205 -23.93771,-46.33339 -23.93909,-46.33338 -23.93959,-46.33375 -23.93979,-46.33533 -23.93911,-46.33534 -23.9394,-46.33608 -23.93939,-46.33629 -23.94008,-46.33737 -23.94043,-46.33652 -23.93997,-46.33578 -23.93836)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-fontana';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Jabaquara', 'morro-jabaquara', 'sp-santos-morro-jabaquara', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'morro-jabaquara' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34384 -23.94154,-46.34359 -23.9409,-46.34405 -23.94036,-46.34353 -23.9402,-46.34224 -23.9382,-46.33928 -23.93874,-46.33929 -23.93957,-46.33751 -23.9403,-46.33737 -23.94072,-46.33858 -23.94026,-46.33981 -23.93953,-46.34129 -23.93978,-46.34196 -23.94018,-46.34248 -23.94117,-46.34257 -23.94163,-46.34218 -23.942,-46.34436 -23.94322,-46.34364 -23.94392,-46.34302 -23.94395,-46.34242 -23.94535,-46.34161 -23.94556,-46.3419 -23.94651,-46.34348 -23.94772,-46.34632 -23.94726,-46.34625 -23.94661,-46.3454 -23.94604,-46.34575 -23.94268,-46.34384 -23.94154)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-jabaquara';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro José Menino', 'morro-jose-menino', 'sp-santos-morro-jose-menino', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'morro-jose-menino' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35567 -23.96659,-46.35577 -23.96627,-46.35706 -23.96603,-46.35986 -23.95902,-46.35777 -23.95904,-46.35623 -23.95797,-46.35582 -23.96022,-46.35617 -23.96101,-46.35527 -23.96336,-46.354 -23.96449,-46.35311 -23.96518,-46.35385 -23.96715,-46.35487 -23.96781,-46.35552 -23.9678,-46.35532 -23.96734,-46.35567 -23.96659)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-jose-menino';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Marapé', 'morro-marape', 'sp-santos-morro-marape', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'morro-marape' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34934 -23.95121,-46.35012 -23.95191,-46.34997 -23.95212,-46.35287 -23.95356,-46.35302 -23.95509,-46.35119 -23.95726,-46.3514 -23.95747,-46.351 -23.95814,-46.35076 -23.9584,-46.35299 -23.95913,-46.35591 -23.95757,-46.35548 -23.95493,-46.35579 -23.95434,-46.35721 -23.95373,-46.35543 -23.9529,-46.35542 -23.95203,-46.35516 -23.95212,-46.35523 -23.95171,-46.35474 -23.95115,-46.35202 -23.951,-46.34632 -23.94726,-46.34348 -23.94772,-46.34417 -23.94863,-46.34381 -23.94887,-46.34323 -23.94868,-46.34358 -23.94933,-46.34591 -23.95045,-46.34729 -23.9503,-46.34934 -23.95121)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-marape';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Nova Cintra', 'morro-nova-cintra', 'sp-santos-morro-nova-cintra', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'morro-nova-cintra' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35053 -23.94124,-46.34923 -23.94081,-46.34912 -23.9414,-46.34861 -23.94116,-46.34794 -23.94178,-46.34748 -23.94167,-46.34514 -23.94065,-46.34457 -23.93972,-46.34359 -23.9409,-46.34388 -23.94161,-46.34575 -23.94268,-46.3454 -23.94604,-46.34625 -23.94661,-46.34632 -23.94726,-46.35202 -23.951,-46.35474 -23.95115,-46.35523 -23.95171,-46.35516 -23.95212,-46.35542 -23.95203,-46.35543 -23.9529,-46.35721 -23.95373,-46.35861 -23.95279,-46.36013 -23.95231,-46.36294 -23.95264,-46.36191 -23.95089,-46.36195 -23.95011,-46.35999 -23.94834,-46.35801 -23.94513,-46.3575 -23.94269,-46.35824 -23.94204,-46.35545 -23.94029,-46.35555 -23.93983,-46.35432 -23.93907,-46.35294 -23.93911,-46.35207 -23.93952,-46.35211 -23.94001,-46.35053 -23.94124)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-nova-cintra';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Pacheco', 'morro-pacheco', 'sp-santos-morro-pacheco', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'morro-pacheco' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33781 -23.93295,-46.33675 -23.93365,-46.33928 -23.93536,-46.34062 -23.93488,-46.34144 -23.93501,-46.34174 -23.93364,-46.34058 -23.93263,-46.33985 -23.93048,-46.33829 -23.93197,-46.33781 -23.93295)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-pacheco';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Penha', 'morro-penha', 'sp-santos-morro-penha', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'morro-penha' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34587 -23.93163,-46.3461 -23.93129,-46.34523 -23.93095,-46.34594 -23.93004,-46.34405 -23.92963,-46.3424 -23.92994,-46.34157 -23.93105,-46.34112 -23.93108,-46.34045 -23.93021,-46.33985 -23.93048,-46.34043 -23.93167,-46.34058 -23.93263,-46.34183 -23.93375,-46.34145 -23.93433,-46.34144 -23.93501,-46.3417 -23.93507,-46.3428 -23.93429,-46.34416 -23.93446,-46.34549 -23.9332,-46.34494 -23.93252,-46.34587 -23.93163)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-penha';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Saboó', 'morro-saboo', 'sp-santos-morro-saboo', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'morro-saboo' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.3417 -23.93507,-46.34332 -23.9361,-46.34327 -23.9364,-46.34368 -23.93633,-46.34524 -23.93885,-46.34755 -23.9393,-46.35174 -23.93925,-46.35227 -23.9378,-46.35377 -23.93751,-46.35357 -23.93701,-46.35321 -23.93706,-46.35272 -23.93528,-46.35178 -23.93553,-46.35084 -23.93637,-46.35 -23.93566,-46.34868 -23.93537,-46.34733 -23.93641,-46.34616 -23.93644,-46.34539 -23.93572,-46.3457 -23.9353,-46.34538 -23.93524,-46.34555 -23.93496,-46.34493 -23.93419,-46.34504 -23.93358,-46.34416 -23.93446,-46.3428 -23.93429,-46.3417 -23.93507)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-saboo';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Santa Maria', 'morro-santa-maria', 'sp-santos-morro-santa-maria', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'morro-santa-maria' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35854 -23.93924,-46.35877 -23.93878,-46.35976 -23.93917,-46.35973 -23.9382,-46.36048 -23.93764,-46.36443 -23.94016,-46.36316 -23.93781,-46.36152 -23.93617,-46.36081 -23.93584,-46.36016 -23.93632,-46.35936 -23.93581,-46.35835 -23.93571,-46.35843 -23.9344,-46.35746 -23.93322,-46.35672 -23.93296,-46.35655 -23.9361,-46.35373 -23.93901,-46.35514 -23.93953,-46.35555 -23.93983,-46.35545 -23.94029,-46.35711 -23.94129,-46.35854 -23.93924)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-santa-maria';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Santa Terezinha', 'morro-santa-terezinha', 'sp-santos-morro-santa-terezinha', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'morro-santa-terezinha' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35076 -23.9584,-46.34996 -23.96009,-46.35023 -23.96099,-46.35008 -23.96223,-46.35311 -23.96518,-46.35527 -23.96336,-46.35617 -23.96101,-46.35582 -23.96022,-46.35623 -23.95797,-46.35591 -23.95757,-46.35299 -23.95913,-46.35076 -23.9584)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-santa-terezinha';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro São Bento', 'morro-sao-bento', 'sp-santos-morro-sao-bento', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'morro-sao-bento' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33585 -23.93801,-46.33575 -23.93881,-46.33652 -23.93997,-46.33765 -23.94033,-46.33929 -23.93957,-46.33928 -23.93874,-46.34224 -23.9382,-46.34353 -23.9402,-46.34405 -23.94036,-46.34483 -23.93955,-46.34542 -23.93953,-46.34432 -23.93883,-46.34504 -23.93865,-46.34368 -23.93633,-46.34327 -23.9364,-46.34332 -23.9361,-46.34115 -23.93493,-46.33928 -23.93536,-46.33675 -23.93365,-46.33528 -23.93442,-46.33337 -23.93618,-46.33375 -23.93774,-46.33585 -23.93801)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-sao-bento';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Nossa Senhora das Neves', 'nossa-senhora-das-neves', 'sp-santos-nossa-senhora-das-neves', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'nossa-senhora-das-neves' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.3212 -23.88028,-46.31964 -23.88178,-46.31594 -23.88404,-46.31665 -23.88487,-46.31708 -23.88421,-46.31799 -23.88511,-46.31906 -23.88503,-46.32053 -23.88562,-46.3215 -23.88692,-46.32445 -23.8879,-46.32522 -23.88944,-46.32717 -23.89052,-46.32943 -23.89086,-46.33079 -23.89242,-46.33111 -23.89446,-46.3304 -23.89517,-46.32764 -23.89653,-46.32803 -23.89942,-46.32895 -23.90213,-46.32784 -23.90406,-46.32794 -23.90443,-46.33081 -23.90375,-46.33198 -23.90182,-46.33189 -23.90133,-46.33229 -23.90085,-46.33278 -23.90084,-46.33288 -23.90147,-46.33329 -23.90166,-46.33805 -23.90175,-46.34011 -23.90283,-46.34145 -23.90312,-46.34259 -23.90279,-46.344 -23.90296,-46.34623 -23.90414,-46.34797 -23.90565,-46.34757 -23.90593,-46.3485 -23.9061,-46.3476 -23.90645,-46.348 -23.90699,-46.34963 -23.90753,-46.34972 -23.90613,-46.3472 -23.90357,-46.34595 -23.90314,-46.34542 -23.90262,-46.34567 -23.90225,-46.34478 -23.90181,-46.34464 -23.90263,-46.34357 -23.90261,-46.34254 -23.90205,-46.34156 -23.90268,-46.34045 -23.90224,-46.34018 -23.90244,-46.33915 -23.90202,-46.33869 -23.90134,-46.3372 -23.90101,-46.33694 -23.90047,-46.33802 -23.89991,-46.3384 -23.89984,-46.33844 -23.89905,-46.33946 -23.89884,-46.33994 -23.89812,-46.33976 -23.89757,-46.34014 -23.89725,-46.34007 -23.89663,-46.33922 -23.89478,-46.34004 -23.89262,-46.33974 -23.89248,-46.34036 -23.8924,-46.34031 -23.8915,-46.34155 -23.89119,-46.34092 -23.89069,-46.34098 -23.88928,-46.34054 -23.8894,-46.33986 -23.88887,-46.33978 -23.8882,-46.33872 -23.88859,-46.339 -23.88808,-46.33792 -23.88813,-46.33648 -23.88707,-46.33376 -23.88866,-46.33253 -23.88851,-46.32673 -23.88536,-46.32585 -23.8852,-46.3333 -23.88402,-46.33382 -23.88344,-46.33366 -23.88287,-46.33396 -23.88256,-46.33368 -23.88247,-46.3344 -23.88177,-46.33419 -23.88137,-46.33317 -23.88139,-46.33236 -23.88049,-46.33227 -23.87891,-46.33193 -23.87908,-46.33175 -23.8786,-46.33248 -23.87847,-46.33245 -23.87762,-46.33391 -23.87609,-46.33317 -23.87576,-46.33273 -23.87612,-46.3319 -23.87588,-46.33122 -23.87675,-46.32686 -23.87702,-46.32526 -23.87668,-46.32404 -23.87581,-46.32342 -23.87577,-46.32271 -23.87652,-46.32187 -23.87927,-46.3212 -23.88028)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'nossa-senhora-das-neves';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Outeirinho', 'outeirinho', 'sp-santos-outeirinho', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'outeirinho' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.307 -23.95691,-46.31206 -23.95667,-46.31168 -23.95265,-46.31292 -23.95254,-46.31289 -23.95204,-46.31479 -23.9509,-46.31817 -23.9506,-46.31728 -23.94128,-46.31759 -23.94123,-46.31728 -23.93996,-46.31683 -23.94002,-46.31624 -23.93831,-46.31492 -23.93711,-46.31389 -23.93697,-46.31168 -23.95004,-46.307 -23.95691)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'outeirinho';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Paquetá', 'paqueta', 'sp-santos-paqueta', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'paqueta' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32101 -23.9384,-46.32267 -23.93804,-46.32203 -23.93268,-46.31575 -23.93478,-46.31552 -23.93589,-46.31649 -23.93931,-46.32101 -23.9384)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'paqueta';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Piaçaguera', 'piacaguera', 'sp-santos-piacaguera', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'piacaguera' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37269 -23.90191,-46.37279 -23.89984,-46.37348 -23.89899,-46.37385 -23.89325,-46.37208 -23.89034,-46.37096 -23.89038,-46.36944 -23.89108,-46.36695 -23.89435,-46.36654 -23.89669,-46.36695 -23.89822,-46.3684 -23.90008,-46.36843 -23.90234,-46.36914 -23.90272,-46.37269 -23.90191)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'piacaguera';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Piratininga', 'piratininga', 'sp-santos-piratininga', true, 48)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'piratininga' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39134 -23.92721,-46.39564 -23.9251,-46.39331 -23.92429,-46.38712 -23.92515,-46.38492 -23.92552,-46.38511 -23.92679,-46.39074 -23.92751,-46.39134 -23.92721)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'piratininga';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Pompéia', 'pompeia', 'sp-santos-pompeia', true, 49)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'pompeia' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33897 -23.96686,-46.33917 -23.96943,-46.34561 -23.96906,-46.34547 -23.96419,-46.3442 -23.96379,-46.33831 -23.96134,-46.33897 -23.96686)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'pompeia';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Ponta da Praia', 'ponta-da-praia', 'sp-santos-ponta-da-praia', true, 50)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'ponta-da-praia' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.29532 -23.9865,-46.29459 -23.9876,-46.3028 -23.99166,-46.3039 -23.99163,-46.30537 -23.99137,-46.30779 -23.98978,-46.30952 -23.9843,-46.30972 -23.98408,-46.29881 -23.97591,-46.29398 -23.97911,-46.29398 -23.98069,-46.29532 -23.9865)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'ponta-da-praia';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Porto Alamoa', 'porto-alamoa', 'sp-santos-porto-alamoa', true, 51)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'porto-alamoa' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34571 -23.92263,-46.34793 -23.92272,-46.34879 -23.92664,-46.36227 -23.92432,-46.3624 -23.92578,-46.36286 -23.92567,-46.36315 -23.92511,-46.37193 -23.9238,-46.38077 -23.9225,-46.38059 -23.91978,-46.37741 -23.91738,-46.37615 -23.91741,-46.37588 -23.91676,-46.37424 -23.91723,-46.37374 -23.91812,-46.37144 -23.91992,-46.36299 -23.92171,-46.36002 -23.9229,-46.3592 -23.92282,-46.35839 -23.92334,-46.35702 -23.9229,-46.3564 -23.92017,-46.34571 -23.92201,-46.34571 -23.92263)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'porto-alamoa';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Porto Macuco', 'porto-macuco', 'sp-santos-porto-macuco', true, 52)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'porto-macuco' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.307 -23.95691,-46.30502 -23.95994,-46.29343 -23.97412,-46.29468 -23.97519,-46.30228 -23.96593,-46.30638 -23.9609,-46.30907 -23.96071,-46.30885 -23.95774,-46.30956 -23.95686,-46.307 -23.95691)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'porto-macuco';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Porto Paquetá', 'porto-paqueta', 'sp-santos-porto-paqueta', true, 53)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'porto-paqueta' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.31389 -23.93697,-46.31492 -23.93711,-46.31595 -23.93818,-46.31552 -23.93589,-46.31575 -23.93478,-46.32044 -23.93306,-46.32337 -23.93239,-46.32691 -23.93226,-46.32665 -23.93176,-46.32101 -23.93227,-46.31534 -23.93426,-46.31428 -23.93465,-46.31389 -23.93697)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'porto-paqueta';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Porto Ponta da Praia', 'porto-ponta-da-praia', 'sp-santos-porto-ponta-da-praia', true, 54)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'porto-ponta-da-praia' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.29459 -23.9876,-46.29532 -23.9865,-46.29393 -23.97971,-46.29407 -23.97617,-46.29468 -23.97519,-46.29332 -23.97424,-46.2933 -23.97524,-46.29179 -23.97646,-46.29079 -23.97975,-46.29191 -23.98517,-46.2929 -23.98498,-46.29324 -23.98614,-46.29376 -23.98609,-46.29352 -23.98637,-46.29384 -23.98695,-46.29427 -23.98664,-46.29459 -23.9876)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'porto-ponta-da-praia';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Porto Saboó', 'porto-saboo', 'sp-santos-porto-saboo', true, 55)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'porto-saboo' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34571 -23.92263,-46.34384 -23.92291,-46.34302 -23.92377,-46.34225 -23.92383,-46.34262 -23.92438,-46.33558 -23.92694,-46.3348 -23.92858,-46.33436 -23.92875,-46.33504 -23.93049,-46.33934 -23.9294,-46.33985 -23.93048,-46.34192 -23.92937,-46.34416 -23.92942,-46.3458 -23.92972,-46.34771 -23.93073,-46.34961 -23.93069,-46.34793 -23.92272,-46.34571 -23.92263)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'porto-saboo';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Porto Valongo', 'porto-valongo', 'sp-santos-porto-valongo', true, 56)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'porto-valongo' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32665 -23.93176,-46.32691 -23.93226,-46.33086 -23.93162,-46.33249 -23.93098,-46.33463 -23.92981,-46.33436 -23.92875,-46.3313 -23.92808,-46.33254 -23.92999,-46.32951 -23.93117,-46.32665 -23.93176)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'porto-valongo';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Quilombo', 'quilombo', 'sp-santos-quilombo', true, 57)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'quilombo' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37531 -23.8697,-46.37483 -23.86818,-46.3711 -23.86606,-46.36987 -23.86463,-46.36894 -23.86177,-46.3695 -23.85982,-46.36733 -23.85737,-46.36641 -23.85761,-46.36111 -23.85718,-46.35957 -23.86029,-46.36 -23.8637,-46.36275 -23.86873,-46.36398 -23.86929,-46.36567 -23.86942,-46.36563 -23.881,-46.36603 -23.88164,-46.36806 -23.88229,-46.37173 -23.88235,-46.37271 -23.88208,-46.37443 -23.88049,-46.37444 -23.87857,-46.37211 -23.87455,-46.37135 -23.8742,-46.3708 -23.871,-46.37113 -23.87071,-46.37166 -23.87104,-46.37305 -23.87043,-46.37422 -23.87054,-46.37531 -23.8697)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'quilombo';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Rádio Clube', 'radio-clube', 'sp-santos-radio-clube', true, 58)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'radio-clube' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.3854 -23.94398,-46.38594 -23.9437,-46.38759 -23.9439,-46.38882 -23.94349,-46.39154 -23.94142,-46.39162 -23.94043,-46.38611 -23.93599,-46.38301 -23.93513,-46.3819 -23.93602,-46.38072 -23.9368,-46.38124 -23.93779,-46.37742 -23.94042,-46.37725 -23.94131,-46.37762 -23.94286,-46.37848 -23.94347,-46.3802 -23.94381,-46.38075 -23.94472,-46.38262 -23.94343,-46.38346 -23.94436,-46.38449 -23.94471,-46.38468 -23.94431,-46.38511 -23.94461,-46.3854 -23.94398)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'radio-clube';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Saboó', 'saboo', 'sp-santos-saboo', true, 59)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'saboo' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.355 -23.93373,-46.35667 -23.93273,-46.35746 -23.93322,-46.35832 -23.93454,-46.35846 -23.93436,-46.35526 -23.92989,-46.34852 -23.93079,-46.34736 -23.93062,-46.3458 -23.92972,-46.34361 -23.92935,-46.34192 -23.92937,-46.3404 -23.93009,-46.34125 -23.93108,-46.3424 -23.92994,-46.34405 -23.92963,-46.34543 -23.92986,-46.346 -23.93016,-46.34528 -23.93066,-46.3456 -23.93105,-46.3461 -23.93129,-46.34496 -23.93248,-46.34552 -23.93307,-46.34493 -23.93419,-46.34555 -23.93496,-46.34538 -23.93524,-46.3457 -23.9353,-46.34539 -23.93572,-46.34616 -23.93644,-46.34733 -23.93641,-46.34868 -23.93537,-46.35 -23.93566,-46.35084 -23.93637,-46.35211 -23.93524,-46.35377 -23.93515,-46.35384 -23.93468,-46.355 -23.93373)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'saboo';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Santa Maria', 'santa-maria', 'sp-santos-santa-maria', true, 60)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'santa-maria' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36971 -23.94561,-46.37261 -23.94363,-46.37188 -23.9428,-46.372 -23.94223,-46.37419 -23.94086,-46.37034 -23.93601,-46.3696 -23.93547,-46.36934 -23.93573,-46.36759 -23.9372,-46.36768 -23.93769,-46.36459 -23.9403,-46.36917 -23.94601,-46.36971 -23.94561)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'santa-maria';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'São Jorge', 'sao-jorge', 'sp-santos-sao-jorge', true, 61)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'sao-jorge' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36504 -23.95011,-46.36552 -23.95114,-46.36517 -23.95115,-46.36513 -23.95174,-46.36575 -23.95259,-46.37344 -23.95128,-46.36917 -23.94601,-46.36807 -23.94467,-46.36383 -23.94684,-46.36317 -23.94752,-46.36324 -23.94784,-46.36412 -23.94828,-46.36504 -23.95011)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'sao-jorge';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'São Manoel', 'sao-manoel', 'sp-santos-sao-manoel', true, 62)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'sao-manoel' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.3838 -23.93049,-46.38553 -23.92942,-46.38922 -23.92891,-46.39074 -23.92751,-46.38223 -23.92647,-46.37762 -23.92652,-46.37798 -23.92926,-46.37813 -23.93061,-46.37894 -23.93115,-46.38063 -23.93146,-46.38122 -23.93197,-46.38182 -23.93377,-46.38271 -23.93485,-46.38344 -23.93424,-46.38373 -23.93326,-46.38347 -23.93255,-46.38408 -23.93123,-46.3838 -23.93049)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'sao-manoel';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Trindade', 'trindade', 'sp-santos-trindade', true, 63)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'trindade' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.26198 -23.92095,-46.26252 -23.91969,-46.26382 -23.91835,-46.26567 -23.91771,-46.26718 -23.9178,-46.26856 -23.91717,-46.26841 -23.91676,-46.26657 -23.91601,-46.26568 -23.91488,-46.26517 -23.91479,-46.26544 -23.91422,-46.26484 -23.91334,-46.26573 -23.9126,-46.26575 -23.91219,-46.26434 -23.9121,-46.26439 -23.91138,-46.26353 -23.91123,-46.26302 -23.91045,-46.26269 -23.90807,-46.26441 -23.90555,-46.26378 -23.90505,-46.26399 -23.90452,-46.26611 -23.90409,-46.26759 -23.90252,-46.26846 -23.90227,-46.26843 -23.90177,-46.26931 -23.90119,-46.27026 -23.90145,-46.27177 -23.90252,-46.27312 -23.90264,-46.27358 -23.90308,-46.27281 -23.90366,-46.27215 -23.90503,-46.27031 -23.90421,-46.26954 -23.90448,-46.26919 -23.90735,-46.2714 -23.90846,-46.27174 -23.90805,-46.27258 -23.90816,-46.27475 -23.90562,-46.2761 -23.906,-46.27648 -23.90684,-46.27696 -23.90671,-46.27651 -23.9049,-46.27989 -23.90389,-46.28195 -23.90213,-46.28217 -23.90165,-46.28101 -23.90073,-46.28185 -23.90026,-46.28135 -23.89953,-46.28121 -23.89792,-46.28039 -23.89632,-46.27908 -23.89555,-46.27983 -23.89473,-46.27881 -23.8932,-46.27473 -23.89354,-46.27297 -23.89188,-46.27164 -23.89161,-46.26296 -23.89404,-46.26197 -23.89459,-46.26034 -23.89717,-46.25857 -23.89832,-46.25089 -23.90036,-46.24903 -23.90044,-46.24802 -23.90011,-46.24776 -23.90264,-46.23821 -23.90275,-46.23611 -23.90611,-46.23598 -23.90688,-46.23663 -23.90813,-46.23875 -23.91002,-46.24007 -23.90997,-46.24267 -23.90879,-46.2465 -23.90902,-46.2461 -23.90745,-46.24566 -23.9072,-46.24375 -23.90741,-46.24351 -23.90693,-46.24376 -23.90611,-46.24448 -23.90633,-46.24495 -23.90597,-46.24448 -23.90506,-46.24531 -23.90454,-46.2462 -23.90496,-46.24684 -23.9037,-46.24747 -23.9034,-46.24949 -23.90317,-46.25155 -23.90359,-46.253 -23.90523,-46.25432 -23.90863,-46.25405 -23.91003,-46.25235 -23.91058,-46.25232 -23.91106,-46.25312 -23.91208,-46.25204 -23.91321,-46.25163 -23.91317,-46.24968 -23.91114,-46.24957 -23.91064,-46.25017 -23.90962,-46.24994 -23.90953,-46.2494 -23.91068,-46.24957 -23.91165,-46.24759 -23.912,-46.24687 -23.9126,-46.24779 -23.91377,-46.24789 -23.91525,-46.24857 -23.91699,-46.2494 -23.91766,-46.25047 -23.91796,-46.25261 -23.91633,-46.25263 -23.91478,-46.25375 -23.91363,-46.25336 -23.91288,-46.25382 -23.91246,-46.25354 -23.91126,-46.25439 -23.91111,-46.2566 -23.91276,-46.25719 -23.91104,-46.25844 -23.91048,-46.25835 -23.90969,-46.25754 -23.90918,-46.25764 -23.9084,-46.25712 -23.90774,-46.25742 -23.90697,-46.25696 -23.90654,-46.25744 -23.90594,-46.25814 -23.90615,-46.2581 -23.90553,-46.25915 -23.90564,-46.25943 -23.90605,-46.25882 -23.90641,-46.25873 -23.90716,-46.25927 -23.90791,-46.25908 -23.90841,-46.25983 -23.90931,-46.25973 -23.91013,-46.26078 -23.91052,-46.26001 -23.91223,-46.26071 -23.91282,-46.26101 -23.91369,-46.26056 -23.91413,-46.25893 -23.91447,-46.2582 -23.91551,-46.25668 -23.9161,-46.25631 -23.91673,-46.25677 -23.91807,-46.25609 -23.91873,-46.25862 -23.91959,-46.25974 -23.91949,-46.26198 -23.92095)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'trindade';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Valongo', 'valongo', 'sp-santos-valongo', true, 64)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'valongo' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33463 -23.92981,-46.33301 -23.93072,-46.33456 -23.93309,-46.33723 -23.93177,-46.33986 -23.93035,-46.33934 -23.9294,-46.33504 -23.93049,-46.33463 -23.92981)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'valongo';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Vila Belmiro', 'vila-belmiro', 'sp-santos-vila-belmiro', true, 65)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'vila-belmiro' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33212 -23.95255,-46.34436 -23.95514,-46.34397 -23.95214,-46.34248 -23.95105,-46.33813 -23.94834,-46.33065 -23.94934,-46.33106 -23.95233,-46.33212 -23.95255)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'vila-belmiro';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Vila Haddad', 'vila-haddad', 'sp-santos-vila-haddad', true, 66)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'vila-haddad' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35526 -23.92989,-46.35749 -23.93266,-46.35926 -23.93363,-46.35963 -23.93169,-46.36012 -23.92942,-46.35945 -23.92917,-46.35526 -23.92989)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'vila-haddad';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Vila Hayden', 'vila-hayden', 'sp-santos-vila-hayden', true, 67)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'vila-hayden' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.31893 -23.96534,-46.31767 -23.96664,-46.31821 -23.96738,-46.31964 -23.96687,-46.31937 -23.96362,-46.31829 -23.96485,-46.31893 -23.96534)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'vila-hayden';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Vila Matias', 'vila-matias', 'sp-santos-vila-matias', true, 68)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'vila-matias' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32713 -23.94977,-46.33813 -23.94834,-46.33581 -23.94685,-46.33475 -23.94249,-46.33394 -23.94205,-46.3338 -23.94159,-46.33177 -23.94201,-46.32888 -23.94182,-46.32667 -23.94148,-46.3263 -23.94077,-46.32598 -23.94078,-46.3263 -23.94342,-46.32518 -23.94357,-46.32308 -23.94374,-46.32019 -23.94275,-46.31741 -23.94289,-46.31817 -23.9506,-46.32713 -23.94977)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'vila-matias';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Vila Nova', 'vila-nova', 'sp-santos-vila-nova', true, 69)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'vila-nova' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.31729 -23.94209,-46.31741 -23.94289,-46.32019 -23.94275,-46.32308 -23.94374,-46.3263 -23.94342,-46.32558 -23.93747,-46.31649 -23.93931,-46.31683 -23.94002,-46.31728 -23.93996,-46.31759 -23.94123,-46.31718 -23.94129,-46.31729 -23.94209)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'vila-nova';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Vila Progresso', 'vila-progresso', 'sp-santos-vila-progresso', true, 70)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'santos' AND slug = 'vila-progresso' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34923 -23.94081,-46.35053 -23.94124,-46.35211 -23.94001,-46.35207 -23.93952,-46.35373 -23.93901,-46.35411 -23.93835,-46.35377 -23.93751,-46.35227 -23.9378,-46.35174 -23.93925,-46.34666 -23.93918,-46.34504 -23.93865,-46.34432 -23.93883,-46.34542 -23.93953,-46.34458 -23.93969,-46.34514 -23.94065,-46.34748 -23.94167,-46.34794 -23.94178,-46.34861 -23.94116,-46.34912 -23.9414,-46.34923 -23.94081)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'vila-progresso';

-- Município: São Bernardo do Campo (SP) — 34 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'sao-bernardo-do-campo', 'São Bernardo do Campo', '/maps/sp-sao-bernardo-do-campo.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Alto da Serra', 'alto-da-serra', 'sp-sao-bernardo-do-campo-alto-da-serra', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'alto-da-serra' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.44417 -23.83012,-46.44387 -23.8307,-46.44144 -23.82986,-46.44023 -23.83105,-46.43883 -23.83136,-46.43968 -23.83245,-46.44099 -23.83332,-46.43982 -23.83301,-46.43939 -23.83322,-46.44011 -23.83423,-46.44116 -23.83487,-46.4411 -23.8357,-46.44195 -23.83712,-46.44206 -23.83913,-46.44386 -23.841,-46.4426 -23.8417,-46.44164 -23.84061,-46.43954 -23.83961,-46.43901 -23.83983,-46.43879 -23.8414,-46.4379 -23.84258,-46.43959 -23.84411,-46.44111 -23.84731,-46.44229 -23.84831,-46.44276 -23.8495,-46.44368 -23.85025,-46.44698 -23.85084,-46.4485 -23.85164,-46.45135 -23.85144,-46.45191 -23.85178,-46.45237 -23.85279,-46.45455 -23.85391,-46.4561 -23.85719,-46.45719 -23.8581,-46.45707 -23.85882,-46.45761 -23.86015,-46.45858 -23.86045,-46.45895 -23.86246,-46.4597 -23.86318,-46.45973 -23.86463,-46.45846 -23.86529,-46.45862 -23.86614,-46.4599 -23.86609,-46.46422 -23.86249,-46.46546 -23.86091,-46.46583 -23.86101,-46.46731 -23.86412,-46.46816 -23.86487,-46.46788 -23.86533,-46.46668 -23.86514,-46.4664 -23.86558,-46.46713 -23.86732,-46.46731 -23.8694,-46.46788 -23.87098,-46.46878 -23.8714,-46.46971 -23.87326,-46.47098 -23.87334,-46.47176 -23.87424,-46.47283 -23.87458,-46.47342 -23.87597,-46.47434 -23.8766,-46.47443 -23.87778,-46.47485 -23.87851,-46.47661 -23.8793,-46.47807 -23.87919,-46.48165 -23.88472,-46.48287 -23.88584,-46.48444 -23.88567,-46.48458 -23.88507,-46.48354 -23.88408,-46.48525 -23.88345,-46.48769 -23.88456,-46.48717 -23.88266,-46.48797 -23.88089,-46.48772 -23.87782,-46.48897 -23.87676,-46.48946 -23.87524,-46.4915 -23.87431,-46.49006 -23.87325,-46.48956 -23.87166,-46.4929 -23.86955,-46.49605 -23.86489,-46.50271 -23.85871,-46.50388 -23.85603,-46.50437 -23.85122,-46.49679 -23.84508,-46.49438 -23.84228,-46.4887 -23.83874,-46.48838 -23.83914,-46.48902 -23.83952,-46.48831 -23.83987,-46.48828 -23.84033,-46.48758 -23.84035,-46.48741 -23.84165,-46.48805 -23.84176,-46.48869 -23.84121,-46.48913 -23.84208,-46.49022 -23.84192,-46.49006 -23.84258,-46.49076 -23.84245,-46.49097 -23.84285,-46.49146 -23.84237,-46.49207 -23.84269,-46.49298 -23.84157,-46.49323 -23.84187,-46.49278 -23.84226,-46.49276 -23.84291,-46.49365 -23.84293,-46.49429 -23.84239,-46.49445 -23.84261,-46.49319 -23.84353,-46.49341 -23.84417,-46.49418 -23.84464,-46.49433 -23.84534,-46.49405 -23.84473,-46.49317 -23.84458,-46.49282 -23.84383,-46.49193 -23.8434,-46.49099 -23.8437,-46.49067 -23.84427,-46.49048 -23.84363,-46.48989 -23.84331,-46.48938 -23.84334,-46.48926 -23.84368,-46.49001 -23.84475,-46.48926 -23.84555,-46.49003 -23.84577,-46.49058 -23.84503,-46.49087 -23.84526,-46.4897 -23.84659,-46.49042 -23.84677,-46.49021 -23.84735,-46.49127 -23.84714,-46.49037 -23.84867,-46.49095 -23.84927,-46.4912 -23.8488,-46.49166 -23.84886,-46.49192 -23.84969,-46.49248 -23.84976,-46.49238 -23.85026,-46.49353 -23.85027,-46.49353 -23.8509,-46.4944 -23.85086,-46.4965 -23.85173,-46.49362 -23.85154,-46.49357 -23.85208,-46.49434 -23.85255,-46.49438 -23.85301,-46.49592 -23.85295,-46.49493 -23.8535,-46.49632 -23.85473,-46.49579 -23.85481,-46.49636 -23.85491,-46.49575 -23.85506,-46.49485 -23.85445,-46.49456 -23.85477,-46.49389 -23.85474,-46.49441 -23.85565,-46.49393 -23.85557,-46.49382 -23.85619,-46.4946 -23.857,-46.49522 -23.85679,-46.49523 -23.85644,-46.49588 -23.8566,-46.49597 -23.8562,-46.49562 -23.85608,-46.49606 -23.85599,-46.49632 -23.85631,-46.49673 -23.85593,-46.4964 -23.85666,-46.49663 -23.85699,-46.49703 -23.85661,-46.49817 -23.85665,-46.49847 -23.85647,-46.49825 -23.85609,-46.49919 -23.85613,-46.49833 -23.85741,-46.4995 -23.85908,-46.49878 -23.85948,-46.49623 -23.85772,-46.49528 -23.85781,-46.495 -23.85802,-46.49536 -23.85843,-46.49437 -23.85983,-46.49451 -23.86013,-46.49395 -23.85901,-46.4934 -23.85907,-46.49371 -23.85859,-46.49459 -23.85831,-46.49453 -23.85775,-46.49378 -23.85733,-46.49351 -23.85671,-46.49295 -23.85732,-46.49264 -23.85655,-46.4933 -23.85566,-46.49241 -23.85543,-46.49261 -23.85482,-46.49227 -23.85444,-46.4915 -23.85561,-46.49176 -23.85616,-46.49158 -23.85833,-46.49051 -23.85833,-46.49002 -23.8589,-46.49019 -23.85936,-46.48982 -23.85919,-46.48969 -23.85991,-46.48896 -23.86058,-46.48908 -23.86031,-46.4888 -23.86026,-46.48928 -23.85993,-46.48899 -23.85934,-46.4893 -23.8589,-46.48745 -23.85899,-46.48804 -23.85848,-46.48837 -23.85867,-46.49005 -23.85824,-46.48996 -23.85754,-46.49064 -23.85777,-46.49088 -23.85745,-46.49053 -23.85701,-46.49069 -23.85666,-46.48992 -23.85562,-46.4891 -23.85544,-46.48949 -23.85539,-46.4892 -23.855,-46.49082 -23.85536,-46.49076 -23.85486,-46.49023 -23.85465,-46.49031 -23.85427,-46.49165 -23.8542,-46.49062 -23.85205,-46.48982 -23.85276,-46.48908 -23.85256,-46.48879 -23.85289,-46.48876 -23.85063,-46.48843 -23.84986,-46.48795 -23.84968,-46.48871 -23.84945,-46.48759 -23.84826,-46.48679 -23.84838,-46.48659 -23.8481,-46.48675 -23.84737,-46.48724 -23.84699,-46.48689 -23.84651,-46.48711 -23.84601,-46.48657 -23.84624,-46.48613 -23.84534,-46.48564 -23.84515,-46.48472 -23.84529,-46.48446 -23.84609,-46.48644 -23.84705,-46.48671 -23.84777,-46.4858 -23.84726,-46.48531 -23.84736,-46.48492 -23.84693,-46.48426 -23.84715,-46.48428 -23.84773,-46.48527 -23.84806,-46.4855 -23.84862,-46.48483 -23.84852,-46.48542 -23.84909,-46.48604 -23.84913,-46.48698 -23.85009,-46.48819 -23.8505,-46.48747 -23.85153,-46.48808 -23.85173,-46.48774 -23.85206,-46.48819 -23.85277,-46.48768 -23.85259,-46.48765 -23.85295,-46.48696 -23.85257,-46.48676 -23.85195,-46.48553 -23.85153,-46.48604 -23.85211,-46.48595 -23.85237,-46.48541 -23.85209,-46.48536 -23.85289,-46.48616 -23.85328,-46.48579 -23.85373,-46.48678 -23.85344,-46.48698 -23.85405,-46.48648 -23.85396,-46.48637 -23.85482,-46.48597 -23.85448,-46.48488 -23.85449,-46.4847 -23.85522,-46.48429 -23.85536,-46.48487 -23.85408,-46.48435 -23.85367,-46.48404 -23.85383,-46.4842 -23.85294,-46.48289 -23.85237,-46.48259 -23.85256,-46.48256 -23.85204,-46.48176 -23.85187,-46.48199 -23.85208,-46.48176 -23.85231,-46.48256 -23.85268,-46.48253 -23.85327,-46.48194 -23.85307,-46.48185 -23.85357,-46.48142 -23.85351,-46.48127 -23.85383,-46.48069 -23.85357,-46.48028 -23.85437,-46.48071 -23.85461,-46.48187 -23.85422,-46.4816 -23.85489,-46.48259 -23.85524,-46.48215 -23.85581,-46.48249 -23.85607,-46.48093 -23.85684,-46.48092 -23.8562,-46.48027 -23.85537,-46.48046 -23.85464,-46.47998 -23.85491,-46.47941 -23.85462,-46.47874 -23.8555,-46.4793 -23.85601,-46.47722 -23.85641,-46.47778 -23.85715,-46.47824 -23.85715,-46.4759 -23.85808,-46.47586 -23.85836,-46.47714 -23.85811,-46.47783 -23.85829,-46.4777 -23.85863,-46.47872 -23.85846,-46.47802 -23.85908,-46.47912 -23.85899,-46.48018 -23.85948,-46.48035 -23.85913,-46.48174 -23.8599,-46.48151 -23.86026,-46.48204 -23.86038,-46.48197 -23.86064,-46.48321 -23.86052,-46.4846 -23.86099,-46.48375 -23.86188,-46.4838 -23.86137,-46.4823 -23.86088,-46.482 -23.86231,-46.48173 -23.86113,-46.48124 -23.86085,-46.48117 -23.8618,-46.48077 -23.86194,-46.48071 -23.86237,-46.48151 -23.86319,-46.4813 -23.86328,-46.47982 -23.86222,-46.48042 -23.86157,-46.48063 -23.86061,-46.47929 -23.8603,-46.47879 -23.85947,-46.47801 -23.85971,-46.47888 -23.86098,-46.47794 -23.86108,-46.47722 -23.86024,-46.47656 -23.86065,-46.47639 -23.85948,-46.47586 -23.8593,-46.47603 -23.86,-46.47542 -23.86061,-46.47597 -23.86057,-46.47565 -23.86096,-46.47669 -23.86187,-46.47636 -23.86202,-46.47653 -23.86262,-46.47629 -23.86267,-46.4757 -23.86175,-46.47563 -23.86215,-46.47528 -23.86202,-46.47515 -23.86145,-46.47449 -23.86184,-46.47393 -23.86156,-46.47382 -23.86108,-46.47429 -23.86096,-46.47385 -23.86051,-46.4745 -23.86011,-46.47384 -23.85945,-46.47394 -23.85833,-46.47327 -23.85934,-46.47358 -23.85971,-46.4728 -23.85973,-46.47259 -23.85906,-46.47248 -23.86022,-46.47187 -23.8602,-46.47141 -23.86094,-46.47078 -23.86117,-46.47167 -23.86112,-46.47147 -23.86136,-46.47228 -23.86224,-46.47302 -23.86214,-46.4737 -23.86259,-46.47309 -23.863,-46.47336 -23.86351,-46.47498 -23.86453,-46.47423 -23.86528,-46.47268 -23.86542,-46.47325 -23.86678,-46.4731 -23.8674,-46.47381 -23.86762,-46.47423 -23.86833,-46.47355 -23.86884,-46.47236 -23.8677,-46.47079 -23.86718,-46.47078 -23.86686,-46.47131 -23.86669,-46.4708 -23.86629,-46.47087 -23.8634,-46.47012 -23.86309,-46.46987 -23.86437,-46.47026 -23.86461,-46.47026 -23.86543,-46.47069 -23.86571,-46.47073 -23.8663,-46.47037 -23.86651,-46.47071 -23.86719,-46.47004 -23.86745,-46.4693 -23.86726,-46.46897 -23.86846,-46.46847 -23.86864,-46.46873 -23.86751,-46.46805 -23.86593,-46.46843 -23.86489,-46.468 -23.86288,-46.46875 -23.86293,-46.46835 -23.86261,-46.46894 -23.86222,-46.46912 -23.86145,-46.46864 -23.8609,-46.46816 -23.86094,-46.46827 -23.86037,-46.46786 -23.85952,-46.46664 -23.85939,-46.46657 -23.85873,-46.46752 -23.85851,-46.46374 -23.85721,-46.46329 -23.85743,-46.46315 -23.85848,-46.4628 -23.85855,-46.46288 -23.8593,-46.46188 -23.85896,-46.46117 -23.8591,-46.46106 -23.85861,-46.45985 -23.85875,-46.4598 -23.8583,-46.46127 -23.85826,-46.46145 -23.85779,-46.46028 -23.85659,-46.45897 -23.85613,-46.46177 -23.85643,-46.46204 -23.85677,-46.46179 -23.85756,-46.46227 -23.85829,-46.46295 -23.85825,-46.46296 -23.85731,-46.46372 -23.85685,-46.46366 -23.8564,-46.46469 -23.85704,-46.46545 -23.8566,-46.46572 -23.85688,-46.46613 -23.85665,-46.46555 -23.85582,-46.46549 -23.85652,-46.46487 -23.85671,-46.4632 -23.85553,-46.46311 -23.85483,-46.46233 -23.85448,-46.46177 -23.85468,-46.46121 -23.85377,-46.46267 -23.85416,-46.46297 -23.85456,-46.4634 -23.85401,-46.46377 -23.85452,-46.46359 -23.85513,-46.46397 -23.85498,-46.46432 -23.85537,-46.46456 -23.85506,-46.46507 -23.85545,-46.46543 -23.85493,-46.46631 -23.85558,-46.46625 -23.85649,-46.46701 -23.85627,-46.46761 -23.85561,-46.46806 -23.856,-46.46786 -23.85626,-46.46814 -23.85687,-46.46857 -23.85593,-46.46919 -23.85666,-46.47095 -23.85615,-46.46945 -23.85586,-46.46924 -23.85486,-46.46866 -23.85483,-46.4683 -23.85419,-46.46823 -23.8539,-46.46892 -23.85376,-46.46836 -23.85297,-46.46709 -23.85354,-46.46702 -23.85256,-46.46778 -23.85232,-46.4677 -23.85191,-46.47147 -23.85361,-46.47236 -23.85438,-46.47261 -23.85513,-46.47328 -23.85436,-46.47382 -23.85434,-46.47373 -23.85385,-46.47291 -23.85356,-46.4731 -23.85276,-46.4726 -23.85333,-46.47225 -23.85261,-46.47037 -23.85241,-46.46951 -23.85189,-46.46943 -23.85096,-46.46863 -23.8508,-46.46853 -23.85039,-46.46916 -23.85056,-46.46921 -23.85017,-46.46966 -23.85068,-46.47105 -23.85046,-46.47218 -23.85081,-46.47185 -23.84999,-46.47094 -23.84946,-46.47083 -23.84902,-46.47134 -23.84881,-46.47296 -23.84938,-46.47314 -23.84891,-46.47366 -23.84916,-46.4729 -23.84836,-46.47154 -23.84815,-46.4721 -23.848,-46.47226 -23.84751,-46.47193 -23.84744,-46.47226 -23.84694,-46.47376 -23.8472,-46.47376 -23.84803,-46.47419 -23.84799,-46.47484 -23.84883,-46.47447 -23.84987,-46.47555 -23.85068,-46.47535 -23.85107,-46.47608 -23.85174,-46.47531 -23.85175,-46.47612 -23.85195,-46.47562 -23.85258,-46.47657 -23.8522,-46.47563 -23.85076,-46.47643 -23.85025,-46.47652 -23.85108,-46.47678 -23.85096,-46.47686 -23.85134,-46.47707 -23.85111,-46.47732 -23.85152,-46.47793 -23.85106,-46.47779 -23.85172,-46.47873 -23.85166,-46.47859 -23.85099,-46.4789 -23.8508,-46.47858 -23.85039,-46.47767 -23.85069,-46.47727 -23.85026,-46.47797 -23.85042,-46.47771 -23.84959,-46.47837 -23.84958,-46.47789 -23.84917,-46.47727 -23.84942,-46.477 -23.84894,-46.47638 -23.84907,-46.47634 -23.84859,-46.47677 -23.84862,-46.47675 -23.848,-46.47588 -23.84801,-46.47671 -23.84727,-46.47745 -23.84763,-46.47745 -23.84719,-46.47654 -23.84677,-46.47535 -23.84726,-46.47464 -23.84675,-46.47547 -23.8466,-46.47544 -23.84632,-46.47384 -23.84616,-46.47446 -23.84565,-46.47402 -23.84527,-46.47463 -23.84525,-46.47468 -23.8448,-46.47583 -23.84583,-46.47631 -23.8453,-46.47619 -23.84468,-46.47659 -23.84466,-46.47685 -23.84412,-46.47626 -23.84388,-46.4761 -23.84222,-46.47424 -23.84263,-46.4738 -23.84304,-46.47403 -23.84352,-46.47306 -23.84276,-46.47361 -23.84182,-46.47301 -23.84099,-46.47298 -23.8418,-46.47212 -23.84298,-46.47229 -23.84329,-46.47175 -23.84419,-46.47073 -23.84361,-46.4706 -23.84393,-46.4714 -23.845,-46.47131 -23.84607,-46.4708 -23.8466,-46.46889 -23.84748,-46.46881 -23.84788,-46.46832 -23.84758,-46.46847 -23.84711,-46.46919 -23.84696,-46.46885 -23.84641,-46.46958 -23.84623,-46.46987 -23.84541,-46.46961 -23.84463,-46.46926 -23.84453,-46.46934 -23.8435,-46.46884 -23.84288,-46.46934 -23.8427,-46.46944 -23.84214,-46.46881 -23.84181,-46.46858 -23.8428,-46.46808 -23.84275,-46.46647 -23.84401,-46.46646 -23.84466,-46.46581 -23.84426,-46.4662 -23.84531,-46.46545 -23.84528,-46.46382 -23.84647,-46.4632 -23.84646,-46.46304 -23.84678,-46.46359 -23.84698,-46.46277 -23.84717,-46.46254 -23.84843,-46.46184 -23.84848,-46.46136 -23.84678,-46.46233 -23.84667,-46.46248 -23.84609,-46.4633 -23.84571,-46.46419 -23.84426,-46.46296 -23.84329,-46.46275 -23.84246,-46.46524 -23.8434,-46.46456 -23.84225,-46.46549 -23.84227,-46.46541 -23.84141,-46.46581 -23.84107,-46.46631 -23.84131,-46.46636 -23.84104,-46.46541 -23.84087,-46.4666 -23.84027,-46.46643 -23.84005,-46.46597 -23.84027,-46.4655 -23.83964,-46.46649 -23.83948,-46.46605 -23.8389,-46.46643 -23.83872,-46.46628 -23.83843,-46.46573 -23.83812,-46.46526 -23.83806,-46.4651 -23.83866,-46.46416 -23.83848,-46.4638 -23.83883,-46.46356 -23.83827,-46.46466 -23.83802,-46.46445 -23.83757,-46.46413 -23.83751,-46.46296 -23.83861,-46.4628 -23.83804,-46.46199 -23.83832,-46.46241 -23.83783,-46.46371 -23.83755,-46.4638 -23.8372,-46.46227 -23.83731,-46.46306 -23.83692,-46.46309 -23.83658,-46.46194 -23.83577,-46.46157 -23.83505,-46.4618 -23.83469,-46.46259 -23.83516,-46.4629 -23.83419,-46.46375 -23.8343,-46.46356 -23.83571,-46.46477 -23.83715,-46.46429 -23.83522,-46.46498 -23.83547,-46.46541 -23.83513,-46.46545 -23.83556,-46.46617 -23.83518,-46.4656 -23.83605,-46.4662 -23.83597,-46.4668 -23.83501,-46.46656 -23.83573,-46.46698 -23.83631,-46.46609 -23.83636,-46.46579 -23.83673,-46.46596 -23.83717,-46.4677 -23.83798,-46.46783 -23.83864,-46.46843 -23.83911,-46.46848 -23.83798,-46.46715 -23.83636,-46.46738 -23.83626,-46.46715 -23.83555,-46.46741 -23.83595,-46.46783 -23.83522,-46.4678 -23.83629,-46.46801 -23.83639,-46.46801 -23.83587,-46.46834 -23.83605,-46.46819 -23.83636,-46.46953 -23.83655,-46.46892 -23.83696,-46.46902 -23.83728,-46.4701 -23.83812,-46.47057 -23.83809,-46.47109 -23.83702,-46.46994 -23.83603,-46.47039 -23.83582,-46.47044 -23.83524,-46.47182 -23.837,-46.47208 -23.83798,-46.47152 -23.83795,-46.47143 -23.83823,-46.47193 -23.83893,-46.47269 -23.83882,-46.47248 -23.83744,-46.47362 -23.83667,-46.47385 -23.83738,-46.47405 -23.83721,-46.47478 -23.83791,-46.47515 -23.83786,-46.47528 -23.83823,-46.4749 -23.83845,-46.47478 -23.8391,-46.47543 -23.83998,-46.47596 -23.83997,-46.47604 -23.83882,-46.47727 -23.83967,-46.47722 -23.8391,-46.47633 -23.83812,-46.47657 -23.83748,-46.47688 -23.83848,-46.47763 -23.83888,-46.47749 -23.83849,-46.47793 -23.83802,-46.47797 -23.83875,-46.47861 -23.83889,-46.47804 -23.83936,-46.47879 -23.83956,-46.47833 -23.84,-46.47882 -23.84117,-46.47912 -23.84042,-46.47971 -23.84027,-46.48019 -23.83949,-46.47958 -23.83847,-46.48031 -23.83919,-46.48103 -23.83817,-46.48089 -23.8386,-46.48118 -23.83864,-46.48032 -23.83937,-46.47955 -23.84099,-46.4796 -23.84173,-46.48034 -23.84133,-46.48109 -23.84025,-46.48107 -23.84074,-46.48031 -23.84165,-46.48046 -23.84203,-46.48166 -23.84314,-46.48138 -23.84209,-46.48162 -23.84214,-46.48189 -23.84145,-46.48192 -23.84252,-46.48224 -23.84286,-46.4828 -23.84142,-46.48306 -23.84213,-46.48287 -23.84314,-46.48341 -23.84351,-46.48412 -23.84285,-46.48399 -23.8419,-46.48433 -23.84156,-46.48456 -23.8429,-46.48511 -23.84293,-46.48488 -23.84227,-46.48521 -23.84134,-46.48458 -23.84129,-46.48477 -23.84075,-46.48415 -23.8406,-46.48488 -23.84011,-46.48544 -23.84056,-46.48548 -23.84011,-46.4849 -23.84004,-46.48467 -23.83955,-46.48364 -23.8396,-46.4837 -23.83905,-46.48336 -23.83875,-46.48244 -23.83926,-46.48247 -23.83834,-46.48196 -23.83786,-46.48366 -23.8382,-46.48373 -23.83786,-46.48275 -23.83705,-46.4819 -23.83706,-46.48113 -23.8365,-46.48208 -23.83524,-46.48231 -23.83622,-46.48297 -23.83612,-46.48302 -23.83654,-46.48441 -23.8375,-46.48467 -23.83818,-46.48624 -23.83855,-46.48528 -23.83752,-46.48573 -23.83729,-46.48595 -23.83648,-46.4837 -23.83462,-46.44857 -23.80909,-46.4304 -23.80332,-46.43065 -23.8041,-46.43198 -23.80566,-46.4327 -23.80777,-46.43152 -23.81031,-46.42987 -23.81153,-46.42781 -23.81186,-46.42627 -23.8129,-46.42417 -23.8125,-46.42285 -23.81313,-46.42101 -23.81255,-46.41978 -23.81376,-46.41777 -23.81312,-46.41691 -23.81491,-46.41458 -23.81582,-46.41245 -23.81571,-46.41121 -23.8148,-46.4103 -23.81538,-46.41164 -23.81666,-46.41343 -23.81755,-46.41481 -23.818,-46.41487 -23.8171,-46.41514 -23.81702,-46.41919 -23.81917,-46.42081 -23.82031,-46.42422 -23.82393,-46.42659 -23.82527,-46.43172 -23.826,-46.43378 -23.82548,-46.43366 -23.82424,-46.4343 -23.82409,-46.43687 -23.82537,-46.43781 -23.82631,-46.43827 -23.82773,-46.43729 -23.82851,-46.4373 -23.82924,-46.43839 -23.82962,-46.43903 -23.82842,-46.43943 -23.82837,-46.44008 -23.82959,-46.44114 -23.82871,-46.4433 -23.82922,-46.44451 -23.82913,-46.44417 -23.83012)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'alto-da-serra';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Alves Dias', 'alves-dias', 'sp-sao-bernardo-do-campo-alves-dias', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'alves-dias' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.58729 -23.72209,-46.5878 -23.7207,-46.58969 -23.71854,-46.59508 -23.71612,-46.59531 -23.71477,-46.59454 -23.71478,-46.59432 -23.71207,-46.59265 -23.7118,-46.59329 -23.70883,-46.59065 -23.70674,-46.59031 -23.70598,-46.59088 -23.70508,-46.59064 -23.70461,-46.58962 -23.70562,-46.58844 -23.70837,-46.58605 -23.7119,-46.58539 -23.71399,-46.58208 -23.71661,-46.58008 -23.72115,-46.57835 -23.72726,-46.57752 -23.72837,-46.57857 -23.73149,-46.58157 -23.73318,-46.58209 -23.73434,-46.58164 -23.73476,-46.58155 -23.73545,-46.58408 -23.73521,-46.58498 -23.73479,-46.58441 -23.73413,-46.58456 -23.73225,-46.58385 -23.73163,-46.58376 -23.73105,-46.58552 -23.72844,-46.58546 -23.72764,-46.58588 -23.72753,-46.58566 -23.72686,-46.58616 -23.72635,-46.58587 -23.72551,-46.58496 -23.7256,-46.58514 -23.7251,-46.58473 -23.72453,-46.58537 -23.72339,-46.58632 -23.72342,-46.5874 -23.72406,-46.58729 -23.72209)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'alves-dias';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Anchieta', 'anchieta', 'sp-sao-bernardo-do-campo-anchieta', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'anchieta' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5621 -23.68519,-46.56642 -23.68483,-46.56961 -23.67556,-46.56928 -23.6753,-46.56891 -23.67304,-46.56833 -23.67217,-46.56774 -23.67144,-46.55316 -23.66909,-46.55401 -23.67182,-46.55333 -23.67417,-46.55326 -23.67713,-46.55356 -23.67828,-46.55465 -23.67954,-46.55387 -23.6829,-46.55792 -23.68305,-46.55912 -23.68544,-46.5621 -23.68519)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'anchieta';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Assunção', 'assuncao', 'sp-sao-bernardo-do-campo-assuncao', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'assuncao' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55865 -23.71794,-46.55308 -23.7232,-46.55703 -23.72593,-46.56051 -23.72635,-46.57013 -23.72667,-46.57021 -23.7289,-46.57533 -23.72803,-46.57752 -23.72837,-46.57835 -23.72726,-46.57943 -23.72334,-46.58178 -23.71704,-46.58292 -23.7157,-46.58539 -23.71399,-46.58611 -23.71169,-46.56142 -23.71133,-46.56104 -23.71516,-46.55865 -23.71794)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'assuncao';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Baeta Neves', 'baeta-neves', 'sp-sao-bernardo-do-campo-baeta-neves', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'baeta-neves' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53483 -23.7061,-46.5407 -23.70315,-46.54773 -23.70007,-46.54864 -23.70004,-46.54865 -23.69943,-46.54558 -23.69966,-46.54521 -23.69818,-46.5445 -23.69839,-46.54348 -23.69772,-46.54303 -23.69693,-46.54945 -23.69389,-46.54844 -23.69213,-46.54745 -23.68553,-46.54692 -23.68426,-46.54459 -23.68386,-46.54143 -23.68573,-46.5395 -23.68749,-46.53919 -23.68893,-46.53765 -23.69047,-46.53689 -23.69413,-46.53686 -23.69632,-46.53431 -23.69765,-46.53408 -23.69923,-46.53295 -23.70054,-46.53014 -23.70164,-46.52914 -23.70343,-46.52819 -23.70314,-46.5263 -23.70206,-46.52375 -23.70135,-46.52243 -23.70271,-46.52101 -23.70171,-46.52011 -23.70058,-46.51931 -23.70366,-46.51883 -23.7036,-46.51833 -23.70424,-46.51775 -23.70413,-46.51659 -23.70574,-46.51687 -23.7066,-46.51767 -23.70708,-46.51758 -23.70892,-46.51953 -23.7095,-46.52044 -23.71015,-46.5203 -23.71133,-46.52097 -23.71172,-46.52074 -23.71084,-46.52142 -23.71055,-46.52299 -23.71019,-46.5233 -23.711,-46.52444 -23.71052,-46.52556 -23.70809,-46.5261 -23.70781,-46.53015 -23.70751,-46.53275 -23.70634,-46.53324 -23.70696,-46.53483 -23.7061)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'baeta-neves';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Balneária', 'balnearia', 'sp-sao-bernardo-do-campo-balnearia', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'balnearia' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53696 -23.76601,-46.53573 -23.76606,-46.53419 -23.7653,-46.53435 -23.76848,-46.53374 -23.7701,-46.53277 -23.77142,-46.53413 -23.7716,-46.53628 -23.77107,-46.53741 -23.77179,-46.53755 -23.77112,-46.53797 -23.77101,-46.53907 -23.77145,-46.54009 -23.77356,-46.54093 -23.77362,-46.54096 -23.77586,-46.54225 -23.77623,-46.54285 -23.77619,-46.54294 -23.77576,-46.54447 -23.77513,-46.54449 -23.77425,-46.54538 -23.77394,-46.54627 -23.77303,-46.54674 -23.77349,-46.54787 -23.77682,-46.54876 -23.7781,-46.54887 -23.77956,-46.55105 -23.78053,-46.55442 -23.78012,-46.55514 -23.78093,-46.55597 -23.77911,-46.557 -23.77825,-46.5569 -23.7771,-46.55612 -23.77692,-46.55528 -23.77731,-46.55608 -23.77616,-46.556 -23.77565,-46.55494 -23.77503,-46.55415 -23.77497,-46.55328 -23.77542,-46.55346 -23.77421,-46.55239 -23.77416,-46.55163 -23.77462,-46.55243 -23.77322,-46.55179 -23.77228,-46.5513 -23.77184,-46.55055 -23.77184,-46.55019 -23.77126,-46.54847 -23.7705,-46.54742 -23.76959,-46.54598 -23.76936,-46.54579 -23.76743,-46.54448 -23.76579,-46.54047 -23.76486,-46.54017 -23.76524,-46.53849 -23.76534,-46.53803 -23.76596,-46.53696 -23.76601)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'balnearia';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Batistini', 'batistini', 'sp-sao-bernardo-do-campo-batistini', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'batistini' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57978 -23.778,-46.5796 -23.77988,-46.58021 -23.77996,-46.58118 -23.77885,-46.58129 -23.77743,-46.58219 -23.7774,-46.58234 -23.77833,-46.58271 -23.7784,-46.58307 -23.77776,-46.58384 -23.77886,-46.58406 -23.77982,-46.5855 -23.78099,-46.58599 -23.78077,-46.58561 -23.78016,-46.58647 -23.78009,-46.58621 -23.7793,-46.58654 -23.77859,-46.58592 -23.77726,-46.58636 -23.77717,-46.58643 -23.77671,-46.58573 -23.77481,-46.58429 -23.77429,-46.58545 -23.77358,-46.58564 -23.77291,-46.58624 -23.77298,-46.58597 -23.77379,-46.58655 -23.77474,-46.58723 -23.77472,-46.58686 -23.77525,-46.58707 -23.77591,-46.58741 -23.77641,-46.58816 -23.77659,-46.58782 -23.77754,-46.58864 -23.77781,-46.58798 -23.77846,-46.58846 -23.77964,-46.58834 -23.78008,-46.58886 -23.78065,-46.58954 -23.78092,-46.59106 -23.77999,-46.59225 -23.77807,-46.59208 -23.77723,-46.59291 -23.77728,-46.59345 -23.77786,-46.59302 -23.77888,-46.59308 -23.78044,-46.59214 -23.7805,-46.59213 -23.78147,-46.59173 -23.78182,-46.59142 -23.78124,-46.59102 -23.78121,-46.59095 -23.78179,-46.59016 -23.78257,-46.59028 -23.7835,-46.58967 -23.78349,-46.58959 -23.78408,-46.59131 -23.78459,-46.59219 -23.78528,-46.5931 -23.78674,-46.59767 -23.78759,-46.59905 -23.78849,-46.59989 -23.78778,-46.60045 -23.78847,-46.60113 -23.78831,-46.60146 -23.78919,-46.60192 -23.78919,-46.60103 -23.7896,-46.60093 -23.79027,-46.60184 -23.79059,-46.60233 -23.79051,-46.60289 -23.78912,-46.60273 -23.78813,-46.60359 -23.78892,-46.60497 -23.78912,-46.60477 -23.78764,-46.60618 -23.78875,-46.60685 -23.78975,-46.60704 -23.7908,-46.6077 -23.79096,-46.60906 -23.78962,-46.60821 -23.78852,-46.60895 -23.78838,-46.60929 -23.78788,-46.60938 -23.78838,-46.61076 -23.78793,-46.61115 -23.78625,-46.61097 -23.7854,-46.61002 -23.78416,-46.60902 -23.78355,-46.60837 -23.78376,-46.6082 -23.78424,-46.60834 -23.78584,-46.60773 -23.78544,-46.60691 -23.78566,-46.60737 -23.78453,-46.60729 -23.78319,-46.60531 -23.78164,-46.60463 -23.78152,-46.60267 -23.78214,-46.60214 -23.78193,-46.60203 -23.78138,-46.60315 -23.78091,-46.60318 -23.78059,-46.60138 -23.77909,-46.6024 -23.77921,-46.60268 -23.77892,-46.60242 -23.77751,-46.60293 -23.77751,-46.60373 -23.77966,-46.60548 -23.77962,-46.60503 -23.77656,-46.60569 -23.77747,-46.60581 -23.77853,-46.60674 -23.77965,-46.60839 -23.77734,-46.60879 -23.77741,-46.60767 -23.77986,-46.6079 -23.78053,-46.6086 -23.78084,-46.60904 -23.77994,-46.6094 -23.77986,-46.60967 -23.78071,-46.61056 -23.77878,-46.61025 -23.77818,-46.61123 -23.77728,-46.61155 -23.77628,-46.61155 -23.77888,-46.61326 -23.77871,-46.61415 -23.77947,-46.61565 -23.77927,-46.61657 -23.77893,-46.61643 -23.77779,-46.61679 -23.77657,-46.61839 -23.77685,-46.61939 -23.77644,-46.62002 -23.77567,-46.61975 -23.77496,-46.61842 -23.77405,-46.61884 -23.77358,-46.62358 -23.77182,-46.62287 -23.76883,-46.62208 -23.76812,-46.61943 -23.76747,-46.61836 -23.76577,-46.61658 -23.76547,-46.61589 -23.76553,-46.61573 -23.76587,-46.61605 -23.76711,-46.61567 -23.76877,-46.6151 -23.76907,-46.6153 -23.76715,-46.6148 -23.76618,-46.61245 -23.7662,-46.61101 -23.76658,-46.61107 -23.76779,-46.60999 -23.76771,-46.60934 -23.76829,-46.60903 -23.76885,-46.60905 -23.77211,-46.60813 -23.76945,-46.60715 -23.76925,-46.60506 -23.7698,-46.60469 -23.76956,-46.60801 -23.76809,-46.60822 -23.76713,-46.60733 -23.7666,-46.60298 -23.76578,-46.60195 -23.76622,-46.60014 -23.76559,-46.59959 -23.76569,-46.59895 -23.76638,-46.59844 -23.76576,-46.59761 -23.76568,-46.59736 -23.76534,-46.59695 -23.7658,-46.59193 -23.76333,-46.58687 -23.76363,-46.58548 -23.752,-46.58429 -23.75009,-46.58225 -23.74886,-46.57736 -23.74844,-46.57545 -23.74774,-46.57512 -23.74809,-46.57547 -23.74876,-46.57309 -23.75057,-46.57283 -23.75033,-46.57208 -23.7509,-46.57059 -23.75062,-46.56475 -23.75068,-46.56312 -23.75113,-46.56021 -23.75272,-46.56083 -23.755,-46.5615 -23.75589,-46.56153 -23.75704,-46.56297 -23.75899,-46.56226 -23.7608,-46.56304 -23.76535,-46.56364 -23.76535,-46.56339 -23.76585,-46.56408 -23.76648,-46.56794 -23.76517,-46.56792 -23.76565,-46.56888 -23.76613,-46.56493 -23.76717,-46.56433 -23.76784,-46.56446 -23.7698,-46.56503 -23.77089,-46.56634 -23.77007,-46.5659 -23.77116,-46.56631 -23.77162,-46.56562 -23.77237,-46.56589 -23.77286,-46.56699 -23.77364,-46.56803 -23.77336,-46.56957 -23.77131,-46.57043 -23.77152,-46.57108 -23.77095,-46.5726 -23.77106,-46.57299 -23.77042,-46.5746 -23.77006,-46.57385 -23.77128,-46.57274 -23.77147,-46.57177 -23.77219,-46.57189 -23.77265,-46.57096 -23.77248,-46.57023 -23.77349,-46.56933 -23.77353,-46.56931 -23.77437,-46.56857 -23.77463,-46.56838 -23.77553,-46.56869 -23.77611,-46.56923 -23.77633,-46.5703 -23.77612,-46.57133 -23.77749,-46.57319 -23.77539,-46.57374 -23.77797,-46.57498 -23.77776,-46.57494 -23.77817,-46.57621 -23.77885,-46.57662 -23.77849,-46.57656 -23.77694,-46.57701 -23.77659,-46.57795 -23.77375,-46.57816 -23.77559,-46.57762 -23.77815,-46.57868 -23.77873,-46.57978 -23.778)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'batistini';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Botujuru', 'botujuru', 'sp-sao-bernardo-do-campo-botujuru', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'botujuru' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55795 -23.74961,-46.5556 -23.7471,-46.55376 -23.74703,-46.55397 -23.746,-46.55372 -23.74589,-46.54427 -23.7457,-46.54122 -23.7444,-46.54088 -23.74465,-46.54024 -23.74447,-46.53922 -23.74707,-46.53404 -23.75445,-46.53395 -23.75588,-46.53459 -23.75807,-46.53384 -23.76189,-46.53419 -23.7653,-46.53493 -23.7657,-46.53595 -23.76611,-46.53789 -23.76599,-46.53866 -23.76527,-46.54042 -23.76502,-46.54448 -23.76579,-46.54579 -23.76743,-46.54714 -23.76749,-46.54868 -23.76922,-46.55014 -23.77007,-46.55114 -23.77023,-46.55187 -23.76953,-46.55231 -23.76677,-46.55305 -23.76546,-46.55358 -23.76739,-46.55298 -23.76814,-46.55292 -23.76895,-46.55335 -23.76982,-46.55285 -23.77097,-46.55382 -23.77258,-46.55633 -23.77418,-46.55774 -23.77468,-46.55834 -23.77443,-46.55946 -23.77192,-46.55925 -23.77414,-46.56012 -23.77564,-46.56251 -23.77537,-46.56367 -23.77484,-46.56369 -23.77419,-46.56312 -23.77394,-46.56384 -23.77354,-46.56405 -23.77288,-46.56301 -23.77278,-46.56358 -23.77182,-46.56288 -23.77094,-46.56268 -23.76991,-46.56173 -23.76925,-46.56231 -23.76844,-46.56179 -23.76698,-46.56209 -23.76657,-46.56189 -23.76585,-46.56103 -23.76437,-46.55929 -23.76384,-46.55943 -23.76285,-46.56044 -23.7635,-46.56125 -23.76274,-46.56141 -23.76129,-46.56048 -23.76036,-46.56177 -23.76054,-46.56257 -23.75878,-46.56245 -23.75826,-46.56153 -23.75704,-46.56147 -23.75578,-46.56083 -23.755,-46.55967 -23.7512,-46.55932 -23.75057,-46.55795 -23.74961)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'botujuru';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Capivari', 'capivari', 'sp-sao-bernardo-do-campo-capivari', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'capivari' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.546 -23.81297,-46.54789 -23.80949,-46.54784 -23.80889,-46.54596 -23.80867,-46.54473 -23.80984,-46.54383 -23.80913,-46.54238 -23.81037,-46.54055 -23.81128,-46.54072 -23.81172,-46.54294 -23.81206,-46.54154 -23.81275,-46.54202 -23.81349,-46.54098 -23.81385,-46.54111 -23.81437,-46.5418 -23.81487,-46.54093 -23.81552,-46.54111 -23.8168,-46.54067 -23.81731,-46.54109 -23.81747,-46.54288 -23.81678,-46.54282 -23.81737,-46.54182 -23.8183,-46.54235 -23.8187,-46.54313 -23.81849,-46.54286 -23.81913,-46.5414 -23.81965,-46.54135 -23.82016,-46.54211 -23.82085,-46.54088 -23.82128,-46.54036 -23.82268,-46.54124 -23.82248,-46.54243 -23.82104,-46.54419 -23.82017,-46.54306 -23.82252,-46.54236 -23.82284,-46.54146 -23.82412,-46.5418 -23.82432,-46.54277 -23.82384,-46.5426 -23.82426,-46.54322 -23.82444,-46.54523 -23.82376,-46.54397 -23.82524,-46.54242 -23.82556,-46.54276 -23.82619,-46.54352 -23.82583,-46.54377 -23.82673,-46.54778 -23.82581,-46.54771 -23.82634,-46.54611 -23.82697,-46.54533 -23.82771,-46.54642 -23.8291,-46.54847 -23.82809,-46.54807 -23.82905,-46.54851 -23.8299,-46.54725 -23.82999,-46.54724 -23.83076,-46.54791 -23.83181,-46.54857 -23.83195,-46.5487 -23.83326,-46.55047 -23.83521,-46.54934 -23.83697,-46.54876 -23.83691,-46.54912 -23.8359,-46.54801 -23.83487,-46.54794 -23.83423,-46.5462 -23.83196,-46.54562 -23.8318,-46.54526 -23.83069,-46.54262 -23.82831,-46.54035 -23.82729,-46.53934 -23.82773,-46.53748 -23.82784,-46.53691 -23.82873,-46.53709 -23.82911,-46.53763 -23.82915,-46.53902 -23.82831,-46.539 -23.83076,-46.54054 -23.8326,-46.54103 -23.83383,-46.54245 -23.83323,-46.54234 -23.83389,-46.54387 -23.83447,-46.54431 -23.83564,-46.54415 -23.83699,-46.54345 -23.83772,-46.54329 -23.83846,-46.54522 -23.84024,-46.54359 -23.84015,-46.54338 -23.84039,-46.5439 -23.84085,-46.54555 -23.84125,-46.54677 -23.84061,-46.54803 -23.83918,-46.5475 -23.8405,-46.54784 -23.84184,-46.54712 -23.84169,-46.54626 -23.84243,-46.5466 -23.84351,-46.54866 -23.8437,-46.54973 -23.84295,-46.55002 -23.84332,-46.54968 -23.84404,-46.55014 -23.84436,-46.55295 -23.84287,-46.55283 -23.84353,-46.55156 -23.84498,-46.55418 -23.8468,-46.55391 -23.84712,-46.55292 -23.84699,-46.55096 -23.84587,-46.54922 -23.84581,-46.54902 -23.84729,-46.54976 -23.84754,-46.55103 -23.84723,-46.5507 -23.84878,-46.55092 -23.84936,-46.55142 -23.84977,-46.55205 -23.84966,-46.55285 -23.85063,-46.55326 -23.8507,-46.55385 -23.84987,-46.55399 -23.8506,-46.55438 -23.85073,-46.55496 -23.84996,-46.55636 -23.84955,-46.55697 -23.84891,-46.55786 -23.84941,-46.55867 -23.848,-46.55931 -23.84974,-46.56187 -23.84997,-46.56371 -23.85112,-46.56127 -23.85126,-46.56067 -23.85188,-46.55974 -23.85096,-46.55825 -23.85099,-46.5576 -23.85127,-46.55754 -23.85173,-46.5561 -23.85215,-46.55587 -23.85341,-46.55551 -23.85334,-46.55541 -23.85237,-46.55406 -23.8522,-46.55328 -23.85269,-46.5538 -23.85417,-46.55527 -23.85565,-46.55572 -23.85551,-46.5559 -23.85471,-46.55676 -23.85629,-46.55771 -23.85668,-46.55904 -23.85453,-46.55885 -23.85632,-46.55911 -23.8568,-46.56092 -23.85668,-46.5623 -23.85579,-46.56143 -23.85704,-46.56187 -23.85776,-46.56288 -23.8582,-46.56386 -23.85726,-46.56371 -23.85849,-46.56519 -23.85954,-46.56654 -23.85791,-46.56606 -23.85962,-46.56683 -23.86048,-46.56791 -23.8606,-46.56624 -23.86103,-46.56469 -23.86012,-46.56378 -23.86049,-46.5633 -23.86001,-46.56174 -23.86024,-46.5597 -23.85869,-46.55866 -23.85871,-46.55812 -23.85955,-46.55777 -23.85877,-46.55708 -23.85837,-46.55646 -23.85865,-46.5558 -23.86085,-46.55683 -23.86175,-46.55674 -23.86212,-46.55725 -23.86225,-46.55798 -23.8608,-46.55855 -23.86063,-46.55789 -23.86285,-46.559 -23.86317,-46.55932 -23.86359,-46.56051 -23.86347,-46.56083 -23.86249,-46.56095 -23.86383,-46.55979 -23.86468,-46.56008 -23.86508,-46.56151 -23.86482,-46.56198 -23.86552,-46.56238 -23.864,-46.56354 -23.86443,-46.56423 -23.86417,-46.56406 -23.86623,-46.56451 -23.86668,-46.56524 -23.8666,-46.56699 -23.86392,-46.56672 -23.86656,-46.56698 -23.86669,-46.56684 -23.86721,-46.56737 -23.86702,-46.56773 -23.86733,-46.56776 -23.86859,-46.56611 -23.86997,-46.56568 -23.86969,-46.56461 -23.87121,-46.56415 -23.87138,-46.56384 -23.87044,-46.56319 -23.86986,-46.56185 -23.86981,-46.5616 -23.87028,-46.56151 -23.87075,-46.56236 -23.87107,-46.56244 -23.87211,-46.56159 -23.87264,-46.56215 -23.87363,-46.56118 -23.87373,-46.56127 -23.87421,-46.56188 -23.87481,-46.56352 -23.87493,-46.56469 -23.87595,-46.56331 -23.87632,-46.5619 -23.87587,-46.56222 -23.87691,-46.5637 -23.87804,-46.55719 -23.87834,-46.55684 -23.87805,-46.55724 -23.87636,-46.55619 -23.87557,-46.55603 -23.87481,-46.55674 -23.87257,-46.55821 -23.8722,-46.55765 -23.87141,-46.55622 -23.8714,-46.556 -23.87107,-46.55785 -23.86994,-46.55841 -23.8685,-46.5575 -23.86714,-46.55649 -23.86719,-46.55593 -23.86664,-46.55496 -23.86781,-46.55499 -23.86867,-46.55534 -23.86915,-46.55494 -23.86928,-46.55499 -23.86972,-46.55581 -23.87007,-46.55588 -23.87044,-46.55538 -23.87036,-46.55474 -23.8714,-46.55396 -23.87181,-46.55394 -23.87254,-46.55317 -23.87185,-46.55379 -23.87032,-46.55393 -23.86801,-46.55362 -23.86781,-46.55283 -23.86854,-46.55244 -23.86979,-46.5528 -23.87031,-46.55239 -23.87312,-46.55302 -23.87337,-46.55281 -23.87449,-46.55417 -23.87764,-46.55307 -23.8771,-46.5517 -23.87567,-46.55176 -23.87499,-46.55079 -23.87531,-46.55048 -23.87496,-46.55136 -23.8743,-46.55163 -23.87221,-46.55098 -23.86961,-46.55031 -23.86934,-46.54954 -23.87049,-46.55007 -23.87124,-46.54894 -23.87108,-46.5486 -23.87144,-46.5493 -23.87195,-46.54896 -23.872,-46.54889 -23.87246,-46.55012 -23.87315,-46.5492 -23.87371,-46.54814 -23.87332,-46.54753 -23.87385,-46.5485 -23.87447,-46.54744 -23.87464,-46.54918 -23.87577,-46.54886 -23.87677,-46.54782 -23.87744,-46.54695 -23.87733,-46.54606 -23.87815,-46.54659 -23.87886,-46.54601 -23.87978,-46.54678 -23.87988,-46.54739 -23.88063,-46.54727 -23.8811,-46.55262 -23.88561,-46.55385 -23.8856,-46.55456 -23.88426,-46.55593 -23.87964,-46.55662 -23.87884,-46.56283 -23.87862,-46.56721 -23.88387,-46.56599 -23.8874,-46.56656 -23.88742,-46.56823 -23.88652,-46.56959 -23.88758,-46.57047 -23.88778,-46.57298 -23.89361,-46.57513 -23.89592,-46.57659 -23.89617,-46.57779 -23.89539,-46.58132 -23.89439,-46.58322 -23.89448,-46.58498 -23.89362,-46.5855 -23.89388,-46.58707 -23.89349,-46.58967 -23.89425,-46.59076 -23.89378,-46.59203 -23.89427,-46.59239 -23.89348,-46.59316 -23.8931,-46.59441 -23.89364,-46.59466 -23.89499,-46.59567 -23.895,-46.59624 -23.89541,-46.59689 -23.89392,-46.60074 -23.89348,-46.60165 -23.89263,-46.60177 -23.89163,-46.60122 -23.89123,-46.60195 -23.89013,-46.60086 -23.88946,-46.60101 -23.88824,-46.60034 -23.88723,-46.59982 -23.88429,-46.59459 -23.8809,-46.59407 -23.88101,-46.59027 -23.879,-46.58605 -23.87621,-46.58428 -23.87551,-46.58377 -23.87413,-46.58401 -23.87316,-46.58355 -23.87181,-46.5844 -23.86849,-46.58201 -23.86707,-46.58226 -23.86497,-46.58391 -23.8638,-46.58344 -23.8628,-46.58412 -23.86086,-46.58397 -23.86015,-46.58532 -23.85891,-46.58593 -23.85745,-46.58533 -23.85619,-46.58542 -23.8554,-46.58629 -23.85394,-46.58708 -23.85396,-46.58805 -23.85231,-46.58874 -23.85018,-46.58799 -23.84917,-46.588 -23.84864,-46.58838 -23.84805,-46.58901 -23.84799,-46.58995 -23.84552,-46.58998 -23.84482,-46.5891 -23.84262,-46.58874 -23.83906,-46.58751 -23.83906,-46.58716 -23.83833,-46.58575 -23.83746,-46.58468 -23.83829,-46.58367 -23.83792,-46.58039 -23.83919,-46.57946 -23.83856,-46.57703 -23.83787,-46.57556 -23.83679,-46.57423 -23.83704,-46.57052 -23.83525,-46.56955 -23.83535,-46.56775 -23.83622,-46.56591 -23.83631,-46.56477 -23.83524,-46.56338 -23.83276,-46.56014 -23.83061,-46.55912 -23.82939,-46.55828 -23.82614,-46.55855 -23.82311,-46.55784 -23.82292,-46.55635 -23.82486,-46.55566 -23.82469,-46.55565 -23.82394,-46.55681 -23.82249,-46.55674 -23.82169,-46.5562 -23.82166,-46.55511 -23.82284,-46.55332 -23.8232,-46.55351 -23.82266,-46.55476 -23.82167,-46.55484 -23.82082,-46.55578 -23.8205,-46.55608 -23.81958,-46.55601 -23.81826,-46.55441 -23.81773,-46.5538 -23.81788,-46.55286 -23.81931,-46.55205 -23.81985,-46.55236 -23.81842,-46.55309 -23.81739,-46.55502 -23.81667,-46.55476 -23.81599,-46.55508 -23.81555,-46.55505 -23.81458,-46.55405 -23.81385,-46.55306 -23.81419,-46.55098 -23.81636,-46.55097 -23.81672,-46.54857 -23.81885,-46.54988 -23.81525,-46.55053 -23.81515,-46.55085 -23.8148,-46.55075 -23.81411,-46.55172 -23.8137,-46.55256 -23.81266,-46.5521 -23.81195,-46.55269 -23.81154,-46.55269 -23.81106,-46.55204 -23.81012,-46.55055 -23.81002,-46.55012 -23.80953,-46.54919 -23.8095,-46.546 -23.81297)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'capivari';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Centro', 'centro', 'sp-sao-bernardo-do-campo-centro', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'centro' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54888 -23.70651,-46.54633 -23.70834,-46.54234 -23.71374,-46.54187 -23.71516,-46.54207 -23.71648,-46.54129 -23.718,-46.54103 -23.72019,-46.54067 -23.72059,-46.5391 -23.721,-46.53881 -23.72182,-46.54501 -23.72248,-46.54884 -23.72155,-46.54939 -23.72202,-46.54941 -23.7228,-46.55193 -23.72442,-46.55924 -23.71739,-46.56104 -23.71516,-46.5614 -23.7137,-46.5614 -23.7049,-46.56088 -23.70485,-46.56125 -23.70354,-46.5613 -23.70039,-46.56642 -23.68483,-46.55912 -23.68544,-46.55792 -23.68305,-46.55677 -23.68311,-46.55387 -23.6829,-46.55294 -23.68383,-46.54984 -23.68474,-46.54692 -23.68426,-46.54745 -23.68553,-46.54844 -23.69213,-46.54945 -23.69389,-46.54303 -23.69693,-46.54348 -23.69772,-46.5445 -23.69839,-46.54521 -23.69818,-46.54558 -23.69966,-46.54865 -23.69943,-46.54864 -23.70004,-46.54954 -23.70005,-46.55139 -23.69944,-46.55072 -23.70558,-46.54888 -23.70651)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'centro';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Cooperativa', 'cooperativa', 'sp-sao-bernardo-do-campo-cooperativa', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'cooperativa' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.59251 -23.73157,-46.59159 -23.73555,-46.59097 -23.73673,-46.59191 -23.73889,-46.59251 -23.7394,-46.59408 -23.73918,-46.59683 -23.73955,-46.59798 -23.73923,-46.59858 -23.74084,-46.59931 -23.74119,-46.60685 -23.72866,-46.60703 -23.72796,-46.60613 -23.72697,-46.60622 -23.72394,-46.60505 -23.72023,-46.60488 -23.71846,-46.60422 -23.71785,-46.60382 -23.71803,-46.60197 -23.71739,-46.60064 -23.71642,-46.59965 -23.71333,-46.59848 -23.7125,-46.59699 -23.71084,-46.59329 -23.70883,-46.59265 -23.7118,-46.59432 -23.71207,-46.59454 -23.71478,-46.59531 -23.71477,-46.59508 -23.71612,-46.58969 -23.71854,-46.58764 -23.72103,-46.58729 -23.72209,-46.5874 -23.72406,-46.58632 -23.72342,-46.58537 -23.72339,-46.58473 -23.72453,-46.58514 -23.7251,-46.58496 -23.7256,-46.58587 -23.72551,-46.58616 -23.72635,-46.58566 -23.72686,-46.58588 -23.72753,-46.58546 -23.72764,-46.58552 -23.72844,-46.58376 -23.73105,-46.58385 -23.73163,-46.58456 -23.73225,-46.58441 -23.73413,-46.58498 -23.73479,-46.58924 -23.73579,-46.59155 -23.73166,-46.59212 -23.73131,-46.59251 -23.73157)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'cooperativa';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Curucuto', 'curucuto', 'sp-sao-bernardo-do-campo-curucuto', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'curucuto' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60876 -23.90474,-46.61331 -23.90545,-46.61324 -23.90487,-46.61386 -23.90422,-46.6137 -23.90324,-46.61424 -23.90199,-46.6142 -23.90111,-46.61544 -23.89945,-46.61573 -23.89718,-46.61536 -23.89581,-46.61596 -23.89476,-46.61648 -23.89209,-46.61771 -23.88881,-46.61763 -23.88694,-46.61803 -23.88523,-46.61676 -23.88077,-46.61671 -23.87958,-46.61712 -23.87866,-46.6166 -23.87831,-46.61563 -23.87651,-46.61592 -23.87505,-46.61466 -23.8745,-46.61566 -23.874,-46.61556 -23.87221,-46.61526 -23.87153,-46.61459 -23.87111,-46.61518 -23.87099,-46.61557 -23.86848,-46.61519 -23.86801,-46.61565 -23.86721,-46.61519 -23.86475,-46.61405 -23.86434,-46.61114 -23.86504,-46.60867 -23.86611,-46.60723 -23.8677,-46.60679 -23.8678,-46.60632 -23.86738,-46.60629 -23.86651,-46.60773 -23.86458,-46.6088 -23.86427,-46.60946 -23.86367,-46.61153 -23.86315,-46.61285 -23.86224,-46.61286 -23.86144,-46.61182 -23.86029,-46.61189 -23.85985,-46.61451 -23.86031,-46.61635 -23.85986,-46.61711 -23.85864,-46.61635 -23.85771,-46.61726 -23.85773,-46.61764 -23.85698,-46.61801 -23.85861,-46.61881 -23.85902,-46.61971 -23.85891,-46.62024 -23.85862,-46.62113 -23.85719,-46.62194 -23.85712,-46.62194 -23.85653,-46.62269 -23.85627,-46.62232 -23.85553,-46.62067 -23.85546,-46.62345 -23.85468,-46.62419 -23.8548,-46.6256 -23.85393,-46.62558 -23.85356,-46.6232 -23.85195,-46.62084 -23.8514,-46.62079 -23.8509,-46.61882 -23.85005,-46.61795 -23.84904,-46.62162 -23.85045,-46.62247 -23.85046,-46.62276 -23.85089,-46.62402 -23.8509,-46.62434 -23.85018,-46.62494 -23.8517,-46.62596 -23.85228,-46.62668 -23.85181,-46.62651 -23.85257,-46.62855 -23.85316,-46.62945 -23.85292,-46.62968 -23.8524,-46.62858 -23.85163,-46.62925 -23.85112,-46.62877 -23.85035,-46.63014 -23.85082,-46.6306 -23.84996,-46.6297 -23.84877,-46.62855 -23.84834,-46.63028 -23.84844,-46.63146 -23.849,-46.63055 -23.84676,-46.63154 -23.84516,-46.63069 -23.84468,-46.63085 -23.84308,-46.63016 -23.84228,-46.6286 -23.84198,-46.62765 -23.84255,-46.62412 -23.84125,-46.6232 -23.84184,-46.62393 -23.84097,-46.62633 -23.84098,-46.62786 -23.84028,-46.62825 -23.83885,-46.62767 -23.83805,-46.62663 -23.83744,-46.62739 -23.83723,-46.62893 -23.83746,-46.62857 -23.83625,-46.62884 -23.83358,-46.62861 -23.83274,-46.62818 -23.83261,-46.6292 -23.83261,-46.62943 -23.83214,-46.62919 -23.83177,-46.62861 -23.83175,-46.62824 -23.83246,-46.62634 -23.83182,-46.6241 -23.83336,-46.62371 -23.83316,-46.62544 -23.8307,-46.62579 -23.82961,-46.62402 -23.8262,-46.62255 -23.82443,-46.62031 -23.82261,-46.62035 -23.82071,-46.61997 -23.81977,-46.61922 -23.81946,-46.61794 -23.8206,-46.61753 -23.82167,-46.61737 -23.82339,-46.61814 -23.82649,-46.61822 -23.8292,-46.61713 -23.82864,-46.61626 -23.82546,-46.61574 -23.82471,-46.61497 -23.82443,-46.61459 -23.82454,-46.614 -23.82595,-46.6134 -23.82637,-46.61332 -23.82848,-46.61268 -23.82648,-46.61235 -23.82631,-46.61115 -23.82698,-46.61033 -23.82694,-46.60901 -23.82795,-46.60791 -23.83077,-46.60883 -23.83349,-46.60816 -23.83601,-46.60848 -23.83851,-46.60781 -23.83954,-46.60718 -23.84204,-46.60568 -23.84258,-46.60526 -23.84411,-46.60449 -23.84403,-46.60212 -23.84504,-46.59989 -23.84412,-46.59772 -23.84483,-46.59332 -23.84246,-46.59177 -23.84096,-46.59158 -23.84022,-46.59048 -23.83946,-46.58874 -23.83906,-46.5891 -23.84262,-46.58998 -23.84482,-46.58901 -23.84799,-46.58838 -23.84805,-46.588 -23.84864,-46.58871 -23.85051,-46.58708 -23.85396,-46.58629 -23.85394,-46.58542 -23.8554,-46.58533 -23.85619,-46.58593 -23.85745,-46.58532 -23.85891,-46.58397 -23.86015,-46.58412 -23.86086,-46.58344 -23.8628,-46.58387 -23.86393,-46.58223 -23.86506,-46.58201 -23.86707,-46.5844 -23.86849,-46.58355 -23.87181,-46.58401 -23.87316,-46.58377 -23.87413,-46.58428 -23.87551,-46.58605 -23.87621,-46.59027 -23.879,-46.59407 -23.88101,-46.59459 -23.8809,-46.59982 -23.88429,-46.60034 -23.88723,-46.60101 -23.88824,-46.60086 -23.88946,-46.60195 -23.89013,-46.60122 -23.89123,-46.60177 -23.89163,-46.60165 -23.89263,-46.60079 -23.89345,-46.59689 -23.89392,-46.59582 -23.89592,-46.59389 -23.89637,-46.59299 -23.89722,-46.59185 -23.89677,-46.59058 -23.89725,-46.58439 -23.90571,-46.59379 -23.91897,-46.59862 -23.92685,-46.60915 -23.9224,-46.60914 -23.92025,-46.60998 -23.91937,-46.61007 -23.9185,-46.6094 -23.91672,-46.6087 -23.91589,-46.60867 -23.91519,-46.61029 -23.91447,-46.6119 -23.91428,-46.61156 -23.91261,-46.61198 -23.91161,-46.61161 -23.91071,-46.6125 -23.90963,-46.61278 -23.90868,-46.60876 -23.90474)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'curucuto';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Demarchi', 'demarchi', 'sp-sao-bernardo-do-campo-demarchi', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'demarchi' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55947 -23.72907,-46.56054 -23.72795,-46.56051 -23.72635,-46.55703 -23.72593,-46.55308 -23.7232,-46.54257 -23.73673,-46.54024 -23.74447,-46.54088 -23.74465,-46.54122 -23.7444,-46.54427 -23.7457,-46.55372 -23.74589,-46.55397 -23.746,-46.55376 -23.74703,-46.5556 -23.7471,-46.55773 -23.74919,-46.55757 -23.74943,-46.55932 -23.75057,-46.56021 -23.75272,-46.56134 -23.75202,-46.56475 -23.75068,-46.57059 -23.75062,-46.57208 -23.7509,-46.57283 -23.75033,-46.57309 -23.75057,-46.57547 -23.74876,-46.57512 -23.74809,-46.57545 -23.74774,-46.57309 -23.74625,-46.56752 -23.73938,-46.56738 -23.73956,-46.56681 -23.73867,-46.5665 -23.73884,-46.56629 -23.73633,-46.5668 -23.73493,-46.56654 -23.73443,-46.56511 -23.73417,-46.56201 -23.7347,-46.56145 -23.73336,-46.55946 -23.73336,-46.55757 -23.732,-46.55967 -23.73136,-46.55986 -23.72909,-46.55947 -23.72907)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'demarchi';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Dos Alvarenga', 'dos-alvarenga', 'sp-sao-bernardo-do-campo-dos-alvarenga', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'dos-alvarenga' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.59532 -23.75406,-46.59688 -23.75416,-46.59804 -23.75516,-46.59959 -23.75584,-46.60117 -23.75736,-46.60164 -23.75738,-46.60212 -23.75672,-46.60256 -23.75766,-46.60362 -23.75754,-46.60356 -23.75792,-46.60248 -23.75814,-46.6024 -23.75869,-46.60278 -23.75978,-46.60324 -23.75984,-46.60324 -23.76093,-46.60454 -23.76081,-46.60339 -23.762,-46.60405 -23.76343,-46.60493 -23.76387,-46.60723 -23.76456,-46.60818 -23.76433,-46.60889 -23.76397,-46.60895 -23.76339,-46.60763 -23.76216,-46.60905 -23.76265,-46.60936 -23.76195,-46.60979 -23.76317,-46.6105 -23.76353,-46.61153 -23.76295,-46.61174 -23.76174,-46.61401 -23.76183,-46.61516 -23.76136,-46.61494 -23.76041,-46.61031 -23.75905,-46.6119 -23.75895,-46.61233 -23.75861,-46.61331 -23.75902,-46.6148 -23.75892,-46.61444 -23.75633,-46.61271 -23.75489,-46.60939 -23.75529,-46.60932 -23.75503,-46.61117 -23.75395,-46.61079 -23.75239,-46.61057 -23.75207,-46.60964 -23.75203,-46.60782 -23.74987,-46.60738 -23.74964,-46.60654 -23.7499,-46.60711 -23.74849,-46.60606 -23.74739,-46.60504 -23.74708,-46.60472 -23.74648,-46.60516 -23.74649,-46.60475 -23.74599,-46.6054 -23.74536,-46.60494 -23.74431,-46.60692 -23.7458,-46.60809 -23.74576,-46.60855 -23.74534,-46.60837 -23.74446,-46.61044 -23.74387,-46.60948 -23.74551,-46.61031 -23.74622,-46.61092 -23.74815,-46.61239 -23.74935,-46.61288 -23.7494,-46.61279 -23.74983,-46.6136 -23.75021,-46.61384 -23.75095,-46.61564 -23.75099,-46.61674 -23.7504,-46.61706 -23.74973,-46.61766 -23.75005,-46.61797 -23.75113,-46.61723 -23.75108,-46.61648 -23.75163,-46.6159 -23.75337,-46.61641 -23.75382,-46.61715 -23.75331,-46.6169 -23.75429,-46.61741 -23.75503,-46.61786 -23.75502,-46.61801 -23.75434,-46.61838 -23.75474,-46.61821 -23.75532,-46.61877 -23.75559,-46.61849 -23.75597,-46.61871 -23.75637,-46.61798 -23.75633,-46.61811 -23.75758,-46.6188 -23.75749,-46.61878 -23.75825,-46.61936 -23.75808,-46.61894 -23.75891,-46.61994 -23.76002,-46.6209 -23.76015,-46.62155 -23.75876,-46.62108 -23.75804,-46.62179 -23.75801,-46.62239 -23.75689,-46.62327 -23.75658,-46.62301 -23.75838,-46.62233 -23.75977,-46.62246 -23.76068,-46.62292 -23.76128,-46.62469 -23.76134,-46.62416 -23.76238,-46.62445 -23.76315,-46.62516 -23.76401,-46.62627 -23.76389,-46.62814 -23.76018,-46.62809 -23.75794,-46.62921 -23.7587,-46.63032 -23.75816,-46.63062 -23.75852,-46.63016 -23.75966,-46.63134 -23.76034,-46.63238 -23.76022,-46.63298 -23.75933,-46.63207 -23.75866,-46.63195 -23.75808,-46.63218 -23.75734,-46.63327 -23.75679,-46.63354 -23.7561,-46.63524 -23.75661,-46.63675 -23.75579,-46.63912 -23.75604,-46.6408 -23.75574,-46.64137 -23.75531,-46.64086 -23.75422,-46.64002 -23.75433,-46.63935 -23.75371,-46.63912 -23.75329,-46.6394 -23.75212,-46.63859 -23.75112,-46.63772 -23.7506,-46.63504 -23.75054,-46.63699 -23.74956,-46.63912 -23.7501,-46.64083 -23.74937,-46.64131 -23.74797,-46.64093 -23.74674,-46.63963 -23.74613,-46.63963 -23.74577,-46.6407 -23.74505,-46.64153 -23.74347,-46.64144 -23.74219,-46.64081 -23.74158,-46.64062 -23.74073,-46.63746 -23.7401,-46.63667 -23.74026,-46.63564 -23.74154,-46.63571 -23.73982,-46.63528 -23.7395,-46.63415 -23.73918,-46.63167 -23.73918,-46.6316 -23.73859,-46.63409 -23.73809,-46.63948 -23.73882,-46.64185 -23.73814,-46.64354 -23.73607,-46.64544 -23.73502,-46.64559 -23.73462,-46.64539 -23.73425,-46.64402 -23.7344,-46.6421 -23.73546,-46.64197 -23.73436,-46.64259 -23.73443,-46.64274 -23.7338,-46.64431 -23.73366,-46.64446 -23.73336,-46.64712 -23.73253,-46.64752 -23.73186,-46.64394 -23.73192,-46.64284 -23.73219,-46.63985 -23.73168,-46.6385 -23.73383,-46.636 -23.73383,-46.63411 -23.73616,-46.63101 -23.73509,-46.63037 -23.73559,-46.62913 -23.73533,-46.62861 -23.73549,-46.62831 -23.73625,-46.62758 -23.73683,-46.62645 -23.73683,-46.62608 -23.73739,-46.62464 -23.73596,-46.62093 -23.73838,-46.6191 -23.73907,-46.61908 -23.73872,-46.61736 -23.73754,-46.61621 -23.73818,-46.61268 -23.73789,-46.61138 -23.73737,-46.60934 -23.73395,-46.60834 -23.73312,-46.6076 -23.73351,-46.60542 -23.73123,-46.59931 -23.74119,-46.59858 -23.74084,-46.59798 -23.73923,-46.59683 -23.73955,-46.59408 -23.73918,-46.59251 -23.7394,-46.59191 -23.73889,-46.59097 -23.73673,-46.59174 -23.73505,-46.59254 -23.73141,-46.59232 -23.73132,-46.59123 -23.73212,-46.58924 -23.73579,-46.58688 -23.73542,-46.58521 -23.73477,-46.58408 -23.73521,-46.58155 -23.73545,-46.58117 -23.73954,-46.58081 -23.74021,-46.58135 -23.74039,-46.58023 -23.74159,-46.57832 -23.74238,-46.57859 -23.74278,-46.57762 -23.74334,-46.57817 -23.7437,-46.578 -23.74453,-46.57618 -23.74571,-46.57691 -23.74614,-46.57488 -23.74747,-46.57736 -23.74844,-46.58225 -23.74886,-46.58466 -23.75049,-46.58567 -23.75281,-46.58687 -23.76363,-46.59193 -23.76333,-46.59695 -23.7658,-46.59736 -23.76534,-46.59696 -23.76512,-46.59721 -23.76451,-46.5955 -23.76343,-46.59597 -23.76263,-46.59733 -23.76257,-46.59961 -23.7636,-46.60123 -23.7636,-46.60195 -23.76321,-46.60095 -23.75929,-46.60051 -23.75909,-46.60026 -23.75829,-46.59795 -23.7566,-46.59746 -23.75569,-46.59583 -23.755,-46.59595 -23.75474,-46.59532 -23.75406)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'dos-alvarenga';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Dos Casa', 'dos-casa', 'sp-sao-bernardo-do-campo-dos-casa', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'dos-casa' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56681 -23.73867,-46.5735 -23.74657,-46.57488 -23.74747,-46.57691 -23.74614,-46.57618 -23.74571,-46.578 -23.74453,-46.57817 -23.7437,-46.57762 -23.74334,-46.57859 -23.74278,-46.57832 -23.74238,-46.58023 -23.74159,-46.58135 -23.74039,-46.58081 -23.74021,-46.58117 -23.73954,-46.58164 -23.73476,-46.58209 -23.73434,-46.58157 -23.73318,-46.57857 -23.73149,-46.57789 -23.72889,-46.57726 -23.72819,-46.57533 -23.72803,-46.57021 -23.7289,-46.57013 -23.72667,-46.56051 -23.72635,-46.56054 -23.72795,-46.55947 -23.72907,-46.55986 -23.72909,-46.55983 -23.73108,-46.55923 -23.73171,-46.55757 -23.732,-46.55946 -23.73336,-46.56145 -23.73336,-46.56201 -23.7347,-46.56483 -23.73419,-46.56644 -23.73434,-46.5668 -23.73493,-46.5663 -23.73705,-46.5665 -23.73884,-46.56681 -23.73867)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'dos-casa';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Dos Finco', 'dos-finco', 'sp-sao-bernardo-do-campo-dos-finco', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'dos-finco' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54082 -23.80013,-46.5403 -23.80068,-46.53983 -23.80343,-46.54161 -23.80502,-46.54282 -23.80493,-46.54287 -23.80531,-46.54293 -23.80438,-46.54355 -23.80323,-46.54312 -23.80267,-46.54347 -23.80262,-46.54462 -23.80284,-46.54523 -23.80377,-46.54635 -23.80408,-46.5474 -23.8055,-46.54898 -23.80562,-46.54872 -23.80494,-46.54596 -23.80317,-46.5457 -23.80206,-46.54508 -23.80145,-46.54628 -23.79963,-46.54652 -23.8,-46.54636 -23.80125,-46.5469 -23.80232,-46.54771 -23.803,-46.54832 -23.80249,-46.549 -23.80275,-46.54941 -23.80214,-46.55054 -23.80204,-46.55112 -23.80096,-46.5501 -23.79979,-46.55113 -23.79952,-46.55169 -23.79846,-46.55154 -23.79975,-46.55191 -23.8002,-46.55199 -23.80144,-46.55249 -23.80184,-46.55308 -23.80151,-46.55455 -23.79869,-46.5543 -23.80052,-46.55338 -23.80314,-46.55357 -23.80353,-46.55385 -23.80347,-46.5538 -23.80268,-46.55491 -23.8018,-46.55603 -23.80231,-46.55663 -23.80209,-46.55734 -23.80163,-46.55744 -23.80095,-46.55794 -23.80073,-46.55783 -23.80039,-46.55839 -23.79963,-46.55813 -23.79915,-46.55697 -23.79923,-46.55668 -23.79888,-46.55985 -23.79562,-46.55796 -23.79547,-46.55709 -23.7965,-46.55641 -23.79657,-46.55687 -23.79576,-46.55657 -23.79533,-46.55578 -23.79486,-46.55441 -23.79488,-46.55551 -23.79421,-46.55682 -23.79424,-46.55748 -23.79468,-46.55818 -23.79446,-46.55855 -23.79365,-46.55887 -23.79421,-46.55935 -23.7943,-46.55955 -23.79372,-46.56019 -23.79388,-46.56046 -23.79273,-46.56097 -23.79328,-46.56177 -23.79319,-46.56195 -23.79268,-46.56123 -23.79159,-46.56163 -23.79111,-46.56272 -23.79208,-46.56435 -23.79121,-46.56529 -23.79131,-46.56542 -23.79045,-46.56613 -23.79098,-46.56858 -23.7901,-46.56866 -23.78937,-46.56812 -23.78895,-46.56894 -23.7883,-46.56894 -23.78735,-46.56845 -23.78691,-46.56886 -23.78647,-46.56877 -23.78567,-46.56741 -23.78529,-46.56531 -23.78714,-46.56554 -23.78573,-46.56499 -23.78488,-46.56264 -23.78483,-46.56132 -23.78558,-46.5609 -23.78504,-46.55949 -23.78515,-46.55894 -23.78648,-46.55803 -23.78603,-46.55685 -23.78626,-46.55736 -23.78811,-46.55622 -23.78761,-46.55571 -23.78834,-46.5568 -23.78969,-46.55558 -23.78943,-46.55457 -23.79078,-46.55341 -23.79227,-46.55306 -23.79221,-46.55426 -23.78863,-46.5541 -23.7878,-46.55326 -23.78745,-46.55367 -23.78629,-46.55336 -23.78576,-46.55277 -23.78552,-46.55171 -23.78589,-46.55072 -23.78867,-46.55027 -23.78903,-46.55035 -23.78561,-46.54994 -23.78532,-46.54848 -23.78531,-46.54801 -23.78579,-46.5482 -23.78746,-46.54709 -23.78715,-46.54612 -23.78801,-46.54588 -23.78733,-46.54681 -23.78583,-46.54623 -23.78541,-46.54536 -23.78611,-46.54488 -23.78868,-46.54383 -23.78983,-46.54401 -23.79083,-46.54475 -23.7914,-46.54417 -23.79131,-46.54449 -23.79208,-46.5439 -23.79144,-46.54334 -23.7915,-46.54237 -23.79374,-46.54202 -23.79337,-46.54232 -23.79266,-46.54206 -23.79052,-46.54145 -23.79013,-46.53896 -23.79038,-46.53853 -23.78994,-46.53894 -23.78938,-46.54039 -23.78926,-46.54205 -23.78843,-46.54221 -23.7874,-46.54187 -23.78682,-46.54337 -23.78584,-46.54333 -23.78459,-46.54269 -23.78388,-46.54153 -23.78353,-46.54209 -23.78264,-46.54072 -23.7809,-46.53945 -23.78133,-46.53695 -23.78327,-46.53471 -23.78386,-46.53455 -23.78447,-46.53371 -23.78494,-46.53203 -23.78523,-46.5317 -23.78561,-46.53209 -23.78561,-46.53132 -23.78637,-46.5294 -23.78758,-46.53116 -23.78895,-46.5333 -23.79196,-46.53015 -23.79358,-46.52879 -23.79484,-46.52867 -23.79566,-46.52893 -23.79652,-46.52972 -23.79719,-46.53176 -23.79668,-46.53145 -23.79861,-46.53269 -23.79869,-46.53208 -23.79919,-46.53178 -23.80075,-46.53273 -23.80228,-46.53465 -23.80115,-46.53428 -23.8026,-46.53356 -23.80356,-46.53413 -23.8046,-46.53342 -23.80496,-46.5332 -23.80548,-46.53344 -23.80595,-46.53539 -23.806,-46.53648 -23.80196,-46.53721 -23.80124,-46.53752 -23.80134,-46.53756 -23.80282,-46.53707 -23.8037,-46.53691 -23.80556,-46.53758 -23.80619,-46.53853 -23.80566,-46.53885 -23.80408,-46.53858 -23.80318,-46.53924 -23.80142,-46.54082 -23.80013)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'dos-finco';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Dos Imigrantes', 'dos-imigrantes', 'sp-sao-bernardo-do-campo-dos-imigrantes', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'dos-imigrantes' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.58439 -23.90571,-46.59058 -23.89725,-46.59185 -23.89677,-46.59299 -23.89722,-46.59389 -23.89637,-46.59582 -23.89592,-46.59624 -23.89541,-46.59567 -23.895,-46.59466 -23.89499,-46.59441 -23.89364,-46.59316 -23.8931,-46.59239 -23.89348,-46.59203 -23.89427,-46.59076 -23.89378,-46.58967 -23.89425,-46.58707 -23.89349,-46.5855 -23.89388,-46.58498 -23.89362,-46.58322 -23.89448,-46.58132 -23.89439,-46.57779 -23.89539,-46.57659 -23.89617,-46.57513 -23.89592,-46.57298 -23.89361,-46.57047 -23.88778,-46.56959 -23.88758,-46.56823 -23.88652,-46.56656 -23.88742,-46.56599 -23.8874,-46.56721 -23.88387,-46.56283 -23.87862,-46.55662 -23.87884,-46.55593 -23.87964,-46.55456 -23.88426,-46.55351 -23.88578,-46.55262 -23.88561,-46.54727 -23.8811,-46.54693 -23.88166,-46.54737 -23.88285,-46.54678 -23.88315,-46.54642 -23.88584,-46.54589 -23.88698,-46.54512 -23.88655,-46.54506 -23.88185,-46.54455 -23.88113,-46.54474 -23.88065,-46.54439 -23.8793,-46.54394 -23.87885,-46.54294 -23.87875,-46.54114 -23.88013,-46.5404 -23.88118,-46.54046 -23.88186,-46.54004 -23.88192,-46.54086 -23.88309,-46.53871 -23.88513,-46.53856 -23.88595,-46.53704 -23.88675,-46.53778 -23.88509,-46.53759 -23.88402,-46.5382 -23.88362,-46.53826 -23.88209,-46.53577 -23.88215,-46.53405 -23.88337,-46.53445 -23.88208,-46.5332 -23.88137,-46.53347 -23.88096,-46.53456 -23.88057,-46.53558 -23.88112,-46.53611 -23.88104,-46.5067 -23.85277,-46.50437 -23.85122,-46.50388 -23.85603,-46.50271 -23.85871,-46.49605 -23.86489,-46.4929 -23.86955,-46.48956 -23.87166,-46.49006 -23.87325,-46.4915 -23.87431,-46.48946 -23.87524,-46.48897 -23.87676,-46.48772 -23.87782,-46.48797 -23.88089,-46.48717 -23.88266,-46.48769 -23.88456,-46.48981 -23.88779,-46.49262 -23.89039,-46.493 -23.89192,-46.49313 -23.89596,-46.49615 -23.89913,-46.49742 -23.90147,-46.49912 -23.90238,-46.50086 -23.90238,-46.50306 -23.90448,-46.50378 -23.90478,-46.50551 -23.90442,-46.50656 -23.90484,-46.50906 -23.90415,-46.51248 -23.90438,-46.51413 -23.90498,-46.51501 -23.90587,-46.51715 -23.90496,-46.51977 -23.90524,-46.5211 -23.90709,-46.52242 -23.90775,-46.52164 -23.90911,-46.52247 -23.90987,-46.52269 -23.91118,-46.52088 -23.91096,-46.52078 -23.9115,-46.52128 -23.91225,-46.52303 -23.91325,-46.52436 -23.91336,-46.52544 -23.91528,-46.52605 -23.91576,-46.52806 -23.91617,-46.52891 -23.9167,-46.53015 -23.91668,-46.53211 -23.91746,-46.53325 -23.9187,-46.53359 -23.91981,-46.53474 -23.92021,-46.53405 -23.92126,-46.53514 -23.9231,-46.53653 -23.92343,-46.53711 -23.92401,-46.53871 -23.92361,-46.54061 -23.92356,-46.54387 -23.92626,-46.54455 -23.92737,-46.54375 -23.92837,-46.54568 -23.93015,-46.54653 -23.93031,-46.54827 -23.92973,-46.548 -23.93154,-46.54838 -23.93324,-46.54916 -23.93415,-46.55029 -23.9346,-46.55033 -23.93571,-46.55072 -23.93636,-46.5518 -23.93636,-46.55221 -23.93698,-46.55187 -23.93913,-46.55217 -23.9404,-46.55637 -23.94146,-46.5569 -23.94351,-46.55873 -23.94628,-46.56041 -23.94733,-46.56097 -23.9465,-46.56348 -23.94859,-46.56434 -23.95064,-46.56431 -23.95271,-46.56514 -23.95347,-46.56674 -23.9542,-46.56766 -23.95376,-46.56764 -23.95105,-46.56616 -23.94969,-46.56738 -23.9495,-46.56726 -23.94818,-46.56763 -23.94758,-46.56967 -23.94679,-46.56977 -23.94867,-46.57135 -23.95249,-46.57247 -23.95331,-46.57426 -23.95347,-46.57531 -23.95394,-46.57739 -23.95701,-46.57857 -23.95678,-46.58029 -23.95577,-46.58152 -23.95679,-46.58245 -23.95852,-46.5848 -23.95958,-46.58486 -23.96047,-46.5853 -23.96084,-46.58826 -23.96136,-46.58867 -23.96231,-46.5893 -23.96259,-46.59224 -23.96295,-46.59527 -23.96535,-46.59594 -23.96523,-46.59636 -23.96414,-46.5973 -23.96344,-46.60029 -23.96356,-46.6053 -23.96546,-46.60697 -23.96561,-46.60843 -23.96716,-46.60937 -23.96764,-46.61195 -23.96776,-46.61159 -23.9665,-46.61048 -23.96607,-46.61107 -23.96549,-46.61081 -23.96496,-46.60941 -23.96461,-46.6082 -23.96364,-46.6086 -23.96233,-46.60829 -23.96147,-46.61018 -23.9604,-46.60965 -23.96026,-46.60948 -23.95979,-46.60823 -23.95984,-46.60884 -23.95896,-46.60787 -23.95845,-46.60653 -23.95695,-46.60725 -23.95647,-46.60739 -23.95598,-46.60709 -23.95386,-46.60814 -23.95339,-46.61124 -23.95087,-46.61096 -23.94996,-46.61011 -23.94993,-46.6092 -23.94881,-46.60777 -23.94846,-46.60748 -23.94687,-46.60783 -23.94584,-46.60712 -23.94479,-46.60878 -23.94132,-46.60787 -23.9406,-46.60773 -23.93972,-46.60708 -23.93886,-46.6077 -23.93762,-46.60829 -23.93722,-46.60984 -23.93697,-46.61135 -23.9379,-46.61301 -23.93809,-46.6135 -23.93779,-46.61385 -23.93691,-46.61565 -23.93667,-46.61645 -23.93545,-46.6162 -23.93491,-46.61688 -23.93356,-46.61672 -23.93085,-46.6164 -23.9306,-46.61389 -23.93151,-46.61313 -23.9302,-46.61171 -23.92959,-46.61162 -23.92804,-46.61078 -23.92758,-46.60937 -23.92771,-46.60969 -23.92619,-46.61077 -23.92461,-46.60921 -23.9233,-46.60915 -23.9224,-46.59862 -23.92685,-46.59379 -23.91897,-46.58439 -23.90571)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'dos-imigrantes';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Ferrazópolis', 'ferrazopolis', 'sp-sao-bernardo-do-campo-ferrazopolis', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'ferrazopolis' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53296 -23.72903,-46.53381 -23.73003,-46.53442 -23.72989,-46.5349 -23.73123,-46.53397 -23.73107,-46.53352 -23.73138,-46.53358 -23.73278,-46.5339 -23.73298,-46.53435 -23.7351,-46.53421 -23.73563,-46.53173 -23.73748,-46.5315 -23.73892,-46.53033 -23.73891,-46.53021 -23.74077,-46.53475 -23.74108,-46.53527 -23.74171,-46.53629 -23.74178,-46.53802 -23.74007,-46.53846 -23.73974,-46.53897 -23.74055,-46.53939 -23.74029,-46.53942 -23.7412,-46.53966 -23.73972,-46.53992 -23.73969,-46.54028 -23.74215,-46.54095 -23.74229,-46.54257 -23.73673,-46.55193 -23.72442,-46.54941 -23.7228,-46.54939 -23.72202,-46.54884 -23.72155,-46.54501 -23.72248,-46.53813 -23.72181,-46.53321 -23.72549,-46.53128 -23.72754,-46.53296 -23.72903)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'ferrazopolis';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Independência', 'independencia', 'sp-sao-bernardo-do-campo-independencia', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'independencia' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57903 -23.69612,-46.57793 -23.69757,-46.57591 -23.70536,-46.57386 -23.71166,-46.58619 -23.71175,-46.58844 -23.70837,-46.58962 -23.70562,-46.59064 -23.70461,-46.5898 -23.70241,-46.58996 -23.70121,-46.58915 -23.70012,-46.58842 -23.69972,-46.58879 -23.69852,-46.58797 -23.69733,-46.58652 -23.69667,-46.5844 -23.69388,-46.5811 -23.69256,-46.57919 -23.69074,-46.58001 -23.69459,-46.57903 -23.69612)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'independencia';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Jordanópolis', 'jordanopolis', 'sp-sao-bernardo-do-campo-jordanopolis', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'jordanopolis' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56626 -23.68531,-46.56475 -23.68965,-46.56615 -23.68995,-46.57332 -23.68948,-46.57919 -23.69074,-46.57868 -23.68921,-46.58019 -23.68485,-46.57995 -23.68321,-46.5787 -23.68061,-46.57865 -23.68003,-46.57937 -23.67843,-46.58064 -23.67721,-46.5804 -23.67658,-46.57926 -23.67585,-46.57761 -23.67233,-46.57081 -23.67218,-46.56626 -23.68531)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'jordanopolis';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Montanhão', 'montanhao', 'sp-sao-bernardo-do-campo-montanhao', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'montanhao' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53047 -23.74089,-46.53021 -23.74077,-46.53033 -23.73891,-46.5315 -23.73892,-46.53173 -23.73748,-46.53421 -23.73563,-46.53422 -23.73415,-46.53358 -23.73278,-46.53352 -23.73138,-46.53397 -23.73107,-46.5349 -23.73123,-46.53442 -23.72989,-46.53381 -23.73003,-46.53128 -23.72754,-46.53286 -23.72585,-46.52954 -23.72399,-46.52776 -23.72395,-46.52643 -23.72242,-46.52817 -23.72049,-46.52719 -23.71891,-46.52792 -23.71829,-46.52812 -23.71844,-46.52805 -23.71814,-46.52936 -23.71702,-46.52977 -23.71605,-46.52955 -23.71549,-46.52984 -23.71497,-46.53014 -23.7151,-46.5298 -23.7148,-46.53023 -23.71364,-46.53115 -23.71297,-46.53054 -23.71178,-46.53086 -23.71007,-46.53044 -23.70936,-46.53324 -23.70696,-46.53281 -23.70633,-46.53015 -23.70751,-46.52578 -23.70794,-46.52444 -23.71052,-46.5233 -23.711,-46.52299 -23.71019,-46.52077 -23.71079,-46.52101 -23.71168,-46.52047 -23.71167,-46.52186 -23.71472,-46.52065 -23.71568,-46.5201 -23.71675,-46.51854 -23.71793,-46.51764 -23.71931,-46.51746 -23.72189,-46.51839 -23.72383,-46.51763 -23.72465,-46.51688 -23.72781,-46.51784 -23.73116,-46.51957 -23.73316,-46.52037 -23.73508,-46.51775 -23.7377,-46.51848 -23.74003,-46.51754 -23.7422,-46.51955 -23.74477,-46.52111 -23.74582,-46.52305 -23.74609,-46.52556 -23.74563,-46.52644 -23.74589,-46.52756 -23.74708,-46.52792 -23.74839,-46.52624 -23.74892,-46.52483 -23.74987,-46.52266 -23.75009,-46.52121 -23.74909,-46.51906 -23.74917,-46.51855 -23.74828,-46.51798 -23.74804,-46.51487 -23.74773,-46.51355 -23.74678,-46.51216 -23.74761,-46.51133 -23.74757,-46.50931 -23.74664,-46.50753 -23.74516,-46.507 -23.74374,-46.50646 -23.74332,-46.50401 -23.74479,-46.50232 -23.74501,-46.50125 -23.74624,-46.49937 -23.74603,-46.49653 -23.74782,-46.49556 -23.74958,-46.49605 -23.75036,-46.49507 -23.75147,-46.49412 -23.75396,-46.49553 -23.75571,-46.49654 -23.75472,-46.49609 -23.75587,-46.49718 -23.75634,-46.49746 -23.7558,-46.49816 -23.75647,-46.50167 -23.75349,-46.50238 -23.75312,-46.50273 -23.75334,-46.50217 -23.75401,-46.50252 -23.7547,-46.50034 -23.75626,-46.49969 -23.75828,-46.50001 -23.75894,-46.50092 -23.75934,-46.50211 -23.75778,-46.50248 -23.75778,-46.50192 -23.75879,-46.503 -23.75976,-46.50215 -23.76003,-46.50219 -23.76143,-46.50392 -23.76145,-46.50399 -23.76188,-46.50502 -23.76203,-46.50588 -23.76184,-46.50522 -23.76412,-46.50704 -23.76576,-46.50761 -23.76575,-46.50787 -23.76488,-46.50733 -23.76379,-46.50679 -23.7635,-46.50736 -23.76298,-46.50852 -23.75999,-46.50822 -23.75864,-46.50755 -23.75797,-46.50826 -23.75756,-46.50905 -23.75616,-46.50942 -23.75637,-46.50887 -23.75784,-46.50937 -23.76082,-46.50867 -23.76298,-46.50912 -23.76693,-46.50986 -23.76681,-46.51025 -23.76597,-46.51057 -23.76634,-46.51032 -23.76689,-46.51065 -23.76709,-46.51173 -23.7668,-46.51173 -23.76531,-46.51103 -23.76388,-46.51073 -23.76179,-46.51087 -23.76158,-46.51156 -23.76313,-46.5124 -23.76281,-46.5129 -23.76104,-46.51272 -23.75982,-46.51308 -23.75836,-46.51418 -23.76012,-46.5149 -23.76012,-46.51538 -23.75941,-46.51557 -23.76039,-46.51597 -23.76058,-46.51745 -23.76008,-46.51804 -23.75939,-46.51798 -23.75766,-46.51755 -23.75657,-46.51847 -23.75674,-46.51847 -23.75797,-46.51897 -23.7595,-46.51945 -23.75982,-46.52068 -23.75897,-46.52063 -23.75973,-46.52111 -23.75969,-46.5212 -23.76077,-46.52277 -23.76189,-46.52481 -23.76033,-46.52517 -23.75908,-46.52563 -23.76048,-46.52701 -23.76087,-46.52532 -23.76087,-46.525 -23.76319,-46.52533 -23.76356,-46.52677 -23.76333,-46.52718 -23.76532,-46.52781 -23.76541,-46.52859 -23.76491,-46.52873 -23.7644,-46.52943 -23.7642,-46.53039 -23.76294,-46.53009 -23.76489,-46.52924 -23.76597,-46.52933 -23.76664,-46.52966 -23.7672,-46.53124 -23.76645,-46.53146 -23.76662,-46.5311 -23.76715,-46.53186 -23.76852,-46.53308 -23.76792,-46.53324 -23.76889,-46.534 -23.7696,-46.53441 -23.76795,-46.53386 -23.76142,-46.53459 -23.75807,-46.53395 -23.75588,-46.53398 -23.75465,-46.53922 -23.74707,-46.54082 -23.74226,-46.54028 -23.74215,-46.54022 -23.74049,-46.53987 -23.74032,-46.53983 -23.73963,-46.53942 -23.7412,-46.53939 -23.74029,-46.53897 -23.74055,-46.53846 -23.73974,-46.53629 -23.74178,-46.53527 -23.74171,-46.53475 -23.74108,-46.53047 -23.74089)),((-46.51758 -23.70892,-46.51727 -23.70974,-46.52028 -23.71139,-46.52044 -23.71015,-46.51953 -23.7095,-46.51758 -23.70892)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'montanhao';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Nova Petrópolis', 'nova-petropolis', 'sp-sao-bernardo-do-campo-nova-petropolis', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'nova-petropolis' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53776 -23.71256,-46.54133 -23.71045,-46.54221 -23.70935,-46.54437 -23.71083,-46.54699 -23.7077,-46.55072 -23.70558,-46.55135 -23.69937,-46.54976 -23.70001,-46.54773 -23.70007,-46.53375 -23.70665,-46.53044 -23.70936,-46.53086 -23.71007,-46.53074 -23.71085,-46.53054 -23.71178,-46.53115 -23.71297,-46.53023 -23.71364,-46.5298 -23.7148,-46.53014 -23.7151,-46.52984 -23.71497,-46.52955 -23.71549,-46.5298 -23.7157,-46.52944 -23.71687,-46.52805 -23.71814,-46.52812 -23.71844,-46.52792 -23.71829,-46.52719 -23.71891,-46.52817 -23.72049,-46.53087 -23.71825,-46.53244 -23.71778,-46.53283 -23.71643,-46.53371 -23.7159,-46.53304 -23.71526,-46.53451 -23.71546,-46.53776 -23.71256)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'nova-petropolis';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Paulicéia', 'pauliceia', 'sp-sao-bernardo-do-campo-pauliceia', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'pauliceia' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.59235 -23.67654,-46.60006 -23.67077,-46.59901 -23.66907,-46.59911 -23.66829,-46.59814 -23.66709,-46.59633 -23.66343,-46.59271 -23.66209,-46.58992 -23.65997,-46.58953 -23.65946,-46.5882 -23.65919,-46.58467 -23.65465,-46.58243 -23.65801,-46.57671 -23.65773,-46.57081 -23.67218,-46.57761 -23.67233,-46.57751 -23.67198,-46.57899 -23.67277,-46.58303 -23.67248,-46.58614 -23.67386,-46.58845 -23.67642,-46.59056 -23.67679,-46.59134 -23.6773,-46.59235 -23.67654)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'pauliceia';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Planalto', 'planalto', 'sp-sao-bernardo-do-campo-planalto', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'planalto' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57521 -23.70754,-46.57793 -23.69757,-46.58001 -23.69459,-46.57919 -23.69074,-46.57332 -23.68948,-46.5701 -23.68962,-46.56615 -23.68995,-46.56492 -23.6897,-46.5613 -23.70039,-46.56125 -23.70354,-46.56088 -23.70485,-46.5614 -23.7049,-46.56142 -23.71133,-46.57371 -23.71171,-46.57521 -23.70754)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'planalto';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Rio Grande', 'rio-grande', 'sp-sao-bernardo-do-campo-rio-grande', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'rio-grande' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53126 -23.79298,-46.5333 -23.79196,-46.53116 -23.78895,-46.5294 -23.78758,-46.53209 -23.78561,-46.5317 -23.78561,-46.53244 -23.78504,-46.53227 -23.78469,-46.53261 -23.78426,-46.53331 -23.78398,-46.53486 -23.78246,-46.53621 -23.78187,-46.53726 -23.78078,-46.53605 -23.77863,-46.53533 -23.77824,-46.53389 -23.7798,-46.53332 -23.77839,-46.53372 -23.77748,-46.53351 -23.7767,-46.53145 -23.77595,-46.5304 -23.77607,-46.53002 -23.77488,-46.5292 -23.77486,-46.52753 -23.77589,-46.52567 -23.77642,-46.52463 -23.77721,-46.52466 -23.77899,-46.52357 -23.77859,-46.52322 -23.77883,-46.52328 -23.78044,-46.52263 -23.78086,-46.52152 -23.77987,-46.52081 -23.77974,-46.51976 -23.77993,-46.5187 -23.78082,-46.52355 -23.78569,-46.51175 -23.79603,-46.51093 -23.79769,-46.50992 -23.80452,-46.51084 -23.80543,-46.51117 -23.80401,-46.51073 -23.8018,-46.51151 -23.79721,-46.51206 -23.79816,-46.51186 -23.7995,-46.51215 -23.80057,-46.5132 -23.80006,-46.51465 -23.79841,-46.51412 -23.80022,-46.51241 -23.80163,-46.51281 -23.80282,-46.51505 -23.80167,-46.5143 -23.8025,-46.51438 -23.80291,-46.51512 -23.80305,-46.51528 -23.80279,-46.51594 -23.80344,-46.51624 -23.80316,-46.51755 -23.80351,-46.51779 -23.80301,-46.51723 -23.80256,-46.51805 -23.80234,-46.51796 -23.80167,-46.51703 -23.80034,-46.51762 -23.80004,-46.51759 -23.79749,-46.51807 -23.79752,-46.51879 -23.79611,-46.51878 -23.79524,-46.51927 -23.79626,-46.51865 -23.79694,-46.51803 -23.79879,-46.51812 -23.80027,-46.51883 -23.80096,-46.51964 -23.80063,-46.51962 -23.80017,-46.52051 -23.79948,-46.52139 -23.79758,-46.52219 -23.79688,-46.52118 -23.80007,-46.52228 -23.80051,-46.52066 -23.80084,-46.52037 -23.80134,-46.52054 -23.80195,-46.52019 -23.80221,-46.52031 -23.80328,-46.52146 -23.80281,-46.52102 -23.80481,-46.5222 -23.80485,-46.52289 -23.80444,-46.52331 -23.80364,-46.52306 -23.80319,-46.52422 -23.80286,-46.52535 -23.80059,-46.52526 -23.80256,-46.52347 -23.80598,-46.52428 -23.80601,-46.52475 -23.8055,-46.52475 -23.8049,-46.52586 -23.80517,-46.52737 -23.80396,-46.52763 -23.8048,-46.52679 -23.80567,-46.52664 -23.80648,-46.52764 -23.80657,-46.52896 -23.80731,-46.52847 -23.8063,-46.52899 -23.80613,-46.52985 -23.80665,-46.53091 -23.8066,-46.53101 -23.806,-46.53154 -23.80604,-46.53203 -23.80552,-46.53135 -23.80465,-46.53118 -23.80373,-46.53026 -23.80337,-46.53069 -23.80237,-46.52997 -23.8016,-46.52916 -23.80194,-46.5291 -23.80126,-46.52844 -23.80102,-46.52597 -23.79766,-46.52744 -23.79862,-46.5285 -23.79837,-46.52854 -23.79913,-46.52915 -23.79974,-46.53053 -23.79987,-46.53176 -23.79668,-46.52972 -23.79719,-46.52871 -23.79608,-46.52871 -23.7951,-46.53015 -23.79358,-46.53126 -23.79298)),((-46.51615 -23.77842,-46.51822 -23.77817,-46.52047 -23.77734,-46.52255 -23.77722,-46.52241 -23.77695,-46.52356 -23.77453,-46.52342 -23.77389,-46.52298 -23.77377,-46.5215 -23.77416,-46.52212 -23.77212,-46.52127 -23.77046,-46.51931 -23.7695,-46.51668 -23.76887,-46.51476 -23.77211,-46.51176 -23.77377,-46.51132 -23.77414,-46.5112 -23.77297,-46.51057 -23.77282,-46.51027 -23.77411,-46.5058 -23.77812,-46.50259 -23.78185,-46.50277 -23.78219,-46.50352 -23.78248,-46.50486 -23.78101,-46.50623 -23.78099,-46.50671 -23.77997,-46.50851 -23.77918,-46.51615 -23.77842)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'rio-grande';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Rio Pequeno', 'rio-pequeno', 'sp-sao-bernardo-do-campo-rio-pequeno', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'rio-pequeno' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53734 -23.87928,-46.5369 -23.87815,-46.53719 -23.87716,-46.53827 -23.87689,-46.53847 -23.87773,-46.539 -23.87774,-46.5391 -23.87738,-46.53866 -23.87684,-46.53975 -23.87662,-46.53946 -23.876,-46.54014 -23.87559,-46.54099 -23.876,-46.54133 -23.87725,-46.54162 -23.87726,-46.54176 -23.87679,-46.54277 -23.87718,-46.54285 -23.87607,-46.54236 -23.87544,-46.54244 -23.87473,-46.54283 -23.8751,-46.54316 -23.87483,-46.54343 -23.87503,-46.5442 -23.87384,-46.54297 -23.87331,-46.54491 -23.87335,-46.54553 -23.87212,-46.54604 -23.87253,-46.54711 -23.87179,-46.54651 -23.87125,-46.54409 -23.87127,-46.54411 -23.87219,-46.54343 -23.87248,-46.54324 -23.87113,-46.54235 -23.87104,-46.54188 -23.87139,-46.54196 -23.87224,-46.54002 -23.87203,-46.53661 -23.87314,-46.53656 -23.87237,-46.5376 -23.87217,-46.53849 -23.87029,-46.53878 -23.87016,-46.53895 -23.87079,-46.53936 -23.87081,-46.53963 -23.87026,-46.53931 -23.87004,-46.54084 -23.87024,-46.54101 -23.86963,-46.54038 -23.86956,-46.53998 -23.86905,-46.54015 -23.86851,-46.54073 -23.86822,-46.5429 -23.86891,-46.54297 -23.86977,-46.54389 -23.86966,-46.54476 -23.86856,-46.54501 -23.86966,-46.54576 -23.87014,-46.54646 -23.86927,-46.54685 -23.87002,-46.54859 -23.86995,-46.54816 -23.86934,-46.54625 -23.86895,-46.54639 -23.86859,-46.5477 -23.86832,-46.54912 -23.86902,-46.54886 -23.86796,-46.54695 -23.8677,-46.54632 -23.86718,-46.54731 -23.86665,-46.54779 -23.86561,-46.54806 -23.86682,-46.54905 -23.86682,-46.54958 -23.86532,-46.5512 -23.86435,-46.55144 -23.86465,-46.55007 -23.86598,-46.54983 -23.86721,-46.55106 -23.86711,-46.55118 -23.86617,-46.55178 -23.86644,-46.55208 -23.86573,-46.55285 -23.86542,-46.55307 -23.86499,-46.55278 -23.86421,-46.55155 -23.86455,-46.55135 -23.86428,-46.55203 -23.86373,-46.55213 -23.8632,-46.55159 -23.85998,-46.55111 -23.8594,-46.55081 -23.85964,-46.55114 -23.86169,-46.55044 -23.86085,-46.55004 -23.86117,-46.54944 -23.86409,-46.54898 -23.86425,-46.5484 -23.86345,-46.54757 -23.86391,-46.54503 -23.86435,-46.54486 -23.86387,-46.5483 -23.86204,-46.54841 -23.86164,-46.54787 -23.86119,-46.54866 -23.86115,-46.54985 -23.85825,-46.54769 -23.86062,-46.54627 -23.86055,-46.54574 -23.86087,-46.54585 -23.86036,-46.54787 -23.85947,-46.54866 -23.85835,-46.54854 -23.85782,-46.54731 -23.85775,-46.54481 -23.8585,-46.54489 -23.85809,-46.54794 -23.85688,-46.54828 -23.85625,-46.54729 -23.85572,-46.54636 -23.85581,-46.54637 -23.85366,-46.54584 -23.85266,-46.54497 -23.8537,-46.54514 -23.85622,-46.54448 -23.85685,-46.54392 -23.8567,-46.54448 -23.85515,-46.54393 -23.85285,-46.54455 -23.85195,-46.54453 -23.85135,-46.54359 -23.85125,-46.54369 -23.84935,-46.54228 -23.84956,-46.54202 -23.85034,-46.54098 -23.85114,-46.54056 -23.85062,-46.53954 -23.8505,-46.53894 -23.85091,-46.53877 -23.85166,-46.53908 -23.85338,-46.53972 -23.8536,-46.54022 -23.85334,-46.54032 -23.85368,-46.54093 -23.85379,-46.54172 -23.85293,-46.54172 -23.85244,-46.54213 -23.85237,-46.54252 -23.85304,-46.54313 -23.85319,-46.54289 -23.85244,-46.54363 -23.8531,-46.54386 -23.85392,-46.54303 -23.85552,-46.54124 -23.85643,-46.54142 -23.85704,-46.54268 -23.85736,-46.54225 -23.85791,-46.54235 -23.85878,-46.54044 -23.85776,-46.5399 -23.85786,-46.53966 -23.85871,-46.54066 -23.8601,-46.54062 -23.86098,-46.53924 -23.85932,-46.53819 -23.8597,-46.53787 -23.86046,-46.53818 -23.86152,-46.53765 -23.86165,-46.53734 -23.86232,-46.53827 -23.86334,-46.53714 -23.86313,-46.53631 -23.86421,-46.53619 -23.86496,-46.53571 -23.86537,-46.53604 -23.86692,-46.5358 -23.86635,-46.53435 -23.86559,-46.53366 -23.86565,-46.53122 -23.8675,-46.53079 -23.86886,-46.53024 -23.86702,-46.5324 -23.86524,-46.53238 -23.86462,-46.53367 -23.86298,-46.5345 -23.86306,-46.53483 -23.86242,-46.53572 -23.86276,-46.53623 -23.86197,-46.53594 -23.86133,-46.53611 -23.86045,-46.53464 -23.85999,-46.53545 -23.8594,-46.53551 -23.85878,-46.53616 -23.85929,-46.53658 -23.85905,-46.53654 -23.85796,-46.53688 -23.8578,-46.53724 -23.85822,-46.5378 -23.85795,-46.53856 -23.85648,-46.53829 -23.85619,-46.53718 -23.85621,-46.53425 -23.85793,-46.53327 -23.85815,-46.53332 -23.85774,-46.53382 -23.85697,-46.53553 -23.85598,-46.53565 -23.85548,-46.53744 -23.855,-46.53798 -23.85521,-46.53833 -23.85457,-46.53931 -23.85465,-46.53826 -23.85327,-46.53802 -23.8515,-46.53742 -23.85097,-46.53695 -23.85169,-46.53737 -23.85206,-46.53643 -23.85315,-46.53611 -23.85305,-46.53611 -23.85142,-46.53531 -23.85128,-46.53482 -23.85167,-46.53447 -23.85278,-46.53461 -23.85419,-46.53344 -23.85445,-46.53349 -23.85246,-46.53318 -23.85205,-46.53243 -23.85215,-46.53202 -23.85256,-46.53214 -23.85295,-46.53156 -23.85295,-46.53146 -23.85356,-46.53091 -23.85363,-46.53096 -23.8543,-46.5294 -23.85598,-46.52832 -23.85517,-46.52868 -23.85423,-46.52776 -23.85382,-46.52786 -23.85346,-46.529 -23.85314,-46.52929 -23.85283,-46.52916 -23.85177,-46.52819 -23.85097,-46.5304 -23.85111,-46.53081 -23.85017,-46.52987 -23.84993,-46.52952 -23.84808,-46.52885 -23.84775,-46.53023 -23.84722,-46.53057 -23.84814,-46.53153 -23.84777,-46.53146 -23.84849,-46.53221 -23.84886,-46.53299 -23.84767,-46.53316 -23.84864,-46.53388 -23.84886,-46.53425 -23.84849,-46.53441 -23.84886,-46.53509 -23.84821,-46.53522 -23.84714,-46.53562 -23.84726,-46.53582 -23.84787,-46.53557 -23.84862,-46.53579 -23.84896,-46.53659 -23.84888,-46.53737 -23.84808,-46.53947 -23.84801,-46.54098 -23.84656,-46.54102 -23.84601,-46.54037 -23.84579,-46.53891 -23.84675,-46.53817 -23.84784,-46.53749 -23.84791,-46.53892 -23.84564,-46.53856 -23.84503,-46.53783 -23.84535,-46.53715 -23.84626,-46.53611 -23.84442,-46.53337 -23.84407,-46.53188 -23.84534,-46.53177 -23.84384,-46.53 -23.84434,-46.53038 -23.84287,-46.53107 -23.84295,-46.53245 -23.84229,-46.53337 -23.8429,-46.53461 -23.84263,-46.53493 -23.84108,-46.5353 -23.84109,-46.53586 -23.84017,-46.53676 -23.8418,-46.53682 -23.84308,-46.53874 -23.84352,-46.53893 -23.84302,-46.53967 -23.84293,-46.53989 -23.84242,-46.53787 -23.84264,-46.5377 -23.84245,-46.53867 -23.84135,-46.53749 -23.84078,-46.53659 -23.84079,-46.53546 -23.83886,-46.53632 -23.83889,-46.53635 -23.83946,-46.53704 -23.83994,-46.53847 -23.83973,-46.53874 -23.83998,-46.53684 -23.8376,-46.53843 -23.83791,-46.53954 -23.83714,-46.53744 -23.83593,-46.5364 -23.83724,-46.53528 -23.83787,-46.53507 -23.83693,-46.53597 -23.83642,-46.53663 -23.8346,-46.53467 -23.83317,-46.53363 -23.83353,-46.53367 -23.83424,-46.53292 -23.8342,-46.533 -23.83674,-46.532 -23.83593,-46.53125 -23.83297,-46.53014 -23.83389,-46.52944 -23.83524,-46.53024 -23.83566,-46.52964 -23.83624,-46.52973 -23.83682,-46.53184 -23.83745,-46.53172 -23.83795,-46.53211 -23.83871,-46.53177 -23.83885,-46.53109 -23.83815,-46.53046 -23.83815,-46.5299 -23.8396,-46.52961 -23.83965,-46.52736 -23.83585,-46.52641 -23.83224,-46.52684 -23.83103,-46.5279 -23.83023,-46.52707 -23.83006,-46.52763 -23.82942,-46.52762 -23.82858,-46.52826 -23.82897,-46.52882 -23.82855,-46.52926 -23.82909,-46.53 -23.82808,-46.53001 -23.82945,-46.53053 -23.82967,-46.53116 -23.82916,-46.53153 -23.82801,-46.53197 -23.82886,-46.5324 -23.82882,-46.53298 -23.82945,-46.53323 -23.82928,-46.53308 -23.82758,-46.53371 -23.82703,-46.53302 -23.8264,-46.53181 -23.8272,-46.53116 -23.82686,-46.53171 -23.82662,-46.53181 -23.82591,-46.53131 -23.82529,-46.53174 -23.82515,-46.53165 -23.82472,-46.53235 -23.82376,-46.53297 -23.82345,-46.53268 -23.82287,-46.53036 -23.82297,-46.52722 -23.82649,-46.52666 -23.82621,-46.5268 -23.82551,-46.52743 -23.82495,-46.52777 -23.8234,-46.52744 -23.82311,-46.5259 -23.82305,-46.52751 -23.82155,-46.52912 -23.82161,-46.52944 -23.82106,-46.5304 -23.82136,-46.53212 -23.82114,-46.53232 -23.81989,-46.53285 -23.81989,-46.533 -23.82051,-46.53357 -23.8201,-46.53389 -23.81952,-46.53343 -23.81867,-46.53246 -23.81916,-46.53062 -23.8193,-46.53214 -23.81824,-46.53202 -23.8177,-46.53135 -23.81746,-46.53135 -23.81715,-46.53254 -23.81703,-46.533 -23.81618,-46.5335 -23.81596,-46.53326 -23.8155,-46.53215 -23.815,-46.53064 -23.81713,-46.529 -23.81809,-46.52834 -23.81918,-46.52837 -23.82047,-46.52803 -23.82087,-46.52528 -23.82097,-46.52431 -23.82119,-46.52408 -23.82161,-46.52379 -23.82148,-46.52348 -23.81819,-46.52419 -23.81775,-46.52436 -23.81698,-46.52387 -23.8164,-46.52242 -23.81611,-46.52358 -23.81546,-46.52433 -23.81551,-46.52433 -23.81444,-46.52254 -23.81398,-46.52208 -23.81308,-46.5244 -23.81326,-46.5246 -23.8127,-46.52578 -23.81246,-46.526 -23.81291,-46.52667 -23.81308,-46.52706 -23.81277,-46.52684 -23.81211,-46.52857 -23.8118,-46.52968 -23.81073,-46.52726 -23.80992,-46.52402 -23.81158,-46.52331 -23.81146,-46.52385 -23.81069,-46.52371 -23.80976,-46.52218 -23.80988,-46.52056 -23.80923,-46.52004 -23.80979,-46.52004 -23.81059,-46.51921 -23.81028,-46.51898 -23.81128,-46.51792 -23.81183,-46.51699 -23.81148,-46.51728 -23.81044,-46.51813 -23.8102,-46.51826 -23.80852,-46.5174 -23.80841,-46.51667 -23.80763,-46.51589 -23.80751,-46.51539 -23.80812,-46.51563 -23.80906,-46.51449 -23.81008,-46.51411 -23.81005,-46.51389 -23.80914,-46.5144 -23.80868,-46.51415 -23.80792,-46.5131 -23.80776,-46.512 -23.80884,-46.51238 -23.80942,-46.51283 -23.80943,-46.51297 -23.8101,-46.51219 -23.81003,-46.51165 -23.81107,-46.51079 -23.81012,-46.51036 -23.8112,-46.50927 -23.81061,-46.50909 -23.80964,-46.50981 -23.80889,-46.50925 -23.80834,-46.50959 -23.80757,-46.50909 -23.80715,-46.50815 -23.81204,-46.51156 -23.82336,-46.50004 -23.8335,-46.50551 -23.83923,-46.50437 -23.85122,-46.5067 -23.85277,-46.53611 -23.88104,-46.53647 -23.88098,-46.53658 -23.88052,-46.53622 -23.87965,-46.53743 -23.88019,-46.53734 -23.87928)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'rio-pequeno';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Rudge Ramos', 'rudge-ramos', 'sp-sao-bernardo-do-campo-rudge-ramos', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'rudge-ramos' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56027 -23.65698,-46.55351 -23.66658,-46.5531 -23.66762,-46.55316 -23.66909,-46.56774 -23.67144,-46.56891 -23.67304,-46.56928 -23.6753,-46.56961 -23.67556,-46.57671 -23.65773,-46.58349 -23.6456,-46.58466 -23.64441,-46.58433 -23.64374,-46.58338 -23.64104,-46.58052 -23.64338,-46.57408 -23.65034,-46.57273 -23.65047,-46.5717 -23.64952,-46.57086 -23.64924,-46.56504 -23.65082,-46.56365 -23.6522,-46.5629 -23.6538,-46.56128 -23.65517,-46.56027 -23.65698)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'rudge-ramos';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Santa Cruz', 'santa-cruz', 'sp-sao-bernardo-do-campo-santa-cruz', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'santa-cruz' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60243 -23.8435,-46.60194 -23.84254,-46.60123 -23.84219,-46.59803 -23.8427,-46.59143 -23.83969,-46.59125 -23.84,-46.59177 -23.84096,-46.59332 -23.84246,-46.59735 -23.8447,-46.59824 -23.84483,-46.59948 -23.84414,-46.60031 -23.84414,-46.60212 -23.84504,-46.60326 -23.84445,-46.60291 -23.84351,-46.60243 -23.8435)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'santa-cruz';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Santa Terezinha', 'santa-terezinha', 'sp-sao-bernardo-do-campo-santa-terezinha', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'santa-terezinha' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53531 -23.72391,-46.53813 -23.72181,-46.53881 -23.72182,-46.5391 -23.721,-46.54095 -23.72036,-46.54129 -23.718,-46.54207 -23.71648,-46.54194 -23.71459,-46.54437 -23.71083,-46.54221 -23.70935,-46.54133 -23.71045,-46.53618 -23.71374,-46.53637 -23.71397,-46.53451 -23.71546,-46.53401 -23.71524,-46.53304 -23.71526,-46.53371 -23.7159,-46.53283 -23.71643,-46.53244 -23.71778,-46.53087 -23.71825,-46.5289 -23.7196,-46.52643 -23.72242,-46.52776 -23.72395,-46.52954 -23.72399,-46.53286 -23.72585,-46.53531 -23.72391)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'santa-terezinha';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Taboão', 'taboao', 'sp-sao-bernardo-do-campo-taboao', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'taboao' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60238 -23.65466,-46.5992 -23.65302,-46.59648 -23.65282,-46.59545 -23.65162,-46.59481 -23.65158,-46.59092 -23.64951,-46.58469 -23.64527,-46.5849 -23.64482,-46.58466 -23.64441,-46.58349 -23.6456,-46.57671 -23.65773,-46.58243 -23.65801,-46.58467 -23.65465,-46.5882 -23.65919,-46.58953 -23.65946,-46.59096 -23.66097,-46.59284 -23.66216,-46.59603 -23.66346,-46.59894 -23.66319,-46.59983 -23.66258,-46.60123 -23.66271,-46.60181 -23.66285,-46.60487 -23.66554,-46.60585 -23.6674,-46.60909 -23.66951,-46.61051 -23.66857,-46.61031 -23.66826,-46.61304 -23.66642,-46.6133 -23.66566,-46.61307 -23.66345,-46.61482 -23.66224,-46.61641 -23.65909,-46.61634 -23.65797,-46.61536 -23.65893,-46.61489 -23.66,-46.61413 -23.66022,-46.61208 -23.65915,-46.61015 -23.6586,-46.60682 -23.65629,-46.60344 -23.65595,-46.60238 -23.65466)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'taboao';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Taquacetuba', 'taquacetuba', 'sp-sao-bernardo-do-campo-taquacetuba', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'taquacetuba' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60827 -23.82959,-46.60901 -23.82795,-46.61102 -23.82606,-46.61162 -23.8246,-46.61146 -23.82351,-46.61018 -23.82275,-46.61084 -23.82254,-46.61195 -23.82297,-46.61347 -23.82179,-46.61438 -23.82173,-46.61465 -23.82121,-46.6141 -23.82016,-46.61515 -23.82019,-46.61579 -23.81908,-46.61529 -23.81837,-46.61112 -23.81841,-46.61117 -23.81812,-46.61197 -23.81787,-46.61155 -23.81714,-46.61284 -23.81732,-46.61471 -23.81648,-46.61525 -23.81428,-46.615 -23.81272,-46.6154 -23.81176,-46.61703 -23.81051,-46.61817 -23.80873,-46.61959 -23.80863,-46.62074 -23.80825,-46.62102 -23.8078,-46.62049 -23.80714,-46.62072 -23.8066,-46.61988 -23.80561,-46.61787 -23.80517,-46.61854 -23.80493,-46.61883 -23.80438,-46.61883 -23.80245,-46.61746 -23.80209,-46.61898 -23.80147,-46.61871 -23.80088,-46.61947 -23.80053,-46.61905 -23.79787,-46.61688 -23.79836,-46.61466 -23.80012,-46.61414 -23.80107,-46.61209 -23.80116,-46.61107 -23.80166,-46.61073 -23.80244,-46.61175 -23.80479,-46.61163 -23.80516,-46.6098 -23.80607,-46.60939 -23.80692,-46.60899 -23.80681,-46.60845 -23.8046,-46.60761 -23.80375,-46.60596 -23.80386,-46.60602 -23.80514,-46.6056 -23.80511,-46.60456 -23.80358,-46.60389 -23.80323,-46.60166 -23.80323,-46.60084 -23.80374,-46.60063 -23.8056,-46.60164 -23.80608,-46.60081 -23.80665,-46.6008 -23.80708,-46.60136 -23.80743,-46.60203 -23.80729,-46.60287 -23.80637,-46.60312 -23.80733,-46.60266 -23.80775,-46.60278 -23.80811,-46.6003 -23.80854,-46.60028 -23.80944,-46.60205 -23.81,-46.60354 -23.80906,-46.60372 -23.80953,-46.60324 -23.80987,-46.60298 -23.81047,-46.60337 -23.81112,-46.60201 -23.81081,-46.60253 -23.81184,-46.60235 -23.81218,-46.60203 -23.81217,-46.60121 -23.81091,-46.60044 -23.81095,-46.60021 -23.81143,-46.59895 -23.81058,-46.59858 -23.81101,-46.59857 -23.81219,-46.59958 -23.81276,-46.59851 -23.81327,-46.59941 -23.81443,-46.6 -23.81468,-46.60075 -23.81447,-46.60125 -23.8158,-46.60353 -23.81602,-46.60209 -23.81647,-46.6023 -23.81725,-46.6017 -23.81737,-46.60101 -23.81651,-46.59941 -23.81573,-46.59795 -23.81598,-46.5976 -23.81809,-46.59803 -23.81954,-46.59947 -23.82067,-46.59958 -23.82115,-46.59688 -23.82039,-46.59557 -23.8215,-46.59547 -23.82215,-46.59558 -23.82336,-46.59741 -23.82541,-46.59687 -23.82552,-46.5949 -23.82435,-46.59364 -23.82485,-46.59337 -23.82522,-46.59392 -23.82663,-46.59283 -23.82613,-46.59187 -23.82697,-46.5918 -23.82777,-46.59132 -23.82835,-46.59197 -23.82869,-46.59114 -23.82942,-46.59154 -23.83086,-46.59273 -23.83103,-46.59316 -23.83144,-46.59228 -23.83172,-46.59244 -23.83238,-46.59308 -23.8331,-46.59546 -23.83411,-46.5956 -23.83447,-46.59364 -23.83419,-46.59071 -23.83278,-46.5898 -23.83399,-46.58973 -23.83696,-46.58917 -23.83871,-46.58805 -23.83876,-46.58733 -23.83745,-46.58707 -23.8374,-46.58677 -23.83803,-46.5877 -23.83915,-46.58977 -23.83911,-46.59125 -23.84,-46.59143 -23.83969,-46.59803 -23.8427,-46.60123 -23.84219,-46.60194 -23.84254,-46.60243 -23.8435,-46.60291 -23.84351,-46.60326 -23.84445,-46.60526 -23.84411,-46.60568 -23.84258,-46.60718 -23.84204,-46.60781 -23.83954,-46.60848 -23.83851,-46.60816 -23.83601,-46.60887 -23.8342,-46.60851 -23.83219,-46.60798 -23.83132,-46.60827 -23.82959)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'taquacetuba';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Tatetos', 'tatetos', 'sp-sao-bernardo-do-campo-tatetos', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'tatetos' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55725 -23.81648,-46.5572 -23.81725,-46.5577 -23.81753,-46.55848 -23.81907,-46.55848 -23.82003,-46.55964 -23.82059,-46.55972 -23.82172,-46.56059 -23.82226,-46.56109 -23.82208,-46.56171 -23.82294,-46.56267 -23.82268,-46.56421 -23.82326,-46.56618 -23.82342,-46.56613 -23.82413,-46.5648 -23.82449,-46.56373 -23.82431,-46.56278 -23.82464,-46.5622 -23.82417,-46.56039 -23.82413,-46.56009 -23.82464,-46.56008 -23.82654,-46.55936 -23.82824,-46.55938 -23.82954,-46.5598 -23.83023,-46.56338 -23.83276,-46.56477 -23.83524,-46.56591 -23.83631,-46.56775 -23.83622,-46.56955 -23.83535,-46.57075 -23.83529,-46.57423 -23.83704,-46.57556 -23.83679,-46.57703 -23.83787,-46.57946 -23.83856,-46.58039 -23.83919,-46.58367 -23.83792,-46.58468 -23.83829,-46.58566 -23.83748,-46.58677 -23.83803,-46.58707 -23.8374,-46.58614 -23.8364,-46.58658 -23.83611,-46.58661 -23.83531,-46.58722 -23.83423,-46.58693 -23.83301,-46.58786 -23.83228,-46.58837 -23.83117,-46.5884 -23.83069,-46.58795 -23.83044,-46.58888 -23.83005,-46.58879 -23.82905,-46.58964 -23.82794,-46.58934 -23.82674,-46.58899 -23.82633,-46.58652 -23.82639,-46.5839 -23.82801,-46.58189 -23.82982,-46.58079 -23.8298,-46.58077 -23.82952,-46.58105 -23.82881,-46.5856 -23.82565,-46.5857 -23.82364,-46.58688 -23.82443,-46.58788 -23.82459,-46.59041 -23.82335,-46.5906 -23.82268,-46.58823 -23.8211,-46.59168 -23.82184,-46.59163 -23.82138,-46.59084 -23.82069,-46.59112 -23.82035,-46.59168 -23.82049,-46.59172 -23.81953,-46.58959 -23.81884,-46.58952 -23.81831,-46.59162 -23.81837,-46.59206 -23.81812,-46.59187 -23.81748,-46.59249 -23.8173,-46.59224 -23.81701,-46.59329 -23.81645,-46.5931 -23.81499,-46.59346 -23.81431,-46.59286 -23.81343,-46.59322 -23.81204,-46.59298 -23.81114,-46.59228 -23.81044,-46.59019 -23.81076,-46.58995 -23.8115,-46.58905 -23.81228,-46.58889 -23.81196,-46.58845 -23.81299,-46.58811 -23.81268,-46.58622 -23.81313,-46.58646 -23.81202,-46.58759 -23.81092,-46.58781 -23.81014,-46.58861 -23.8102,-46.58937 -23.8097,-46.58959 -23.80827,-46.59104 -23.80845,-46.59244 -23.80795,-46.59258 -23.80745,-46.5922 -23.80695,-46.59073 -23.80587,-46.59083 -23.80509,-46.59136 -23.80479,-46.59332 -23.80603,-46.59426 -23.80585,-46.59529 -23.80479,-46.59545 -23.80424,-46.59478 -23.80346,-46.59502 -23.8027,-46.59543 -23.80324,-46.59605 -23.8023,-46.59507 -23.8012,-46.59649 -23.80118,-46.59675 -23.80058,-46.59599 -23.80035,-46.59729 -23.80023,-46.59753 -23.79891,-46.59653 -23.79797,-46.59509 -23.79805,-46.59378 -23.79743,-46.59368 -23.79703,-46.59701 -23.79021,-46.59826 -23.78914,-46.59791 -23.78867,-46.59648 -23.78818,-46.59621 -23.78874,-46.59447 -23.78947,-46.5954 -23.78927,-46.59555 -23.78957,-46.59225 -23.79623,-46.59103 -23.79751,-46.59079 -23.79744,-46.591 -23.79647,-46.59068 -23.79539,-46.58944 -23.79487,-46.58756 -23.7949,-46.58602 -23.79542,-46.58503 -23.79666,-46.58446 -23.79821,-46.58323 -23.7986,-46.58429 -23.79567,-46.58419 -23.79397,-46.58303 -23.79299,-46.58086 -23.79277,-46.58033 -23.7918,-46.57916 -23.79151,-46.57884 -23.79159,-46.57843 -23.79315,-46.57968 -23.79487,-46.57849 -23.79627,-46.57842 -23.79766,-46.57779 -23.79938,-46.57736 -23.79923,-46.57762 -23.79771,-46.57713 -23.79672,-46.57544 -23.79695,-46.57429 -23.79799,-46.57346 -23.79703,-46.5716 -23.79692,-46.57077 -23.79737,-46.57038 -23.79804,-46.57131 -23.8002,-46.56905 -23.80035,-46.56867 -23.80079,-46.56833 -23.80268,-46.56717 -23.80345,-46.56605 -23.80499,-46.56499 -23.80456,-46.56321 -23.8051,-46.56115 -23.8041,-46.55956 -23.80439,-46.55931 -23.80459,-46.55968 -23.80507,-46.56087 -23.80518,-46.56025 -23.80608,-46.56153 -23.8063,-46.56193 -23.8067,-46.56247 -23.80688,-46.56369 -23.80622,-46.56446 -23.8062,-46.56329 -23.8078,-46.56347 -23.8082,-46.5657 -23.81031,-46.56666 -23.81019,-46.5666 -23.81095,-46.56816 -23.81263,-46.56929 -23.81318,-46.56931 -23.81394,-46.56895 -23.8153,-46.5658 -23.81199,-46.56508 -23.81189,-46.56462 -23.81193,-46.56387 -23.81326,-46.56381 -23.81065,-46.56283 -23.81013,-46.56263 -23.80889,-46.56187 -23.80864,-46.56181 -23.80806,-46.56069 -23.80728,-46.55966 -23.80738,-46.55946 -23.80899,-46.5585 -23.807,-46.55866 -23.806,-46.55818 -23.8059,-46.55788 -23.80608,-46.55828 -23.80752,-46.55772 -23.80933,-46.55796 -23.81009,-46.55906 -23.81095,-46.557 -23.81013,-46.55678 -23.80883,-46.55714 -23.80702,-46.5567 -23.80668,-46.55593 -23.80728,-46.55648 -23.80915,-46.55481 -23.81045,-46.55511 -23.81111,-46.55491 -23.81201,-46.55561 -23.81247,-46.55618 -23.81215,-46.55654 -23.81334,-46.5589 -23.81277,-46.5567 -23.8144,-46.55664 -23.8149,-46.55866 -23.81466,-46.55902 -23.81584,-46.5595 -23.81626,-46.56033 -23.81634,-46.55984 -23.81684,-46.56033 -23.81781,-46.56171 -23.81853,-46.56075 -23.81869,-46.55992 -23.81837,-46.55836 -23.81648,-46.55725 -23.81648)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'tatetos';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Varginha', 'varginha', 'sp-sao-bernardo-do-campo-varginha', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'varginha' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50829 -23.7758,-46.51027 -23.77411,-46.51057 -23.77282,-46.50964 -23.77307,-46.50926 -23.77359,-46.50874 -23.77279,-46.50761 -23.77212,-46.5066 -23.77192,-46.50512 -23.7725,-46.50509 -23.77129,-46.50455 -23.77033,-46.50416 -23.76994,-46.50144 -23.76955,-46.50091 -23.76798,-46.50049 -23.76771,-46.49889 -23.76773,-46.4978 -23.76841,-46.49742 -23.76936,-46.49527 -23.77097,-46.49447 -23.77331,-46.49413 -23.77273,-46.49466 -23.77143,-46.49464 -23.77038,-46.49536 -23.77001,-46.49532 -23.76915,-46.49603 -23.76769,-46.49566 -23.76692,-46.4928 -23.76392,-46.49106 -23.76317,-46.48951 -23.76309,-46.48753 -23.76382,-46.48548 -23.76545,-46.48512 -23.76762,-46.48545 -23.76795,-46.48658 -23.76787,-46.48805 -23.76931,-46.48775 -23.76945,-46.48577 -23.76867,-46.48478 -23.76927,-46.48469 -23.77162,-46.48516 -23.77255,-46.48487 -23.77337,-46.48547 -23.77425,-46.48346 -23.77611,-46.48312 -23.77587,-46.48346 -23.77456,-46.48315 -23.77173,-46.48339 -23.77095,-46.48261 -23.76981,-46.48333 -23.76942,-46.48303 -23.7687,-46.48314 -23.76727,-46.4837 -23.76657,-46.48368 -23.76561,-46.48355 -23.76512,-46.48292 -23.76497,-46.48199 -23.76521,-46.48079 -23.76628,-46.47922 -23.766,-46.47785 -23.76668,-46.47744 -23.7681,-46.47645 -23.76886,-46.47544 -23.77171,-46.4748 -23.77162,-46.4739 -23.77298,-46.47114 -23.77397,-46.46998 -23.77541,-46.46886 -23.77598,-46.46808 -23.77735,-46.46559 -23.77816,-46.46474 -23.77879,-46.46404 -23.78125,-46.46197 -23.78253,-46.46117 -23.78398,-46.46029 -23.78476,-46.45872 -23.78419,-46.457 -23.78483,-46.45718 -23.78619,-46.45747 -23.78628,-46.45798 -23.78552,-46.45894 -23.78539,-46.45789 -23.78679,-46.45805 -23.78778,-46.45879 -23.7875,-46.45966 -23.78622,-46.45974 -23.78731,-46.45787 -23.78865,-46.45914 -23.78943,-46.45951 -23.789,-46.46043 -23.78912,-46.46199 -23.78814,-46.46213 -23.78753,-46.46132 -23.78702,-46.46203 -23.78679,-46.46168 -23.78615,-46.46272 -23.78577,-46.46319 -23.78442,-46.46375 -23.78436,-46.46506 -23.7829,-46.46276 -23.78713,-46.46334 -23.78802,-46.46374 -23.78806,-46.46483 -23.78629,-46.46597 -23.78583,-46.46733 -23.78364,-46.46752 -23.78438,-46.465 -23.787,-46.46503 -23.78741,-46.46594 -23.78791,-46.46427 -23.78827,-46.46437 -23.7889,-46.46505 -23.78942,-46.46566 -23.78937,-46.4655 -23.79001,-46.46356 -23.78874,-46.46226 -23.78951,-46.46249 -23.79019,-46.46297 -23.79047,-46.46412 -23.79026,-46.46354 -23.79139,-46.46537 -23.79077,-46.46518 -23.79345,-46.46576 -23.79356,-46.46668 -23.79186,-46.46694 -23.79251,-46.46676 -23.79341,-46.46713 -23.79325,-46.46746 -23.79359,-46.46738 -23.79419,-46.46806 -23.79447,-46.46898 -23.79322,-46.46974 -23.79327,-46.46966 -23.79294,-46.47029 -23.79362,-46.47083 -23.79315,-46.47107 -23.7937,-46.47194 -23.79364,-46.47165 -23.79309,-46.47003 -23.79213,-46.46875 -23.79265,-46.46827 -23.79213,-46.46903 -23.79199,-46.46945 -23.79145,-46.46914 -23.79048,-46.46806 -23.78995,-46.46916 -23.78945,-46.46929 -23.79013,-46.47006 -23.79103,-46.47069 -23.79111,-46.47128 -23.7878,-46.47146 -23.7884,-46.47108 -23.78993,-46.4715 -23.79079,-46.47228 -23.79064,-46.47298 -23.78918,-46.47338 -23.78925,-46.47213 -23.79146,-46.47259 -23.79218,-46.47337 -23.79228,-46.47453 -23.79093,-46.47392 -23.79276,-46.47474 -23.79276,-46.47478 -23.7938,-46.47575 -23.79335,-46.4758 -23.79254,-46.47711 -23.79225,-46.47709 -23.79152,-46.47597 -23.7906,-46.4766 -23.79043,-46.47772 -23.79082,-46.47777 -23.78927,-46.47728 -23.78861,-46.47786 -23.78808,-46.4773 -23.78671,-46.47567 -23.78609,-46.47686 -23.78597,-46.47661 -23.78343,-46.47746 -23.78296,-46.47721 -23.78399,-46.47823 -23.78571,-46.47855 -23.78728,-46.47952 -23.78706,-46.48103 -23.78498,-46.48119 -23.78602,-46.48065 -23.78725,-46.47926 -23.78817,-46.47894 -23.78994,-46.48021 -23.78891,-46.48017 -23.78997,-46.48072 -23.78992,-46.48189 -23.7887,-46.48226 -23.78885,-46.48318 -23.78842,-46.48412 -23.78712,-46.48391 -23.78892,-46.48308 -23.78911,-46.48086 -23.79056,-46.47886 -23.7911,-46.47856 -23.79256,-46.47927 -23.7923,-46.47928 -23.79187,-46.48009 -23.7912,-46.4804 -23.79225,-46.48111 -23.79232,-46.48139 -23.7918,-46.48129 -23.79247,-46.48193 -23.79248,-46.4804 -23.79296,-46.48036 -23.79336,-46.48091 -23.79352,-46.4809 -23.79441,-46.4813 -23.79464,-46.48161 -23.79398,-46.48196 -23.79417,-46.48271 -23.79345,-46.48199 -23.79485,-46.48212 -23.79553,-46.48274 -23.79526,-46.48284 -23.79578,-46.48348 -23.7957,-46.48327 -23.79488,-46.48419 -23.79386,-46.48403 -23.79519,-46.48446 -23.79521,-46.48485 -23.79455,-46.48455 -23.79553,-46.48497 -23.7961,-46.48567 -23.7958,-46.48614 -23.79498,-46.48548 -23.79402,-46.4856 -23.79316,-46.48464 -23.79263,-46.48529 -23.79269,-46.48544 -23.79019,-46.48554 -23.79052,-46.4859 -23.79014,-46.48586 -23.79131,-46.48611 -23.79142,-46.48585 -23.7922,-46.48643 -23.79241,-46.4862 -23.79322,-46.48645 -23.79404,-46.48688 -23.79433,-46.48762 -23.79375,-46.48711 -23.79455,-46.48784 -23.79521,-46.48752 -23.79585,-46.48664 -23.79576,-46.48628 -23.79629,-46.48641 -23.7967,-46.48815 -23.79714,-46.48865 -23.79783,-46.48858 -23.79712,-46.4876 -23.7959,-46.48789 -23.79528,-46.48896 -23.79615,-46.48942 -23.796,-46.48912 -23.79329,-46.48956 -23.7923,-46.4883 -23.79013,-46.48818 -23.78828,-46.48873 -23.78844,-46.48881 -23.78937,-46.49043 -23.79112,-46.49187 -23.78929,-46.49228 -23.78925,-46.49269 -23.78978,-46.49395 -23.7891,-46.49412 -23.78867,-46.49332 -23.79052,-46.49153 -23.79188,-46.49135 -23.793,-46.49191 -23.79352,-46.49184 -23.79413,-46.49078 -23.79468,-46.49011 -23.79572,-46.49052 -23.79598,-46.49189 -23.79537,-46.49126 -23.79615,-46.49002 -23.79678,-46.48975 -23.79815,-46.49129 -23.79777,-46.49142 -23.79824,-46.49219 -23.7986,-46.49229 -23.79766,-46.49359 -23.79633,-46.49313 -23.79874,-46.49391 -23.79958,-46.49481 -23.79981,-46.49486 -23.79893,-46.4956 -23.79969,-46.49559 -23.79684,-46.49515 -23.79598,-46.49569 -23.79589,-46.49601 -23.79473,-46.49671 -23.7946,-46.49633 -23.79917,-46.49692 -23.80098,-46.49633 -23.80164,-46.49633 -23.80106,-46.49589 -23.80111,-46.49631 -23.80166,-46.49602 -23.80199,-46.49702 -23.80246,-46.49738 -23.80208,-46.49703 -23.80173,-46.49742 -23.80063,-46.498 -23.80191,-46.499 -23.8017,-46.4992 -23.80007,-46.49886 -23.79953,-46.49935 -23.79903,-46.49892 -23.79768,-46.49977 -23.79818,-46.49985 -23.79632,-46.50053 -23.79516,-46.50107 -23.79527,-46.50172 -23.79699,-46.50099 -23.79814,-46.50174 -23.79851,-46.50101 -23.79891,-46.50076 -23.79953,-46.50169 -23.79954,-46.50134 -23.80046,-46.50067 -23.80062,-46.50011 -23.80132,-46.50015 -23.8023,-46.50069 -23.80279,-46.5024 -23.80242,-46.50279 -23.80033,-46.50316 -23.80201,-46.50414 -23.80149,-46.50381 -23.80087,-46.5041 -23.80074,-46.50402 -23.8002,-46.50475 -23.79974,-46.50513 -23.79837,-46.50495 -23.79789,-46.50552 -23.79749,-46.50601 -23.79547,-46.50652 -23.79634,-46.50612 -23.7969,-46.50602 -23.79906,-46.50661 -23.79915,-46.50566 -23.7998,-46.50599 -23.80037,-46.50563 -23.80091,-46.50611 -23.80106,-46.50576 -23.80117,-46.50574 -23.80167,-46.50654 -23.80176,-46.50712 -23.80063,-46.50722 -23.80255,-46.50832 -23.80261,-46.50856 -23.80217,-46.50935 -23.80252,-46.50975 -23.80307,-46.50992 -23.80452,-46.51093 -23.79769,-46.51175 -23.79603,-46.52355 -23.78569,-46.51866 -23.7809,-46.51839 -23.78192,-46.51987 -23.78351,-46.51857 -23.78331,-46.51742 -23.78366,-46.51674 -23.78445,-46.51638 -23.78605,-46.5158 -23.78636,-46.51573 -23.7836,-46.51652 -23.78288,-46.51708 -23.78146,-46.51638 -23.78052,-46.5146 -23.78065,-46.51407 -23.78027,-46.51241 -23.78016,-46.51135 -23.78083,-46.51009 -23.78233,-46.5111 -23.77985,-46.5096 -23.77923,-46.51469 -23.77875,-46.51441 -23.77856,-46.50851 -23.77918,-46.50671 -23.77997,-46.50623 -23.78099,-46.50486 -23.78101,-46.50352 -23.78248,-46.50277 -23.78219,-46.50259 -23.78185,-46.5058 -23.77812,-46.50829 -23.7758)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'varginha';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Zanzala', 'zanzala', 'sp-sao-bernardo-do-campo-zanzala', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-bernardo-do-campo' AND slug = 'zanzala' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50815 -23.81204,-46.50898 -23.807,-46.50813 -23.80752,-46.5078 -23.80934,-46.50732 -23.80802,-46.50675 -23.80779,-46.50647 -23.80825,-46.50677 -23.80969,-46.50612 -23.81012,-46.50518 -23.8086,-46.50505 -23.80752,-46.50468 -23.80747,-46.50374 -23.80857,-46.50337 -23.80808,-46.50374 -23.80744,-46.5037 -23.8064,-46.503 -23.80672,-46.50287 -23.80582,-46.5018 -23.80577,-46.50151 -23.80595,-46.50159 -23.80647,-46.50243 -23.80702,-46.50206 -23.80794,-46.50246 -23.80886,-46.50298 -23.80941,-46.50434 -23.80912,-46.50441 -23.81035,-46.50394 -23.8119,-46.50302 -23.81179,-46.50235 -23.81043,-46.50093 -23.81249,-46.5006 -23.81077,-46.50107 -23.81007,-46.50077 -23.80936,-46.50002 -23.81041,-46.49926 -23.81059,-46.49973 -23.81148,-46.49843 -23.81187,-46.49866 -23.81305,-46.49774 -23.81242,-46.49727 -23.81315,-46.49654 -23.81326,-46.49672 -23.81254,-46.49589 -23.81231,-46.49682 -23.81176,-46.49672 -23.81038,-46.49649 -23.81014,-46.49531 -23.81063,-46.49387 -23.81024,-46.49397 -23.81109,-46.49353 -23.8115,-46.49444 -23.81228,-46.49447 -23.81268,-46.49411 -23.81288,-46.49274 -23.81177,-46.4921 -23.81195,-46.49219 -23.81262,-46.49128 -23.81202,-46.49078 -23.81266,-46.49063 -23.81402,-46.48871 -23.81367,-46.48652 -23.81448,-46.4851 -23.81545,-46.48472 -23.8148,-46.48586 -23.81254,-46.48629 -23.81213,-46.48803 -23.81195,-46.48812 -23.81113,-46.48913 -23.81087,-46.48927 -23.81056,-46.48859 -23.80999,-46.48922 -23.80944,-46.49151 -23.80807,-46.49202 -23.808,-46.49198 -23.80859,-46.49223 -23.80867,-46.49346 -23.80859,-46.49343 -23.80808,-46.49243 -23.80739,-46.49248 -23.80677,-46.49282 -23.80661,-46.49293 -23.80695,-46.49405 -23.80622,-46.49379 -23.80723,-46.49424 -23.80755,-46.49497 -23.80703,-46.49563 -23.80721,-46.4956 -23.80823,-46.49589 -23.80846,-46.49667 -23.80765,-46.49669 -23.80736,-46.49618 -23.80718,-46.49719 -23.80668,-46.49774 -23.80748,-46.49758 -23.80658,-46.49793 -23.80559,-46.49704 -23.80496,-46.49685 -23.80575,-46.4961 -23.80627,-46.49564 -23.80714,-46.49499 -23.80699,-46.49495 -23.80642,-46.49546 -23.80611,-46.49549 -23.80551,-46.4932 -23.80592,-46.49289 -23.80517,-46.49417 -23.8041,-46.49406 -23.80348,-46.49225 -23.80499,-46.49191 -23.80382,-46.4912 -23.80503,-46.49055 -23.80505,-46.49076 -23.80321,-46.49015 -23.80227,-46.48937 -23.80351,-46.48946 -23.80449,-46.48863 -23.80475,-46.48725 -23.80709,-46.48686 -23.80698,-46.4868 -23.80466,-46.48573 -23.80382,-46.48589 -23.8033,-46.4868 -23.8034,-46.4878 -23.80274,-46.48786 -23.80214,-46.48746 -23.80159,-46.48788 -23.80136,-46.48783 -23.80096,-46.48689 -23.80092,-46.48644 -23.80241,-46.48535 -23.80289,-46.4851 -23.80213,-46.48522 -23.80118,-46.48574 -23.80071,-46.48553 -23.80023,-46.4847 -23.80083,-46.48501 -23.8015,-46.48405 -23.80272,-46.48432 -23.80324,-46.4837 -23.80362,-46.48374 -23.80445,-46.48229 -23.80534,-46.48183 -23.80368,-46.48113 -23.80372,-46.48035 -23.80292,-46.48145 -23.80263,-46.48161 -23.80182,-46.48234 -23.80161,-46.48187 -23.79993,-46.48079 -23.80102,-46.48007 -23.80249,-46.47962 -23.80236,-46.47886 -23.8012,-46.47949 -23.80084,-46.4794 -23.8,-46.48049 -23.79935,-46.48052 -23.7988,-46.47995 -23.79847,-46.4789 -23.79908,-46.47868 -23.79888,-46.47748 -23.80083,-46.47665 -23.8001,-46.47631 -23.80069,-46.47629 -23.80101,-46.47716 -23.80145,-46.47672 -23.8018,-46.47753 -23.80249,-46.47684 -23.80287,-46.4769 -23.80337,-46.47744 -23.80342,-46.47729 -23.80398,-46.47818 -23.80419,-46.47894 -23.80381,-46.47897 -23.80414,-46.47841 -23.80493,-46.47759 -23.80507,-46.47772 -23.8055,-46.47841 -23.80574,-46.47817 -23.80679,-46.47852 -23.80714,-46.4785 -23.80789,-46.47829 -23.80876,-46.4777 -23.80903,-46.47778 -23.80979,-46.47696 -23.81068,-46.47636 -23.81073,-46.47628 -23.8089,-46.47583 -23.80887,-46.47664 -23.80745,-46.47644 -23.80682,-46.47583 -23.80676,-46.47615 -23.80576,-46.47581 -23.80537,-46.47486 -23.80559,-46.47508 -23.80445,-46.47451 -23.80468,-46.47296 -23.80372,-46.47334 -23.80353,-46.47339 -23.80303,-46.47407 -23.80332,-46.47441 -23.80308,-46.47356 -23.80222,-46.47315 -23.8022,-46.47287 -23.80345,-46.47207 -23.80345,-46.4713 -23.80391,-46.47144 -23.80437,-46.47079 -23.80653,-46.47036 -23.80687,-46.46956 -23.80685,-46.46893 -23.80621,-46.46878 -23.80587,-46.46943 -23.80578,-46.46965 -23.80538,-46.46849 -23.8047,-46.46997 -23.80379,-46.47001 -23.8031,-46.46944 -23.80241,-46.46897 -23.80242,-46.46841 -23.803,-46.46736 -23.80298,-46.4672 -23.80341,-46.46639 -23.8038,-46.46678 -23.80492,-46.46534 -23.80486,-46.4652 -23.80524,-46.46591 -23.80578,-46.46587 -23.80619,-46.46366 -23.80673,-46.4634 -23.80708,-46.46372 -23.80773,-46.4637 -23.80903,-46.46301 -23.80946,-46.4638 -23.80973,-46.46453 -23.81192,-46.46392 -23.8125,-46.46343 -23.81245,-46.46205 -23.8112,-46.46043 -23.81101,-46.46029 -23.8104,-46.45953 -23.81028,-46.45927 -23.80981,-46.45986 -23.8093,-46.45966 -23.80873,-46.45743 -23.80847,-46.455 -23.80726,-46.45469 -23.80657,-46.45735 -23.80558,-46.45756 -23.80465,-46.45711 -23.80395,-46.45776 -23.80375,-46.45887 -23.80437,-46.459 -23.8048,-46.46031 -23.80441,-46.46059 -23.80495,-46.46144 -23.80399,-46.46077 -23.80388,-46.46107 -23.80311,-46.46194 -23.80324,-46.4628 -23.80256,-46.46288 -23.80319,-46.46339 -23.80293,-46.46339 -23.80263,-46.46168 -23.80206,-46.46192 -23.80175,-46.46348 -23.80161,-46.46351 -23.80115,-46.46226 -23.80034,-46.46257 -23.8,-46.46377 -23.79992,-46.46356 -23.79898,-46.46419 -23.799,-46.46359 -23.79811,-46.46189 -23.79767,-46.46158 -23.798,-46.46192 -23.79905,-46.46106 -23.80004,-46.46012 -23.80018,-46.45914 -23.79929,-46.4576 -23.80059,-46.45729 -23.79816,-46.45805 -23.7974,-46.45857 -23.79591,-46.45726 -23.79466,-46.45538 -23.7946,-46.45234 -23.79518,-46.45284 -23.79618,-46.45268 -23.79694,-46.45198 -23.79717,-46.45127 -23.79803,-46.45159 -23.79931,-46.45061 -23.79997,-46.45048 -23.80141,-46.44776 -23.80413,-46.4458 -23.8034,-46.44625 -23.80261,-46.44703 -23.80216,-46.44805 -23.79987,-46.44719 -23.79834,-46.44088 -23.80034,-46.43709 -23.80015,-46.43403 -23.80121,-46.43081 -23.80122,-46.43022 -23.80165,-46.4304 -23.80332,-46.44857 -23.80909,-46.46911 -23.82386,-46.48595 -23.83648,-46.48639 -23.83626,-46.4864 -23.83557,-46.48566 -23.83516,-46.48556 -23.83472,-46.48473 -23.83452,-46.48462 -23.83397,-46.48543 -23.8333,-46.48599 -23.83216,-46.48559 -23.831,-46.4858 -23.82985,-46.4866 -23.82928,-46.48705 -23.82934,-46.4858 -23.82861,-46.48654 -23.82827,-46.48718 -23.8287,-46.48763 -23.8286,-46.48795 -23.82829,-46.48758 -23.82741,-46.487 -23.82738,-46.48564 -23.82646,-46.48285 -23.82809,-46.4835 -23.82701,-46.48333 -23.82668,-46.48122 -23.82566,-46.47906 -23.82584,-46.47573 -23.82697,-46.47596 -23.82625,-46.47892 -23.82439,-46.48137 -23.82487,-46.48212 -23.82433,-46.48224 -23.82531,-46.48471 -23.82541,-46.48529 -23.82488,-46.48547 -23.82238,-46.48591 -23.8229,-46.48629 -23.82476,-46.48772 -23.82414,-46.48787 -23.82341,-46.48775 -23.82504,-46.48729 -23.82512,-46.48709 -23.82556,-46.48941 -23.82612,-46.48968 -23.82726,-46.48929 -23.82785,-46.48955 -23.82817,-46.4907 -23.82746,-46.49076 -23.82684,-46.49116 -23.82654,-46.49172 -23.8271,-46.49222 -23.8267,-46.49274 -23.8268,-46.4932 -23.82576,-46.49364 -23.82578,-46.49383 -23.82714,-46.49495 -23.82724,-46.49511 -23.82821,-46.49559 -23.82839,-46.49585 -23.82789,-46.49665 -23.8282,-46.49723 -23.82908,-46.49725 -23.82978,-46.49678 -23.82942,-46.49611 -23.82974,-46.49375 -23.82772,-46.49322 -23.82827,-46.49359 -23.82944,-46.49231 -23.82871,-46.49197 -23.8292,-46.49038 -23.82936,-46.48868 -23.83133,-46.48893 -23.83213,-46.49221 -23.83286,-46.49357 -23.83373,-46.49441 -23.83357,-46.49452 -23.83438,-46.49534 -23.83458,-46.49505 -23.83502,-46.49536 -23.83532,-46.49517 -23.83603,-46.4965 -23.83614,-46.49638 -23.8366,-46.49685 -23.83698,-46.49695 -23.83759,-46.49637 -23.83781,-46.49618 -23.83729,-46.49488 -23.83679,-46.49464 -23.83627,-46.49406 -23.83639,-46.49355 -23.8358,-46.49327 -23.83592,-46.49326 -23.83532,-46.49279 -23.83552,-46.49176 -23.83503,-46.49139 -23.83612,-46.49107 -23.83603,-46.49126 -23.83649,-46.4909 -23.8375,-46.48994 -23.83817,-46.48926 -23.8381,-46.49094 -23.83951,-46.4896 -23.83948,-46.49438 -23.84228,-46.49679 -23.84508,-46.50437 -23.85122,-46.50551 -23.83923,-46.50004 -23.8335,-46.51156 -23.82336,-46.50815 -23.81204)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'zanzala';

-- Município: São Caetano do Sul (SP) — 15 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'sao-caetano-do-sul', 'São Caetano do Sul', '/maps/sp-sao-caetano-do-sul.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Barcelona', 'barcelona', 'sp-sao-caetano-do-sul-barcelona', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-caetano-do-sul' AND slug = 'barcelona' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57198 -23.64802,-46.57204 -23.64859,-46.57165 -23.64871,-46.57185 -23.64967,-46.57254 -23.65034,-46.57354 -23.65053,-46.57457 -23.64999,-46.57678 -23.64731,-46.5765 -23.64687,-46.57209 -23.64625,-46.57198 -23.64802)),((-46.5528 -23.62509,-46.55561 -23.62697,-46.55798 -23.62104,-46.55121 -23.61666,-46.54985 -23.61748,-46.5484 -23.61897,-46.54517 -23.62469,-46.54797 -23.62693,-46.54934 -23.62971,-46.5528 -23.62509)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'barcelona';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Boa Vista', 'boa-vista', 'sp-sao-caetano-do-sul-boa-vista', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-caetano-do-sul' AND slug = 'boa-vista' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56025 -23.64392,-46.56156 -23.64302,-46.56255 -23.64114,-46.56395 -23.63953,-46.56481 -23.63939,-46.56461 -23.63661,-46.55692 -23.63646,-46.55687 -23.63913,-46.55489 -23.64294,-46.55496 -23.64557,-46.55531 -23.64824,-46.55606 -23.64884,-46.5569 -23.64803,-46.55785 -23.64581,-46.56025 -23.64392)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'boa-vista';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Centro', 'centro', 'sp-sao-caetano-do-sul-centro', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-caetano-do-sul' AND slug = 'centro' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57413 -23.61619,-46.57672 -23.61614,-46.57659 -23.6152,-46.57763 -23.61519,-46.57755 -23.61317,-46.57824 -23.61315,-46.58063 -23.61201,-46.5793 -23.60471,-46.57639 -23.60764,-46.56945 -23.61026,-46.5695 -23.61323,-46.57067 -23.61291,-46.5713 -23.61501,-46.57244 -23.61501,-46.57247 -23.61629,-46.5732 -23.61592,-46.57327 -23.6162,-46.57413 -23.61619)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'centro';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Cerâmica', 'ceramica', 'sp-sao-caetano-do-sul-ceramica', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-caetano-do-sul' AND slug = 'ceramica' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57602 -23.63018,-46.57895 -23.62851,-46.57826 -23.62967,-46.57844 -23.62993,-46.5801 -23.62896,-46.58139 -23.62879,-46.58164 -23.62805,-46.58277 -23.62694,-46.58305 -23.62566,-46.58239 -23.622,-46.58154 -23.622,-46.56941 -23.62202,-46.56929 -23.63252,-46.57342 -23.63101,-46.57379 -23.63052,-46.57432 -23.63123,-46.57602 -23.63018)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'ceramica';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Fundação', 'fundacao', 'sp-sao-caetano-do-sul-fundacao', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-caetano-do-sul' AND slug = 'fundacao' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.571 -23.60971,-46.57639 -23.60764,-46.5793 -23.60467,-46.57945 -23.60216,-46.57882 -23.60085,-46.579 -23.59952,-46.57711 -23.6005,-46.57515 -23.60088,-46.57254 -23.60247,-46.558 -23.61182,-46.55649 -23.61201,-46.55603 -23.61388,-46.55817 -23.61411,-46.571 -23.60971)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'fundacao';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Jardim São Caetano', 'jardim-sao-caetano', 'sp-sao-caetano-do-sul-jardim-sao-caetano', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-caetano-do-sul' AND slug = 'jardim-sao-caetano' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.58145 -23.64262,-46.58334 -23.64113,-46.58494 -23.63494,-46.58448 -23.63391,-46.58219 -23.63219,-46.57976 -23.63399,-46.57362 -23.63945,-46.57443 -23.64128,-46.57991 -23.6439,-46.58145 -23.64262)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'jardim-sao-caetano';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Mauá', 'maua', 'sp-sao-caetano-do-sul-maua', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-caetano-do-sul' AND slug = 'maua' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57565 -23.64686,-46.5765 -23.64687,-46.57678 -23.64731,-46.58003 -23.64391,-46.57443 -23.64128,-46.57362 -23.63945,-46.56939 -23.63941,-46.56873 -23.63941,-46.56884 -23.64745,-46.56765 -23.64999,-46.57086 -23.64924,-46.57185 -23.64967,-46.57165 -23.64871,-46.57204 -23.64859,-46.57209 -23.64625,-46.57565 -23.64686)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'maua';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Nova Gerti', 'nova-gerti', 'sp-sao-caetano-do-sul-nova-gerti', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-caetano-do-sul' AND slug = 'nova-gerti' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56156 -23.64302,-46.5606 -23.64372,-46.56181 -23.64562,-46.56473 -23.64674,-46.56721 -23.65016,-46.56771 -23.65003,-46.56884 -23.64745,-46.56873 -23.63941,-46.57362 -23.63945,-46.57401 -23.63883,-46.57332 -23.63881,-46.57156 -23.63676,-46.56859 -23.63669,-46.56796 -23.63626,-46.56722 -23.637,-46.56662 -23.63622,-46.56579 -23.63663,-46.56461 -23.63661,-46.56481 -23.63939,-46.56395 -23.63953,-46.56255 -23.64114,-46.56156 -23.64302)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'nova-gerti';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Olímpico', 'olimpico', 'sp-sao-caetano-do-sul-olimpico', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-caetano-do-sul' AND slug = 'olimpico' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56108 -23.62195,-46.5576 -23.62192,-46.55561 -23.62697,-46.55656 -23.62785,-46.5567 -23.62938,-46.55492 -23.63233,-46.55495 -23.63285,-46.55692 -23.63646,-46.56308 -23.63662,-46.56461 -23.63661,-46.56424 -23.63471,-46.56476 -23.63315,-46.56382 -23.63315,-46.56375 -23.63083,-46.56305 -23.62936,-46.56403 -23.62898,-46.56408 -23.62197,-46.56108 -23.62195)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'olimpico';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Oswaldo Cruz', 'oswaldo-cruz', 'sp-sao-caetano-do-sul-oswaldo-cruz', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-caetano-do-sul' AND slug = 'oswaldo-cruz' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56405 -23.62499,-46.56403 -23.62898,-46.56305 -23.62936,-46.56375 -23.63083,-46.56382 -23.63315,-46.56476 -23.63315,-46.56424 -23.63471,-46.56461 -23.63661,-46.56604 -23.63656,-46.56662 -23.63622,-46.56734 -23.637,-46.56796 -23.63626,-46.56859 -23.63669,-46.57156 -23.63676,-46.57074 -23.63424,-46.5711 -23.63422,-46.56998 -23.63227,-46.56929 -23.63252,-46.56941 -23.62202,-46.56408 -23.62197,-46.56405 -23.62499)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'oswaldo-cruz';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Prosperidade', 'prosperidade', 'sp-sao-caetano-do-sul-prosperidade', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-caetano-do-sul' AND slug = 'prosperidade' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55048 -23.60593,-46.54928 -23.60556,-46.54808 -23.60605,-46.54465 -23.61084,-46.54615 -23.61124,-46.54541 -23.61585,-46.54826 -23.61641,-46.55031 -23.61603,-46.55116 -23.61667,-46.55817 -23.61411,-46.55603 -23.61388,-46.55649 -23.61201,-46.55398 -23.61045,-46.55326 -23.60897,-46.55048 -23.60593)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'prosperidade';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Santa Maria', 'santa-maria', 'sp-sao-caetano-do-sul-santa-maria', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-caetano-do-sul' AND slug = 'santa-maria' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5517 -23.64023,-46.55194 -23.64169,-46.55168 -23.64253,-46.55477 -23.64417,-46.55506 -23.64249,-46.55699 -23.63867,-46.5571 -23.63756,-46.55672 -23.63584,-46.55501 -23.63326,-46.55492 -23.63233,-46.5567 -23.62938,-46.5567 -23.62817,-46.55621 -23.62738,-46.5528 -23.62509,-46.54934 -23.62971,-46.55066 -23.63778,-46.55157 -23.63892,-46.5517 -23.64023)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'santa-maria';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Santa Paula', 'santa-paula', 'sp-sao-caetano-do-sul-santa-paula', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-caetano-do-sul' AND slug = 'santa-paula' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55597 -23.61486,-46.55121 -23.61666,-46.55798 -23.62104,-46.5576 -23.62192,-46.56215 -23.62196,-46.56941 -23.62202,-46.56945 -23.61026,-46.55597 -23.61486)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'santa-paula';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Santo Antônio', 'santo-antonio', 'sp-sao-caetano-do-sul-santo-antonio', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-caetano-do-sul' AND slug = 'santo-antonio' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57327 -23.6162,-46.5732 -23.61592,-46.57247 -23.61629,-46.57244 -23.61501,-46.5713 -23.61501,-46.57067 -23.61291,-46.5695 -23.61323,-46.56941 -23.62202,-46.57778 -23.62203,-46.58239 -23.622,-46.58063 -23.61201,-46.57824 -23.61315,-46.57755 -23.61317,-46.57763 -23.61519,-46.57659 -23.6152,-46.57672 -23.61614,-46.57327 -23.6162)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'santo-antonio';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'São José', 'sao-jose', 'sp-sao-caetano-do-sul-sao-jose', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-caetano-do-sul' AND slug = 'sao-jose' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57171 -23.63699,-46.57332 -23.63881,-46.57401 -23.63883,-46.58219 -23.63219,-46.58117 -23.62878,-46.5801 -23.62896,-46.57844 -23.62993,-46.57826 -23.62967,-46.57895 -23.62851,-46.57432 -23.63123,-46.57379 -23.63052,-46.57342 -23.63101,-46.56998 -23.63227,-46.5711 -23.63422,-46.57074 -23.63424,-46.57171 -23.63699)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'sao-jose';

-- Município: São José dos Campos (SP) — 35 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'sao-jose-dos-campos', 'São José dos Campos', '/maps/sp-sao-jose-dos-campos.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 01', 'setor-socioeconomico-01', 'sp-sao-jose-dos-campos-setor-socioeconomico-01', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-01' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.89823 -23.1498,-45.89533 -23.15064,-45.89451 -23.15195,-45.89321 -23.15174,-45.89086 -23.15487,-45.89723 -23.15377,-45.89858 -23.15403,-45.89966 -23.15469,-45.90194 -23.15751,-45.90276 -23.16076,-45.90267 -23.16172,-45.9036 -23.16283,-45.90503 -23.1637,-45.90756 -23.16675,-45.90962 -23.17114,-45.91263 -23.17346,-45.91418 -23.17394,-45.91468 -23.17377,-45.91476 -23.17156,-45.91381 -23.16938,-45.9154 -23.16799,-45.91673 -23.16813,-45.91769 -23.16773,-45.91852 -23.16813,-45.92134 -23.16815,-45.92162 -23.16769,-45.92082 -23.16673,-45.92137 -23.16577,-45.92201 -23.16597,-45.92211 -23.16679,-45.92258 -23.16695,-45.9234 -23.16653,-45.92345 -23.16506,-45.92477 -23.16538,-45.92539 -23.16474,-45.92706 -23.1644,-45.92828 -23.16471,-45.92978 -23.16413,-45.93252 -23.16407,-45.93152 -23.16222,-45.92939 -23.16224,-45.92585 -23.16026,-45.92372 -23.16097,-45.91954 -23.16068,-45.91818 -23.16005,-45.91678 -23.15841,-45.91601 -23.15798,-45.91738 -23.15656,-45.91815 -23.15478,-45.91901 -23.15468,-45.91926 -23.15422,-45.91834 -23.15324,-45.91801 -23.15336,-45.91812 -23.15182,-45.91993 -23.15379,-45.92081 -23.153,-45.92206 -23.15267,-45.92341 -23.15119,-45.92445 -23.15123,-45.92516 -23.15097,-45.92535 -23.15052,-45.9245 -23.1498,-45.9255 -23.14849,-45.92513 -23.14777,-45.92369 -23.14736,-45.92236 -23.14814,-45.92144 -23.14714,-45.92378 -23.14636,-45.92332 -23.14515,-45.92346 -23.14364,-45.92393 -23.14363,-45.92383 -23.14295,-45.92504 -23.14247,-45.92607 -23.14088,-45.92544 -23.14052,-45.92525 -23.14085,-45.92465 -23.14079,-45.9238 -23.14162,-45.92223 -23.14137,-45.92144 -23.14194,-45.92124 -23.13481,-45.92085 -23.1342,-45.91894 -23.13464,-45.91581 -23.13451,-45.90502 -23.12878,-45.90543 -23.12989,-45.90528 -23.13178,-45.90451 -23.13263,-45.90406 -23.1339,-45.90264 -23.13532,-45.90202 -23.13713,-45.90218 -23.13934,-45.90181 -23.14041,-45.90262 -23.14262,-45.90245 -23.14335,-45.90021 -23.14744,-45.89844 -23.14908,-45.89823 -23.1498)),((-45.91811 -23.11216,-45.91747 -23.11333,-45.91585 -23.11417,-45.91728 -23.11558,-45.91919 -23.11588,-45.92008 -23.11438,-45.92319 -23.11518,-45.92323 -23.11356,-45.92364 -23.11265,-45.91929 -23.11067,-45.91874 -23.11116,-45.91889 -23.11215,-45.91811 -23.11216)),((-45.9125 -23.11491,-45.91288 -23.11383,-45.91248 -23.11317,-45.91358 -23.11224,-45.91307 -23.11181,-45.91289 -23.11091,-45.91319 -23.10994,-45.91167 -23.10908,-45.91127 -23.11212,-45.9125 -23.11491)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-01';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 01A', 'setor-socioeconomico-01a', 'sp-sao-jose-dos-campos-setor-socioeconomico-01a', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-01a' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.94964 -23.16188,-45.9446 -23.16147,-45.94108 -23.16172,-45.93605 -23.16031,-45.93461 -23.16119,-45.93274 -23.1614,-45.93152 -23.16222,-45.9324 -23.16353,-45.93323 -23.16649,-45.93306 -23.16791,-45.93367 -23.16843,-45.93412 -23.17052,-45.93901 -23.16958,-45.94101 -23.16952,-45.94343 -23.16999,-45.94562 -23.17094,-45.964 -23.18748,-45.98121 -23.20167,-45.98183 -23.19951,-45.98448 -23.19659,-45.98741 -23.19474,-45.99202 -23.19281,-45.9914 -23.19079,-45.99195 -23.18986,-45.99274 -23.18958,-45.99438 -23.18973,-45.99361 -23.19107,-45.99439 -23.19206,-45.99502 -23.19197,-45.99577 -23.18891,-45.99725 -23.188,-45.99762 -23.18644,-45.99819 -23.18672,-45.99823 -23.18364,-45.99664 -23.18343,-45.99503 -23.18395,-45.99399 -23.18345,-45.99179 -23.18389,-45.99095 -23.18278,-45.99045 -23.18269,-45.98988 -23.18327,-45.98924 -23.18292,-45.9871 -23.18055,-45.98551 -23.17997,-45.98422 -23.1804,-45.98305 -23.182,-45.98199 -23.18194,-45.98157 -23.18144,-45.98198 -23.17997,-45.97934 -23.17976,-45.97813 -23.17826,-45.97799 -23.17762,-45.97706 -23.17753,-45.97466 -23.17584,-45.97308 -23.17332,-45.97248 -23.17301,-45.97031 -23.17,-45.96733 -23.16739,-45.96572 -23.16699,-45.96293 -23.16432,-45.96193 -23.16276,-45.95947 -23.16242,-45.95867 -23.16177,-45.95766 -23.16202,-45.95376 -23.1615,-45.95259 -23.16222,-45.95131 -23.16249,-45.94964 -23.16188)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-01a';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 02', 'setor-socioeconomico-02', 'sp-sao-jose-dos-campos-setor-socioeconomico-02', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-02' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.8938 -23.16864,-45.89427 -23.1665,-45.89535 -23.16557,-45.89604 -23.16774,-45.89579 -23.16915,-45.90363 -23.17092,-45.90448 -23.17014,-45.90514 -23.17011,-45.90756 -23.16675,-45.90503 -23.1637,-45.9036 -23.16283,-45.90267 -23.16172,-45.90276 -23.16076,-45.90194 -23.15751,-45.89929 -23.15441,-45.89723 -23.15377,-45.89022 -23.15516,-45.88922 -23.15618,-45.88518 -23.15851,-45.8819 -23.1625,-45.88004 -23.16322,-45.88032 -23.16431,-45.87767 -23.17184,-45.87849 -23.17286,-45.88082 -23.17116,-45.88128 -23.17149,-45.88118 -23.1735,-45.89331 -23.174,-45.89421 -23.17368,-45.89457 -23.17287,-45.8938 -23.16864)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-02';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 02A', 'setor-socioeconomico-02a', 'sp-sao-jose-dos-campos-setor-socioeconomico-02a', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-02a' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.8958 -23.16702,-45.89535 -23.16557,-45.8945 -23.16615,-45.89389 -23.1676,-45.8938 -23.16902,-45.89457 -23.17258,-45.89448 -23.17331,-45.89395 -23.1738,-45.89171 -23.17415,-45.90748 -23.1752,-45.91348 -23.1745,-45.90934 -23.17079,-45.90756 -23.16675,-45.90514 -23.17011,-45.90448 -23.17014,-45.90363 -23.17092,-45.89579 -23.16915,-45.89604 -23.16774,-45.8958 -23.16702)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-02a';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 03', 'setor-socioeconomico-03', 'sp-sao-jose-dos-campos-setor-socioeconomico-03', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-03' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.87563 -23.1746,-45.8687 -23.17575,-45.86757 -23.17712,-45.86682 -23.17939,-45.86961 -23.17957,-45.87481 -23.17648,-45.87688 -23.18044,-45.87818 -23.18645,-45.88135 -23.18884,-45.88352 -23.19215,-45.88517 -23.19831,-45.88586 -23.1994,-45.88617 -23.19711,-45.88564 -23.19448,-45.8883 -23.19398,-45.8888 -23.19243,-45.88946 -23.19177,-45.88994 -23.1921,-45.89237 -23.19208,-45.89354 -23.19267,-45.89333 -23.19253,-45.89419 -23.19251,-45.8946 -23.19153,-45.8928 -23.19073,-45.8894 -23.18739,-45.88876 -23.1854,-45.8887 -23.18205,-45.88933 -23.18026,-45.89133 -23.1781,-45.89088 -23.17807,-45.89113 -23.17675,-45.89214 -23.17677,-45.89242 -23.1763,-45.89277 -23.17657,-45.89298 -23.17578,-45.89455 -23.17513,-45.89508 -23.17438,-45.88118 -23.1735,-45.88128 -23.17149,-45.88082 -23.17116,-45.87849 -23.17286,-45.87767 -23.17184,-45.87714 -23.17287,-45.87557 -23.1738,-45.87563 -23.1746)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-03';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 03A', 'setor-socioeconomico-03a', 'sp-sao-jose-dos-campos-setor-socioeconomico-03a', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-03a' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.88865 -23.18443,-45.88899 -23.18653,-45.88954 -23.1876,-45.89322 -23.19103,-45.89559 -23.19165,-45.90339 -23.19182,-45.90862 -23.19539,-45.91047 -23.19301,-45.90917 -23.1882,-45.90914 -23.18491,-45.91061 -23.1849,-45.91126 -23.18337,-45.91456 -23.18186,-45.91557 -23.181,-45.91589 -23.1799,-45.91417 -23.17673,-45.91348 -23.1745,-45.90748 -23.1752,-45.89508 -23.17438,-45.89455 -23.17513,-45.89298 -23.17578,-45.89277 -23.17657,-45.89242 -23.1763,-45.89214 -23.17677,-45.89113 -23.17675,-45.89088 -23.17807,-45.89133 -23.1781,-45.88902 -23.18084,-45.88865 -23.18443)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-03a';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 04', 'setor-socioeconomico-04', 'sp-sao-jose-dos-campos-setor-socioeconomico-04', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-04' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.86523 -23.18632,-45.86397 -23.18774,-45.86294 -23.18991,-45.86413 -23.19098,-45.86404 -23.19148,-45.87278 -23.19575,-45.87731 -23.19848,-45.88369 -23.20433,-45.8849 -23.20309,-45.88586 -23.1994,-45.88517 -23.19831,-45.88352 -23.19215,-45.88135 -23.18884,-45.87986 -23.1877,-45.87818 -23.18645,-45.87688 -23.18044,-45.87481 -23.17648,-45.86961 -23.17957,-45.86576 -23.17932,-45.86541 -23.18152,-45.86591 -23.18172,-45.86648 -23.18098,-45.86702 -23.18095,-45.86665 -23.1842,-45.86523 -23.18632)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-04';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 05', 'setor-socioeconomico-05', 'sp-sao-jose-dos-campos-setor-socioeconomico-05', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-05' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.84004 -23.17947,-45.86404 -23.19148,-45.86413 -23.19098,-45.86294 -23.18991,-45.86397 -23.18774,-45.86586 -23.18553,-45.86674 -23.18394,-45.86702 -23.18075,-45.86591 -23.18172,-45.86541 -23.18152,-45.86576 -23.17932,-45.86682 -23.17939,-45.86757 -23.17712,-45.8687 -23.17575,-45.86569 -23.17624,-45.86267 -23.17622,-45.86224 -23.17464,-45.8604 -23.17303,-45.85855 -23.1727,-45.85496 -23.17316,-45.82195 -23.15737,-45.81943 -23.1692,-45.84004 -23.17947)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-05';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 05A', 'setor-socioeconomico-05a', 'sp-sao-jose-dos-campos-setor-socioeconomico-05a', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-05a' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.86589 -23.17621,-45.87563 -23.1746,-45.87561 -23.17375,-45.87745 -23.17242,-45.88032 -23.16408,-45.88004 -23.16322,-45.87813 -23.16299,-45.87686 -23.16167,-45.87684 -23.16003,-45.8776 -23.15778,-45.8778 -23.15568,-45.8775 -23.15286,-45.87668 -23.15086,-45.87596 -23.14985,-45.8743 -23.14886,-45.87222 -23.1486,-45.86796 -23.14877,-45.86686 -23.14811,-45.86501 -23.1455,-45.86413 -23.14503,-45.86329 -23.14498,-45.86095 -23.14617,-45.85989 -23.14626,-45.85936 -23.14574,-45.85937 -23.14368,-45.85837 -23.14335,-45.85483 -23.14354,-45.85268 -23.14425,-45.85159 -23.14512,-45.85004 -23.14787,-45.84866 -23.14815,-45.84786 -23.1472,-45.84847 -23.14341,-45.84813 -23.14209,-45.84708 -23.14108,-45.8446 -23.14047,-45.84456 -23.13989,-45.84527 -23.13849,-45.84521 -23.13699,-45.84457 -23.13639,-45.84344 -23.13626,-45.84123 -23.13743,-45.83983 -23.13778,-45.8383 -23.13735,-45.83748 -23.13633,-45.83711 -23.13501,-45.83736 -23.13382,-45.83811 -23.13302,-45.84131 -23.13238,-45.84223 -23.13153,-45.84213 -23.13002,-45.8408 -23.12754,-45.84041 -23.12536,-45.83974 -23.12475,-45.83877 -23.12533,-45.83699 -23.12744,-45.83624 -23.12753,-45.83533 -23.12677,-45.83422 -23.12782,-45.83351 -23.1314,-45.824 -23.15198,-45.82092 -23.1569,-45.85496 -23.17316,-45.85976 -23.1728,-45.86224 -23.17464,-45.86267 -23.17622,-45.86589 -23.17621)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-05a';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 06', 'setor-socioeconomico-06', 'sp-sao-jose-dos-campos-setor-socioeconomico-06', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-06' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.76559 -23.14206,-45.81943 -23.1692,-45.82195 -23.15737,-45.8024 -23.14799,-45.79238 -23.14097,-45.78285 -23.13604,-45.76618 -23.13012,-45.76036 -23.12855,-45.75996 -23.12951,-45.75785 -23.13063,-45.75687 -23.13207,-45.75689 -23.13323,-45.75615 -23.13438,-45.75617 -23.13663,-45.75701 -23.13776,-45.76559 -23.14206)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-06';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 06A', 'setor-socioeconomico-06a', 'sp-sao-jose-dos-campos-setor-socioeconomico-06a', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-06a' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.79961 -23.10171,-45.79661 -23.10241,-45.79546 -23.10305,-45.79425 -23.10441,-45.79368 -23.10673,-45.79235 -23.10759,-45.79161 -23.1076,-45.7903 -23.10679,-45.79005 -23.10553,-45.79024 -23.10322,-45.78956 -23.10249,-45.78807 -23.10239,-45.78714 -23.10368,-45.78828 -23.1069,-45.78654 -23.1084,-45.78601 -23.10943,-45.78722 -23.11146,-45.7858 -23.11191,-45.78444 -23.11172,-45.78164 -23.11009,-45.78039 -23.10987,-45.77915 -23.11011,-45.77858 -23.11101,-45.77868 -23.11213,-45.77987 -23.11432,-45.77893 -23.11524,-45.77769 -23.1152,-45.77705 -23.11448,-45.77576 -23.10911,-45.77663 -23.10558,-45.77604 -23.105,-45.77544 -23.10496,-45.77469 -23.10515,-45.77257 -23.10716,-45.77187 -23.1094,-45.77175 -23.11394,-45.77077 -23.11505,-45.76985 -23.11514,-45.76756 -23.11655,-45.7659 -23.11592,-45.7651 -23.11476,-45.76516 -23.11348,-45.76578 -23.11181,-45.76519 -23.11079,-45.76298 -23.11124,-45.76209 -23.11365,-45.76082 -23.11454,-45.75955 -23.11396,-45.7584 -23.11178,-45.75626 -23.11143,-45.75535 -23.11193,-45.75452 -23.11341,-45.75492 -23.11593,-45.75431 -23.11666,-45.75229 -23.11751,-45.75251 -23.11857,-45.75287 -23.11877,-45.75526 -23.11866,-45.75649 -23.11898,-45.75698 -23.1204,-45.75916 -23.123,-45.75924 -23.12611,-45.76036 -23.12855,-45.76246 -23.12889,-45.77931 -23.13456,-45.78544 -23.13751,-45.79238 -23.14097,-45.8024 -23.14799,-45.82092 -23.1569,-45.824 -23.15198,-45.83351 -23.1314,-45.83422 -23.12782,-45.83533 -23.12677,-45.83449 -23.12516,-45.83455 -23.12382,-45.83536 -23.12223,-45.83635 -23.12132,-45.83696 -23.11994,-45.83672 -23.11895,-45.835 -23.11802,-45.83346 -23.11845,-45.83098 -23.12112,-45.82971 -23.12149,-45.82844 -23.12126,-45.82602 -23.11948,-45.82422 -23.11958,-45.8224 -23.12063,-45.81831 -23.11826,-45.81813 -23.11771,-45.81882 -23.11609,-45.81989 -23.11488,-45.82158 -23.11398,-45.82193 -23.11304,-45.82091 -23.1109,-45.82036 -23.10847,-45.81581 -23.1084,-45.81464 -23.10901,-45.81362 -23.11031,-45.81247 -23.11096,-45.81027 -23.10989,-45.80693 -23.11013,-45.80677 -23.10939,-45.80783 -23.10821,-45.81071 -23.10663,-45.8116 -23.10568,-45.81156 -23.1044,-45.81103 -23.1035,-45.80904 -23.10304,-45.8074 -23.10354,-45.80606 -23.10507,-45.80569 -23.10638,-45.80577 -23.10863,-45.8053 -23.10955,-45.80451 -23.10997,-45.80329 -23.10989,-45.80025 -23.10878,-45.79976 -23.1082,-45.79966 -23.10715,-45.80007 -23.10652,-45.80096 -23.10619,-45.8032 -23.1067,-45.80445 -23.10652,-45.80515 -23.10585,-45.80464 -23.10439,-45.80109 -23.10123,-45.79961 -23.10171)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-06a';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 07', 'setor-socioeconomico-07', 'sp-sao-jose-dos-campos-setor-socioeconomico-07', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-07' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.8084 -23.21634,-45.81219 -23.219,-45.81309 -23.21848,-45.81376 -23.21697,-45.81724 -23.2123,-45.81495 -23.20963,-45.8177 -23.20786,-45.81909 -23.20739,-45.82005 -23.20596,-45.82035 -23.20473,-45.82352 -23.20272,-45.82525 -23.20251,-45.82975 -23.20318,-45.83031 -23.20255,-45.83419 -23.20224,-45.8376 -23.20087,-45.84118 -23.1955,-45.84237 -23.19437,-45.84317 -23.19429,-45.84437 -23.19259,-45.84558 -23.19161,-45.84717 -23.18547,-45.8274 -23.18401,-45.82574 -23.18361,-45.81176 -23.17734,-45.81265 -23.17291,-45.81754 -23.17405,-45.81979 -23.16939,-45.78753 -23.15313,-45.78275 -23.15923,-45.77962 -23.16146,-45.79395 -23.16894,-45.80625 -23.17454,-45.80422 -23.17765,-45.80446 -23.17964,-45.80422 -23.18403,-45.80462 -23.18514,-45.80654 -23.18851,-45.80662 -23.18986,-45.80755 -23.19175,-45.80768 -23.19278,-45.8069 -23.19574,-45.80588 -23.19698,-45.80542 -23.19864,-45.8054 -23.20234,-45.80466 -23.20532,-45.7998 -23.20577,-45.78759 -23.20476,-45.78812 -23.20626,-45.79047 -23.20788,-45.79083 -23.20876,-45.78945 -23.21146,-45.78701 -23.21483,-45.78553 -23.21624,-45.784 -23.21892,-45.78252 -23.22056,-45.78487 -23.21953,-45.78583 -23.21958,-45.78826 -23.22134,-45.79244 -23.22274,-45.79379 -23.22283,-45.79516 -23.22077,-45.80462 -23.2136,-45.8084 -23.21634)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-07';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 08', 'setor-socioeconomico-08', 'sp-sao-jose-dos-campos-setor-socioeconomico-08', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-08' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.81949 -23.16994,-45.81754 -23.17405,-45.81265 -23.17291,-45.81176 -23.17734,-45.82574 -23.18361,-45.8274 -23.18401,-45.84717 -23.18547,-45.84558 -23.19161,-45.84437 -23.19259,-45.84317 -23.19429,-45.84223 -23.19447,-45.83995 -23.19707,-45.8399 -23.19773,-45.8376 -23.20087,-45.83664 -23.20144,-45.83639 -23.20232,-45.84688 -23.20861,-45.84872 -23.20601,-45.85154 -23.20401,-45.85452 -23.20089,-45.85918 -23.1987,-45.86056 -23.19754,-45.86404 -23.19148,-45.81979 -23.16939,-45.81949 -23.16994)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-08';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 09', 'setor-socioeconomico-09', 'sp-sao-jose-dos-campos-setor-socioeconomico-09', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-09' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.84558 -23.21577,-45.84617 -23.21854,-45.84484 -23.22556,-45.8453 -23.22655,-45.84615 -23.22454,-45.85051 -23.21966,-45.85203 -23.2203,-45.85264 -23.22159,-45.8531 -23.22167,-45.85519 -23.22073,-45.85425 -23.21915,-45.8542 -23.21813,-45.85714 -23.21373,-45.85717 -23.20986,-45.85844 -23.20794,-45.86096 -23.20524,-45.86163 -23.20264,-45.8629 -23.2012,-45.86411 -23.19988,-45.86576 -23.1965,-45.86852 -23.19371,-45.86404 -23.19148,-45.86056 -23.19754,-45.85918 -23.1987,-45.85452 -23.20089,-45.85154 -23.20401,-45.84872 -23.20601,-45.84688 -23.20861,-45.83639 -23.20232,-45.83581 -23.2045,-45.83269 -23.20716,-45.83142 -23.20934,-45.8318 -23.21635,-45.8271 -23.22392,-45.82923 -23.22643,-45.83481 -23.22982,-45.83841 -23.22241,-45.83957 -23.22128,-45.84183 -23.22028,-45.84348 -23.2177,-45.84558 -23.21577)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-09';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 10', 'setor-socioeconomico-10', 'sp-sao-jose-dos-campos-setor-socioeconomico-10', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-10' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.88284 -23.2053,-45.88374 -23.20438,-45.87731 -23.19848,-45.86856 -23.19364,-45.86576 -23.1965,-45.86411 -23.19988,-45.86163 -23.20264,-45.86096 -23.20524,-45.85844 -23.20794,-45.85717 -23.20986,-45.85716 -23.21368,-45.85609 -23.21564,-45.8543 -23.21782,-45.85425 -23.21915,-45.85519 -23.22073,-45.85374 -23.22151,-45.85358 -23.22367,-45.85289 -23.22538,-45.85318 -23.22591,-45.8554 -23.22653,-45.85597 -23.22782,-45.85436 -23.22988,-45.85322 -23.23375,-45.85236 -23.23489,-45.85035 -23.23458,-45.84928 -23.2351,-45.84854 -23.23833,-45.84782 -23.23932,-45.84593 -23.24039,-45.84522 -23.2443,-45.84377 -23.2455,-45.84536 -23.24562,-45.85211 -23.24922,-45.85563 -23.249,-45.8617 -23.24717,-45.86309 -23.24647,-45.8668 -23.24342,-45.86742 -23.24188,-45.86957 -23.2311,-45.87472 -23.22441,-45.8816 -23.21631,-45.88336 -23.2137,-45.88309 -23.21332,-45.88373 -23.20995,-45.88449 -23.20877,-45.88275 -23.20787,-45.88259 -23.20813,-45.88213 -23.2079,-45.88204 -23.20729,-45.88284 -23.2053)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-10';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 11', 'setor-socioeconomico-11', 'sp-sao-jose-dos-campos-setor-socioeconomico-11', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-11' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.86443 -23.2749,-45.86747 -23.27672,-45.86862 -23.27513,-45.86777 -23.2739,-45.87036 -23.27462,-45.87224 -23.27446,-45.87325 -23.27526,-45.87548 -23.27597,-45.88148 -23.2759,-45.88482 -23.2748,-45.88442 -23.26828,-45.8824 -23.26871,-45.88215 -23.26789,-45.88143 -23.26716,-45.88217 -23.26618,-45.88147 -23.26552,-45.88167 -23.26504,-45.88351 -23.26542,-45.88381 -23.2635,-45.8815 -23.26087,-45.87861 -23.25977,-45.87991 -23.25688,-45.88219 -23.256,-45.88254 -23.2536,-45.88211 -23.25307,-45.88306 -23.25109,-45.88226 -23.24957,-45.8821 -23.24795,-45.88182 -23.24745,-45.87908 -23.24697,-45.87671 -23.24725,-45.87574 -23.24698,-45.87425 -23.24795,-45.87415 -23.24871,-45.87346 -23.24856,-45.87355 -23.24928,-45.87298 -23.24922,-45.87299 -23.24966,-45.87245 -23.24971,-45.87222 -23.24981,-45.87241 -23.25032,-45.87143 -23.25081,-45.87154 -23.25135,-45.86933 -23.25528,-45.86773 -23.25441,-45.86515 -23.254,-45.86535 -23.25131,-45.86352 -23.25102,-45.86186 -23.25005,-45.86186 -23.24795,-45.86309 -23.24647,-45.86086 -23.24752,-45.84001 -23.25439,-45.83127 -23.26046,-45.8206 -23.26719,-45.82812 -23.26974,-45.83663 -23.27491,-45.83892 -23.27586,-45.84335 -23.27699,-45.84958 -23.27772,-45.8496 -23.27718,-45.85003 -23.27692,-45.8492 -23.27531,-45.85295 -23.27173,-45.85452 -23.27089,-45.85479 -23.26979,-45.8566 -23.26906,-45.85683 -23.26841,-45.85801 -23.26775,-45.85889 -23.26789,-45.86025 -23.26896,-45.85555 -23.27257,-45.85678 -23.27541,-45.85746 -23.27819,-45.8582 -23.2777,-45.85903 -23.27898,-45.86088 -23.2793,-45.86153 -23.27861,-45.86161 -23.27746,-45.86278 -23.27733,-45.86443 -23.2749)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-11';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 12', 'setor-socioeconomico-12', 'sp-sao-jose-dos-campos-setor-socioeconomico-12', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-12' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.89694 -23.2965,-45.89776 -23.29547,-45.89889 -23.29569,-45.90101 -23.29473,-45.90439 -23.29462,-45.90548 -23.29333,-45.90634 -23.29328,-45.90616 -23.29245,-45.90671 -23.29232,-45.90815 -23.29072,-45.90932 -23.28788,-45.91039 -23.28727,-45.90974 -23.28548,-45.91014 -23.28496,-45.91115 -23.28477,-45.91143 -23.28413,-45.91132 -23.28308,-45.9119 -23.2823,-45.91194 -23.28109,-45.91283 -23.27923,-45.91264 -23.27649,-45.91341 -23.27609,-45.91412 -23.27472,-45.9153 -23.27369,-45.91415 -23.27308,-45.91268 -23.2711,-45.91292 -23.26669,-45.91208 -23.26369,-45.90461 -23.27168,-45.90121 -23.27,-45.90186 -23.26885,-45.89648 -23.26606,-45.89821 -23.26338,-45.89466 -23.26097,-45.89403 -23.26231,-45.89303 -23.26156,-45.89195 -23.26303,-45.89171 -23.26402,-45.89134 -23.26393,-45.89125 -23.26434,-45.88876 -23.26662,-45.88813 -23.26785,-45.88812 -23.27056,-45.88785 -23.27081,-45.88704 -23.2712,-45.88672 -23.26912,-45.88459 -23.26826,-45.88442 -23.26886,-45.88482 -23.2748,-45.88148 -23.2759,-45.87548 -23.27597,-45.87325 -23.27526,-45.87224 -23.27446,-45.87036 -23.27462,-45.86777 -23.2739,-45.86862 -23.27513,-45.86747 -23.27672,-45.86443 -23.2749,-45.86278 -23.27733,-45.86161 -23.27746,-45.86153 -23.27861,-45.86088 -23.2793,-45.85903 -23.27898,-45.8582 -23.2777,-45.85746 -23.27819,-45.85678 -23.27541,-45.85555 -23.27257,-45.86025 -23.26896,-45.85936 -23.26806,-45.85801 -23.26775,-45.85683 -23.26841,-45.8566 -23.26906,-45.85469 -23.26987,-45.85452 -23.27089,-45.85295 -23.27173,-45.8492 -23.27531,-45.85003 -23.27692,-45.8496 -23.27718,-45.84958 -23.27772,-45.85293 -23.27813,-45.85518 -23.27918,-45.86638 -23.28791,-45.87839 -23.29928,-45.87901 -23.29814,-45.88034 -23.29828,-45.88093 -23.29878,-45.88227 -23.2987,-45.88505 -23.29943,-45.88633 -23.29871,-45.88682 -23.29771,-45.89067 -23.29616,-45.8959 -23.29689,-45.89694 -23.2965)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-12';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 13', 'setor-socioeconomico-13', 'sp-sao-jose-dos-campos-setor-socioeconomico-13', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-13' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.88351 -23.26542,-45.88167 -23.26504,-45.88147 -23.26552,-45.88216 -23.26597,-45.88203 -23.26663,-45.88143 -23.26716,-45.88215 -23.26789,-45.8824 -23.26871,-45.88407 -23.26817,-45.88672 -23.26912,-45.88726 -23.27118,-45.88812 -23.27056,-45.88813 -23.26785,-45.88876 -23.26662,-45.88961 -23.26598,-45.88946 -23.26572,-45.89125 -23.26434,-45.89134 -23.26393,-45.89171 -23.26402,-45.89195 -23.26303,-45.89303 -23.26156,-45.89403 -23.26231,-45.8945 -23.26113,-45.89522 -23.26124,-45.89593 -23.26009,-45.89437 -23.25412,-45.89134 -23.25133,-45.89057 -23.25152,-45.8896 -23.24989,-45.89024 -23.2462,-45.89209 -23.24216,-45.89235 -23.24031,-45.89353 -23.23815,-45.89341 -23.23617,-45.89112 -23.23481,-45.88054 -23.2354,-45.88065 -23.23707,-45.87932 -23.23654,-45.87642 -23.23709,-45.877 -23.2395,-45.8769 -23.2424,-45.87763 -23.24372,-45.87703 -23.24566,-45.87618 -23.24695,-45.87671 -23.24725,-45.879 -23.24697,-45.88182 -23.24745,-45.88226 -23.24957,-45.88306 -23.25109,-45.88211 -23.25307,-45.88254 -23.2536,-45.88219 -23.256,-45.87991 -23.25688,-45.87861 -23.25977,-45.8815 -23.26087,-45.88302 -23.26249,-45.88381 -23.2635,-45.88351 -23.26542)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-13';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 14', 'setor-socioeconomico-14', 'sp-sao-jose-dos-campos-setor-socioeconomico-14', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-14' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.87717 -23.23682,-45.87951 -23.23655,-45.88065 -23.23707,-45.88054 -23.2354,-45.89112 -23.23481,-45.89341 -23.23617,-45.89293 -23.234,-45.89316 -23.23329,-45.89294 -23.23208,-45.89345 -23.22993,-45.89647 -23.22352,-45.89648 -23.22289,-45.89966 -23.21999,-45.89995 -23.21966,-45.89178 -23.21203,-45.87933 -23.22352,-45.87856 -23.22457,-45.87798 -23.22624,-45.87753 -23.22956,-45.87646 -23.23052,-45.87589 -23.23249,-45.87511 -23.23297,-45.87567 -23.23439,-45.87487 -23.23577,-45.87482 -23.23661,-45.87562 -23.23721,-45.87718 -23.23707,-45.87717 -23.23682)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-14';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 15', 'setor-socioeconomico-15', 'sp-sao-jose-dos-campos-setor-socioeconomico-15', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-15' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.90099 -23.22704,-45.90096 -23.22061,-45.89995 -23.21966,-45.89648 -23.22289,-45.89647 -23.22352,-45.89534 -23.22541,-45.8933 -23.23039,-45.89293 -23.234,-45.89353 -23.23815,-45.89221 -23.24066,-45.89209 -23.24216,-45.8907 -23.24478,-45.89031 -23.24694,-45.88988 -23.24753,-45.8896 -23.24989,-45.89042 -23.25114,-45.89057 -23.25152,-45.89134 -23.25133,-45.89437 -23.25412,-45.89598 -23.25955,-45.89514 -23.26128,-45.89821 -23.26338,-45.89648 -23.26606,-45.90186 -23.26885,-45.90121 -23.27,-45.90461 -23.27168,-45.91208 -23.26369,-45.90794 -23.24807,-45.9082 -23.24831,-45.90671 -23.24223,-45.90115 -23.23047,-45.90099 -23.22704)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-15';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 16', 'setor-socioeconomico-16', 'sp-sao-jose-dos-campos-setor-socioeconomico-16', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-16' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.90242 -23.23313,-45.90671 -23.24223,-45.9082 -23.24831,-45.90794 -23.24807,-45.91289 -23.26639,-45.91268 -23.2711,-45.91415 -23.27308,-45.91541 -23.27358,-45.91707 -23.2691,-45.92065 -23.26452,-45.92121 -23.26308,-45.92249 -23.26215,-45.925 -23.26147,-45.92638 -23.26054,-45.929 -23.25783,-45.93055 -23.25711,-45.93373 -23.25697,-45.9352 -23.25815,-45.9389 -23.25909,-45.94022 -23.25995,-45.94779 -23.25802,-45.92619 -23.24399,-45.90096 -23.22061,-45.90113 -23.23036,-45.90242 -23.23313)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-16';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 17', 'setor-socioeconomico-17', 'sp-sao-jose-dos-campos-setor-socioeconomico-17', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-17' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.9283 -23.23186,-45.92871 -23.22753,-45.92818 -23.2269,-45.92651 -23.22624,-45.92261 -23.22287,-45.92145 -23.21936,-45.91982 -23.2177,-45.91867 -23.21708,-45.91847 -23.2173,-45.9178 -23.21668,-45.91646 -23.21946,-45.91129 -23.22192,-45.91286 -23.2317,-45.92539 -23.24333,-45.92783 -23.24522,-45.94779 -23.25802,-45.95106 -23.25711,-45.95063 -23.25283,-45.95017 -23.25193,-45.94274 -23.24771,-45.94264 -23.24835,-45.93929 -23.24648,-45.93718 -23.24266,-45.93402 -23.23905,-45.93186 -23.23775,-45.93237 -23.23688,-45.93106 -23.23586,-45.9283 -23.23186)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-17';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 17A', 'setor-socioeconomico-17a', 'sp-sao-jose-dos-campos-setor-socioeconomico-17a', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-17a' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.9324 -23.23805,-45.93402 -23.23905,-45.93736 -23.24287,-45.93929 -23.24648,-45.94264 -23.24835,-45.94274 -23.24771,-45.95 -23.25175,-45.95063 -23.25283,-45.95099 -23.25651,-45.95106 -23.25711,-45.9526 -23.25732,-45.95403 -23.25593,-45.95483 -23.25394,-45.95376 -23.25415,-45.95267 -23.25331,-45.94921 -23.24701,-45.95018 -23.24581,-45.9501 -23.24519,-45.9516 -23.24345,-45.94864 -23.23843,-45.94388 -23.23566,-45.94311 -23.23696,-45.93832 -23.23232,-45.9324 -23.23805)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-17a';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 18', 'setor-socioeconomico-18', 'sp-sao-jose-dos-campos-setor-socioeconomico-18', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-18' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.9537 -23.20781,-45.95376 -23.20719,-45.95266 -23.20521,-45.95423 -23.20402,-45.95586 -23.20393,-45.96058 -23.20564,-45.96243 -23.20562,-45.96356 -23.20459,-45.96505 -23.20205,-45.96708 -23.20215,-45.96781 -23.20161,-45.96876 -23.2001,-45.96943 -23.19983,-45.97227 -23.20159,-45.97485 -23.2015,-45.97708 -23.20213,-45.98038 -23.2047,-45.98145 -23.20464,-45.98172 -23.20387,-45.98121 -23.20167,-45.964 -23.18748,-45.94562 -23.17094,-45.94343 -23.16999,-45.94101 -23.16952,-45.93901 -23.16958,-45.93412 -23.17052,-45.93367 -23.16843,-45.93306 -23.16791,-45.93323 -23.16649,-45.93252 -23.16407,-45.92978 -23.16413,-45.92828 -23.16471,-45.92706 -23.1644,-45.92539 -23.16474,-45.92477 -23.16538,-45.92345 -23.16506,-45.9234 -23.16653,-45.92258 -23.16695,-45.92211 -23.16679,-45.92184 -23.16583,-45.92124 -23.16583,-45.92083 -23.1666,-45.92162 -23.16769,-45.92134 -23.16815,-45.91852 -23.16813,-45.91769 -23.16773,-45.91673 -23.16813,-45.91548 -23.16796,-45.91387 -23.16917,-45.91385 -23.16979,-45.91476 -23.17156,-45.91472 -23.17368,-45.91418 -23.17394,-45.91263 -23.17346,-45.91365 -23.17478,-45.91417 -23.17673,-45.9159 -23.18021,-45.91557 -23.181,-45.91456 -23.18186,-45.91167 -23.18309,-45.91088 -23.18377,-45.91061 -23.1849,-45.91085 -23.18588,-45.91139 -23.18643,-45.91311 -23.18632,-45.91408 -23.18517,-45.91453 -23.18339,-45.91719 -23.18236,-45.91814 -23.18283,-45.9185 -23.18347,-45.91782 -23.18426,-45.91885 -23.18411,-45.92096 -23.18502,-45.92382 -23.18708,-45.92943 -23.18952,-45.93029 -23.19044,-45.92986 -23.19309,-45.93063 -23.19677,-45.93318 -23.19786,-45.93433 -23.20103,-45.93534 -23.2016,-45.93703 -23.2017,-45.93766 -23.20208,-45.93789 -23.2044,-45.93822 -23.20494,-45.94162 -23.20625,-45.94186 -23.20908,-45.94293 -23.21042,-45.94424 -23.2105,-45.94757 -23.2097,-45.94909 -23.20997,-45.94926 -23.20903,-45.94979 -23.20849,-45.95104 -23.20814,-45.95331 -23.20823,-45.9537 -23.20781)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-18';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 19', 'setor-socioeconomico-19', 'sp-sao-jose-dos-campos-setor-socioeconomico-19', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-19' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.90063 -23.2203,-45.91287 -23.23141,-45.91129 -23.22192,-45.91646 -23.21946,-45.9178 -23.21668,-45.91847 -23.2173,-45.91867 -23.21708,-45.91999 -23.21781,-45.92151 -23.21948,-45.92261 -23.22287,-45.92651 -23.22624,-45.92818 -23.2269,-45.92871 -23.22753,-45.9283 -23.23186,-45.93106 -23.23586,-45.93237 -23.23688,-45.93186 -23.23775,-45.9324 -23.23805,-45.93314 -23.23763,-45.93832 -23.23232,-45.94311 -23.23696,-45.94388 -23.23566,-45.94864 -23.23843,-45.9516 -23.24345,-45.9501 -23.24519,-45.95018 -23.24581,-45.94921 -23.24701,-45.95267 -23.25331,-45.95376 -23.25415,-45.95483 -23.25394,-45.95512 -23.25321,-45.95954 -23.24892,-45.96367 -23.24539,-45.96505 -23.24174,-45.96525 -23.23946,-45.9631 -23.23876,-45.96291 -23.23824,-45.96326 -23.23722,-45.96412 -23.23624,-45.96583 -23.23546,-45.9685 -23.23483,-45.97013 -23.23489,-45.9714 -23.23397,-45.97137 -23.2334,-45.97078 -23.23285,-45.96601 -23.23177,-45.96452 -23.23089,-45.96401 -23.23007,-45.96409 -23.22861,-45.96582 -23.22699,-45.96607 -23.22596,-45.96501 -23.22487,-45.96438 -23.22481,-45.96311 -23.22549,-45.96163 -23.22545,-45.96088 -23.22454,-45.96156 -23.22172,-45.96135 -23.22093,-45.96053 -23.22004,-45.95917 -23.2194,-45.95829 -23.21939,-45.9554 -23.22113,-45.95457 -23.22015,-45.95496 -23.21771,-45.95416 -23.21612,-45.9533 -23.21585,-45.95087 -23.21628,-45.94992 -23.21605,-45.94934 -23.21551,-45.94813 -23.21309,-45.94856 -23.21146,-45.94963 -23.21082,-45.94909 -23.20997,-45.94757 -23.2097,-45.94424 -23.2105,-45.94293 -23.21042,-45.94186 -23.20908,-45.94162 -23.20625,-45.93801 -23.20473,-45.93419 -23.20708,-45.93031 -23.2025,-45.92941 -23.19998,-45.92643 -23.19949,-45.92733 -23.19736,-45.92861 -23.19694,-45.92914 -23.19592,-45.92775 -23.1942,-45.92369 -23.19224,-45.92243 -23.19266,-45.91521 -23.19858,-45.91444 -23.19875,-45.9135 -23.19842,-45.91311 -23.19869,-45.90694 -23.20445,-45.90324 -23.20852,-45.90072 -23.20964,-45.89282 -23.21131,-45.89178 -23.21203,-45.90063 -23.2203)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-19';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 20', 'setor-socioeconomico-20', 'sp-sao-jose-dos-campos-setor-socioeconomico-20', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-20' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.89735 -23.21036,-45.8977 -23.21028,-45.89818 -23.20916,-45.90021 -23.20852,-45.90109 -23.20737,-45.89932 -23.20542,-45.89893 -23.20573,-45.89828 -23.20505,-45.89868 -23.20473,-45.8977 -23.20368,-45.89695 -23.20345,-45.89544 -23.19974,-45.89982 -23.19858,-45.89469 -23.19362,-45.89409 -23.19423,-45.89397 -23.19301,-45.89245 -23.19209,-45.88994 -23.1921,-45.88946 -23.19177,-45.8888 -23.19243,-45.8883 -23.19398,-45.88564 -23.19448,-45.88617 -23.19711,-45.88576 -23.20004,-45.8849 -23.20309,-45.88369 -23.20433,-45.89178 -23.21203,-45.89282 -23.21131,-45.89735 -23.21036)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-20';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 21', 'setor-socioeconomico-21', 'sp-sao-jose-dos-campos-setor-socioeconomico-21', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-21' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.96089 -22.91465,-45.96149 -22.91551,-45.96263 -22.91551,-45.96299 -22.91505,-45.9627 -22.9137,-45.96187 -22.91322,-45.96148 -22.9125,-45.9618 -22.91185,-45.96163 -22.91088,-45.96387 -22.90953,-45.9633 -22.90861,-45.96328 -22.90695,-45.96247 -22.90689,-45.96256 -22.90643,-45.96127 -22.90679,-45.95961 -22.9097,-45.95802 -22.90951,-45.9577 -22.91015,-45.9572 -22.91023,-45.95628 -22.90972,-45.95486 -22.90739,-45.94916 -22.90719,-45.94597 -22.90627,-45.94215 -22.9062,-45.94092 -22.90649,-45.94044 -22.90704,-45.94034 -22.9079,-45.9407 -22.90845,-45.94032 -22.90916,-45.93975 -22.90892,-45.93933 -22.90939,-45.93995 -22.91068,-45.93999 -22.91142,-45.93955 -22.91197,-45.93985 -22.91263,-45.93742 -22.91227,-45.93662 -22.91428,-45.93589 -22.91393,-45.93466 -22.91419,-45.9334 -22.91538,-45.93335 -22.91637,-45.93246 -22.91652,-45.92916 -22.91826,-45.92962 -22.91961,-45.92879 -22.92143,-45.92765 -22.92173,-45.92627 -22.92156,-45.92483 -22.92288,-45.92355 -22.92225,-45.92253 -22.92241,-45.92186 -22.92365,-45.92275 -22.92509,-45.92188 -22.92548,-45.92262 -22.92597,-45.92266 -22.92698,-45.9215 -22.92703,-45.91928 -22.92782,-45.92002 -22.92972,-45.91882 -22.92966,-45.91837 -22.93016,-45.91944 -22.93079,-45.92024 -22.93208,-45.91938 -22.9321,-45.91594 -22.93415,-45.91743 -22.93594,-45.91715 -22.93654,-45.9159 -22.93722,-45.91547 -22.93798,-45.91616 -22.93912,-45.91742 -22.94333,-45.91736 -22.94455,-45.91653 -22.94468,-45.91622 -22.94615,-45.91952 -22.94763,-45.92283 -22.95087,-45.92388 -22.95065,-45.92463 -22.95174,-45.92539 -22.95152,-45.92604 -22.95068,-45.92793 -22.95409,-45.92805 -22.95509,-45.93048 -22.95539,-45.93161 -22.95618,-45.93179 -22.95726,-45.93268 -22.95752,-45.93409 -22.95658,-45.93566 -22.95609,-45.93707 -22.95722,-45.93815 -22.95976,-45.93942 -22.96073,-45.94063 -22.9612,-45.9429 -22.96126,-45.94461 -22.96198,-45.94433 -22.9627,-45.94495 -22.96249,-45.94587 -22.96298,-45.94712 -22.96229,-45.94655 -22.96056,-45.94871 -22.96027,-45.95179 -22.95931,-45.95073 -22.95813,-45.95072 -22.9565,-45.95134 -22.95601,-45.95241 -22.95596,-45.95265 -22.955,-45.95358 -22.95487,-45.95445 -22.95424,-45.95428 -22.95349,-45.956 -22.95091,-45.95647 -22.94823,-45.95601 -22.94751,-45.95791 -22.94617,-45.95709 -22.94283,-45.95634 -22.94124,-45.95685 -22.93974,-45.95686 -22.93676,-45.95611 -22.93615,-45.95491 -22.93369,-45.95467 -22.93191,-45.9541 -22.93103,-45.95498 -22.93045,-45.95421 -22.92973,-45.95338 -22.92716,-45.95548 -22.92671,-45.95529 -22.92591,-45.95624 -22.9231,-45.95568 -22.92103,-45.95595 -22.91943,-45.95682 -22.9193,-45.95805 -22.9181,-45.95843 -22.91683,-45.95889 -22.91672,-45.95964 -22.9156,-45.9605 -22.91527,-45.96089 -22.91465)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-21';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 25', 'setor-socioeconomico-25', 'sp-sao-jose-dos-campos-setor-socioeconomico-25', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-25' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.90207 -23.13846,-45.90202 -23.13713,-45.90259 -23.13541,-45.90406 -23.1339,-45.90535 -23.13147,-45.90542 -23.12983,-45.90371 -23.1249,-45.90471 -23.12304,-45.90469 -23.12218,-45.90407 -23.12207,-45.90013 -23.12307,-45.89826 -23.12238,-45.89692 -23.12389,-45.89465 -23.12396,-45.89346 -23.12354,-45.89227 -23.12244,-45.88992 -23.12183,-45.88836 -23.12055,-45.88587 -23.1174,-45.8844 -23.11371,-45.88249 -23.11172,-45.88239 -23.11035,-45.88133 -23.10894,-45.88069 -23.10728,-45.87997 -23.1066,-45.8772 -23.10594,-45.87652 -23.10512,-45.87485 -23.10833,-45.86244 -23.11151,-45.85875 -23.10973,-45.85714 -23.10951,-45.85694 -23.109,-45.85606 -23.10897,-45.85574 -23.10786,-45.85427 -23.10676,-45.85707 -23.1052,-45.85765 -23.10445,-45.85716 -23.10395,-45.85733 -23.10098,-45.85706 -23.09979,-45.8563 -23.09697,-45.85562 -23.09631,-45.85584 -23.09506,-45.85328 -23.09192,-45.85225 -23.0917,-45.851 -23.0947,-45.84935 -23.09547,-45.84844 -23.09442,-45.84703 -23.09397,-45.8435 -23.09569,-45.8424 -23.09881,-45.8297 -23.09306,-45.82375 -23.09336,-45.82337 -23.0988,-45.8291 -23.1014,-45.83165 -23.10185,-45.8333 -23.10427,-45.83986 -23.10684,-45.84063 -23.10761,-45.84318 -23.10948,-45.84553 -23.11014,-45.84831 -23.11283,-45.85174 -23.1153,-45.85463 -23.11571,-45.85789 -23.11685,-45.85945 -23.11804,-45.8608 -23.12007,-45.86243 -23.12112,-45.86334 -23.12361,-45.86502 -23.12501,-45.86627 -23.12556,-45.86726 -23.12664,-45.86785 -23.12675,-45.86904 -23.12626,-45.87165 -23.12707,-45.87194 -23.13068,-45.87331 -23.13378,-45.87463 -23.13488,-45.87635 -23.13561,-45.8781 -23.13795,-45.88055 -23.13998,-45.88197 -23.14244,-45.88382 -23.1434,-45.88439 -23.14427,-45.88485 -23.14614,-45.88669 -23.14897,-45.88888 -23.14951,-45.89394 -23.15202,-45.8949 -23.15169,-45.89533 -23.15064,-45.89823 -23.1498,-45.89844 -23.14908,-45.90021 -23.14744,-45.90245 -23.14335,-45.90262 -23.14262,-45.90181 -23.14041,-45.90217 -23.13944,-45.90207 -23.13846)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-25';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 25A', 'setor-socioeconomico-25a', 'sp-sao-jose-dos-campos-setor-socioeconomico-25a', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-25a' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.80019 -23.09872,-45.79964 -23.09899,-45.79901 -23.09882,-45.79909 -23.0997,-45.79858 -23.10053,-45.79961 -23.10171,-45.80109 -23.10123,-45.80176 -23.1017,-45.80464 -23.10439,-45.80515 -23.10585,-45.80445 -23.10652,-45.80342 -23.10669,-45.8012 -23.10619,-45.80025 -23.1064,-45.79978 -23.10681,-45.79966 -23.10771,-45.79985 -23.10841,-45.80041 -23.10888,-45.80358 -23.10996,-45.80488 -23.10986,-45.80574 -23.10881,-45.80577 -23.10573,-45.8068 -23.10403,-45.80878 -23.10308,-45.8105 -23.10316,-45.81156 -23.1044,-45.81152 -23.10588,-45.81071 -23.10663,-45.80814 -23.10795,-45.80686 -23.1092,-45.80676 -23.10993,-45.8074 -23.11027,-45.81027 -23.10989,-45.81247 -23.11096,-45.81362 -23.11031,-45.81464 -23.10901,-45.81581 -23.1084,-45.82036 -23.10847,-45.82091 -23.1109,-45.82193 -23.11304,-45.82158 -23.11398,-45.81989 -23.11488,-45.81882 -23.11609,-45.81817 -23.1171,-45.81831 -23.11826,-45.8224 -23.12063,-45.82422 -23.11958,-45.82602 -23.11948,-45.82844 -23.12126,-45.8294 -23.1215,-45.83098 -23.12112,-45.83346 -23.11845,-45.835 -23.11802,-45.83672 -23.11895,-45.83696 -23.11994,-45.83635 -23.12132,-45.83536 -23.12223,-45.83455 -23.12382,-45.83449 -23.12516,-45.83502 -23.12634,-45.8359 -23.12739,-45.83699 -23.12744,-45.83916 -23.12495,-45.84004 -23.12483,-45.84228 -23.13104,-45.84173 -23.13222,-45.83858 -23.13278,-45.8377 -23.13336,-45.83714 -23.13439,-45.83724 -23.13573,-45.83787 -23.13696,-45.83929 -23.13774,-45.84079 -23.13764,-45.84344 -23.13626,-45.84494 -23.13667,-45.84535 -23.13792,-45.8446 -23.14047,-45.84708 -23.14108,-45.84836 -23.14266,-45.8484 -23.14435,-45.84787 -23.14675,-45.84824 -23.14797,-45.84912 -23.14818,-45.85004 -23.14787,-45.85159 -23.14512,-45.85337 -23.14392,-45.85837 -23.14335,-45.85937 -23.14368,-45.85936 -23.14574,-45.85989 -23.14626,-45.86095 -23.14617,-45.86329 -23.14498,-45.86413 -23.14503,-45.86501 -23.1455,-45.86686 -23.14811,-45.86796 -23.14877,-45.87333 -23.14865,-45.87519 -23.14922,-45.87596 -23.14985,-45.87713 -23.15176,-45.87773 -23.15428,-45.87777 -23.15672,-45.87684 -23.16003,-45.87686 -23.16167,-45.87761 -23.16267,-45.87884 -23.16317,-45.88047 -23.16317,-45.8819 -23.1625,-45.88518 -23.15851,-45.89086 -23.15487,-45.89321 -23.15174,-45.88902 -23.14957,-45.88648 -23.14883,-45.88485 -23.14614,-45.88411 -23.1438,-45.88331 -23.14301,-45.88207 -23.14254,-45.88151 -23.14184,-45.88055 -23.13998,-45.8781 -23.13795,-45.87672 -23.13596,-45.87331 -23.13378,-45.87194 -23.13068,-45.87164 -23.12848,-45.87188 -23.12753,-45.87158 -23.12701,-45.86904 -23.12626,-45.86785 -23.12675,-45.86726 -23.12664,-45.86627 -23.12556,-45.86502 -23.12501,-45.86334 -23.12361,-45.86243 -23.12112,-45.8608 -23.12007,-45.85945 -23.11804,-45.85789 -23.11685,-45.85463 -23.11571,-45.8516 -23.11522,-45.84831 -23.11283,-45.84553 -23.11014,-45.84311 -23.10944,-45.83986 -23.10684,-45.8333 -23.10427,-45.83165 -23.10185,-45.8291 -23.1014,-45.82337 -23.0988,-45.81946 -23.09893,-45.81615 -23.09808,-45.81408 -23.0982,-45.81106 -23.09769,-45.80799 -23.09659,-45.80302 -23.09893,-45.80144 -23.09919,-45.80019 -23.09872)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-25a';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 26', 'setor-socioeconomico-26', 'sp-sao-jose-dos-campos-setor-socioeconomico-26', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-26' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.90493 -23.20683,-45.90694 -23.20445,-45.91311 -23.19869,-45.9135 -23.19842,-45.91444 -23.19875,-45.91521 -23.19858,-45.92243 -23.19266,-45.92361 -23.19224,-45.92775 -23.1942,-45.92914 -23.19592,-45.92861 -23.19694,-45.92733 -23.19736,-45.92643 -23.19949,-45.92941 -23.19998,-45.93031 -23.2025,-45.93419 -23.20708,-45.93801 -23.20473,-45.93766 -23.20208,-45.93703 -23.2017,-45.93534 -23.2016,-45.93433 -23.20103,-45.93318 -23.19786,-45.93063 -23.19677,-45.92994 -23.19395,-45.93035 -23.19079,-45.92995 -23.19007,-45.92895 -23.1892,-45.92382 -23.18708,-45.92096 -23.18502,-45.91885 -23.18411,-45.91782 -23.18426,-45.91832 -23.18381,-45.91839 -23.18313,-45.91751 -23.18243,-45.91487 -23.18308,-45.91369 -23.18589,-45.91259 -23.18649,-45.91139 -23.18643,-45.91085 -23.18588,-45.91061 -23.1849,-45.90914 -23.18491,-45.90917 -23.1882,-45.91047 -23.19301,-45.90862 -23.19539,-45.90339 -23.19182,-45.8946 -23.19153,-45.89419 -23.19251,-45.89333 -23.19253,-45.89397 -23.19301,-45.89409 -23.19423,-45.89469 -23.19362,-45.89982 -23.19858,-45.89544 -23.19974,-45.89695 -23.20345,-45.8977 -23.20368,-45.89868 -23.20473,-45.89828 -23.20505,-45.89893 -23.20573,-45.89932 -23.20542,-45.90109 -23.20737,-45.90021 -23.20852,-45.89818 -23.20916,-45.8977 -23.21028,-45.90221 -23.20912,-45.90366 -23.20824,-45.90493 -23.20683)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-26';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 27', 'setor-socioeconomico-27', 'sp-sao-jose-dos-campos-setor-socioeconomico-27', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-27' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.78759 -23.20476,-45.7998 -23.20577,-45.80466 -23.20532,-45.8054 -23.20234,-45.80542 -23.19864,-45.80588 -23.19698,-45.8069 -23.19574,-45.80768 -23.19278,-45.80755 -23.19175,-45.80662 -23.18986,-45.80654 -23.18851,-45.80422 -23.18403,-45.80446 -23.17964,-45.80422 -23.17765,-45.80625 -23.17454,-45.79395 -23.16894,-45.77962 -23.16146,-45.78275 -23.15923,-45.78753 -23.15313,-45.75701 -23.13776,-45.75774 -23.13912,-45.75843 -23.13954,-45.75985 -23.14241,-45.76041 -23.14565,-45.76002 -23.14656,-45.76034 -23.1486,-45.75929 -23.15233,-45.75911 -23.15448,-45.75882 -23.15526,-45.75668 -23.15777,-45.75672 -23.1586,-45.75779 -23.1594,-45.75832 -23.16106,-45.75916 -23.16147,-45.7591 -23.16316,-45.75953 -23.16374,-45.75992 -23.16637,-45.76278 -23.16308,-45.76438 -23.16217,-45.76636 -23.16248,-45.76905 -23.16476,-45.7725 -23.16497,-45.77318 -23.16533,-45.77456 -23.1675,-45.77687 -23.16951,-45.77869 -23.17318,-45.77901 -23.17548,-45.78157 -23.1728,-45.78161 -23.17322,-45.78424 -23.17547,-45.7848 -23.1775,-45.78683 -23.17895,-45.78737 -23.18015,-45.78872 -23.18112,-45.78981 -23.18322,-45.79057 -23.18379,-45.78809 -23.18693,-45.78383 -23.18905,-45.78077 -23.19122,-45.78002 -23.19348,-45.7817 -23.19464,-45.78141 -23.19537,-45.78169 -23.19723,-45.78112 -23.19846,-45.78452 -23.20025,-45.78283 -23.20157,-45.78001 -23.2066,-45.78262 -23.20836,-45.78537 -23.20951,-45.7856 -23.21049,-45.7846 -23.2101,-45.7843 -23.21064,-45.78506 -23.21265,-45.78662 -23.21405,-45.78788 -23.21344,-45.78917 -23.21182,-45.79085 -23.20867,-45.79047 -23.20788,-45.78812 -23.20626,-45.78759 -23.20476)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-27';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 28', 'setor-socioeconomico-28', 'sp-sao-jose-dos-campos-setor-socioeconomico-28', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-28' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.88403 -23.21914,-45.89178 -23.21203,-45.88374 -23.20438,-45.88284 -23.2053,-45.88204 -23.20729,-45.88213 -23.2079,-45.88259 -23.20813,-45.88275 -23.20787,-45.88449 -23.20877,-45.88373 -23.20995,-45.88309 -23.21332,-45.88326 -23.21392,-45.86957 -23.2311,-45.86695 -23.24312,-45.8664 -23.24389,-45.86351 -23.24607,-45.86186 -23.24795,-45.86203 -23.25031,-45.86372 -23.25108,-45.8654 -23.25137,-45.86508 -23.25395,-45.86773 -23.25441,-45.86933 -23.25528,-45.87154 -23.25135,-45.87143 -23.25081,-45.87245 -23.25023,-45.87224 -23.24976,-45.87299 -23.24966,-45.87303 -23.2492,-45.87355 -23.24928,-45.87346 -23.24856,-45.87415 -23.24871,-45.87457 -23.24765,-45.87629 -23.24686,-45.8776 -23.24404,-45.87755 -23.24329,-45.8769 -23.2424,-45.877 -23.2395,-45.8767 -23.23761,-45.87642 -23.23709,-45.87551 -23.2372,-45.87479 -23.23653,-45.87567 -23.23439,-45.87514 -23.23289,-45.87589 -23.23249,-45.87646 -23.23052,-45.87753 -23.22956,-45.87808 -23.22581,-45.87893 -23.22398,-45.88403 -23.21914)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-28';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 29', 'setor-socioeconomico-29', 'sp-sao-jose-dos-campos-setor-socioeconomico-29', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-29' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.8297 -23.26145,-45.84001 -23.25439,-45.8617 -23.24717,-45.85563 -23.249,-45.85211 -23.24922,-45.84536 -23.24562,-45.84377 -23.2455,-45.84522 -23.2443,-45.84593 -23.24039,-45.84782 -23.23932,-45.84854 -23.23833,-45.8491 -23.23535,-45.84989 -23.23464,-45.85236 -23.23489,-45.85349 -23.23314,-45.85436 -23.22988,-45.85574 -23.22834,-45.85599 -23.22755,-45.85525 -23.22643,-45.85292 -23.22559,-45.85358 -23.22367,-45.8538 -23.2214,-45.85264 -23.22159,-45.85203 -23.2203,-45.85051 -23.21966,-45.84615 -23.22454,-45.8453 -23.22655,-45.84484 -23.22556,-45.84617 -23.21854,-45.84558 -23.21577,-45.84409 -23.21715,-45.84183 -23.22028,-45.83957 -23.22128,-45.83841 -23.22241,-45.83481 -23.22982,-45.82923 -23.22643,-45.8271 -23.22392,-45.82558 -23.22719,-45.8203 -23.23636,-45.81334 -23.24437,-45.81241 -23.24454,-45.81191 -23.24504,-45.81012 -23.24325,-45.80901 -23.24093,-45.80013 -23.23372,-45.80009 -23.2357,-45.80059 -23.23697,-45.79999 -23.2382,-45.79997 -23.24023,-45.79954 -23.241,-45.80031 -23.24215,-45.80036 -23.24413,-45.79773 -23.2465,-45.79694 -23.24657,-45.79528 -23.24752,-45.79341 -23.24919,-45.80507 -23.26063,-45.8075 -23.2624,-45.81085 -23.26404,-45.8206 -23.26719,-45.8297 -23.26145)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-29';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 30', 'setor-socioeconomico-30', 'sp-sao-jose-dos-campos-setor-socioeconomico-30', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-30' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.78153 -23.22149,-45.78356 -23.21953,-45.78484 -23.21716,-45.78788 -23.21344,-45.78662 -23.21405,-45.7854 -23.21313,-45.7843 -23.21064,-45.7846 -23.2101,-45.7856 -23.21049,-45.78537 -23.20951,-45.78262 -23.20836,-45.78001 -23.2066,-45.78283 -23.20157,-45.78452 -23.20025,-45.78112 -23.19846,-45.78169 -23.19723,-45.78141 -23.19537,-45.7817 -23.19464,-45.78002 -23.19348,-45.78025 -23.19226,-45.78077 -23.19122,-45.78383 -23.18905,-45.78809 -23.18693,-45.79057 -23.18379,-45.78981 -23.18322,-45.78872 -23.18112,-45.78737 -23.18015,-45.78683 -23.17895,-45.7848 -23.1775,-45.78424 -23.17547,-45.78161 -23.17322,-45.78157 -23.1728,-45.77901 -23.17548,-45.77869 -23.17318,-45.77687 -23.16951,-45.77456 -23.1675,-45.77283 -23.16509,-45.76905 -23.16476,-45.76666 -23.16268,-45.7655 -23.16215,-45.76375 -23.16238,-45.76234 -23.16354,-45.75992 -23.16637,-45.75664 -23.17189,-45.75209 -23.17808,-45.75203 -23.18009,-45.75077 -23.18417,-45.75054 -23.18656,-45.75097 -23.19239,-45.74757 -23.19905,-45.74647 -23.19947,-45.74412 -23.19936,-45.7424 -23.19889,-45.74164 -23.19918,-45.74139 -23.19976,-45.74152 -23.20042,-45.74089 -23.20101,-45.74128 -23.20182,-45.73972 -23.20282,-45.73863 -23.20465,-45.73873 -23.20543,-45.73959 -23.20677,-45.73898 -23.20846,-45.73773 -23.21024,-45.73818 -23.21349,-45.73755 -23.21676,-45.73579 -23.21789,-45.73444 -23.21929,-45.73415 -23.22091,-45.732 -23.22367,-45.73171 -23.22469,-45.73187 -23.22706,-45.73051 -23.22917,-45.72936 -23.23015,-45.72697 -23.23103,-45.72642 -23.23214,-45.72423 -23.23427,-45.723 -23.23684,-45.72128 -23.23795,-45.72222 -23.23902,-45.72326 -23.23941,-45.72747 -23.23854,-45.73015 -23.23902,-45.73344 -23.24143,-45.73596 -23.24447,-45.74157 -23.24584,-45.74339 -23.24725,-45.74404 -23.24892,-45.74388 -23.25085,-45.74442 -23.25194,-45.74629 -23.25281,-45.74756 -23.25231,-45.74823 -23.25355,-45.74829 -23.25513,-45.74948 -23.25371,-45.75084 -23.2549,-45.75245 -23.25447,-45.75347 -23.25372,-45.75286 -23.25169,-45.75484 -23.24826,-45.75484 -23.24549,-45.75557 -23.24209,-45.75558 -23.24015,-45.75635 -23.23895,-45.75822 -23.23783,-45.75968 -23.23407,-45.76104 -23.23341,-45.76201 -23.23393,-45.76439 -23.23373,-45.76587 -23.23458,-45.76754 -23.23442,-45.7684 -23.23352,-45.76897 -23.23112,-45.76852 -23.22928,-45.7673 -23.22777,-45.76737 -23.22727,-45.76935 -23.22625,-45.76965 -23.22516,-45.77497 -23.22214,-45.77857 -23.22302,-45.78043 -23.22245,-45.78153 -23.22149)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-30';

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 31', 'setor-socioeconomico-31', 'sp-sao-jose-dos-campos-setor-socioeconomico-31', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
DELETE FROM public.territory_boundaries
WHERE territory_type = 'neighborhood'
  AND neighborhood_id = (SELECT id FROM public.neighborhoods WHERE state_code = 'SP' AND city_slug = 'sao-jose-dos-campos' AND slug = 'setor-socioeconomico-31' LIMIT 1);
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.79379 -23.22283,-45.79244 -23.22274,-45.78826 -23.22134,-45.78665 -23.21991,-45.78512 -23.21949,-45.78212 -23.22065,-45.78137 -23.22182,-45.7799 -23.22267,-45.77811 -23.22298,-45.77497 -23.22214,-45.76957 -23.22525,-45.7828 -23.23467,-45.78447 -23.2362,-45.79341 -23.24919,-45.79528 -23.24752,-45.79694 -23.24657,-45.79773 -23.2465,-45.80036 -23.24413,-45.80031 -23.24215,-45.79954 -23.241,-45.79997 -23.24023,-45.79996 -23.23837,-45.80036 -23.2374,-45.80058 -23.23676,-45.80009 -23.2357,-45.80013 -23.23372,-45.80901 -23.24093,-45.81012 -23.24325,-45.81082 -23.24367,-45.81163 -23.24499,-45.81334 -23.24437,-45.8203 -23.23636,-45.82558 -23.22719,-45.8271 -23.22392,-45.8318 -23.21635,-45.83142 -23.20934,-45.83269 -23.20716,-45.83581 -23.2045,-45.83664 -23.20144,-45.83419 -23.20224,-45.83031 -23.20255,-45.82959 -23.2032,-45.82525 -23.20251,-45.82384 -23.20263,-45.82035 -23.20473,-45.82005 -23.20596,-45.81909 -23.20739,-45.8177 -23.20786,-45.81495 -23.20963,-45.81724 -23.2123,-45.81272 -23.21876,-45.81219 -23.219,-45.80462 -23.2136,-45.79516 -23.22077,-45.79379 -23.22283)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-31';

COMMIT;
